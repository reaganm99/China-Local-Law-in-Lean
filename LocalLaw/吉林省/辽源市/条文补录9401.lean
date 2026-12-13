import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第三十二条（节选）　其他品种鹿产业发展依照本条例规定执行。
按明文援引核对办理
-/
def check_4376fc22870e_32 : Rule :=
  ⟨"其他品种鹿产业发展", "依照", "本条例规定", "执行", .direct⟩
theorem rule_4376fc22870e_32 (e : Evidence) :
    review check_4376fc22870e_32 e = success check_4376fc22870e_32.mode ↔
    e.scope check_4376fc22870e_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4376fc22870e_32.authority = .yes ∧ e.version check_4376fc22870e_32.authority = .yes ∧
    route check_4376fc22870e_32 e = .yes ∧ e.performed check_4376fc22870e_32.act = .yes ∧
    e.conformity check_4376fc22870e_32.authority check_4376fc22870e_32.act = .yes :=
  success_iff check_4376fc22870e_32 e
example : tests check_4376fc22870e_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
