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
第十条（节选）　建立市级传统村落名录。
地方行动与政策成效分开记录
-/
def check_ef7065c37e97_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "市级传统村落名录"⟩
theorem rule_ef7065c37e97_10 (e : Evidence) (f : String → Fact) :
    ((review check_ef7065c37e97_10 e).1 = .recorded ↔
      check_ef7065c37e97_10.verbs ≠ [] ∧ e.scope check_ef7065c37e97_10.context = .yes ∧
      e.sameSubject check_ef7065c37e97_10.subject = .yes ∧
      ∀ v ∈ check_ef7065c37e97_10.verbs, e.measure v check_ef7065c37e97_10.subject = .yes) ∧
    review check_ef7065c37e97_10 {e with outcome := f} = ((review check_ef7065c37e97_10 e).1, f check_ef7065c37e97_10.subject) :=
  ⟨recorded_iff check_ef7065c37e97_10 e, outcome_independent check_ef7065c37e97_10 e f⟩
example : tests check_ef7065c37e97_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第二十二条（节选）　推进符合农村特点和村民习惯、简便易行的农村生活垃圾源头分类减量处理模式。
地方行动与政策成效分开记录
-/
def check_37343e54f7f2_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "符合农村特点和村民习惯、简便易行的农村生活垃圾源头分类减量处理模式"⟩
theorem rule_37343e54f7f2_22 (e : Evidence) (f : String → Fact) :
    ((review check_37343e54f7f2_22 e).1 = .recorded ↔
      check_37343e54f7f2_22.verbs ≠ [] ∧ e.scope check_37343e54f7f2_22.context = .yes ∧
      e.sameSubject check_37343e54f7f2_22.subject = .yes ∧
      ∀ v ∈ check_37343e54f7f2_22.verbs, e.measure v check_37343e54f7f2_22.subject = .yes) ∧
    review check_37343e54f7f2_22 {e with outcome := f} = ((review check_37343e54f7f2_22 e).1, f check_37343e54f7f2_22.subject) :=
  ⟨recorded_iff check_37343e54f7f2_22 e, outcome_independent check_37343e54f7f2_22 e f⟩
example : tests check_37343e54f7f2_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第二十三条（节选）　建立跨区域通办工作机制，拓展通办区域范围，优化异地代收代办、多地联办服务，推进更多需求量大、覆盖面广、办理频次高的政务服务事项实现跨省通办、省内通办、市域通办。
地方行动与政策成效分开记录
-/
def check_1b4553b9c3f5_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "跨区域通办工作机制，拓展通办区域范围，优化异地代收代办、多地联办服务，推进更多需求量大、覆盖面广、办理频次高的政务服务事项实现跨省通办、省内通办、市域通办"⟩
theorem rule_1b4553b9c3f5_23 (e : Evidence) (f : String → Fact) :
    ((review check_1b4553b9c3f5_23 e).1 = .recorded ↔
      check_1b4553b9c3f5_23.verbs ≠ [] ∧ e.scope check_1b4553b9c3f5_23.context = .yes ∧
      e.sameSubject check_1b4553b9c3f5_23.subject = .yes ∧
      ∀ v ∈ check_1b4553b9c3f5_23.verbs, e.measure v check_1b4553b9c3f5_23.subject = .yes) ∧
    review check_1b4553b9c3f5_23 {e with outcome := f} = ((review check_1b4553b9c3f5_23 e).1, f check_1b4553b9c3f5_23.subject) :=
  ⟨recorded_iff check_1b4553b9c3f5_23 e, outcome_independent check_1b4553b9c3f5_23 e f⟩
example : tests check_1b4553b9c3f5_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第二十八条（节选）　建立完善免申即享服务平台，推动惠企政策、惠民政策、人才政策、招商政策、金融服务政策等免申即享。
地方行动与政策成效分开记录
-/
def check_1b4553b9c3f5_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "完善免申即享服务平台，推动惠企政策、惠民政策、人才政策、招商政策、金融服务政策等免申即享"⟩
theorem rule_1b4553b9c3f5_28 (e : Evidence) (f : String → Fact) :
    ((review check_1b4553b9c3f5_28 e).1 = .recorded ↔
      check_1b4553b9c3f5_28.verbs ≠ [] ∧ e.scope check_1b4553b9c3f5_28.context = .yes ∧
      e.sameSubject check_1b4553b9c3f5_28.subject = .yes ∧
      ∀ v ∈ check_1b4553b9c3f5_28.verbs, e.measure v check_1b4553b9c3f5_28.subject = .yes) ∧
    review check_1b4553b9c3f5_28 {e with outcome := f} = ((review check_1b4553b9c3f5_28 e).1, f check_1b4553b9c3f5_28.subject) :=
  ⟨recorded_iff check_1b4553b9c3f5_28 e, outcome_independent check_1b4553b9c3f5_28 e f⟩
example : tests check_1b4553b9c3f5_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
