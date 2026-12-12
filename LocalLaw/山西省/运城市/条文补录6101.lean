import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《运城市关圣文化建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
原文节选
第六条（节选）　关圣文化建筑群的保护经费和资金的来源包括：（一）中央和省财政拨付的文物保护专项补助经费；（二）市本级财政预算；
列举前两项归类核对
-/
def check_4be78726363f_6 : Rule :=
  ⟨"关圣文化建筑群的保护经费和资金的来源包括", .member, "中央和省财政拨付的文物保护专项补助经费", "市本级财政预算"⟩
theorem rule_4be78726363f_6 (e : Evidence) (i : Position) :
    review check_4be78726363f_6 e i = .listed ↔
    e.applies check_4be78726363f_6 i (words check_4be78726363f_6 i) = .yes ∧
    e.fact check_4be78726363f_6 i (words check_4be78726363f_6 i) = .yes :=
  positive_iff check_4be78726363f_6 e i
example : tests check_4be78726363f_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第四十条（节选）　市、县（市、区）人民政府特种设备安全监督管理部门应当对下列电梯实施重点安全监督检查：（一）公众聚集场所使用的电梯；（二）近两年发生过事故的电梯；
列举前两项分别核对
-/
def check_06d3b005f081_40 : Rule :=
  ⟨"市、县（市、区）人民政府特种设备安全监督管理部门应当对下列电梯实施重点安全监督检查", .must, "公众聚集场所使用的电梯", "近两年发生过事故的电梯"⟩
theorem rule_06d3b005f081_40 (e : Evidence) (i : Position) :
    review check_06d3b005f081_40 e i = .fulfilled ↔
    e.applies check_06d3b005f081_40 i (words check_06d3b005f081_40 i) = .yes ∧
    e.fact check_06d3b005f081_40 i (words check_06d3b005f081_40 i) = .yes :=
  positive_iff check_06d3b005f081_40 e i
example : tests check_06d3b005f081_40 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
