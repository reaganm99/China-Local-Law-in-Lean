import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第四十一条（节选）　遗弃、逃逸的犬只在遗弃、逃逸期间造成他人损害的，由犬只原饲养人或者管理人依法承担相应的法律责任。
明示前提的承办核对
-/
def check_97f30cab418c_41 : Rule :=
  ⟨"遗弃、逃逸的犬只在遗弃、逃逸期间造成他人损害的", .ifCase, "犬只原饲养人或者管理人依法承担相应的法律责任"⟩
theorem rule_97f30cab418c_41 (e : Evidence) :
    review check_97f30cab418c_41 e = .recorded ↔ e.scope check_97f30cab418c_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_97f30cab418c_41 e = .yes ∧ e.office check_97f30cab418c_41.handling = .yes ∧
      e.action check_97f30cab418c_41.handling = .yes :=
  recorded_iff check_97f30cab418c_41 e
example : tests check_97f30cab418c_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
