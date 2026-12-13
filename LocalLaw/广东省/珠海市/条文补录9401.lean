import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第六条（节选）　船舶应当按照有关国际公约和国家法律、法规的规定持有有效的防污证书和文书。
按明文援引核对办理
-/
def check_0624062ffdf0_6 : Rule :=
  ⟨"船舶应当", "按照", "有关国际公约和国家法律、法规的规定", "持有有效的防污证书和文书", .direct⟩
theorem rule_0624062ffdf0_6 (e : Evidence) :
    review check_0624062ffdf0_6 e = success check_0624062ffdf0_6.mode ↔
    e.scope check_0624062ffdf0_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0624062ffdf0_6.authority = .yes ∧ e.version check_0624062ffdf0_6.authority = .yes ∧
    route check_0624062ffdf0_6 e = .yes ∧ e.performed check_0624062ffdf0_6.act = .yes ∧
    e.conformity check_0624062ffdf0_6.authority check_0624062ffdf0_6.act = .yes :=
  success_iff check_0624062ffdf0_6 e
example : tests check_0624062ffdf0_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
