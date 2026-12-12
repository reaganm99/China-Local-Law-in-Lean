import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第十八条（节选）　李庄古镇保护对象主要包括：（一）李庄古镇及其周边自然景观和历史风貌，与天景山、桂轮山之间的农田景观和视线通廊，与长江自然水系相融共依的城址环境和山水格局；（二）席子巷、羊街等明清建筑风格、街道布局、空间尺度；
列举前两项归类核对
-/
def check_d25f127fa427_18 : Rule :=
  ⟨"李庄古镇保护对象主要包括", .member, "李庄古镇及其周边自然景观和历史风貌，与天景山、桂轮山之间的农田景观和视线通廊，与长江自然水系相融共依的城址环境和山水格局", "席子巷、羊街等明清建筑风格、街道布局、空间尺度"⟩
theorem rule_d25f127fa427_18 (e : Evidence) (i : Position) :
    review check_d25f127fa427_18 e i = .listed ↔
    e.applies check_d25f127fa427_18 i (words check_d25f127fa427_18 i) = .yes ∧
    e.fact check_d25f127fa427_18 i (words check_d25f127fa427_18 i) = .yes :=
  positive_iff check_d25f127fa427_18 e i
example : tests check_d25f127fa427_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第十八条（节选）　蜀南竹海风景名胜区的风景名胜资源应当严格保护，具体包括：（一）林木植被、丹霞地貌、瀑布跌水、泉井溪流、潭池江河、古树名木等自然景观；（二）风景建筑、园林沟渠、特色民居、石刻石窟、摩崖题刻、遗址遗迹等人文景观及其所处的环境；
列举前两项归类核对
-/
def check_f07a1a038f03_18 : Rule :=
  ⟨"蜀南竹海风景名胜区的风景名胜资源应当严格保护，具体包括", .member, "林木植被、丹霞地貌、瀑布跌水、泉井溪流、潭池江河、古树名木等自然景观", "风景建筑、园林沟渠、特色民居、石刻石窟、摩崖题刻、遗址遗迹等人文景观及其所处的环境"⟩
theorem rule_f07a1a038f03_18 (e : Evidence) (i : Position) :
    review check_f07a1a038f03_18 e i = .listed ↔
    e.applies check_f07a1a038f03_18 i (words check_f07a1a038f03_18 i) = .yes ∧
    e.fact check_f07a1a038f03_18 i (words check_f07a1a038f03_18 i) = .yes :=
  positive_iff check_f07a1a038f03_18 e i
example : tests check_f07a1a038f03_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
