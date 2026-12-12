import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第十一条（节选）　城市风貌保护的内容包括：（一）海岸、海岛、海湾、海滩、礁石、岬角、潟湖、湿地以及山体、森林、古树名木、植被、河流、湖泊、温泉等要素构成的自然风貌；（二）各历史时期具有文化传承价值的城区、街区、村落和建筑物、构筑物、基础设施、名胜古迹、生产遗迹等人文风貌；
列举前两项归类核对
-/
def check_aa6d0d64f364_11 : Rule :=
  ⟨"城市风貌保护的内容包括", .member, "海岸、海岛、海湾、海滩、礁石、岬角、潟湖、湿地以及山体、森林、古树名木、植被、河流、湖泊、温泉等要素构成的自然风貌", "各历史时期具有文化传承价值的城区、街区、村落和建筑物、构筑物、基础设施、名胜古迹、生产遗迹等人文风貌"⟩
theorem rule_aa6d0d64f364_11 (e : Evidence) (i : Position) :
    review check_aa6d0d64f364_11 e i = .listed ↔
    e.applies check_aa6d0d64f364_11 i (words check_aa6d0d64f364_11 i) = .yes ∧
    e.fact check_aa6d0d64f364_11 i (words check_aa6d0d64f364_11 i) = .yes :=
  positive_iff check_aa6d0d64f364_11 e i
example : tests check_aa6d0d64f364_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第十五条（节选）　未被列入严格保护区域和限制开发区域的其他区域划定为优化利用区域，主要包括：（一）城镇建设用海区；（二）重点产业园区、产业集聚地；
列举前两项归类核对
-/
def check_329ec2c4b1d8_15 : Rule :=
  ⟨"未被列入严格保护区域和限制开发区域的其他区域划定为优化利用区域，主要包括", .member, "城镇建设用海区", "重点产业园区、产业集聚地"⟩
theorem rule_329ec2c4b1d8_15 (e : Evidence) (i : Position) :
    review check_329ec2c4b1d8_15 e i = .listed ↔
    e.applies check_329ec2c4b1d8_15 i (words check_329ec2c4b1d8_15 i) = .yes ∧
    e.fact check_329ec2c4b1d8_15 i (words check_329ec2c4b1d8_15 i) = .yes :=
  positive_iff check_329ec2c4b1d8_15 e i
example : tests check_329ec2c4b1d8_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
