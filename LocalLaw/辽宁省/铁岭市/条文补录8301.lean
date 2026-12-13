import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第一条（节选）　为了加强城市机动车停车设施的规划、建设、使用、管理，规范城市机动车停车行为，维护城市机动车停车秩序，优化停车设施配置，改善城市交通环境，促进城市交通协调发展，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b2fa615ae99b_1 : Rule :=
  ⟨"加强城市机动车停车设施的规划、建设、使用、管理，规范城市机动车停车行为，维护城市机动车停车秩序，优化停车设施配置，改善城市交通环境，促进城市交通协调发展", ["中华人民共和国道路交通安全法", "中华人民共和国城乡规划法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_b2fa615ae99b_1 (e : Point → Fact) :
    review check_b2fa615ae99b_1 e = .consistent ↔
    e (.aim check_b2fa615ae99b_1.purpose) = .yes ∧ e (.localFacts check_b2fa615ae99b_1.locality) = .yes ∧
    (∀ s ∈ check_b2fa615ae99b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b2fa615ae99b_1.general, e (.general s) = .yes) :=
  consistent_iff check_b2fa615ae99b_1 e
example : tests check_b2fa615ae99b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第一条（节选）　为了促进新能源开发利用，保障能源安全，保护生态环境，推进碳达峰碳中和，推动经济社会绿色低碳转型，实现高质量发展，根据《中华人民共和国能源法》、《中华人民共和国可再生能源法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4799a4c8793f_1 : Rule :=
  ⟨"促进新能源开发利用，保障能源安全，保护生态环境，推进碳达峰碳中和，推动经济社会绿色低碳转型，实现高质量发展", ["中华人民共和国能源法", "中华人民共和国可再生能源法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_4799a4c8793f_1 (e : Point → Fact) :
    review check_4799a4c8793f_1 e = .consistent ↔
    e (.aim check_4799a4c8793f_1.purpose) = .yes ∧ e (.localFacts check_4799a4c8793f_1.locality) = .yes ∧
    (∀ s ∈ check_4799a4c8793f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4799a4c8793f_1.general, e (.general s) = .yes) :=
  consistent_iff check_4799a4c8793f_1 e
example : tests check_4799a4c8793f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
