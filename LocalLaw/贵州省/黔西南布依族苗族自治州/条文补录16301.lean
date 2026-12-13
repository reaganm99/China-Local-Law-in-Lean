import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第十八条（节选）　万峰湖控制区禁止下列违法行为：（一）擅自进行开山、采石、开矿等破坏景观、植被和地形地貌的活动；（二）擅自搭建钓鱼平台、钓鱼棚等；
按引导语核对前两项禁止事项
-/
def check_aa39033faa96_18 : Rule :=
  ⟨"万峰湖控制区禁止下列违法行为", .ban, "擅自进行开山、采石、开矿等破坏景观、植被和地形地貌的活动", "擅自搭建钓鱼平台、钓鱼棚等"⟩
theorem rule_aa39033faa96_18 (e : Evidence) (i : Position) :
    review check_aa39033faa96_18 e i = .prohibited ↔
    e.applies check_aa39033faa96_18 i (words check_aa39033faa96_18 i) = .yes ∧
    e.fact check_aa39033faa96_18 i (words check_aa39033faa96_18 i) = .yes :=
  positive_iff check_aa39033faa96_18 e i
example : tests check_aa39033faa96_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第二十条（节选）　承办单位应当根据救助服务申请情形，分别作出处理：（一）救助服务申请的事实清楚，请求事项符合相关法律法规或者政策规定的，应当给予支持；（二）救助服务申请的事实清楚，请求事项符合公序良俗的，参照相关法律法规或者政策规定，可以给予支持；
按引导语核对前两项的归属
-/
def check_f4e25d1c64d6_20 : Rule :=
  ⟨"承办单位应当根据救助服务申请情形，分别作出处理", .member, "救助服务申请的事实清楚，请求事项符合相关法律法规或者政策规定的，应当给予支持", "救助服务申请的事实清楚，请求事项符合公序良俗的，参照相关法律法规或者政策规定，可以给予支持"⟩
theorem rule_f4e25d1c64d6_20 (e : Evidence) (i : Position) :
    review check_f4e25d1c64d6_20 e i = .listed ↔
    e.applies check_f4e25d1c64d6_20 i (words check_f4e25d1c64d6_20 i) = .yes ∧
    e.fact check_f4e25d1c64d6_20 i (words check_f4e25d1c64d6_20 i) = .yes :=
  positive_iff check_f4e25d1c64d6_20 e i
example : tests check_f4e25d1c64d6_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
