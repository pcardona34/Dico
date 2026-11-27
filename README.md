# Dico

AGNoStep  -  Applications  
(c) 2026 - Patrick Cardona

Thanks for the GNUstep Developers Community.  
This is Free and Open Source software.  
Read [LICENSE](./LICENSE) in the root directory.

## What is Dico?

This is a French Dictionary Lookup Application and Service on the dictionary  
provided by the University of Chicago: DVLF.

The Answer window is an X embeded Surf browser. It is displayed within   
the GNUstep application thanks to a Helper:  `dico_socket`.

## Dependencies

**Dico** depends on:
- A complete GNUstep System:  
see [Agnostep Desktop](https://github.com/pcardona34/agnostep-desktop).
- Renaissance framework.
- Surf browser provided by [Suckless dot Org](https://suckless.org/Surf).

## Install

You must have superuser privileges to type your password
when asked.

1. Run [agnostep-apps-manager](../../../agnostep-apps-manager)
2. Select the category: *agnostep-applications*
3. Select the application: *Dico*
4. Read info.
5. Confirm the installation.

## Using the Application Lookup

```console
openapp Dico
```

Or run it from the `Applications` folder.

## Using the Service

- Select a word;
- From the menu, do: `Services/Open with Dico`.

It will perform the search and open the Answer window.
