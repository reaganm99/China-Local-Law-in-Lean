import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第九条（节选）　鼓励快递业与先进制造业、商贸业、现代农业、电子商务等关联产业和业态建立协同发展机制，支持经营快递业务的企业入驻各类园区，推动融合发展。
工作措施与目标分列核对
-/
def check_3b5399f23622_9 : Rule :=
  ⟨"", ["鼓励"], "快递业与先进制造业、商贸业、现代农业、电子商务等关联产业和业态建立协同发展机制，支持经营快递业务的企业入驻各类园区，推动融合发展"⟩
theorem rule_3b5399f23622_9 (e : Evidence) (f : String → Fact) :
    ((review check_3b5399f23622_9 e).1 = .recorded ↔
      check_3b5399f23622_9.verbs ≠ [] ∧ e.scope check_3b5399f23622_9.context = .yes ∧
      e.sameSubject check_3b5399f23622_9.subject = .yes ∧
      ∀ v ∈ check_3b5399f23622_9.verbs, e.measure v check_3b5399f23622_9.subject = .yes) ∧
    review check_3b5399f23622_9 {e with outcome := f} = ((review check_3b5399f23622_9 e).1, f check_3b5399f23622_9.subject) :=
  ⟨recorded_iff check_3b5399f23622_9 e, outcome_independent check_3b5399f23622_9 e f⟩
example : tests check_3b5399f23622_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第三十五条（节选）　引导和支持业主中的党员、人大代表、政协委员、公职人员、网格员、楼栋长积极参选业主委员会成员，通过法定程序担任业主委员会成员。
两项措施逐项核对
-/
def check_979647aa11db_35 : Rule :=
  ⟨"", ["引导", "支持"], "业主中的党员、人大代表、政协委员、公职人员、网格员、楼栋长积极参选业主委员会成员，通过法定程序担任业主委员会成员"⟩
theorem rule_979647aa11db_35 (e : Evidence) (f : String → Fact) :
    ((review check_979647aa11db_35 e).1 = .recorded ↔
      check_979647aa11db_35.verbs ≠ [] ∧ e.scope check_979647aa11db_35.context = .yes ∧
      e.sameSubject check_979647aa11db_35.subject = .yes ∧
      ∀ v ∈ check_979647aa11db_35.verbs, e.measure v check_979647aa11db_35.subject = .yes) ∧
    review check_979647aa11db_35 {e with outcome := f} = ((review check_979647aa11db_35 e).1, f check_979647aa11db_35.subject) :=
  ⟨recorded_iff check_979647aa11db_35 e, outcome_independent check_979647aa11db_35 e f⟩
example : tests check_979647aa11db_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第十四条（节选）　市人民政府人力资源和社会保障部门支持引导风筝行业、企业完善从业人员技能等级评价方式，开发体现风筝文化产业特色的专项职业能力考核项目。
工作措施与目标分列核对
-/
def check_167b85096c28_14 : Rule :=
  ⟨"市人民政府人力资源和社会保障部门", ["支持"], "引导风筝行业、企业完善从业人员技能等级评价方式，开发体现风筝文化产业特色的专项职业能力考核项目"⟩
theorem rule_167b85096c28_14 (e : Evidence) (f : String → Fact) :
    ((review check_167b85096c28_14 e).1 = .recorded ↔
      check_167b85096c28_14.verbs ≠ [] ∧ e.scope check_167b85096c28_14.context = .yes ∧
      e.sameSubject check_167b85096c28_14.subject = .yes ∧
      ∀ v ∈ check_167b85096c28_14.verbs, e.measure v check_167b85096c28_14.subject = .yes) ∧
    review check_167b85096c28_14 {e with outcome := f} = ((review check_167b85096c28_14 e).1, f check_167b85096c28_14.subject) :=
  ⟨recorded_iff check_167b85096c28_14 e, outcome_independent check_167b85096c28_14 e f⟩
example : tests check_167b85096c28_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第二十七条（节选）　市、县（市、区）人民政府鼓励和支持风筝文化企业、行业社会组织建立区域性、行业性知识产权保护联盟和协作机制，依法开展知识产权保护和维权服务。
两项措施逐项核对
-/
def check_167b85096c28_27 : Rule :=
  ⟨"市、县（市、区）人民政府", ["鼓励", "支持"], "风筝文化企业、行业社会组织建立区域性、行业性知识产权保护联盟和协作机制，依法开展知识产权保护和维权服务"⟩
theorem rule_167b85096c28_27 (e : Evidence) (f : String → Fact) :
    ((review check_167b85096c28_27 e).1 = .recorded ↔
      check_167b85096c28_27.verbs ≠ [] ∧ e.scope check_167b85096c28_27.context = .yes ∧
      e.sameSubject check_167b85096c28_27.subject = .yes ∧
      ∀ v ∈ check_167b85096c28_27.verbs, e.measure v check_167b85096c28_27.subject = .yes) ∧
    review check_167b85096c28_27 {e with outcome := f} = ((review check_167b85096c28_27 e).1, f check_167b85096c28_27.subject) :=
  ⟨recorded_iff check_167b85096c28_27 e, outcome_independent check_167b85096c28_27 e f⟩
example : tests check_167b85096c28_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
