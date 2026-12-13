import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第六条（节选）　鼓励采用热电联产、冷热电三联供、工业余热、区域锅炉等多种形式发展集中供热，支持利用清洁能源和可再生能源发展分布式能源供热。
工作措施与目标分列核对
-/
def check_baf467034e26_6 : Rule :=
  ⟨"", ["鼓励"], "采用热电联产、冷热电三联供、工业余热、区域锅炉等多种形式发展集中供热，支持利用清洁能源和可再生能源发展分布式能源供热"⟩
theorem rule_baf467034e26_6 (e : Evidence) (f : String → Fact) :
    ((review check_baf467034e26_6 e).1 = .recorded ↔
      check_baf467034e26_6.verbs ≠ [] ∧ e.scope check_baf467034e26_6.context = .yes ∧
      e.sameSubject check_baf467034e26_6.subject = .yes ∧
      ∀ v ∈ check_baf467034e26_6.verbs, e.measure v check_baf467034e26_6.subject = .yes) ∧
    review check_baf467034e26_6 {e with outcome := f} = ((review check_baf467034e26_6 e).1, f check_baf467034e26_6.subject) :=
  ⟨recorded_iff check_baf467034e26_6 e, outcome_independent check_baf467034e26_6 e f⟩
example : tests check_baf467034e26_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第二十七条（节选）　本市倡导停车设施错时共享。
工作措施与目标分列核对
-/
def check_7604100afbcc_27 : Rule :=
  ⟨"本市", ["倡导"], "停车设施错时共享"⟩
theorem rule_7604100afbcc_27 (e : Evidence) (f : String → Fact) :
    ((review check_7604100afbcc_27 e).1 = .recorded ↔
      check_7604100afbcc_27.verbs ≠ [] ∧ e.scope check_7604100afbcc_27.context = .yes ∧
      e.sameSubject check_7604100afbcc_27.subject = .yes ∧
      ∀ v ∈ check_7604100afbcc_27.verbs, e.measure v check_7604100afbcc_27.subject = .yes) ∧
    review check_7604100afbcc_27 {e with outcome := f} = ((review check_7604100afbcc_27 e).1, f check_7604100afbcc_27.subject) :=
  ⟨recorded_iff check_7604100afbcc_27 e, outcome_independent check_7604100afbcc_27 e f⟩
example : tests check_7604100afbcc_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第二十八条（节选）　鼓励其他停车设施给予车辆一定的免费停放时间。
工作措施与目标分列核对
-/
def check_7604100afbcc_28 : Rule :=
  ⟨"", ["鼓励"], "其他停车设施给予车辆一定的免费停放时间"⟩
theorem rule_7604100afbcc_28 (e : Evidence) (f : String → Fact) :
    ((review check_7604100afbcc_28 e).1 = .recorded ↔
      check_7604100afbcc_28.verbs ≠ [] ∧ e.scope check_7604100afbcc_28.context = .yes ∧
      e.sameSubject check_7604100afbcc_28.subject = .yes ∧
      ∀ v ∈ check_7604100afbcc_28.verbs, e.measure v check_7604100afbcc_28.subject = .yes) ∧
    review check_7604100afbcc_28 {e with outcome := f} = ((review check_7604100afbcc_28 e).1, f check_7604100afbcc_28.subject) :=
  ⟨recorded_iff check_7604100afbcc_28 e, outcome_independent check_7604100afbcc_28 e f⟩
example : tests check_7604100afbcc_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第四十三条（节选）　鼓励通过招募志愿者或者向第三方购买服务等方式，设立生活垃圾分类现场引导员，指导、监督生活垃圾分类投放，纠正不规范投放行为，做好台账记录。
工作措施与目标分列核对
-/
def check_0b36fc171dda_43 : Rule :=
  ⟨"", ["鼓励"], "通过招募志愿者或者向第三方购买服务等方式，设立生活垃圾分类现场引导员，指导、监督生活垃圾分类投放，纠正不规范投放行为，做好台账记录"⟩
theorem rule_0b36fc171dda_43 (e : Evidence) (f : String → Fact) :
    ((review check_0b36fc171dda_43 e).1 = .recorded ↔
      check_0b36fc171dda_43.verbs ≠ [] ∧ e.scope check_0b36fc171dda_43.context = .yes ∧
      e.sameSubject check_0b36fc171dda_43.subject = .yes ∧
      ∀ v ∈ check_0b36fc171dda_43.verbs, e.measure v check_0b36fc171dda_43.subject = .yes) ∧
    review check_0b36fc171dda_43 {e with outcome := f} = ((review check_0b36fc171dda_43 e).1, f check_0b36fc171dda_43.subject) :=
  ⟨recorded_iff check_0b36fc171dda_43 e, outcome_independent check_0b36fc171dda_43 e f⟩
example : tests check_0b36fc171dda_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
