/* 
####################################################
### A G N o S t e p  -  Desktop - by Patrick Cardona
### (c) 2026 - pcardona34 @ Github
### Author: Patrick Cardona
###
### Thanks for the GNUstep Developers Community.
### This application is free software.
### Read complete License in the root directory.
####################################################

####################################################
### Dico.app
### A French Dictionary Lookup App and Service
### Application Controller implementation: AppController.m
####################################################
*/

#import "MyDelegate.h"

@implementation MyDelegate: NSObject


- (IBAction) searchMotif: (id)sender
{
  if ( [[motif stringValue] length] > 0 )
    {
    NSString *dvlf = @"https://dvlf.uchicago.edu/mot/";
    NSString *url = [dvlf stringByAppendingString: [[motif stringValue] lowercaseString]];
    
    [NSBundle loadGSMarkupNamed: @"TargetWindow" owner: self];
    void *ref = [targetWindow windowRef];
    NSString *parentXID = [NSString stringWithFormat:@"%p", ref];

    NSTask *bridge = [[NSTask alloc] init];
    [bridge setLaunchPath:@"/usr/local/bin/dico_socket"];
    [bridge setArguments:[NSArray arrayWithObjects:
      parentXID, @"0", @"0", @"800", @"600", url, nil]];
    [bridge launch];  
    }
}

- (void) applicationDidFinishLaunching: (NSNotification *)aNotification
{
  [NSApp setServicesProvider: self];
  
  [NSBundle loadGSMarkupNamed: @"SearchWindow" owner: self];
	[motif setTarget: self];
   [motif setAction: @selector(searchMotif:)];
  
  
  NSArray *arguments = [[NSProcessInfo processInfo] arguments];
  // Check if there are any arguments passed
    if ([arguments count] > 1) 
      {
        NSString *mot = [arguments lastObject]; // The last argument is the motif to search
        [motif setStringValue: mot];
        [self searchMotif: nil];
      }
   [motif becomeFirstResponder];
	  
}

- (void) searchSelectedWordWithDico: (NSPasteboard*)pb
	userData: (NSString*)ud
	   error: (NSString**)err
{
  NSString	*word;
  NSArray	*types;
  
  if (err != NULL)
    *err = nil;
  
  types = [pb types];
  if (![types containsObject: NSStringPboardType])
    {
      *err = @"No string type supplied on pasteboard";
      return;
    }

  word = [pb stringForType: NSStringPboardType];
  if (word == nil)
    {
      *err = @"No string value supplied on pasteboard";
      return;
    }

  [motif setStringValue: word];
  [self searchMotif: nil];
}

- (void)applicationWillTerminate: (NSNotification *) notification
{
	// Code to execute before the app quits to prevent a X/Gtk error
    NSLog(@"Application is about to terminate.");
    NSTask *ending = [[NSTask alloc] init];
       [ending setLaunchPath:@"/usr/bin/pkill"];
       [ending setArguments:[NSArray arrayWithObjects:
                                      @"dico_socket", nil]];
	    [ending launch];
	    NSLog(@"Ending: dico_socket was terminated.");
}

@end
