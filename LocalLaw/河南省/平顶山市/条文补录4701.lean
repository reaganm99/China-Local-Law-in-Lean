import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第十一条（节选）　市、县（市）、区人民政府公共资源交易管理部门应当优化投标保证金退还流程，推广投标保证金和履约保证金使用电子保函，降低市场主体交易成本。
层级履行核对
-/
def check_06d138934ef5_11 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], (some "公共资源交易管理部门"), false, .duty, "优化投标保证金退还流程，推广投标保证金和履约保证金使用电子保函，降低市场主体交易成本"⟩
theorem rule_06d138934ef5_11 (e : Evidence) :
    review check_06d138934ef5_11 e = .differentLevel ↔
    (e check_06d138934ef5_11).area = .yes ∧ ∃ k, (e check_06d138934ef5_11).category = some k ∧
      k ∉ check_06d138934ef5_11.named := other_level_iff check_06d138934ef5_11 e
example : tests check_06d138934ef5_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第二十六条（节选）　市、县（市）、区人民政府应当充分挖掘汝瓷文化工艺资源，完善汝瓷文化和旅游配套设施，推动开发汝瓷观光、体验、休闲、研学等多种形式的旅游项目，促进汝瓷文旅文创融合发展。
层级履行核对
-/
def check_501c16c9925d_26 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "充分挖掘汝瓷文化工艺资源，完善汝瓷文化和旅游配套设施，推动开发汝瓷观光、体验、休闲、研学等多种形式的旅游项目，促进汝瓷文旅文创融合发展"⟩
theorem rule_501c16c9925d_26 (e : Evidence) :
    review check_501c16c9925d_26 e = .differentLevel ↔
    (e check_501c16c9925d_26).area = .yes ∧ ∃ k, (e check_501c16c9925d_26).category = some k ∧
      k ∉ check_501c16c9925d_26.named := other_level_iff check_501c16c9925d_26 e
example : tests check_501c16c9925d_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
