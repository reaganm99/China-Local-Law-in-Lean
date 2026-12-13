import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第十三条（节选）　现有公办中小学校、幼儿园停办、合并、分立或者搬迁，需要对建设用地进行调整的，由市、旗区人民政府教育主管部门会同自然资源、财政等有关部门根据中小学校、幼儿园布局专项规划提出调整方案，报本级人民政府批准。
明示前提的承办核对
-/
def check_b76a7efce8a9_13 : Rule :=
  ⟨"现有公办中小学校、幼儿园停办、合并、分立或者搬迁，需要对建设用地进行调整的", .ifCase, "市、旗区人民政府教育主管部门会同自然资源、财政等有关部门根据中小学校、幼儿园布局专项规划提出调整方案，报本级人民政府批准"⟩
theorem rule_b76a7efce8a9_13 (e : Evidence) :
    review check_b76a7efce8a9_13 e = .recorded ↔ e.scope check_b76a7efce8a9_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b76a7efce8a9_13 e = .yes ∧ e.office check_b76a7efce8a9_13.handling = .yes ∧
      e.action check_b76a7efce8a9_13.handling = .yes :=
  recorded_iff check_b76a7efce8a9_13 e
example : tests check_b76a7efce8a9_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第三十八条（节选）　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告，由分组会议或者联组会议对地方性法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_9a8ce6c14dde_38 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告", .matter, "分组会议或者联组会议对地方性法规草案修改稿进行审议"⟩
theorem rule_9a8ce6c14dde_38 (e : Evidence) :
    review check_9a8ce6c14dde_38 e = .recorded ↔ e.scope check_9a8ce6c14dde_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9a8ce6c14dde_38 e = .yes ∧ e.office check_9a8ce6c14dde_38.handling = .yes ∧
      e.action check_9a8ce6c14dde_38.handling = .yes :=
  recorded_iff check_9a8ce6c14dde_38 e
example : tests check_9a8ce6c14dde_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第三十九条（节选）　常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改稿修改情况的报告，由分组会议对地方性法规草案第二次修改稿进行审议。
明列事项的承办核对
-/
def check_9a8ce6c14dde_39 : Rule :=
  ⟨"常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改稿修改情况的报告", .matter, "分组会议对地方性法规草案第二次修改稿进行审议"⟩
theorem rule_9a8ce6c14dde_39 (e : Evidence) :
    review check_9a8ce6c14dde_39 e = .recorded ↔ e.scope check_9a8ce6c14dde_39.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9a8ce6c14dde_39 e = .yes ∧ e.office check_9a8ce6c14dde_39.handling = .yes ∧
      e.action check_9a8ce6c14dde_39.handling = .yes :=
  recorded_iff check_9a8ce6c14dde_39 e
example : tests check_9a8ce6c14dde_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
