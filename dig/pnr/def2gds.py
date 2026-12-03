import os, klayout.db as db
P=os.environ['PDKPATH']; SC='gf180mcu_fd_sc_mcu7t5v0'; L=f'{P}/libs.ref/{SC}'
o=db.LoadLayoutOptions(); c=o.lefdef_config
c.map_file=f'{P}/libs.tech/klayout/tech/gf180mcu.map'
c.lef_files=[f'{L}/techlef/{SC}__nom.tlef', f'{L}/lef/{SC}.lef']
c.macro_layout_files=[f'{L}/gds/{SC}.gds']
c.macro_resolution_mode=2          # always take cell geometry from GDS
c.read_lef_with_def=False
ly=db.Layout(); ly.read('soc_dig.def',o)
top=ly.top_cell()
# drop cells that are not used (the whole std-cell lib got imported)
used=set(top.called_cells())|{top.cell_index()}
for ci in [c.cell_index() for c in ly.each_cell() if c.cell_index() not in used]: ly.delete_cell(ci)
top.name='soc_dig'
ly.write('soc_dig.gds'); print('cells',ly.cells(),'bbox um',top.dbbox())
