import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第六条（节选）　张掖国家地质公园管理局负责七彩丹霞的日常保护和具体管理工作，其主要职责是：（一）贯彻执行国家及省市有关法律法规和方针政策；（二）制定管理制度，管理七彩丹霞保护范围内的各项活动；
列举前两项归类核对
-/
def check_b7e42252e9a9_6 : Rule :=
  ⟨"张掖国家地质公园管理局负责七彩丹霞的日常保护和具体管理工作，其主要职责是", .member, "贯彻执行国家及省市有关法律法规和方针政策", "制定管理制度，管理七彩丹霞保护范围内的各项活动"⟩
theorem rule_b7e42252e9a9_6 (e : Evidence) (i : Position) :
    review check_b7e42252e9a9_6 e i = .listed ↔
    e.applies check_b7e42252e9a9_6 i (words check_b7e42252e9a9_6 i) = .yes ∧
    e.fact check_b7e42252e9a9_6 i (words check_b7e42252e9a9_6 i) = .yes :=
  positive_iff check_b7e42252e9a9_6 e i
example : tests check_b7e42252e9a9_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
