import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第五条（节选）　市、县级人民政府自然资源行政主管部门负责喀斯特景观资源可持续利用的组织实施。
直接负责事项
-/
def check_1b515a7a18f3_5 : Rule := ⟨.direct, "市、县级人民政府自然资源行政主管部门", "喀斯特景观资源可持续利用的组织实施"⟩
theorem rule_1b515a7a18f3_5 (x : Record) :
    assess check_1b515a7a18f3_5 x = .missing ↔
      x.inScope check_1b515a7a18f3_5.office check_1b515a7a18f3_5.matter = .yes ∧
      allocation check_1b515a7a18f3_5 x = .yes ∧ x.performed check_1b515a7a18f3_5.office check_1b515a7a18f3_5.matter = .no :=
  missing_iff _ _
example : tests check_1b515a7a18f3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第六十七条（节选）　常务委员会法制工作委员会负责本市地方性法规印制、汇编和译本的审定工作。
直接负责事项
-/
def check_fdd75db03942_67 : Rule := ⟨.direct, "常务委员会法制工作委员会", "本市地方性法规印制、汇编和译本的审定工作"⟩
theorem rule_fdd75db03942_67 (x : Record) :
    assess check_fdd75db03942_67 x = .missing ↔
      x.inScope check_fdd75db03942_67.office check_fdd75db03942_67.matter = .yes ∧
      allocation check_fdd75db03942_67 x = .yes ∧ x.performed check_fdd75db03942_67.office check_fdd75db03942_67.matter = .no :=
  missing_iff _ _
example : tests check_fdd75db03942_67 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第三条（节选）　市、县级人民政府城乡规划主管部门负责本辖区的城乡规划管理工作。
直接负责事项
-/
def check_086cb1fe16be_3 : Rule := ⟨.direct, "市、县级人民政府城乡规划主管部门", "本辖区的城乡规划管理工作"⟩
theorem rule_086cb1fe16be_3 (x : Record) :
    assess check_086cb1fe16be_3 x = .missing ↔
      x.inScope check_086cb1fe16be_3.office check_086cb1fe16be_3.matter = .yes ∧
      allocation check_086cb1fe16be_3 x = .yes ∧ x.performed check_086cb1fe16be_3.office check_086cb1fe16be_3.matter = .no :=
  missing_iff _ _
example : tests check_086cb1fe16be_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第五条（节选）　规划、住建、环保、园林、卫生、工商、交通运输、公安、旅游、水利等行政主管部门以及漓江风景名胜区管理机构按照各自职责，共同做好市容和环境卫生管理的相关工作。
职责分工事项
-/
def check_ce749d8b58c7_5 : Rule := ⟨.allocated, "规划、住建、环保、园林、卫生、工商、交通运输、公安、旅游、水利等行政主管部门以及漓江风景名胜区管理机构", "共同做好市容和环境卫生管理的相关工作"⟩
theorem rule_ce749d8b58c7_5 (x : Record) :
    assess check_ce749d8b58c7_5 x = .missing ↔
      x.inScope check_ce749d8b58c7_5.office check_ce749d8b58c7_5.matter = .yes ∧
      allocation check_ce749d8b58c7_5 x = .yes ∧ x.performed check_ce749d8b58c7_5.office check_ce749d8b58c7_5.matter = .no :=
  missing_iff _ _
example : tests check_ce749d8b58c7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第三条（节选）　政务服务部门按照各自职责做好政务服务工作。
职责分工事项
-/
def check_52a04dfa5f88_3 : Rule := ⟨.allocated, "政务服务部门", "做好政务服务工作"⟩
theorem rule_52a04dfa5f88_3 (x : Record) :
    assess check_52a04dfa5f88_3 x = .missing ↔
      x.inScope check_52a04dfa5f88_3.office check_52a04dfa5f88_3.matter = .yes ∧
      allocation check_52a04dfa5f88_3 x = .yes ∧ x.performed check_52a04dfa5f88_3.office check_52a04dfa5f88_3.matter = .no :=
  missing_iff _ _
example : tests check_52a04dfa5f88_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《桂林市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76
原文节选
第四条（节选）　县（市）人民政府负责本行政区域内海绵城市建设管理工作。
直接负责事项
-/
def check_a67b02c10b18_4 : Rule := ⟨.direct, "县（市）人民政府", "本行政区域内海绵城市建设管理工作"⟩
theorem rule_a67b02c10b18_4 (x : Record) :
    assess check_a67b02c10b18_4 x = .missing ↔
      x.inScope check_a67b02c10b18_4.office check_a67b02c10b18_4.matter = .yes ∧
      allocation check_a67b02c10b18_4 x = .yes ∧ x.performed check_a67b02c10b18_4.office check_a67b02c10b18_4.matter = .no :=
  missing_iff _ _
example : tests check_a67b02c10b18_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《桂林市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76
原文节选
第五条（节选）　市人民政府住房城乡建设主管部门负责组织推进海绵城市建设管理工作。
直接负责事项
-/
def check_a67b02c10b18_5 : Rule := ⟨.direct, "市人民政府住房城乡建设主管部门", "组织推进海绵城市建设管理工作"⟩
theorem rule_a67b02c10b18_5 (x : Record) :
    assess check_a67b02c10b18_5 x = .missing ↔
      x.inScope check_a67b02c10b18_5.office check_a67b02c10b18_5.matter = .yes ∧
      allocation check_a67b02c10b18_5 x = .yes ∧ x.performed check_a67b02c10b18_5.office check_a67b02c10b18_5.matter = .no :=
  missing_iff _ _
example : tests check_a67b02c10b18_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《桂林市漓江洲岛滩涂保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ed0a7515e4d
原文节选
第三条（节选）　水行政主管部门负责洲岛、滩涂保护利用的管理和监督工作。
直接负责事项
-/
def check_72284afa040c_3 : Rule := ⟨.direct, "水行政主管部门", "洲岛、滩涂保护利用的管理和监督工作"⟩
theorem rule_72284afa040c_3 (x : Record) :
    assess check_72284afa040c_3 x = .missing ↔
      x.inScope check_72284afa040c_3.office check_72284afa040c_3.matter = .yes ∧
      allocation check_72284afa040c_3 x = .yes ∧ x.performed check_72284afa040c_3.office check_72284afa040c_3.matter = .no :=
  missing_iff _ _
example : tests check_72284afa040c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第四条（节选）　市、县级人民政府负责本行政区域内的石刻保护工作。
直接负责事项
-/
def check_3054a57c1cae_4 : Rule := ⟨.direct, "市、县级人民政府", "本行政区域内的石刻保护工作"⟩
theorem rule_3054a57c1cae_4 (x : Record) :
    assess check_3054a57c1cae_4 x = .missing ↔
      x.inScope check_3054a57c1cae_4.office check_3054a57c1cae_4.matter = .yes ∧
      allocation check_3054a57c1cae_4 x = .yes ∧ x.performed check_3054a57c1cae_4.office check_3054a57c1cae_4.matter = .no :=
  missing_iff _ _
example : tests check_3054a57c1cae_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文节选
第四条（节选）　市、县级人民政府负责本行政区域内违法建设的防控和查处组织领导工作。
直接负责事项
-/
def check_7dd1fb7a5705_4 : Rule := ⟨.direct, "市、县级人民政府", "本行政区域内违法建设的防控和查处组织领导工作"⟩
theorem rule_7dd1fb7a5705_4 (x : Record) :
    assess check_7dd1fb7a5705_4 x = .missing ↔
      x.inScope check_7dd1fb7a5705_4.office check_7dd1fb7a5705_4.matter = .yes ∧
      allocation check_7dd1fb7a5705_4 x = .yes ∧ x.performed check_7dd1fb7a5705_4.office check_7dd1fb7a5705_4.matter = .no :=
  missing_iff _ _
example : tests check_7dd1fb7a5705_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《桂林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1
原文节选
第四条（节选）　公安机关负责烟花爆竹燃放的监督管理工作。
直接负责事项
-/
def check_a10ba7c18188_4 : Rule := ⟨.direct, "公安机关", "烟花爆竹燃放的监督管理工作"⟩
theorem rule_a10ba7c18188_4 (x : Record) :
    assess check_a10ba7c18188_4 x = .missing ↔
      x.inScope check_a10ba7c18188_4.office check_a10ba7c18188_4.matter = .yes ∧
      allocation check_a10ba7c18188_4 x = .yes ∧ x.performed check_a10ba7c18188_4.office check_a10ba7c18188_4.matter = .no :=
  missing_iff _ _
example : tests check_a10ba7c18188_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
