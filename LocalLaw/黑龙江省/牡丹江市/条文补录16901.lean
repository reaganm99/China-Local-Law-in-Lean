import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第二十四条（节选）　违反本条例规定，有下列情形之一的，由生态环境主管部门依法予以处罚：（一）向江河湖泊、运河、渠道、水库及其最高水位线以下的滩地、岸坡以及法律法规规定的其他地点倾倒、堆放、贮存废弃食用菌菌包；（二）向水体倾倒废弃食用菌菌包；
按共同前提逐项核对前两项归属
-/
def check_afcd06292221_24 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由生态环境主管部门依法予以处罚", .member, "向江河湖泊、运河、渠道、水库及其最高水位线以下的滩地、岸坡以及法律法规规定的其他地点倾倒、堆放、贮存废弃食用菌菌包", "向水体倾倒废弃食用菌菌包"⟩
theorem rule_afcd06292221_24 (e : Evidence) (i : Position) :
    review check_afcd06292221_24 e i = .listed ↔
    e.applies check_afcd06292221_24 i (words check_afcd06292221_24 i) = .yes ∧
    e.fact check_afcd06292221_24 i (words check_afcd06292221_24 i) = .yes :=
  positive_iff check_afcd06292221_24 e i
example : tests check_afcd06292221_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第十五条（节选）　在公共秩序、社会管理方面，持续治理下列不文明行为：（一）从建筑物或者其他高空抛掷物品；（二）饲养犬只未到公安机关指定地点办理养犬登记，携带犬只出户不按照规定佩戴犬牌并采取系犬绳等措施；
按共同前提逐项核对前两项归属
-/
def check_dddb7f1c173c_15 : Rule :=
  ⟨"在公共秩序、社会管理方面，持续治理下列不文明行为", .member, "从建筑物或者其他高空抛掷物品", "饲养犬只未到公安机关指定地点办理养犬登记，携带犬只出户不按照规定佩戴犬牌并采取系犬绳等措施"⟩
theorem rule_dddb7f1c173c_15 (e : Evidence) (i : Position) :
    review check_dddb7f1c173c_15 e i = .listed ↔
    e.applies check_dddb7f1c173c_15 i (words check_dddb7f1c173c_15 i) = .yes ∧
    e.fact check_dddb7f1c173c_15 i (words check_dddb7f1c173c_15 i) = .yes :=
  positive_iff check_dddb7f1c173c_15 e i
example : tests check_dddb7f1c173c_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
