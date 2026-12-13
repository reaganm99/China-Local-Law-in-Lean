import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第二条（节选）　自治州人民代表大会以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，完整准确全面贯彻新时代党的治疆方略，依照宪法和法律规定行使职权。
按明文援引核对办理
-/
def check_073362df1073_2 : Rule :=
  ⟨"自治州人民代表大会以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，完整准确全面贯彻新时代党的治疆方略，", "依照", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_073362df1073_2 (e : Evidence) :
    review check_073362df1073_2 e = success check_073362df1073_2.mode ↔
    e.scope check_073362df1073_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_073362df1073_2.authority = .yes ∧ e.version check_073362df1073_2.authority = .yes ∧
    route check_073362df1073_2 e = .yes ∧ e.performed check_073362df1073_2.act = .yes ∧
    e.conformity check_073362df1073_2.authority check_073362df1073_2.act = .yes :=
  success_iff check_073362df1073_2 e
example : tests check_073362df1073_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第三十六条（节选）　自治州国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_073362df1073_36 : Rule :=
  ⟨"自治州国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_073362df1073_36 (e : Evidence) :
    review check_073362df1073_36 e = success check_073362df1073_36.mode ↔
    e.scope check_073362df1073_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_073362df1073_36.authority = .yes ∧ e.version check_073362df1073_36.authority = .yes ∧
    route check_073362df1073_36 e = .yes ∧ e.performed check_073362df1073_36.act = .yes ∧
    e.conformity check_073362df1073_36.authority check_073362df1073_36.act = .yes :=
  success_iff check_073362df1073_36 e
example : tests check_073362df1073_36 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
