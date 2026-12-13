import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第八条（节选）　公益活动实行党委统一领导、政府引导促进、精神文明建设指导机构组织协调、各部门配合实施、社会支持、全民参与的工作格局。
工作措施与目标分列核对
-/
def check_503b1aa3c4d5_8 : Rule :=
  ⟨"公益活动实行党委统一领导、政府", ["引导"], "促进、精神文明建设指导机构组织协调、各部门配合实施、社会支持、全民参与的工作格局"⟩
theorem rule_503b1aa3c4d5_8 (e : Evidence) (f : String → Fact) :
    ((review check_503b1aa3c4d5_8 e).1 = .recorded ↔
      check_503b1aa3c4d5_8.verbs ≠ [] ∧ e.scope check_503b1aa3c4d5_8.context = .yes ∧
      e.sameSubject check_503b1aa3c4d5_8.subject = .yes ∧
      ∀ v ∈ check_503b1aa3c4d5_8.verbs, e.measure v check_503b1aa3c4d5_8.subject = .yes) ∧
    review check_503b1aa3c4d5_8 {e with outcome := f} = ((review check_503b1aa3c4d5_8 e).1, f check_503b1aa3c4d5_8.subject) :=
  ⟨recorded_iff check_503b1aa3c4d5_8 e, outcome_independent check_503b1aa3c4d5_8 e f⟩
example : tests check_503b1aa3c4d5_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第二十二条（节选）　鼓励社会公众、公益性组织参与北庭故城遗址保护的政策宣传、文化讲解、服务保障和技术支持等志愿服务活动。
工作措施与目标分列核对
-/
def check_557ac8777303_22 : Rule :=
  ⟨"", ["鼓励"], "社会公众、公益性组织参与北庭故城遗址保护的政策宣传、文化讲解、服务保障和技术支持等志愿服务活动"⟩
theorem rule_557ac8777303_22 (e : Evidence) (f : String → Fact) :
    ((review check_557ac8777303_22 e).1 = .recorded ↔
      check_557ac8777303_22.verbs ≠ [] ∧ e.scope check_557ac8777303_22.context = .yes ∧
      e.sameSubject check_557ac8777303_22.subject = .yes ∧
      ∀ v ∈ check_557ac8777303_22.verbs, e.measure v check_557ac8777303_22.subject = .yes) ∧
    review check_557ac8777303_22 {e with outcome := f} = ((review check_557ac8777303_22 e).1, f check_557ac8777303_22.subject) :=
  ⟨recorded_iff check_557ac8777303_22 e, outcome_independent check_557ac8777303_22 e f⟩
example : tests check_557ac8777303_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第十八条（节选）　鼓励发展有利于天山天池风景名胜区保护和发展的文化创意产业，开发具有地方特色和天山天池风景名胜区文化特征的艺术品、纪念品、文创产品，鼓励经营者运用数字化技术开展文化宣传。
工作措施与目标分列核对
-/
def check_0ca042374963_18 : Rule :=
  ⟨"", ["鼓励"], "发展有利于天山天池风景名胜区保护和发展的文化创意产业，开发具有地方特色和天山天池风景名胜区文化特征的艺术品、纪念品、文创产品，鼓励经营者运用数字化技术开展文化宣传"⟩
theorem rule_0ca042374963_18 (e : Evidence) (f : String → Fact) :
    ((review check_0ca042374963_18 e).1 = .recorded ↔
      check_0ca042374963_18.verbs ≠ [] ∧ e.scope check_0ca042374963_18.context = .yes ∧
      e.sameSubject check_0ca042374963_18.subject = .yes ∧
      ∀ v ∈ check_0ca042374963_18.verbs, e.measure v check_0ca042374963_18.subject = .yes) ∧
    review check_0ca042374963_18 {e with outcome := f} = ((review check_0ca042374963_18 e).1, f check_0ca042374963_18.subject) :=
  ⟨recorded_iff check_0ca042374963_18 e, outcome_independent check_0ca042374963_18 e f⟩
example : tests check_0ca042374963_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
