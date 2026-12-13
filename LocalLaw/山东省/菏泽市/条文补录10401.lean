import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第十七条（节选）　市人民政府应当建立市、县、乡、村四级政务服务体系，建设标准化政务服务中心（便民服务站），实现对企业开办、员工录用、涉企不动产登记等高频事项集成办理、就近办理。
工作措施与目标分列核对
-/
def check_0a599f01b7f1_17 : Rule :=
  ⟨"市人民政府应当", ["建立"], "市、县、乡、村四级政务服务体系，建设标准化政务服务中心（便民服务站），实现对企业开办、员工录用、涉企不动产登记等高频事项集成办理、就近办理"⟩
theorem rule_0a599f01b7f1_17 (e : Evidence) (f : String → Fact) :
    ((review check_0a599f01b7f1_17 e).1 = .recorded ↔
      check_0a599f01b7f1_17.verbs ≠ [] ∧ e.scope check_0a599f01b7f1_17.context = .yes ∧
      e.sameSubject check_0a599f01b7f1_17.subject = .yes ∧
      ∀ v ∈ check_0a599f01b7f1_17.verbs, e.measure v check_0a599f01b7f1_17.subject = .yes) ∧
    review check_0a599f01b7f1_17 {e with outcome := f} = ((review check_0a599f01b7f1_17 e).1, f check_0a599f01b7f1_17.subject) :=
  ⟨recorded_iff check_0a599f01b7f1_17 e, outcome_independent check_0a599f01b7f1_17 e f⟩
example : tests check_0a599f01b7f1_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第五条（节选）　鼓励公民、法人和其他组织以技术创新、公益赞助、慈善捐赠和志愿服务等多种形式参与、支持儿童友好城市建设。
工作措施与目标分列核对
-/
def check_6fca230784dc_5 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他组织以技术创新、公益赞助、慈善捐赠和志愿服务等多种形式参与、支持儿童友好城市建设"⟩
theorem rule_6fca230784dc_5 (e : Evidence) (f : String → Fact) :
    ((review check_6fca230784dc_5 e).1 = .recorded ↔
      check_6fca230784dc_5.verbs ≠ [] ∧ e.scope check_6fca230784dc_5.context = .yes ∧
      e.sameSubject check_6fca230784dc_5.subject = .yes ∧
      ∀ v ∈ check_6fca230784dc_5.verbs, e.measure v check_6fca230784dc_5.subject = .yes) ∧
    review check_6fca230784dc_5 {e with outcome := f} = ((review check_6fca230784dc_5 e).1, f check_6fca230784dc_5.subject) :=
  ⟨recorded_iff check_6fca230784dc_5 e, outcome_independent check_6fca230784dc_5 e f⟩
example : tests check_6fca230784dc_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第二十八条（节选）　鼓励市、县（区）人民政府承担妇女儿童工作的机构与高等院校、科研机构合作，建设儿童公共政策研究人才队伍。
工作措施与目标分列核对
-/
def check_6fca230784dc_28 : Rule :=
  ⟨"", ["鼓励"], "市、县（区）人民政府承担妇女儿童工作的机构与高等院校、科研机构合作，建设儿童公共政策研究人才队伍"⟩
theorem rule_6fca230784dc_28 (e : Evidence) (f : String → Fact) :
    ((review check_6fca230784dc_28 e).1 = .recorded ↔
      check_6fca230784dc_28.verbs ≠ [] ∧ e.scope check_6fca230784dc_28.context = .yes ∧
      e.sameSubject check_6fca230784dc_28.subject = .yes ∧
      ∀ v ∈ check_6fca230784dc_28.verbs, e.measure v check_6fca230784dc_28.subject = .yes) ∧
    review check_6fca230784dc_28 {e with outcome := f} = ((review check_6fca230784dc_28 e).1, f check_6fca230784dc_28.subject) :=
  ⟨recorded_iff check_6fca230784dc_28 e, outcome_independent check_6fca230784dc_28 e f⟩
example : tests check_6fca230784dc_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第六十六条（节选）　市人民代表大会常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_fa0e2ee84748_66 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_fa0e2ee84748_66 (e : Evidence) (f : String → Fact) :
    ((review check_fa0e2ee84748_66 e).1 = .recorded ↔
      check_fa0e2ee84748_66.verbs ≠ [] ∧ e.scope check_fa0e2ee84748_66.context = .yes ∧
      e.sameSubject check_fa0e2ee84748_66.subject = .yes ∧
      ∀ v ∈ check_fa0e2ee84748_66.verbs, e.measure v check_fa0e2ee84748_66.subject = .yes) ∧
    review check_fa0e2ee84748_66 {e with outcome := f} = ((review check_fa0e2ee84748_66 e).1, f check_fa0e2ee84748_66.subject) :=
  ⟨recorded_iff check_fa0e2ee84748_66 e, outcome_independent check_fa0e2ee84748_66 e f⟩
example : tests check_fa0e2ee84748_66 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第十条（节选）　市、县（区）人民政府应当培育牡丹主题景区，健全服务设施，丰富消费业态，提升牡丹主题景区品质。
工作措施与目标分列核对
-/
def check_309a301c4f9c_10 : Rule :=
  ⟨"市、县（区）人民政府应当", ["培育"], "牡丹主题景区，健全服务设施，丰富消费业态，提升牡丹主题景区品质"⟩
theorem rule_309a301c4f9c_10 (e : Evidence) (f : String → Fact) :
    ((review check_309a301c4f9c_10 e).1 = .recorded ↔
      check_309a301c4f9c_10.verbs ≠ [] ∧ e.scope check_309a301c4f9c_10.context = .yes ∧
      e.sameSubject check_309a301c4f9c_10.subject = .yes ∧
      ∀ v ∈ check_309a301c4f9c_10.verbs, e.measure v check_309a301c4f9c_10.subject = .yes) ∧
    review check_309a301c4f9c_10 {e with outcome := f} = ((review check_309a301c4f9c_10 e).1, f check_309a301c4f9c_10.subject) :=
  ⟨recorded_iff check_309a301c4f9c_10 e, outcome_independent check_309a301c4f9c_10 e f⟩
example : tests check_309a301c4f9c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第十二条（节选）　本市实行排污许可管理制度。
工作措施与目标分列核对
-/
def check_0556c9396557_12 : Rule :=
  ⟨"本市", ["实行"], "排污许可管理制度"⟩
theorem rule_0556c9396557_12 (e : Evidence) (f : String → Fact) :
    ((review check_0556c9396557_12 e).1 = .recorded ↔
      check_0556c9396557_12.verbs ≠ [] ∧ e.scope check_0556c9396557_12.context = .yes ∧
      e.sameSubject check_0556c9396557_12.subject = .yes ∧
      ∀ v ∈ check_0556c9396557_12.verbs, e.measure v check_0556c9396557_12.subject = .yes) ∧
    review check_0556c9396557_12 {e with outcome := f} = ((review check_0556c9396557_12 e).1, f check_0556c9396557_12.subject) :=
  ⟨recorded_iff check_0556c9396557_12 e, outcome_independent check_0556c9396557_12 e f⟩
example : tests check_0556c9396557_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
