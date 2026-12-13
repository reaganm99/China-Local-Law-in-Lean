import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第十五条（节选）　控制性详细规划存在明显错误或缺陷，需要更正的，组织编制机关应当对错误内容进行核实，更正后按年度向原审批机关报告。
应为事项正反记录核对
-/
def check_162beafa22b5_15 : Rule :=
  ⟨"控制性详细规划存在明显错误或缺陷，需要更正的，组织编制机关", .duty, "对错误内容进行核实，更正后按年度向原审批机关报告"⟩
theorem rule_162beafa22b5_15 (e : Evidence) :
    (review check_162beafa22b5_15 e = present check_162beafa22b5_15.mode ↔ eligible check_162beafa22b5_15 e ∧
      e.confirms check_162beafa22b5_15.conduct = .yes ∧ e.refutes check_162beafa22b5_15.conduct = .no) ∧
    (review check_162beafa22b5_15 e = absent check_162beafa22b5_15.mode ↔ eligible check_162beafa22b5_15 e ∧
      e.confirms check_162beafa22b5_15.conduct = .no ∧ e.refutes check_162beafa22b5_15.conduct = .yes) ∧
    (review check_162beafa22b5_15 e = .conflict ↔ eligible check_162beafa22b5_15 e ∧
      e.confirms check_162beafa22b5_15.conduct = .yes ∧ e.refutes check_162beafa22b5_15.conduct = .yes) :=
  outcomes check_162beafa22b5_15 e
example : tests check_162beafa22b5_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第十九条（节选）　在城市、镇规划区内以划拨方式取得国有土地使用权的建设项目，建设单位应当持建设项目批准、核准、备案文件、建设项目选址意见书和有关材料，向所在地自然资源规划主管部门申请建设用地规划许可证。
应为事项正反记录核对
-/
def check_162beafa22b5_19 : Rule :=
  ⟨"在城市、镇规划区内以划拨方式取得国有土地使用权的建设项目，建设单位", .duty, "持建设项目批准、核准、备案文件、建设项目选址意见书和有关材料，向所在地自然资源规划主管部门申请建设用地规划许可证"⟩
theorem rule_162beafa22b5_19 (e : Evidence) :
    (review check_162beafa22b5_19 e = present check_162beafa22b5_19.mode ↔ eligible check_162beafa22b5_19 e ∧
      e.confirms check_162beafa22b5_19.conduct = .yes ∧ e.refutes check_162beafa22b5_19.conduct = .no) ∧
    (review check_162beafa22b5_19 e = absent check_162beafa22b5_19.mode ↔ eligible check_162beafa22b5_19 e ∧
      e.confirms check_162beafa22b5_19.conduct = .no ∧ e.refutes check_162beafa22b5_19.conduct = .yes) ∧
    (review check_162beafa22b5_19 e = .conflict ↔ eligible check_162beafa22b5_19 e ∧
      e.confirms check_162beafa22b5_19.conduct = .yes ∧ e.refutes check_162beafa22b5_19.conduct = .yes) :=
  outcomes check_162beafa22b5_19 e
example : tests check_162beafa22b5_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第九条（节选）　各类市政公用管线专项规划应当与管廊专项规划相衔接。
应为事项正反记录核对
-/
def check_fc1a75d9e9cf_9 : Rule :=
  ⟨"各类市政公用管线专项规划", .duty, "与管廊专项规划相衔接"⟩
theorem rule_fc1a75d9e9cf_9 (e : Evidence) :
    (review check_fc1a75d9e9cf_9 e = present check_fc1a75d9e9cf_9.mode ↔ eligible check_fc1a75d9e9cf_9 e ∧
      e.confirms check_fc1a75d9e9cf_9.conduct = .yes ∧ e.refutes check_fc1a75d9e9cf_9.conduct = .no) ∧
    (review check_fc1a75d9e9cf_9 e = absent check_fc1a75d9e9cf_9.mode ↔ eligible check_fc1a75d9e9cf_9 e ∧
      e.confirms check_fc1a75d9e9cf_9.conduct = .no ∧ e.refutes check_fc1a75d9e9cf_9.conduct = .yes) ∧
    (review check_fc1a75d9e9cf_9 e = .conflict ↔ eligible check_fc1a75d9e9cf_9 e ∧
      e.confirms check_fc1a75d9e9cf_9.conduct = .yes ∧ e.refutes check_fc1a75d9e9cf_9.conduct = .yes) :=
  outcomes check_fc1a75d9e9cf_9 e
example : tests check_fc1a75d9e9cf_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第十二条（节选）　建设单位或者个人应当从工程立项起，向勘察、设计、施工和监理单位提出编制移交建设工程档案的要求，做到建设工程档案材料的收集、编制与工程进度同步，保证建设工程档案材料的完整。
应为事项正反记录核对
-/
def check_a064dd8dea17_12 : Rule :=
  ⟨"建设单位或者个人", .duty, "从工程立项起，向勘察、设计、施工和监理单位提出编制移交建设工程档案的要求，做到建设工程档案材料的收集、编制与工程进度同步，保证建设工程档案材料的完整"⟩
theorem rule_a064dd8dea17_12 (e : Evidence) :
    (review check_a064dd8dea17_12 e = present check_a064dd8dea17_12.mode ↔ eligible check_a064dd8dea17_12 e ∧
      e.confirms check_a064dd8dea17_12.conduct = .yes ∧ e.refutes check_a064dd8dea17_12.conduct = .no) ∧
    (review check_a064dd8dea17_12 e = absent check_a064dd8dea17_12.mode ↔ eligible check_a064dd8dea17_12 e ∧
      e.confirms check_a064dd8dea17_12.conduct = .no ∧ e.refutes check_a064dd8dea17_12.conduct = .yes) ∧
    (review check_a064dd8dea17_12 e = .conflict ↔ eligible check_a064dd8dea17_12 e ∧
      e.confirms check_a064dd8dea17_12.conduct = .yes ∧ e.refutes check_a064dd8dea17_12.conduct = .yes) :=
  outcomes check_a064dd8dea17_12 e
example : tests check_a064dd8dea17_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第八条（节选）　依法批准的绿色发展总体规划，非经法定程序任何单位和个人不得擅自改变。
禁止事项正反记录核对
-/
def check_1445905ad4fa_8 : Rule :=
  ⟨"依法批准的绿色发展总体规划，非经法定程序任何单位和个人", .ban, "擅自改变"⟩
theorem rule_1445905ad4fa_8 (e : Evidence) :
    (review check_1445905ad4fa_8 e = present check_1445905ad4fa_8.mode ↔ eligible check_1445905ad4fa_8 e ∧
      e.confirms check_1445905ad4fa_8.conduct = .yes ∧ e.refutes check_1445905ad4fa_8.conduct = .no) ∧
    (review check_1445905ad4fa_8 e = absent check_1445905ad4fa_8.mode ↔ eligible check_1445905ad4fa_8 e ∧
      e.confirms check_1445905ad4fa_8.conduct = .no ∧ e.refutes check_1445905ad4fa_8.conduct = .yes) ∧
    (review check_1445905ad4fa_8 e = .conflict ↔ eligible check_1445905ad4fa_8 e ∧
      e.confirms check_1445905ad4fa_8.conduct = .yes ∧ e.refutes check_1445905ad4fa_8.conduct = .yes) :=
  outcomes check_1445905ad4fa_8 e
example : tests check_1445905ad4fa_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第三条（节选）　文明行为促进工作应当坚持党委统一领导、党政齐抓共管、公众参与、奖惩结合、系统推进的原则，形成共建、共治、共享文明建设长效机制。
应为事项正反记录核对
-/
def check_c36ce0762149_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "坚持党委统一领导、党政齐抓共管、公众参与、奖惩结合、系统推进的原则，形成共建、共治、共享文明建设长效机制"⟩
theorem rule_c36ce0762149_3 (e : Evidence) :
    (review check_c36ce0762149_3 e = present check_c36ce0762149_3.mode ↔ eligible check_c36ce0762149_3 e ∧
      e.confirms check_c36ce0762149_3.conduct = .yes ∧ e.refutes check_c36ce0762149_3.conduct = .no) ∧
    (review check_c36ce0762149_3 e = absent check_c36ce0762149_3.mode ↔ eligible check_c36ce0762149_3 e ∧
      e.confirms check_c36ce0762149_3.conduct = .no ∧ e.refutes check_c36ce0762149_3.conduct = .yes) ∧
    (review check_c36ce0762149_3 e = .conflict ↔ eligible check_c36ce0762149_3 e ∧
      e.confirms check_c36ce0762149_3.conduct = .yes ∧ e.refutes check_c36ce0762149_3.conduct = .yes) :=
  outcomes check_c36ce0762149_3 e
example : tests check_c36ce0762149_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第五条（节选）　市、区人民政府必须将服务行业污染防治工作纳入环境保护规划，合理划分功能区和建设布局，加强相配套的市政公共设施建设，采取防治措施，防治或者减轻服务行业环境污染。
应为事项正反记录核对
-/
def check_61f8618d7f65_5 : Rule :=
  ⟨"市、区人民政府", .duty, "将服务行业污染防治工作纳入环境保护规划，合理划分功能区和建设布局，加强相配套的市政公共设施建设，采取防治措施，防治或者减轻服务行业环境污染"⟩
theorem rule_61f8618d7f65_5 (e : Evidence) :
    (review check_61f8618d7f65_5 e = present check_61f8618d7f65_5.mode ↔ eligible check_61f8618d7f65_5 e ∧
      e.confirms check_61f8618d7f65_5.conduct = .yes ∧ e.refutes check_61f8618d7f65_5.conduct = .no) ∧
    (review check_61f8618d7f65_5 e = absent check_61f8618d7f65_5.mode ↔ eligible check_61f8618d7f65_5 e ∧
      e.confirms check_61f8618d7f65_5.conduct = .no ∧ e.refutes check_61f8618d7f65_5.conduct = .yes) ∧
    (review check_61f8618d7f65_5 e = .conflict ↔ eligible check_61f8618d7f65_5 e ∧
      e.confirms check_61f8618d7f65_5.conduct = .yes ∧ e.refutes check_61f8618d7f65_5.conduct = .yes) :=
  outcomes check_61f8618d7f65_5 e
example : tests check_61f8618d7f65_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第三条（节选）　殡葬管理应当积极地、有步骤地实行火葬，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事。
应为事项正反记录核对
-/
def check_907ec1880fad_3 : Rule :=
  ⟨"殡葬管理", .duty, "积极地、有步骤地实行火葬，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事"⟩
theorem rule_907ec1880fad_3 (e : Evidence) :
    (review check_907ec1880fad_3 e = present check_907ec1880fad_3.mode ↔ eligible check_907ec1880fad_3 e ∧
      e.confirms check_907ec1880fad_3.conduct = .yes ∧ e.refutes check_907ec1880fad_3.conduct = .no) ∧
    (review check_907ec1880fad_3 e = absent check_907ec1880fad_3.mode ↔ eligible check_907ec1880fad_3 e ∧
      e.confirms check_907ec1880fad_3.conduct = .no ∧ e.refutes check_907ec1880fad_3.conduct = .yes) ∧
    (review check_907ec1880fad_3 e = .conflict ↔ eligible check_907ec1880fad_3 e ∧
      e.confirms check_907ec1880fad_3.conduct = .yes ∧ e.refutes check_907ec1880fad_3.conduct = .yes) :=
  outcomes check_907ec1880fad_3 e
example : tests check_907ec1880fad_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第十二条（节选）　辖区生态环境保护主管部门和其他负有生态环境保护监督管理职责的部门应当及时受理，并依法查处。
应为事项正反记录核对
-/
def check_666ea80f18bf_12 : Rule :=
  ⟨"辖区生态环境保护主管部门和其他负有生态环境保护监督管理职责的部门", .duty, "及时受理，并依法查处"⟩
theorem rule_666ea80f18bf_12 (e : Evidence) :
    (review check_666ea80f18bf_12 e = present check_666ea80f18bf_12.mode ↔ eligible check_666ea80f18bf_12 e ∧
      e.confirms check_666ea80f18bf_12.conduct = .yes ∧ e.refutes check_666ea80f18bf_12.conduct = .no) ∧
    (review check_666ea80f18bf_12 e = absent check_666ea80f18bf_12.mode ↔ eligible check_666ea80f18bf_12 e ∧
      e.confirms check_666ea80f18bf_12.conduct = .no ∧ e.refutes check_666ea80f18bf_12.conduct = .yes) ∧
    (review check_666ea80f18bf_12 e = .conflict ↔ eligible check_666ea80f18bf_12 e ∧
      e.confirms check_666ea80f18bf_12.conduct = .yes ∧ e.refutes check_666ea80f18bf_12.conduct = .yes) :=
  outcomes check_666ea80f18bf_12 e
example : tests check_666ea80f18bf_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第三十二条（节选）　物业服务合同或者前期物业服务合同应当包含生活垃圾分类投放的提示内容。
应为事项正反记录核对
-/
def check_31c67b253720_32 : Rule :=
  ⟨"物业服务合同或者前期物业服务合同", .duty, "包含生活垃圾分类投放的提示内容"⟩
theorem rule_31c67b253720_32 (e : Evidence) :
    (review check_31c67b253720_32 e = present check_31c67b253720_32.mode ↔ eligible check_31c67b253720_32 e ∧
      e.confirms check_31c67b253720_32.conduct = .yes ∧ e.refutes check_31c67b253720_32.conduct = .no) ∧
    (review check_31c67b253720_32 e = absent check_31c67b253720_32.mode ↔ eligible check_31c67b253720_32 e ∧
      e.confirms check_31c67b253720_32.conduct = .no ∧ e.refutes check_31c67b253720_32.conduct = .yes) ∧
    (review check_31c67b253720_32 e = .conflict ↔ eligible check_31c67b253720_32 e ∧
      e.confirms check_31c67b253720_32.conduct = .yes ∧ e.refutes check_31c67b253720_32.conduct = .yes) :=
  outcomes check_31c67b253720_32 e
example : tests check_31c67b253720_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
