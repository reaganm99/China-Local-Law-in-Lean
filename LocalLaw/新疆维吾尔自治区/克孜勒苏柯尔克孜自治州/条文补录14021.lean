import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第九条（节选）　鼓励在停车供需矛盾突出的区域、居民住宅区和有条件的单位安装建设机械式立体停车设施。
工作措施与目标分列核对
-/
def check_f50eb2e5cae2_9 : Rule :=
  ⟨"", ["鼓励"], "在停车供需矛盾突出的区域、居民住宅区和有条件的单位安装建设机械式立体停车设施"⟩
theorem rule_f50eb2e5cae2_9 (e : Evidence) (f : String → Fact) :
    ((review check_f50eb2e5cae2_9 e).1 = .recorded ↔
      check_f50eb2e5cae2_9.verbs ≠ [] ∧ e.scope check_f50eb2e5cae2_9.context = .yes ∧
      e.sameSubject check_f50eb2e5cae2_9.subject = .yes ∧
      ∀ v ∈ check_f50eb2e5cae2_9.verbs, e.measure v check_f50eb2e5cae2_9.subject = .yes) ∧
    review check_f50eb2e5cae2_9 {e with outcome := f} = ((review check_f50eb2e5cae2_9 e).1, f check_f50eb2e5cae2_9.subject) :=
  ⟨recorded_iff check_f50eb2e5cae2_9 e, outcome_independent check_f50eb2e5cae2_9 e f⟩
example : tests check_f50eb2e5cae2_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第二十一条（节选）　鼓励矿山企业采取合作、作价入股、兼并、重组等方式整合。
工作措施与目标分列核对
-/
def check_fd538ac1607f_21 : Rule :=
  ⟨"", ["鼓励"], "矿山企业采取合作、作价入股、兼并、重组等方式整合"⟩
theorem rule_fd538ac1607f_21 (e : Evidence) (f : String → Fact) :
    ((review check_fd538ac1607f_21 e).1 = .recorded ↔
      check_fd538ac1607f_21.verbs ≠ [] ∧ e.scope check_fd538ac1607f_21.context = .yes ∧
      e.sameSubject check_fd538ac1607f_21.subject = .yes ∧
      ∀ v ∈ check_fd538ac1607f_21.verbs, e.measure v check_fd538ac1607f_21.subject = .yes) ∧
    review check_fd538ac1607f_21 {e with outcome := f} = ((review check_fd538ac1607f_21 e).1, f check_fd538ac1607f_21.subject) :=
  ⟨recorded_iff check_fd538ac1607f_21 e, outcome_independent check_fd538ac1607f_21 e f⟩
example : tests check_fd538ac1607f_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
