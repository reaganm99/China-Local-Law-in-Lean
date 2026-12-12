import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第十六条（节选）　中小学校、幼儿园建设应当充分考虑教育教学需要和中小学生、学前儿童使用特点，
办理程度核对
-/
def check_b5a4d57e07a4_16 : Rule := ⟨"中小学校、幼儿园建设", .quality, "充分", "考虑教育教学需要和中小学生、学前儿童使用特点"⟩
theorem rule_b5a4d57e07a4_16 (e : Evidence) :
    review check_b5a4d57e07a4_16 e = .met ↔ fulfilled check_b5a4d57e07a4_16 e :=
  met_iff check_b5a4d57e07a4_16 e
example : tests check_b5a4d57e07a4_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第十四条（节选）　编制立法规划和年度立法计划，应当认真研究人民代表大会代表议案和建议，
办理程度核对
-/
def check_f499fe853f4c_14 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究人民代表大会代表议案和建议"⟩
theorem rule_f499fe853f4c_14 (e : Evidence) :
    review check_f499fe853f4c_14 e = .met ↔ fulfilled check_f499fe853f4c_14 e :=
  met_iff check_f499fe853f4c_14 e
example : tests check_f499fe853f4c_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第十二条（节选）　市、区爱卫会实行成员单位分工负责制，各成员单位应当按照各自的职责做好爱国卫生管理工作。
行动与明示依据核对
-/
def check_d457c7ee24ad_12 : Rule := ⟨"市、区爱卫会实行成员单位分工负责制，各成员单位", .reference, "按照各自的职责", "做好爱国卫生管理工作"⟩
theorem rule_d457c7ee24ad_12 (e : Evidence) :
    review check_d457c7ee24ad_12 e = .met ↔ fulfilled check_d457c7ee24ad_12 e :=
  met_iff check_d457c7ee24ad_12 e
example : tests check_d457c7ee24ad_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第六条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_5c7e6830570b_6 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_5c7e6830570b_6 (e : Evidence) :
    review check_5c7e6830570b_6 e = .met ↔ fulfilled check_5c7e6830570b_6 e :=
  met_iff check_5c7e6830570b_6 e
example : tests check_5c7e6830570b_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
