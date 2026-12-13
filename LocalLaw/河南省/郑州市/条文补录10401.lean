import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第八条（节选）　支持和推广智能化停车服务。
两项措施逐项核对
-/
def check_35b11c7e1a24_8 : Rule :=
  ⟨"", ["支持", "推广"], "智能化停车服务"⟩
theorem rule_35b11c7e1a24_8 (e : Evidence) (f : String → Fact) :
    ((review check_35b11c7e1a24_8 e).1 = .recorded ↔
      check_35b11c7e1a24_8.verbs ≠ [] ∧ e.scope check_35b11c7e1a24_8.context = .yes ∧
      e.sameSubject check_35b11c7e1a24_8.subject = .yes ∧
      ∀ v ∈ check_35b11c7e1a24_8.verbs, e.measure v check_35b11c7e1a24_8.subject = .yes) ∧
    review check_35b11c7e1a24_8 {e with outcome := f} = ((review check_35b11c7e1a24_8 e).1, f check_35b11c7e1a24_8.subject) :=
  ⟨recorded_iff check_35b11c7e1a24_8 e, outcome_independent check_35b11c7e1a24_8 e f⟩
example : tests check_35b11c7e1a24_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第十二条（节选）　市、县（市）、上街区自然资源和规划部门依法组织编制的控制性详细规划，是城市更新项目实施的规划依据。
工作措施与目标分列核对
-/
def check_acfc08276f16_12 : Rule :=
  ⟨"市、县（市）、上街区自然资源和规划部门依法", ["组织"], "编制的控制性详细规划，是城市更新项目实施的规划依据"⟩
theorem rule_acfc08276f16_12 (e : Evidence) (f : String → Fact) :
    ((review check_acfc08276f16_12 e).1 = .recorded ↔
      check_acfc08276f16_12.verbs ≠ [] ∧ e.scope check_acfc08276f16_12.context = .yes ∧
      e.sameSubject check_acfc08276f16_12.subject = .yes ∧
      ∀ v ∈ check_acfc08276f16_12.verbs, e.measure v check_acfc08276f16_12.subject = .yes) ∧
    review check_acfc08276f16_12 {e with outcome := f} = ((review check_acfc08276f16_12 e).1, f check_acfc08276f16_12.subject) :=
  ⟨recorded_iff check_acfc08276f16_12 e, outcome_independent check_acfc08276f16_12 e f⟩
example : tests check_acfc08276f16_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第二十四条（节选）　市、县（市）、区人民政府组织城市更新主管部门以及自然资源和规划、住房保障和房地产管理、财政等部门，研究制定推进城市更新项目的行政许可办理、用地安排、规划调整、融资扶持等政策措施。
工作措施与目标分列核对
-/
def check_acfc08276f16_24 : Rule :=
  ⟨"市、县（市）、区人民政府", ["组织"], "城市更新主管部门以及自然资源和规划、住房保障和房地产管理、财政等部门，研究制定推进城市更新项目的行政许可办理、用地安排、规划调整、融资扶持等政策措施"⟩
theorem rule_acfc08276f16_24 (e : Evidence) (f : String → Fact) :
    ((review check_acfc08276f16_24 e).1 = .recorded ↔
      check_acfc08276f16_24.verbs ≠ [] ∧ e.scope check_acfc08276f16_24.context = .yes ∧
      e.sameSubject check_acfc08276f16_24.subject = .yes ∧
      ∀ v ∈ check_acfc08276f16_24.verbs, e.measure v check_acfc08276f16_24.subject = .yes) ∧
    review check_acfc08276f16_24 {e with outcome := f} = ((review check_acfc08276f16_24 e).1, f check_acfc08276f16_24.subject) :=
  ⟨recorded_iff check_acfc08276f16_24 e, outcome_independent check_acfc08276f16_24 e f⟩
example : tests check_acfc08276f16_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第三十六条（节选）　市人民政府建立全市统一的城市更新信息系统。
工作措施与目标分列核对
-/
def check_acfc08276f16_36 : Rule :=
  ⟨"市人民政府", ["建立"], "全市统一的城市更新信息系统"⟩
theorem rule_acfc08276f16_36 (e : Evidence) (f : String → Fact) :
    ((review check_acfc08276f16_36 e).1 = .recorded ↔
      check_acfc08276f16_36.verbs ≠ [] ∧ e.scope check_acfc08276f16_36.context = .yes ∧
      e.sameSubject check_acfc08276f16_36.subject = .yes ∧
      ∀ v ∈ check_acfc08276f16_36.verbs, e.measure v check_acfc08276f16_36.subject = .yes) ∧
    review check_acfc08276f16_36 {e with outcome := f} = ((review check_acfc08276f16_36 e).1, f check_acfc08276f16_36.subject) :=
  ⟨recorded_iff check_acfc08276f16_36 e, outcome_independent check_acfc08276f16_36 e f⟩
example : tests check_acfc08276f16_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
