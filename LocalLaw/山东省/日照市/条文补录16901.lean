import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第四十一条（节选）　游客应当文明游园，并遵守下列规定：（一）注意公园安全警示，不得在非开放时间进园，不得在非指定区域游泳、垂钓、宿营等；（二）维护公园游览秩序，不得携带危险品入园，不得在非吸烟区吸烟或者在禁火区使用明火；
按共同前提逐项核对前两项归属
-/
def check_d3134a3c0314_41 : Rule :=
  ⟨"游客应当文明游园，并遵守下列规定", .member, "注意公园安全警示，不得在非开放时间进园，不得在非指定区域游泳、垂钓、宿营等", "维护公园游览秩序，不得携带危险品入园，不得在非吸烟区吸烟或者在禁火区使用明火"⟩
theorem rule_d3134a3c0314_41 (e : Evidence) (i : Position) :
    review check_d3134a3c0314_41 e i = .listed ↔
    e.applies check_d3134a3c0314_41 i (words check_d3134a3c0314_41 i) = .yes ∧
    e.fact check_d3134a3c0314_41 i (words check_d3134a3c0314_41 i) = .yes :=
  positive_iff check_d3134a3c0314_41 e i
example : tests check_d3134a3c0314_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第三十八条（节选）　本条例中下列用语的含义是：（一）海洋牧场，是指在特定海域，通过人工鱼礁、增殖放流、立体养殖等措施，构建或者修复海洋生物繁殖、生长、索饵或者避敌所需场所，增殖养护渔业资源，改善海域生态环境，实现渔业资源可持续利用的渔业模式。（二）人工鱼礁，是指为修复和优化海洋生态环境，保护和增殖渔业资源，有目的地在自然海域中设置的人工构筑物。
按共同前提逐项核对前两项归属
-/
def check_8be92b1744b7_38 : Rule :=
  ⟨"本条例中下列用语的含义是", .member, "海洋牧场，是指在特定海域，通过人工鱼礁、增殖放流、立体养殖等措施，构建或者修复海洋生物繁殖、生长、索饵或者避敌所需场所，增殖养护渔业资源，改善海域生态环境，实现渔业资源可持续利用的渔业模式", "人工鱼礁，是指为修复和优化海洋生态环境，保护和增殖渔业资源，有目的地在自然海域中设置的人工构筑物"⟩
theorem rule_8be92b1744b7_38 (e : Evidence) (i : Position) :
    review check_8be92b1744b7_38 e i = .listed ↔
    e.applies check_8be92b1744b7_38 i (words check_8be92b1744b7_38 i) = .yes ∧
    e.fact check_8be92b1744b7_38 i (words check_8be92b1744b7_38 i) = .yes :=
  positive_iff check_8be92b1744b7_38 e i
example : tests check_8be92b1744b7_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
