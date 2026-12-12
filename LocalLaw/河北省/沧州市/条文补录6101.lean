import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第三十九条（节选）　本条例所称城市绿地包括：（一）公园绿地，即向公众开放，以游憩为主要功能，兼具生态、美化、防灾等作用的绿地，包括综合公园、社区公园、专类公园及街头绿地、小游园等；（二）生产绿地，即为城市园林绿化提供苗木、花卉、草皮、种子的圃地；
列举前两项归类核对
-/
def check_aa8f62a46f6d_39 : Rule :=
  ⟨"本条例所称城市绿地包括", .member, "公园绿地，即向公众开放，以游憩为主要功能，兼具生态、美化、防灾等作用的绿地，包括综合公园、社区公园、专类公园及街头绿地、小游园等", "生产绿地，即为城市园林绿化提供苗木、花卉、草皮、种子的圃地"⟩
theorem rule_aa8f62a46f6d_39 (e : Evidence) (i : Position) :
    review check_aa8f62a46f6d_39 e i = .listed ↔
    e.applies check_aa8f62a46f6d_39 i (words check_aa8f62a46f6d_39 i) = .yes ∧
    e.fact check_aa8f62a46f6d_39 i (words check_aa8f62a46f6d_39 i) = .yes :=
  positive_iff check_aa8f62a46f6d_39 e i
example : tests check_aa8f62a46f6d_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第十一条（节选）　市大运河文化遗产保护规划应当主要包括以下内容：（一）大运河文化遗产的构成、现状评估；（二）分类分段分级保护的重点、标准和措施；
列举前两项分别核对
-/
def check_123e0dc55969_11 : Rule :=
  ⟨"市大运河文化遗产保护规划应当主要包括以下内容", .must, "大运河文化遗产的构成、现状评估", "分类分段分级保护的重点、标准和措施"⟩
theorem rule_123e0dc55969_11 (e : Evidence) (i : Position) :
    review check_123e0dc55969_11 e i = .fulfilled ↔
    e.applies check_123e0dc55969_11 i (words check_123e0dc55969_11 i) = .yes ∧
    e.fact check_123e0dc55969_11 i (words check_123e0dc55969_11 i) = .yes :=
  positive_iff check_123e0dc55969_11 e i
example : tests check_123e0dc55969_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第三十一条（节选）　特种设备安全监督管理部门应当对下列的电梯使用单位实施重点安全监督检查：（一）学校、幼儿园以及医院、车站、客运码头、商场、体育场馆、展览馆、公园等公众聚集场所的；（二）近二年发生过电梯事故并对事故负有责任的；
列举前两项分别核对
-/
def check_729e86370a9c_31 : Rule :=
  ⟨"特种设备安全监督管理部门应当对下列的电梯使用单位实施重点安全监督检查", .must, "学校、幼儿园以及医院、车站、客运码头、商场、体育场馆、展览馆、公园等公众聚集场所的", "近二年发生过电梯事故并对事故负有责任的"⟩
theorem rule_729e86370a9c_31 (e : Evidence) (i : Position) :
    review check_729e86370a9c_31 e i = .fulfilled ↔
    e.applies check_729e86370a9c_31 i (words check_729e86370a9c_31 i) = .yes ∧
    e.fact check_729e86370a9c_31 i (words check_729e86370a9c_31 i) = .yes :=
  positive_iff check_729e86370a9c_31 e i
example : tests check_729e86370a9c_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
