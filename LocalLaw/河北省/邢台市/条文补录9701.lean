import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第二十二条（节选）　古树名木保护范围内已有的建筑物、构筑物、管线等，不符合古树名木保护要求的，县级人民政府应当有计划地组织治理。
应为事项正反记录核对
-/
def check_5a1d8e80f35b_22 : Rule :=
  ⟨"古树名木保护范围内已有的建筑物、构筑物、管线等，不符合古树名木保护要求的，县级人民政府", .duty, "有计划地组织治理"⟩
theorem rule_5a1d8e80f35b_22 (e : Evidence) :
    (review check_5a1d8e80f35b_22 e = present check_5a1d8e80f35b_22.mode ↔ eligible check_5a1d8e80f35b_22 e ∧
      e.confirms check_5a1d8e80f35b_22.conduct = .yes ∧ e.refutes check_5a1d8e80f35b_22.conduct = .no) ∧
    (review check_5a1d8e80f35b_22 e = absent check_5a1d8e80f35b_22.mode ↔ eligible check_5a1d8e80f35b_22 e ∧
      e.confirms check_5a1d8e80f35b_22.conduct = .no ∧ e.refutes check_5a1d8e80f35b_22.conduct = .yes) ∧
    (review check_5a1d8e80f35b_22 e = .conflict ↔ eligible check_5a1d8e80f35b_22 e ∧
      e.confirms check_5a1d8e80f35b_22.conduct = .yes ∧ e.refutes check_5a1d8e80f35b_22.conduct = .yes) :=
  outcomes check_5a1d8e80f35b_22 e
example : tests check_5a1d8e80f35b_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第三十九条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会工作机构或者受其委托的第三方评估机构可以对法规草案的调整范围、主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_fa1053320658_39 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会工作机构或者受其委托的第三方评估机构", .choice, "对法规草案的调整范围、主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_fa1053320658_39 (e : Evidence) :
    (review check_fa1053320658_39 e = present check_fa1053320658_39.mode ↔ eligible check_fa1053320658_39 e ∧
      e.confirms check_fa1053320658_39.conduct = .yes ∧ e.refutes check_fa1053320658_39.conduct = .no) ∧
    (review check_fa1053320658_39 e = absent check_fa1053320658_39.mode ↔ eligible check_fa1053320658_39 e ∧
      e.confirms check_fa1053320658_39.conduct = .no ∧ e.refutes check_fa1053320658_39.conduct = .yes) ∧
    (review check_fa1053320658_39 e = .conflict ↔ eligible check_fa1053320658_39 e ∧
      e.confirms check_fa1053320658_39.conduct = .yes ∧ e.refutes check_fa1053320658_39.conduct = .yes) :=
  outcomes check_fa1053320658_39 e
example : tests check_fa1053320658_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第五十五条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_fa1053320658_55 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_fa1053320658_55 (e : Evidence) :
    (review check_fa1053320658_55 e = present check_fa1053320658_55.mode ↔ eligible check_fa1053320658_55 e ∧
      e.confirms check_fa1053320658_55.conduct = .yes ∧ e.refutes check_fa1053320658_55.conduct = .no) ∧
    (review check_fa1053320658_55 e = absent check_fa1053320658_55.mode ↔ eligible check_fa1053320658_55 e ∧
      e.confirms check_fa1053320658_55.conduct = .no ∧ e.refutes check_fa1053320658_55.conduct = .yes) ∧
    (review check_fa1053320658_55 e = .conflict ↔ eligible check_fa1053320658_55 e ∧
      e.confirms check_fa1053320658_55.conduct = .yes ∧ e.refutes check_fa1053320658_55.conduct = .yes) :=
  outcomes check_fa1053320658_55 e
example : tests check_fa1053320658_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第二十二条（节选）　供热单位应当及时查找原因，明确责任。
应为事项正反记录核对
-/
def check_80c65d310abd_22 : Rule :=
  ⟨"供热单位", .duty, "及时查找原因，明确责任"⟩
theorem rule_80c65d310abd_22 (e : Evidence) :
    (review check_80c65d310abd_22 e = present check_80c65d310abd_22.mode ↔ eligible check_80c65d310abd_22 e ∧
      e.confirms check_80c65d310abd_22.conduct = .yes ∧ e.refutes check_80c65d310abd_22.conduct = .no) ∧
    (review check_80c65d310abd_22 e = absent check_80c65d310abd_22.mode ↔ eligible check_80c65d310abd_22 e ∧
      e.confirms check_80c65d310abd_22.conduct = .no ∧ e.refutes check_80c65d310abd_22.conduct = .yes) ∧
    (review check_80c65d310abd_22 e = .conflict ↔ eligible check_80c65d310abd_22 e ∧
      e.confirms check_80c65d310abd_22.conduct = .yes ∧ e.refutes check_80c65d310abd_22.conduct = .yes) :=
  outcomes check_80c65d310abd_22 e
example : tests check_80c65d310abd_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第十八条（节选）　城市道路、公园、公共广场等公共场所照明设施的设置应当符合城市容貌标准和环境保护要求，按照规划要求建设。
应为事项正反记录核对
-/
def check_b29cbe1416e3_18 : Rule :=
  ⟨"城市道路、公园、公共广场等公共场所照明设施的设置", .duty, "符合城市容貌标准和环境保护要求，按照规划要求建设"⟩
theorem rule_b29cbe1416e3_18 (e : Evidence) :
    (review check_b29cbe1416e3_18 e = present check_b29cbe1416e3_18.mode ↔ eligible check_b29cbe1416e3_18 e ∧
      e.confirms check_b29cbe1416e3_18.conduct = .yes ∧ e.refutes check_b29cbe1416e3_18.conduct = .no) ∧
    (review check_b29cbe1416e3_18 e = absent check_b29cbe1416e3_18.mode ↔ eligible check_b29cbe1416e3_18 e ∧
      e.confirms check_b29cbe1416e3_18.conduct = .no ∧ e.refutes check_b29cbe1416e3_18.conduct = .yes) ∧
    (review check_b29cbe1416e3_18 e = .conflict ↔ eligible check_b29cbe1416e3_18 e ∧
      e.confirms check_b29cbe1416e3_18.conduct = .yes ∧ e.refutes check_b29cbe1416e3_18.conduct = .yes) :=
  outcomes check_b29cbe1416e3_18 e
example : tests check_b29cbe1416e3_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第四十六条（节选）　依法临时占用城市道路、公共场地举办文化、体育、公益或者商业活动的，应当在活动场地设置密闭式垃圾收集容器等临时环境卫生设施，按照需求设置移动式公厕，在活动结束后及时清除临时设施、宣传品和废弃物，保持道路、场地干净整洁。
应为事项正反记录核对
-/
def check_b29cbe1416e3_46 : Rule :=
  ⟨"依法临时占用城市道路、公共场地举办文化、体育、公益或者商业活动的，", .duty, "在活动场地设置密闭式垃圾收集容器等临时环境卫生设施，按照需求设置移动式公厕，在活动结束后及时清除临时设施、宣传品和废弃物，保持道路、场地干净整洁"⟩
theorem rule_b29cbe1416e3_46 (e : Evidence) :
    (review check_b29cbe1416e3_46 e = present check_b29cbe1416e3_46.mode ↔ eligible check_b29cbe1416e3_46 e ∧
      e.confirms check_b29cbe1416e3_46.conduct = .yes ∧ e.refutes check_b29cbe1416e3_46.conduct = .no) ∧
    (review check_b29cbe1416e3_46 e = absent check_b29cbe1416e3_46.mode ↔ eligible check_b29cbe1416e3_46 e ∧
      e.confirms check_b29cbe1416e3_46.conduct = .no ∧ e.refutes check_b29cbe1416e3_46.conduct = .yes) ∧
    (review check_b29cbe1416e3_46 e = .conflict ↔ eligible check_b29cbe1416e3_46 e ∧
      e.confirms check_b29cbe1416e3_46.conduct = .yes ∧ e.refutes check_b29cbe1416e3_46.conduct = .yes) :=
  outcomes check_b29cbe1416e3_46 e
example : tests check_b29cbe1416e3_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第四十三条（节选）　市家庭教育指导学会、家庭教育促进会等社会组织应当依托自身业务范围，发挥专业优势，组织开展家庭教育学术研究、专业人才培训、先进经验推广、对外交流等活动，开发公益性家庭教育服务产品。
应为事项正反记录核对
-/
def check_bae0cf870a55_43 : Rule :=
  ⟨"市家庭教育指导学会、家庭教育促进会等社会组织", .duty, "依托自身业务范围，发挥专业优势，组织开展家庭教育学术研究、专业人才培训、先进经验推广、对外交流等活动，开发公益性家庭教育服务产品"⟩
theorem rule_bae0cf870a55_43 (e : Evidence) :
    (review check_bae0cf870a55_43 e = present check_bae0cf870a55_43.mode ↔ eligible check_bae0cf870a55_43 e ∧
      e.confirms check_bae0cf870a55_43.conduct = .yes ∧ e.refutes check_bae0cf870a55_43.conduct = .no) ∧
    (review check_bae0cf870a55_43 e = absent check_bae0cf870a55_43.mode ↔ eligible check_bae0cf870a55_43 e ∧
      e.confirms check_bae0cf870a55_43.conduct = .no ∧ e.refutes check_bae0cf870a55_43.conduct = .yes) ∧
    (review check_bae0cf870a55_43 e = .conflict ↔ eligible check_bae0cf870a55_43 e ∧
      e.confirms check_bae0cf870a55_43.conduct = .yes ∧ e.refutes check_bae0cf870a55_43.conduct = .yes) :=
  outcomes check_bae0cf870a55_43 e
example : tests check_bae0cf870a55_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第十一条（节选）　市、县级人民政府应当将政务服务中心纳入基本公共服务体系建设。
应为事项正反记录核对
-/
def check_f181d0377f91_11 : Rule :=
  ⟨"市、县级人民政府", .duty, "将政务服务中心纳入基本公共服务体系建设"⟩
theorem rule_f181d0377f91_11 (e : Evidence) :
    (review check_f181d0377f91_11 e = present check_f181d0377f91_11.mode ↔ eligible check_f181d0377f91_11 e ∧
      e.confirms check_f181d0377f91_11.conduct = .yes ∧ e.refutes check_f181d0377f91_11.conduct = .no) ∧
    (review check_f181d0377f91_11 e = absent check_f181d0377f91_11.mode ↔ eligible check_f181d0377f91_11 e ∧
      e.confirms check_f181d0377f91_11.conduct = .no ∧ e.refutes check_f181d0377f91_11.conduct = .yes) ∧
    (review check_f181d0377f91_11 e = .conflict ↔ eligible check_f181d0377f91_11 e ∧
      e.confirms check_f181d0377f91_11.conduct = .yes ∧ e.refutes check_f181d0377f91_11.conduct = .yes) :=
  outcomes check_f181d0377f91_11 e
example : tests check_f181d0377f91_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第十三条（节选）　政务服务中心实行首席代表制，市、县级人民政府政务服务机构应当选派熟悉业务、经验丰富的人员担任本机构驻政务服务中心首席代表。
应为事项正反记录核对
-/
def check_f181d0377f91_13 : Rule :=
  ⟨"政务服务中心实行首席代表制，市、县级人民政府政务服务机构", .duty, "选派熟悉业务、经验丰富的人员担任本机构驻政务服务中心首席代表"⟩
theorem rule_f181d0377f91_13 (e : Evidence) :
    (review check_f181d0377f91_13 e = present check_f181d0377f91_13.mode ↔ eligible check_f181d0377f91_13 e ∧
      e.confirms check_f181d0377f91_13.conduct = .yes ∧ e.refutes check_f181d0377f91_13.conduct = .no) ∧
    (review check_f181d0377f91_13 e = absent check_f181d0377f91_13.mode ↔ eligible check_f181d0377f91_13 e ∧
      e.confirms check_f181d0377f91_13.conduct = .no ∧ e.refutes check_f181d0377f91_13.conduct = .yes) ∧
    (review check_f181d0377f91_13 e = .conflict ↔ eligible check_f181d0377f91_13 e ∧
      e.confirms check_f181d0377f91_13.conduct = .yes ∧ e.refutes check_f181d0377f91_13.conduct = .yes) :=
  outcomes check_f181d0377f91_13 e
example : tests check_f181d0377f91_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第三十一条（节选）　申请人作出承诺后，政务服务机构尚未作出决定前，申请人可以撤回承诺。
可选事项正反记录核对
-/
def check_f181d0377f91_31 : Rule :=
  ⟨"申请人作出承诺后，政务服务机构尚未作出决定前，申请人", .choice, "撤回承诺"⟩
theorem rule_f181d0377f91_31 (e : Evidence) :
    (review check_f181d0377f91_31 e = present check_f181d0377f91_31.mode ↔ eligible check_f181d0377f91_31 e ∧
      e.confirms check_f181d0377f91_31.conduct = .yes ∧ e.refutes check_f181d0377f91_31.conduct = .no) ∧
    (review check_f181d0377f91_31 e = absent check_f181d0377f91_31.mode ↔ eligible check_f181d0377f91_31 e ∧
      e.confirms check_f181d0377f91_31.conduct = .no ∧ e.refutes check_f181d0377f91_31.conduct = .yes) ∧
    (review check_f181d0377f91_31 e = .conflict ↔ eligible check_f181d0377f91_31 e ∧
      e.confirms check_f181d0377f91_31.conduct = .yes ∧ e.refutes check_f181d0377f91_31.conduct = .yes) :=
  outcomes check_f181d0377f91_31 e
example : tests check_f181d0377f91_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第四十条（节选）　市、县级人民政府应当组织相关部门定期对优惠政策和产业促进政策进行评估，及时更新政策兑现事项清单，并对相关部门的政策兑现情况实施监督考核。
应为事项正反记录核对
-/
def check_f181d0377f91_40 : Rule :=
  ⟨"市、县级人民政府", .duty, "组织相关部门定期对优惠政策和产业促进政策进行评估，及时更新政策兑现事项清单，并对相关部门的政策兑现情况实施监督考核"⟩
theorem rule_f181d0377f91_40 (e : Evidence) :
    (review check_f181d0377f91_40 e = present check_f181d0377f91_40.mode ↔ eligible check_f181d0377f91_40 e ∧
      e.confirms check_f181d0377f91_40.conduct = .yes ∧ e.refutes check_f181d0377f91_40.conduct = .no) ∧
    (review check_f181d0377f91_40 e = absent check_f181d0377f91_40.mode ↔ eligible check_f181d0377f91_40 e ∧
      e.confirms check_f181d0377f91_40.conduct = .no ∧ e.refutes check_f181d0377f91_40.conduct = .yes) ∧
    (review check_f181d0377f91_40 e = .conflict ↔ eligible check_f181d0377f91_40 e ∧
      e.confirms check_f181d0377f91_40.conduct = .yes ∧ e.refutes check_f181d0377f91_40.conduct = .yes) :=
  outcomes check_f181d0377f91_40 e
example : tests check_f181d0377f91_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第十六条（节选）　市场信用信息提供单位应当对信息的合法性、真实性、准确性、完整性负责。
应为事项正反记录核对
-/
def check_14e16e130e0d_16 : Rule :=
  ⟨"市场信用信息提供单位", .duty, "对信息的合法性、真实性、准确性、完整性负责"⟩
theorem rule_14e16e130e0d_16 (e : Evidence) :
    (review check_14e16e130e0d_16 e = present check_14e16e130e0d_16.mode ↔ eligible check_14e16e130e0d_16 e ∧
      e.confirms check_14e16e130e0d_16.conduct = .yes ∧ e.refutes check_14e16e130e0d_16.conduct = .no) ∧
    (review check_14e16e130e0d_16 e = absent check_14e16e130e0d_16.mode ↔ eligible check_14e16e130e0d_16 e ∧
      e.confirms check_14e16e130e0d_16.conduct = .no ∧ e.refutes check_14e16e130e0d_16.conduct = .yes) ∧
    (review check_14e16e130e0d_16 e = .conflict ↔ eligible check_14e16e130e0d_16 e ∧
      e.confirms check_14e16e130e0d_16.conduct = .yes ∧ e.refutes check_14e16e130e0d_16.conduct = .yes) :=
  outcomes check_14e16e130e0d_16 e
example : tests check_14e16e130e0d_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第十七条（节选）　市场信用信息提供单位不得采集自然人的收入、存款、有价证券、商业保险、不动产、纳税数额等信息。
禁止事项正反记录核对
-/
def check_14e16e130e0d_17 : Rule :=
  ⟨"市场信用信息提供单位", .ban, "采集自然人的收入、存款、有价证券、商业保险、不动产、纳税数额等信息"⟩
theorem rule_14e16e130e0d_17 (e : Evidence) :
    (review check_14e16e130e0d_17 e = present check_14e16e130e0d_17.mode ↔ eligible check_14e16e130e0d_17 e ∧
      e.confirms check_14e16e130e0d_17.conduct = .yes ∧ e.refutes check_14e16e130e0d_17.conduct = .no) ∧
    (review check_14e16e130e0d_17 e = absent check_14e16e130e0d_17.mode ↔ eligible check_14e16e130e0d_17 e ∧
      e.confirms check_14e16e130e0d_17.conduct = .no ∧ e.refutes check_14e16e130e0d_17.conduct = .yes) ∧
    (review check_14e16e130e0d_17 e = .conflict ↔ eligible check_14e16e130e0d_17 e ∧
      e.confirms check_14e16e130e0d_17.conduct = .yes ∧ e.refutes check_14e16e130e0d_17.conduct = .yes) :=
  outcomes check_14e16e130e0d_17 e
example : tests check_14e16e130e0d_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第三十九条（节选）　信用主体可以通过作出信用承诺、完成信用整改、通过信用核查、接受专题培训、提交信用报告、参加公益慈善活动等方式开展信用修复。
可选事项正反记录核对
-/
def check_14e16e130e0d_39 : Rule :=
  ⟨"信用主体", .choice, "通过作出信用承诺、完成信用整改、通过信用核查、接受专题培训、提交信用报告、参加公益慈善活动等方式开展信用修复"⟩
theorem rule_14e16e130e0d_39 (e : Evidence) :
    (review check_14e16e130e0d_39 e = present check_14e16e130e0d_39.mode ↔ eligible check_14e16e130e0d_39 e ∧
      e.confirms check_14e16e130e0d_39.conduct = .yes ∧ e.refutes check_14e16e130e0d_39.conduct = .no) ∧
    (review check_14e16e130e0d_39 e = absent check_14e16e130e0d_39.mode ↔ eligible check_14e16e130e0d_39 e ∧
      e.confirms check_14e16e130e0d_39.conduct = .no ∧ e.refutes check_14e16e130e0d_39.conduct = .yes) ∧
    (review check_14e16e130e0d_39 e = .conflict ↔ eligible check_14e16e130e0d_39 e ∧
      e.confirms check_14e16e130e0d_39.conduct = .yes ∧ e.refutes check_14e16e130e0d_39.conduct = .yes) :=
  outcomes check_14e16e130e0d_39 e
example : tests check_14e16e130e0d_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
