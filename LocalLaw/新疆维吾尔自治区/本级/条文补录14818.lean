import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第三十七条（节选）　自治区建立公共数据授权运营机制，明确授权条件、运营模式、运营期限、退出机制和安全管理责任。
工作措施与目标分列核对
-/
def check_2f1dadf24251_37 : Rule :=
  ⟨"自治区", ["建立"], "公共数据授权运营机制，明确授权条件、运营模式、运营期限、退出机制和安全管理责任"⟩
theorem rule_2f1dadf24251_37 (e : Evidence) (f : String → Fact) :
    ((review check_2f1dadf24251_37 e).1 = .recorded ↔
      check_2f1dadf24251_37.verbs ≠ [] ∧ e.scope check_2f1dadf24251_37.context = .yes ∧
      e.sameSubject check_2f1dadf24251_37.subject = .yes ∧
      ∀ v ∈ check_2f1dadf24251_37.verbs, e.measure v check_2f1dadf24251_37.subject = .yes) ∧
    review check_2f1dadf24251_37 {e with outcome := f} = ((review check_2f1dadf24251_37 e).1, f check_2f1dadf24251_37.subject) :=
  ⟨recorded_iff check_2f1dadf24251_37 e, outcome_independent check_2f1dadf24251_37 e f⟩
example : tests check_2f1dadf24251_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第四十七条（节选）　鼓励物业服务人拓展服务范围，满足业主多元化生活服务需求。
工作措施与目标分列核对
-/
def check_4ff48313a194_47 : Rule :=
  ⟨"", ["鼓励"], "物业服务人拓展服务范围，满足业主多元化生活服务需求"⟩
theorem rule_4ff48313a194_47 (e : Evidence) (f : String → Fact) :
    ((review check_4ff48313a194_47 e).1 = .recorded ↔
      check_4ff48313a194_47.verbs ≠ [] ∧ e.scope check_4ff48313a194_47.context = .yes ∧
      e.sameSubject check_4ff48313a194_47.subject = .yes ∧
      ∀ v ∈ check_4ff48313a194_47.verbs, e.measure v check_4ff48313a194_47.subject = .yes) ∧
    review check_4ff48313a194_47 {e with outcome := f} = ((review check_4ff48313a194_47 e).1, f check_4ff48313a194_47.subject) :=
  ⟨recorded_iff check_4ff48313a194_47 e, outcome_independent check_4ff48313a194_47 e f⟩
example : tests check_4ff48313a194_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
