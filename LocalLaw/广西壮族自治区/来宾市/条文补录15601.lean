import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第十三条（节选）　鼓励高层公共建筑的业主、使用人、受委托的物业服务企业或者其他管理人根据需要，聘请或者推选专人担任消防安全经理人，负责整栋建筑的日常消防安全管理工作，消防安全经理人根据有关规定或者约定履行日常消防安全管理职责。
地方行动与政策成效分开记录
-/
def check_414f7201db68_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "高层公共建筑的业主、使用人、受委托的物业服务企业或者其他管理人根据需要，聘请或者推选专人担任消防安全经理人，负责整栋建筑的日常消防安全管理工作，消防安全经理人根据有关规定或者约定履行日常消防安全管理职责"⟩
theorem rule_414f7201db68_13 (e : Evidence) (f : String → Fact) :
    ((review check_414f7201db68_13 e).1 = .recorded ↔
      check_414f7201db68_13.verbs ≠ [] ∧ e.scope check_414f7201db68_13.context = .yes ∧
      e.sameSubject check_414f7201db68_13.subject = .yes ∧
      ∀ v ∈ check_414f7201db68_13.verbs, e.measure v check_414f7201db68_13.subject = .yes) ∧
    review check_414f7201db68_13 {e with outcome := f} = ((review check_414f7201db68_13 e).1, f check_414f7201db68_13.subject) :=
  ⟨recorded_iff check_414f7201db68_13 e, outcome_independent check_414f7201db68_13 e f⟩
example : tests check_414f7201db68_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
