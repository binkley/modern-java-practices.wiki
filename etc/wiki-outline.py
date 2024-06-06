#!/usr/bin/env python3

def printpageoutline(pagename):
    wikipage = open(pagename, 'r')
    for line in wikipage.readlines():
        if line.startswith("#"):
            if line.startswith("## "):
                print("    - {}".format(line.replace("##", "").strip()))
            elif line.startswith("### "):
                print("      - {}".format(line.replace("###", "").strip()))
            elif line.startswith("#### "):
                print("        - {}".format(line.replace("####", "").strip()))
            elif line.startswith("##### "):
                print("          - {}".format(line.replace("#####", "").strip()))
    wikipage.close()

def printwikioutline():
    sidebar = open("./_Sidebar.md", 'r')
    for line in sidebar.readlines():
        if line.startswith("#"):
            if line.startswith("## "):
                header = line.replace("##", "")
                print("- {}".format(header.strip()))
            else:
                line = (line.replace("###", "").strip())
                if line.startswith("[["):
                    pagename = line.replace("[[", "").replace("]]", "")
                    print("  - {}".format(pagename))
                    printpageoutline("./{}.md".format(pagename.replace(" ", "-")))
                elif line.startswith("[What is a build pipeline?]"):
                    print("  - {}".format(pagename))
                    printpageoutline("./What-is-a-build-pipeline.md")
                else:
                    print("  - {}".format(line))
    sidebar.close()

printwikioutline()
