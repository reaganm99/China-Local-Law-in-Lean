import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第十七条（节选）　省海事管理机构应当对本省管辖通航水域航行的客船、渡船的证书、文书和航行资料逐步采用多证合一的管理方式。
应为事项正反记录核对
-/
def check_2916068213cd_17 : Rule :=
  ⟨"省海事管理机构", .duty, "对本省管辖通航水域航行的客船、渡船的证书、文书和航行资料逐步采用多证合一的管理方式"⟩
theorem rule_2916068213cd_17 (e : Evidence) :
    (review check_2916068213cd_17 e = present check_2916068213cd_17.mode ↔ eligible check_2916068213cd_17 e ∧
      e.confirms check_2916068213cd_17.conduct = .yes ∧ e.refutes check_2916068213cd_17.conduct = .no) ∧
    (review check_2916068213cd_17 e = absent check_2916068213cd_17.mode ↔ eligible check_2916068213cd_17 e ∧
      e.confirms check_2916068213cd_17.conduct = .no ∧ e.refutes check_2916068213cd_17.conduct = .yes) ∧
    (review check_2916068213cd_17 e = .conflict ↔ eligible check_2916068213cd_17 e ∧
      e.confirms check_2916068213cd_17.conduct = .yes ∧ e.refutes check_2916068213cd_17.conduct = .yes) :=
  outcomes check_2916068213cd_17 e
example : tests check_2916068213cd_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第二条（节选）　乡镇人民代表大会应当坚持中国共产党的领导，坚持民主集中制，依法行使职权，维护本行政区域人民群众的根本利益。
应为事项正反记录核对
-/
def check_42ec4a660a56_2 : Rule :=
  ⟨"乡镇人民代表大会", .duty, "坚持中国共产党的领导，坚持民主集中制，依法行使职权，维护本行政区域人民群众的根本利益"⟩
theorem rule_42ec4a660a56_2 (e : Evidence) :
    (review check_42ec4a660a56_2 e = present check_42ec4a660a56_2.mode ↔ eligible check_42ec4a660a56_2 e ∧
      e.confirms check_42ec4a660a56_2.conduct = .yes ∧ e.refutes check_42ec4a660a56_2.conduct = .no) ∧
    (review check_42ec4a660a56_2 e = absent check_42ec4a660a56_2.mode ↔ eligible check_42ec4a660a56_2 e ∧
      e.confirms check_42ec4a660a56_2.conduct = .no ∧ e.refutes check_42ec4a660a56_2.conduct = .yes) ∧
    (review check_42ec4a660a56_2 e = .conflict ↔ eligible check_42ec4a660a56_2 e ∧
      e.confirms check_42ec4a660a56_2.conduct = .yes ∧ e.refutes check_42ec4a660a56_2.conduct = .yes) :=
  outcomes check_42ec4a660a56_2 e
example : tests check_42ec4a660a56_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第三条（节选）　对财政确有困难的乡镇，上一级人民政府应当给予补助。
应为事项正反记录核对
-/
def check_42ec4a660a56_3 : Rule :=
  ⟨"对财政确有困难的乡镇，上一级人民政府", .duty, "给予补助"⟩
theorem rule_42ec4a660a56_3 (e : Evidence) :
    (review check_42ec4a660a56_3 e = present check_42ec4a660a56_3.mode ↔ eligible check_42ec4a660a56_3 e ∧
      e.confirms check_42ec4a660a56_3.conduct = .yes ∧ e.refutes check_42ec4a660a56_3.conduct = .no) ∧
    (review check_42ec4a660a56_3 e = absent check_42ec4a660a56_3.mode ↔ eligible check_42ec4a660a56_3 e ∧
      e.confirms check_42ec4a660a56_3.conduct = .no ∧ e.refutes check_42ec4a660a56_3.conduct = .yes) ∧
    (review check_42ec4a660a56_3 e = .conflict ↔ eligible check_42ec4a660a56_3 e ∧
      e.confirms check_42ec4a660a56_3.conduct = .yes ∧ e.refutes check_42ec4a660a56_3.conduct = .yes) :=
  outcomes check_42ec4a660a56_3 e
example : tests check_42ec4a660a56_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第十条（节选）　乡镇人民代表大会举行会议期间，应当成立预算审查小组，对乡镇人民政府提出的预算草案或决算草案进行审查，向大会主席团提出预算草案或决算草案的审查报告。
应为事项正反记录核对
-/
def check_a3165bd450e6_10 : Rule :=
  ⟨"乡镇人民代表大会举行会议期间，", .duty, "成立预算审查小组，对乡镇人民政府提出的预算草案或决算草案进行审查，向大会主席团提出预算草案或决算草案的审查报告"⟩
theorem rule_a3165bd450e6_10 (e : Evidence) :
    (review check_a3165bd450e6_10 e = present check_a3165bd450e6_10.mode ↔ eligible check_a3165bd450e6_10 e ∧
      e.confirms check_a3165bd450e6_10.conduct = .yes ∧ e.refutes check_a3165bd450e6_10.conduct = .no) ∧
    (review check_a3165bd450e6_10 e = absent check_a3165bd450e6_10.mode ↔ eligible check_a3165bd450e6_10 e ∧
      e.confirms check_a3165bd450e6_10.conduct = .no ∧ e.refutes check_a3165bd450e6_10.conduct = .yes) ∧
    (review check_a3165bd450e6_10 e = .conflict ↔ eligible check_a3165bd450e6_10 e ∧
      e.confirms check_a3165bd450e6_10.conduct = .yes ∧ e.refutes check_a3165bd450e6_10.conduct = .yes) :=
  outcomes check_a3165bd450e6_10 e
example : tests check_a3165bd450e6_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第十六条（节选）　提请省人大常委会讨论、决定的重大事项，省人大常委会应当在四个月内进行审议。
应为事项正反记录核对
-/
def check_89b11d5aa2ba_16 : Rule :=
  ⟨"提请省人大常委会讨论、决定的重大事项，省人大常委会", .duty, "在四个月内进行审议"⟩
theorem rule_89b11d5aa2ba_16 (e : Evidence) :
    (review check_89b11d5aa2ba_16 e = present check_89b11d5aa2ba_16.mode ↔ eligible check_89b11d5aa2ba_16 e ∧
      e.confirms check_89b11d5aa2ba_16.conduct = .yes ∧ e.refutes check_89b11d5aa2ba_16.conduct = .no) ∧
    (review check_89b11d5aa2ba_16 e = absent check_89b11d5aa2ba_16.mode ↔ eligible check_89b11d5aa2ba_16 e ∧
      e.confirms check_89b11d5aa2ba_16.conduct = .no ∧ e.refutes check_89b11d5aa2ba_16.conduct = .yes) ∧
    (review check_89b11d5aa2ba_16 e = .conflict ↔ eligible check_89b11d5aa2ba_16 e ∧
      e.confirms check_89b11d5aa2ba_16.conduct = .yes ∧ e.refutes check_89b11d5aa2ba_16.conduct = .yes) :=
  outcomes check_89b11d5aa2ba_16 e
example : tests check_89b11d5aa2ba_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第十六条（节选）　经营者应当遵循公平、合法和诚实信用的原则，自主制定除实行政府指导价、政府定价以外的商品和服务的价格。
应为事项正反记录核对
-/
def check_44b241a4025d_16 : Rule :=
  ⟨"经营者", .duty, "遵循公平、合法和诚实信用的原则，自主制定除实行政府指导价、政府定价以外的商品和服务的价格"⟩
theorem rule_44b241a4025d_16 (e : Evidence) :
    (review check_44b241a4025d_16 e = present check_44b241a4025d_16.mode ↔ eligible check_44b241a4025d_16 e ∧
      e.confirms check_44b241a4025d_16.conduct = .yes ∧ e.refutes check_44b241a4025d_16.conduct = .no) ∧
    (review check_44b241a4025d_16 e = absent check_44b241a4025d_16.mode ↔ eligible check_44b241a4025d_16 e ∧
      e.confirms check_44b241a4025d_16.conduct = .no ∧ e.refutes check_44b241a4025d_16.conduct = .yes) ∧
    (review check_44b241a4025d_16 e = .conflict ↔ eligible check_44b241a4025d_16 e ∧
      e.confirms check_44b241a4025d_16.conduct = .yes ∧ e.refutes check_44b241a4025d_16.conduct = .yes) :=
  outcomes check_44b241a4025d_16 e
example : tests check_44b241a4025d_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第二十七条（节选）　当重要的农副产品或者其他关系国计民生的商品和服务价格显著上涨或者显著下降时，省人民政府或者省人民政府授权的下级人民政府应当依照国家规定，对部分商品和服务采取规定最高限价或者最低限价等价格干预措施。
应为事项正反记录核对
-/
def check_44b241a4025d_27 : Rule :=
  ⟨"当重要的农副产品或者其他关系国计民生的商品和服务价格显著上涨或者显著下降时，省人民政府或者省人民政府授权的下级人民政府", .duty, "依照国家规定，对部分商品和服务采取规定最高限价或者最低限价等价格干预措施"⟩
theorem rule_44b241a4025d_27 (e : Evidence) :
    (review check_44b241a4025d_27 e = present check_44b241a4025d_27.mode ↔ eligible check_44b241a4025d_27 e ∧
      e.confirms check_44b241a4025d_27.conduct = .yes ∧ e.refutes check_44b241a4025d_27.conduct = .no) ∧
    (review check_44b241a4025d_27 e = absent check_44b241a4025d_27.mode ↔ eligible check_44b241a4025d_27 e ∧
      e.confirms check_44b241a4025d_27.conduct = .no ∧ e.refutes check_44b241a4025d_27.conduct = .yes) ∧
    (review check_44b241a4025d_27 e = .conflict ↔ eligible check_44b241a4025d_27 e ∧
      e.confirms check_44b241a4025d_27.conduct = .yes ∧ e.refutes check_44b241a4025d_27.conduct = .yes) :=
  outcomes check_44b241a4025d_27 e
example : tests check_44b241a4025d_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第二十七条（节选）　省人民政府政务服务管理部门牵头推行政务服务一网通办，各级各部门应当将各类政务服务系统与省一体化政务服务平台进行整合对接和数据共享。
应为事项正反记录核对
-/
def check_383ee5cc2574_27 : Rule :=
  ⟨"省人民政府政务服务管理部门牵头推行政务服务一网通办，各级各部门", .duty, "将各类政务服务系统与省一体化政务服务平台进行整合对接和数据共享"⟩
theorem rule_383ee5cc2574_27 (e : Evidence) :
    (review check_383ee5cc2574_27 e = present check_383ee5cc2574_27.mode ↔ eligible check_383ee5cc2574_27 e ∧
      e.confirms check_383ee5cc2574_27.conduct = .yes ∧ e.refutes check_383ee5cc2574_27.conduct = .no) ∧
    (review check_383ee5cc2574_27 e = absent check_383ee5cc2574_27.mode ↔ eligible check_383ee5cc2574_27 e ∧
      e.confirms check_383ee5cc2574_27.conduct = .no ∧ e.refutes check_383ee5cc2574_27.conduct = .yes) ∧
    (review check_383ee5cc2574_27 e = .conflict ↔ eligible check_383ee5cc2574_27 e ∧
      e.confirms check_383ee5cc2574_27.conduct = .yes ∧ e.refutes check_383ee5cc2574_27.conduct = .yes) :=
  outcomes check_383ee5cc2574_27 e
example : tests check_383ee5cc2574_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第三十四条（节选）　省人民政府应当建立全省统一的涉企政策信息发布平台。
应为事项正反记录核对
-/
def check_383ee5cc2574_34 : Rule :=
  ⟨"省人民政府", .duty, "建立全省统一的涉企政策信息发布平台"⟩
theorem rule_383ee5cc2574_34 (e : Evidence) :
    (review check_383ee5cc2574_34 e = present check_383ee5cc2574_34.mode ↔ eligible check_383ee5cc2574_34 e ∧
      e.confirms check_383ee5cc2574_34.conduct = .yes ∧ e.refutes check_383ee5cc2574_34.conduct = .no) ∧
    (review check_383ee5cc2574_34 e = absent check_383ee5cc2574_34.mode ↔ eligible check_383ee5cc2574_34 e ∧
      e.confirms check_383ee5cc2574_34.conduct = .no ∧ e.refutes check_383ee5cc2574_34.conduct = .yes) ∧
    (review check_383ee5cc2574_34 e = .conflict ↔ eligible check_383ee5cc2574_34 e ∧
      e.confirms check_383ee5cc2574_34.conduct = .yes ∧ e.refutes check_383ee5cc2574_34.conduct = .yes) :=
  outcomes check_383ee5cc2574_34 e
example : tests check_383ee5cc2574_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第二十七条（节选）　县级以上人民政府应当制定具体办法，鼓励和支持本行政区域内的国家机关、社会团体、学校以及其他企业事业单位在不影响正常工作、生产、教学秩序和保障安全的情况下，向公众开放体育设施。
应为事项正反记录核对
-/
def check_b53a8b4113ec_27 : Rule :=
  ⟨"县级以上人民政府", .duty, "制定具体办法，鼓励和支持本行政区域内的国家机关、社会团体、学校以及其他企业事业单位在不影响正常工作、生产、教学秩序和保障安全的情况下，向公众开放体育设施"⟩
theorem rule_b53a8b4113ec_27 (e : Evidence) :
    (review check_b53a8b4113ec_27 e = present check_b53a8b4113ec_27.mode ↔ eligible check_b53a8b4113ec_27 e ∧
      e.confirms check_b53a8b4113ec_27.conduct = .yes ∧ e.refutes check_b53a8b4113ec_27.conduct = .no) ∧
    (review check_b53a8b4113ec_27 e = absent check_b53a8b4113ec_27.mode ↔ eligible check_b53a8b4113ec_27 e ∧
      e.confirms check_b53a8b4113ec_27.conduct = .no ∧ e.refutes check_b53a8b4113ec_27.conduct = .yes) ∧
    (review check_b53a8b4113ec_27 e = .conflict ↔ eligible check_b53a8b4113ec_27 e ∧
      e.confirms check_b53a8b4113ec_27.conduct = .yes ∧ e.refutes check_b53a8b4113ec_27.conduct = .yes) :=
  outcomes check_b53a8b4113ec_27 e
example : tests check_b53a8b4113ec_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第二十九条（节选）　公共体育设施应当在全民健身日向公众免费开放。
应为事项正反记录核对
-/
def check_b53a8b4113ec_29 : Rule :=
  ⟨"公共体育设施", .duty, "在全民健身日向公众免费开放"⟩
theorem rule_b53a8b4113ec_29 (e : Evidence) :
    (review check_b53a8b4113ec_29 e = present check_b53a8b4113ec_29.mode ↔ eligible check_b53a8b4113ec_29 e ∧
      e.confirms check_b53a8b4113ec_29.conduct = .yes ∧ e.refutes check_b53a8b4113ec_29.conduct = .no) ∧
    (review check_b53a8b4113ec_29 e = absent check_b53a8b4113ec_29.mode ↔ eligible check_b53a8b4113ec_29 e ∧
      e.confirms check_b53a8b4113ec_29.conduct = .no ∧ e.refutes check_b53a8b4113ec_29.conduct = .yes) ∧
    (review check_b53a8b4113ec_29 e = .conflict ↔ eligible check_b53a8b4113ec_29 e ∧
      e.confirms check_b53a8b4113ec_29.conduct = .yes ∧ e.refutes check_b53a8b4113ec_29.conduct = .yes) :=
  outcomes check_b53a8b4113ec_29 e
example : tests check_b53a8b4113ec_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第七条（节选）　省农业机械管理部门应当会同省财政部门、发展和改革部门，根据促进农业结构调整、保护自然资源与生态环境、推广农业新技术与加快农机具更新的原则，结合本省实际，确定、公布本省支持推广的农业机械产品目录，并适时调整。
应为事项正反记录核对
-/
def check_45a90e957fdf_7 : Rule :=
  ⟨"省农业机械管理部门", .duty, "会同省财政部门、发展和改革部门，根据促进农业结构调整、保护自然资源与生态环境、推广农业新技术与加快农机具更新的原则，结合本省实际，确定、公布本省支持推广的农业机械产品目录，并适时调整"⟩
theorem rule_45a90e957fdf_7 (e : Evidence) :
    (review check_45a90e957fdf_7 e = present check_45a90e957fdf_7.mode ↔ eligible check_45a90e957fdf_7 e ∧
      e.confirms check_45a90e957fdf_7.conduct = .yes ∧ e.refutes check_45a90e957fdf_7.conduct = .no) ∧
    (review check_45a90e957fdf_7 e = absent check_45a90e957fdf_7.mode ↔ eligible check_45a90e957fdf_7 e ∧
      e.confirms check_45a90e957fdf_7.conduct = .no ∧ e.refutes check_45a90e957fdf_7.conduct = .yes) ∧
    (review check_45a90e957fdf_7 e = .conflict ↔ eligible check_45a90e957fdf_7 e ∧
      e.confirms check_45a90e957fdf_7.conduct = .yes ∧ e.refutes check_45a90e957fdf_7.conduct = .yes) :=
  outcomes check_45a90e957fdf_7 e
example : tests check_45a90e957fdf_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第三十一条（节选）　选举委员会应当向选民介绍代表候选人情况。
应为事项正反记录核对
-/
def check_27397d0c188a_31 : Rule :=
  ⟨"选举委员会", .duty, "向选民介绍代表候选人情况"⟩
theorem rule_27397d0c188a_31 (e : Evidence) :
    (review check_27397d0c188a_31 e = present check_27397d0c188a_31.mode ↔ eligible check_27397d0c188a_31 e ∧
      e.confirms check_27397d0c188a_31.conduct = .yes ∧ e.refutes check_27397d0c188a_31.conduct = .no) ∧
    (review check_27397d0c188a_31 e = absent check_27397d0c188a_31.mode ↔ eligible check_27397d0c188a_31 e ∧
      e.confirms check_27397d0c188a_31.conduct = .no ∧ e.refutes check_27397d0c188a_31.conduct = .yes) ∧
    (review check_27397d0c188a_31 e = .conflict ↔ eligible check_27397d0c188a_31 e ∧
      e.confirms check_27397d0c188a_31.conduct = .yes ∧ e.refutes check_27397d0c188a_31.conduct = .yes) :=
  outcomes check_27397d0c188a_31 e
example : tests check_27397d0c188a_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第三十九条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_27397d0c188a_39 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_27397d0c188a_39 (e : Evidence) :
    (review check_27397d0c188a_39 e = present check_27397d0c188a_39.mode ↔ eligible check_27397d0c188a_39 e ∧
      e.confirms check_27397d0c188a_39.conduct = .yes ∧ e.refutes check_27397d0c188a_39.conduct = .no) ∧
    (review check_27397d0c188a_39 e = absent check_27397d0c188a_39.mode ↔ eligible check_27397d0c188a_39 e ∧
      e.confirms check_27397d0c188a_39.conduct = .no ∧ e.refutes check_27397d0c188a_39.conduct = .yes) ∧
    (review check_27397d0c188a_39 e = .conflict ↔ eligible check_27397d0c188a_39 e ∧
      e.confirms check_27397d0c188a_39.conduct = .yes ∧ e.refutes check_27397d0c188a_39.conduct = .yes) :=
  outcomes check_27397d0c188a_39 e
example : tests check_27397d0c188a_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第七条（节选）　售出的商品经依法认定为假冒、劣质的或者无产品名称、厂名、厂址的，经营者必须无条件地承担退货责任。
应为事项正反记录核对
-/
def check_4ca434741c2d_7 : Rule :=
  ⟨"售出的商品经依法认定为假冒、劣质的或者无产品名称、厂名、厂址的，经营者", .duty, "无条件地承担退货责任"⟩
theorem rule_4ca434741c2d_7 (e : Evidence) :
    (review check_4ca434741c2d_7 e = present check_4ca434741c2d_7.mode ↔ eligible check_4ca434741c2d_7 e ∧
      e.confirms check_4ca434741c2d_7.conduct = .yes ∧ e.refutes check_4ca434741c2d_7.conduct = .no) ∧
    (review check_4ca434741c2d_7 e = absent check_4ca434741c2d_7.mode ↔ eligible check_4ca434741c2d_7 e ∧
      e.confirms check_4ca434741c2d_7.conduct = .no ∧ e.refutes check_4ca434741c2d_7.conduct = .yes) ∧
    (review check_4ca434741c2d_7 e = .conflict ↔ eligible check_4ca434741c2d_7 e ∧
      e.confirms check_4ca434741c2d_7.conduct = .yes ∧ e.refutes check_4ca434741c2d_7.conduct = .yes) :=
  outcomes check_4ca434741c2d_7 e
example : tests check_4ca434741c2d_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第十四条（节选）　地方金融组织的控股股东、实际控制人、董事、监事、高级管理人员应当按照国家有关规定和组织章程执行关联交易事项表决回避。
应为事项正反记录核对
-/
def check_3267d4dc36fb_14 : Rule :=
  ⟨"地方金融组织的控股股东、实际控制人、董事、监事、高级管理人员", .duty, "按照国家有关规定和组织章程执行关联交易事项表决回避"⟩
theorem rule_3267d4dc36fb_14 (e : Evidence) :
    (review check_3267d4dc36fb_14 e = present check_3267d4dc36fb_14.mode ↔ eligible check_3267d4dc36fb_14 e ∧
      e.confirms check_3267d4dc36fb_14.conduct = .yes ∧ e.refutes check_3267d4dc36fb_14.conduct = .no) ∧
    (review check_3267d4dc36fb_14 e = absent check_3267d4dc36fb_14.mode ↔ eligible check_3267d4dc36fb_14 e ∧
      e.confirms check_3267d4dc36fb_14.conduct = .no ∧ e.refutes check_3267d4dc36fb_14.conduct = .yes) ∧
    (review check_3267d4dc36fb_14 e = .conflict ↔ eligible check_3267d4dc36fb_14 e ∧
      e.confirms check_3267d4dc36fb_14.conduct = .yes ∧ e.refutes check_3267d4dc36fb_14.conduct = .yes) :=
  outcomes check_3267d4dc36fb_14 e
example : tests check_3267d4dc36fb_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第八条（节选）　出让合同应当载明出让期限、土地用途、面积、位置、界址、出让金额以及投资开发的期限和条件等内容。
应为事项正反记录核对
-/
def check_76d5e200440f_8 : Rule :=
  ⟨"出让合同", .duty, "载明出让期限、土地用途、面积、位置、界址、出让金额以及投资开发的期限和条件等内容"⟩
theorem rule_76d5e200440f_8 (e : Evidence) :
    (review check_76d5e200440f_8 e = present check_76d5e200440f_8.mode ↔ eligible check_76d5e200440f_8 e ∧
      e.confirms check_76d5e200440f_8.conduct = .yes ∧ e.refutes check_76d5e200440f_8.conduct = .no) ∧
    (review check_76d5e200440f_8 e = absent check_76d5e200440f_8.mode ↔ eligible check_76d5e200440f_8 e ∧
      e.confirms check_76d5e200440f_8.conduct = .no ∧ e.refutes check_76d5e200440f_8.conduct = .yes) ∧
    (review check_76d5e200440f_8 e = .conflict ↔ eligible check_76d5e200440f_8 e ∧
      e.confirms check_76d5e200440f_8.conduct = .yes ∧ e.refutes check_76d5e200440f_8.conduct = .yes) :=
  outcomes check_76d5e200440f_8 e
example : tests check_76d5e200440f_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第七条（节选）　县级以上人民政府或者有关部门对在防治外来物种危害工作中做出显著成绩的单位和个人应当给予表彰奖励。
应为事项正反记录核对
-/
def check_a23e6517915b_7 : Rule :=
  ⟨"县级以上人民政府或者有关部门对在防治外来物种危害工作中做出显著成绩的单位和个人", .duty, "给予表彰奖励"⟩
theorem rule_a23e6517915b_7 (e : Evidence) :
    (review check_a23e6517915b_7 e = present check_a23e6517915b_7.mode ↔ eligible check_a23e6517915b_7 e ∧
      e.confirms check_a23e6517915b_7.conduct = .yes ∧ e.refutes check_a23e6517915b_7.conduct = .no) ∧
    (review check_a23e6517915b_7 e = absent check_a23e6517915b_7.mode ↔ eligible check_a23e6517915b_7 e ∧
      e.confirms check_a23e6517915b_7.conduct = .no ∧ e.refutes check_a23e6517915b_7.conduct = .yes) ∧
    (review check_a23e6517915b_7 e = .conflict ↔ eligible check_a23e6517915b_7 e ∧
      e.confirms check_a23e6517915b_7.conduct = .yes ∧ e.refutes check_a23e6517915b_7.conduct = .yes) :=
  outcomes check_a23e6517915b_7 e
example : tests check_a23e6517915b_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第十三条（节选）　宗教院校应当按照办学章程，在核准的办学规模、招生对象及范围内招生，通过考试或者考核等方式择优录取，并将录取结果报省人民政府宗教事务部门备案。
应为事项正反记录核对
-/
def check_39a4b2aab65b_13 : Rule :=
  ⟨"宗教院校", .duty, "按照办学章程，在核准的办学规模、招生对象及范围内招生，通过考试或者考核等方式择优录取，并将录取结果报省人民政府宗教事务部门备案"⟩
theorem rule_39a4b2aab65b_13 (e : Evidence) :
    (review check_39a4b2aab65b_13 e = present check_39a4b2aab65b_13.mode ↔ eligible check_39a4b2aab65b_13 e ∧
      e.confirms check_39a4b2aab65b_13.conduct = .yes ∧ e.refutes check_39a4b2aab65b_13.conduct = .no) ∧
    (review check_39a4b2aab65b_13 e = absent check_39a4b2aab65b_13.mode ↔ eligible check_39a4b2aab65b_13 e ∧
      e.confirms check_39a4b2aab65b_13.conduct = .no ∧ e.refutes check_39a4b2aab65b_13.conduct = .yes) ∧
    (review check_39a4b2aab65b_13 e = .conflict ↔ eligible check_39a4b2aab65b_13 e ∧
      e.confirms check_39a4b2aab65b_13.conduct = .yes ∧ e.refutes check_39a4b2aab65b_13.conduct = .yes) :=
  outcomes check_39a4b2aab65b_13 e
example : tests check_39a4b2aab65b_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第十九条（节选）　宗教活动场所应当成立管理组织，实行民主管理。
应为事项正反记录核对
-/
def check_39a4b2aab65b_19 : Rule :=
  ⟨"宗教活动场所", .duty, "成立管理组织，实行民主管理"⟩
theorem rule_39a4b2aab65b_19 (e : Evidence) :
    (review check_39a4b2aab65b_19 e = present check_39a4b2aab65b_19.mode ↔ eligible check_39a4b2aab65b_19 e ∧
      e.confirms check_39a4b2aab65b_19.conduct = .yes ∧ e.refutes check_39a4b2aab65b_19.conduct = .no) ∧
    (review check_39a4b2aab65b_19 e = absent check_39a4b2aab65b_19.mode ↔ eligible check_39a4b2aab65b_19 e ∧
      e.confirms check_39a4b2aab65b_19.conduct = .no ∧ e.refutes check_39a4b2aab65b_19.conduct = .yes) ∧
    (review check_39a4b2aab65b_19 e = .conflict ↔ eligible check_39a4b2aab65b_19 e ∧
      e.confirms check_39a4b2aab65b_19.conduct = .yes ∧ e.refutes check_39a4b2aab65b_19.conduct = .yes) :=
  outcomes check_39a4b2aab65b_19 e
example : tests check_39a4b2aab65b_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第七条（节选）　新建住宅区的，城市、县人民政府城市规划主管部门应当将公共文化服务设施建设纳入控制性详细规划，并在规划条件中确定配套建设公共文化设施内容。
应为事项正反记录核对
-/
def check_09ac27ab7732_7 : Rule :=
  ⟨"新建住宅区的，城市、县人民政府城市规划主管部门", .duty, "将公共文化服务设施建设纳入控制性详细规划，并在规划条件中确定配套建设公共文化设施内容"⟩
theorem rule_09ac27ab7732_7 (e : Evidence) :
    (review check_09ac27ab7732_7 e = present check_09ac27ab7732_7.mode ↔ eligible check_09ac27ab7732_7 e ∧
      e.confirms check_09ac27ab7732_7.conduct = .yes ∧ e.refutes check_09ac27ab7732_7.conduct = .no) ∧
    (review check_09ac27ab7732_7 e = absent check_09ac27ab7732_7.mode ↔ eligible check_09ac27ab7732_7 e ∧
      e.confirms check_09ac27ab7732_7.conduct = .no ∧ e.refutes check_09ac27ab7732_7.conduct = .yes) ∧
    (review check_09ac27ab7732_7 e = .conflict ↔ eligible check_09ac27ab7732_7 e ∧
      e.confirms check_09ac27ab7732_7.conduct = .yes ∧ e.refutes check_09ac27ab7732_7.conduct = .yes) :=
  outcomes check_09ac27ab7732_7 e
example : tests check_09ac27ab7732_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第二十四条（节选）　车辆通行收费站收费道口的设置应当满足车辆通行流量的需要，便于车辆通行。
应为事项正反记录核对
-/
def check_34628f8b2e6d_24 : Rule :=
  ⟨"车辆通行收费站收费道口的设置", .duty, "满足车辆通行流量的需要，便于车辆通行"⟩
theorem rule_34628f8b2e6d_24 (e : Evidence) :
    (review check_34628f8b2e6d_24 e = present check_34628f8b2e6d_24.mode ↔ eligible check_34628f8b2e6d_24 e ∧
      e.confirms check_34628f8b2e6d_24.conduct = .yes ∧ e.refutes check_34628f8b2e6d_24.conduct = .no) ∧
    (review check_34628f8b2e6d_24 e = absent check_34628f8b2e6d_24.mode ↔ eligible check_34628f8b2e6d_24 e ∧
      e.confirms check_34628f8b2e6d_24.conduct = .no ∧ e.refutes check_34628f8b2e6d_24.conduct = .yes) ∧
    (review check_34628f8b2e6d_24 e = .conflict ↔ eligible check_34628f8b2e6d_24 e ∧
      e.confirms check_34628f8b2e6d_24.conduct = .yes ∧ e.refutes check_34628f8b2e6d_24.conduct = .yes) :=
  outcomes check_34628f8b2e6d_24 e
example : tests check_34628f8b2e6d_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第二条（节选）　普通话和规范汉字的使用应当依据国家颁布的国家通用语言文字的规范和标准。
应为事项正反记录核对
-/
def check_113011d98c25_2 : Rule :=
  ⟨"普通话和规范汉字的使用", .duty, "依据国家颁布的国家通用语言文字的规范和标准"⟩
theorem rule_113011d98c25_2 (e : Evidence) :
    (review check_113011d98c25_2 e = present check_113011d98c25_2.mode ↔ eligible check_113011d98c25_2 e ∧
      e.confirms check_113011d98c25_2.conduct = .yes ∧ e.refutes check_113011d98c25_2.conduct = .no) ∧
    (review check_113011d98c25_2 e = absent check_113011d98c25_2.mode ↔ eligible check_113011d98c25_2 e ∧
      e.confirms check_113011d98c25_2.conduct = .no ∧ e.refutes check_113011d98c25_2.conduct = .yes) ∧
    (review check_113011d98c25_2 e = .conflict ↔ eligible check_113011d98c25_2 e ∧
      e.confirms check_113011d98c25_2.conduct = .yes ∧ e.refutes check_113011d98c25_2.conduct = .yes) :=
  outcomes check_113011d98c25_2 e
example : tests check_113011d98c25_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第二十七条（节选）　征地补偿安置协议应当依法约定征地补偿费用的支付期限、方式，交付土地的期限、条件等。
应为事项正反记录核对
-/
def check_291b9d3cfd4d_27 : Rule :=
  ⟨"征地补偿安置协议", .duty, "依法约定征地补偿费用的支付期限、方式，交付土地的期限、条件等"⟩
theorem rule_291b9d3cfd4d_27 (e : Evidence) :
    (review check_291b9d3cfd4d_27 e = present check_291b9d3cfd4d_27.mode ↔ eligible check_291b9d3cfd4d_27 e ∧
      e.confirms check_291b9d3cfd4d_27.conduct = .yes ∧ e.refutes check_291b9d3cfd4d_27.conduct = .no) ∧
    (review check_291b9d3cfd4d_27 e = absent check_291b9d3cfd4d_27.mode ↔ eligible check_291b9d3cfd4d_27 e ∧
      e.confirms check_291b9d3cfd4d_27.conduct = .no ∧ e.refutes check_291b9d3cfd4d_27.conduct = .yes) ∧
    (review check_291b9d3cfd4d_27 e = .conflict ↔ eligible check_291b9d3cfd4d_27 e ∧
      e.confirms check_291b9d3cfd4d_27.conduct = .yes ∧ e.refutes check_291b9d3cfd4d_27.conduct = .yes) :=
  outcomes check_291b9d3cfd4d_27 e
example : tests check_291b9d3cfd4d_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第二十一条（节选）　近期建设规划应当以国民经济和社会发展规划、城市总体规划、县城总体规划、土地利用总体规划为依据，结合城乡发展的实际情况，确定近期控制、引导城乡发展的原则、措施以及实施总体规划的发展重点和建设时序。
应为事项正反记录核对
-/
def check_b1c5fb2e22f5_21 : Rule :=
  ⟨"近期建设规划", .duty, "以国民经济和社会发展规划、城市总体规划、县城总体规划、土地利用总体规划为依据，结合城乡发展的实际情况，确定近期控制、引导城乡发展的原则、措施以及实施总体规划的发展重点和建设时序"⟩
theorem rule_b1c5fb2e22f5_21 (e : Evidence) :
    (review check_b1c5fb2e22f5_21 e = present check_b1c5fb2e22f5_21.mode ↔ eligible check_b1c5fb2e22f5_21 e ∧
      e.confirms check_b1c5fb2e22f5_21.conduct = .yes ∧ e.refutes check_b1c5fb2e22f5_21.conduct = .no) ∧
    (review check_b1c5fb2e22f5_21 e = absent check_b1c5fb2e22f5_21.mode ↔ eligible check_b1c5fb2e22f5_21 e ∧
      e.confirms check_b1c5fb2e22f5_21.conduct = .no ∧ e.refutes check_b1c5fb2e22f5_21.conduct = .yes) ∧
    (review check_b1c5fb2e22f5_21 e = .conflict ↔ eligible check_b1c5fb2e22f5_21 e ∧
      e.confirms check_b1c5fb2e22f5_21.conduct = .yes ∧ e.refutes check_b1c5fb2e22f5_21.conduct = .yes) :=
  outcomes check_b1c5fb2e22f5_21 e
example : tests check_b1c5fb2e22f5_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第十四条（节选）　用人单位不得以降低待遇、单方面调整岗位等方式迫使女职工辞职。
禁止事项正反记录核对
-/
def check_e1ec24e0b964_14 : Rule :=
  ⟨"用人单位", .ban, "以降低待遇、单方面调整岗位等方式迫使女职工辞职"⟩
theorem rule_e1ec24e0b964_14 (e : Evidence) :
    (review check_e1ec24e0b964_14 e = present check_e1ec24e0b964_14.mode ↔ eligible check_e1ec24e0b964_14 e ∧
      e.confirms check_e1ec24e0b964_14.conduct = .yes ∧ e.refutes check_e1ec24e0b964_14.conduct = .no) ∧
    (review check_e1ec24e0b964_14 e = absent check_e1ec24e0b964_14.mode ↔ eligible check_e1ec24e0b964_14 e ∧
      e.confirms check_e1ec24e0b964_14.conduct = .no ∧ e.refutes check_e1ec24e0b964_14.conduct = .yes) ∧
    (review check_e1ec24e0b964_14 e = .conflict ↔ eligible check_e1ec24e0b964_14 e ∧
      e.confirms check_e1ec24e0b964_14.conduct = .yes ∧ e.refutes check_e1ec24e0b964_14.conduct = .yes) :=
  outcomes check_e1ec24e0b964_14 e
example : tests check_e1ec24e0b964_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第二十六条（节选）　人民法院、人民检察院应当将符合救助条件的妇女纳入司法救助范围，并加强与社会救助、法律援助的衔接。
应为事项正反记录核对
-/
def check_e1ec24e0b964_26 : Rule :=
  ⟨"人民法院、人民检察院", .duty, "将符合救助条件的妇女纳入司法救助范围，并加强与社会救助、法律援助的衔接"⟩
theorem rule_e1ec24e0b964_26 (e : Evidence) :
    (review check_e1ec24e0b964_26 e = present check_e1ec24e0b964_26.mode ↔ eligible check_e1ec24e0b964_26 e ∧
      e.confirms check_e1ec24e0b964_26.conduct = .yes ∧ e.refutes check_e1ec24e0b964_26.conduct = .no) ∧
    (review check_e1ec24e0b964_26 e = absent check_e1ec24e0b964_26.mode ↔ eligible check_e1ec24e0b964_26 e ∧
      e.confirms check_e1ec24e0b964_26.conduct = .no ∧ e.refutes check_e1ec24e0b964_26.conduct = .yes) ∧
    (review check_e1ec24e0b964_26 e = .conflict ↔ eligible check_e1ec24e0b964_26 e ∧
      e.confirms check_e1ec24e0b964_26.conduct = .yes ∧ e.refutes check_e1ec24e0b964_26.conduct = .yes) :=
  outcomes check_e1ec24e0b964_26 e
example : tests check_e1ec24e0b964_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第十一条（节选）　鼓励劳动者自主创业，公共就业服务机构应当为其提供免费创业培训服务。
应为事项正反记录核对
-/
def check_af64e3cfc67c_11 : Rule :=
  ⟨"鼓励劳动者自主创业，公共就业服务机构", .duty, "为其提供免费创业培训服务"⟩
theorem rule_af64e3cfc67c_11 (e : Evidence) :
    (review check_af64e3cfc67c_11 e = present check_af64e3cfc67c_11.mode ↔ eligible check_af64e3cfc67c_11 e ∧
      e.confirms check_af64e3cfc67c_11.conduct = .yes ∧ e.refutes check_af64e3cfc67c_11.conduct = .no) ∧
    (review check_af64e3cfc67c_11 e = absent check_af64e3cfc67c_11.mode ↔ eligible check_af64e3cfc67c_11 e ∧
      e.confirms check_af64e3cfc67c_11.conduct = .no ∧ e.refutes check_af64e3cfc67c_11.conduct = .yes) ∧
    (review check_af64e3cfc67c_11 e = .conflict ↔ eligible check_af64e3cfc67c_11 e ∧
      e.confirms check_af64e3cfc67c_11.conduct = .yes ∧ e.refutes check_af64e3cfc67c_11.conduct = .yes) :=
  outcomes check_af64e3cfc67c_11 e
example : tests check_af64e3cfc67c_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第十六条（节选）　县级人民政府对在农村中小学任教的教师可以发给奖励性补贴。
可选事项正反记录核对
-/
def check_971b2ff5f8e6_16 : Rule :=
  ⟨"县级人民政府对在农村中小学任教的教师", .choice, "发给奖励性补贴"⟩
theorem rule_971b2ff5f8e6_16 (e : Evidence) :
    (review check_971b2ff5f8e6_16 e = present check_971b2ff5f8e6_16.mode ↔ eligible check_971b2ff5f8e6_16 e ∧
      e.confirms check_971b2ff5f8e6_16.conduct = .yes ∧ e.refutes check_971b2ff5f8e6_16.conduct = .no) ∧
    (review check_971b2ff5f8e6_16 e = absent check_971b2ff5f8e6_16.mode ↔ eligible check_971b2ff5f8e6_16 e ∧
      e.confirms check_971b2ff5f8e6_16.conduct = .no ∧ e.refutes check_971b2ff5f8e6_16.conduct = .yes) ∧
    (review check_971b2ff5f8e6_16 e = .conflict ↔ eligible check_971b2ff5f8e6_16 e ∧
      e.confirms check_971b2ff5f8e6_16.conduct = .yes ∧ e.refutes check_971b2ff5f8e6_16.conduct = .yes) :=
  outcomes check_971b2ff5f8e6_16 e
example : tests check_971b2ff5f8e6_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第十九条（节选）　县级人民政府教育部门应当根据残疾人的申请为其参加中考、高考和其他国家教育考试提供平等机会和便利。
应为事项正反记录核对
-/
def check_8ff6bb81b949_19 : Rule :=
  ⟨"县级人民政府教育部门", .duty, "根据残疾人的申请为其参加中考、高考和其他国家教育考试提供平等机会和便利"⟩
theorem rule_8ff6bb81b949_19 (e : Evidence) :
    (review check_8ff6bb81b949_19 e = present check_8ff6bb81b949_19.mode ↔ eligible check_8ff6bb81b949_19 e ∧
      e.confirms check_8ff6bb81b949_19.conduct = .yes ∧ e.refutes check_8ff6bb81b949_19.conduct = .no) ∧
    (review check_8ff6bb81b949_19 e = absent check_8ff6bb81b949_19.mode ↔ eligible check_8ff6bb81b949_19 e ∧
      e.confirms check_8ff6bb81b949_19.conduct = .no ∧ e.refutes check_8ff6bb81b949_19.conduct = .yes) ∧
    (review check_8ff6bb81b949_19 e = .conflict ↔ eligible check_8ff6bb81b949_19 e ∧
      e.confirms check_8ff6bb81b949_19.conduct = .yes ∧ e.refutes check_8ff6bb81b949_19.conduct = .yes) :=
  outcomes check_8ff6bb81b949_19 e
example : tests check_8ff6bb81b949_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第二十四条（节选）　民办学校学生退学的，民办学校应当按照学生实际学习时间和有关规定核退部分费用。
应为事项正反记录核对
-/
def check_72f84cd5052d_24 : Rule :=
  ⟨"民办学校学生退学的，民办学校", .duty, "按照学生实际学习时间和有关规定核退部分费用"⟩
theorem rule_72f84cd5052d_24 (e : Evidence) :
    (review check_72f84cd5052d_24 e = present check_72f84cd5052d_24.mode ↔ eligible check_72f84cd5052d_24 e ∧
      e.confirms check_72f84cd5052d_24.conduct = .yes ∧ e.refutes check_72f84cd5052d_24.conduct = .no) ∧
    (review check_72f84cd5052d_24 e = absent check_72f84cd5052d_24.mode ↔ eligible check_72f84cd5052d_24 e ∧
      e.confirms check_72f84cd5052d_24.conduct = .no ∧ e.refutes check_72f84cd5052d_24.conduct = .yes) ∧
    (review check_72f84cd5052d_24 e = .conflict ↔ eligible check_72f84cd5052d_24 e ∧
      e.confirms check_72f84cd5052d_24.conduct = .yes ∧ e.refutes check_72f84cd5052d_24.conduct = .yes) :=
  outcomes check_72f84cd5052d_24 e
example : tests check_72f84cd5052d_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第二十四条（节选）　直接从江河、湖泊或者地下取用水资源的，应当按照国家取水许可制度和水资源有偿使用制度的规定，向水行政主管部门申请领取取水许可证，按照国家和省人民政府的规定缴纳水资源费。
应为事项正反记录核对
-/
def check_85db4955626b_24 : Rule :=
  ⟨"直接从江河、湖泊或者地下取用水资源的，", .duty, "按照国家取水许可制度和水资源有偿使用制度的规定，向水行政主管部门申请领取取水许可证，按照国家和省人民政府的规定缴纳水资源费"⟩
theorem rule_85db4955626b_24 (e : Evidence) :
    (review check_85db4955626b_24 e = present check_85db4955626b_24.mode ↔ eligible check_85db4955626b_24 e ∧
      e.confirms check_85db4955626b_24.conduct = .yes ∧ e.refutes check_85db4955626b_24.conduct = .no) ∧
    (review check_85db4955626b_24 e = absent check_85db4955626b_24.mode ↔ eligible check_85db4955626b_24 e ∧
      e.confirms check_85db4955626b_24.conduct = .no ∧ e.refutes check_85db4955626b_24.conduct = .yes) ∧
    (review check_85db4955626b_24 e = .conflict ↔ eligible check_85db4955626b_24 e ∧
      e.confirms check_85db4955626b_24.conduct = .yes ∧ e.refutes check_85db4955626b_24.conduct = .yes) :=
  outcomes check_85db4955626b_24 e
example : tests check_85db4955626b_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国法治宣传教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eb0a2cee11cc3
原文节选
第十八条（节选）　县级以上人民政府司法行政部门发现同级负有法治宣传教育职责的部门、单位，未依法履行法治宣传教育职责的，应当及时发出普法提示，明确普法重点内容、突出问题、整改时限和反馈要求等。
应为事项正反记录核对
-/
def check_2eaf0377d442_18 : Rule :=
  ⟨"县级以上人民政府司法行政部门发现同级负有法治宣传教育职责的部门、单位，未依法履行法治宣传教育职责的，", .duty, "及时发出普法提示，明确普法重点内容、突出问题、整改时限和反馈要求等"⟩
theorem rule_2eaf0377d442_18 (e : Evidence) :
    (review check_2eaf0377d442_18 e = present check_2eaf0377d442_18.mode ↔ eligible check_2eaf0377d442_18 e ∧
      e.confirms check_2eaf0377d442_18.conduct = .yes ∧ e.refutes check_2eaf0377d442_18.conduct = .no) ∧
    (review check_2eaf0377d442_18 e = absent check_2eaf0377d442_18.mode ↔ eligible check_2eaf0377d442_18 e ∧
      e.confirms check_2eaf0377d442_18.conduct = .no ∧ e.refutes check_2eaf0377d442_18.conduct = .yes) ∧
    (review check_2eaf0377d442_18 e = .conflict ↔ eligible check_2eaf0377d442_18 e ∧
      e.confirms check_2eaf0377d442_18.conduct = .yes ∧ e.refutes check_2eaf0377d442_18.conduct = .yes) :=
  outcomes check_2eaf0377d442_18 e
example : tests check_2eaf0377d442_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第二十六条（节选）　生态环境行政主管部门应当会同组织、协调清洁生产促进工作的部门，组织专家对清洁生产审核报告进行评审，提出评审意见，指导、督促企业落实清洁生产实施方案。
应为事项正反记录核对
-/
def check_60933b87521f_26 : Rule :=
  ⟨"生态环境行政主管部门", .duty, "会同组织、协调清洁生产促进工作的部门，组织专家对清洁生产审核报告进行评审，提出评审意见，指导、督促企业落实清洁生产实施方案"⟩
theorem rule_60933b87521f_26 (e : Evidence) :
    (review check_60933b87521f_26 e = present check_60933b87521f_26.mode ↔ eligible check_60933b87521f_26 e ∧
      e.confirms check_60933b87521f_26.conduct = .yes ∧ e.refutes check_60933b87521f_26.conduct = .no) ∧
    (review check_60933b87521f_26 e = absent check_60933b87521f_26.mode ↔ eligible check_60933b87521f_26 e ∧
      e.confirms check_60933b87521f_26.conduct = .no ∧ e.refutes check_60933b87521f_26.conduct = .yes) ∧
    (review check_60933b87521f_26 e = .conflict ↔ eligible check_60933b87521f_26 e ∧
      e.confirms check_60933b87521f_26.conduct = .yes ∧ e.refutes check_60933b87521f_26.conduct = .yes) :=
  outcomes check_60933b87521f_26 e
example : tests check_60933b87521f_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第二条（节选）　依法编制防洪规划应当统筹兼顾，科学论证，充分考虑环境保护、水土保持、土地利用以及流域、区域综合治理的需要，与国土规划、土地利用总体规划和城市总体规划相协调。
应为事项正反记录核对
-/
def check_ec2268f15ef2_2 : Rule :=
  ⟨"依法编制防洪规划", .duty, "统筹兼顾，科学论证，充分考虑环境保护、水土保持、土地利用以及流域、区域综合治理的需要，与国土规划、土地利用总体规划和城市总体规划相协调"⟩
theorem rule_ec2268f15ef2_2 (e : Evidence) :
    (review check_ec2268f15ef2_2 e = present check_ec2268f15ef2_2.mode ↔ eligible check_ec2268f15ef2_2 e ∧
      e.confirms check_ec2268f15ef2_2.conduct = .yes ∧ e.refutes check_ec2268f15ef2_2.conduct = .no) ∧
    (review check_ec2268f15ef2_2 e = absent check_ec2268f15ef2_2.mode ↔ eligible check_ec2268f15ef2_2 e ∧
      e.confirms check_ec2268f15ef2_2.conduct = .no ∧ e.refutes check_ec2268f15ef2_2.conduct = .yes) ∧
    (review check_ec2268f15ef2_2 e = .conflict ↔ eligible check_ec2268f15ef2_2 e ∧
      e.confirms check_ec2268f15ef2_2.conduct = .yes ∧ e.refutes check_ec2268f15ef2_2.conduct = .yes) :=
  outcomes check_ec2268f15ef2_2 e
example : tests check_ec2268f15ef2_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第二十三条（节选）　省人民政府教育、价格、财政、审计等部门，应当规范高等学校收费行为，监督高等学校合理收费，合法使用经费。
应为事项正反记录核对
-/
def check_d743c0f69e36_23 : Rule :=
  ⟨"省人民政府教育、价格、财政、审计等部门，", .duty, "规范高等学校收费行为，监督高等学校合理收费，合法使用经费"⟩
theorem rule_d743c0f69e36_23 (e : Evidence) :
    (review check_d743c0f69e36_23 e = present check_d743c0f69e36_23.mode ↔ eligible check_d743c0f69e36_23 e ∧
      e.confirms check_d743c0f69e36_23.conduct = .yes ∧ e.refutes check_d743c0f69e36_23.conduct = .no) ∧
    (review check_d743c0f69e36_23 e = absent check_d743c0f69e36_23.mode ↔ eligible check_d743c0f69e36_23 e ∧
      e.confirms check_d743c0f69e36_23.conduct = .no ∧ e.refutes check_d743c0f69e36_23.conduct = .yes) ∧
    (review check_d743c0f69e36_23 e = .conflict ↔ eligible check_d743c0f69e36_23 e ∧
      e.confirms check_d743c0f69e36_23.conduct = .yes ∧ e.refutes check_d743c0f69e36_23.conduct = .yes) :=
  outcomes check_d743c0f69e36_23 e
example : tests check_d743c0f69e36_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文节选
第十一条（节选）　工会劳动法律监督委员会成员应当有适当比例的女性。
应为事项正反记录核对
-/
def check_e849a244c811_11 : Rule :=
  ⟨"工会劳动法律监督委员会成员", .duty, "有适当比例的女性"⟩
theorem rule_e849a244c811_11 (e : Evidence) :
    (review check_e849a244c811_11 e = present check_e849a244c811_11.mode ↔ eligible check_e849a244c811_11 e ∧
      e.confirms check_e849a244c811_11.conduct = .yes ∧ e.refutes check_e849a244c811_11.conduct = .no) ∧
    (review check_e849a244c811_11 e = absent check_e849a244c811_11.mode ↔ eligible check_e849a244c811_11 e ∧
      e.confirms check_e849a244c811_11.conduct = .no ∧ e.refutes check_e849a244c811_11.conduct = .yes) ∧
    (review check_e849a244c811_11 e = .conflict ↔ eligible check_e849a244c811_11 e ∧
      e.confirms check_e849a244c811_11.conduct = .yes ∧ e.refutes check_e849a244c811_11.conduct = .yes) :=
  outcomes check_e849a244c811_11 e
example : tests check_e849a244c811_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第五条（节选）　工程建设应当先勘察、后设计、再施工。
应为事项正反记录核对
-/
def check_3a45e4edce13_5 : Rule :=
  ⟨"工程建设", .duty, "先勘察、后设计、再施工"⟩
theorem rule_3a45e4edce13_5 (e : Evidence) :
    (review check_3a45e4edce13_5 e = present check_3a45e4edce13_5.mode ↔ eligible check_3a45e4edce13_5 e ∧
      e.confirms check_3a45e4edce13_5.conduct = .yes ∧ e.refutes check_3a45e4edce13_5.conduct = .no) ∧
    (review check_3a45e4edce13_5 e = absent check_3a45e4edce13_5.mode ↔ eligible check_3a45e4edce13_5 e ∧
      e.confirms check_3a45e4edce13_5.conduct = .no ∧ e.refutes check_3a45e4edce13_5.conduct = .yes) ∧
    (review check_3a45e4edce13_5 e = .conflict ↔ eligible check_3a45e4edce13_5 e ∧
      e.confirms check_3a45e4edce13_5.conduct = .yes ∧ e.refutes check_3a45e4edce13_5.conduct = .yes) :=
  outcomes check_3a45e4edce13_5 e
example : tests check_3a45e4edce13_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第十二条（节选）　持有勘察资质证书、设计资质证书的单位，可以承担与资质等级相应的勘察设计咨询和勘察设计技术服务等业务。
可选事项正反记录核对
-/
def check_3a45e4edce13_12 : Rule :=
  ⟨"持有勘察资质证书、设计资质证书的单位，", .choice, "承担与资质等级相应的勘察设计咨询和勘察设计技术服务等业务"⟩
theorem rule_3a45e4edce13_12 (e : Evidence) :
    (review check_3a45e4edce13_12 e = present check_3a45e4edce13_12.mode ↔ eligible check_3a45e4edce13_12 e ∧
      e.confirms check_3a45e4edce13_12.conduct = .yes ∧ e.refutes check_3a45e4edce13_12.conduct = .no) ∧
    (review check_3a45e4edce13_12 e = absent check_3a45e4edce13_12.mode ↔ eligible check_3a45e4edce13_12 e ∧
      e.confirms check_3a45e4edce13_12.conduct = .no ∧ e.refutes check_3a45e4edce13_12.conduct = .yes) ∧
    (review check_3a45e4edce13_12 e = .conflict ↔ eligible check_3a45e4edce13_12 e ∧
      e.confirms check_3a45e4edce13_12.conduct = .yes ∧ e.refutes check_3a45e4edce13_12.conduct = .yes) :=
  outcomes check_3a45e4edce13_12 e
example : tests check_3a45e4edce13_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第十二条（节选）　经有关部门依法批准成立的监理行业协会，作为对监理单位和监理工程师进行自律管理的社会团体，应当依据协会章程开展活动，反映监理行业的意见和要求。
应为事项正反记录核对
-/
def check_abcd02e455d4_12 : Rule :=
  ⟨"经有关部门依法批准成立的监理行业协会，作为对监理单位和监理工程师进行自律管理的社会团体，", .duty, "依据协会章程开展活动，反映监理行业的意见和要求"⟩
theorem rule_abcd02e455d4_12 (e : Evidence) :
    (review check_abcd02e455d4_12 e = present check_abcd02e455d4_12.mode ↔ eligible check_abcd02e455d4_12 e ∧
      e.confirms check_abcd02e455d4_12.conduct = .yes ∧ e.refutes check_abcd02e455d4_12.conduct = .no) ∧
    (review check_abcd02e455d4_12 e = absent check_abcd02e455d4_12.mode ↔ eligible check_abcd02e455d4_12 e ∧
      e.confirms check_abcd02e455d4_12.conduct = .no ∧ e.refutes check_abcd02e455d4_12.conduct = .yes) ∧
    (review check_abcd02e455d4_12 e = .conflict ↔ eligible check_abcd02e455d4_12 e ∧
      e.confirms check_abcd02e455d4_12.conduct = .yes ∧ e.refutes check_abcd02e455d4_12.conduct = .yes) :=
  outcomes check_abcd02e455d4_12 e
example : tests check_abcd02e455d4_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第十九条（节选）　任何一方要求签订书面协议的，应当签订书面协议。
应为事项正反记录核对
-/
def check_5f2c037b88ce_19 : Rule :=
  ⟨"任何一方要求签订书面协议的，", .duty, "签订书面协议"⟩
theorem rule_5f2c037b88ce_19 (e : Evidence) :
    (review check_5f2c037b88ce_19 e = present check_5f2c037b88ce_19.mode ↔ eligible check_5f2c037b88ce_19 e ∧
      e.confirms check_5f2c037b88ce_19.conduct = .yes ∧ e.refutes check_5f2c037b88ce_19.conduct = .no) ∧
    (review check_5f2c037b88ce_19 e = absent check_5f2c037b88ce_19.mode ↔ eligible check_5f2c037b88ce_19 e ∧
      e.confirms check_5f2c037b88ce_19.conduct = .no ∧ e.refutes check_5f2c037b88ce_19.conduct = .yes) ∧
    (review check_5f2c037b88ce_19 e = .conflict ↔ eligible check_5f2c037b88ce_19 e ∧
      e.confirms check_5f2c037b88ce_19.conduct = .yes ∧ e.refutes check_5f2c037b88ce_19.conduct = .yes) :=
  outcomes check_5f2c037b88ce_19 e
example : tests check_5f2c037b88ce_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第二十五条（节选）　教育主管部门、学校应当根据不同年龄阶段学生的特点，将志愿服务纳入学生思想品德教育内容，鼓励学生参加或者开展力所能及的志愿服务活动，培养学生树立志愿服务意识。
应为事项正反记录核对
-/
def check_5f2c037b88ce_25 : Rule :=
  ⟨"教育主管部门、学校", .duty, "根据不同年龄阶段学生的特点，将志愿服务纳入学生思想品德教育内容，鼓励学生参加或者开展力所能及的志愿服务活动，培养学生树立志愿服务意识"⟩
theorem rule_5f2c037b88ce_25 (e : Evidence) :
    (review check_5f2c037b88ce_25 e = present check_5f2c037b88ce_25.mode ↔ eligible check_5f2c037b88ce_25 e ∧
      e.confirms check_5f2c037b88ce_25.conduct = .yes ∧ e.refutes check_5f2c037b88ce_25.conduct = .no) ∧
    (review check_5f2c037b88ce_25 e = absent check_5f2c037b88ce_25.mode ↔ eligible check_5f2c037b88ce_25 e ∧
      e.confirms check_5f2c037b88ce_25.conduct = .no ∧ e.refutes check_5f2c037b88ce_25.conduct = .yes) ∧
    (review check_5f2c037b88ce_25 e = .conflict ↔ eligible check_5f2c037b88ce_25 e ∧
      e.confirms check_5f2c037b88ce_25.conduct = .yes ∧ e.refutes check_5f2c037b88ce_25.conduct = .yes) :=
  outcomes check_5f2c037b88ce_25 e
example : tests check_5f2c037b88ce_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省政府投资建设工程造价管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c82301900679b9256bc6
原文节选
第三条（节选）　财政主管部门应当对纳入财政评审范围的政府投资建设工程最高投标限价进行审核。
应为事项正反记录核对
-/
def check_e135cb7ebf43_3 : Rule :=
  ⟨"财政主管部门", .duty, "对纳入财政评审范围的政府投资建设工程最高投标限价进行审核"⟩
theorem rule_e135cb7ebf43_3 (e : Evidence) :
    (review check_e135cb7ebf43_3 e = present check_e135cb7ebf43_3.mode ↔ eligible check_e135cb7ebf43_3 e ∧
      e.confirms check_e135cb7ebf43_3.conduct = .yes ∧ e.refutes check_e135cb7ebf43_3.conduct = .no) ∧
    (review check_e135cb7ebf43_3 e = absent check_e135cb7ebf43_3.mode ↔ eligible check_e135cb7ebf43_3 e ∧
      e.confirms check_e135cb7ebf43_3.conduct = .no ∧ e.refutes check_e135cb7ebf43_3.conduct = .yes) ∧
    (review check_e135cb7ebf43_3 e = .conflict ↔ eligible check_e135cb7ebf43_3 e ∧
      e.confirms check_e135cb7ebf43_3.conduct = .yes ∧ e.refutes check_e135cb7ebf43_3.conduct = .yes) :=
  outcomes check_e135cb7ebf43_3 e
example : tests check_e135cb7ebf43_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第八条（节选）　少数民族人口较多的城市人民政府和少数民族聚居的街道办事处，以及直接为少数民族生产、生活服务的部门或者单位，应当选配适当数量的少数民族工作人员。
应为事项正反记录核对
-/
def check_1f3a8252a692_8 : Rule :=
  ⟨"少数民族人口较多的城市人民政府和少数民族聚居的街道办事处，以及直接为少数民族生产、生活服务的部门或者单位，", .duty, "选配适当数量的少数民族工作人员"⟩
theorem rule_1f3a8252a692_8 (e : Evidence) :
    (review check_1f3a8252a692_8 e = present check_1f3a8252a692_8.mode ↔ eligible check_1f3a8252a692_8 e ∧
      e.confirms check_1f3a8252a692_8.conduct = .yes ∧ e.refutes check_1f3a8252a692_8.conduct = .no) ∧
    (review check_1f3a8252a692_8 e = absent check_1f3a8252a692_8.mode ↔ eligible check_1f3a8252a692_8 e ∧
      e.confirms check_1f3a8252a692_8.conduct = .no ∧ e.refutes check_1f3a8252a692_8.conduct = .yes) ∧
    (review check_1f3a8252a692_8 e = .conflict ↔ eligible check_1f3a8252a692_8 e ∧
      e.confirms check_1f3a8252a692_8.conduct = .yes ∧ e.refutes check_1f3a8252a692_8.conduct = .yes) :=
  outcomes check_1f3a8252a692_8 e
example : tests check_1f3a8252a692_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第十五条（节选）　在民族乡和少数民族人口较多的乡、镇开发资源、进行建设，建设单位应当正确处理与当地群众的利益关系，照顾当地群众的生产和生活。
应为事项正反记录核对
-/
def check_1f3a8252a692_15 : Rule :=
  ⟨"在民族乡和少数民族人口较多的乡、镇开发资源、进行建设，建设单位", .duty, "正确处理与当地群众的利益关系，照顾当地群众的生产和生活"⟩
theorem rule_1f3a8252a692_15 (e : Evidence) :
    (review check_1f3a8252a692_15 e = present check_1f3a8252a692_15.mode ↔ eligible check_1f3a8252a692_15 e ∧
      e.confirms check_1f3a8252a692_15.conduct = .yes ∧ e.refutes check_1f3a8252a692_15.conduct = .no) ∧
    (review check_1f3a8252a692_15 e = absent check_1f3a8252a692_15.mode ↔ eligible check_1f3a8252a692_15 e ∧
      e.confirms check_1f3a8252a692_15.conduct = .no ∧ e.refutes check_1f3a8252a692_15.conduct = .yes) ∧
    (review check_1f3a8252a692_15 e = .conflict ↔ eligible check_1f3a8252a692_15 e ∧
      e.confirms check_1f3a8252a692_15.conduct = .yes ∧ e.refutes check_1f3a8252a692_15.conduct = .yes) :=
  outcomes check_1f3a8252a692_15 e
example : tests check_1f3a8252a692_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第二十条（节选）　县级以上人民政府及其有关部门，应当帮助民族乡和少数民族人口较多的乡、镇做好科技推广、科技咨询服务和科技推广网络建设等工作。
应为事项正反记录核对
-/
def check_1f3a8252a692_20 : Rule :=
  ⟨"县级以上人民政府及其有关部门，", .duty, "帮助民族乡和少数民族人口较多的乡、镇做好科技推广、科技咨询服务和科技推广网络建设等工作"⟩
theorem rule_1f3a8252a692_20 (e : Evidence) :
    (review check_1f3a8252a692_20 e = present check_1f3a8252a692_20.mode ↔ eligible check_1f3a8252a692_20 e ∧
      e.confirms check_1f3a8252a692_20.conduct = .yes ∧ e.refutes check_1f3a8252a692_20.conduct = .no) ∧
    (review check_1f3a8252a692_20 e = absent check_1f3a8252a692_20.mode ↔ eligible check_1f3a8252a692_20 e ∧
      e.confirms check_1f3a8252a692_20.conduct = .no ∧ e.refutes check_1f3a8252a692_20.conduct = .yes) ∧
    (review check_1f3a8252a692_20 e = .conflict ↔ eligible check_1f3a8252a692_20 e ∧
      e.confirms check_1f3a8252a692_20.conduct = .yes ∧ e.refutes check_1f3a8252a692_20.conduct = .yes) :=
  outcomes check_1f3a8252a692_20 e
example : tests check_1f3a8252a692_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第七条（节选）　对符合散装水泥发展规划的散装水泥生产、储存和预拌混凝土、预拌砂浆生产的固定资产投资项目以及相关设备的购置和维修等，县级以上人民政府有关部门应当在项目核准、用地、资金投入等方面给予支持。
应为事项正反记录核对
-/
def check_b23c350477b5_7 : Rule :=
  ⟨"对符合散装水泥发展规划的散装水泥生产、储存和预拌混凝土、预拌砂浆生产的固定资产投资项目以及相关设备的购置和维修等，县级以上人民政府有关部门", .duty, "在项目核准、用地、资金投入等方面给予支持"⟩
theorem rule_b23c350477b5_7 (e : Evidence) :
    (review check_b23c350477b5_7 e = present check_b23c350477b5_7.mode ↔ eligible check_b23c350477b5_7 e ∧
      e.confirms check_b23c350477b5_7.conduct = .yes ∧ e.refutes check_b23c350477b5_7.conduct = .no) ∧
    (review check_b23c350477b5_7 e = absent check_b23c350477b5_7.mode ↔ eligible check_b23c350477b5_7 e ∧
      e.confirms check_b23c350477b5_7.conduct = .no ∧ e.refutes check_b23c350477b5_7.conduct = .yes) ∧
    (review check_b23c350477b5_7 e = .conflict ↔ eligible check_b23c350477b5_7 e ∧
      e.confirms check_b23c350477b5_7.conduct = .yes ∧ e.refutes check_b23c350477b5_7.conduct = .yes) :=
  outcomes check_b23c350477b5_7 e
example : tests check_b23c350477b5_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第十四条（节选）　预拌混凝土、预拌砂浆和水泥制品企业的生产不得使用袋装水泥。
禁止事项正反记录核对
-/
def check_b23c350477b5_14 : Rule :=
  ⟨"预拌混凝土、预拌砂浆和水泥制品企业的生产", .ban, "使用袋装水泥"⟩
theorem rule_b23c350477b5_14 (e : Evidence) :
    (review check_b23c350477b5_14 e = present check_b23c350477b5_14.mode ↔ eligible check_b23c350477b5_14 e ∧
      e.confirms check_b23c350477b5_14.conduct = .yes ∧ e.refutes check_b23c350477b5_14.conduct = .no) ∧
    (review check_b23c350477b5_14 e = absent check_b23c350477b5_14.mode ↔ eligible check_b23c350477b5_14 e ∧
      e.confirms check_b23c350477b5_14.conduct = .no ∧ e.refutes check_b23c350477b5_14.conduct = .yes) ∧
    (review check_b23c350477b5_14 e = .conflict ↔ eligible check_b23c350477b5_14 e ∧
      e.confirms check_b23c350477b5_14.conduct = .yes ∧ e.refutes check_b23c350477b5_14.conduct = .yes) :=
  outcomes check_b23c350477b5_14 e
example : tests check_b23c350477b5_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第二十条（节选）　考古发掘出土的文物，按照国家规定由省文物行政部门或者国务院文物行政部门指定的国有文物收藏单位收藏，任何单位或者个人不得隐匿、侵占、扣留。
禁止事项正反记录核对
-/
def check_62f449e0197c_20 : Rule :=
  ⟨"考古发掘出土的文物，按照国家规定由省文物行政部门或者国务院文物行政部门指定的国有文物收藏单位收藏，任何单位或者个人", .ban, "隐匿、侵占、扣留"⟩
theorem rule_62f449e0197c_20 (e : Evidence) :
    (review check_62f449e0197c_20 e = present check_62f449e0197c_20.mode ↔ eligible check_62f449e0197c_20 e ∧
      e.confirms check_62f449e0197c_20.conduct = .yes ∧ e.refutes check_62f449e0197c_20.conduct = .no) ∧
    (review check_62f449e0197c_20 e = absent check_62f449e0197c_20.mode ↔ eligible check_62f449e0197c_20 e ∧
      e.confirms check_62f449e0197c_20.conduct = .no ∧ e.refutes check_62f449e0197c_20.conduct = .yes) ∧
    (review check_62f449e0197c_20 e = .conflict ↔ eligible check_62f449e0197c_20 e ∧
      e.confirms check_62f449e0197c_20.conduct = .yes ∧ e.refutes check_62f449e0197c_20.conduct = .yes) :=
  outcomes check_62f449e0197c_20 e
example : tests check_62f449e0197c_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第三条（节选）　档案工作应当坚持和加强党的领导，全面贯彻党的路线方针政策和决策部署，健全党领导档案工作的体制机制，加强档案机构和队伍建设，把党的领导贯彻到档案工作各方面和各环节。
应为事项正反记录核对
-/
def check_8a4430e6e9e7_3 : Rule :=
  ⟨"档案工作", .duty, "坚持和加强党的领导，全面贯彻党的路线方针政策和决策部署，健全党领导档案工作的体制机制，加强档案机构和队伍建设，把党的领导贯彻到档案工作各方面和各环节"⟩
theorem rule_8a4430e6e9e7_3 (e : Evidence) :
    (review check_8a4430e6e9e7_3 e = present check_8a4430e6e9e7_3.mode ↔ eligible check_8a4430e6e9e7_3 e ∧
      e.confirms check_8a4430e6e9e7_3.conduct = .yes ∧ e.refutes check_8a4430e6e9e7_3.conduct = .no) ∧
    (review check_8a4430e6e9e7_3 e = absent check_8a4430e6e9e7_3.mode ↔ eligible check_8a4430e6e9e7_3 e ∧
      e.confirms check_8a4430e6e9e7_3.conduct = .no ∧ e.refutes check_8a4430e6e9e7_3.conduct = .yes) ∧
    (review check_8a4430e6e9e7_3 e = .conflict ↔ eligible check_8a4430e6e9e7_3 e ∧
      e.confirms check_8a4430e6e9e7_3.conduct = .yes ∧ e.refutes check_8a4430e6e9e7_3.conduct = .yes) :=
  outcomes check_8a4430e6e9e7_3 e
example : tests check_8a4430e6e9e7_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第九条（节选）　开发利用水能资源必须按照规划进行。
应为事项正反记录核对
-/
def check_f565fc4ebdf5_9 : Rule :=
  ⟨"开发利用水能资源", .duty, "按照规划进行"⟩
theorem rule_f565fc4ebdf5_9 (e : Evidence) :
    (review check_f565fc4ebdf5_9 e = present check_f565fc4ebdf5_9.mode ↔ eligible check_f565fc4ebdf5_9 e ∧
      e.confirms check_f565fc4ebdf5_9.conduct = .yes ∧ e.refutes check_f565fc4ebdf5_9.conduct = .no) ∧
    (review check_f565fc4ebdf5_9 e = absent check_f565fc4ebdf5_9.mode ↔ eligible check_f565fc4ebdf5_9 e ∧
      e.confirms check_f565fc4ebdf5_9.conduct = .no ∧ e.refutes check_f565fc4ebdf5_9.conduct = .yes) ∧
    (review check_f565fc4ebdf5_9 e = .conflict ↔ eligible check_f565fc4ebdf5_9 e ∧
      e.confirms check_f565fc4ebdf5_9.conduct = .yes ∧ e.refutes check_f565fc4ebdf5_9.conduct = .yes) :=
  outcomes check_f565fc4ebdf5_9 e
example : tests check_f565fc4ebdf5_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第三条（节选）　河道砂石资源属于国家所有，任何组织或者个人不得非法开采。
禁止事项正反记录核对
-/
def check_21f949f58c39_3 : Rule :=
  ⟨"河道砂石资源属于国家所有，任何组织或者个人", .ban, "非法开采"⟩
theorem rule_21f949f58c39_3 (e : Evidence) :
    (review check_21f949f58c39_3 e = present check_21f949f58c39_3.mode ↔ eligible check_21f949f58c39_3 e ∧
      e.confirms check_21f949f58c39_3.conduct = .yes ∧ e.refutes check_21f949f58c39_3.conduct = .no) ∧
    (review check_21f949f58c39_3 e = absent check_21f949f58c39_3.mode ↔ eligible check_21f949f58c39_3 e ∧
      e.confirms check_21f949f58c39_3.conduct = .no ∧ e.refutes check_21f949f58c39_3.conduct = .yes) ∧
    (review check_21f949f58c39_3 e = .conflict ↔ eligible check_21f949f58c39_3 e ∧
      e.confirms check_21f949f58c39_3.conduct = .yes ∧ e.refutes check_21f949f58c39_3.conduct = .yes) :=
  outcomes check_21f949f58c39_3 e
example : tests check_21f949f58c39_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第十六条（节选）　县级人民政府水行政主管部门应当按照批准的年度采砂实施方案实施本行政区域内河道采砂许可。
应为事项正反记录核对
-/
def check_21f949f58c39_16 : Rule :=
  ⟨"县级人民政府水行政主管部门", .duty, "按照批准的年度采砂实施方案实施本行政区域内河道采砂许可"⟩
theorem rule_21f949f58c39_16 (e : Evidence) :
    (review check_21f949f58c39_16 e = present check_21f949f58c39_16.mode ↔ eligible check_21f949f58c39_16 e ∧
      e.confirms check_21f949f58c39_16.conduct = .yes ∧ e.refutes check_21f949f58c39_16.conduct = .no) ∧
    (review check_21f949f58c39_16 e = absent check_21f949f58c39_16.mode ↔ eligible check_21f949f58c39_16 e ∧
      e.confirms check_21f949f58c39_16.conduct = .no ∧ e.refutes check_21f949f58c39_16.conduct = .yes) ∧
    (review check_21f949f58c39_16 e = .conflict ↔ eligible check_21f949f58c39_16 e ∧
      e.confirms check_21f949f58c39_16.conduct = .yes ∧ e.refutes check_21f949f58c39_16.conduct = .yes) :=
  outcomes check_21f949f58c39_16 e
example : tests check_21f949f58c39_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第二十三条（节选）　经营者提供商品或者服务应当保证质量。
应为事项正反记录核对
-/
def check_9719d3949c56_23 : Rule :=
  ⟨"经营者提供商品或者服务", .duty, "保证质量"⟩
theorem rule_9719d3949c56_23 (e : Evidence) :
    (review check_9719d3949c56_23 e = present check_9719d3949c56_23.mode ↔ eligible check_9719d3949c56_23 e ∧
      e.confirms check_9719d3949c56_23.conduct = .yes ∧ e.refutes check_9719d3949c56_23.conduct = .no) ∧
    (review check_9719d3949c56_23 e = absent check_9719d3949c56_23.mode ↔ eligible check_9719d3949c56_23 e ∧
      e.confirms check_9719d3949c56_23.conduct = .no ∧ e.refutes check_9719d3949c56_23.conduct = .yes) ∧
    (review check_9719d3949c56_23 e = .conflict ↔ eligible check_9719d3949c56_23 e ∧
      e.confirms check_9719d3949c56_23.conduct = .yes ∧ e.refutes check_9719d3949c56_23.conduct = .yes) :=
  outcomes check_9719d3949c56_23 e
example : tests check_9719d3949c56_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省涉案物价格认定若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f5cb9722628
原文节选
第九条（节选）　同一案件有新的涉案物或者新的影响价格认定的其他情形、需要对价格认定作出补充认定的，提出机关可以向原价格认定机构提出补充价格认定。
可选事项正反记录核对
-/
def check_98b21cedf5d7_9 : Rule :=
  ⟨"同一案件有新的涉案物或者新的影响价格认定的其他情形、需要对价格认定作出补充认定的，提出机关", .choice, "向原价格认定机构提出补充价格认定"⟩
theorem rule_98b21cedf5d7_9 (e : Evidence) :
    (review check_98b21cedf5d7_9 e = present check_98b21cedf5d7_9.mode ↔ eligible check_98b21cedf5d7_9 e ∧
      e.confirms check_98b21cedf5d7_9.conduct = .yes ∧ e.refutes check_98b21cedf5d7_9.conduct = .no) ∧
    (review check_98b21cedf5d7_9 e = absent check_98b21cedf5d7_9.mode ↔ eligible check_98b21cedf5d7_9 e ∧
      e.confirms check_98b21cedf5d7_9.conduct = .no ∧ e.refutes check_98b21cedf5d7_9.conduct = .yes) ∧
    (review check_98b21cedf5d7_9 e = .conflict ↔ eligible check_98b21cedf5d7_9 e ∧
      e.confirms check_98b21cedf5d7_9.conduct = .yes ∧ e.refutes check_98b21cedf5d7_9.conduct = .yes) :=
  outcomes check_98b21cedf5d7_9 e
example : tests check_98b21cedf5d7_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第二十一条（节选）　燃气燃烧器具的生产者必须在销售地设立产品售后服务机构或者委托具有本条例第十九条规定条件的企业向用户提供产品售后服务。
应为事项正反记录核对
-/
def check_f34796336f02_21 : Rule :=
  ⟨"燃气燃烧器具的生产者", .duty, "在销售地设立产品售后服务机构或者委托具有本条例第十九条规定条件的企业向用户提供产品售后服务"⟩
theorem rule_f34796336f02_21 (e : Evidence) :
    (review check_f34796336f02_21 e = present check_f34796336f02_21.mode ↔ eligible check_f34796336f02_21 e ∧
      e.confirms check_f34796336f02_21.conduct = .yes ∧ e.refutes check_f34796336f02_21.conduct = .no) ∧
    (review check_f34796336f02_21 e = absent check_f34796336f02_21.mode ↔ eligible check_f34796336f02_21 e ∧
      e.confirms check_f34796336f02_21.conduct = .no ∧ e.refutes check_f34796336f02_21.conduct = .yes) ∧
    (review check_f34796336f02_21 e = .conflict ↔ eligible check_f34796336f02_21 e ∧
      e.confirms check_f34796336f02_21.conduct = .yes ∧ e.refutes check_f34796336f02_21.conduct = .yes) :=
  outcomes check_f34796336f02_21 e
example : tests check_f34796336f02_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第三十条（节选）　当事人不同意调解或者调解不成的，应当引导当事人通过其他途径化解矛盾纠纷。
应为事项正反记录核对
-/
def check_5972eb4140d5_30 : Rule :=
  ⟨"当事人不同意调解或者调解不成的，", .duty, "引导当事人通过其他途径化解矛盾纠纷"⟩
theorem rule_5972eb4140d5_30 (e : Evidence) :
    (review check_5972eb4140d5_30 e = present check_5972eb4140d5_30.mode ↔ eligible check_5972eb4140d5_30 e ∧
      e.confirms check_5972eb4140d5_30.conduct = .yes ∧ e.refutes check_5972eb4140d5_30.conduct = .no) ∧
    (review check_5972eb4140d5_30 e = absent check_5972eb4140d5_30.mode ↔ eligible check_5972eb4140d5_30 e ∧
      e.confirms check_5972eb4140d5_30.conduct = .no ∧ e.refutes check_5972eb4140d5_30.conduct = .yes) ∧
    (review check_5972eb4140d5_30 e = .conflict ↔ eligible check_5972eb4140d5_30 e ∧
      e.confirms check_5972eb4140d5_30.conduct = .yes ∧ e.refutes check_5972eb4140d5_30.conduct = .yes) :=
  outcomes check_5972eb4140d5_30 e
example : tests check_5972eb4140d5_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第三十三条（节选）　经县级以上人民政府负有知识产权管理职责的部门、人民调解组织、行业调解组织或者其他具有调解职能的组织调解达成的具有民事合同性质的协议，当事人可以依法向有管辖权的人民法院申请确认其效力。
可选事项正反记录核对
-/
def check_e35dfb48d30c_33 : Rule :=
  ⟨"经县级以上人民政府负有知识产权管理职责的部门、人民调解组织、行业调解组织或者其他具有调解职能的组织调解达成的具有民事合同性质的协议，当事人", .choice, "依法向有管辖权的人民法院申请确认其效力"⟩
theorem rule_e35dfb48d30c_33 (e : Evidence) :
    (review check_e35dfb48d30c_33 e = present check_e35dfb48d30c_33.mode ↔ eligible check_e35dfb48d30c_33 e ∧
      e.confirms check_e35dfb48d30c_33.conduct = .yes ∧ e.refutes check_e35dfb48d30c_33.conduct = .no) ∧
    (review check_e35dfb48d30c_33 e = absent check_e35dfb48d30c_33.mode ↔ eligible check_e35dfb48d30c_33 e ∧
      e.confirms check_e35dfb48d30c_33.conduct = .no ∧ e.refutes check_e35dfb48d30c_33.conduct = .yes) ∧
    (review check_e35dfb48d30c_33 e = .conflict ↔ eligible check_e35dfb48d30c_33 e ∧
      e.confirms check_e35dfb48d30c_33.conduct = .yes ∧ e.refutes check_e35dfb48d30c_33.conduct = .yes) :=
  outcomes check_e35dfb48d30c_33 e
example : tests check_e35dfb48d30c_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第五条（节选）　任何单位和个人不得非法转让探矿权、采矿权。
禁止事项正反记录核对
-/
def check_f909db27834b_5 : Rule :=
  ⟨"任何单位和个人", .ban, "非法转让探矿权、采矿权"⟩
theorem rule_f909db27834b_5 (e : Evidence) :
    (review check_f909db27834b_5 e = present check_f909db27834b_5.mode ↔ eligible check_f909db27834b_5 e ∧
      e.confirms check_f909db27834b_5.conduct = .yes ∧ e.refutes check_f909db27834b_5.conduct = .no) ∧
    (review check_f909db27834b_5 e = absent check_f909db27834b_5.mode ↔ eligible check_f909db27834b_5 e ∧
      e.confirms check_f909db27834b_5.conduct = .no ∧ e.refutes check_f909db27834b_5.conduct = .yes) ∧
    (review check_f909db27834b_5 e = .conflict ↔ eligible check_f909db27834b_5 e ∧
      e.confirms check_f909db27834b_5.conduct = .yes ∧ e.refutes check_f909db27834b_5.conduct = .yes) :=
  outcomes check_f909db27834b_5 e
example : tests check_f909db27834b_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第七条（节选）　风景名胜区管理机构应当在核心景区和其他景区分别设立界碑、界桩，按照景区的不同要求实行分类保护。
应为事项正反记录核对
-/
def check_702541819ee8_7 : Rule :=
  ⟨"风景名胜区管理机构", .duty, "在核心景区和其他景区分别设立界碑、界桩，按照景区的不同要求实行分类保护"⟩
theorem rule_702541819ee8_7 (e : Evidence) :
    (review check_702541819ee8_7 e = present check_702541819ee8_7.mode ↔ eligible check_702541819ee8_7 e ∧
      e.confirms check_702541819ee8_7.conduct = .yes ∧ e.refutes check_702541819ee8_7.conduct = .no) ∧
    (review check_702541819ee8_7 e = absent check_702541819ee8_7.mode ↔ eligible check_702541819ee8_7 e ∧
      e.confirms check_702541819ee8_7.conduct = .no ∧ e.refutes check_702541819ee8_7.conduct = .yes) ∧
    (review check_702541819ee8_7 e = .conflict ↔ eligible check_702541819ee8_7 e ∧
      e.confirms check_702541819ee8_7.conduct = .yes ∧ e.refutes check_702541819ee8_7.conduct = .yes) :=
  outcomes check_702541819ee8_7 e
example : tests check_702541819ee8_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第九条（节选）　有关部门应当依法及时对投诉或者举报进行处理。
应为事项正反记录核对
-/
def check_01b09441d620_9 : Rule :=
  ⟨"有关部门", .duty, "依法及时对投诉或者举报进行处理"⟩
theorem rule_01b09441d620_9 (e : Evidence) :
    (review check_01b09441d620_9 e = present check_01b09441d620_9.mode ↔ eligible check_01b09441d620_9 e ∧
      e.confirms check_01b09441d620_9.conduct = .yes ∧ e.refutes check_01b09441d620_9.conduct = .no) ∧
    (review check_01b09441d620_9 e = absent check_01b09441d620_9.mode ↔ eligible check_01b09441d620_9 e ∧
      e.confirms check_01b09441d620_9.conduct = .no ∧ e.refutes check_01b09441d620_9.conduct = .yes) ∧
    (review check_01b09441d620_9 e = .conflict ↔ eligible check_01b09441d620_9 e ∧
      e.confirms check_01b09441d620_9.conduct = .yes ∧ e.refutes check_01b09441d620_9.conduct = .yes) :=
  outcomes check_01b09441d620_9 e
example : tests check_01b09441d620_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第三十四条（节选）　职业学校、科研机构、企业应当通过协议明确职业教育产教融合中产生的科技成果归属，对完成、转化该项科技成果做出重要贡献的人员依法给予奖励和报酬。
应为事项正反记录核对
-/
def check_387dd6040a52_34 : Rule :=
  ⟨"职业学校、科研机构、企业", .duty, "通过协议明确职业教育产教融合中产生的科技成果归属，对完成、转化该项科技成果做出重要贡献的人员依法给予奖励和报酬"⟩
theorem rule_387dd6040a52_34 (e : Evidence) :
    (review check_387dd6040a52_34 e = present check_387dd6040a52_34.mode ↔ eligible check_387dd6040a52_34 e ∧
      e.confirms check_387dd6040a52_34.conduct = .yes ∧ e.refutes check_387dd6040a52_34.conduct = .no) ∧
    (review check_387dd6040a52_34 e = absent check_387dd6040a52_34.mode ↔ eligible check_387dd6040a52_34 e ∧
      e.confirms check_387dd6040a52_34.conduct = .no ∧ e.refutes check_387dd6040a52_34.conduct = .yes) ∧
    (review check_387dd6040a52_34 e = .conflict ↔ eligible check_387dd6040a52_34 e ∧
      e.confirms check_387dd6040a52_34.conduct = .yes ∧ e.refutes check_387dd6040a52_34.conduct = .yes) :=
  outcomes check_387dd6040a52_34 e
example : tests check_387dd6040a52_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第十一条（节选）　与企业、事业单位建立劳动关系或者人事聘用关系的职工，可以当选为职工代表。
可选事项正反记录核对
-/
def check_ea90f1dccf19_11 : Rule :=
  ⟨"与企业、事业单位建立劳动关系或者人事聘用关系的职工，", .choice, "当选为职工代表"⟩
theorem rule_ea90f1dccf19_11 (e : Evidence) :
    (review check_ea90f1dccf19_11 e = present check_ea90f1dccf19_11.mode ↔ eligible check_ea90f1dccf19_11 e ∧
      e.confirms check_ea90f1dccf19_11.conduct = .yes ∧ e.refutes check_ea90f1dccf19_11.conduct = .no) ∧
    (review check_ea90f1dccf19_11 e = absent check_ea90f1dccf19_11.mode ↔ eligible check_ea90f1dccf19_11 e ∧
      e.confirms check_ea90f1dccf19_11.conduct = .no ∧ e.refutes check_ea90f1dccf19_11.conduct = .yes) ∧
    (review check_ea90f1dccf19_11 e = .conflict ↔ eligible check_ea90f1dccf19_11 e ∧
      e.confirms check_ea90f1dccf19_11.conduct = .yes ∧ e.refutes check_ea90f1dccf19_11.conduct = .yes) :=
  outcomes check_ea90f1dccf19_11 e
example : tests check_ea90f1dccf19_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第十四条（节选）　省人民政府负责法制工作的机构和设区的市、自治州人大常委会应当在规定时间内将处理结果书面报送省人大常委会。
应为事项正反记录核对
-/
def check_2c926628545b_14 : Rule :=
  ⟨"省人民政府负责法制工作的机构和设区的市、自治州人大常委会", .duty, "在规定时间内将处理结果书面报送省人大常委会"⟩
theorem rule_2c926628545b_14 (e : Evidence) :
    (review check_2c926628545b_14 e = present check_2c926628545b_14.mode ↔ eligible check_2c926628545b_14 e ∧
      e.confirms check_2c926628545b_14.conduct = .yes ∧ e.refutes check_2c926628545b_14.conduct = .no) ∧
    (review check_2c926628545b_14 e = absent check_2c926628545b_14.mode ↔ eligible check_2c926628545b_14 e ∧
      e.confirms check_2c926628545b_14.conduct = .no ∧ e.refutes check_2c926628545b_14.conduct = .yes) ∧
    (review check_2c926628545b_14 e = .conflict ↔ eligible check_2c926628545b_14 e ∧
      e.confirms check_2c926628545b_14.conduct = .yes ∧ e.refutes check_2c926628545b_14.conduct = .yes) :=
  outcomes check_2c926628545b_14 e
example : tests check_2c926628545b_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第二十七条（节选）　通信用户申告通信服务故障的，通信业务经营者应当及时修复。
应为事项正反记录核对
-/
def check_7fc5fe70fe96_27 : Rule :=
  ⟨"通信用户申告通信服务故障的，通信业务经营者", .duty, "及时修复"⟩
theorem rule_7fc5fe70fe96_27 (e : Evidence) :
    (review check_7fc5fe70fe96_27 e = present check_7fc5fe70fe96_27.mode ↔ eligible check_7fc5fe70fe96_27 e ∧
      e.confirms check_7fc5fe70fe96_27.conduct = .yes ∧ e.refutes check_7fc5fe70fe96_27.conduct = .no) ∧
    (review check_7fc5fe70fe96_27 e = absent check_7fc5fe70fe96_27.mode ↔ eligible check_7fc5fe70fe96_27 e ∧
      e.confirms check_7fc5fe70fe96_27.conduct = .no ∧ e.refutes check_7fc5fe70fe96_27.conduct = .yes) ∧
    (review check_7fc5fe70fe96_27 e = .conflict ↔ eligible check_7fc5fe70fe96_27 e ∧
      e.confirms check_7fc5fe70fe96_27.conduct = .yes ∧ e.refutes check_7fc5fe70fe96_27.conduct = .yes) :=
  outcomes check_7fc5fe70fe96_27 e
example : tests check_7fc5fe70fe96_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第十三条（节选）　必要时，可以在饮用水水源保护区外围划定一定区域作为准保护区。
可选事项正反记录核对
-/
def check_f37370784f9c_13 : Rule :=
  ⟨"必要时，", .choice, "在饮用水水源保护区外围划定一定区域作为准保护区"⟩
theorem rule_f37370784f9c_13 (e : Evidence) :
    (review check_f37370784f9c_13 e = present check_f37370784f9c_13.mode ↔ eligible check_f37370784f9c_13 e ∧
      e.confirms check_f37370784f9c_13.conduct = .yes ∧ e.refutes check_f37370784f9c_13.conduct = .no) ∧
    (review check_f37370784f9c_13 e = absent check_f37370784f9c_13.mode ↔ eligible check_f37370784f9c_13 e ∧
      e.confirms check_f37370784f9c_13.conduct = .no ∧ e.refutes check_f37370784f9c_13.conduct = .yes) ∧
    (review check_f37370784f9c_13 e = .conflict ↔ eligible check_f37370784f9c_13 e ∧
      e.confirms check_f37370784f9c_13.conduct = .yes ∧ e.refutes check_f37370784f9c_13.conduct = .yes) :=
  outcomes check_f37370784f9c_13 e
example : tests check_f37370784f9c_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第十条（节选）　对企业、高等院校、科研机构合作开发的高新技术项目，有关部门应当积极支持并予以优先立项。
应为事项正反记录核对
-/
def check_416b856e0530_10 : Rule :=
  ⟨"对企业、高等院校、科研机构合作开发的高新技术项目，有关部门", .duty, "积极支持并予以优先立项"⟩
theorem rule_416b856e0530_10 (e : Evidence) :
    (review check_416b856e0530_10 e = present check_416b856e0530_10.mode ↔ eligible check_416b856e0530_10 e ∧
      e.confirms check_416b856e0530_10.conduct = .yes ∧ e.refutes check_416b856e0530_10.conduct = .no) ∧
    (review check_416b856e0530_10 e = absent check_416b856e0530_10.mode ↔ eligible check_416b856e0530_10 e ∧
      e.confirms check_416b856e0530_10.conduct = .no ∧ e.refutes check_416b856e0530_10.conduct = .yes) ∧
    (review check_416b856e0530_10 e = .conflict ↔ eligible check_416b856e0530_10 e ∧
      e.confirms check_416b856e0530_10.conduct = .yes ∧ e.refutes check_416b856e0530_10.conduct = .yes) :=
  outcomes check_416b856e0530_10 e
example : tests check_416b856e0530_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第十一条（节选）　编制高速公路建设计划、确定高速公路建设项目应当以高速公路网规划为依据。
应为事项正反记录核对
-/
def check_d85874de50f2_11 : Rule :=
  ⟨"编制高速公路建设计划、确定高速公路建设项目", .duty, "以高速公路网规划为依据"⟩
theorem rule_d85874de50f2_11 (e : Evidence) :
    (review check_d85874de50f2_11 e = present check_d85874de50f2_11.mode ↔ eligible check_d85874de50f2_11 e ∧
      e.confirms check_d85874de50f2_11.conduct = .yes ∧ e.refutes check_d85874de50f2_11.conduct = .no) ∧
    (review check_d85874de50f2_11 e = absent check_d85874de50f2_11.mode ↔ eligible check_d85874de50f2_11 e ∧
      e.confirms check_d85874de50f2_11.conduct = .no ∧ e.refutes check_d85874de50f2_11.conduct = .yes) ∧
    (review check_d85874de50f2_11 e = .conflict ↔ eligible check_d85874de50f2_11 e ∧
      e.confirms check_d85874de50f2_11.conduct = .yes ∧ e.refutes check_d85874de50f2_11.conduct = .yes) :=
  outcomes check_d85874de50f2_11 e
example : tests check_d85874de50f2_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第二十条（节选）　高速公路特许经营双方当事人应当遵循诚实信用原则，按照约定全面履行义务。
应为事项正反记录核对
-/
def check_d85874de50f2_20 : Rule :=
  ⟨"高速公路特许经营双方当事人", .duty, "遵循诚实信用原则，按照约定全面履行义务"⟩
theorem rule_d85874de50f2_20 (e : Evidence) :
    (review check_d85874de50f2_20 e = present check_d85874de50f2_20.mode ↔ eligible check_d85874de50f2_20 e ∧
      e.confirms check_d85874de50f2_20.conduct = .yes ∧ e.refutes check_d85874de50f2_20.conduct = .no) ∧
    (review check_d85874de50f2_20 e = absent check_d85874de50f2_20.mode ↔ eligible check_d85874de50f2_20 e ∧
      e.confirms check_d85874de50f2_20.conduct = .no ∧ e.refutes check_d85874de50f2_20.conduct = .yes) ∧
    (review check_d85874de50f2_20 e = .conflict ↔ eligible check_d85874de50f2_20 e ∧
      e.confirms check_d85874de50f2_20.conduct = .yes ∧ e.refutes check_d85874de50f2_20.conduct = .yes) :=
  outcomes check_d85874de50f2_20 e
example : tests check_d85874de50f2_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
