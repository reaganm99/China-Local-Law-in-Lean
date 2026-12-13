import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第四条（节选）　鼓励自贸试验区先行先试，探索制度创新。
工作措施与目标分列核对
-/
def check_15853e7aa7af_4 : Rule :=
  ⟨"", ["鼓励"], "自贸试验区先行先试，探索制度创新"⟩
theorem rule_15853e7aa7af_4 (e : Evidence) (f : String → Fact) :
    ((review check_15853e7aa7af_4 e).1 = .recorded ↔
      check_15853e7aa7af_4.verbs ≠ [] ∧ e.scope check_15853e7aa7af_4.context = .yes ∧
      e.sameSubject check_15853e7aa7af_4.subject = .yes ∧
      ∀ v ∈ check_15853e7aa7af_4.verbs, e.measure v check_15853e7aa7af_4.subject = .yes) ∧
    review check_15853e7aa7af_4 {e with outcome := f} = ((review check_15853e7aa7af_4 e).1, f check_15853e7aa7af_4.subject) :=
  ⟨recorded_iff check_15853e7aa7af_4 e, outcome_independent check_15853e7aa7af_4 e f⟩
example : tests check_15853e7aa7af_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第三十四条（节选）　自贸试验区实施海空港联动，发展国际航运与物流业。
工作措施与目标分列核对
-/
def check_15853e7aa7af_34 : Rule :=
  ⟨"自贸试验区", ["实施"], "海空港联动，发展国际航运与物流业"⟩
theorem rule_15853e7aa7af_34 (e : Evidence) (f : String → Fact) :
    ((review check_15853e7aa7af_34 e).1 = .recorded ↔
      check_15853e7aa7af_34.verbs ≠ [] ∧ e.scope check_15853e7aa7af_34.context = .yes ∧
      e.sameSubject check_15853e7aa7af_34.subject = .yes ∧
      ∀ v ∈ check_15853e7aa7af_34.verbs, e.measure v check_15853e7aa7af_34.subject = .yes) ∧
    review check_15853e7aa7af_34 {e with outcome := f} = ((review check_15853e7aa7af_34 e).1, f check_15853e7aa7af_34.subject) :=
  ⟨recorded_iff check_15853e7aa7af_34 e, outcome_independent check_15853e7aa7af_34 e f⟩
example : tests check_15853e7aa7af_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第三十六条（节选）　自贸试验区支持新型要素交易平台、保税展示交易、期货保税交割、融资租赁、境内外维修、跨境电子商务、汽车平行进口等新型贸易业态发展。
工作措施与目标分列核对
-/
def check_15853e7aa7af_36 : Rule :=
  ⟨"自贸试验区", ["支持"], "新型要素交易平台、保税展示交易、期货保税交割、融资租赁、境内外维修、跨境电子商务、汽车平行进口等新型贸易业态发展"⟩
theorem rule_15853e7aa7af_36 (e : Evidence) (f : String → Fact) :
    ((review check_15853e7aa7af_36 e).1 = .recorded ↔
      check_15853e7aa7af_36.verbs ≠ [] ∧ e.scope check_15853e7aa7af_36.context = .yes ∧
      e.sameSubject check_15853e7aa7af_36.subject = .yes ∧
      ∀ v ∈ check_15853e7aa7af_36.verbs, e.measure v check_15853e7aa7af_36.subject = .yes) ∧
    review check_15853e7aa7af_36 {e with outcome := f} = ((review check_15853e7aa7af_36 e).1, f check_15853e7aa7af_36.subject) :=
  ⟨recorded_iff check_15853e7aa7af_36 e, outcome_independent check_15853e7aa7af_36 e f⟩
example : tests check_15853e7aa7af_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第五十五条（节选）　自贸试验区建立粤港澳创业创新基地，完善创业创新扶持体系，为创业创新提供项目对接、创客空间建设、融资担保等方面的支持。
工作措施与目标分列核对
-/
def check_15853e7aa7af_55 : Rule :=
  ⟨"自贸试验区", ["建立"], "粤港澳创业创新基地，完善创业创新扶持体系，为创业创新提供项目对接、创客空间建设、融资担保等方面的支持"⟩
theorem rule_15853e7aa7af_55 (e : Evidence) (f : String → Fact) :
    ((review check_15853e7aa7af_55 e).1 = .recorded ↔
      check_15853e7aa7af_55.verbs ≠ [] ∧ e.scope check_15853e7aa7af_55.context = .yes ∧
      e.sameSubject check_15853e7aa7af_55.subject = .yes ∧
      ∀ v ∈ check_15853e7aa7af_55.verbs, e.measure v check_15853e7aa7af_55.subject = .yes) ∧
    review check_15853e7aa7af_55 {e with outcome := f} = ((review check_15853e7aa7af_55 e).1, f check_15853e7aa7af_55.subject) :=
  ⟨recorded_iff check_15853e7aa7af_55 e, outcome_independent check_15853e7aa7af_55 e f⟩
example : tests check_15853e7aa7af_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第七十八条（节选）　鼓励自贸试验区培育和发展专业化、国际化的律师、仲裁、调解、公证、鉴定等法律服务机构，鼓励境内外高端法律服务人才在自贸试验区开展法律专业服务。
工作措施与目标分列核对
-/
def check_15853e7aa7af_78 : Rule :=
  ⟨"", ["鼓励"], "自贸试验区培育和发展专业化、国际化的律师、仲裁、调解、公证、鉴定等法律服务机构，鼓励境内外高端法律服务人才在自贸试验区开展法律专业服务"⟩
theorem rule_15853e7aa7af_78 (e : Evidence) (f : String → Fact) :
    ((review check_15853e7aa7af_78 e).1 = .recorded ↔
      check_15853e7aa7af_78.verbs ≠ [] ∧ e.scope check_15853e7aa7af_78.context = .yes ∧
      e.sameSubject check_15853e7aa7af_78.subject = .yes ∧
      ∀ v ∈ check_15853e7aa7af_78.verbs, e.measure v check_15853e7aa7af_78.subject = .yes) ∧
    review check_15853e7aa7af_78 {e with outcome := f} = ((review check_15853e7aa7af_78 e).1, f check_15853e7aa7af_78.subject) :=
  ⟨recorded_iff check_15853e7aa7af_78 e, outcome_independent check_15853e7aa7af_78 e f⟩
example : tests check_15853e7aa7af_78 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第二十三条（节选）　省人民政府及其有关部门支持南沙扩大金融业对外开放，深化与港澳金融合作，加强广州期货交易所、期货产业园以及粤港澳大湾区（广州南沙）跨境理财和资管中心的建设，促进粤港澳三地金融市场互联互通。
工作措施与目标分列核对
-/
def check_c761efce7b55_23 : Rule :=
  ⟨"省人民政府及其有关部门", ["支持"], "南沙扩大金融业对外开放，深化与港澳金融合作，加强广州期货交易所、期货产业园以及粤港澳大湾区（广州南沙）跨境理财和资管中心的建设，促进粤港澳三地金融市场互联互通"⟩
theorem rule_c761efce7b55_23 (e : Evidence) (f : String → Fact) :
    ((review check_c761efce7b55_23 e).1 = .recorded ↔
      check_c761efce7b55_23.verbs ≠ [] ∧ e.scope check_c761efce7b55_23.context = .yes ∧
      e.sameSubject check_c761efce7b55_23.subject = .yes ∧
      ∀ v ∈ check_c761efce7b55_23.verbs, e.measure v check_c761efce7b55_23.subject = .yes) ∧
    review check_c761efce7b55_23 {e with outcome := f} = ((review check_c761efce7b55_23 e).1, f check_c761efce7b55_23.subject) :=
  ⟨recorded_iff check_c761efce7b55_23 e, outcome_independent check_c761efce7b55_23 e f⟩
example : tests check_c761efce7b55_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第二十六条（节选）　省人民政府、广州市人民政府支持高端国际会议、国际组织落户南沙，在南沙举办国际性主题活动、大型文体赛事等对外交往活动，推动科技创新、产业发展、人才培养、城市治理、营商环境、经贸交流等领域的国际合作，提升国际交往环境和配套服务能力。
工作措施与目标分列核对
-/
def check_c761efce7b55_26 : Rule :=
  ⟨"省人民政府、广州市人民政府", ["支持"], "高端国际会议、国际组织落户南沙，在南沙举办国际性主题活动、大型文体赛事等对外交往活动，推动科技创新、产业发展、人才培养、城市治理、营商环境、经贸交流等领域的国际合作，提升国际交往环境和配套服务能力"⟩
theorem rule_c761efce7b55_26 (e : Evidence) (f : String → Fact) :
    ((review check_c761efce7b55_26 e).1 = .recorded ↔
      check_c761efce7b55_26.verbs ≠ [] ∧ e.scope check_c761efce7b55_26.context = .yes ∧
      e.sameSubject check_c761efce7b55_26.subject = .yes ∧
      ∀ v ∈ check_c761efce7b55_26.verbs, e.measure v check_c761efce7b55_26.subject = .yes) ∧
    review check_c761efce7b55_26 {e with outcome := f} = ((review check_c761efce7b55_26 e).1, f check_c761efce7b55_26.subject) :=
  ⟨recorded_iff check_c761efce7b55_26 e, outcome_independent check_c761efce7b55_26 e f⟩
example : tests check_c761efce7b55_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第四十五条（节选）　省人民政府发展改革等有关部门支持南沙引入港澳信用服务机构，培育本土信用服务机构，开展与港澳的跨境信用标准体系建设，探索推进信用产品服务互认，拓展与港澳信用服务机构的商务合作。
工作措施与目标分列核对
-/
def check_c761efce7b55_45 : Rule :=
  ⟨"省人民政府发展改革等有关部门", ["支持"], "南沙引入港澳信用服务机构，培育本土信用服务机构，开展与港澳的跨境信用标准体系建设，探索推进信用产品服务互认，拓展与港澳信用服务机构的商务合作"⟩
theorem rule_c761efce7b55_45 (e : Evidence) (f : String → Fact) :
    ((review check_c761efce7b55_45 e).1 = .recorded ↔
      check_c761efce7b55_45.verbs ≠ [] ∧ e.scope check_c761efce7b55_45.context = .yes ∧
      e.sameSubject check_c761efce7b55_45.subject = .yes ∧
      ∀ v ∈ check_c761efce7b55_45.verbs, e.measure v check_c761efce7b55_45.subject = .yes) ∧
    review check_c761efce7b55_45 {e with outcome := f} = ((review check_c761efce7b55_45 e).1, f check_c761efce7b55_45.subject) :=
  ⟨recorded_iff check_c761efce7b55_45 e, outcome_independent check_c761efce7b55_45 e f⟩
example : tests check_c761efce7b55_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第十一条（节选）　鼓励本省高等学校建立教育人才共享机制，在保留人事关系的基础上，选派优秀教育人才对口支持粤东粤西粤北地区高等学校发展建设。
工作措施与目标分列核对
-/
def check_e065a9c9c60c_11 : Rule :=
  ⟨"", ["鼓励"], "本省高等学校建立教育人才共享机制，在保留人事关系的基础上，选派优秀教育人才对口支持粤东粤西粤北地区高等学校发展建设"⟩
theorem rule_e065a9c9c60c_11 (e : Evidence) (f : String → Fact) :
    ((review check_e065a9c9c60c_11 e).1 = .recorded ↔
      check_e065a9c9c60c_11.verbs ≠ [] ∧ e.scope check_e065a9c9c60c_11.context = .yes ∧
      e.sameSubject check_e065a9c9c60c_11.subject = .yes ∧
      ∀ v ∈ check_e065a9c9c60c_11.verbs, e.measure v check_e065a9c9c60c_11.subject = .yes) ∧
    review check_e065a9c9c60c_11 {e with outcome := f} = ((review check_e065a9c9c60c_11 e).1, f check_e065a9c9c60c_11.subject) :=
  ⟨recorded_iff check_e065a9c9c60c_11 e, outcome_independent check_e065a9c9c60c_11 e f⟩
example : tests check_e065a9c9c60c_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第十七条（节选）　支持设立技能大师工作室、技师工作站、劳模和工匠人才创新工作室等技能人才培养平台，支持职业学校、技工学校与企业联合培养技术技能人才。
工作措施与目标分列核对
-/
def check_e065a9c9c60c_17 : Rule :=
  ⟨"", ["支持"], "设立技能大师工作室、技师工作站、劳模和工匠人才创新工作室等技能人才培养平台，支持职业学校、技工学校与企业联合培养技术技能人才"⟩
theorem rule_e065a9c9c60c_17 (e : Evidence) (f : String → Fact) :
    ((review check_e065a9c9c60c_17 e).1 = .recorded ↔
      check_e065a9c9c60c_17.verbs ≠ [] ∧ e.scope check_e065a9c9c60c_17.context = .yes ∧
      e.sameSubject check_e065a9c9c60c_17.subject = .yes ∧
      ∀ v ∈ check_e065a9c9c60c_17.verbs, e.measure v check_e065a9c9c60c_17.subject = .yes) ∧
    review check_e065a9c9c60c_17 {e with outcome := f} = ((review check_e065a9c9c60c_17 e).1, f check_e065a9c9c60c_17.subject) :=
  ⟨recorded_iff check_e065a9c9c60c_17 e, outcome_independent check_e065a9c9c60c_17 e f⟩
example : tests check_e065a9c9c60c_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第六条（节选）　鼓励企业和企业经营者支持和参与社会公益事业。
工作措施与目标分列核对
-/
def check_ee848b5b04cf_6 : Rule :=
  ⟨"", ["鼓励"], "企业和企业经营者支持和参与社会公益事业"⟩
theorem rule_ee848b5b04cf_6 (e : Evidence) (f : String → Fact) :
    ((review check_ee848b5b04cf_6 e).1 = .recorded ↔
      check_ee848b5b04cf_6.verbs ≠ [] ∧ e.scope check_ee848b5b04cf_6.context = .yes ∧
      e.sameSubject check_ee848b5b04cf_6.subject = .yes ∧
      ∀ v ∈ check_ee848b5b04cf_6.verbs, e.measure v check_ee848b5b04cf_6.subject = .yes) ∧
    review check_ee848b5b04cf_6 {e with outcome := f} = ((review check_ee848b5b04cf_6 e).1, f check_ee848b5b04cf_6.subject) :=
  ⟨recorded_iff check_ee848b5b04cf_6 e, outcome_independent check_ee848b5b04cf_6 e f⟩
example : tests check_ee848b5b04cf_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第六条（节选）　支持产业承接地和产业转出地加强产业转移方面的交流，支持各类经营主体围绕产业链供应链搭建展示、交流、合作、招商等平台，建立产业链供需对接和配套协作机制，打造具有竞争力的产业链供应链生态体系，提升产业链供应链韧性和安全水平。
工作措施与目标分列核对
-/
def check_267877168b3a_6 : Rule :=
  ⟨"", ["支持"], "产业承接地和产业转出地加强产业转移方面的交流，支持各类经营主体围绕产业链供应链搭建展示、交流、合作、招商等平台，建立产业链供需对接和配套协作机制，打造具有竞争力的产业链供应链生态体系，提升产业链供应链韧性和安全水平"⟩
theorem rule_267877168b3a_6 (e : Evidence) (f : String → Fact) :
    ((review check_267877168b3a_6 e).1 = .recorded ↔
      check_267877168b3a_6.verbs ≠ [] ∧ e.scope check_267877168b3a_6.context = .yes ∧
      e.sameSubject check_267877168b3a_6.subject = .yes ∧
      ∀ v ∈ check_267877168b3a_6.verbs, e.measure v check_267877168b3a_6.subject = .yes) ∧
    review check_267877168b3a_6 {e with outcome := f} = ((review check_267877168b3a_6 e).1, f check_267877168b3a_6.subject) :=
  ⟨recorded_iff check_267877168b3a_6 e, outcome_independent check_267877168b3a_6 e f⟩
example : tests check_267877168b3a_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第三十二条（节选）　支持产业转出地企业、高等学校、职业学校（含技工学校）、科研机构与产业承接地开展多种形式的产学研合作，推动有条件的企业在产业承接地建立研发机构和中试基地，探索科技成果跨区域转移合作模式，推动科技成果在产业承接地转化应用。
工作措施与目标分列核对
-/
def check_267877168b3a_32 : Rule :=
  ⟨"", ["支持"], "产业转出地企业、高等学校、职业学校（含技工学校）、科研机构与产业承接地开展多种形式的产学研合作，推动有条件的企业在产业承接地建立研发机构和中试基地，探索科技成果跨区域转移合作模式，推动科技成果在产业承接地转化应用"⟩
theorem rule_267877168b3a_32 (e : Evidence) (f : String → Fact) :
    ((review check_267877168b3a_32 e).1 = .recorded ↔
      check_267877168b3a_32.verbs ≠ [] ∧ e.scope check_267877168b3a_32.context = .yes ∧
      e.sameSubject check_267877168b3a_32.subject = .yes ∧
      ∀ v ∈ check_267877168b3a_32.verbs, e.measure v check_267877168b3a_32.subject = .yes) ∧
    review check_267877168b3a_32 {e with outcome := f} = ((review check_267877168b3a_32 e).1, f check_267877168b3a_32.subject) :=
  ⟨recorded_iff check_267877168b3a_32 e, outcome_independent check_267877168b3a_32 e f⟩
example : tests check_267877168b3a_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第二十五条（节选）　鼓励发展众创、众包、众扶、众筹等新型模式，支持创业人员使用自有或者受让的科技成果创办企业。
工作措施与目标分列核对
-/
def check_2f3252d08cc9_25 : Rule :=
  ⟨"", ["鼓励"], "发展众创、众包、众扶、众筹等新型模式，支持创业人员使用自有或者受让的科技成果创办企业"⟩
theorem rule_2f3252d08cc9_25 (e : Evidence) (f : String → Fact) :
    ((review check_2f3252d08cc9_25 e).1 = .recorded ↔
      check_2f3252d08cc9_25.verbs ≠ [] ∧ e.scope check_2f3252d08cc9_25.context = .yes ∧
      e.sameSubject check_2f3252d08cc9_25.subject = .yes ∧
      ∀ v ∈ check_2f3252d08cc9_25.verbs, e.measure v check_2f3252d08cc9_25.subject = .yes) ∧
    review check_2f3252d08cc9_25 {e with outcome := f} = ((review check_2f3252d08cc9_25 e).1, f check_2f3252d08cc9_25.subject) :=
  ⟨recorded_iff check_2f3252d08cc9_25 e, outcome_independent check_2f3252d08cc9_25 e f⟩
example : tests check_2f3252d08cc9_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第七条（节选）　各级人民政府及其有关部门鼓励和支持公民、法人和其他组织参与全民阅读促进活动。
两项措施逐项核对
-/
def check_ef7378746420_7 : Rule :=
  ⟨"各级人民政府及其有关部门", ["鼓励", "支持"], "公民、法人和其他组织参与全民阅读促进活动"⟩
theorem rule_ef7378746420_7 (e : Evidence) (f : String → Fact) :
    ((review check_ef7378746420_7 e).1 = .recorded ↔
      check_ef7378746420_7.verbs ≠ [] ∧ e.scope check_ef7378746420_7.context = .yes ∧
      e.sameSubject check_ef7378746420_7.subject = .yes ∧
      ∀ v ∈ check_ef7378746420_7.verbs, e.measure v check_ef7378746420_7.subject = .yes) ∧
    review check_ef7378746420_7 {e with outcome := f} = ((review check_ef7378746420_7 e).1, f check_ef7378746420_7.subject) :=
  ⟨recorded_iff check_ef7378746420_7 e, outcome_independent check_ef7378746420_7 e f⟩
example : tests check_ef7378746420_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第二十二条（节选）　支持有资质的企业、社会组织等开展居家康复护理服务。
工作措施与目标分列核对
-/
def check_5097f06455cc_22 : Rule :=
  ⟨"", ["支持"], "有资质的企业、社会组织等开展居家康复护理服务"⟩
theorem rule_5097f06455cc_22 (e : Evidence) (f : String → Fact) :
    ((review check_5097f06455cc_22 e).1 = .recorded ↔
      check_5097f06455cc_22.verbs ≠ [] ∧ e.scope check_5097f06455cc_22.context = .yes ∧
      e.sameSubject check_5097f06455cc_22.subject = .yes ∧
      ∀ v ∈ check_5097f06455cc_22.verbs, e.measure v check_5097f06455cc_22.subject = .yes) ∧
    review check_5097f06455cc_22 {e with outcome := f} = ((review check_5097f06455cc_22 e).1, f check_5097f06455cc_22.subject) :=
  ⟨recorded_iff check_5097f06455cc_22 e, outcome_independent check_5097f06455cc_22 e f⟩
example : tests check_5097f06455cc_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第十条（节选）　省人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_a9ef6a47ad76_10 : Rule :=
  ⟨"省人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_a9ef6a47ad76_10 (e : Evidence) (f : String → Fact) :
    ((review check_a9ef6a47ad76_10 e).1 = .recorded ↔
      check_a9ef6a47ad76_10.verbs ≠ [] ∧ e.scope check_a9ef6a47ad76_10.context = .yes ∧
      e.sameSubject check_a9ef6a47ad76_10.subject = .yes ∧
      ∀ v ∈ check_a9ef6a47ad76_10.verbs, e.measure v check_a9ef6a47ad76_10.subject = .yes) ∧
    review check_a9ef6a47ad76_10 {e with outcome := f} = ((review check_a9ef6a47ad76_10 e).1, f check_a9ef6a47ad76_10.subject) :=
  ⟨recorded_iff check_a9ef6a47ad76_10 e, outcome_independent check_a9ef6a47ad76_10 e f⟩
example : tests check_a9ef6a47ad76_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省地理标志条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533b37dcb7c49
原文节选
第十二条（节选）　鼓励银行、保险、信托等金融机构研发适合地理标志产业发展特点的金融产品和融资模式，加大对地理标志产品生产经营者的信贷支持力度。
工作措施与目标分列核对
-/
def check_10d10634e36c_12 : Rule :=
  ⟨"", ["鼓励"], "银行、保险、信托等金融机构研发适合地理标志产业发展特点的金融产品和融资模式，加大对地理标志产品生产经营者的信贷支持力度"⟩
theorem rule_10d10634e36c_12 (e : Evidence) (f : String → Fact) :
    ((review check_10d10634e36c_12 e).1 = .recorded ↔
      check_10d10634e36c_12.verbs ≠ [] ∧ e.scope check_10d10634e36c_12.context = .yes ∧
      e.sameSubject check_10d10634e36c_12.subject = .yes ∧
      ∀ v ∈ check_10d10634e36c_12.verbs, e.measure v check_10d10634e36c_12.subject = .yes) ∧
    review check_10d10634e36c_12 {e with outcome := f} = ((review check_10d10634e36c_12 e).1, f check_10d10634e36c_12.subject) :=
  ⟨recorded_iff check_10d10634e36c_12 e, outcome_independent check_10d10634e36c_12 e f⟩
example : tests check_10d10634e36c_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第十二条（节选）　鼓励通过树立先进典型、积分兑换等奖励方式，支持单位、家庭和个人回收利用可回收物，推动生活垃圾源头减量。
工作措施与目标分列核对
-/
def check_f58a6e422c0b_12 : Rule :=
  ⟨"", ["鼓励"], "通过树立先进典型、积分兑换等奖励方式，支持单位、家庭和个人回收利用可回收物，推动生活垃圾源头减量"⟩
theorem rule_f58a6e422c0b_12 (e : Evidence) (f : String → Fact) :
    ((review check_f58a6e422c0b_12 e).1 = .recorded ↔
      check_f58a6e422c0b_12.verbs ≠ [] ∧ e.scope check_f58a6e422c0b_12.context = .yes ∧
      e.sameSubject check_f58a6e422c0b_12.subject = .yes ∧
      ∀ v ∈ check_f58a6e422c0b_12.verbs, e.measure v check_f58a6e422c0b_12.subject = .yes) ∧
    review check_f58a6e422c0b_12 {e with outcome := f} = ((review check_f58a6e422c0b_12 e).1, f check_f58a6e422c0b_12.subject) :=
  ⟨recorded_iff check_f58a6e422c0b_12 e, outcome_independent check_f58a6e422c0b_12 e f⟩
example : tests check_f58a6e422c0b_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第十二条（节选）　鼓励金融机构改进金融服务，加大对中小企业的信贷支持，保护和提高中小企业吸纳就业的能力。
工作措施与目标分列核对
-/
def check_2445601d2c54_12 : Rule :=
  ⟨"", ["鼓励"], "金融机构改进金融服务，加大对中小企业的信贷支持，保护和提高中小企业吸纳就业的能力"⟩
theorem rule_2445601d2c54_12 (e : Evidence) (f : String → Fact) :
    ((review check_2445601d2c54_12 e).1 = .recorded ↔
      check_2445601d2c54_12.verbs ≠ [] ∧ e.scope check_2445601d2c54_12.context = .yes ∧
      e.sameSubject check_2445601d2c54_12.subject = .yes ∧
      ∀ v ∈ check_2445601d2c54_12.verbs, e.measure v check_2445601d2c54_12.subject = .yes) ∧
    review check_2445601d2c54_12 {e with outcome := f} = ((review check_2445601d2c54_12 e).1, f check_2445601d2c54_12.subject) :=
  ⟨recorded_iff check_2445601d2c54_12 e, outcome_independent check_2445601d2c54_12 e f⟩
example : tests check_2445601d2c54_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第十九条（节选）　鼓励广大教师终生从事教育事业，建立教师荣誉证书制度，对教龄三十年以上的教师由县级以上人民政府发给荣誉证书，并给予奖励。
工作措施与目标分列核对
-/
def check_af53c6979373_19 : Rule :=
  ⟨"", ["鼓励"], "广大教师终生从事教育事业，建立教师荣誉证书制度，对教龄三十年以上的教师由县级以上人民政府发给荣誉证书，并给予奖励"⟩
theorem rule_af53c6979373_19 (e : Evidence) (f : String → Fact) :
    ((review check_af53c6979373_19 e).1 = .recorded ↔
      check_af53c6979373_19.verbs ≠ [] ∧ e.scope check_af53c6979373_19.context = .yes ∧
      e.sameSubject check_af53c6979373_19.subject = .yes ∧
      ∀ v ∈ check_af53c6979373_19.verbs, e.measure v check_af53c6979373_19.subject = .yes) ∧
    review check_af53c6979373_19 {e with outcome := f} = ((review check_af53c6979373_19 e).1, f check_af53c6979373_19.subject) :=
  ⟨recorded_iff check_af53c6979373_19 e, outcome_independent check_af53c6979373_19 e f⟩
example : tests check_af53c6979373_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第十六条（节选）　引导互联网企业、行业龙头企业、基础电信企业开放数据资源和平台计算能力等，支持企业、科研机构、高等学校等创建数字经济领域众创空间、科技企业孵化器、科技企业加速器、大学科技园等创新创业载体，构建协同共生的数字经济产业创新生态。
工作措施与目标分列核对
-/
def check_d52d99da2583_16 : Rule :=
  ⟨"", ["引导"], "互联网企业、行业龙头企业、基础电信企业开放数据资源和平台计算能力等，支持企业、科研机构、高等学校等创建数字经济领域众创空间、科技企业孵化器、科技企业加速器、大学科技园等创新创业载体，构建协同共生的数字经济产业创新生态"⟩
theorem rule_d52d99da2583_16 (e : Evidence) (f : String → Fact) :
    ((review check_d52d99da2583_16 e).1 = .recorded ↔
      check_d52d99da2583_16.verbs ≠ [] ∧ e.scope check_d52d99da2583_16.context = .yes ∧
      e.sameSubject check_d52d99da2583_16.subject = .yes ∧
      ∀ v ∈ check_d52d99da2583_16.verbs, e.measure v check_d52d99da2583_16.subject = .yes) ∧
    review check_d52d99da2583_16 {e with outcome := f} = ((review check_d52d99da2583_16 e).1, f check_d52d99da2583_16.subject) :=
  ⟨recorded_iff check_d52d99da2583_16 e, outcome_independent check_d52d99da2583_16 e f⟩
example : tests check_d52d99da2583_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第六条（节选）　鼓励健康、文明、环保的旅游方式，支持基层群众性自治组织、社会机构和公民开展旅游公益宣传，普及旅游知识。
工作措施与目标分列核对
-/
def check_42272f657f0e_6 : Rule :=
  ⟨"", ["鼓励"], "健康、文明、环保的旅游方式，支持基层群众性自治组织、社会机构和公民开展旅游公益宣传，普及旅游知识"⟩
theorem rule_42272f657f0e_6 (e : Evidence) (f : String → Fact) :
    ((review check_42272f657f0e_6 e).1 = .recorded ↔
      check_42272f657f0e_6.verbs ≠ [] ∧ e.scope check_42272f657f0e_6.context = .yes ∧
      e.sameSubject check_42272f657f0e_6.subject = .yes ∧
      ∀ v ∈ check_42272f657f0e_6.verbs, e.measure v check_42272f657f0e_6.subject = .yes) ∧
    review check_42272f657f0e_6 {e with outcome := f} = ((review check_42272f657f0e_6 e).1, f check_42272f657f0e_6.subject) :=
  ⟨recorded_iff check_42272f657f0e_6 e, outcome_independent check_42272f657f0e_6 e f⟩
example : tests check_42272f657f0e_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第十六条（节选）　设置、使用无线电台（站）的单位或者个人应当采取美化或者隐蔽等措施，使天线、铁塔、支架和馈线等无线电台（站）的附属物与周围环境相协调。
工作措施与目标分列核对
-/
def check_ef99b9ac4dbb_16 : Rule :=
  ⟨"设置、使用无线电台（站）的单位或者个人应当", ["采取"], "美化或者隐蔽等措施，使天线、铁塔、支架和馈线等无线电台（站）的附属物与周围环境相协调"⟩
theorem rule_ef99b9ac4dbb_16 (e : Evidence) (f : String → Fact) :
    ((review check_ef99b9ac4dbb_16 e).1 = .recorded ↔
      check_ef99b9ac4dbb_16.verbs ≠ [] ∧ e.scope check_ef99b9ac4dbb_16.context = .yes ∧
      e.sameSubject check_ef99b9ac4dbb_16.subject = .yes ∧
      ∀ v ∈ check_ef99b9ac4dbb_16.verbs, e.measure v check_ef99b9ac4dbb_16.subject = .yes) ∧
    review check_ef99b9ac4dbb_16 {e with outcome := f} = ((review check_ef99b9ac4dbb_16 e).1, f check_ef99b9ac4dbb_16.subject) :=
  ⟨recorded_iff check_ef99b9ac4dbb_16 e, outcome_independent check_ef99b9ac4dbb_16 e f⟩
example : tests check_ef99b9ac4dbb_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第六条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、青年联合会、学生联合会、少年先锋队以及其他组织应当发挥各自作用，动员社会力量，协助各级人民政府做好未成年人保护工作，维护未成年人的合法权益。
工作措施与目标分列核对
-/
def check_a2efe1393b67_6 : Rule :=
  ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、青年联合会、学生联合会、少年先锋队以及其他组织应当", ["发挥"], "各自作用，动员社会力量，协助各级人民政府做好未成年人保护工作，维护未成年人的合法权益"⟩
theorem rule_a2efe1393b67_6 (e : Evidence) (f : String → Fact) :
    ((review check_a2efe1393b67_6 e).1 = .recorded ↔
      check_a2efe1393b67_6.verbs ≠ [] ∧ e.scope check_a2efe1393b67_6.context = .yes ∧
      e.sameSubject check_a2efe1393b67_6.subject = .yes ∧
      ∀ v ∈ check_a2efe1393b67_6.verbs, e.measure v check_a2efe1393b67_6.subject = .yes) ∧
    review check_a2efe1393b67_6 {e with outcome := f} = ((review check_a2efe1393b67_6 e).1, f check_a2efe1393b67_6.subject) :=
  ⟨recorded_iff check_a2efe1393b67_6 e, outcome_independent check_a2efe1393b67_6 e f⟩
example : tests check_a2efe1393b67_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第十八条（节选）　选举村民委员会，实行有候选人差额选举。
工作措施与目标分列核对
-/
def check_d7af62f10d57_18 : Rule :=
  ⟨"选举村民委员会，", ["实行"], "有候选人差额选举"⟩
theorem rule_d7af62f10d57_18 (e : Evidence) (f : String → Fact) :
    ((review check_d7af62f10d57_18 e).1 = .recorded ↔
      check_d7af62f10d57_18.verbs ≠ [] ∧ e.scope check_d7af62f10d57_18.context = .yes ∧
      e.sameSubject check_d7af62f10d57_18.subject = .yes ∧
      ∀ v ∈ check_d7af62f10d57_18.verbs, e.measure v check_d7af62f10d57_18.subject = .yes) ∧
    review check_d7af62f10d57_18 {e with outcome := f} = ((review check_d7af62f10d57_18 e).1, f check_d7af62f10d57_18.subject) :=
  ⟨recorded_iff check_d7af62f10d57_18 e, outcome_independent check_d7af62f10d57_18 e f⟩
example : tests check_d7af62f10d57_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第四条（节选）　本省全面实施林长制，建立林长体系，综合考虑行政区域、资源特点和自然生态系统完整性等因素科学划定林长责任区域。
工作措施与目标分列核对
-/
def check_bbca3833c592_4 : Rule :=
  ⟨"本省全面", ["实施"], "林长制，建立林长体系，综合考虑行政区域、资源特点和自然生态系统完整性等因素科学划定林长责任区域"⟩
theorem rule_bbca3833c592_4 (e : Evidence) (f : String → Fact) :
    ((review check_bbca3833c592_4 e).1 = .recorded ↔
      check_bbca3833c592_4.verbs ≠ [] ∧ e.scope check_bbca3833c592_4.context = .yes ∧
      e.sameSubject check_bbca3833c592_4.subject = .yes ∧
      ∀ v ∈ check_bbca3833c592_4.verbs, e.measure v check_bbca3833c592_4.subject = .yes) ∧
    review check_bbca3833c592_4 {e with outcome := f} = ((review check_bbca3833c592_4 e).1, f check_bbca3833c592_4.subject) :=
  ⟨recorded_iff check_bbca3833c592_4 e, outcome_independent check_bbca3833c592_4 e f⟩
example : tests check_bbca3833c592_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第六条（节选）　鼓励合作区开展改革创新试验，推进行政、经济、文化、社会和生态等领域的创新实践，创造可复制可推广的新时代区域协调发展制度经验。
工作措施与目标分列核对
-/
def check_4b047e1ff6a9_6 : Rule :=
  ⟨"", ["鼓励"], "合作区开展改革创新试验，推进行政、经济、文化、社会和生态等领域的创新实践，创造可复制可推广的新时代区域协调发展制度经验"⟩
theorem rule_4b047e1ff6a9_6 (e : Evidence) (f : String → Fact) :
    ((review check_4b047e1ff6a9_6 e).1 = .recorded ↔
      check_4b047e1ff6a9_6.verbs ≠ [] ∧ e.scope check_4b047e1ff6a9_6.context = .yes ∧
      e.sameSubject check_4b047e1ff6a9_6.subject = .yes ∧
      ∀ v ∈ check_4b047e1ff6a9_6.verbs, e.measure v check_4b047e1ff6a9_6.subject = .yes) ∧
    review check_4b047e1ff6a9_6 {e with outcome := f} = ((review check_4b047e1ff6a9_6 e).1, f check_4b047e1ff6a9_6.subject) :=
  ⟨recorded_iff check_4b047e1ff6a9_6 e, outcome_independent check_4b047e1ff6a9_6 e f⟩
example : tests check_4b047e1ff6a9_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第二条（节选）　本省推动国有企业完善中国特色现代企业制度，鼓励有条件的民营企业建立完善中国特色现代企业制度。
工作措施与目标分列核对
-/
def check_ddb64f830ec8_2 : Rule :=
  ⟨"本省", ["推动"], "国有企业完善中国特色现代企业制度，鼓励有条件的民营企业建立完善中国特色现代企业制度"⟩
theorem rule_ddb64f830ec8_2 (e : Evidence) (f : String → Fact) :
    ((review check_ddb64f830ec8_2 e).1 = .recorded ↔
      check_ddb64f830ec8_2.verbs ≠ [] ∧ e.scope check_ddb64f830ec8_2.context = .yes ∧
      e.sameSubject check_ddb64f830ec8_2.subject = .yes ∧
      ∀ v ∈ check_ddb64f830ec8_2.verbs, e.measure v check_ddb64f830ec8_2.subject = .yes) ∧
    review check_ddb64f830ec8_2 {e with outcome := f} = ((review check_ddb64f830ec8_2 e).1, f check_ddb64f830ec8_2.subject) :=
  ⟨recorded_iff check_ddb64f830ec8_2 e, outcome_independent check_ddb64f830ec8_2 e f⟩
example : tests check_ddb64f830ec8_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第十一条（节选）　工会依法维护职工的合法权益，对涉及职工社会保险权益的事项进行监督。
工作措施与目标分列核对
-/
def check_1f31acfacfe0_11 : Rule :=
  ⟨"工会依法", ["维护"], "职工的合法权益，对涉及职工社会保险权益的事项进行监督"⟩
theorem rule_1f31acfacfe0_11 (e : Evidence) (f : String → Fact) :
    ((review check_1f31acfacfe0_11 e).1 = .recorded ↔
      check_1f31acfacfe0_11.verbs ≠ [] ∧ e.scope check_1f31acfacfe0_11.context = .yes ∧
      e.sameSubject check_1f31acfacfe0_11.subject = .yes ∧
      ∀ v ∈ check_1f31acfacfe0_11.verbs, e.measure v check_1f31acfacfe0_11.subject = .yes) ∧
    review check_1f31acfacfe0_11 {e with outcome := f} = ((review check_1f31acfacfe0_11 e).1, f check_1f31acfacfe0_11.subject) :=
  ⟨recorded_iff check_1f31acfacfe0_11 e, outcome_independent check_1f31acfacfe0_11 e f⟩
example : tests check_1f31acfacfe0_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第三条（节选）　政府鼓励有条件的地方、单位为被保险人建立补充保险。
工作措施与目标分列核对
-/
def check_dbc68c29efae_3 : Rule :=
  ⟨"政府", ["鼓励"], "有条件的地方、单位为被保险人建立补充保险"⟩
theorem rule_dbc68c29efae_3 (e : Evidence) (f : String → Fact) :
    ((review check_dbc68c29efae_3 e).1 = .recorded ↔
      check_dbc68c29efae_3.verbs ≠ [] ∧ e.scope check_dbc68c29efae_3.context = .yes ∧
      e.sameSubject check_dbc68c29efae_3.subject = .yes ∧
      ∀ v ∈ check_dbc68c29efae_3.verbs, e.measure v check_dbc68c29efae_3.subject = .yes) ∧
    review check_dbc68c29efae_3 {e with outcome := f} = ((review check_dbc68c29efae_3 e).1, f check_dbc68c29efae_3.subject) :=
  ⟨recorded_iff check_dbc68c29efae_3 e, outcome_independent check_dbc68c29efae_3 e f⟩
example : tests check_dbc68c29efae_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第二十三条（节选）　鼓励图书、电子音像出版单位将社会科学普及读物纳入出版计划，支持有关专家编写社会科学普及读物、制作音像制品和电子读物。
工作措施与目标分列核对
-/
def check_c2e25f8bfe74_23 : Rule :=
  ⟨"", ["鼓励"], "图书、电子音像出版单位将社会科学普及读物纳入出版计划，支持有关专家编写社会科学普及读物、制作音像制品和电子读物"⟩
theorem rule_c2e25f8bfe74_23 (e : Evidence) (f : String → Fact) :
    ((review check_c2e25f8bfe74_23 e).1 = .recorded ↔
      check_c2e25f8bfe74_23.verbs ≠ [] ∧ e.scope check_c2e25f8bfe74_23.context = .yes ∧
      e.sameSubject check_c2e25f8bfe74_23.subject = .yes ∧
      ∀ v ∈ check_c2e25f8bfe74_23.verbs, e.measure v check_c2e25f8bfe74_23.subject = .yes) ∧
    review check_c2e25f8bfe74_23 {e with outcome := f} = ((review check_c2e25f8bfe74_23 e).1, f check_c2e25f8bfe74_23.subject) :=
  ⟨recorded_iff check_c2e25f8bfe74_23 e, outcome_independent check_c2e25f8bfe74_23 e f⟩
example : tests check_c2e25f8bfe74_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第九条（节选）　本省推动完善政府、创新主体、市场等科技评价体系，健全科技评价制度，加强科技评价专业能力建设，强化评价监督和评价结果运用。
工作措施与目标分列核对
-/
def check_85cd4dd0c58e_9 : Rule :=
  ⟨"本省", ["推动"], "完善政府、创新主体、市场等科技评价体系，健全科技评价制度，加强科技评价专业能力建设，强化评价监督和评价结果运用"⟩
theorem rule_85cd4dd0c58e_9 (e : Evidence) (f : String → Fact) :
    ((review check_85cd4dd0c58e_9 e).1 = .recorded ↔
      check_85cd4dd0c58e_9.verbs ≠ [] ∧ e.scope check_85cd4dd0c58e_9.context = .yes ∧
      e.sameSubject check_85cd4dd0c58e_9.subject = .yes ∧
      ∀ v ∈ check_85cd4dd0c58e_9.verbs, e.measure v check_85cd4dd0c58e_9.subject = .yes) ∧
    review check_85cd4dd0c58e_9 {e with outcome := f} = ((review check_85cd4dd0c58e_9 e).1, f check_85cd4dd0c58e_9.subject) :=
  ⟨recorded_iff check_85cd4dd0c58e_9 e, outcome_independent check_85cd4dd0c58e_9 e f⟩
example : tests check_85cd4dd0c58e_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第十条（节选）　本省推动科技创新与经济社会各领域融合，促进区域协同创新，强化科技创新对城乡协调发展的支撑作用。
工作措施与目标分列核对
-/
def check_85cd4dd0c58e_10 : Rule :=
  ⟨"本省", ["推动"], "科技创新与经济社会各领域融合，促进区域协同创新，强化科技创新对城乡协调发展的支撑作用"⟩
theorem rule_85cd4dd0c58e_10 (e : Evidence) (f : String → Fact) :
    ((review check_85cd4dd0c58e_10 e).1 = .recorded ↔
      check_85cd4dd0c58e_10.verbs ≠ [] ∧ e.scope check_85cd4dd0c58e_10.context = .yes ∧
      e.sameSubject check_85cd4dd0c58e_10.subject = .yes ∧
      ∀ v ∈ check_85cd4dd0c58e_10.verbs, e.measure v check_85cd4dd0c58e_10.subject = .yes) ∧
    review check_85cd4dd0c58e_10 {e with outcome := f} = ((review check_85cd4dd0c58e_10 e).1, f check_85cd4dd0c58e_10.subject) :=
  ⟨recorded_iff check_85cd4dd0c58e_10 e, outcome_independent check_85cd4dd0c58e_10 e f⟩
example : tests check_85cd4dd0c58e_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第二十九条（节选）　鼓励高等学校、科研机构等单位探索创新职务科技成果转化模式。
工作措施与目标分列核对
-/
def check_85cd4dd0c58e_29 : Rule :=
  ⟨"", ["鼓励"], "高等学校、科研机构等单位探索创新职务科技成果转化模式"⟩
theorem rule_85cd4dd0c58e_29 (e : Evidence) (f : String → Fact) :
    ((review check_85cd4dd0c58e_29 e).1 = .recorded ↔
      check_85cd4dd0c58e_29.verbs ≠ [] ∧ e.scope check_85cd4dd0c58e_29.context = .yes ∧
      e.sameSubject check_85cd4dd0c58e_29.subject = .yes ∧
      ∀ v ∈ check_85cd4dd0c58e_29.verbs, e.measure v check_85cd4dd0c58e_29.subject = .yes) ∧
    review check_85cd4dd0c58e_29 {e with outcome := f} = ((review check_85cd4dd0c58e_29 e).1, f check_85cd4dd0c58e_29.subject) :=
  ⟨recorded_iff check_85cd4dd0c58e_29 e, outcome_independent check_85cd4dd0c58e_29 e f⟩
example : tests check_85cd4dd0c58e_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第四十七条（节选）　省人民政府推动跨境投融资便利化，在依法合规、风险可控前提下，促进科技型企业利用境内外金融资源，拓宽科技型企业融资渠道。
工作措施与目标分列核对
-/
def check_85cd4dd0c58e_47 : Rule :=
  ⟨"省人民政府", ["推动"], "跨境投融资便利化，在依法合规、风险可控前提下，促进科技型企业利用境内外金融资源，拓宽科技型企业融资渠道"⟩
theorem rule_85cd4dd0c58e_47 (e : Evidence) (f : String → Fact) :
    ((review check_85cd4dd0c58e_47 e).1 = .recorded ↔
      check_85cd4dd0c58e_47.verbs ≠ [] ∧ e.scope check_85cd4dd0c58e_47.context = .yes ∧
      e.sameSubject check_85cd4dd0c58e_47.subject = .yes ∧
      ∀ v ∈ check_85cd4dd0c58e_47.verbs, e.measure v check_85cd4dd0c58e_47.subject = .yes) ∧
    review check_85cd4dd0c58e_47 {e with outcome := f} = ((review check_85cd4dd0c58e_47 e).1, f check_85cd4dd0c58e_47.subject) :=
  ⟨recorded_iff check_85cd4dd0c58e_47 e, outcome_independent check_85cd4dd0c58e_47 e f⟩
example : tests check_85cd4dd0c58e_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第十九条（节选）　鼓励和规范节能服务机构的发展，支持节能服务机构开展节能咨询、设计、评估、检测、审计、认证、宣传、培训等服务。
两项措施逐项核对
-/
def check_50409fafc431_19 : Rule :=
  ⟨"", ["鼓励", "规范"], "节能服务机构的发展，支持节能服务机构开展节能咨询、设计、评估、检测、审计、认证、宣传、培训等服务"⟩
theorem rule_50409fafc431_19 (e : Evidence) (f : String → Fact) :
    ((review check_50409fafc431_19 e).1 = .recorded ↔
      check_50409fafc431_19.verbs ≠ [] ∧ e.scope check_50409fafc431_19.context = .yes ∧
      e.sameSubject check_50409fafc431_19.subject = .yes ∧
      ∀ v ∈ check_50409fafc431_19.verbs, e.measure v check_50409fafc431_19.subject = .yes) ∧
    review check_50409fafc431_19 {e with outcome := f} = ((review check_50409fafc431_19 e).1, f check_50409fafc431_19.subject) :=
  ⟨recorded_iff check_50409fafc431_19 e, outcome_independent check_50409fafc431_19 e f⟩
example : tests check_50409fafc431_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第四十六条（节选）　引导金融机构为符合条件的节能技术研究开发、节能产品生产以及节能技术改造等项目优先给予信贷支持，促进节能技术研发和推广。
工作措施与目标分列核对
-/
def check_50409fafc431_46 : Rule :=
  ⟨"", ["引导"], "金融机构为符合条件的节能技术研究开发、节能产品生产以及节能技术改造等项目优先给予信贷支持，促进节能技术研发和推广"⟩
theorem rule_50409fafc431_46 (e : Evidence) (f : String → Fact) :
    ((review check_50409fafc431_46 e).1 = .recorded ↔
      check_50409fafc431_46.verbs ≠ [] ∧ e.scope check_50409fafc431_46.context = .yes ∧
      e.sameSubject check_50409fafc431_46.subject = .yes ∧
      ∀ v ∈ check_50409fafc431_46.verbs, e.measure v check_50409fafc431_46.subject = .yes) ∧
    review check_50409fafc431_46 {e with outcome := f} = ((review check_50409fafc431_46 e).1, f check_50409fafc431_46.subject) :=
  ⟨recorded_iff check_50409fafc431_46 e, outcome_independent check_50409fafc431_46 e f⟩
example : tests check_50409fafc431_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第十七条（节选）　鼓励发展绿色、节能、高效的货物运输组织方式，对应用清洁能源、多式联运、甩挂运输等方式予以扶持。
工作措施与目标分列核对
-/
def check_853061e5b1f4_17 : Rule :=
  ⟨"", ["鼓励"], "发展绿色、节能、高效的货物运输组织方式，对应用清洁能源、多式联运、甩挂运输等方式予以扶持"⟩
theorem rule_853061e5b1f4_17 (e : Evidence) (f : String → Fact) :
    ((review check_853061e5b1f4_17 e).1 = .recorded ↔
      check_853061e5b1f4_17.verbs ≠ [] ∧ e.scope check_853061e5b1f4_17.context = .yes ∧
      e.sameSubject check_853061e5b1f4_17.subject = .yes ∧
      ∀ v ∈ check_853061e5b1f4_17.verbs, e.measure v check_853061e5b1f4_17.subject = .yes) ∧
    review check_853061e5b1f4_17 {e with outcome := f} = ((review check_853061e5b1f4_17 e).1, f check_853061e5b1f4_17.subject) :=
  ⟨recorded_iff check_853061e5b1f4_17 e, outcome_independent check_853061e5b1f4_17 e f⟩
example : tests check_853061e5b1f4_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
