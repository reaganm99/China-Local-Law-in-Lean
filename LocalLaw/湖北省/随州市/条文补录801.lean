import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第五条（节选）　自然资源和规划、文化和旅游、城市管理执法、财政、生态环境、市场监管、应急管理、教育、民政、民族宗教事务等部门按照各自职责，共同做好历史文化街区和历史建筑的保护和管理工作。
职责分工事项
-/
def check_9c8f83b0b965_5 : Rule := ⟨.allocated, "自然资源和规划、文化和旅游、城市管理执法、财政、生态环境、市场监管、应急管理、教育、民政、民族宗教事务等部门", "共同做好历史文化街区和历史建筑的保护和管理工作"⟩
theorem rule_9c8f83b0b965_5 (x : Record) :
    assess check_9c8f83b0b965_5 x = .missing ↔
      x.inScope check_9c8f83b0b965_5.office check_9c8f83b0b965_5.matter = .yes ∧
      allocation check_9c8f83b0b965_5 x = .yes ∧ x.performed check_9c8f83b0b965_5.office check_9c8f83b0b965_5.matter = .no :=
  missing_iff _ _
example : tests check_9c8f83b0b965_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第五条（节选）　公安、财政、农业农村、交通运输、水利和湖泊、自然资源和规划、生态环境、文化和旅游、市场监督管理等部门按照各自职责做好古银杏树保护相关工作。
职责分工事项
-/
def check_c530c4d65959_5 : Rule := ⟨.allocated, "公安、财政、农业农村、交通运输、水利和湖泊、自然资源和规划、生态环境、文化和旅游、市场监督管理等部门", "做好古银杏树保护相关工作"⟩
theorem rule_c530c4d65959_5 (x : Record) :
    assess check_c530c4d65959_5 x = .missing ↔
      x.inScope check_c530c4d65959_5.office check_c530c4d65959_5.matter = .yes ∧
      allocation check_c530c4d65959_5 x = .yes ∧ x.performed check_c530c4d65959_5.office check_c530c4d65959_5.matter = .no :=
  missing_iff _ _
example : tests check_c530c4d65959_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文节选
第十九条（节选）　水利部门负责水资源保护、水资源和水域开发利用规范管理、水源工程设施建设与管护、水土流失治理、有关违法行为的查处以及法律法规规定的其他监督管理职责。
直接负责事项
-/
def check_2700e951775a_19 : Rule := ⟨.direct, "水利部门", "水资源保护、水资源和水域开发利用规范管理、水源工程设施建设与管护、水土流失治理、有关违法行为的查处以及法律法规规定的其他监督管理职责"⟩
theorem rule_2700e951775a_19 (x : Record) :
    assess check_2700e951775a_19 x = .missing ↔
      x.inScope check_2700e951775a_19.office check_2700e951775a_19.matter = .yes ∧
      allocation check_2700e951775a_19 x = .yes ∧ x.performed check_2700e951775a_19.office check_2700e951775a_19.matter = .no :=
  missing_iff _ _
example : tests check_2700e951775a_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第五条（节选）　水行政主管部门负责府澴河流域水资源保护、河道、水域岸线管理以及指导河湖水生态修复、水利设施建设等工作。
直接负责事项
-/
def check_df40b98d88bb_5 : Rule := ⟨.direct, "水行政主管部门", "府澴河流域水资源保护、河道、水域岸线管理以及指导河湖水生态修复、水利设施建设等工作"⟩
theorem rule_df40b98d88bb_5 (x : Record) :
    assess check_df40b98d88bb_5 x = .missing ↔
      x.inScope check_df40b98d88bb_5.office check_df40b98d88bb_5.matter = .yes ∧
      allocation check_df40b98d88bb_5 x = .yes ∧ x.performed check_df40b98d88bb_5.office check_df40b98d88bb_5.matter = .no :=
  missing_iff _ _
example : tests check_df40b98d88bb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第六条（节选）　自然资源和规划、住房和城乡建设、人民防空、发展和改革、财政、市场监督管理等部门按照各自职责，共同做好停车管理相关工作。
职责分工事项
-/
def check_daadd49ada24_6 : Rule := ⟨.allocated, "自然资源和规划、住房和城乡建设、人民防空、发展和改革、财政、市场监督管理等部门", "共同做好停车管理相关工作"⟩
theorem rule_daadd49ada24_6 (x : Record) :
    assess check_daadd49ada24_6 x = .missing ↔
      x.inScope check_daadd49ada24_6.office check_daadd49ada24_6.matter = .yes ∧
      allocation check_daadd49ada24_6 x = .yes ∧ x.performed check_daadd49ada24_6.office check_daadd49ada24_6.matter = .no :=
  missing_iff _ _
example : tests check_daadd49ada24_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第五条（节选）　市场监督管理部门负责电动自行车及其零部件生产、销售的监督管理工作。
直接负责事项
-/
def check_fb02ac69ccf7_5 : Rule := ⟨.direct, "市场监督管理部门", "电动自行车及其零部件生产、销售的监督管理工作"⟩
theorem rule_fb02ac69ccf7_5 (x : Record) :
    assess check_fb02ac69ccf7_5 x = .missing ↔
      x.inScope check_fb02ac69ccf7_5.office check_fb02ac69ccf7_5.matter = .yes ∧
      allocation check_fb02ac69ccf7_5 x = .yes ∧ x.performed check_fb02ac69ccf7_5.office check_fb02ac69ccf7_5.matter = .no :=
  missing_iff _ _
example : tests check_fb02ac69ccf7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第五条（节选）　生态环境部门负责与矿山生态修复相关的大气、水、土壤、固体废物等污染防治的监督管理工作。
直接负责事项
-/
def check_36ecfb962fd3_5 : Rule := ⟨.direct, "生态环境部门", "与矿山生态修复相关的大气、水、土壤、固体废物等污染防治的监督管理工作"⟩
theorem rule_36ecfb962fd3_5 (x : Record) :
    assess check_36ecfb962fd3_5 x = .missing ↔
      x.inScope check_36ecfb962fd3_5.office check_36ecfb962fd3_5.matter = .yes ∧
      allocation check_36ecfb962fd3_5 x = .yes ∧ x.performed check_36ecfb962fd3_5.office check_36ecfb962fd3_5.matter = .no :=
  missing_iff _ _
example : tests check_36ecfb962fd3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
