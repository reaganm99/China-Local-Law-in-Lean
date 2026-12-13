import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第四十九条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_0e16491dc8bb_49 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议修改，提出地方性法规解释草案表决稿"⟩
theorem rule_0e16491dc8bb_49 (e : Evidence) :
    review check_0e16491dc8bb_49 e = .recorded ↔ e.scope check_0e16491dc8bb_49.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0e16491dc8bb_49 e = .yes ∧ e.record check_0e16491dc8bb_49.action = .yes ∧
      e.follows check_0e16491dc8bb_49.basis check_0e16491dc8bb_49.action = .yes :=
  recorded_iff check_0e16491dc8bb_49 e
example : tests check_0e16491dc8bb_49 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第十九条（节选）　鼓励老年人家庭进行日常生活设施适老化、无障碍改造，符合条件的，按照规定给予补贴，具体补贴办法由市、区（县）人民政府制定。
明示办理依据和办理记录
-/
def check_794d13e6434f_19 : Rule :=
  ⟨"鼓励老年人家庭进行日常生活设施适老化、无障碍改造，符合条件的，", .standard, "按照规定", "给予补贴，具体补贴办法由市、区（县）人民政府制定"⟩
theorem rule_794d13e6434f_19 (e : Evidence) :
    review check_794d13e6434f_19 e = .recorded ↔ e.scope check_794d13e6434f_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_794d13e6434f_19 e = .yes ∧ e.record check_794d13e6434f_19.action = .yes ∧
      e.follows check_794d13e6434f_19.basis check_794d13e6434f_19.action = .yes :=
  recorded_iff check_794d13e6434f_19 e
example : tests check_794d13e6434f_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第五条（节选）　市、区（县）人民政府确定的政务服务管理机构负责统筹本行政区域内经营主体政务服务工作，发展和改革、自然资源、生态环境、住房和建设、市场监督管理、人力资源和社会保障等（以下统称为政务服务部门）按照各自职责做好经营主体政务服务工作。
授权范围和办理记录
-/
def check_b0f68332bc60_5 : Rule :=
  ⟨"市、区（县）人民政府确定的政务服务管理机构负责统筹本行政区域内经营主体政务服务工作，发展和改革、自然资源、生态环境、住房和建设、市场监督管理、人力资源和社会保障等（以下统称为政务服务部门）", .authorization, "按照各自职责", "做好经营主体政务服务工作"⟩
theorem rule_b0f68332bc60_5 (e : Evidence) :
    review check_b0f68332bc60_5 e = .recorded ↔ e.scope check_b0f68332bc60_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b0f68332bc60_5 e = .yes ∧ e.record check_b0f68332bc60_5.action = .yes ∧
      e.follows check_b0f68332bc60_5.basis check_b0f68332bc60_5.action = .yes :=
  recorded_iff check_b0f68332bc60_5 e
example : tests check_b0f68332bc60_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
