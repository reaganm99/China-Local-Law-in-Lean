import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第九条（节选）　市人民政府设立工业遗产保护专家委员会，由文物、工业、历史、文化、科技、规划、建筑、旅游和法律等方面专业人士组成，为工业遗产调查、认定、推荐申报工作提供咨询。
委员会的设立记录
-/
def check_217b2e9e0490_9 : Rule :=
  ⟨"市人民政府", "工业遗产保护专家委员会", .committee, false⟩
theorem rule_217b2e9e0490_9 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_217b2e9e0490_9 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "工业遗产保护专家委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_217b2e9e0490_9, recorded, h]
example : tests check_217b2e9e0490_9 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
