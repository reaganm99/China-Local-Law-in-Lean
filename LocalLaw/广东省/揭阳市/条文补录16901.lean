import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第二十九条（节选）　下列城市道路范围内，不得施划道路临时停车泊位：（一）快速路主路，宽度小于4.5米的非机动车道、人行道；（二）交叉路口、铁路道口、急弯路、桥梁、陡坡、隧道以及距离上述地点50米以内的路段；
按共同前提逐项核对前两项归属
-/
def check_218ae6f58736_29 : Rule :=
  ⟨"下列城市道路范围内，不得施划道路临时停车泊位", .member, "快速路主路，宽度小于4.5米的非机动车道、人行道", "交叉路口、铁路道口、急弯路、桥梁、陡坡、隧道以及距离上述地点50米以内的路段"⟩
theorem rule_218ae6f58736_29 (e : Evidence) (i : Position) :
    review check_218ae6f58736_29 e i = .listed ↔
    e.applies check_218ae6f58736_29 i (words check_218ae6f58736_29 i) = .yes ∧
    e.fact check_218ae6f58736_29 i (words check_218ae6f58736_29 i) = .yes :=
  positive_iff check_218ae6f58736_29 e i
example : tests check_218ae6f58736_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第五十四条（节选）　本条例下列用语的含义：（一）家庭厨余垃圾：居民家庭日常生活过程中产生的菜帮、菜叶、瓜果皮壳、剩菜剩饭、废弃食物等易腐垃圾。（二）餐厨垃圾：宾馆、饭店、餐馆、学校、机关、企业事业单位及提供食品消费的商场、超市等餐厨垃圾产生单位在食品生产经营活动中产生的食物残余、食品加工废料、过期食品和废弃食用油脂。
按共同前提逐项核对前两项归属
-/
def check_f77949ce1559_54 : Rule :=
  ⟨"本条例下列用语的含义", .member, "家庭厨余垃圾：居民家庭日常生活过程中产生的菜帮、菜叶、瓜果皮壳、剩菜剩饭、废弃食物等易腐垃圾", "餐厨垃圾：宾馆、饭店、餐馆、学校、机关、企业事业单位及提供食品消费的商场、超市等餐厨垃圾产生单位在食品生产经营活动中产生的食物残余、食品加工废料、过期食品和废弃食用油脂"⟩
theorem rule_f77949ce1559_54 (e : Evidence) (i : Position) :
    review check_f77949ce1559_54 e i = .listed ↔
    e.applies check_f77949ce1559_54 i (words check_f77949ce1559_54 i) = .yes ∧
    e.fact check_f77949ce1559_54 i (words check_f77949ce1559_54 i) = .yes :=
  positive_iff check_f77949ce1559_54 e i
example : tests check_f77949ce1559_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
