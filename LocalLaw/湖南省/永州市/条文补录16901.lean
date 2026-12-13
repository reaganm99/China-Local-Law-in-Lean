import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第八条（节选）　永州古城重点保护以下古城格局和历史文化街区：（一）古城格局：体现城址格局关键要素的古城墙、城门、码头、护城河等；构成古城街巷格局的内河街、大西门巷、小西门巷、太平路等二十七条道路；构成古城山水格局的香零山以下潇水及沿线，桃溪及小石城山，西山、东山等；（二）历史文化街区保护：柳子街、解放南路、老埠头等三个历史文化街区中的文物古迹、历史建筑，以及围墙、石阶、铺地、驳岸、树木等历史环境要素。
按共同前提逐项核对前两项归属
-/
def check_a45f5beba1f6_8 : Rule :=
  ⟨"永州古城重点保护以下古城格局和历史文化街区", .member, "古城格局：体现城址格局关键要素的古城墙、城门、码头、护城河等；构成古城街巷格局的内河街、大西门巷、小西门巷、太平路等二十七条道路；构成古城山水格局的香零山以下潇水及沿线，桃溪及小石城山，西山、东山等", "历史文化街区保护：柳子街、解放南路、老埠头等三个历史文化街区中的文物古迹、历史建筑，以及围墙、石阶、铺地、驳岸、树木等历史环境要素"⟩
theorem rule_a45f5beba1f6_8 (e : Evidence) (i : Position) :
    review check_a45f5beba1f6_8 e i = .listed ↔
    e.applies check_a45f5beba1f6_8 i (words check_a45f5beba1f6_8 i) = .yes ∧
    e.fact check_a45f5beba1f6_8 i (words check_a45f5beba1f6_8 i) = .yes :=
  positive_iff check_a45f5beba1f6_8 e i
example : tests check_a45f5beba1f6_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第九条（节选）　保护本市行政区域内的历史文化名镇、历史文化名村、传统村落和古河湖水系：（一）芦洪市、柏家坪、沱江等历史文化名镇；（二）涧岩头（干岩头）、龙溪、上甘棠、坦田、勾蓝瑶（兰溪）等历史文化名村；
按共同前提逐项核对前两项归属
-/
def check_a45f5beba1f6_9 : Rule :=
  ⟨"保护本市行政区域内的历史文化名镇、历史文化名村、传统村落和古河湖水系", .member, "芦洪市、柏家坪、沱江等历史文化名镇", "涧岩头（干岩头）、龙溪、上甘棠、坦田、勾蓝瑶（兰溪）等历史文化名村"⟩
theorem rule_a45f5beba1f6_9 (e : Evidence) (i : Position) :
    review check_a45f5beba1f6_9 e i = .listed ↔
    e.applies check_a45f5beba1f6_9 i (words check_a45f5beba1f6_9 i) = .yes ∧
    e.fact check_a45f5beba1f6_9 i (words check_a45f5beba1f6_9 i) = .yes :=
  positive_iff check_a45f5beba1f6_9 e i
example : tests check_a45f5beba1f6_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
