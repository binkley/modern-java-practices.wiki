#!/usr/bin/env python3

def print_outline():
    sidebar = open("./_Sidebar.md", 'r')
    for line in sidebar.readlines():
        if line.startswith("#"):
            if line.startswith("## "):
                header = line.replace("##", "")
                print("- {}".format(header.strip()))
            else:
                line = (line.replace("###", "").strip())
                if line.startswith("[["):
                    page_name = line.replace("[[", "").replace("]]", "")
                    print("  - {}".format(page_name))
                    print_page_outline("./{}.md".format(page_name.replace(" ", "-")))
                elif line.startswith("[What is a build pipeline?]"):
                    print("  - What is a build pipeline?")
                    print_page_outline("./What-is-a-build-pipeline.md")
                else:
                    print("  - {}".format(line))
    sidebar.close()


def print_page_outline(page_name):
    wiki_page = open(page_name, 'r')
    for line in wiki_page.readlines():
        if line.startswith("#"):
            if line.startswith("## "):
                print("    - {}".format(line.replace("##", "").strip()))
            elif line.startswith("### "):
                print("      - {}".format(line.replace("###", "").strip()))
            elif line.startswith("#### "):
                print("        - {}".format(line.replace("####", "").strip()))
            elif line.startswith("##### "):
                print("          - {}".format(line.replace("#####", "").strip()))
    wiki_page.close()


print_outline()

