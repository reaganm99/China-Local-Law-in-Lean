import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第三十五条（节选）　客家围龙屋保护资金来源包括：（一）上级专项补助的资金；（二）市级财政提供的资金；
列举前两项归类核对
-/
def check_45641bf89798_35 : Rule :=
  ⟨"客家围龙屋保护资金来源包括", .member, "上级专项补助的资金", "市级财政提供的资金"⟩
theorem rule_45641bf89798_35 (e : Evidence) (i : Position) :
    review check_45641bf89798_35 e i = .listed ↔
    e.applies check_45641bf89798_35 i (words check_45641bf89798_35 i) = .yes ∧
    e.fact check_45641bf89798_35 i (words check_45641bf89798_35 i) = .yes :=
  positive_iff check_45641bf89798_35 e i
example : tests check_45641bf89798_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第三十三条（节选）　下列与暴雨灾害有关的规划和建设项目，市、县（市、区）气象主管机构应当组织开展气候可行性论证：（一）国土空间规划、重点领域或者区域发展建设规划，重大区域性经济开发项目，大型太阳能、风能等气候资源开发利用项目，区域农（牧）业结构调整项目；（二）重大基础设施、公共工程和大型工程建设项目；
列举前两项分别核对
-/
def check_4ea2c4fcaf04_33 : Rule :=
  ⟨"下列与暴雨灾害有关的规划和建设项目，市、县（市、区）气象主管机构应当组织开展气候可行性论证", .must, "国土空间规划、重点领域或者区域发展建设规划，重大区域性经济开发项目，大型太阳能、风能等气候资源开发利用项目，区域农（牧）业结构调整项目", "重大基础设施、公共工程和大型工程建设项目"⟩
theorem rule_4ea2c4fcaf04_33 (e : Evidence) (i : Position) :
    review check_4ea2c4fcaf04_33 e i = .fulfilled ↔
    e.applies check_4ea2c4fcaf04_33 i (words check_4ea2c4fcaf04_33 i) = .yes ∧
    e.fact check_4ea2c4fcaf04_33 i (words check_4ea2c4fcaf04_33 i) = .yes :=
  positive_iff check_4ea2c4fcaf04_33 e i
example : tests check_4ea2c4fcaf04_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
