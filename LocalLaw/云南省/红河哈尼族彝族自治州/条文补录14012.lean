import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第八条（节选）　申报为非遗代表性传承人，应当符合下列条件：（一）遵纪守法，爱国敬业，诚信友善，德艺兼优；（二）熟练掌握其传承的非物质文化遗产；
列举前两项分别核对
-/
def check_9cd403870e4a_8 : Rule :=
  ⟨"申报为非遗代表性传承人，应当符合下列条件", .must, "遵纪守法，爱国敬业，诚信友善，德艺兼优", "熟练掌握其传承的非物质文化遗产"⟩
theorem rule_9cd403870e4a_8 (e : Evidence) (i : Position) :
    review check_9cd403870e4a_8 e i = .fulfilled ↔
    e.applies check_9cd403870e4a_8 i (words check_9cd403870e4a_8 i) = .yes ∧
    e.fact check_9cd403870e4a_8 i (words check_9cd403870e4a_8 i) = .yes :=
  positive_iff check_9cd403870e4a_8 e i
example : tests check_9cd403870e4a_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
