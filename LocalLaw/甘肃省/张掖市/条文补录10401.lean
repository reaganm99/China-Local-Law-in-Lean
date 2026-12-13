import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第四十条（节选）　鼓励乡（镇）人民政府建立健全农村公共法律服务体系，根据需要设立法律顾问或者公职律师，推动实施一村一法律顾问、法律明白人培养、农村学法用法示范户培育、民主法治示范村创建等工程，提高法治乡村建设水平。
工作措施与目标分列核对
-/
def check_93011bd100b7_40 : Rule :=
  ⟨"", ["鼓励"], "乡（镇）人民政府建立健全农村公共法律服务体系，根据需要设立法律顾问或者公职律师，推动实施一村一法律顾问、法律明白人培养、农村学法用法示范户培育、民主法治示范村创建等工程，提高法治乡村建设水平"⟩
theorem rule_93011bd100b7_40 (e : Evidence) (f : String → Fact) :
    ((review check_93011bd100b7_40 e).1 = .recorded ↔
      check_93011bd100b7_40.verbs ≠ [] ∧ e.scope check_93011bd100b7_40.context = .yes ∧
      e.sameSubject check_93011bd100b7_40.subject = .yes ∧
      ∀ v ∈ check_93011bd100b7_40.verbs, e.measure v check_93011bd100b7_40.subject = .yes) ∧
    review check_93011bd100b7_40 {e with outcome := f} = ((review check_93011bd100b7_40 e).1, f check_93011bd100b7_40.subject) :=
  ⟨recorded_iff check_93011bd100b7_40 e, outcome_independent check_93011bd100b7_40 e f⟩
example : tests check_93011bd100b7_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
