import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第十条（节选）　县、乡两级人民政府要加强公办学前教育机构、乡（镇）中心学前教育机构和村级独立设置学前教育机构的建设。
地方措施的行为与目标分别核实
-/
def check_fa9cb7ce2361_10 : Rule :=
  ⟨"县、乡两级人民政府要", ["加强"], "公办学前教育机构、乡（镇）中心学前教育机构和村级独立设置学前教育机构的建设"⟩
theorem rule_fa9cb7ce2361_10 (e : Evidence) (f : String → Fact) :
    ((review check_fa9cb7ce2361_10 e).1 = .recorded ↔
      check_fa9cb7ce2361_10.verbs ≠ [] ∧ e.scope check_fa9cb7ce2361_10.context = .yes ∧
      e.sameSubject check_fa9cb7ce2361_10.subject = .yes ∧
      ∀ v ∈ check_fa9cb7ce2361_10.verbs, e.measure v check_fa9cb7ce2361_10.subject = .yes) ∧
    review check_fa9cb7ce2361_10 {e with outcome := f} = ((review check_fa9cb7ce2361_10 e).1, f check_fa9cb7ce2361_10.subject) :=
  ⟨recorded_iff check_fa9cb7ce2361_10 e, outcome_independent check_fa9cb7ce2361_10 e f⟩
example : tests check_fa9cb7ce2361_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第三十二条（节选）　各级人民政府要加强对植树造林工作的领导，确定提高森林覆盖率的奋斗目标，制定规划，明令公布，保证实施。
地方措施的行为与目标分别核实
-/
def check_686679d1da66_32 : Rule :=
  ⟨"各级人民政府要", ["加强"], "对植树造林工作的领导，确定提高森林覆盖率的奋斗目标，制定规划，明令公布，保证实施"⟩
theorem rule_686679d1da66_32 (e : Evidence) (f : String → Fact) :
    ((review check_686679d1da66_32 e).1 = .recorded ↔
      check_686679d1da66_32.verbs ≠ [] ∧ e.scope check_686679d1da66_32.context = .yes ∧
      e.sameSubject check_686679d1da66_32.subject = .yes ∧
      ∀ v ∈ check_686679d1da66_32.verbs, e.measure v check_686679d1da66_32.subject = .yes) ∧
    review check_686679d1da66_32 {e with outcome := f} = ((review check_686679d1da66_32 e).1, f check_686679d1da66_32.subject) :=
  ⟨recorded_iff check_686679d1da66_32 e, outcome_independent check_686679d1da66_32 e f⟩
example : tests check_686679d1da66_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
