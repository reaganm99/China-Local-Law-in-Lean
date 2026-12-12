import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第五条（节选）　卫生健康主管部门负责公共卫生服务指导和监督检查工作。
直接负责事项
-/
def check_e6dcb20bf463_5 : Rule := ⟨.direct, "卫生健康主管部门", "公共卫生服务指导和监督检查工作"⟩
theorem rule_e6dcb20bf463_5 (x : Record) :
    assess check_e6dcb20bf463_5 x = .missing ↔
      x.inScope check_e6dcb20bf463_5.office check_e6dcb20bf463_5.matter = .yes ∧
      allocation check_e6dcb20bf463_5 x = .yes ∧ x.performed check_e6dcb20bf463_5.office check_e6dcb20bf463_5.matter = .no :=
  missing_iff _ _
example : tests check_e6dcb20bf463_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第三条（节选）　市、县级人民政府民政部门负责养老机构的指导、监督和管理。
直接负责事项
-/
def check_33cafc872240_3 : Rule := ⟨.direct, "市、县级人民政府民政部门", "养老机构的指导、监督和管理"⟩
theorem rule_33cafc872240_3 (x : Record) :
    assess check_33cafc872240_3 x = .missing ↔
      x.inScope check_33cafc872240_3.office check_33cafc872240_3.matter = .yes ∧
      allocation check_33cafc872240_3 x = .yes ∧ x.performed check_33cafc872240_3.office check_33cafc872240_3.matter = .no :=
  missing_iff _ _
example : tests check_33cafc872240_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第五条（节选）　市、县（市、区）市容和环境卫生行政主管部门负责本行政区域内市容和环境卫生管理工作；
直接负责事项
-/
def check_7b42560fa6aa_5 : Rule := ⟨.direct, "市、县（市、区）市容和环境卫生行政主管部门", "本行政区域内市容和环境卫生管理工作"⟩
theorem rule_7b42560fa6aa_5 (x : Record) :
    assess check_7b42560fa6aa_5 x = .missing ↔
      x.inScope check_7b42560fa6aa_5.office check_7b42560fa6aa_5.matter = .yes ∧
      allocation check_7b42560fa6aa_5 x = .yes ∧ x.performed check_7b42560fa6aa_5.office check_7b42560fa6aa_5.matter = .no :=
  missing_iff _ _
example : tests check_7b42560fa6aa_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第六条（节选）　市、县（市、区）人民政府民政部门负责本行政区域内志愿服务相关管理工作。
直接负责事项
-/
def check_17ad3fe628fc_6 : Rule := ⟨.direct, "市、县（市、区）人民政府民政部门", "本行政区域内志愿服务相关管理工作"⟩
theorem rule_17ad3fe628fc_6 (x : Record) :
    assess check_17ad3fe628fc_6 x = .missing ↔
      x.inScope check_17ad3fe628fc_6.office check_17ad3fe628fc_6.matter = .yes ∧
      allocation check_17ad3fe628fc_6 x = .yes ∧ x.performed check_17ad3fe628fc_6.office check_17ad3fe628fc_6.matter = .no :=
  missing_iff _ _
example : tests check_17ad3fe628fc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第五条（节选）　发展改革、公安、自然资源和规划、住房城乡建设、交通运输等有关行政主管部门按照各自职责做好快递业监督管理工作。
职责分工事项
-/
def check_f974640b952f_5 : Rule := ⟨.allocated, "发展改革、公安、自然资源和规划、住房城乡建设、交通运输等有关行政主管部门", "做好快递业监督管理工作"⟩
theorem rule_f974640b952f_5 (x : Record) :
    assess check_f974640b952f_5 x = .missing ↔
      x.inScope check_f974640b952f_5.office check_f974640b952f_5.matter = .yes ∧
      allocation check_f974640b952f_5 x = .yes ∧ x.performed check_f974640b952f_5.office check_f974640b952f_5.matter = .no :=
  missing_iff _ _
example : tests check_f974640b952f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第四条（节选）　市、县两级教育、发展改革、自然资源和规划、住房城乡建设、财政、城市管理综合行政执法、行政审批等有关行政主管部门按照各自职责做好教育设施规划建设管理工作。
职责分工事项
-/
def check_e347f538f52d_4 : Rule := ⟨.allocated, "市、县两级教育、发展改革、自然资源和规划、住房城乡建设、财政、城市管理综合行政执法、行政审批等有关行政主管部门", "做好教育设施规划建设管理工作"⟩
theorem rule_e347f538f52d_4 (x : Record) :
    assess check_e347f538f52d_4 x = .missing ↔
      x.inScope check_e347f538f52d_4.office check_e347f538f52d_4.matter = .yes ∧
      allocation check_e347f538f52d_4 x = .yes ∧ x.performed check_e347f538f52d_4.office check_e347f538f52d_4.matter = .no :=
  missing_iff _ _
example : tests check_e347f538f52d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第十五条（节选）　发展改革、自然资源和规划、住房城乡建设、城市管理综合行政执法、教育等部门按照各自职责做好配套教育设施的规划、土地出让、园舍设计建设、验收、移交等环节的监督管理。
职责分工事项
-/
def check_e347f538f52d_15 : Rule := ⟨.allocated, "发展改革、自然资源和规划、住房城乡建设、城市管理综合行政执法、教育等部门", "做好配套教育设施的规划、土地出让、园舍设计建设、验收、移交等环节的监督管理"⟩
theorem rule_e347f538f52d_15 (x : Record) :
    assess check_e347f538f52d_15 x = .missing ↔
      x.inScope check_e347f538f52d_15.office check_e347f538f52d_15.matter = .yes ∧
      allocation check_e347f538f52d_15 x = .yes ∧ x.performed check_e347f538f52d_15.office check_e347f538f52d_15.matter = .no :=
  missing_iff _ _
example : tests check_e347f538f52d_15 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文节选
第六条（节选）　市容和环境卫生主管部门负责本行政区域内餐厨废弃物的监督管理和执法工作。
直接负责事项
-/
def check_c3fdeebea18a_6 : Rule := ⟨.direct, "市容和环境卫生主管部门", "本行政区域内餐厨废弃物的监督管理和执法工作"⟩
theorem rule_c3fdeebea18a_6 (x : Record) :
    assess check_c3fdeebea18a_6 x = .missing ↔
      x.inScope check_c3fdeebea18a_6.office check_c3fdeebea18a_6.matter = .yes ∧
      allocation check_c3fdeebea18a_6 x = .yes ∧ x.performed check_c3fdeebea18a_6.office check_c3fdeebea18a_6.matter = .no :=
  missing_iff _ _
example : tests check_c3fdeebea18a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
