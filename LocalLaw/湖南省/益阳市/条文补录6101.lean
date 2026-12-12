import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第三条（节选）　本条例所称安化黑茶文化遗产，是指在安化黑茶长期生产经营实践中形成的、具有独特地理人文特性和历史文化科学价值的物质文化遗产和非物质文化遗产，包括：（一）属于不可移动文物的茶园、茶碑、茶亭、茶码头、茶道及风雨廊桥、茶行和其他与安化黑茶相关的重要史迹、代表性建筑等；（二）属于可移动文物的制茶运茶工具、茶包装、茶饮器具、茶籍等；
列举前两项归类核对
-/
def check_7b9782f5cf34_3 : Rule :=
  ⟨"本条例所称安化黑茶文化遗产，是指在安化黑茶长期生产经营实践中形成的、具有独特地理人文特性和历史文化科学价值的物质文化遗产和非物质文化遗产，包括", .member, "属于不可移动文物的茶园、茶碑、茶亭、茶码头、茶道及风雨廊桥、茶行和其他与安化黑茶相关的重要史迹、代表性建筑等", "属于可移动文物的制茶运茶工具、茶包装、茶饮器具、茶籍等"⟩
theorem rule_7b9782f5cf34_3 (e : Evidence) (i : Position) :
    review check_7b9782f5cf34_3 e i = .listed ↔
    e.applies check_7b9782f5cf34_3 i (words check_7b9782f5cf34_3 i) = .yes ∧
    e.fact check_7b9782f5cf34_3 i (words check_7b9782f5cf34_3 i) = .yes :=
  positive_iff check_7b9782f5cf34_3 e i
example : tests check_7b9782f5cf34_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
