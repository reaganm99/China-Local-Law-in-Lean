import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第七条（节选）　鼓励各类组织和个人通过投资、捐赠、捐助、志愿服务等方式提供、参与或者支持居家社区养老服务。
工作措施与目标分列核对
-/
def check_0f3e22b9d0dd_7 : Rule :=
  ⟨"", ["鼓励"], "各类组织和个人通过投资、捐赠、捐助、志愿服务等方式提供、参与或者支持居家社区养老服务"⟩
theorem rule_0f3e22b9d0dd_7 (e : Evidence) (f : String → Fact) :
    ((review check_0f3e22b9d0dd_7 e).1 = .recorded ↔
      check_0f3e22b9d0dd_7.verbs ≠ [] ∧ e.scope check_0f3e22b9d0dd_7.context = .yes ∧
      e.sameSubject check_0f3e22b9d0dd_7.subject = .yes ∧
      ∀ v ∈ check_0f3e22b9d0dd_7.verbs, e.measure v check_0f3e22b9d0dd_7.subject = .yes) ∧
    review check_0f3e22b9d0dd_7 {e with outcome := f} = ((review check_0f3e22b9d0dd_7 e).1, f check_0f3e22b9d0dd_7.subject) :=
  ⟨recorded_iff check_0f3e22b9d0dd_7 e, outcome_independent check_0f3e22b9d0dd_7 e f⟩
example : tests check_0f3e22b9d0dd_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当组织相关部门定期对政策兑现事项涉及的优惠政策和产业促进政策进行评估，及时更新政策兑现事项清单，并对相关部门的政策兑现事项实施监督考核。
工作措施与目标分列核对
-/
def check_d835a1b409e5_33 : Rule :=
  ⟨"市、县（市、区）人民政府应当", ["组织"], "相关部门定期对政策兑现事项涉及的优惠政策和产业促进政策进行评估，及时更新政策兑现事项清单，并对相关部门的政策兑现事项实施监督考核"⟩
theorem rule_d835a1b409e5_33 (e : Evidence) (f : String → Fact) :
    ((review check_d835a1b409e5_33 e).1 = .recorded ↔
      check_d835a1b409e5_33.verbs ≠ [] ∧ e.scope check_d835a1b409e5_33.context = .yes ∧
      e.sameSubject check_d835a1b409e5_33.subject = .yes ∧
      ∀ v ∈ check_d835a1b409e5_33.verbs, e.measure v check_d835a1b409e5_33.subject = .yes) ∧
    review check_d835a1b409e5_33 {e with outcome := f} = ((review check_d835a1b409e5_33 e).1, f check_d835a1b409e5_33.subject) :=
  ⟨recorded_iff check_d835a1b409e5_33 e, outcome_independent check_d835a1b409e5_33 e f⟩
example : tests check_d835a1b409e5_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文节选
第八条（节选）　支持和推广餐厨垃圾资源化利用方面先进适用技术、工艺、设备的研发和应用，鼓励和支持符合标准的餐厨垃圾资源化利用产品的推广应用。
两项措施逐项核对
-/
def check_e2ec6d5a174b_8 : Rule :=
  ⟨"", ["支持", "推广"], "餐厨垃圾资源化利用方面先进适用技术、工艺、设备的研发和应用，鼓励和支持符合标准的餐厨垃圾资源化利用产品的推广应用"⟩
theorem rule_e2ec6d5a174b_8 (e : Evidence) (f : String → Fact) :
    ((review check_e2ec6d5a174b_8 e).1 = .recorded ↔
      check_e2ec6d5a174b_8.verbs ≠ [] ∧ e.scope check_e2ec6d5a174b_8.context = .yes ∧
      e.sameSubject check_e2ec6d5a174b_8.subject = .yes ∧
      ∀ v ∈ check_e2ec6d5a174b_8.verbs, e.measure v check_e2ec6d5a174b_8.subject = .yes) ∧
    review check_e2ec6d5a174b_8 {e with outcome := f} = ((review check_e2ec6d5a174b_8 e).1, f check_e2ec6d5a174b_8.subject) :=
  ⟨recorded_iff check_e2ec6d5a174b_8 e, outcome_independent check_e2ec6d5a174b_8 e f⟩
example : tests check_e2ec6d5a174b_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
