import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第四条（节选）　本条例所称地名包括：（一）山、河、湖、湿地等自然地理实体名称；（二）区（市）县、镇（街道）等行政区域名称和区（市）县人民政府派出机构所辖区域名称，以及村、社区、区片等名称；
列举前两项归类核对
-/
def check_9d4a7a2729ee_4 : Rule :=
  ⟨"本条例所称地名包括", .member, "山、河、湖、湿地等自然地理实体名称", "区（市）县、镇（街道）等行政区域名称和区（市）县人民政府派出机构所辖区域名称，以及村、社区、区片等名称"⟩
theorem rule_9d4a7a2729ee_4 (e : Evidence) (i : Position) :
    review check_9d4a7a2729ee_4 e i = .listed ↔
    e.applies check_9d4a7a2729ee_4 i (words check_9d4a7a2729ee_4 i) = .yes ∧
    e.fact check_9d4a7a2729ee_4 i (words check_9d4a7a2729ee_4 i) = .yes :=
  positive_iff check_9d4a7a2729ee_4 e i
example : tests check_9d4a7a2729ee_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第三条（节选）　包括：（一）宝墩遗址、郫县古城遗址、鱼凫村遗址、芒城村遗址、双河遗址、紫竹遗址、盐店遗址、高山城址等成都平原史前城址群；（二）成都十二桥遗址、金沙遗址、成都古蜀船棺合葬墓等古蜀文化遗址群；
列举前两项归类核对
-/
def check_0dc2fec6ae05_3 : Rule :=
  ⟨"包括", .member, "宝墩遗址、郫县古城遗址、鱼凫村遗址、芒城村遗址、双河遗址、紫竹遗址、盐店遗址、高山城址等成都平原史前城址群", "成都十二桥遗址、金沙遗址、成都古蜀船棺合葬墓等古蜀文化遗址群"⟩
theorem rule_0dc2fec6ae05_3 (e : Evidence) (i : Position) :
    review check_0dc2fec6ae05_3 e i = .listed ↔
    e.applies check_0dc2fec6ae05_3 i (words check_0dc2fec6ae05_3 i) = .yes ∧
    e.fact check_0dc2fec6ae05_3 i (words check_0dc2fec6ae05_3 i) = .yes :=
  positive_iff check_0dc2fec6ae05_3 e i
example : tests check_0dc2fec6ae05_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
