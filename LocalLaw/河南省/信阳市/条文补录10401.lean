import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第三十四条（节选）　鼓励金融机构对传统村落保护项目提供信贷支持。
工作措施与目标分列核对
-/
def check_ef7065c37e97_34 : Rule :=
  ⟨"", ["鼓励"], "金融机构对传统村落保护项目提供信贷支持"⟩
theorem rule_ef7065c37e97_34 (e : Evidence) (f : String → Fact) :
    ((review check_ef7065c37e97_34 e).1 = .recorded ↔
      check_ef7065c37e97_34.verbs ≠ [] ∧ e.scope check_ef7065c37e97_34.context = .yes ∧
      e.sameSubject check_ef7065c37e97_34.subject = .yes ∧
      ∀ v ∈ check_ef7065c37e97_34.verbs, e.measure v check_ef7065c37e97_34.subject = .yes) ∧
    review check_ef7065c37e97_34 {e with outcome := f} = ((review check_ef7065c37e97_34 e).1, f check_ef7065c37e97_34.subject) :=
  ⟨recorded_iff check_ef7065c37e97_34 e, outcome_independent check_ef7065c37e97_34 e f⟩
example : tests check_ef7065c37e97_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第二十八条（节选）　市、县（区）人民政府应当加强对植树造林和城市绿化的指导，在物种选择和引进上，注重防控易产生飞絮的杨树、柳树等物种对大气的污染。
工作措施与目标分列核对
-/
def check_ea33ca1693db_28 : Rule :=
  ⟨"市、县（区）人民政府应当", ["加强"], "对植树造林和城市绿化的指导，在物种选择和引进上，注重防控易产生飞絮的杨树、柳树等物种对大气的污染"⟩
theorem rule_ea33ca1693db_28 (e : Evidence) (f : String → Fact) :
    ((review check_ea33ca1693db_28 e).1 = .recorded ↔
      check_ea33ca1693db_28.verbs ≠ [] ∧ e.scope check_ea33ca1693db_28.context = .yes ∧
      e.sameSubject check_ea33ca1693db_28.subject = .yes ∧
      ∀ v ∈ check_ea33ca1693db_28.verbs, e.measure v check_ea33ca1693db_28.subject = .yes) ∧
    review check_ea33ca1693db_28 {e with outcome := f} = ((review check_ea33ca1693db_28 e).1, f check_ea33ca1693db_28.subject) :=
  ⟨recorded_iff check_ea33ca1693db_28 e, outcome_independent check_ea33ca1693db_28 e f⟩
example : tests check_ea33ca1693db_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
