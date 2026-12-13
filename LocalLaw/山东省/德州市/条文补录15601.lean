import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第六条（节选）　积极发展智慧供热，加快智慧供热系统建设，提高供热用热的智能化水平。
地方行动与政策成效分开记录
-/
def check_43aa2e61ea56_6 : Rule :=
  ⟨"积极", ["发展"], "智慧供热，加快智慧供热系统建设，提高供热用热的智能化水平"⟩
theorem rule_43aa2e61ea56_6 (e : Evidence) (f : String → Fact) :
    ((review check_43aa2e61ea56_6 e).1 = .recorded ↔
      check_43aa2e61ea56_6.verbs ≠ [] ∧ e.scope check_43aa2e61ea56_6.context = .yes ∧
      e.sameSubject check_43aa2e61ea56_6.subject = .yes ∧
      ∀ v ∈ check_43aa2e61ea56_6.verbs, e.measure v check_43aa2e61ea56_6.subject = .yes) ∧
    review check_43aa2e61ea56_6 {e with outcome := f} = ((review check_43aa2e61ea56_6 e).1, f check_43aa2e61ea56_6.subject) :=
  ⟨recorded_iff check_43aa2e61ea56_6 e, outcome_independent check_43aa2e61ea56_6 e f⟩
example : tests check_43aa2e61ea56_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第四十条（节选）　推动体育、文化和旅游融合发展，用好黄河大运河连通廊道，支持推广冰雪运动、户外运动、水上运动、汽车摩托车等体育旅游项目，推动体育产业示范基地建设，培育体育旅游精品赛事，打造体育旅游精品线路。
地方行动与政策成效分开记录
-/
def check_01a8c92a13f5_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "体育、文化和旅游融合发展，用好黄河大运河连通廊道，支持推广冰雪运动、户外运动、水上运动、汽车摩托车等体育旅游项目，推动体育产业示范基地建设，培育体育旅游精品赛事，打造体育旅游精品线路"⟩
theorem rule_01a8c92a13f5_40 (e : Evidence) (f : String → Fact) :
    ((review check_01a8c92a13f5_40 e).1 = .recorded ↔
      check_01a8c92a13f5_40.verbs ≠ [] ∧ e.scope check_01a8c92a13f5_40.context = .yes ∧
      e.sameSubject check_01a8c92a13f5_40.subject = .yes ∧
      ∀ v ∈ check_01a8c92a13f5_40.verbs, e.measure v check_01a8c92a13f5_40.subject = .yes) ∧
    review check_01a8c92a13f5_40 {e with outcome := f} = ((review check_01a8c92a13f5_40 e).1, f check_01a8c92a13f5_40.subject) :=
  ⟨recorded_iff check_01a8c92a13f5_40 e, outcome_independent check_01a8c92a13f5_40 e f⟩
example : tests check_01a8c92a13f5_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
