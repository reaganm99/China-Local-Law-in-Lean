import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第四十四条（节选）　承担社会公共管理职能的开发区、新区等各类功能区，按照各自职责权限，做好本区域内供热以及相关活动的监督管理工作。
授权范围和办理记录
-/
def check_48a761f06ac4_44 : Rule :=
  ⟨"承担社会公共管理职能的开发区、新区等各类功能区，", .authorization, "按照各自职责权限", "做好本区域内供热以及相关活动的监督管理工作"⟩
theorem rule_48a761f06ac4_44 (e : Evidence) :
    review check_48a761f06ac4_44 e = .recorded ↔ e.scope check_48a761f06ac4_44.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_48a761f06ac4_44 e = .yes ∧ e.record check_48a761f06ac4_44.action = .yes ∧
      e.follows check_48a761f06ac4_44.basis check_48a761f06ac4_44.action = .yes :=
  recorded_iff check_48a761f06ac4_44 e
example : tests check_48a761f06ac4_44 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第四十七条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_a839ff582847_47 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_a839ff582847_47 (e : Evidence) :
    review check_a839ff582847_47 e = .recorded ↔ e.scope check_a839ff582847_47.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a839ff582847_47 e = .yes ∧ e.record check_a839ff582847_47.action = .yes ∧
      e.follows check_a839ff582847_47.basis check_a839ff582847_47.action = .yes :=
  recorded_iff check_a839ff582847_47 e
example : tests check_a839ff582847_47 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
