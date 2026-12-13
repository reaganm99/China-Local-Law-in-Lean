import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第十一条（节选）　行政机关对企业实施罚款，应当依照法律、法规和规章的规定进行，并使用省人民政府财政部门统一印制的罚款没收专用票据，国家另有规定的除外；
另有规定例外核对
-/
def check_9c6fca3bdf23_11 : Rule :=
  ⟨"行政机关对企业实施罚款，应当依照法律、法规和规章的规定进行，并使用省人民政府财政部门统一印制的罚款没收专用票据，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_9c6fca3bdf23_11 (e : Evidence) :
    review check_9c6fca3bdf23_11 e = branch check_9c6fca3bdf23_11 ↔ matched check_9c6fca3bdf23_11 e :=
  branch_iff check_9c6fca3bdf23_11 e
example : tests check_9c6fca3bdf23_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第十七条（节选）　除法律、法规另有规定外，任何单位和个人不得强制或者变相强制市场主体入会、退会。
另有规定例外核对
-/
def check_abfeea60a4d5_17 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位和个人不得强制或者变相强制市场主体入会、退会", .law, [.regulation], false⟩
theorem rule_abfeea60a4d5_17 (e : Evidence) :
    review check_abfeea60a4d5_17 e = branch check_abfeea60a4d5_17 ↔ matched check_abfeea60a4d5_17 e :=
  branch_iff check_abfeea60a4d5_17 e
example : tests check_abfeea60a4d5_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第二十条（节选）　除法律、法规、规章另有规定外，企业迁移后其持有的有效许可证件不再重复办理。
另有规定例外核对
-/
def check_abfeea60a4d5_20 : Rule :=
  ⟨"除", "法律、法规、规章另有规定", "外，企业迁移后其持有的有效许可证件不再重复办理", .law, [.regulation, .rules], false⟩
theorem rule_abfeea60a4d5_20 (e : Evidence) :
    review check_abfeea60a4d5_20 e = branch check_abfeea60a4d5_20 ↔ matched check_abfeea60a4d5_20 e :=
  branch_iff check_abfeea60a4d5_20 e
example : tests check_abfeea60a4d5_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第三十九条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_abfeea60a4d5_39 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_abfeea60a4d5_39 (e : Evidence) :
    review check_abfeea60a4d5_39 e = branch check_abfeea60a4d5_39 ↔ matched check_abfeea60a4d5_39 e :=
  branch_iff check_abfeea60a4d5_39 e
example : tests check_abfeea60a4d5_39 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第四十二条（节选）　原主管部门不得再要求市场主体加盖本部门印章，法律、法规、规章另有规定的除外。
另有规定例外核对
-/
def check_abfeea60a4d5_42 : Rule :=
  ⟨"原主管部门不得再要求市场主体加盖本部门印章，", "法律、法规、规章另有规定", "的除外", .law, [.regulation, .rules], false⟩
theorem rule_abfeea60a4d5_42 (e : Evidence) :
    review check_abfeea60a4d5_42 e = branch check_abfeea60a4d5_42 ↔ matched check_abfeea60a4d5_42 e :=
  branch_iff check_abfeea60a4d5_42 e
example : tests check_abfeea60a4d5_42 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第四十九条（节选）　行政机关所属事业单位、主管的社会组织及其举办的企业不得开展与本机关所负责行政审批相关的中介服务，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_abfeea60a4d5_49 : Rule :=
  ⟨"行政机关所属事业单位、主管的社会组织及其举办的企业不得开展与本机关所负责行政审批相关的中介服务，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_abfeea60a4d5_49 (e : Evidence) :
    review check_abfeea60a4d5_49 e = branch check_abfeea60a4d5_49 ↔ matched check_abfeea60a4d5_49 e :=
  branch_iff check_abfeea60a4d5_49 e
example : tests check_abfeea60a4d5_49 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、行政法规另有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_ec49ceb88006_54 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规另有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_ec49ceb88006_54 (e : Evidence) :
    review check_ec49ceb88006_54 e = branch check_ec49ceb88006_54 ↔ matched check_ec49ceb88006_54 e :=
  branch_iff check_ec49ceb88006_54 e
example : tests check_ec49ceb88006_54 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_8654a3aeaf9c_50 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_8654a3aeaf9c_50 (e : Evidence) :
    review check_8654a3aeaf9c_50 e = branch check_8654a3aeaf9c_50 ↔ matched check_8654a3aeaf9c_50 e :=
  branch_iff check_8654a3aeaf9c_50 e
example : tests check_8654a3aeaf9c_50 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_4043d8a9983f_53 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_4043d8a9983f_53 (e : Evidence) :
    review check_4043d8a9983f_53 e = branch check_4043d8a9983f_53 ↔ matched check_4043d8a9983f_53 e :=
  branch_iff check_4043d8a9983f_53 e
example : tests check_4043d8a9983f_53 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第七十二条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_831da815302e_72 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_831da815302e_72 (e : Evidence) :
    review check_831da815302e_72 e = branch check_831da815302e_72 ↔ matched check_831da815302e_72 e :=
  branch_iff check_831da815302e_72 e
example : tests check_831da815302e_72 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_1e6ac418b375_36 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_1e6ac418b375_36 (e : Evidence) :
    review check_1e6ac418b375_36 e = branch check_1e6ac418b375_36 ↔ matched check_1e6ac418b375_36 e :=
  branch_iff check_1e6ac418b375_36 e
example : tests check_1e6ac418b375_36 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第十一条（节选）　国家和本省对家庭优待金的增发情形和增发标准另有规定的，按照其规定执行。
另有规定援引核对
-/
def check_e2edd1c806f3_11 : Rule :=
  ⟨"", "国家和本省对家庭优待金的增发情形和增发标准另有规定", "的，按照其规定执行", .stateProvince, [], true⟩
theorem rule_e2edd1c806f3_11 (e : Evidence) :
    review check_e2edd1c806f3_11 e = branch check_e2edd1c806f3_11 ↔ matched check_e2edd1c806f3_11 e :=
  branch_iff check_e2edd1c806f3_11 e
example : tests check_e2edd1c806f3_11 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第四十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_71ae564d8fc3_49 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_71ae564d8fc3_49 (e : Evidence) :
    review check_71ae564d8fc3_49 e = branch check_71ae564d8fc3_49 ↔ matched check_71ae564d8fc3_49 e :=
  branch_iff check_71ae564d8fc3_49 e
example : tests check_71ae564d8fc3_49 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第三条（节选）　出版物进口的监督管理，邮政企业发行报纸、期刊，音像制品的进口、发行，法律、法规另有规定的，从其规定。
另有规定援引核对
-/
def check_246ea1019564_3 : Rule :=
  ⟨"出版物进口的监督管理，邮政企业发行报纸、期刊，音像制品的进口、发行，", "法律、法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_246ea1019564_3 (e : Evidence) :
    review check_246ea1019564_3 e = branch check_246ea1019564_3 ↔ matched check_246ea1019564_3 e :=
  branch_iff check_246ea1019564_3 e
example : tests check_246ea1019564_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_e318118f0e45_50 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_e318118f0e45_50 (e : Evidence) :
    review check_e318118f0e45_50 e = branch check_e318118f0e45_50 ↔ matched check_e318118f0e45_50 e :=
  branch_iff check_e318118f0e45_50 e
example : tests check_e318118f0e45_50 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第六十三条（节选）　违反本条例规定，有关法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_6bc161365c4e_63 : Rule :=
  ⟨"违反本条例规定，", "有关法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_6bc161365c4e_63 (e : Evidence) :
    review check_6bc161365c4e_63 e = branch check_6bc161365c4e_63 ↔ matched check_6bc161365c4e_63 e :=
  branch_iff check_6bc161365c4e_63 e
example : tests check_6bc161365c4e_63 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_d7b7cc1a341d_27 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_d7b7cc1a341d_27 (e : Evidence) :
    review check_d7b7cc1a341d_27 e = branch check_d7b7cc1a341d_27 ↔ matched check_d7b7cc1a341d_27 e :=
  branch_iff check_d7b7cc1a341d_27 e
example : tests check_d7b7cc1a341d_27 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_a2d805f53855_54 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_a2d805f53855_54 (e : Evidence) :
    review check_a2d805f53855_54 e = branch check_a2d805f53855_54 ↔ matched check_a2d805f53855_54 e :=
  branch_iff check_a2d805f53855_54 e
example : tests check_a2d805f53855_54 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第二十四条（节选）　国务院另有规定的，从其规定。
另有规定援引核对
-/
def check_0a05f7f7fd9a_24 : Rule :=
  ⟨"", "国务院另有规定", "的，从其规定", .stateCouncil, [], true⟩
theorem rule_0a05f7f7fd9a_24 (e : Evidence) :
    review check_0a05f7f7fd9a_24 e = branch check_0a05f7f7fd9a_24 ↔ matched check_0a05f7f7fd9a_24 e :=
  branch_iff check_0a05f7f7fd9a_24 e
example : tests check_0a05f7f7fd9a_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第二十五条（节选）　国务院另有规定的，从其规定。
另有规定援引核对
-/
def check_0a05f7f7fd9a_25 : Rule :=
  ⟨"", "国务院另有规定", "的，从其规定", .stateCouncil, [], true⟩
theorem rule_0a05f7f7fd9a_25 (e : Evidence) :
    review check_0a05f7f7fd9a_25 e = branch check_0a05f7f7fd9a_25 ↔ matched check_0a05f7f7fd9a_25 e :=
  branch_iff check_0a05f7f7fd9a_25 e
example : tests check_0a05f7f7fd9a_25 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_17ff11528cde_45 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_17ff11528cde_45 (e : Evidence) :
    review check_17ff11528cde_45 e = branch check_17ff11528cde_45 ↔ matched check_17ff11528cde_45 e :=
  branch_iff check_17ff11528cde_45 e
example : tests check_17ff11528cde_45 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第七十八条（节选）　违反本条例规定，有关法律、行政法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_22c0a992b1de_78 : Rule :=
  ⟨"违反本条例规定，", "有关法律、行政法规已有处罚规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_22c0a992b1de_78 (e : Evidence) :
    review check_22c0a992b1de_78 e = branch check_22c0a992b1de_78 ↔ matched check_22c0a992b1de_78 e :=
  branch_iff check_22c0a992b1de_78 e
example : tests check_22c0a992b1de_78 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第四十条（节选）　集体经营性建设用地出租，集体建设用地使用权的出让及其最高年限、转让、互换、出资、赠与、抵押等，参照同类用途的国有建设用地有关规定执行，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_a99591739121_40 : Rule :=
  ⟨"集体经营性建设用地出租，集体建设用地使用权的出让及其最高年限、转让、互换、出资、赠与、抵押等，参照同类用途的国有建设用地有关规定执行，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_a99591739121_40 (e : Evidence) :
    review check_a99591739121_40 e = branch check_a99591739121_40 ↔ matched check_a99591739121_40 e :=
  branch_iff check_a99591739121_40 e
example : tests check_a99591739121_40 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第六十二条（节选）　违反本办法规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_a99591739121_62 : Rule :=
  ⟨"违反本办法规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_a99591739121_62 (e : Evidence) :
    review check_a99591739121_62 e = branch check_a99591739121_62 ↔ matched check_a99591739121_62 e :=
  branch_iff check_a99591739121_62 e
example : tests check_a99591739121_62 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第五十三条（节选）　违反本办法规定，侵害妇女的合法权益，法律、行政法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_59500a935225_53 : Rule :=
  ⟨"违反本办法规定，侵害妇女的合法权益，", "法律、行政法规已有处罚规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_59500a935225_53 (e : Evidence) :
    review check_59500a935225_53 e = branch check_59500a935225_53 ↔ matched check_59500a935225_53 e :=
  branch_iff check_59500a935225_53 e
example : tests check_59500a935225_53 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第七条（节选）　取得教师资格的人员首次任教，试用期为一年，但国家另有规定的除外。
另有规定例外核对
-/
def check_653be1cb680f_7 : Rule :=
  ⟨"取得教师资格的人员首次任教，试用期为一年，但", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_653be1cb680f_7 (e : Evidence) :
    review check_653be1cb680f_7 e = branch check_653be1cb680f_7 ↔ matched check_653be1cb680f_7 e :=
  branch_iff check_653be1cb680f_7 e
example : tests check_653be1cb680f_7 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第十二条（节选）　未完成服务年限的，不得调离教学岗位或者辞职，但国家和省另有规定的除外。
另有规定例外核对
-/
def check_653be1cb680f_12 : Rule :=
  ⟨"未完成服务年限的，不得调离教学岗位或者辞职，但", "国家和省另有规定", "的除外", .stateProvince, [], false⟩
theorem rule_653be1cb680f_12 (e : Evidence) :
    review check_653be1cb680f_12 e = branch check_653be1cb680f_12 ↔ matched check_653be1cb680f_12 e :=
  branch_iff check_653be1cb680f_12 e
example : tests check_653be1cb680f_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第九条（节选）　法律、法规对讨论决定村集体经济组织财产和成员权益的事项另有规定的，依照其规定。
另有规定援引核对
-/
def check_a76189e16ff2_9 : Rule :=
  ⟨"", "法律、法规对讨论决定村集体经济组织财产和成员权益的事项另有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_a76189e16ff2_9 (e : Evidence) :
    review check_a76189e16ff2_9 e = branch check_a76189e16ff2_9 ↔ matched check_a76189e16ff2_9 e :=
  branch_iff check_a76189e16ff2_9 e
example : tests check_a76189e16ff2_9 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第七条（节选）　国务院另有规定的，从其规定。
另有规定援引核对
-/
def check_f9cd050fb1b9_7 : Rule :=
  ⟨"", "国务院另有规定", "的，从其规定", .stateCouncil, [], true⟩
theorem rule_f9cd050fb1b9_7 (e : Evidence) :
    review check_f9cd050fb1b9_7 e = branch check_f9cd050fb1b9_7 ↔ matched check_f9cd050fb1b9_7 e :=
  branch_iff check_f9cd050fb1b9_7 e
example : tests check_f9cd050fb1b9_7 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第三十五条（节选）　违反本办法规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_f9cd050fb1b9_35 : Rule :=
  ⟨"违反本办法规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_f9cd050fb1b9_35 (e : Evidence) :
    review check_f9cd050fb1b9_35 e = branch check_f9cd050fb1b9_35 ↔ matched check_f9cd050fb1b9_35 e :=
  branch_iff check_f9cd050fb1b9_35 e
example : tests check_f9cd050fb1b9_35 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第六十九条（节选）　法律、行政法规另有规定的，依照其规定。
另有规定援引核对
-/
def check_35382b1984c0_69 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_35382b1984c0_69 (e : Evidence) :
    review check_35382b1984c0_69 e = branch check_35382b1984c0_69 ↔ matched check_35382b1984c0_69 e :=
  branch_iff check_35382b1984c0_69 e
example : tests check_35382b1984c0_69 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第三十七条（节选）　公益性养老机构，经有关部门认定同意变更为经营性养老机构的，其养老服务设施原国有划拨建设用地经有关人民政府批准后，可以办理协议出让、租赁土地手续，补缴土地出让金、租金，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_a0a3e8b3a550_37 : Rule :=
  ⟨"公益性养老机构，经有关部门认定同意变更为经营性养老机构的，其养老服务设施原国有划拨建设用地经有关人民政府批准后，可以办理协议出让、租赁土地手续，补缴土地出让金、租金，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_a0a3e8b3a550_37 (e : Evidence) :
    review check_a0a3e8b3a550_37 e = branch check_a0a3e8b3a550_37 ↔ matched check_a0a3e8b3a550_37 e :=
  branch_iff check_a0a3e8b3a550_37 e
example : tests check_a0a3e8b3a550_37 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_7ccb75805a56_36 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_7ccb75805a56_36 (e : Evidence) :
    review check_7ccb75805a56_36 e = branch check_7ccb75805a56_36 ↔ matched check_7ccb75805a56_36 e :=
  branch_iff check_7ccb75805a56_36 e
example : tests check_7ccb75805a56_36 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第三十四条（节选）　违反本办法规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_d6a105acbdd2_34 : Rule :=
  ⟨"违反本办法规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_d6a105acbdd2_34 (e : Evidence) :
    review check_d6a105acbdd2_34 e = branch check_d6a105acbdd2_34 ↔ matched check_d6a105acbdd2_34 e :=
  branch_iff check_d6a105acbdd2_34 e
example : tests check_d6a105acbdd2_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_d543a621503f_45 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_d543a621503f_45 (e : Evidence) :
    review check_d543a621503f_45 e = branch check_d543a621503f_45 ↔ matched check_d543a621503f_45 e :=
  branch_iff check_d543a621503f_45 e
example : tests check_d543a621503f_45 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_7afb6123e475_48 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_7afb6123e475_48 (e : Evidence) :
    review check_7afb6123e475_48 e = branch check_7afb6123e475_48 ↔ matched check_7afb6123e475_48 e :=
  branch_iff check_7afb6123e475_48 e
example : tests check_7afb6123e475_48 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第四十七条（节选）　违反本条例规定的其他行为，有关法律、法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_5a223fca4f85_47 : Rule :=
  ⟨"违反本条例规定的其他行为，", "有关法律、法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_5a223fca4f85_47 (e : Evidence) :
    review check_5a223fca4f85_47 e = branch check_5a223fca4f85_47 ↔ matched check_5a223fca4f85_47 e :=
  branch_iff check_5a223fca4f85_47 e
example : tests check_5a223fca4f85_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第三十条（节选）　例行监测信息和监督抽查结果由省人民政府林业主管部门予以公布，法律、行政法规另有规定的从其规定。
另有规定援引核对
-/
def check_cf7acbb8e847_30 : Rule :=
  ⟨"例行监测信息和监督抽查结果由省人民政府林业主管部门予以公布，", "法律、行政法规另有规定", "的从其规定", .law, [.administrative], true⟩
theorem rule_cf7acbb8e847_30 (e : Evidence) :
    review check_cf7acbb8e847_30 e = branch check_cf7acbb8e847_30 ↔ matched check_cf7acbb8e847_30 e :=
  branch_iff check_cf7acbb8e847_30 e
example : tests check_cf7acbb8e847_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_df63097d177b_55 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_df63097d177b_55 (e : Evidence) :
    review check_df63097d177b_55 e = branch check_df63097d177b_55 ↔ matched check_df63097d177b_55 e :=
  branch_iff check_df63097d177b_55 e
example : tests check_df63097d177b_55 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第四十七条（节选）　违反本条例规定，有关法律、行政法规另有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_afc61c98027f_47 : Rule :=
  ⟨"违反本条例规定，", "有关法律、行政法规另有处罚规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_afc61c98027f_47 (e : Evidence) :
    review check_afc61c98027f_47 e = branch check_afc61c98027f_47 ↔ matched check_afc61c98027f_47 e :=
  branch_iff check_afc61c98027f_47 e
example : tests check_afc61c98027f_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_48e7f3ed55fa_62 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_48e7f3ed55fa_62 (e : Evidence) :
    review check_48e7f3ed55fa_62 e = branch check_48e7f3ed55fa_62 ↔ matched check_48e7f3ed55fa_62 e :=
  branch_iff check_48e7f3ed55fa_62 e
example : tests check_48e7f3ed55fa_62 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第三十八条（节选）　除国家另有规定外，不对论文、职称外语等作限制性要求。
另有规定例外核对
-/
def check_5d38638ae8f6_38 : Rule :=
  ⟨"除", "国家另有规定", "外，不对论文、职称外语等作限制性要求", .state, [], false⟩
theorem rule_5d38638ae8f6_38 (e : Evidence) :
    review check_5d38638ae8f6_38 e = branch check_5d38638ae8f6_38 ↔ matched check_5d38638ae8f6_38 e :=
  branch_iff check_5d38638ae8f6_38 e
example : tests check_5d38638ae8f6_38 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第五十一条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_5d38638ae8f6_51 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_5d38638ae8f6_51 (e : Evidence) :
    review check_5d38638ae8f6_51 e = branch check_5d38638ae8f6_51 ↔ matched check_5d38638ae8f6_51 e :=
  branch_iff check_5d38638ae8f6_51 e
example : tests check_5d38638ae8f6_51 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第二十二条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_e30e448815a4_22 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_e30e448815a4_22 (e : Evidence) :
    review check_e30e448815a4_22 e = branch check_e30e448815a4_22 ↔ matched check_e30e448815a4_22 e :=
  branch_iff check_e30e448815a4_22 e
example : tests check_e30e448815a4_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第四十一条（节选）　违反本条例的行为，法律、行政法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_980be898e706_41 : Rule :=
  ⟨"违反本条例的行为，", "法律、行政法规已有处罚规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_980be898e706_41 (e : Evidence) :
    review check_980be898e706_41 e = branch check_980be898e706_41 ↔ matched check_980be898e706_41 e :=
  branch_iff check_980be898e706_41 e
example : tests check_980be898e706_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第七十八条（节选）　对违反本条例规定的其他行为，法律、法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_6f620ce6e5e2_78 : Rule :=
  ⟨"对违反本条例规定的其他行为，", "法律、法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_6f620ce6e5e2_78 (e : Evidence) :
    review check_6f620ce6e5e2_78 e = branch check_6f620ce6e5e2_78 ↔ matched check_6f620ce6e5e2_78 e :=
  branch_iff check_6f620ce6e5e2_78 e
example : tests check_6f620ce6e5e2_78 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第三十九条（节选）　鼓励生产者、销售者采取押金返还、以旧换新等方式对其生产、销售的产品进行回收、再利用，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_65e1f07e5d9b_39 : Rule :=
  ⟨"鼓励生产者、销售者采取押金返还、以旧换新等方式对其生产、销售的产品进行回收、再利用，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_65e1f07e5d9b_39 (e : Evidence) :
    review check_65e1f07e5d9b_39 e = branch check_65e1f07e5d9b_39 ↔ matched check_65e1f07e5d9b_39 e :=
  branch_iff check_65e1f07e5d9b_39 e
example : tests check_65e1f07e5d9b_39 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第六十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_65e1f07e5d9b_67 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_65e1f07e5d9b_67 (e : Evidence) :
    review check_65e1f07e5d9b_67 e = branch check_65e1f07e5d9b_67 ↔ matched check_65e1f07e5d9b_67 e :=
  branch_iff check_65e1f07e5d9b_67 e
example : tests check_65e1f07e5d9b_67 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文节选
第三条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_d885dd701812_3 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_d885dd701812_3 (e : Evidence) :
    review check_d885dd701812_3 e = branch check_d885dd701812_3 ↔ matched check_d885dd701812_3 e :=
  branch_iff check_d885dd701812_3 e
example : tests check_d885dd701812_3 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文节选
第二十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_d885dd701812_21 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_d885dd701812_21 (e : Evidence) :
    review check_d885dd701812_21 e = branch check_d885dd701812_21 ↔ matched check_d885dd701812_21 e :=
  branch_iff check_d885dd701812_21 e
example : tests check_d885dd701812_21 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_10edd4804f41_51 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_10edd4804f41_51 (e : Evidence) :
    review check_10edd4804f41_51 e = branch check_10edd4804f41_51 ↔ matched check_10edd4804f41_51 e :=
  branch_iff check_10edd4804f41_51 e
example : tests check_10edd4804f41_51 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_1732def05704_32 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_1732def05704_32 (e : Evidence) :
    review check_1732def05704_32 e = branch check_1732def05704_32 ↔ matched check_1732def05704_32 e :=
  branch_iff check_1732def05704_32 e
example : tests check_1732def05704_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第三十三条（节选）　法律、行政法规对有关部门查处统计违法行为另有规定的，从其规定。
另有规定援引核对
-/
def check_a56f8a6a5c0d_33 : Rule :=
  ⟨"", "法律、行政法规对有关部门查处统计违法行为另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_a56f8a6a5c0d_33 (e : Evidence) :
    review check_a56f8a6a5c0d_33 e = branch check_a56f8a6a5c0d_33 ↔ matched check_a56f8a6a5c0d_33 e :=
  branch_iff check_a56f8a6a5c0d_33 e
example : tests check_a56f8a6a5c0d_33 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第三十二条（节选）　违反本条例的规定，有关法律、行政法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_aa4bd11ffd86_32 : Rule :=
  ⟨"违反本条例的规定，", "有关法律、行政法规已有处罚规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_aa4bd11ffd86_32 (e : Evidence) :
    review check_aa4bd11ffd86_32 e = branch check_aa4bd11ffd86_32 ↔ matched check_aa4bd11ffd86_32 e :=
  branch_iff check_aa4bd11ffd86_32 e
example : tests check_aa4bd11ffd86_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第八条（节选）　行政执法机关应当按照“谁执法、谁负责”的原则将相关行政执法数据归集到行政执法监督信息平台，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_a6f93a69e05a_8 : Rule :=
  ⟨"行政执法机关应当按照“谁执法、谁负责”的原则将相关行政执法数据归集到行政执法监督信息平台，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_a6f93a69e05a_8 (e : Evidence) :
    review check_a6f93a69e05a_8 e = branch check_a6f93a69e05a_8 ↔ matched check_a6f93a69e05a_8 e :=
  branch_iff check_a6f93a69e05a_8 e
example : tests check_a6f93a69e05a_8 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第二条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_423aa4a7cf33_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_423aa4a7cf33_2 (e : Evidence) :
    review check_423aa4a7cf33_2 e = branch check_423aa4a7cf33_2 ↔ matched check_423aa4a7cf33_2 e :=
  branch_iff check_423aa4a7cf33_2 e
example : tests check_423aa4a7cf33_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
