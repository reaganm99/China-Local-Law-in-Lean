import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第六条（节选）　市、区县残疾人联合会代表残疾人共同利益，维护残疾人合法权益；
地方治理明确措施的记录
-/
def check_1f90cda263ef_6 : Rule :=
  ⟨"市、区县残疾人联合会代表残疾人共同利益，", ["维护"], "残疾人合法权益"⟩
theorem rule_1f90cda263ef_6 (e : Evidence) (f : String → Fact) :
    ((review check_1f90cda263ef_6 e).1 = .recorded ↔
      check_1f90cda263ef_6.verbs ≠ [] ∧ e.scope check_1f90cda263ef_6.context = .yes ∧
      e.sameSubject check_1f90cda263ef_6.subject = .yes ∧
      ∀ v ∈ check_1f90cda263ef_6.verbs, e.measure v check_1f90cda263ef_6.subject = .yes) ∧
    review check_1f90cda263ef_6 {e with outcome := f} = ((review check_1f90cda263ef_6 e).1, f check_1f90cda263ef_6.subject) :=
  ⟨recorded_iff check_1f90cda263ef_6 e, outcome_independent check_1f90cda263ef_6 e f⟩
example : tests check_1f90cda263ef_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第十七条（节选）　本市对水源涵养区和具有天然下种或者萌芽、萌蘖能力的疏林地、灌丛地、采伐迹地、火烧迹地、人工造林难以成林的高山、陡坡、岩石裸露的宜林地、水土流失区，以及新造幼林地和未成林造林地，实行封山育林。
地方治理明确措施的记录
-/
def check_600cb1eb0c98_17 : Rule :=
  ⟨"本市对水源涵养区和具有天然下种或者萌芽、萌蘖能力的疏林地、灌丛地、采伐迹地、火烧迹地、人工造林难以成林的高山、陡坡、岩石裸露的宜林地、水土流失区，以及新造幼林地和未成林造林地，", ["实行"], "封山育林"⟩
theorem rule_600cb1eb0c98_17 (e : Evidence) (f : String → Fact) :
    ((review check_600cb1eb0c98_17 e).1 = .recorded ↔
      check_600cb1eb0c98_17.verbs ≠ [] ∧ e.scope check_600cb1eb0c98_17.context = .yes ∧
      e.sameSubject check_600cb1eb0c98_17.subject = .yes ∧
      ∀ v ∈ check_600cb1eb0c98_17.verbs, e.measure v check_600cb1eb0c98_17.subject = .yes) ∧
    review check_600cb1eb0c98_17 {e with outcome := f} = ((review check_600cb1eb0c98_17 e).1, f check_600cb1eb0c98_17.subject) :=
  ⟨recorded_iff check_600cb1eb0c98_17 e, outcome_independent check_600cb1eb0c98_17 e f⟩
example : tests check_600cb1eb0c98_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第六条（节选）　实施城市公共交通优先发展战略，统筹规划建设机动车、非机动车和人行道交通系统，合理配置道路交通资源。
地方治理明确措施的记录
-/
def check_4e3e1f2a03cc_6 : Rule :=
  ⟨"实施城市公共交通优先发展战略，", ["统筹"], "规划建设机动车、非机动车和人行道交通系统"⟩
theorem rule_4e3e1f2a03cc_6 (e : Evidence) (f : String → Fact) :
    ((review check_4e3e1f2a03cc_6 e).1 = .recorded ↔
      check_4e3e1f2a03cc_6.verbs ≠ [] ∧ e.scope check_4e3e1f2a03cc_6.context = .yes ∧
      e.sameSubject check_4e3e1f2a03cc_6.subject = .yes ∧
      ∀ v ∈ check_4e3e1f2a03cc_6.verbs, e.measure v check_4e3e1f2a03cc_6.subject = .yes) ∧
    review check_4e3e1f2a03cc_6 {e with outcome := f} = ((review check_4e3e1f2a03cc_6 e).1, f check_4e3e1f2a03cc_6.subject) :=
  ⟨recorded_iff check_4e3e1f2a03cc_6 e, outcome_independent check_4e3e1f2a03cc_6 e f⟩
example : tests check_4e3e1f2a03cc_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
