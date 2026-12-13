import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第三十二条（节选）　畜禽养殖场的规模适用标准按照法律法规等相关规定执行。
按明文援引核对办理
-/
def check_212ff0d5ddb7_32 : Rule :=
  ⟨"畜禽养殖场的规模适用标准", "按照", "法律法规等相关规定", "执行", .direct⟩
theorem rule_212ff0d5ddb7_32 (e : Evidence) :
    review check_212ff0d5ddb7_32 e = success check_212ff0d5ddb7_32.mode ↔
    e.scope check_212ff0d5ddb7_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_212ff0d5ddb7_32.authority = .yes ∧ e.version check_212ff0d5ddb7_32.authority = .yes ∧
    route check_212ff0d5ddb7_32 e = .yes ∧ e.performed check_212ff0d5ddb7_32.act = .yes ∧
    e.conformity check_212ff0d5ddb7_32.authority check_212ff0d5ddb7_32.act = .yes :=
  success_iff check_212ff0d5ddb7_32 e
example : tests check_212ff0d5ddb7_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
