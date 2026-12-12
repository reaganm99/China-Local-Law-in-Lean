import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第三条（节选）　市房屋行政主管部门负责全市住宅小区物业管理活动的监督管理工作。
直接负责事项
-/
def check_da7643d3e17b_3 : Rule := ⟨.direct, "市房屋行政主管部门", "全市住宅小区物业管理活动的监督管理工作"⟩
theorem rule_da7643d3e17b_3 (x : Record) :
    assess check_da7643d3e17b_3 x = .missing ↔
      x.inScope check_da7643d3e17b_3.office check_da7643d3e17b_3.matter = .yes ∧
      allocation check_da7643d3e17b_3 x = .yes ∧ x.performed check_da7643d3e17b_3.office check_da7643d3e17b_3.matter = .no :=
  missing_iff _ _
example : tests check_da7643d3e17b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第六条（节选）　住房和城市更新部门负责监督管理物业服务企业、督促维护居住区内车辆停放和通行秩序。
直接负责事项
-/
def check_eda5b6702c72_6 : Rule := ⟨.direct, "住房和城市更新部门", "监督管理物业服务企业、督促维护居住区内车辆停放和通行秩序"⟩
theorem rule_eda5b6702c72_6 (x : Record) :
    assess check_eda5b6702c72_6 x = .missing ↔
      x.inScope check_eda5b6702c72_6.office check_eda5b6702c72_6.matter = .yes ∧
      allocation check_eda5b6702c72_6 x = .yes ∧ x.performed check_eda5b6702c72_6.office check_eda5b6702c72_6.matter = .no :=
  missing_iff _ _
example : tests check_eda5b6702c72_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第五条（节选）　市交通运输部门负责全市农村公路养护管理工作的指导和监督。
直接负责事项
-/
def check_755d4a1cd18f_5 : Rule := ⟨.direct, "市交通运输部门", "全市农村公路养护管理工作的指导和监督"⟩
theorem rule_755d4a1cd18f_5 (x : Record) :
    assess check_755d4a1cd18f_5 x = .missing ↔
      x.inScope check_755d4a1cd18f_5.office check_755d4a1cd18f_5.matter = .yes ∧
      allocation check_755d4a1cd18f_5 x = .yes ∧ x.performed check_755d4a1cd18f_5.office check_755d4a1cd18f_5.matter = .no :=
  missing_iff _ _
example : tests check_755d4a1cd18f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第五条（节选）　街道办事处、乡镇人民政府负责组织落实辖区内城市综合管理的具体工作。
直接负责事项
-/
def check_43dd72750018_5 : Rule := ⟨.direct, "街道办事处、乡镇人民政府", "组织落实辖区内城市综合管理的具体工作"⟩
theorem rule_43dd72750018_5 (x : Record) :
    assess check_43dd72750018_5 x = .missing ↔
      x.inScope check_43dd72750018_5.office check_43dd72750018_5.matter = .yes ∧
      allocation check_43dd72750018_5 x = .yes ∧ x.performed check_43dd72750018_5.office check_43dd72750018_5.matter = .no :=
  missing_iff _ _
example : tests check_43dd72750018_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第五十条（节选）　市城市管理主管部门负责全市城市管理综合执法工作的指导、监督、考核以及跨区域和重大违法违规案件的查处。
直接负责事项
-/
def check_43dd72750018_50 : Rule := ⟨.direct, "市城市管理主管部门", "全市城市管理综合执法工作的指导、监督、考核以及跨区域和重大违法违规案件的查处"⟩
theorem rule_43dd72750018_50 (x : Record) :
    assess check_43dd72750018_50 x = .missing ↔
      x.inScope check_43dd72750018_50.office check_43dd72750018_50.matter = .yes ∧
      allocation check_43dd72750018_50 x = .yes ∧ x.performed check_43dd72750018_50.office check_43dd72750018_50.matter = .no :=
  missing_iff _ _
example : tests check_43dd72750018_50 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第五条（节选）　其他有关部门按照各自职责做好城市绿化的相关工作。
职责分工事项
-/
def check_9a0586dae762_5 : Rule := ⟨.allocated, "其他有关部门", "做好城市绿化的相关工作"⟩
theorem rule_9a0586dae762_5 (x : Record) :
    assess check_9a0586dae762_5 x = .missing ↔
      x.inScope check_9a0586dae762_5.office check_9a0586dae762_5.matter = .yes ∧
      allocation check_9a0586dae762_5 x = .yes ∧ x.performed check_9a0586dae762_5.office check_9a0586dae762_5.matter = .no :=
  missing_iff _ _
example : tests check_9a0586dae762_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第五条（节选）　水行政主管部门负责流域水资源保护、水域岸线管理以及指导河湖水生态修复、河湖水系连通等工作。
直接负责事项
-/
def check_8876d6ab3c17_5 : Rule := ⟨.direct, "水行政主管部门", "流域水资源保护、水域岸线管理以及指导河湖水生态修复、河湖水系连通等工作"⟩
theorem rule_8876d6ab3c17_5 (x : Record) :
    assess check_8876d6ab3c17_5 x = .missing ↔
      x.inScope check_8876d6ab3c17_5.office check_8876d6ab3c17_5.matter = .yes ∧
      allocation check_8876d6ab3c17_5 x = .yes ∧ x.performed check_8876d6ab3c17_5.office check_8876d6ab3c17_5.matter = .no :=
  missing_iff _ _
example : tests check_8876d6ab3c17_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第五条（节选）　市自然资源和城乡建设部门负责既有住宅加装电梯用地管理、土建工程的施工质量安全监管、规划审查等工作；
直接负责事项
-/
def check_20238084f8b0_5 : Rule := ⟨.direct, "市自然资源和城乡建设部门", "既有住宅加装电梯用地管理、土建工程的施工质量安全监管、规划审查等工作"⟩
theorem rule_20238084f8b0_5 (x : Record) :
    assess check_20238084f8b0_5 x = .missing ↔
      x.inScope check_20238084f8b0_5.office check_20238084f8b0_5.matter = .yes ∧
      allocation check_20238084f8b0_5 x = .yes ∧ x.performed check_20238084f8b0_5.office check_20238084f8b0_5.matter = .no :=
  missing_iff _ _
example : tests check_20238084f8b0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第五条（节选）　发展改革、财政、自然资源和规划、水利和湖泊、生态环境、交通运输、城市管理、应急管理等部门在各自职责范围内做好海绵城市建设管理相关工作。
职责分工事项
-/
def check_f565945dc484_5 : Rule := ⟨.allocated, "发展改革、财政、自然资源和规划、水利和湖泊、生态环境、交通运输、城市管理、应急管理等部门", "做好海绵城市建设管理相关工作"⟩
theorem rule_f565945dc484_5 (x : Record) :
    assess check_f565945dc484_5 x = .missing ↔
      x.inScope check_f565945dc484_5.office check_f565945dc484_5.matter = .yes ∧
      allocation check_f565945dc484_5 x = .yes ∧ x.performed check_f565945dc484_5.office check_f565945dc484_5.matter = .no :=
  missing_iff _ _
example : tests check_f565945dc484_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第四条（节选）　市、县（市、区）人民政府公安机关交通管理部门负责电动自行车的登记和道路通行安全管理。
直接负责事项
-/
def check_7637e0731276_4 : Rule := ⟨.direct, "市、县（市、区）人民政府公安机关交通管理部门", "电动自行车的登记和道路通行安全管理"⟩
theorem rule_7637e0731276_4 (x : Record) :
    assess check_7637e0731276_4 x = .missing ↔
      x.inScope check_7637e0731276_4.office check_7637e0731276_4.matter = .yes ∧
      allocation check_7637e0731276_4 x = .yes ∧ x.performed check_7637e0731276_4.office check_7637e0731276_4.matter = .no :=
  missing_iff _ _
example : tests check_7637e0731276_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第五条（节选）　水利主管部门负责饮用水水源的水量监测、水资源调配和水土保持工作。
直接负责事项
-/
def check_0e4efea901d2_5 : Rule := ⟨.direct, "水利主管部门", "饮用水水源的水量监测、水资源调配和水土保持工作"⟩
theorem rule_0e4efea901d2_5 (x : Record) :
    assess check_0e4efea901d2_5 x = .missing ↔
      x.inScope check_0e4efea901d2_5.office check_0e4efea901d2_5.matter = .yes ∧
      allocation check_0e4efea901d2_5 x = .yes ∧ x.performed check_0e4efea901d2_5.office check_0e4efea901d2_5.matter = .no :=
  missing_iff _ _
example : tests check_0e4efea901d2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文节选
第四条（节选）　发展改革、科学技术、人力资源和社会保障、农业农村、商务、文化和旅游、卫生健康、市场监督管理等部门依照各自职责，做好孝感麻糖米酒保护和发展的相关工作。
职责分工事项
-/
def check_7a7881f19f3e_4 : Rule := ⟨.allocated, "发展改革、科学技术、人力资源和社会保障、农业农村、商务、文化和旅游、卫生健康、市场监督管理等部门", "做好孝感麻糖米酒保护和发展的相关工作"⟩
theorem rule_7a7881f19f3e_4 (x : Record) :
    assess check_7a7881f19f3e_4 x = .missing ↔
      x.inScope check_7a7881f19f3e_4.office check_7a7881f19f3e_4.matter = .yes ∧
      allocation check_7a7881f19f3e_4 x = .yes ∧ x.performed check_7a7881f19f3e_4.office check_7a7881f19f3e_4.matter = .no :=
  missing_iff _ _
example : tests check_7a7881f19f3e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
