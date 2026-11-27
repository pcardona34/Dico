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
### Application Controller interface: AppController.h
####################################################
*/
   
#import <AppKit/AppKit.h>
#import <Renaissance/Renaissance.h>

@interface MyDelegate : NSObject <NSTextFieldDelegate>
{
  IBOutlet NSWindow *searchWindow;
  IBOutlet NSWindow *targetWindow;
  IBOutlet NSTextField *motif;
  
}

- (IBAction) searchMotif: (id)sender;
- (void)applicationDidFinishLaunching: (NSNotification *) aNotification;
- (void) searchSelectedWordWithDico: (NSPasteboard*)pb
	userData: (NSString*)ud
	   error: (NSString**)err;


@end


