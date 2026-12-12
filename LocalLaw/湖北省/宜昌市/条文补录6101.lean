import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第十二条（节选）　建筑物外立面的维护管理责任人还包括下列单位：（一）建筑物、构筑物所在实行物业管理住宅区的物业服务企业；（二）建筑物、构筑物所在未实行物业管理住宅区所在地的街道办事处；
列举前两项归类核对
-/
def check_7972b8d2b3c5_12 : Rule :=
  ⟨"建筑物外立面的维护管理责任人还包括下列单位", .member, "建筑物、构筑物所在实行物业管理住宅区的物业服务企业", "建筑物、构筑物所在未实行物业管理住宅区所在地的街道办事处"⟩
theorem rule_7972b8d2b3c5_12 (e : Evidence) (i : Position) :
    review check_7972b8d2b3c5_12 e i = .listed ↔
    e.applies check_7972b8d2b3c5_12 i (words check_7972b8d2b3c5_12 i) = .yes ∧
    e.fact check_7972b8d2b3c5_12 i (words check_7972b8d2b3c5_12 i) = .yes :=
  positive_iff check_7972b8d2b3c5_12 e i
example : tests check_7972b8d2b3c5_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第五条（节选）　城区滨江风貌管理的主要内容包括：（一）江河、湖泊、山体、洲岛等自然山水格局的保护；（二）建筑高度、建筑体量、建筑形态、建筑色彩等的管控与引导；
列举前两项归类核对
-/
def check_6fdaed2cfb66_5 : Rule :=
  ⟨"城区滨江风貌管理的主要内容包括", .member, "江河、湖泊、山体、洲岛等自然山水格局的保护", "建筑高度、建筑体量、建筑形态、建筑色彩等的管控与引导"⟩
theorem rule_6fdaed2cfb66_5 (e : Evidence) (i : Position) :
    review check_6fdaed2cfb66_5 e i = .listed ↔
    e.applies check_6fdaed2cfb66_5 i (words check_6fdaed2cfb66_5 i) = .yes ∧
    e.fact check_6fdaed2cfb66_5 i (words check_6fdaed2cfb66_5 i) = .yes :=
  positive_iff check_6fdaed2cfb66_5 e i
example : tests check_6fdaed2cfb66_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
