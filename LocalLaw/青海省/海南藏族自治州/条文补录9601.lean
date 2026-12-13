import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第四条（节选）　发展清洁能源产业应当正确处理高质量发展和高水平保护的关系，严格落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单的管控要求，统筹推进生态环境保护和清洁能源产业发展。
核对同一事项的多项行动记录
-/
def check_aa407425dced_4 : Rule :=
  ⟨"发展清洁能源产业应当", ["正确处理高质量发展和高水平保护的关系", "严格落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单的管控要求", "统筹推进生态环境保护和清洁能源产业发展"]⟩
theorem rule_aa407425dced_4 (e : Evidence) :
    (review check_aa407425dced_4 e = .supported ↔
      check_aa407425dced_4.actions ≠ [] ∧ e.scope check_aa407425dced_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aa407425dced_4.actions, e.action s = .yes) ∧
    (review check_aa407425dced_4 e = .gap ↔
      check_aa407425dced_4.actions ≠ [] ∧ e.scope check_aa407425dced_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aa407425dced_4.actions, e.action s = .no) :=
  outcomes check_aa407425dced_4 e
example : tests check_aa407425dced_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第二十条（节选）　自治州、县人民政府应当有序推动清洁能源电力参与电力市场交易和绿电认证，支持清洁能源发电企业、电力用户参与绿电交易和绿证交易。
核对同一事项的多项行动记录
-/
def check_aa407425dced_20 : Rule :=
  ⟨"自治州、县人民政府应当", ["有序推动清洁能源电力参与电力市场交易和绿电认证", "支持清洁能源发电企业、电力用户参与绿电交易和绿证交易"]⟩
theorem rule_aa407425dced_20 (e : Evidence) :
    (review check_aa407425dced_20 e = .supported ↔
      check_aa407425dced_20.actions ≠ [] ∧ e.scope check_aa407425dced_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aa407425dced_20.actions, e.action s = .yes) ∧
    (review check_aa407425dced_20 e = .gap ↔
      check_aa407425dced_20.actions ≠ [] ∧ e.scope check_aa407425dced_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aa407425dced_20.actions, e.action s = .no) :=
  outcomes check_aa407425dced_20 e
example : tests check_aa407425dced_20 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
