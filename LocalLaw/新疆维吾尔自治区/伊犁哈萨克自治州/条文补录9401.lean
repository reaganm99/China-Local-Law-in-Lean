import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第二条（节选）　自治州人民代表大会行使宪法和法律规定的本级地方国家权力机关的职权，同时依照宪法和法律的规定行使自治权。
按明文援引核对办理
-/
def check_e565cc57b887_2 : Rule :=
  ⟨"自治州人民代表大会行使宪法和法律规定的本级地方国家权力机关的职权，同时", "依照", "宪法和法律的规定", "行使自治权", .direct⟩
theorem rule_e565cc57b887_2 (e : Evidence) :
    review check_e565cc57b887_2 e = success check_e565cc57b887_2.mode ↔
    e.scope check_e565cc57b887_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e565cc57b887_2.authority = .yes ∧ e.version check_e565cc57b887_2.authority = .yes ∧
    route check_e565cc57b887_2 e = .yes ∧ e.performed check_e565cc57b887_2.act = .yes ∧
    e.conformity check_e565cc57b887_2.authority check_e565cc57b887_2.act = .yes :=
  success_iff check_e565cc57b887_2 e
example : tests check_e565cc57b887_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第三十八条（节选）　自治州国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_e565cc57b887_38 : Rule :=
  ⟨"自治州国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_e565cc57b887_38 (e : Evidence) :
    review check_e565cc57b887_38 e = success check_e565cc57b887_38.mode ↔
    e.scope check_e565cc57b887_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e565cc57b887_38.authority = .yes ∧ e.version check_e565cc57b887_38.authority = .yes ∧
    route check_e565cc57b887_38 e = .yes ∧ e.performed check_e565cc57b887_38.act = .yes ∧
    e.conformity check_e565cc57b887_38.authority check_e565cc57b887_38.act = .yes :=
  success_iff check_e565cc57b887_38 e
example : tests check_e565cc57b887_38 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
