import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第五条（节选）　市、县（市、区）人民政府环境卫生主管部门负责农村生活垃圾治理的综合协调、检查指导和监督管理。
直接负责事项
-/
def check_1e8ce9ade0f5_5 : Rule := ⟨.direct, "市、县（市、区）人民政府环境卫生主管部门", "农村生活垃圾治理的综合协调、检查指导和监督管理"⟩
theorem rule_1e8ce9ade0f5_5 (x : Record) :
    assess check_1e8ce9ade0f5_5 x = .missing ↔
      x.inScope check_1e8ce9ade0f5_5.office check_1e8ce9ade0f5_5.matter = .yes ∧
      allocation check_1e8ce9ade0f5_5 x = .yes ∧ x.performed check_1e8ce9ade0f5_5.office check_1e8ce9ade0f5_5.matter = .no :=
  missing_iff _ _
example : tests check_1e8ce9ade0f5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第十一条（节选）　市人民政府负责统筹协调农村生活垃圾分类收集、运输、处置设施和场所建设工作。
直接负责事项
-/
def check_1e8ce9ade0f5_11 : Rule := ⟨.direct, "市人民政府", "统筹协调农村生活垃圾分类收集、运输、处置设施和场所建设工作"⟩
theorem rule_1e8ce9ade0f5_11 (x : Record) :
    assess check_1e8ce9ade0f5_11 x = .missing ↔
      x.inScope check_1e8ce9ade0f5_11.office check_1e8ce9ade0f5_11.matter = .yes ∧
      allocation check_1e8ce9ade0f5_11 x = .yes ∧ x.performed check_1e8ce9ade0f5_11.office check_1e8ce9ade0f5_11.matter = .no :=
  missing_iff _ _
example : tests check_1e8ce9ade0f5_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第五条（节选）　市、县（市、区）绿化委员会负责组织、协调本行政区域内古桂花树的保护管理工作。
直接负责事项
-/
def check_1d395759dc42_5 : Rule := ⟨.direct, "市、县（市、区）绿化委员会", "组织、协调本行政区域内古桂花树的保护管理工作"⟩
theorem rule_1d395759dc42_5 (x : Record) :
    assess check_1d395759dc42_5 x = .missing ↔
      x.inScope check_1d395759dc42_5.office check_1d395759dc42_5.matter = .yes ∧
      allocation check_1d395759dc42_5 x = .yes ∧ x.performed check_1d395759dc42_5.office check_1d395759dc42_5.matter = .no :=
  missing_iff _ _
example : tests check_1d395759dc42_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第六条（节选）　市、县（市、区）人民政府文物行政主管部门负责古民居的调查认定、保护规划、监督管理等工作。
直接负责事项
-/
def check_d2cb3a6c9dc7_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文物行政主管部门", "古民居的调查认定、保护规划、监督管理等工作"⟩
theorem rule_d2cb3a6c9dc7_6 (x : Record) :
    assess check_d2cb3a6c9dc7_6 x = .missing ↔
      x.inScope check_d2cb3a6c9dc7_6.office check_d2cb3a6c9dc7_6.matter = .yes ∧
      allocation check_d2cb3a6c9dc7_6 x = .yes ∧ x.performed check_d2cb3a6c9dc7_6.office check_d2cb3a6c9dc7_6.matter = .no :=
  missing_iff _ _
example : tests check_d2cb3a6c9dc7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第三十六条（节选）　财政、审计、监察等部门应当按照各自职责，对专项资金的使用情况进行检查、审计和监督。
职责分工事项
-/
def check_d2cb3a6c9dc7_36 : Rule := ⟨.allocated, "财政、审计、监察等部门", "对专项资金的使用情况进行检查、审计和监督"⟩
theorem rule_d2cb3a6c9dc7_36 (x : Record) :
    assess check_d2cb3a6c9dc7_36 x = .missing ↔
      x.inScope check_d2cb3a6c9dc7_36.office check_d2cb3a6c9dc7_36.matter = .yes ∧
      allocation check_d2cb3a6c9dc7_36 x = .yes ∧ x.performed check_d2cb3a6c9dc7_36.office check_d2cb3a6c9dc7_36.matter = .no :=
  missing_iff _ _
example : tests check_d2cb3a6c9dc7_36 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第七条（节选）　市、县（市、区）人民政府国土资源行政主管部门负责地热资源的统一管理和保护工作。
直接负责事项
-/
def check_78057e6cea68_7 : Rule := ⟨.direct, "市、县（市、区）人民政府国土资源行政主管部门", "地热资源的统一管理和保护工作"⟩
theorem rule_78057e6cea68_7 (x : Record) :
    assess check_78057e6cea68_7 x = .missing ↔
      x.inScope check_78057e6cea68_7.office check_78057e6cea68_7.matter = .yes ∧
      allocation check_78057e6cea68_7 x = .yes ∧ x.performed check_78057e6cea68_7.office check_78057e6cea68_7.matter = .no :=
  missing_iff _ _
example : tests check_78057e6cea68_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第二十四条（节选）　市、县（市、区）人民政府国土资源行政主管部门和水行政主管部门应当按照各自的职责，对计量设施和节能节水设施的安装使用情况进行监督、检查。
职责分工事项
-/
def check_78057e6cea68_24 : Rule := ⟨.allocated, "市、县（市、区）人民政府国土资源行政主管部门和水行政主管部门", "对计量设施和节能节水设施的安装使用情况进行监督、检查"⟩
theorem rule_78057e6cea68_24 (x : Record) :
    assess check_78057e6cea68_24 x = .missing ↔
      x.inScope check_78057e6cea68_24.office check_78057e6cea68_24.matter = .yes ∧
      allocation check_78057e6cea68_24 x = .yes ∧ x.performed check_78057e6cea68_24.office check_78057e6cea68_24.matter = .no :=
  missing_iff _ _
example : tests check_78057e6cea68_24 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第七条（节选）　城乡规划主管部门负责山体保护线内及周边建设规划的监督管理工作。
直接负责事项
-/
def check_a8a6ce332521_7 : Rule := ⟨.direct, "城乡规划主管部门", "山体保护线内及周边建设规划的监督管理工作"⟩
theorem rule_a8a6ce332521_7 (x : Record) :
    assess check_a8a6ce332521_7 x = .missing ↔
      x.inScope check_a8a6ce332521_7.office check_a8a6ce332521_7.matter = .yes ∧
      allocation check_a8a6ce332521_7 x = .yes ∧ x.performed check_a8a6ce332521_7.office check_a8a6ce332521_7.matter = .no :=
  missing_iff _ _
example : tests check_a8a6ce332521_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第五条（节选）　市、县（市、区）人民政府住房主管部门负责既有住宅加装电梯的统筹协调、业务指导、组织审查、监督检查等工作。
直接负责事项
-/
def check_d9457914818a_5 : Rule := ⟨.direct, "市、县（市、区）人民政府住房主管部门", "既有住宅加装电梯的统筹协调、业务指导、组织审查、监督检查等工作"⟩
theorem rule_d9457914818a_5 (x : Record) :
    assess check_d9457914818a_5 x = .missing ↔
      x.inScope check_d9457914818a_5.office check_d9457914818a_5.matter = .yes ∧
      allocation check_d9457914818a_5 x = .yes ∧ x.performed check_d9457914818a_5.office check_d9457914818a_5.matter = .no :=
  missing_iff _ _
example : tests check_d9457914818a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第六条（节选）　林业主管部门负责流域湿地、水源涵养林、水土保护林的监督管理和生态修复以及陆生野生动植物资源保护工作。
直接负责事项
-/
def check_4f9ed77475b2_6 : Rule := ⟨.direct, "林业主管部门", "流域湿地、水源涵养林、水土保护林的监督管理和生态修复以及陆生野生动植物资源保护工作"⟩
theorem rule_4f9ed77475b2_6 (x : Record) :
    assess check_4f9ed77475b2_6 x = .missing ↔
      x.inScope check_4f9ed77475b2_6.office check_4f9ed77475b2_6.matter = .yes ∧
      allocation check_4f9ed77475b2_6 x = .yes ∧ x.performed check_4f9ed77475b2_6.office check_4f9ed77475b2_6.matter = .no :=
  missing_iff _ _
example : tests check_4f9ed77475b2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
