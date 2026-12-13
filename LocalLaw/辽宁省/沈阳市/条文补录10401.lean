import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第十四条（节选）　本市加强中小投资者权益保护，完善中小投资者权益保护机制，提升中小投资者维护合法权益的便利度，依法保障中小投资者的知情权、参与权等合法权益。
工作措施与目标分列核对
-/
def check_1374f146715e_14 : Rule :=
  ⟨"本市", ["加强"], "中小投资者权益保护，完善中小投资者权益保护机制，提升中小投资者维护合法权益的便利度，依法保障中小投资者的知情权、参与权等合法权益"⟩
theorem rule_1374f146715e_14 (e : Evidence) (f : String → Fact) :
    ((review check_1374f146715e_14 e).1 = .recorded ↔
      check_1374f146715e_14.verbs ≠ [] ∧ e.scope check_1374f146715e_14.context = .yes ∧
      e.sameSubject check_1374f146715e_14.subject = .yes ∧
      ∀ v ∈ check_1374f146715e_14.verbs, e.measure v check_1374f146715e_14.subject = .yes) ∧
    review check_1374f146715e_14 {e with outcome := f} = ((review check_1374f146715e_14 e).1, f check_1374f146715e_14.subject) :=
  ⟨recorded_iff check_1374f146715e_14 e, outcome_independent check_1374f146715e_14 e f⟩
example : tests check_1374f146715e_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第三十条（节选）　市和区、县（市）人民政府应当加强对行政审批中介服务的管理，依法编制行政审批中介服务事项清单，并向社会公布。
工作措施与目标分列核对
-/
def check_1374f146715e_30 : Rule :=
  ⟨"市和区、县（市）人民政府应当", ["加强"], "对行政审批中介服务的管理，依法编制行政审批中介服务事项清单，并向社会公布"⟩
theorem rule_1374f146715e_30 (e : Evidence) (f : String → Fact) :
    ((review check_1374f146715e_30 e).1 = .recorded ↔
      check_1374f146715e_30.verbs ≠ [] ∧ e.scope check_1374f146715e_30.context = .yes ∧
      e.sameSubject check_1374f146715e_30.subject = .yes ∧
      ∀ v ∈ check_1374f146715e_30.verbs, e.measure v check_1374f146715e_30.subject = .yes) ∧
    review check_1374f146715e_30 {e with outcome := f} = ((review check_1374f146715e_30 e).1, f check_1374f146715e_30.subject) :=
  ⟨recorded_iff check_1374f146715e_30 e, outcome_independent check_1374f146715e_30 e f⟩
example : tests check_1374f146715e_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第十七条（节选）　支持科技人员、高校毕业生创办中小企业，鼓励管理、技术等各类专业人才向中小企业流动。
工作措施与目标分列核对
-/
def check_47043b4c55d2_17 : Rule :=
  ⟨"", ["支持"], "科技人员、高校毕业生创办中小企业，鼓励管理、技术等各类专业人才向中小企业流动"⟩
theorem rule_47043b4c55d2_17 (e : Evidence) (f : String → Fact) :
    ((review check_47043b4c55d2_17 e).1 = .recorded ↔
      check_47043b4c55d2_17.verbs ≠ [] ∧ e.scope check_47043b4c55d2_17.context = .yes ∧
      e.sameSubject check_47043b4c55d2_17.subject = .yes ∧
      ∀ v ∈ check_47043b4c55d2_17.verbs, e.measure v check_47043b4c55d2_17.subject = .yes) ∧
    review check_47043b4c55d2_17 {e with outcome := f} = ((review check_47043b4c55d2_17 e).1, f check_47043b4c55d2_17.subject) :=
  ⟨recorded_iff check_47043b4c55d2_17 e, outcome_independent check_47043b4c55d2_17 e f⟩
example : tests check_47043b4c55d2_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第三十二条（节选）　市和区、县（市）人民政府及其有关部门应当鼓励和扶持中小企业加快信息化建设，改善电子商务运行环境，运用现代信息技术提升管理水平，增强其开拓市场能力。
两项措施逐项核对
-/
def check_47043b4c55d2_32 : Rule :=
  ⟨"市和区、县（市）人民政府及其有关部门应当", ["鼓励", "扶持"], "中小企业加快信息化建设，改善电子商务运行环境，运用现代信息技术提升管理水平，增强其开拓市场能力"⟩
theorem rule_47043b4c55d2_32 (e : Evidence) (f : String → Fact) :
    ((review check_47043b4c55d2_32 e).1 = .recorded ↔
      check_47043b4c55d2_32.verbs ≠ [] ∧ e.scope check_47043b4c55d2_32.context = .yes ∧
      e.sameSubject check_47043b4c55d2_32.subject = .yes ∧
      ∀ v ∈ check_47043b4c55d2_32.verbs, e.measure v check_47043b4c55d2_32.subject = .yes) ∧
    review check_47043b4c55d2_32 {e with outcome := f} = ((review check_47043b4c55d2_32 e).1, f check_47043b4c55d2_32.subject) :=
  ⟨recorded_iff check_47043b4c55d2_32 e, outcome_independent check_47043b4c55d2_32 e f⟩
example : tests check_47043b4c55d2_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第七条（节选）　鼓励对城市排水的科学技术研究，积极推广和支持先进技术设备用于城市排水事业，提高城市排水设施建设、改造、维护、管理的科学技术水平。
工作措施与目标分列核对
-/
def check_e391dbe112de_7 : Rule :=
  ⟨"", ["鼓励"], "对城市排水的科学技术研究，积极推广和支持先进技术设备用于城市排水事业，提高城市排水设施建设、改造、维护、管理的科学技术水平"⟩
theorem rule_e391dbe112de_7 (e : Evidence) (f : String → Fact) :
    ((review check_e391dbe112de_7 e).1 = .recorded ↔
      check_e391dbe112de_7.verbs ≠ [] ∧ e.scope check_e391dbe112de_7.context = .yes ∧
      e.sameSubject check_e391dbe112de_7.subject = .yes ∧
      ∀ v ∈ check_e391dbe112de_7.verbs, e.measure v check_e391dbe112de_7.subject = .yes) ∧
    review check_e391dbe112de_7 {e with outcome := f} = ((review check_e391dbe112de_7 e).1, f check_e391dbe112de_7.subject) :=
  ⟨recorded_iff check_e391dbe112de_7 e, outcome_independent check_e391dbe112de_7 e f⟩
example : tests check_e391dbe112de_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第二十六条（节选）　鼓励和支持公民、法人和其他组织依法举办各类幼儿园或者以各种形式捐助支持学前教育事业，设立或者联合设立学前教育专项资助资金，并按照捐资助学统一规定管理。
两项措施逐项核对
-/
def check_7cc8d1f1f843_26 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人和其他组织依法举办各类幼儿园或者以各种形式捐助支持学前教育事业，设立或者联合设立学前教育专项资助资金，并按照捐资助学统一规定管理"⟩
theorem rule_7cc8d1f1f843_26 (e : Evidence) (f : String → Fact) :
    ((review check_7cc8d1f1f843_26 e).1 = .recorded ↔
      check_7cc8d1f1f843_26.verbs ≠ [] ∧ e.scope check_7cc8d1f1f843_26.context = .yes ∧
      e.sameSubject check_7cc8d1f1f843_26.subject = .yes ∧
      ∀ v ∈ check_7cc8d1f1f843_26.verbs, e.measure v check_7cc8d1f1f843_26.subject = .yes) ∧
    review check_7cc8d1f1f843_26 {e with outcome := f} = ((review check_7cc8d1f1f843_26 e).1, f check_7cc8d1f1f843_26.subject) :=
  ⟨recorded_iff check_7cc8d1f1f843_26 e, outcome_independent check_7cc8d1f1f843_26 e f⟩
example : tests check_7cc8d1f1f843_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第十六条（节选）　鼓励和扶持残疾人自主创业。
两项措施逐项核对
-/
def check_b8507bae058c_16 : Rule :=
  ⟨"", ["鼓励", "扶持"], "残疾人自主创业"⟩
theorem rule_b8507bae058c_16 (e : Evidence) (f : String → Fact) :
    ((review check_b8507bae058c_16 e).1 = .recorded ↔
      check_b8507bae058c_16.verbs ≠ [] ∧ e.scope check_b8507bae058c_16.context = .yes ∧
      e.sameSubject check_b8507bae058c_16.subject = .yes ∧
      ∀ v ∈ check_b8507bae058c_16.verbs, e.measure v check_b8507bae058c_16.subject = .yes) ∧
    review check_b8507bae058c_16 {e with outcome := f} = ((review check_b8507bae058c_16 e).1, f check_b8507bae058c_16.subject) :=
  ⟨recorded_iff check_b8507bae058c_16 e, outcome_independent check_b8507bae058c_16 e f⟩
example : tests check_b8507bae058c_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第五条（节选）　鼓励和扶持供热技术研究，推广先进供热节能环保技术，加强供热信息化建设，推进供热计量，提高供热技术和管理水平。
两项措施逐项核对
-/
def check_8bc4ec1029c8_5 : Rule :=
  ⟨"", ["鼓励", "扶持"], "供热技术研究，推广先进供热节能环保技术，加强供热信息化建设，推进供热计量，提高供热技术和管理水平"⟩
theorem rule_8bc4ec1029c8_5 (e : Evidence) (f : String → Fact) :
    ((review check_8bc4ec1029c8_5 e).1 = .recorded ↔
      check_8bc4ec1029c8_5.verbs ≠ [] ∧ e.scope check_8bc4ec1029c8_5.context = .yes ∧
      e.sameSubject check_8bc4ec1029c8_5.subject = .yes ∧
      ∀ v ∈ check_8bc4ec1029c8_5.verbs, e.measure v check_8bc4ec1029c8_5.subject = .yes) ∧
    review check_8bc4ec1029c8_5 {e with outcome := f} = ((review check_8bc4ec1029c8_5 e).1, f check_8bc4ec1029c8_5.subject) :=
  ⟨recorded_iff check_8bc4ec1029c8_5 e, outcome_independent check_8bc4ec1029c8_5 e f⟩
example : tests check_8bc4ec1029c8_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第九条（节选）　鼓励和扶持民用建筑节能的科学研究和技术开发，推广民用建筑节能新技术、新工艺、新设备、新材料。
两项措施逐项核对
-/
def check_55810b30d087_9 : Rule :=
  ⟨"", ["鼓励", "扶持"], "民用建筑节能的科学研究和技术开发，推广民用建筑节能新技术、新工艺、新设备、新材料"⟩
theorem rule_55810b30d087_9 (e : Evidence) (f : String → Fact) :
    ((review check_55810b30d087_9 e).1 = .recorded ↔
      check_55810b30d087_9.verbs ≠ [] ∧ e.scope check_55810b30d087_9.context = .yes ∧
      e.sameSubject check_55810b30d087_9.subject = .yes ∧
      ∀ v ∈ check_55810b30d087_9.verbs, e.measure v check_55810b30d087_9.subject = .yes) ∧
    review check_55810b30d087_9 {e with outcome := f} = ((review check_55810b30d087_9 e).1, f check_55810b30d087_9.subject) :=
  ⟨recorded_iff check_55810b30d087_9 e, outcome_independent check_55810b30d087_9 e f⟩
example : tests check_55810b30d087_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第三十六条（节选）　鼓励金融机构创新知识产权金融服务模式和金融产品，提供知识产权质押融资、保险等金融服务，推进多元化知识产权金融支持。
工作措施与目标分列核对
-/
def check_e39de1ad2ede_36 : Rule :=
  ⟨"", ["鼓励"], "金融机构创新知识产权金融服务模式和金融产品，提供知识产权质押融资、保险等金融服务，推进多元化知识产权金融支持"⟩
theorem rule_e39de1ad2ede_36 (e : Evidence) (f : String → Fact) :
    ((review check_e39de1ad2ede_36 e).1 = .recorded ↔
      check_e39de1ad2ede_36.verbs ≠ [] ∧ e.scope check_e39de1ad2ede_36.context = .yes ∧
      e.sameSubject check_e39de1ad2ede_36.subject = .yes ∧
      ∀ v ∈ check_e39de1ad2ede_36.verbs, e.measure v check_e39de1ad2ede_36.subject = .yes) ∧
    review check_e39de1ad2ede_36 {e with outcome := f} = ((review check_e39de1ad2ede_36 e).1, f check_e39de1ad2ede_36.subject) :=
  ⟨recorded_iff check_e39de1ad2ede_36 e, outcome_independent check_e39de1ad2ede_36 e f⟩
example : tests check_e39de1ad2ede_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第八条（节选）　本市加强科学文化建设，倡导追求真理、崇尚创新、实事求是的科学精神，大力宣传科技人才、创新企业家、高技能人才以及科技创新成果，弘扬科学家精神、企业家精神和工匠精神，在全社会形成尊重劳动、尊重知识、尊重人才、尊重创造的社会氛围。
工作措施与目标分列核对
-/
def check_c66ead70a2b7_8 : Rule :=
  ⟨"本市", ["加强"], "科学文化建设，倡导追求真理、崇尚创新、实事求是的科学精神，大力宣传科技人才、创新企业家、高技能人才以及科技创新成果，弘扬科学家精神、企业家精神和工匠精神，在全社会形成尊重劳动、尊重知识、尊重人才、尊重创造的社会氛围"⟩
theorem rule_c66ead70a2b7_8 (e : Evidence) (f : String → Fact) :
    ((review check_c66ead70a2b7_8 e).1 = .recorded ↔
      check_c66ead70a2b7_8.verbs ≠ [] ∧ e.scope check_c66ead70a2b7_8.context = .yes ∧
      e.sameSubject check_c66ead70a2b7_8.subject = .yes ∧
      ∀ v ∈ check_c66ead70a2b7_8.verbs, e.measure v check_c66ead70a2b7_8.subject = .yes) ∧
    review check_c66ead70a2b7_8 {e with outcome := f} = ((review check_c66ead70a2b7_8 e).1, f check_c66ead70a2b7_8.subject) :=
  ⟨recorded_iff check_c66ead70a2b7_8 e, outcome_independent check_c66ead70a2b7_8 e f⟩
example : tests check_c66ead70a2b7_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第十七条（节选）　市和区、县（市）人民政府应当支持和引导科学技术研究开发机构、高等学校、企业建设科技成果转化概念验证中心、中试基地等机构，协同推进研究开发、应用试验和科技成果转化。
两项措施逐项核对
-/
def check_c66ead70a2b7_17 : Rule :=
  ⟨"市和区、县（市）人民政府应当", ["支持", "引导"], "科学技术研究开发机构、高等学校、企业建设科技成果转化概念验证中心、中试基地等机构，协同推进研究开发、应用试验和科技成果转化"⟩
theorem rule_c66ead70a2b7_17 (e : Evidence) (f : String → Fact) :
    ((review check_c66ead70a2b7_17 e).1 = .recorded ↔
      check_c66ead70a2b7_17.verbs ≠ [] ∧ e.scope check_c66ead70a2b7_17.context = .yes ∧
      e.sameSubject check_c66ead70a2b7_17.subject = .yes ∧
      ∀ v ∈ check_c66ead70a2b7_17.verbs, e.measure v check_c66ead70a2b7_17.subject = .yes) ∧
    review check_c66ead70a2b7_17 {e with outcome := f} = ((review check_c66ead70a2b7_17 e).1, f check_c66ead70a2b7_17.subject) :=
  ⟨recorded_iff check_c66ead70a2b7_17 e, outcome_independent check_c66ead70a2b7_17 e f⟩
example : tests check_c66ead70a2b7_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
