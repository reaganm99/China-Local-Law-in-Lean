import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第二十五条（节选）　市、区人民政府应当因地制宜组织实施沮漳河流域农村人居环境综合整治，统筹规划建设农村污水处理设施，推进农村生活垃圾集中处理。
层级履行核对
-/
def check_eec162da5149_25 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "因地制宜组织实施沮漳河流域农村人居环境综合整治，统筹规划建设农村污水处理设施，推进农村生活垃圾集中处理"⟩
theorem rule_eec162da5149_25 (e : Evidence) :
    review check_eec162da5149_25 e = .differentLevel ↔
    (e check_eec162da5149_25).area = .yes ∧ ∃ k, (e check_eec162da5149_25).category = some k ∧
      k ∉ check_eec162da5149_25.named := other_level_iff check_eec162da5149_25 e
example : tests check_eec162da5149_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文节选
第十六条（节选）　市、县（市、区）人民政府应当根据大气污染防治的要求，科学划定禁止露天烧烤食品的时段和区域，并向社会公布。
层级履行核对
-/
def check_de020c3de45f_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据大气污染防治的要求，科学划定禁止露天烧烤食品的时段和区域，并向社会公布"⟩
theorem rule_de020c3de45f_16 (e : Evidence) :
    review check_de020c3de45f_16 e = .differentLevel ↔
    (e check_de020c3de45f_16).area = .yes ∧ ∃ k, (e check_de020c3de45f_16).category = some k ∧
      k ∉ check_de020c3de45f_16.named := other_level_iff check_de020c3de45f_16 e
example : tests check_de020c3de45f_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
