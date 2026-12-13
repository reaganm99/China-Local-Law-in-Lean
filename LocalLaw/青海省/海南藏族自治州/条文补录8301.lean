import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第一条（节选）　为了促进清洁能源产业高质量发展，助力国家清洁能源产业高地建设，优化能源结构，保障能源安全，推进碳达峰碳中和，保护生态环境，推动经济社会绿色低碳转型和可持续发展，根据《中华人民共和国能源法》《青海省清洁能源产业发展促进条例》等法律、法规，结合自治州实际，制定本条例。
制定目的与混合依据核对
-/
def check_aa407425dced_1 : Rule :=
  ⟨"促进清洁能源产业高质量发展，助力国家清洁能源产业高地建设，优化能源结构，保障能源安全，推进碳达峰碳中和，保护生态环境，推动经济社会绿色低碳转型和可持续发展", ["中华人民共和国能源法", "青海省清洁能源产业发展促进条例"], some "等法律、法规", "结合自治州实际"⟩
theorem rule_aa407425dced_1 (e : Point → Fact) :
    review check_aa407425dced_1 e = .consistent ↔
    e (.aim check_aa407425dced_1.purpose) = .yes ∧ e (.localFacts check_aa407425dced_1.locality) = .yes ∧
    (∀ s ∈ check_aa407425dced_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_aa407425dced_1.general, e (.general s) = .yes) :=
  consistent_iff check_aa407425dced_1 e
example : tests check_aa407425dced_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第一条（节选）　为了加强城镇集中供热管理，规范供热用热行为，保障安全稳定供热，维护供热用热双方的合法权益，促进供热事业高质量发展，根据有关法律、法规，结合自治州实际，制定本条例。
制定目的与概括依据核对
-/
def check_9c863a61df97_1 : Rule :=
  ⟨"加强城镇集中供热管理，规范供热用热行为，保障安全稳定供热，维护供热用热双方的合法权益，促进供热事业高质量发展", [], some "有关法律、法规", "结合自治州实际"⟩
theorem rule_9c863a61df97_1 (e : Point → Fact) :
    review check_9c863a61df97_1 e = .consistent ↔
    e (.aim check_9c863a61df97_1.purpose) = .yes ∧ e (.localFacts check_9c863a61df97_1.locality) = .yes ∧
    (∀ s ∈ check_9c863a61df97_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9c863a61df97_1.general, e (.general s) = .yes) :=
  consistent_iff check_9c863a61df97_1 e
example : tests check_9c863a61df97_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
