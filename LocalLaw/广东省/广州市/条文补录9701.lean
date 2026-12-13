import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第十四条（节选）　学校可以根据本校实际依法依规对学生在校内使用手机等智能终端产品作出规定。
可选事项正反记录核对
-/
def check_bdab1d75184a_14 : Rule :=
  ⟨"学校", .choice, "根据本校实际依法依规对学生在校内使用手机等智能终端产品作出规定"⟩
theorem rule_bdab1d75184a_14 (e : Evidence) :
    (review check_bdab1d75184a_14 e = present check_bdab1d75184a_14.mode ↔ eligible check_bdab1d75184a_14 e ∧
      e.confirms check_bdab1d75184a_14.conduct = .yes ∧ e.refutes check_bdab1d75184a_14.conduct = .no) ∧
    (review check_bdab1d75184a_14 e = absent check_bdab1d75184a_14.mode ↔ eligible check_bdab1d75184a_14 e ∧
      e.confirms check_bdab1d75184a_14.conduct = .no ∧ e.refutes check_bdab1d75184a_14.conduct = .yes) ∧
    (review check_bdab1d75184a_14 e = .conflict ↔ eligible check_bdab1d75184a_14 e ∧
      e.confirms check_bdab1d75184a_14.conduct = .yes ∧ e.refutes check_bdab1d75184a_14.conduct = .yes) :=
  outcomes check_bdab1d75184a_14 e
example : tests check_bdab1d75184a_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第七条（节选）　知识城的建设和发展应当坚持规划先行，生态优先，发展知识经济，建设资源节约型、环境友好型城区，实现经济社会协调可持续发展。
应为事项正反记录核对
-/
def check_49c462488d24_7 : Rule :=
  ⟨"知识城的建设和发展", .duty, "坚持规划先行，生态优先，发展知识经济，建设资源节约型、环境友好型城区，实现经济社会协调可持续发展"⟩
theorem rule_49c462488d24_7 (e : Evidence) :
    (review check_49c462488d24_7 e = present check_49c462488d24_7.mode ↔ eligible check_49c462488d24_7 e ∧
      e.confirms check_49c462488d24_7.conduct = .yes ∧ e.refutes check_49c462488d24_7.conduct = .no) ∧
    (review check_49c462488d24_7 e = absent check_49c462488d24_7.mode ↔ eligible check_49c462488d24_7 e ∧
      e.confirms check_49c462488d24_7.conduct = .no ∧ e.refutes check_49c462488d24_7.conduct = .yes) ∧
    (review check_49c462488d24_7 e = .conflict ↔ eligible check_49c462488d24_7 e ∧
      e.confirms check_49c462488d24_7.conduct = .yes ∧ e.refutes check_49c462488d24_7.conduct = .yes) :=
  outcomes check_49c462488d24_7 e
example : tests check_49c462488d24_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第十二条（节选）　企业登记机关应当根据企业自主申报的经营范围，明确告知企业需要办理的许可事项，同时将需要申请许可的企业信息告知相关主管部门。
应为事项正反记录核对
-/
def check_0b518ae15e59_12 : Rule :=
  ⟨"企业登记机关", .duty, "根据企业自主申报的经营范围，明确告知企业需要办理的许可事项，同时将需要申请许可的企业信息告知相关主管部门"⟩
theorem rule_0b518ae15e59_12 (e : Evidence) :
    (review check_0b518ae15e59_12 e = present check_0b518ae15e59_12.mode ↔ eligible check_0b518ae15e59_12 e ∧
      e.confirms check_0b518ae15e59_12.conduct = .yes ∧ e.refutes check_0b518ae15e59_12.conduct = .no) ∧
    (review check_0b518ae15e59_12 e = absent check_0b518ae15e59_12.mode ↔ eligible check_0b518ae15e59_12 e ∧
      e.confirms check_0b518ae15e59_12.conduct = .no ∧ e.refutes check_0b518ae15e59_12.conduct = .yes) ∧
    (review check_0b518ae15e59_12 e = .conflict ↔ eligible check_0b518ae15e59_12 e ∧
      e.confirms check_0b518ae15e59_12.conduct = .yes ∧ e.refutes check_0b518ae15e59_12.conduct = .yes) :=
  outcomes check_0b518ae15e59_12 e
example : tests check_0b518ae15e59_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第四十四条（节选）　各类工程主管部门应当结合实际分别制定审批流程图，推行工程建设项目一站式开工审批、过程联合监管、一站式联合验收。
应为事项正反记录核对
-/
def check_0b518ae15e59_44 : Rule :=
  ⟨"各类工程主管部门", .duty, "结合实际分别制定审批流程图，推行工程建设项目一站式开工审批、过程联合监管、一站式联合验收"⟩
theorem rule_0b518ae15e59_44 (e : Evidence) :
    (review check_0b518ae15e59_44 e = present check_0b518ae15e59_44.mode ↔ eligible check_0b518ae15e59_44 e ∧
      e.confirms check_0b518ae15e59_44.conduct = .yes ∧ e.refutes check_0b518ae15e59_44.conduct = .no) ∧
    (review check_0b518ae15e59_44 e = absent check_0b518ae15e59_44.mode ↔ eligible check_0b518ae15e59_44 e ∧
      e.confirms check_0b518ae15e59_44.conduct = .no ∧ e.refutes check_0b518ae15e59_44.conduct = .yes) ∧
    (review check_0b518ae15e59_44 e = .conflict ↔ eligible check_0b518ae15e59_44 e ∧
      e.confirms check_0b518ae15e59_44.conduct = .yes ∧ e.refutes check_0b518ae15e59_44.conduct = .yes) :=
  outcomes check_0b518ae15e59_44 e
example : tests check_0b518ae15e59_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第五十一条（节选）　市政务服务管理部门应当组织机关、事业单位全面梳理需要使用财政资金支付的行政奖励、资助、补贴等各项优惠政策和产业促进政策，编制政策兑现事项清单和办事指南，并向社会公布。
应为事项正反记录核对
-/
def check_0b518ae15e59_51 : Rule :=
  ⟨"市政务服务管理部门", .duty, "组织机关、事业单位全面梳理需要使用财政资金支付的行政奖励、资助、补贴等各项优惠政策和产业促进政策，编制政策兑现事项清单和办事指南，并向社会公布"⟩
theorem rule_0b518ae15e59_51 (e : Evidence) :
    (review check_0b518ae15e59_51 e = present check_0b518ae15e59_51.mode ↔ eligible check_0b518ae15e59_51 e ∧
      e.confirms check_0b518ae15e59_51.conduct = .yes ∧ e.refutes check_0b518ae15e59_51.conduct = .no) ∧
    (review check_0b518ae15e59_51 e = absent check_0b518ae15e59_51.mode ↔ eligible check_0b518ae15e59_51 e ∧
      e.confirms check_0b518ae15e59_51.conduct = .no ∧ e.refutes check_0b518ae15e59_51.conduct = .yes) ∧
    (review check_0b518ae15e59_51 e = .conflict ↔ eligible check_0b518ae15e59_51 e ∧
      e.confirms check_0b518ae15e59_51.conduct = .yes ∧ e.refutes check_0b518ae15e59_51.conduct = .yes) :=
  outcomes check_0b518ae15e59_51 e
example : tests check_0b518ae15e59_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第二十九条（节选）　供电企业应当按照国家有关规定，优化和延伸电网投资界面，减省用户用电报装环节、时间、成本。
应为事项正反记录核对
-/
def check_29dd1a75d8ad_29 : Rule :=
  ⟨"供电企业", .duty, "按照国家有关规定，优化和延伸电网投资界面，减省用户用电报装环节、时间、成本"⟩
theorem rule_29dd1a75d8ad_29 (e : Evidence) :
    (review check_29dd1a75d8ad_29 e = present check_29dd1a75d8ad_29.mode ↔ eligible check_29dd1a75d8ad_29 e ∧
      e.confirms check_29dd1a75d8ad_29.conduct = .yes ∧ e.refutes check_29dd1a75d8ad_29.conduct = .no) ∧
    (review check_29dd1a75d8ad_29 e = absent check_29dd1a75d8ad_29.mode ↔ eligible check_29dd1a75d8ad_29 e ∧
      e.confirms check_29dd1a75d8ad_29.conduct = .no ∧ e.refutes check_29dd1a75d8ad_29.conduct = .yes) ∧
    (review check_29dd1a75d8ad_29 e = .conflict ↔ eligible check_29dd1a75d8ad_29 e ∧
      e.confirms check_29dd1a75d8ad_29.conduct = .yes ∧ e.refutes check_29dd1a75d8ad_29.conduct = .yes) :=
  outcomes check_29dd1a75d8ad_29 e
example : tests check_29dd1a75d8ad_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第三十七条（节选）　行政执法主体应当按照有关法制审核人员资格、比例、条件等方面的具体要求，配备与法制审核工作任务相适应的法制审核人员，并建立定期培训制度，提高其法律素养和业务能力。
应为事项正反记录核对
-/
def check_d6ee9170b8fc_37 : Rule :=
  ⟨"行政执法主体", .duty, "按照有关法制审核人员资格、比例、条件等方面的具体要求，配备与法制审核工作任务相适应的法制审核人员，并建立定期培训制度，提高其法律素养和业务能力"⟩
theorem rule_d6ee9170b8fc_37 (e : Evidence) :
    (review check_d6ee9170b8fc_37 e = present check_d6ee9170b8fc_37.mode ↔ eligible check_d6ee9170b8fc_37 e ∧
      e.confirms check_d6ee9170b8fc_37.conduct = .yes ∧ e.refutes check_d6ee9170b8fc_37.conduct = .no) ∧
    (review check_d6ee9170b8fc_37 e = absent check_d6ee9170b8fc_37.mode ↔ eligible check_d6ee9170b8fc_37 e ∧
      e.confirms check_d6ee9170b8fc_37.conduct = .no ∧ e.refutes check_d6ee9170b8fc_37.conduct = .yes) ∧
    (review check_d6ee9170b8fc_37 e = .conflict ↔ eligible check_d6ee9170b8fc_37 e ∧
      e.confirms check_d6ee9170b8fc_37.conduct = .yes ∧ e.refutes check_d6ee9170b8fc_37.conduct = .yes) :=
  outcomes check_d6ee9170b8fc_37 e
example : tests check_d6ee9170b8fc_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第四十四条（节选）　市、区人民政府及其行政管理部门依照法定程序、权限和条件，将基层管理迫切需要的行政执法权委托或者交由能够有效承接的其他行政执法主体行使的，市、区人民政府及其行政管理部门应当履行培训、指导、协调和监督职责。
应为事项正反记录核对
-/
def check_d6ee9170b8fc_44 : Rule :=
  ⟨"市、区人民政府及其行政管理部门依照法定程序、权限和条件，将基层管理迫切需要的行政执法权委托或者交由能够有效承接的其他行政执法主体行使的，市、区人民政府及其行政管理部门", .duty, "履行培训、指导、协调和监督职责"⟩
theorem rule_d6ee9170b8fc_44 (e : Evidence) :
    (review check_d6ee9170b8fc_44 e = present check_d6ee9170b8fc_44.mode ↔ eligible check_d6ee9170b8fc_44 e ∧
      e.confirms check_d6ee9170b8fc_44.conduct = .yes ∧ e.refutes check_d6ee9170b8fc_44.conduct = .no) ∧
    (review check_d6ee9170b8fc_44 e = absent check_d6ee9170b8fc_44.mode ↔ eligible check_d6ee9170b8fc_44 e ∧
      e.confirms check_d6ee9170b8fc_44.conduct = .no ∧ e.refutes check_d6ee9170b8fc_44.conduct = .yes) ∧
    (review check_d6ee9170b8fc_44 e = .conflict ↔ eligible check_d6ee9170b8fc_44 e ∧
      e.confirms check_d6ee9170b8fc_44.conduct = .yes ∧ e.refutes check_d6ee9170b8fc_44.conduct = .yes) :=
  outcomes check_d6ee9170b8fc_44 e
example : tests check_d6ee9170b8fc_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第十三条（节选）　交通运输、规划和自然资源、市场监督管理等行政管理部门应当指导和协调机械式立体停车设备安装工作。
应为事项正反记录核对
-/
def check_bf1f06d0e7b9_13 : Rule :=
  ⟨"交通运输、规划和自然资源、市场监督管理等行政管理部门", .duty, "指导和协调机械式立体停车设备安装工作"⟩
theorem rule_bf1f06d0e7b9_13 (e : Evidence) :
    (review check_bf1f06d0e7b9_13 e = present check_bf1f06d0e7b9_13.mode ↔ eligible check_bf1f06d0e7b9_13 e ∧
      e.confirms check_bf1f06d0e7b9_13.conduct = .yes ∧ e.refutes check_bf1f06d0e7b9_13.conduct = .no) ∧
    (review check_bf1f06d0e7b9_13 e = absent check_bf1f06d0e7b9_13.mode ↔ eligible check_bf1f06d0e7b9_13 e ∧
      e.confirms check_bf1f06d0e7b9_13.conduct = .no ∧ e.refutes check_bf1f06d0e7b9_13.conduct = .yes) ∧
    (review check_bf1f06d0e7b9_13 e = .conflict ↔ eligible check_bf1f06d0e7b9_13 e ∧
      e.confirms check_bf1f06d0e7b9_13.conduct = .yes ∧ e.refutes check_bf1f06d0e7b9_13.conduct = .yes) :=
  outcomes check_bf1f06d0e7b9_13 e
example : tests check_bf1f06d0e7b9_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第五十一条（节选）　公共图书馆购买服务应当有助于提升服务效能。
应为事项正反记录核对
-/
def check_c0555304d246_51 : Rule :=
  ⟨"公共图书馆购买服务", .duty, "有助于提升服务效能"⟩
theorem rule_c0555304d246_51 (e : Evidence) :
    (review check_c0555304d246_51 e = present check_c0555304d246_51.mode ↔ eligible check_c0555304d246_51 e ∧
      e.confirms check_c0555304d246_51.conduct = .yes ∧ e.refutes check_c0555304d246_51.conduct = .no) ∧
    (review check_c0555304d246_51 e = absent check_c0555304d246_51.mode ↔ eligible check_c0555304d246_51 e ∧
      e.confirms check_c0555304d246_51.conduct = .no ∧ e.refutes check_c0555304d246_51.conduct = .yes) ∧
    (review check_c0555304d246_51 e = .conflict ↔ eligible check_c0555304d246_51 e ∧
      e.confirms check_c0555304d246_51.conduct = .yes ∧ e.refutes check_c0555304d246_51.conduct = .yes) :=
  outcomes check_c0555304d246_51 e
example : tests check_c0555304d246_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第四十五条（节选）　驻园单位不符合公园规划要求的，市、区人民政府应当安排其迁出。
应为事项正反记录核对
-/
def check_7f49e8eb3eca_45 : Rule :=
  ⟨"驻园单位不符合公园规划要求的，市、区人民政府", .duty, "安排其迁出"⟩
theorem rule_7f49e8eb3eca_45 (e : Evidence) :
    (review check_7f49e8eb3eca_45 e = present check_7f49e8eb3eca_45.mode ↔ eligible check_7f49e8eb3eca_45 e ∧
      e.confirms check_7f49e8eb3eca_45.conduct = .yes ∧ e.refutes check_7f49e8eb3eca_45.conduct = .no) ∧
    (review check_7f49e8eb3eca_45 e = absent check_7f49e8eb3eca_45.mode ↔ eligible check_7f49e8eb3eca_45 e ∧
      e.confirms check_7f49e8eb3eca_45.conduct = .no ∧ e.refutes check_7f49e8eb3eca_45.conduct = .yes) ∧
    (review check_7f49e8eb3eca_45 e = .conflict ↔ eligible check_7f49e8eb3eca_45 e ∧
      e.confirms check_7f49e8eb3eca_45.conduct = .yes ∧ e.refutes check_7f49e8eb3eca_45.conduct = .yes) :=
  outcomes check_7f49e8eb3eca_45 e
example : tests check_7f49e8eb3eca_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第三条（节选）　养老服务发展应当坚持政府主导、家庭尽责、社会参与、市场运作、保障基本、适度普惠的原则，构建居家社区机构相协调，医养康养相结合，养老事业和养老产业相协同，全覆盖、多层次、多支撑、多主体的养老服务体系。
应为事项正反记录核对
-/
def check_9082bdd79955_3 : Rule :=
  ⟨"养老服务发展", .duty, "坚持政府主导、家庭尽责、社会参与、市场运作、保障基本、适度普惠的原则，构建居家社区机构相协调，医养康养相结合，养老事业和养老产业相协同，全覆盖、多层次、多支撑、多主体的养老服务体系"⟩
theorem rule_9082bdd79955_3 (e : Evidence) :
    (review check_9082bdd79955_3 e = present check_9082bdd79955_3.mode ↔ eligible check_9082bdd79955_3 e ∧
      e.confirms check_9082bdd79955_3.conduct = .yes ∧ e.refutes check_9082bdd79955_3.conduct = .no) ∧
    (review check_9082bdd79955_3 e = absent check_9082bdd79955_3.mode ↔ eligible check_9082bdd79955_3 e ∧
      e.confirms check_9082bdd79955_3.conduct = .no ∧ e.refutes check_9082bdd79955_3.conduct = .yes) ∧
    (review check_9082bdd79955_3 e = .conflict ↔ eligible check_9082bdd79955_3 e ∧
      e.confirms check_9082bdd79955_3.conduct = .yes ∧ e.refutes check_9082bdd79955_3.conduct = .yes) :=
  outcomes check_9082bdd79955_3 e
example : tests check_9082bdd79955_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第十二条（节选）　居住用地内独立设置的养老服务设施应当先于住宅首期工程或者与其同时申请建设工程规划许可证，并在住宅首期工程预售前先行申请并通过规划条件核实。
应为事项正反记录核对
-/
def check_9082bdd79955_12 : Rule :=
  ⟨"居住用地内独立设置的养老服务设施", .duty, "先于住宅首期工程或者与其同时申请建设工程规划许可证，并在住宅首期工程预售前先行申请并通过规划条件核实"⟩
theorem rule_9082bdd79955_12 (e : Evidence) :
    (review check_9082bdd79955_12 e = present check_9082bdd79955_12.mode ↔ eligible check_9082bdd79955_12 e ∧
      e.confirms check_9082bdd79955_12.conduct = .yes ∧ e.refutes check_9082bdd79955_12.conduct = .no) ∧
    (review check_9082bdd79955_12 e = absent check_9082bdd79955_12.mode ↔ eligible check_9082bdd79955_12 e ∧
      e.confirms check_9082bdd79955_12.conduct = .no ∧ e.refutes check_9082bdd79955_12.conduct = .yes) ∧
    (review check_9082bdd79955_12 e = .conflict ↔ eligible check_9082bdd79955_12 e ∧
      e.confirms check_9082bdd79955_12.conduct = .yes ∧ e.refutes check_9082bdd79955_12.conduct = .yes) :=
  outcomes check_9082bdd79955_12 e
example : tests check_9082bdd79955_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第二十九条（节选）　公办养老机构应当根据老年人照护需求综合评估结果和床位使用情况实行轮候管理制度，将床位资源信息向社会公开，保障符合规定条件的老年人公平入住。
应为事项正反记录核对
-/
def check_9082bdd79955_29 : Rule :=
  ⟨"公办养老机构", .duty, "根据老年人照护需求综合评估结果和床位使用情况实行轮候管理制度，将床位资源信息向社会公开，保障符合规定条件的老年人公平入住"⟩
theorem rule_9082bdd79955_29 (e : Evidence) :
    (review check_9082bdd79955_29 e = present check_9082bdd79955_29.mode ↔ eligible check_9082bdd79955_29 e ∧
      e.confirms check_9082bdd79955_29.conduct = .yes ∧ e.refutes check_9082bdd79955_29.conduct = .no) ∧
    (review check_9082bdd79955_29 e = absent check_9082bdd79955_29.mode ↔ eligible check_9082bdd79955_29 e ∧
      e.confirms check_9082bdd79955_29.conduct = .no ∧ e.refutes check_9082bdd79955_29.conduct = .yes) ∧
    (review check_9082bdd79955_29 e = .conflict ↔ eligible check_9082bdd79955_29 e ∧
      e.confirms check_9082bdd79955_29.conduct = .yes ∧ e.refutes check_9082bdd79955_29.conduct = .yes) :=
  outcomes check_9082bdd79955_29 e
example : tests check_9082bdd79955_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第四十三条（节选）　长期护理保险制度应当将老年人照护需求综合评估结果作为享受长期护理保险待遇的依据。
应为事项正反记录核对
-/
def check_9082bdd79955_43 : Rule :=
  ⟨"长期护理保险制度", .duty, "将老年人照护需求综合评估结果作为享受长期护理保险待遇的依据"⟩
theorem rule_9082bdd79955_43 (e : Evidence) :
    (review check_9082bdd79955_43 e = present check_9082bdd79955_43.mode ↔ eligible check_9082bdd79955_43 e ∧
      e.confirms check_9082bdd79955_43.conduct = .yes ∧ e.refutes check_9082bdd79955_43.conduct = .no) ∧
    (review check_9082bdd79955_43 e = absent check_9082bdd79955_43.mode ↔ eligible check_9082bdd79955_43 e ∧
      e.confirms check_9082bdd79955_43.conduct = .no ∧ e.refutes check_9082bdd79955_43.conduct = .yes) ∧
    (review check_9082bdd79955_43 e = .conflict ↔ eligible check_9082bdd79955_43 e ∧
      e.confirms check_9082bdd79955_43.conduct = .yes ∧ e.refutes check_9082bdd79955_43.conduct = .yes) :=
  outcomes check_9082bdd79955_43 e
example : tests check_9082bdd79955_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第十三条（节选）　市、区人民政府应当将利用或者主要利用本级财政性资金设立的博物馆的运行维护、藏品征集、陈列展览、宣传教育、科学研究、人员培训、文化创意产品开发等所需经费列入本级财政预算。
应为事项正反记录核对
-/
def check_a7d4bffbd845_13 : Rule :=
  ⟨"市、区人民政府", .duty, "将利用或者主要利用本级财政性资金设立的博物馆的运行维护、藏品征集、陈列展览、宣传教育、科学研究、人员培训、文化创意产品开发等所需经费列入本级财政预算"⟩
theorem rule_a7d4bffbd845_13 (e : Evidence) :
    (review check_a7d4bffbd845_13 e = present check_a7d4bffbd845_13.mode ↔ eligible check_a7d4bffbd845_13 e ∧
      e.confirms check_a7d4bffbd845_13.conduct = .yes ∧ e.refutes check_a7d4bffbd845_13.conduct = .no) ∧
    (review check_a7d4bffbd845_13 e = absent check_a7d4bffbd845_13.mode ↔ eligible check_a7d4bffbd845_13 e ∧
      e.confirms check_a7d4bffbd845_13.conduct = .no ∧ e.refutes check_a7d4bffbd845_13.conduct = .yes) ∧
    (review check_a7d4bffbd845_13 e = .conflict ↔ eligible check_a7d4bffbd845_13 e ∧
      e.confirms check_a7d4bffbd845_13.conduct = .yes ∧ e.refutes check_a7d4bffbd845_13.conduct = .yes) :=
  outcomes check_a7d4bffbd845_13 e
example : tests check_a7d4bffbd845_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第二十八条（节选）　规划和自然资源、文化广电旅游、住房城乡建设、工业和信息化、城市管理综合执法、民政、农业农村、林业园林、水务、市场监督管理等部门应当根据各自职责采集、录入、管理和维护历史文化名城保护的相关信息，依托历史文化名城保护信息系统实现信息共享。
应为事项正反记录核对
-/
def check_f9130055c8cc_28 : Rule :=
  ⟨"规划和自然资源、文化广电旅游、住房城乡建设、工业和信息化、城市管理综合执法、民政、农业农村、林业园林、水务、市场监督管理等部门", .duty, "根据各自职责采集、录入、管理和维护历史文化名城保护的相关信息，依托历史文化名城保护信息系统实现信息共享"⟩
theorem rule_f9130055c8cc_28 (e : Evidence) :
    (review check_f9130055c8cc_28 e = present check_f9130055c8cc_28.mode ↔ eligible check_f9130055c8cc_28 e ∧
      e.confirms check_f9130055c8cc_28.conduct = .yes ∧ e.refutes check_f9130055c8cc_28.conduct = .no) ∧
    (review check_f9130055c8cc_28 e = absent check_f9130055c8cc_28.mode ↔ eligible check_f9130055c8cc_28 e ∧
      e.confirms check_f9130055c8cc_28.conduct = .no ∧ e.refutes check_f9130055c8cc_28.conduct = .yes) ∧
    (review check_f9130055c8cc_28 e = .conflict ↔ eligible check_f9130055c8cc_28 e ∧
      e.confirms check_f9130055c8cc_28.conduct = .yes ∧ e.refutes check_f9130055c8cc_28.conduct = .yes) :=
  outcomes check_f9130055c8cc_28 e
example : tests check_f9130055c8cc_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第二十六条（节选）　重点地区城市设计应当对城市形态、公共空间、建筑风貌、文化传承等要素提出管控要求并附图则，纳入详细规划和规划条件，强化对建设工程设计方案的指导约束。
应为事项正反记录核对
-/
def check_394abda6a156_26 : Rule :=
  ⟨"重点地区城市设计", .duty, "对城市形态、公共空间、建筑风貌、文化传承等要素提出管控要求并附图则，纳入详细规划和规划条件，强化对建设工程设计方案的指导约束"⟩
theorem rule_394abda6a156_26 (e : Evidence) :
    (review check_394abda6a156_26 e = present check_394abda6a156_26.mode ↔ eligible check_394abda6a156_26 e ∧
      e.confirms check_394abda6a156_26.conduct = .yes ∧ e.refutes check_394abda6a156_26.conduct = .no) ∧
    (review check_394abda6a156_26 e = absent check_394abda6a156_26.mode ↔ eligible check_394abda6a156_26 e ∧
      e.confirms check_394abda6a156_26.conduct = .no ∧ e.refutes check_394abda6a156_26.conduct = .yes) ∧
    (review check_394abda6a156_26 e = .conflict ↔ eligible check_394abda6a156_26 e ∧
      e.confirms check_394abda6a156_26.conduct = .yes ∧ e.refutes check_394abda6a156_26.conduct = .yes) :=
  outcomes check_394abda6a156_26 e
example : tests check_394abda6a156_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第三十四条（节选）　市、区人民政府应当严格管理围海、填海等严重改变海域自然属性的用海活动。
应为事项正反记录核对
-/
def check_394abda6a156_34 : Rule :=
  ⟨"市、区人民政府", .duty, "严格管理围海、填海等严重改变海域自然属性的用海活动"⟩
theorem rule_394abda6a156_34 (e : Evidence) :
    (review check_394abda6a156_34 e = present check_394abda6a156_34.mode ↔ eligible check_394abda6a156_34 e ∧
      e.confirms check_394abda6a156_34.conduct = .yes ∧ e.refutes check_394abda6a156_34.conduct = .no) ∧
    (review check_394abda6a156_34 e = absent check_394abda6a156_34.mode ↔ eligible check_394abda6a156_34 e ∧
      e.confirms check_394abda6a156_34.conduct = .no ∧ e.refutes check_394abda6a156_34.conduct = .yes) ∧
    (review check_394abda6a156_34 e = .conflict ↔ eligible check_394abda6a156_34 e ∧
      e.confirms check_394abda6a156_34.conduct = .yes ∧ e.refutes check_394abda6a156_34.conduct = .yes) :=
  outcomes check_394abda6a156_34 e
example : tests check_394abda6a156_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第四十三条（节选）　建设用地范围内，建筑物、构筑物因罚没等事由按规定处置后收归国有的，应当与建设用地一并供应给同一主体。
应为事项正反记录核对
-/
def check_394abda6a156_43 : Rule :=
  ⟨"建设用地范围内，建筑物、构筑物因罚没等事由按规定处置后收归国有的，", .duty, "与建设用地一并供应给同一主体"⟩
theorem rule_394abda6a156_43 (e : Evidence) :
    (review check_394abda6a156_43 e = present check_394abda6a156_43.mode ↔ eligible check_394abda6a156_43 e ∧
      e.confirms check_394abda6a156_43.conduct = .yes ∧ e.refutes check_394abda6a156_43.conduct = .no) ∧
    (review check_394abda6a156_43 e = absent check_394abda6a156_43.mode ↔ eligible check_394abda6a156_43 e ∧
      e.confirms check_394abda6a156_43.conduct = .no ∧ e.refutes check_394abda6a156_43.conduct = .yes) ∧
    (review check_394abda6a156_43 e = .conflict ↔ eligible check_394abda6a156_43 e ∧
      e.confirms check_394abda6a156_43.conduct = .yes ∧ e.refutes check_394abda6a156_43.conduct = .yes) :=
  outcomes check_394abda6a156_43 e
example : tests check_394abda6a156_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第六十七条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_c864b564e634_67 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_c864b564e634_67 (e : Evidence) :
    (review check_c864b564e634_67 e = present check_c864b564e634_67.mode ↔ eligible check_c864b564e634_67 e ∧
      e.confirms check_c864b564e634_67.conduct = .yes ∧ e.refutes check_c864b564e634_67.conduct = .no) ∧
    (review check_c864b564e634_67 e = absent check_c864b564e634_67.mode ↔ eligible check_c864b564e634_67 e ∧
      e.confirms check_c864b564e634_67.conduct = .no ∧ e.refutes check_c864b564e634_67.conduct = .yes) ∧
    (review check_c864b564e634_67 e = .conflict ↔ eligible check_c864b564e634_67 e ∧
      e.confirms check_c864b564e634_67.conduct = .yes ∧ e.refutes check_c864b564e634_67.conduct = .yes) :=
  outcomes check_c864b564e634_67 e
example : tests check_c864b564e634_67 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第二十九条（节选）　改造项目范围内涉及不可移动文物、历史建筑、古村落、历史遗迹等具有保护价值的建筑和古树名木等法律、法规规定的保护对象的，应当将相应保护措施和修缮要求一并对外公开。
应为事项正反记录核对
-/
def check_b0f3d1000090_29 : Rule :=
  ⟨"改造项目范围内涉及不可移动文物、历史建筑、古村落、历史遗迹等具有保护价值的建筑和古树名木等法律、法规规定的保护对象的，", .duty, "将相应保护措施和修缮要求一并对外公开"⟩
theorem rule_b0f3d1000090_29 (e : Evidence) :
    (review check_b0f3d1000090_29 e = present check_b0f3d1000090_29.mode ↔ eligible check_b0f3d1000090_29 e ∧
      e.confirms check_b0f3d1000090_29.conduct = .yes ∧ e.refutes check_b0f3d1000090_29.conduct = .no) ∧
    (review check_b0f3d1000090_29 e = absent check_b0f3d1000090_29.mode ↔ eligible check_b0f3d1000090_29 e ∧
      e.confirms check_b0f3d1000090_29.conduct = .no ∧ e.refutes check_b0f3d1000090_29.conduct = .yes) ∧
    (review check_b0f3d1000090_29 e = .conflict ↔ eligible check_b0f3d1000090_29 e ∧
      e.confirms check_b0f3d1000090_29.conduct = .yes ∧ e.refutes check_b0f3d1000090_29.conduct = .yes) :=
  outcomes check_b0f3d1000090_29 e
example : tests check_b0f3d1000090_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第三十一条（节选）　个人可以将自有产权的房屋委托专业住房租赁机构作为保障性租赁住房进行整体运营。
可选事项正反记录核对
-/
def check_b0f3d1000090_31 : Rule :=
  ⟨"个人", .choice, "将自有产权的房屋委托专业住房租赁机构作为保障性租赁住房进行整体运营"⟩
theorem rule_b0f3d1000090_31 (e : Evidence) :
    (review check_b0f3d1000090_31 e = present check_b0f3d1000090_31.mode ↔ eligible check_b0f3d1000090_31 e ∧
      e.confirms check_b0f3d1000090_31.conduct = .yes ∧ e.refutes check_b0f3d1000090_31.conduct = .no) ∧
    (review check_b0f3d1000090_31 e = absent check_b0f3d1000090_31.mode ↔ eligible check_b0f3d1000090_31 e ∧
      e.confirms check_b0f3d1000090_31.conduct = .no ∧ e.refutes check_b0f3d1000090_31.conduct = .yes) ∧
    (review check_b0f3d1000090_31 e = .conflict ↔ eligible check_b0f3d1000090_31 e ∧
      e.confirms check_b0f3d1000090_31.conduct = .yes ∧ e.refutes check_b0f3d1000090_31.conduct = .yes) :=
  outcomes check_b0f3d1000090_31 e
example : tests check_b0f3d1000090_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第三十一条（节选）　城市管理综合执法机关和相关行政机关应当建立健全信息共享机制，互相通报有关行政管理信息。
应为事项正反记录核对
-/
def check_cc21165aaf13_31 : Rule :=
  ⟨"城市管理综合执法机关和相关行政机关", .duty, "建立健全信息共享机制，互相通报有关行政管理信息"⟩
theorem rule_cc21165aaf13_31 (e : Evidence) :
    (review check_cc21165aaf13_31 e = present check_cc21165aaf13_31.mode ↔ eligible check_cc21165aaf13_31 e ∧
      e.confirms check_cc21165aaf13_31.conduct = .yes ∧ e.refutes check_cc21165aaf13_31.conduct = .no) ∧
    (review check_cc21165aaf13_31 e = absent check_cc21165aaf13_31.mode ↔ eligible check_cc21165aaf13_31 e ∧
      e.confirms check_cc21165aaf13_31.conduct = .no ∧ e.refutes check_cc21165aaf13_31.conduct = .yes) ∧
    (review check_cc21165aaf13_31 e = .conflict ↔ eligible check_cc21165aaf13_31 e ∧
      e.confirms check_cc21165aaf13_31.conduct = .yes ∧ e.refutes check_cc21165aaf13_31.conduct = .yes) :=
  outcomes check_cc21165aaf13_31 e
example : tests check_cc21165aaf13_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第十六条（节选）　因见义勇为完全丧失劳动能力的，应当给予办理退休，享受退休待遇，或者参照工伤有关规定发给补助金。
应为事项正反记录核对
-/
def check_c3c0c3cf606d_16 : Rule :=
  ⟨"因见义勇为完全丧失劳动能力的，", .duty, "给予办理退休，享受退休待遇，或者参照工伤有关规定发给补助金"⟩
theorem rule_c3c0c3cf606d_16 (e : Evidence) :
    (review check_c3c0c3cf606d_16 e = present check_c3c0c3cf606d_16.mode ↔ eligible check_c3c0c3cf606d_16 e ∧
      e.confirms check_c3c0c3cf606d_16.conduct = .yes ∧ e.refutes check_c3c0c3cf606d_16.conduct = .no) ∧
    (review check_c3c0c3cf606d_16 e = absent check_c3c0c3cf606d_16.mode ↔ eligible check_c3c0c3cf606d_16 e ∧
      e.confirms check_c3c0c3cf606d_16.conduct = .no ∧ e.refutes check_c3c0c3cf606d_16.conduct = .yes) ∧
    (review check_c3c0c3cf606d_16 e = .conflict ↔ eligible check_c3c0c3cf606d_16 e ∧
      e.confirms check_c3c0c3cf606d_16.conduct = .yes ∧ e.refutes check_c3c0c3cf606d_16.conduct = .yes) :=
  outcomes check_c3c0c3cf606d_16 e
example : tests check_c3c0c3cf606d_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第十条（节选）　各级各类学校以及其他教育机构应当进行男女平等教育，并且根据女性儿童、青少年的特点，开展生理健康、心理健康和安全的教育活动，配置与其身心健康发展相适应的教学、生活等设施。
应为事项正反记录核对
-/
def check_9b8b8c0ce158_10 : Rule :=
  ⟨"各级各类学校以及其他教育机构", .duty, "进行男女平等教育，并且根据女性儿童、青少年的特点，开展生理健康、心理健康和安全的教育活动，配置与其身心健康发展相适应的教学、生活等设施"⟩
theorem rule_9b8b8c0ce158_10 (e : Evidence) :
    (review check_9b8b8c0ce158_10 e = present check_9b8b8c0ce158_10.mode ↔ eligible check_9b8b8c0ce158_10 e ∧
      e.confirms check_9b8b8c0ce158_10.conduct = .yes ∧ e.refutes check_9b8b8c0ce158_10.conduct = .no) ∧
    (review check_9b8b8c0ce158_10 e = absent check_9b8b8c0ce158_10.mode ↔ eligible check_9b8b8c0ce158_10 e ∧
      e.confirms check_9b8b8c0ce158_10.conduct = .no ∧ e.refutes check_9b8b8c0ce158_10.conduct = .yes) ∧
    (review check_9b8b8c0ce158_10 e = .conflict ↔ eligible check_9b8b8c0ce158_10 e ∧
      e.confirms check_9b8b8c0ce158_10.conduct = .yes ∧ e.refutes check_9b8b8c0ce158_10.conduct = .yes) :=
  outcomes check_9b8b8c0ce158_10 e
example : tests check_9b8b8c0ce158_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第十五条（节选）　用人单位应当依法参加生育保险，及时足额缴纳生育保险费。
应为事项正反记录核对
-/
def check_9b8b8c0ce158_15 : Rule :=
  ⟨"用人单位", .duty, "依法参加生育保险，及时足额缴纳生育保险费"⟩
theorem rule_9b8b8c0ce158_15 (e : Evidence) :
    (review check_9b8b8c0ce158_15 e = present check_9b8b8c0ce158_15.mode ↔ eligible check_9b8b8c0ce158_15 e ∧
      e.confirms check_9b8b8c0ce158_15.conduct = .yes ∧ e.refutes check_9b8b8c0ce158_15.conduct = .no) ∧
    (review check_9b8b8c0ce158_15 e = absent check_9b8b8c0ce158_15.mode ↔ eligible check_9b8b8c0ce158_15 e ∧
      e.confirms check_9b8b8c0ce158_15.conduct = .no ∧ e.refutes check_9b8b8c0ce158_15.conduct = .yes) ∧
    (review check_9b8b8c0ce158_15 e = .conflict ↔ eligible check_9b8b8c0ce158_15 e ∧
      e.confirms check_9b8b8c0ce158_15.conduct = .yes ∧ e.refutes check_9b8b8c0ce158_15.conduct = .yes) :=
  outcomes check_9b8b8c0ce158_15 e
example : tests check_9b8b8c0ce158_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第十七条（节选）　农村集体经济组织应当自成员大会表决通过其章程起十五日内，将章程报所在地的镇人民政府或者街道办事处备案。
应为事项正反记录核对
-/
def check_9b8b8c0ce158_17 : Rule :=
  ⟨"农村集体经济组织", .duty, "自成员大会表决通过其章程起十五日内，将章程报所在地的镇人民政府或者街道办事处备案"⟩
theorem rule_9b8b8c0ce158_17 (e : Evidence) :
    (review check_9b8b8c0ce158_17 e = present check_9b8b8c0ce158_17.mode ↔ eligible check_9b8b8c0ce158_17 e ∧
      e.confirms check_9b8b8c0ce158_17.conduct = .yes ∧ e.refutes check_9b8b8c0ce158_17.conduct = .no) ∧
    (review check_9b8b8c0ce158_17 e = absent check_9b8b8c0ce158_17.mode ↔ eligible check_9b8b8c0ce158_17 e ∧
      e.confirms check_9b8b8c0ce158_17.conduct = .no ∧ e.refutes check_9b8b8c0ce158_17.conduct = .yes) ∧
    (review check_9b8b8c0ce158_17 e = .conflict ↔ eligible check_9b8b8c0ce158_17 e ∧
      e.confirms check_9b8b8c0ce158_17.conduct = .yes ∧ e.refutes check_9b8b8c0ce158_17.conduct = .yes) :=
  outcomes check_9b8b8c0ce158_17 e
example : tests check_9b8b8c0ce158_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第四十五条（节选）　单位和个人应当减少使用或者按照规定不使用一次性消费用品，优先采购可重复使用和再利用产品。
应为事项正反记录核对
-/
def check_96bfb17d468d_45 : Rule :=
  ⟨"单位和个人", .duty, "减少使用或者按照规定不使用一次性消费用品，优先采购可重复使用和再利用产品"⟩
theorem rule_96bfb17d468d_45 (e : Evidence) :
    (review check_96bfb17d468d_45 e = present check_96bfb17d468d_45.mode ↔ eligible check_96bfb17d468d_45 e ∧
      e.confirms check_96bfb17d468d_45.conduct = .yes ∧ e.refutes check_96bfb17d468d_45.conduct = .no) ∧
    (review check_96bfb17d468d_45 e = absent check_96bfb17d468d_45.mode ↔ eligible check_96bfb17d468d_45 e ∧
      e.confirms check_96bfb17d468d_45.conduct = .no ∧ e.refutes check_96bfb17d468d_45.conduct = .yes) ∧
    (review check_96bfb17d468d_45 e = .conflict ↔ eligible check_96bfb17d468d_45 e ∧
      e.confirms check_96bfb17d468d_45.conduct = .yes ∧ e.refutes check_96bfb17d468d_45.conduct = .yes) :=
  outcomes check_96bfb17d468d_45 e
example : tests check_96bfb17d468d_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第七条（节选）　排放建筑废弃物的单位或者个人，应当依法向区城市管理综合执法部门申请办理排放的建筑废弃物处置证。
应为事项正反记录核对
-/
def check_a50098e4f01b_7 : Rule :=
  ⟨"排放建筑废弃物的单位或者个人，", .duty, "依法向区城市管理综合执法部门申请办理排放的建筑废弃物处置证"⟩
theorem rule_a50098e4f01b_7 (e : Evidence) :
    (review check_a50098e4f01b_7 e = present check_a50098e4f01b_7.mode ↔ eligible check_a50098e4f01b_7 e ∧
      e.confirms check_a50098e4f01b_7.conduct = .yes ∧ e.refutes check_a50098e4f01b_7.conduct = .no) ∧
    (review check_a50098e4f01b_7 e = absent check_a50098e4f01b_7.mode ↔ eligible check_a50098e4f01b_7 e ∧
      e.confirms check_a50098e4f01b_7.conduct = .no ∧ e.refutes check_a50098e4f01b_7.conduct = .yes) ∧
    (review check_a50098e4f01b_7 e = .conflict ↔ eligible check_a50098e4f01b_7 e ∧
      e.confirms check_a50098e4f01b_7.conduct = .yes ∧ e.refutes check_a50098e4f01b_7.conduct = .yes) :=
  outcomes check_a50098e4f01b_7 e
example : tests check_a50098e4f01b_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第十三条（节选）　办理建筑废弃物处置证的工程，施工单位应当编制建筑废弃物处理方案，并在开工前报工程所在地的区城市管理综合执法部门备案。
应为事项正反记录核对
-/
def check_a50098e4f01b_13 : Rule :=
  ⟨"办理建筑废弃物处置证的工程，施工单位", .duty, "编制建筑废弃物处理方案，并在开工前报工程所在地的区城市管理综合执法部门备案"⟩
theorem rule_a50098e4f01b_13 (e : Evidence) :
    (review check_a50098e4f01b_13 e = present check_a50098e4f01b_13.mode ↔ eligible check_a50098e4f01b_13 e ∧
      e.confirms check_a50098e4f01b_13.conduct = .yes ∧ e.refutes check_a50098e4f01b_13.conduct = .no) ∧
    (review check_a50098e4f01b_13 e = absent check_a50098e4f01b_13.mode ↔ eligible check_a50098e4f01b_13 e ∧
      e.confirms check_a50098e4f01b_13.conduct = .no ∧ e.refutes check_a50098e4f01b_13.conduct = .yes) ∧
    (review check_a50098e4f01b_13 e = .conflict ↔ eligible check_a50098e4f01b_13 e ∧
      e.confirms check_a50098e4f01b_13.conduct = .yes ∧ e.refutes check_a50098e4f01b_13.conduct = .yes) :=
  outcomes check_a50098e4f01b_13 e
example : tests check_a50098e4f01b_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第三十五条（节选）　邮政管理、生态环境、科技等部门应当制定和完善相关政策，推动快递企业与科研机构、高等院校加强合作，研发、生产和推广绿色快递相关材料和产品，增加绿色产品有效供给。
应为事项正反记录核对
-/
def check_66dcc5a3f5d9_35 : Rule :=
  ⟨"邮政管理、生态环境、科技等部门", .duty, "制定和完善相关政策，推动快递企业与科研机构、高等院校加强合作，研发、生产和推广绿色快递相关材料和产品，增加绿色产品有效供给"⟩
theorem rule_66dcc5a3f5d9_35 (e : Evidence) :
    (review check_66dcc5a3f5d9_35 e = present check_66dcc5a3f5d9_35.mode ↔ eligible check_66dcc5a3f5d9_35 e ∧
      e.confirms check_66dcc5a3f5d9_35.conduct = .yes ∧ e.refutes check_66dcc5a3f5d9_35.conduct = .no) ∧
    (review check_66dcc5a3f5d9_35 e = absent check_66dcc5a3f5d9_35.mode ↔ eligible check_66dcc5a3f5d9_35 e ∧
      e.confirms check_66dcc5a3f5d9_35.conduct = .no ∧ e.refutes check_66dcc5a3f5d9_35.conduct = .yes) ∧
    (review check_66dcc5a3f5d9_35 e = .conflict ↔ eligible check_66dcc5a3f5d9_35 e ∧
      e.confirms check_66dcc5a3f5d9_35.conduct = .yes ∧ e.refutes check_66dcc5a3f5d9_35.conduct = .yes) :=
  outcomes check_66dcc5a3f5d9_35 e
example : tests check_66dcc5a3f5d9_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第三十八条（节选）　供电、供水、供气等相关企业应当给予必要的协助。
应为事项正反记录核对
-/
def check_f9097eda5949_38 : Rule :=
  ⟨"供电、供水、供气等相关企业", .duty, "给予必要的协助"⟩
theorem rule_f9097eda5949_38 (e : Evidence) :
    (review check_f9097eda5949_38 e = present check_f9097eda5949_38.mode ↔ eligible check_f9097eda5949_38 e ∧
      e.confirms check_f9097eda5949_38.conduct = .yes ∧ e.refutes check_f9097eda5949_38.conduct = .no) ∧
    (review check_f9097eda5949_38 e = absent check_f9097eda5949_38.mode ↔ eligible check_f9097eda5949_38 e ∧
      e.confirms check_f9097eda5949_38.conduct = .no ∧ e.refutes check_f9097eda5949_38.conduct = .yes) ∧
    (review check_f9097eda5949_38 e = .conflict ↔ eligible check_f9097eda5949_38 e ∧
      e.confirms check_f9097eda5949_38.conduct = .yes ∧ e.refutes check_f9097eda5949_38.conduct = .yes) :=
  outcomes check_f9097eda5949_38 e
example : tests check_f9097eda5949_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70
原文节选
第九条（节选）　提供政务服务的相关单位应当通过全市一体化在线政务服务平台，全流程办理办事指南规范要求的政务服务事项。
应为事项正反记录核对
-/
def check_8965c6c24b5d_9 : Rule :=
  ⟨"提供政务服务的相关单位", .duty, "通过全市一体化在线政务服务平台，全流程办理办事指南规范要求的政务服务事项"⟩
theorem rule_8965c6c24b5d_9 (e : Evidence) :
    (review check_8965c6c24b5d_9 e = present check_8965c6c24b5d_9.mode ↔ eligible check_8965c6c24b5d_9 e ∧
      e.confirms check_8965c6c24b5d_9.conduct = .yes ∧ e.refutes check_8965c6c24b5d_9.conduct = .no) ∧
    (review check_8965c6c24b5d_9 e = absent check_8965c6c24b5d_9.mode ↔ eligible check_8965c6c24b5d_9 e ∧
      e.confirms check_8965c6c24b5d_9.conduct = .no ∧ e.refutes check_8965c6c24b5d_9.conduct = .yes) ∧
    (review check_8965c6c24b5d_9 e = .conflict ↔ eligible check_8965c6c24b5d_9 e ∧
      e.confirms check_8965c6c24b5d_9.conduct = .yes ∧ e.refutes check_8965c6c24b5d_9.conduct = .yes) :=
  outcomes check_8965c6c24b5d_9 e
example : tests check_8965c6c24b5d_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第八条（节选）　市、区人民政府应当根据教育发展的实际需要，在年度预算安排中对教育经费予以重点保障。
应为事项正反记录核对
-/
def check_82e2f0530a7e_8 : Rule :=
  ⟨"市、区人民政府", .duty, "根据教育发展的实际需要，在年度预算安排中对教育经费予以重点保障"⟩
theorem rule_82e2f0530a7e_8 (e : Evidence) :
    (review check_82e2f0530a7e_8 e = present check_82e2f0530a7e_8.mode ↔ eligible check_82e2f0530a7e_8 e ∧
      e.confirms check_82e2f0530a7e_8.conduct = .yes ∧ e.refutes check_82e2f0530a7e_8.conduct = .no) ∧
    (review check_82e2f0530a7e_8 e = absent check_82e2f0530a7e_8.mode ↔ eligible check_82e2f0530a7e_8 e ∧
      e.confirms check_82e2f0530a7e_8.conduct = .no ∧ e.refutes check_82e2f0530a7e_8.conduct = .yes) ∧
    (review check_82e2f0530a7e_8 e = .conflict ↔ eligible check_82e2f0530a7e_8 e ∧
      e.confirms check_82e2f0530a7e_8.conduct = .yes ∧ e.refutes check_82e2f0530a7e_8.conduct = .yes) :=
  outcomes check_82e2f0530a7e_8 e
example : tests check_82e2f0530a7e_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第十三条（节选）　社会力量举办的学校和其他教育机构的办学经费由举办者负责筹措，各级人民政府可以在校舍建设、教学设备购置等方面给予适当支持。
可选事项正反记录核对
-/
def check_82e2f0530a7e_13 : Rule :=
  ⟨"社会力量举办的学校和其他教育机构的办学经费由举办者负责筹措，各级人民政府", .choice, "在校舍建设、教学设备购置等方面给予适当支持"⟩
theorem rule_82e2f0530a7e_13 (e : Evidence) :
    (review check_82e2f0530a7e_13 e = present check_82e2f0530a7e_13.mode ↔ eligible check_82e2f0530a7e_13 e ∧
      e.confirms check_82e2f0530a7e_13.conduct = .yes ∧ e.refutes check_82e2f0530a7e_13.conduct = .no) ∧
    (review check_82e2f0530a7e_13 e = absent check_82e2f0530a7e_13.mode ↔ eligible check_82e2f0530a7e_13 e ∧
      e.confirms check_82e2f0530a7e_13.conduct = .no ∧ e.refutes check_82e2f0530a7e_13.conduct = .yes) ∧
    (review check_82e2f0530a7e_13 e = .conflict ↔ eligible check_82e2f0530a7e_13 e ∧
      e.confirms check_82e2f0530a7e_13.conduct = .yes ∧ e.refutes check_82e2f0530a7e_13.conduct = .yes) :=
  outcomes check_82e2f0530a7e_13 e
example : tests check_82e2f0530a7e_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第八十六条（节选）　市、区人民政府及有关部门应当对数字经济领域的新产业、新业态、新模式等创新活动在法律法规允许的范围内实行包容审慎监管。
应为事项正反记录核对
-/
def check_7fd2a85a6232_86 : Rule :=
  ⟨"市、区人民政府及有关部门", .duty, "对数字经济领域的新产业、新业态、新模式等创新活动在法律法规允许的范围内实行包容审慎监管"⟩
theorem rule_7fd2a85a6232_86 (e : Evidence) :
    (review check_7fd2a85a6232_86 e = present check_7fd2a85a6232_86.mode ↔ eligible check_7fd2a85a6232_86 e ∧
      e.confirms check_7fd2a85a6232_86.conduct = .yes ∧ e.refutes check_7fd2a85a6232_86.conduct = .no) ∧
    (review check_7fd2a85a6232_86 e = absent check_7fd2a85a6232_86.mode ↔ eligible check_7fd2a85a6232_86 e ∧
      e.confirms check_7fd2a85a6232_86.conduct = .no ∧ e.refutes check_7fd2a85a6232_86.conduct = .yes) ∧
    (review check_7fd2a85a6232_86 e = .conflict ↔ eligible check_7fd2a85a6232_86 e ∧
      e.confirms check_7fd2a85a6232_86.conduct = .yes ∧ e.refutes check_7fd2a85a6232_86.conduct = .yes) :=
  outcomes check_7fd2a85a6232_86 e
example : tests check_7fd2a85a6232_86 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第十九条（节选）　公共数据产品和服务应当通过数据交易场所进行交易。
应为事项正反记录核对
-/
def check_97846c2bffa8_19 : Rule :=
  ⟨"公共数据产品和服务", .duty, "通过数据交易场所进行交易"⟩
theorem rule_97846c2bffa8_19 (e : Evidence) :
    (review check_97846c2bffa8_19 e = present check_97846c2bffa8_19.mode ↔ eligible check_97846c2bffa8_19 e ∧
      e.confirms check_97846c2bffa8_19.conduct = .yes ∧ e.refutes check_97846c2bffa8_19.conduct = .no) ∧
    (review check_97846c2bffa8_19 e = absent check_97846c2bffa8_19.mode ↔ eligible check_97846c2bffa8_19 e ∧
      e.confirms check_97846c2bffa8_19.conduct = .no ∧ e.refutes check_97846c2bffa8_19.conduct = .yes) ∧
    (review check_97846c2bffa8_19 e = .conflict ↔ eligible check_97846c2bffa8_19 e ∧
      e.confirms check_97846c2bffa8_19.conduct = .yes ∧ e.refutes check_97846c2bffa8_19.conduct = .yes) :=
  outcomes check_97846c2bffa8_19 e
example : tests check_97846c2bffa8_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第四十八条（节选）　父母或者其他监护人应当合理安排未成年人的课外学习和休息娱乐时间，配合并监督学校减轻未成年人的课业负担，保障未成年人应有的休息、娱乐权利，促进其健康成长。
应为事项正反记录核对
-/
def check_d166b0c88325_48 : Rule :=
  ⟨"父母或者其他监护人", .duty, "合理安排未成年人的课外学习和休息娱乐时间，配合并监督学校减轻未成年人的课业负担，保障未成年人应有的休息、娱乐权利，促进其健康成长"⟩
theorem rule_d166b0c88325_48 (e : Evidence) :
    (review check_d166b0c88325_48 e = present check_d166b0c88325_48.mode ↔ eligible check_d166b0c88325_48 e ∧
      e.confirms check_d166b0c88325_48.conduct = .yes ∧ e.refutes check_d166b0c88325_48.conduct = .no) ∧
    (review check_d166b0c88325_48 e = absent check_d166b0c88325_48.mode ↔ eligible check_d166b0c88325_48 e ∧
      e.confirms check_d166b0c88325_48.conduct = .no ∧ e.refutes check_d166b0c88325_48.conduct = .yes) ∧
    (review check_d166b0c88325_48 e = .conflict ↔ eligible check_d166b0c88325_48 e ∧
      e.confirms check_d166b0c88325_48.conduct = .yes ∧ e.refutes check_d166b0c88325_48.conduct = .yes) :=
  outcomes check_d166b0c88325_48 e
example : tests check_d166b0c88325_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第四条（节选）　市、区人民政府负责残疾人工作的机构应当组织、协调、指导、督促同级人民政府有关行政管理部门做好残疾人权益保障工作。
应为事项正反记录核对
-/
def check_44d37c6babfb_4 : Rule :=
  ⟨"市、区人民政府负责残疾人工作的机构", .duty, "组织、协调、指导、督促同级人民政府有关行政管理部门做好残疾人权益保障工作"⟩
theorem rule_44d37c6babfb_4 (e : Evidence) :
    (review check_44d37c6babfb_4 e = present check_44d37c6babfb_4.mode ↔ eligible check_44d37c6babfb_4 e ∧
      e.confirms check_44d37c6babfb_4.conduct = .yes ∧ e.refutes check_44d37c6babfb_4.conduct = .no) ∧
    (review check_44d37c6babfb_4 e = absent check_44d37c6babfb_4.mode ↔ eligible check_44d37c6babfb_4 e ∧
      e.confirms check_44d37c6babfb_4.conduct = .no ∧ e.refutes check_44d37c6babfb_4.conduct = .yes) ∧
    (review check_44d37c6babfb_4 e = .conflict ↔ eligible check_44d37c6babfb_4 e ∧
      e.confirms check_44d37c6babfb_4.conduct = .yes ∧ e.refutes check_44d37c6babfb_4.conduct = .yes) :=
  outcomes check_44d37c6babfb_4 e
example : tests check_44d37c6babfb_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第二十九条（节选）　流溪河流域内公共污水管网未覆盖的工矿企业、工业园区、居住小区、旅游宾馆、餐饮企业应当自行建设配套的污水处理设施，或者自建污水管网接驳公共污水管网，确保其排放的污水符合污染物排放标准和所在水功能区划和水环境功能区划的水质要求。
应为事项正反记录核对
-/
def check_d74ff28c1361_29 : Rule :=
  ⟨"流溪河流域内公共污水管网未覆盖的工矿企业、工业园区、居住小区、旅游宾馆、餐饮企业", .duty, "自行建设配套的污水处理设施，或者自建污水管网接驳公共污水管网，确保其排放的污水符合污染物排放标准和所在水功能区划和水环境功能区划的水质要求"⟩
theorem rule_d74ff28c1361_29 (e : Evidence) :
    (review check_d74ff28c1361_29 e = present check_d74ff28c1361_29.mode ↔ eligible check_d74ff28c1361_29 e ∧
      e.confirms check_d74ff28c1361_29.conduct = .yes ∧ e.refutes check_d74ff28c1361_29.conduct = .no) ∧
    (review check_d74ff28c1361_29 e = absent check_d74ff28c1361_29.mode ↔ eligible check_d74ff28c1361_29 e ∧
      e.confirms check_d74ff28c1361_29.conduct = .no ∧ e.refutes check_d74ff28c1361_29.conduct = .yes) ∧
    (review check_d74ff28c1361_29 e = .conflict ↔ eligible check_d74ff28c1361_29 e ∧
      e.confirms check_d74ff28c1361_29.conduct = .yes ∧ e.refutes check_d74ff28c1361_29.conduct = .yes) :=
  outcomes check_d74ff28c1361_29 e
example : tests check_d74ff28c1361_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第四十七条（节选）　对流溪河流域内取水总量已达到控制指标的行政区域，水务行政主管部门不得审批该区域取水许可申请。
禁止事项正反记录核对
-/
def check_d74ff28c1361_47 : Rule :=
  ⟨"对流溪河流域内取水总量已达到控制指标的行政区域，水务行政主管部门", .ban, "审批该区域取水许可申请"⟩
theorem rule_d74ff28c1361_47 (e : Evidence) :
    (review check_d74ff28c1361_47 e = present check_d74ff28c1361_47.mode ↔ eligible check_d74ff28c1361_47 e ∧
      e.confirms check_d74ff28c1361_47.conduct = .yes ∧ e.refutes check_d74ff28c1361_47.conduct = .no) ∧
    (review check_d74ff28c1361_47 e = absent check_d74ff28c1361_47.mode ↔ eligible check_d74ff28c1361_47 e ∧
      e.confirms check_d74ff28c1361_47.conduct = .no ∧ e.refutes check_d74ff28c1361_47.conduct = .yes) ∧
    (review check_d74ff28c1361_47 e = .conflict ↔ eligible check_d74ff28c1361_47 e ∧
      e.confirms check_d74ff28c1361_47.conduct = .yes ∧ e.refutes check_d74ff28c1361_47.conduct = .yes) :=
  outcomes check_d74ff28c1361_47 e
example : tests check_d74ff28c1361_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第九十六条（节选）　任何单位和个人不得挪用、侵占共有资金。
禁止事项正反记录核对
-/
def check_0297df22a88d_96 : Rule :=
  ⟨"任何单位和个人", .ban, "挪用、侵占共有资金"⟩
theorem rule_0297df22a88d_96 (e : Evidence) :
    (review check_0297df22a88d_96 e = present check_0297df22a88d_96.mode ↔ eligible check_0297df22a88d_96 e ∧
      e.confirms check_0297df22a88d_96.conduct = .yes ∧ e.refutes check_0297df22a88d_96.conduct = .no) ∧
    (review check_0297df22a88d_96 e = absent check_0297df22a88d_96.mode ↔ eligible check_0297df22a88d_96 e ∧
      e.confirms check_0297df22a88d_96.conduct = .no ∧ e.refutes check_0297df22a88d_96.conduct = .yes) ∧
    (review check_0297df22a88d_96 e = .conflict ↔ eligible check_0297df22a88d_96 e ∧
      e.confirms check_0297df22a88d_96.conduct = .yes ∧ e.refutes check_0297df22a88d_96.conduct = .yes) :=
  outcomes check_0297df22a88d_96 e
example : tests check_0297df22a88d_96 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第三十三条（节选）　城市管理行政主管部门应当通过公开招标等市场竞争方式选择具备特许经营条件的餐饮垃圾、废弃食用油脂分类收运、处置单位。
应为事项正反记录核对
-/
def check_b0306e9adc9d_33 : Rule :=
  ⟨"城市管理行政主管部门", .duty, "通过公开招标等市场竞争方式选择具备特许经营条件的餐饮垃圾、废弃食用油脂分类收运、处置单位"⟩
theorem rule_b0306e9adc9d_33 (e : Evidence) :
    (review check_b0306e9adc9d_33 e = present check_b0306e9adc9d_33.mode ↔ eligible check_b0306e9adc9d_33 e ∧
      e.confirms check_b0306e9adc9d_33.conduct = .yes ∧ e.refutes check_b0306e9adc9d_33.conduct = .no) ∧
    (review check_b0306e9adc9d_33 e = absent check_b0306e9adc9d_33.mode ↔ eligible check_b0306e9adc9d_33 e ∧
      e.confirms check_b0306e9adc9d_33.conduct = .no ∧ e.refutes check_b0306e9adc9d_33.conduct = .yes) ∧
    (review check_b0306e9adc9d_33 e = .conflict ↔ eligible check_b0306e9adc9d_33 e ∧
      e.confirms check_b0306e9adc9d_33.conduct = .yes ∧ e.refutes check_b0306e9adc9d_33.conduct = .yes) :=
  outcomes check_b0306e9adc9d_33 e
example : tests check_b0306e9adc9d_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第三十四条（节选）　城市管理行政主管部门应当与取得特许经营权的餐饮垃圾、废弃食用油脂收运、处置单位签订服务合同，约定餐饮垃圾、废弃食用油脂收运、处置的服务范围、标准、期限、价格以及市场退出机制、违约责任等内容。
应为事项正反记录核对
-/
def check_b0306e9adc9d_34 : Rule :=
  ⟨"城市管理行政主管部门", .duty, "与取得特许经营权的餐饮垃圾、废弃食用油脂收运、处置单位签订服务合同，约定餐饮垃圾、废弃食用油脂收运、处置的服务范围、标准、期限、价格以及市场退出机制、违约责任等内容"⟩
theorem rule_b0306e9adc9d_34 (e : Evidence) :
    (review check_b0306e9adc9d_34 e = present check_b0306e9adc9d_34.mode ↔ eligible check_b0306e9adc9d_34 e ∧
      e.confirms check_b0306e9adc9d_34.conduct = .yes ∧ e.refutes check_b0306e9adc9d_34.conduct = .no) ∧
    (review check_b0306e9adc9d_34 e = absent check_b0306e9adc9d_34.mode ↔ eligible check_b0306e9adc9d_34 e ∧
      e.confirms check_b0306e9adc9d_34.conduct = .no ∧ e.refutes check_b0306e9adc9d_34.conduct = .yes) ∧
    (review check_b0306e9adc9d_34 e = .conflict ↔ eligible check_b0306e9adc9d_34 e ∧
      e.confirms check_b0306e9adc9d_34.conduct = .yes ∧ e.refutes check_b0306e9adc9d_34.conduct = .yes) :=
  outcomes check_b0306e9adc9d_34 e
example : tests check_b0306e9adc9d_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第十九条（节选）　在职职工应当按规定参保缴费至法定退休年龄。
应为事项正反记录核对
-/
def check_c44b958f285e_19 : Rule :=
  ⟨"在职职工", .duty, "按规定参保缴费至法定退休年龄"⟩
theorem rule_c44b958f285e_19 (e : Evidence) :
    (review check_c44b958f285e_19 e = present check_c44b958f285e_19.mode ↔ eligible check_c44b958f285e_19 e ∧
      e.confirms check_c44b958f285e_19.conduct = .yes ∧ e.refutes check_c44b958f285e_19.conduct = .no) ∧
    (review check_c44b958f285e_19 e = absent check_c44b958f285e_19.mode ↔ eligible check_c44b958f285e_19 e ∧
      e.confirms check_c44b958f285e_19.conduct = .no ∧ e.refutes check_c44b958f285e_19.conduct = .yes) ∧
    (review check_c44b958f285e_19 e = .conflict ↔ eligible check_c44b958f285e_19 e ∧
      e.confirms check_c44b958f285e_19.conduct = .yes ∧ e.refutes check_c44b958f285e_19.conduct = .yes) :=
  outcomes check_c44b958f285e_19 e
example : tests check_c44b958f285e_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第四十一条（节选）　市、区民政部门应当综合运用年度报告、项目评估、等级评估、绩效评价、信息公开、信用建设、专项执法等手段，加强对社会工作服务机构履行章程、开展服务、使用资金、档案管理等情况的监督管理。
应为事项正反记录核对
-/
def check_6b7cfa451e48_41 : Rule :=
  ⟨"市、区民政部门", .duty, "综合运用年度报告、项目评估、等级评估、绩效评价、信息公开、信用建设、专项执法等手段，加强对社会工作服务机构履行章程、开展服务、使用资金、档案管理等情况的监督管理"⟩
theorem rule_6b7cfa451e48_41 (e : Evidence) :
    (review check_6b7cfa451e48_41 e = present check_6b7cfa451e48_41.mode ↔ eligible check_6b7cfa451e48_41 e ∧
      e.confirms check_6b7cfa451e48_41.conduct = .yes ∧ e.refutes check_6b7cfa451e48_41.conduct = .no) ∧
    (review check_6b7cfa451e48_41 e = absent check_6b7cfa451e48_41.mode ↔ eligible check_6b7cfa451e48_41 e ∧
      e.confirms check_6b7cfa451e48_41.conduct = .no ∧ e.refutes check_6b7cfa451e48_41.conduct = .yes) ∧
    (review check_6b7cfa451e48_41 e = .conflict ↔ eligible check_6b7cfa451e48_41 e ∧
      e.confirms check_6b7cfa451e48_41.conduct = .yes ∧ e.refutes check_6b7cfa451e48_41.conduct = .yes) :=
  outcomes check_6b7cfa451e48_41 e
example : tests check_6b7cfa451e48_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第五十一条（节选）　高等学校、科研机构等事业单位应当通过协议定价、在技术交易市场挂牌交易、拍卖等方式确定科技成果的价格。
应为事项正反记录核对
-/
def check_ff3556877d73_51 : Rule :=
  ⟨"高等学校、科研机构等事业单位", .duty, "通过协议定价、在技术交易市场挂牌交易、拍卖等方式确定科技成果的价格"⟩
theorem rule_ff3556877d73_51 (e : Evidence) :
    (review check_ff3556877d73_51 e = present check_ff3556877d73_51.mode ↔ eligible check_ff3556877d73_51 e ∧
      e.confirms check_ff3556877d73_51.conduct = .yes ∧ e.refutes check_ff3556877d73_51.conduct = .no) ∧
    (review check_ff3556877d73_51 e = absent check_ff3556877d73_51.mode ↔ eligible check_ff3556877d73_51 e ∧
      e.confirms check_ff3556877d73_51.conduct = .no ∧ e.refutes check_ff3556877d73_51.conduct = .yes) ∧
    (review check_ff3556877d73_51 e = .conflict ↔ eligible check_ff3556877d73_51 e ∧
      e.confirms check_ff3556877d73_51.conduct = .yes ∧ e.refutes check_ff3556877d73_51.conduct = .yes) :=
  outcomes check_ff3556877d73_51 e
example : tests check_ff3556877d73_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第七十条（节选）　市、区人民政府及其相关行政管理部门应当创新体制机制，营造有利于科技创新的政策环境，通过资金扶持、规划引导、场地安排、协同攻关、政府采购、人才服务、技术推广、信息共享等途径和方式，提高本行政区域科技创新能力。
应为事项正反记录核对
-/
def check_ff3556877d73_70 : Rule :=
  ⟨"市、区人民政府及其相关行政管理部门", .duty, "创新体制机制，营造有利于科技创新的政策环境，通过资金扶持、规划引导、场地安排、协同攻关、政府采购、人才服务、技术推广、信息共享等途径和方式，提高本行政区域科技创新能力"⟩
theorem rule_ff3556877d73_70 (e : Evidence) :
    (review check_ff3556877d73_70 e = present check_ff3556877d73_70.mode ↔ eligible check_ff3556877d73_70 e ∧
      e.confirms check_ff3556877d73_70.conduct = .yes ∧ e.refutes check_ff3556877d73_70.conduct = .no) ∧
    (review check_ff3556877d73_70 e = absent check_ff3556877d73_70.mode ↔ eligible check_ff3556877d73_70 e ∧
      e.confirms check_ff3556877d73_70.conduct = .no ∧ e.refutes check_ff3556877d73_70.conduct = .yes) ∧
    (review check_ff3556877d73_70 e = .conflict ↔ eligible check_ff3556877d73_70 e ∧
      e.confirms check_ff3556877d73_70.conduct = .yes ∧ e.refutes check_ff3556877d73_70.conduct = .yes) :=
  outcomes check_ff3556877d73_70 e
example : tests check_ff3556877d73_70 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第三条（节选）　本市绿化工作应当依托广州山水林田湖草海自然禀赋，秉承传统山水城市格局，赓续城市历史文脉，塑造依山、沿江、滨海的风貌特色，实现老城市新活力。
应为事项正反记录核对
-/
def check_68e198947cb1_3 : Rule :=
  ⟨"本市绿化工作", .duty, "依托广州山水林田湖草海自然禀赋，秉承传统山水城市格局，赓续城市历史文脉，塑造依山、沿江、滨海的风貌特色，实现老城市新活力"⟩
theorem rule_68e198947cb1_3 (e : Evidence) :
    (review check_68e198947cb1_3 e = present check_68e198947cb1_3.mode ↔ eligible check_68e198947cb1_3 e ∧
      e.confirms check_68e198947cb1_3.conduct = .yes ∧ e.refutes check_68e198947cb1_3.conduct = .no) ∧
    (review check_68e198947cb1_3 e = absent check_68e198947cb1_3.mode ↔ eligible check_68e198947cb1_3 e ∧
      e.confirms check_68e198947cb1_3.conduct = .no ∧ e.refutes check_68e198947cb1_3.conduct = .yes) ∧
    (review check_68e198947cb1_3 e = .conflict ↔ eligible check_68e198947cb1_3 e ∧
      e.confirms check_68e198947cb1_3.conduct = .yes ∧ e.refutes check_68e198947cb1_3.conduct = .yes) :=
  outcomes check_68e198947cb1_3 e
example : tests check_68e198947cb1_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第二十二条（节选）　市人民政府应当将冠大荫浓的行道树形成的且具有自身特色的林荫路确定为特色风貌林荫路。
应为事项正反记录核对
-/
def check_68e198947cb1_22 : Rule :=
  ⟨"市人民政府", .duty, "将冠大荫浓的行道树形成的且具有自身特色的林荫路确定为特色风貌林荫路"⟩
theorem rule_68e198947cb1_22 (e : Evidence) :
    (review check_68e198947cb1_22 e = present check_68e198947cb1_22.mode ↔ eligible check_68e198947cb1_22 e ∧
      e.confirms check_68e198947cb1_22.conduct = .yes ∧ e.refutes check_68e198947cb1_22.conduct = .no) ∧
    (review check_68e198947cb1_22 e = absent check_68e198947cb1_22.mode ↔ eligible check_68e198947cb1_22 e ∧
      e.confirms check_68e198947cb1_22.conduct = .no ∧ e.refutes check_68e198947cb1_22.conduct = .yes) ∧
    (review check_68e198947cb1_22 e = .conflict ↔ eligible check_68e198947cb1_22 e ∧
      e.confirms check_68e198947cb1_22.conduct = .yes ∧ e.refutes check_68e198947cb1_22.conduct = .yes) :=
  outcomes check_68e198947cb1_22 e
example : tests check_68e198947cb1_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第三十条（节选）　对本条第一款第一项和第二款规定的绿地，绿化行政主管部门应当将绿地保护和管理责任人向社会公布，并在相应绿地的显著位置设置告示牌。
应为事项正反记录核对
-/
def check_68e198947cb1_30 : Rule :=
  ⟨"对本条第一款第一项和第二款规定的绿地，绿化行政主管部门", .duty, "将绿地保护和管理责任人向社会公布，并在相应绿地的显著位置设置告示牌"⟩
theorem rule_68e198947cb1_30 (e : Evidence) :
    (review check_68e198947cb1_30 e = present check_68e198947cb1_30.mode ↔ eligible check_68e198947cb1_30 e ∧
      e.confirms check_68e198947cb1_30.conduct = .yes ∧ e.refutes check_68e198947cb1_30.conduct = .no) ∧
    (review check_68e198947cb1_30 e = absent check_68e198947cb1_30.mode ↔ eligible check_68e198947cb1_30 e ∧
      e.confirms check_68e198947cb1_30.conduct = .no ∧ e.refutes check_68e198947cb1_30.conduct = .yes) ∧
    (review check_68e198947cb1_30 e = .conflict ↔ eligible check_68e198947cb1_30 e ∧
      e.confirms check_68e198947cb1_30.conduct = .yes ∧ e.refutes check_68e198947cb1_30.conduct = .yes) :=
  outcomes check_68e198947cb1_30 e
example : tests check_68e198947cb1_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第二十七条（节选）　违法建设承租人或者实际使用人应当配合查处机关处理已建成违法建设。
应为事项正反记录核对
-/
def check_a4f4e0273283_27 : Rule :=
  ⟨"违法建设承租人或者实际使用人", .duty, "配合查处机关处理已建成违法建设"⟩
theorem rule_a4f4e0273283_27 (e : Evidence) :
    (review check_a4f4e0273283_27 e = present check_a4f4e0273283_27.mode ↔ eligible check_a4f4e0273283_27 e ∧
      e.confirms check_a4f4e0273283_27.conduct = .yes ∧ e.refutes check_a4f4e0273283_27.conduct = .no) ∧
    (review check_a4f4e0273283_27 e = absent check_a4f4e0273283_27.mode ↔ eligible check_a4f4e0273283_27 e ∧
      e.confirms check_a4f4e0273283_27.conduct = .no ∧ e.refutes check_a4f4e0273283_27.conduct = .yes) ∧
    (review check_a4f4e0273283_27 e = .conflict ↔ eligible check_a4f4e0273283_27 e ∧
      e.confirms check_a4f4e0273283_27.conduct = .yes ∧ e.refutes check_a4f4e0273283_27.conduct = .yes) :=
  outcomes check_a4f4e0273283_27 e
example : tests check_a4f4e0273283_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第七条（节选）　市人民政府应当在本条例施行之日起一年内制定公布交由管委会行使的市级管理权限目录，并结合实际情况适时进行评估和动态调整。
应为事项正反记录核对
-/
def check_fcb849798720_7 : Rule :=
  ⟨"市人民政府", .duty, "在本条例施行之日起一年内制定公布交由管委会行使的市级管理权限目录，并结合实际情况适时进行评估和动态调整"⟩
theorem rule_fcb849798720_7 (e : Evidence) :
    (review check_fcb849798720_7 e = present check_fcb849798720_7.mode ↔ eligible check_fcb849798720_7 e ∧
      e.confirms check_fcb849798720_7.conduct = .yes ∧ e.refutes check_fcb849798720_7.conduct = .no) ∧
    (review check_fcb849798720_7 e = absent check_fcb849798720_7.mode ↔ eligible check_fcb849798720_7 e ∧
      e.confirms check_fcb849798720_7.conduct = .no ∧ e.refutes check_fcb849798720_7.conduct = .yes) ∧
    (review check_fcb849798720_7 e = .conflict ↔ eligible check_fcb849798720_7 e ∧
      e.confirms check_fcb849798720_7.conduct = .yes ∧ e.refutes check_fcb849798720_7.conduct = .yes) :=
  outcomes check_fcb849798720_7 e
example : tests check_fcb849798720_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
