import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第十四条（节选）　业主人数较少且经全体业主一致同意，决定不成立业主大会的，由全体业主共同履行业主大会、业主委员会职责。
明示前提的承办核对
-/
def check_7e556fc8ed1b_14 : Rule :=
  ⟨"业主人数较少且经全体业主一致同意，决定不成立业主大会的", .ifCase, "全体业主共同履行业主大会、业主委员会职责"⟩
theorem rule_7e556fc8ed1b_14 (e : Evidence) :
    review check_7e556fc8ed1b_14 e = .recorded ↔ e.scope check_7e556fc8ed1b_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7e556fc8ed1b_14 e = .yes ∧ e.office check_7e556fc8ed1b_14.handling = .yes ∧
      e.action check_7e556fc8ed1b_14.handling = .yes :=
  recorded_iff check_7e556fc8ed1b_14 e
example : tests check_7e556fc8ed1b_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第十条（节选）　向本市中心城区供水的集中式饮用水水源地的专项保护规划，由市人民政府生态环境主管部门会同同级有关主管部门商集中式饮用水水源地所在地区县人民政府编制，报市人民政府批准。
明列事项的承办核对
-/
def check_82603b88909e_10 : Rule :=
  ⟨"向本市中心城区供水的集中式饮用水水源地的专项保护规划", .matter, "市人民政府生态环境主管部门会同同级有关主管部门商集中式饮用水水源地所在地区县人民政府编制，报市人民政府批准"⟩
theorem rule_82603b88909e_10 (e : Evidence) :
    review check_82603b88909e_10 e = .recorded ↔ e.scope check_82603b88909e_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_82603b88909e_10 e = .yes ∧ e.office check_82603b88909e_10.handling = .yes ∧
      e.action check_82603b88909e_10.handling = .yes :=
  recorded_iff check_82603b88909e_10 e
example : tests check_82603b88909e_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
