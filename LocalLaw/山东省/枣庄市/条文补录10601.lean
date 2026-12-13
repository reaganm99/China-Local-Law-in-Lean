import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第二十二条（节选）　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，向主席团提出地方性法规草案表决稿。
明列事项的承办核对
-/
def check_1a1ff0c24bb8_22 : Rule :=
  ⟨"地方性法规草案修改稿经各代表团审议", .matter, "法制委员会根据各代表团的审议意见进行修改，向主席团提出地方性法规草案表决稿"⟩
theorem rule_1a1ff0c24bb8_22 (e : Evidence) :
    review check_1a1ff0c24bb8_22 e = .recorded ↔ e.scope check_1a1ff0c24bb8_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1a1ff0c24bb8_22 e = .yes ∧ e.office check_1a1ff0c24bb8_22.handling = .yes ∧
      e.action check_1a1ff0c24bb8_22.handling = .yes :=
  recorded_iff check_1a1ff0c24bb8_22 e
example : tests check_1a1ff0c24bb8_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第二十五条（节选）　保护责任人无法确定的，由市、区（市）人民政府指定。
明示前提的承办核对
-/
def check_fbddfb168f8a_25 : Rule :=
  ⟨"保护责任人无法确定的", .ifCase, "市、区（市）人民政府指定"⟩
theorem rule_fbddfb168f8a_25 (e : Evidence) :
    review check_fbddfb168f8a_25 e = .recorded ↔ e.scope check_fbddfb168f8a_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fbddfb168f8a_25 e = .yes ∧ e.office check_fbddfb168f8a_25.handling = .yes ∧
      e.action check_fbddfb168f8a_25.handling = .yes :=
  recorded_iff check_fbddfb168f8a_25 e
example : tests check_fbddfb168f8a_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第二十八条（节选）　破损山体修复治理竣工验收后，由所在区（市）人民政府、枣庄高新区管委会或者相关权属单位做好后期管护工作。
所列节点之后的承办核对
-/
def check_0970d1bafc92_28 : Rule :=
  ⟨"破损山体修复治理竣工验收后", .later, "所在区（市）人民政府、枣庄高新区管委会或者相关权属单位做好后期管护工作"⟩
theorem rule_0970d1bafc92_28 (e : Evidence) :
    review check_0970d1bafc92_28 e = .recorded ↔ e.scope check_0970d1bafc92_28.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0970d1bafc92_28 e = .yes ∧ e.office check_0970d1bafc92_28.handling = .yes ∧
      e.action check_0970d1bafc92_28.handling = .yes :=
  recorded_iff check_0970d1bafc92_28 e
example : tests check_0970d1bafc92_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第三十三条（节选）　管道燃气居民用户燃气灶具前燃气设施、连接软管的维护和更新，由燃气经营企业按照国家标准实施，费用纳入燃气配气成本。
明列事项的承办核对
-/
def check_82a418a2be96_33 : Rule :=
  ⟨"管道燃气居民用户燃气灶具前燃气设施、连接软管的维护和更新", .matter, "燃气经营企业按照国家标准实施，费用纳入燃气配气成本"⟩
theorem rule_82a418a2be96_33 (e : Evidence) :
    review check_82a418a2be96_33 e = .recorded ↔ e.scope check_82a418a2be96_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_82a418a2be96_33 e = .yes ∧ e.office check_82a418a2be96_33.handling = .yes ∧
      e.action check_82a418a2be96_33.handling = .yes :=
  recorded_iff check_82a418a2be96_33 e
example : tests check_82a418a2be96_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
