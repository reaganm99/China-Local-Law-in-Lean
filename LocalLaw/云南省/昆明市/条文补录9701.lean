import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第五十三条（节选）　拟提请常务委员会会议审议通过的地方性法规案，法制工作委员会可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_ad2f08168a05_53 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，法制工作委员会", .choice, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_ad2f08168a05_53 (e : Evidence) :
    (review check_ad2f08168a05_53 e = present check_ad2f08168a05_53.mode ↔ eligible check_ad2f08168a05_53 e ∧
      e.confirms check_ad2f08168a05_53.conduct = .yes ∧ e.refutes check_ad2f08168a05_53.conduct = .no) ∧
    (review check_ad2f08168a05_53 e = absent check_ad2f08168a05_53.mode ↔ eligible check_ad2f08168a05_53 e ∧
      e.confirms check_ad2f08168a05_53.conduct = .no ∧ e.refutes check_ad2f08168a05_53.conduct = .yes) ∧
    (review check_ad2f08168a05_53 e = .conflict ↔ eligible check_ad2f08168a05_53 e ∧
      e.confirms check_ad2f08168a05_53.conduct = .yes ∧ e.refutes check_ad2f08168a05_53.conduct = .yes) :=
  outcomes check_ad2f08168a05_53 e
example : tests check_ad2f08168a05_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第四十三条（节选）　市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院，应当向会议提出工作报告。
应为事项正反记录核对
-/
def check_2a43a59234a9_43 : Rule :=
  ⟨"市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院，", .duty, "向会议提出工作报告"⟩
theorem rule_2a43a59234a9_43 (e : Evidence) :
    (review check_2a43a59234a9_43 e = present check_2a43a59234a9_43.mode ↔ eligible check_2a43a59234a9_43 e ∧
      e.confirms check_2a43a59234a9_43.conduct = .yes ∧ e.refutes check_2a43a59234a9_43.conduct = .no) ∧
    (review check_2a43a59234a9_43 e = absent check_2a43a59234a9_43.mode ↔ eligible check_2a43a59234a9_43 e ∧
      e.confirms check_2a43a59234a9_43.conduct = .no ∧ e.refutes check_2a43a59234a9_43.conduct = .yes) ∧
    (review check_2a43a59234a9_43 e = .conflict ↔ eligible check_2a43a59234a9_43 e ∧
      e.confirms check_2a43a59234a9_43.conduct = .yes ∧ e.refutes check_2a43a59234a9_43.conduct = .yes) :=
  outcomes check_2a43a59234a9_43 e
example : tests check_2a43a59234a9_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第四十四条（节选）　市人民代表大会举行会议的时候，市人民代表大会专门委员会应当将工作总结印发全体代表。
应为事项正反记录核对
-/
def check_2a43a59234a9_44 : Rule :=
  ⟨"市人民代表大会举行会议的时候，市人民代表大会专门委员会", .duty, "将工作总结印发全体代表"⟩
theorem rule_2a43a59234a9_44 (e : Evidence) :
    (review check_2a43a59234a9_44 e = present check_2a43a59234a9_44.mode ↔ eligible check_2a43a59234a9_44 e ∧
      e.confirms check_2a43a59234a9_44.conduct = .yes ∧ e.refutes check_2a43a59234a9_44.conduct = .no) ∧
    (review check_2a43a59234a9_44 e = absent check_2a43a59234a9_44.mode ↔ eligible check_2a43a59234a9_44 e ∧
      e.confirms check_2a43a59234a9_44.conduct = .no ∧ e.refutes check_2a43a59234a9_44.conduct = .yes) ∧
    (review check_2a43a59234a9_44 e = .conflict ↔ eligible check_2a43a59234a9_44 e ∧
      e.confirms check_2a43a59234a9_44.conduct = .yes ∧ e.refutes check_2a43a59234a9_44.conduct = .yes) :=
  outcomes check_2a43a59234a9_44 e
example : tests check_2a43a59234a9_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第四十五条（节选）　各代表团应当将代表在审议中提出的意见整理送交大会秘书处。
应为事项正反记录核对
-/
def check_2a43a59234a9_45 : Rule :=
  ⟨"各代表团", .duty, "将代表在审议中提出的意见整理送交大会秘书处"⟩
theorem rule_2a43a59234a9_45 (e : Evidence) :
    (review check_2a43a59234a9_45 e = present check_2a43a59234a9_45.mode ↔ eligible check_2a43a59234a9_45 e ∧
      e.confirms check_2a43a59234a9_45.conduct = .yes ∧ e.refutes check_2a43a59234a9_45.conduct = .no) ∧
    (review check_2a43a59234a9_45 e = absent check_2a43a59234a9_45.mode ↔ eligible check_2a43a59234a9_45 e ∧
      e.confirms check_2a43a59234a9_45.conduct = .no ∧ e.refutes check_2a43a59234a9_45.conduct = .yes) ∧
    (review check_2a43a59234a9_45 e = .conflict ↔ eligible check_2a43a59234a9_45 e ∧
      e.confirms check_2a43a59234a9_45.conduct = .yes ∧ e.refutes check_2a43a59234a9_45.conduct = .yes) :=
  outcomes check_2a43a59234a9_45 e
example : tests check_2a43a59234a9_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第四十八条（节选）　计划、预算报告和草案的起草部门应当按照审查结果报告的要求，提交修改后的文本或者修改说明印发会议。
应为事项正反记录核对
-/
def check_2a43a59234a9_48 : Rule :=
  ⟨"计划、预算报告和草案的起草部门", .duty, "按照审查结果报告的要求，提交修改后的文本或者修改说明印发会议"⟩
theorem rule_2a43a59234a9_48 (e : Evidence) :
    (review check_2a43a59234a9_48 e = present check_2a43a59234a9_48.mode ↔ eligible check_2a43a59234a9_48 e ∧
      e.confirms check_2a43a59234a9_48.conduct = .yes ∧ e.refutes check_2a43a59234a9_48.conduct = .no) ∧
    (review check_2a43a59234a9_48 e = absent check_2a43a59234a9_48.mode ↔ eligible check_2a43a59234a9_48 e ∧
      e.confirms check_2a43a59234a9_48.conduct = .no ∧ e.refutes check_2a43a59234a9_48.conduct = .yes) ∧
    (review check_2a43a59234a9_48 e = .conflict ↔ eligible check_2a43a59234a9_48 e ∧
      e.confirms check_2a43a59234a9_48.conduct = .yes ∧ e.refutes check_2a43a59234a9_48.conduct = .yes) :=
  outcomes check_2a43a59234a9_48 e
example : tests check_2a43a59234a9_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第二十九条（节选）　以划拨方式提供国有建设用地使用权的建设项目，城乡规划主管部门应当依据控制性详细规划和建设项目的批准、核准或者备案等文件，核定建设项目用地的位置、面积、允许建设的范围和规划条件，向建设单位核发建设用地规划许可证。
应为事项正反记录核对
-/
def check_56aa018d56cd_29 : Rule :=
  ⟨"以划拨方式提供国有建设用地使用权的建设项目，城乡规划主管部门", .duty, "依据控制性详细规划和建设项目的批准、核准或者备案等文件，核定建设项目用地的位置、面积、允许建设的范围和规划条件，向建设单位核发建设用地规划许可证"⟩
theorem rule_56aa018d56cd_29 (e : Evidence) :
    (review check_56aa018d56cd_29 e = present check_56aa018d56cd_29.mode ↔ eligible check_56aa018d56cd_29 e ∧
      e.confirms check_56aa018d56cd_29.conduct = .yes ∧ e.refutes check_56aa018d56cd_29.conduct = .no) ∧
    (review check_56aa018d56cd_29 e = absent check_56aa018d56cd_29.mode ↔ eligible check_56aa018d56cd_29 e ∧
      e.confirms check_56aa018d56cd_29.conduct = .no ∧ e.refutes check_56aa018d56cd_29.conduct = .yes) ∧
    (review check_56aa018d56cd_29 e = .conflict ↔ eligible check_56aa018d56cd_29 e ∧
      e.confirms check_56aa018d56cd_29.conduct = .yes ∧ e.refutes check_56aa018d56cd_29.conduct = .yes) :=
  outcomes check_56aa018d56cd_29 e
example : tests check_56aa018d56cd_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第三十四条（节选）　从事城市生活垃圾经营性清扫、收集、运输的企业，应当经城市管理部门审批，实行行业管理。
应为事项正反记录核对
-/
def check_b2c1eed80d09_34 : Rule :=
  ⟨"从事城市生活垃圾经营性清扫、收集、运输的企业，", .duty, "经城市管理部门审批，实行行业管理"⟩
theorem rule_b2c1eed80d09_34 (e : Evidence) :
    (review check_b2c1eed80d09_34 e = present check_b2c1eed80d09_34.mode ↔ eligible check_b2c1eed80d09_34 e ∧
      e.confirms check_b2c1eed80d09_34.conduct = .yes ∧ e.refutes check_b2c1eed80d09_34.conduct = .no) ∧
    (review check_b2c1eed80d09_34 e = absent check_b2c1eed80d09_34.mode ↔ eligible check_b2c1eed80d09_34 e ∧
      e.confirms check_b2c1eed80d09_34.conduct = .no ∧ e.refutes check_b2c1eed80d09_34.conduct = .yes) ∧
    (review check_b2c1eed80d09_34 e = .conflict ↔ eligible check_b2c1eed80d09_34 e ∧
      e.confirms check_b2c1eed80d09_34.conduct = .yes ∧ e.refutes check_b2c1eed80d09_34.conduct = .yes) :=
  outcomes check_b2c1eed80d09_34 e
example : tests check_b2c1eed80d09_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第四十三条（节选）　在城市轨道交通特别保护区范围内，不得进行建设活动。
禁止事项正反记录核对
-/
def check_9fe057337e06_43 : Rule :=
  ⟨"在城市轨道交通特别保护区范围内，", .ban, "进行建设活动"⟩
theorem rule_9fe057337e06_43 (e : Evidence) :
    (review check_9fe057337e06_43 e = present check_9fe057337e06_43.mode ↔ eligible check_9fe057337e06_43 e ∧
      e.confirms check_9fe057337e06_43.conduct = .yes ∧ e.refutes check_9fe057337e06_43.conduct = .no) ∧
    (review check_9fe057337e06_43 e = absent check_9fe057337e06_43.mode ↔ eligible check_9fe057337e06_43 e ∧
      e.confirms check_9fe057337e06_43.conduct = .no ∧ e.refutes check_9fe057337e06_43.conduct = .yes) ∧
    (review check_9fe057337e06_43 e = .conflict ↔ eligible check_9fe057337e06_43 e ∧
      e.confirms check_9fe057337e06_43.conduct = .yes ∧ e.refutes check_9fe057337e06_43.conduct = .yes) :=
  outcomes check_9fe057337e06_43 e
example : tests check_9fe057337e06_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第三十条（节选）　公共供水企业应当在发票上列明代征的数额，与水费收入分账核算，并及时足额上交。
应为事项正反记录核对
-/
def check_b731d81dfe0d_30 : Rule :=
  ⟨"公共供水企业", .duty, "在发票上列明代征的数额，与水费收入分账核算，并及时足额上交"⟩
theorem rule_b731d81dfe0d_30 (e : Evidence) :
    (review check_b731d81dfe0d_30 e = present check_b731d81dfe0d_30.mode ↔ eligible check_b731d81dfe0d_30 e ∧
      e.confirms check_b731d81dfe0d_30.conduct = .yes ∧ e.refutes check_b731d81dfe0d_30.conduct = .no) ∧
    (review check_b731d81dfe0d_30 e = absent check_b731d81dfe0d_30.mode ↔ eligible check_b731d81dfe0d_30 e ∧
      e.confirms check_b731d81dfe0d_30.conduct = .no ∧ e.refutes check_b731d81dfe0d_30.conduct = .yes) ∧
    (review check_b731d81dfe0d_30 e = .conflict ↔ eligible check_b731d81dfe0d_30 e ∧
      e.confirms check_b731d81dfe0d_30.conduct = .yes ∧ e.refutes check_b731d81dfe0d_30.conduct = .yes) :=
  outcomes check_b731d81dfe0d_30 e
example : tests check_b731d81dfe0d_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第二十四条（节选）　劳动者依法享受的探亲假、婚假、产假、丧假等法定假期，用人单位应当按照法律规定或者劳动合同约定的工资标准支付工资。
应为事项正反记录核对
-/
def check_3aa9a383fe68_24 : Rule :=
  ⟨"劳动者依法享受的探亲假、婚假、产假、丧假等法定假期，用人单位", .duty, "按照法律规定或者劳动合同约定的工资标准支付工资"⟩
theorem rule_3aa9a383fe68_24 (e : Evidence) :
    (review check_3aa9a383fe68_24 e = present check_3aa9a383fe68_24.mode ↔ eligible check_3aa9a383fe68_24 e ∧
      e.confirms check_3aa9a383fe68_24.conduct = .yes ∧ e.refutes check_3aa9a383fe68_24.conduct = .no) ∧
    (review check_3aa9a383fe68_24 e = absent check_3aa9a383fe68_24.mode ↔ eligible check_3aa9a383fe68_24 e ∧
      e.confirms check_3aa9a383fe68_24.conduct = .no ∧ e.refutes check_3aa9a383fe68_24.conduct = .yes) ∧
    (review check_3aa9a383fe68_24 e = .conflict ↔ eligible check_3aa9a383fe68_24 e ∧
      e.confirms check_3aa9a383fe68_24.conduct = .yes ∧ e.refutes check_3aa9a383fe68_24.conduct = .yes) :=
  outcomes check_3aa9a383fe68_24 e
example : tests check_3aa9a383fe68_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第三十八条（节选）　用人单位不能证明的，应当参照本单位同工种的平均工资支付劳动者工资。
应为事项正反记录核对
-/
def check_3aa9a383fe68_38 : Rule :=
  ⟨"用人单位不能证明的，", .duty, "参照本单位同工种的平均工资支付劳动者工资"⟩
theorem rule_3aa9a383fe68_38 (e : Evidence) :
    (review check_3aa9a383fe68_38 e = present check_3aa9a383fe68_38.mode ↔ eligible check_3aa9a383fe68_38 e ∧
      e.confirms check_3aa9a383fe68_38.conduct = .yes ∧ e.refutes check_3aa9a383fe68_38.conduct = .no) ∧
    (review check_3aa9a383fe68_38 e = absent check_3aa9a383fe68_38.mode ↔ eligible check_3aa9a383fe68_38 e ∧
      e.confirms check_3aa9a383fe68_38.conduct = .no ∧ e.refutes check_3aa9a383fe68_38.conduct = .yes) ∧
    (review check_3aa9a383fe68_38 e = .conflict ↔ eligible check_3aa9a383fe68_38 e ∧
      e.confirms check_3aa9a383fe68_38.conduct = .yes ∧ e.refutes check_3aa9a383fe68_38.conduct = .yes) :=
  outcomes check_3aa9a383fe68_38 e
example : tests check_3aa9a383fe68_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第三十五条（节选）　本市档案馆已开放的档案和现行公开文件，单位和个人可以持介绍信、身份证等有效证件查阅、利用。
可选事项正反记录核对
-/
def check_89fe06818301_35 : Rule :=
  ⟨"本市档案馆已开放的档案和现行公开文件，单位和个人", .choice, "持介绍信、身份证等有效证件查阅、利用"⟩
theorem rule_89fe06818301_35 (e : Evidence) :
    (review check_89fe06818301_35 e = present check_89fe06818301_35.mode ↔ eligible check_89fe06818301_35 e ∧
      e.confirms check_89fe06818301_35.conduct = .yes ∧ e.refutes check_89fe06818301_35.conduct = .no) ∧
    (review check_89fe06818301_35 e = absent check_89fe06818301_35.mode ↔ eligible check_89fe06818301_35 e ∧
      e.confirms check_89fe06818301_35.conduct = .no ∧ e.refutes check_89fe06818301_35.conduct = .yes) ∧
    (review check_89fe06818301_35 e = .conflict ↔ eligible check_89fe06818301_35 e ∧
      e.confirms check_89fe06818301_35.conduct = .yes ∧ e.refutes check_89fe06818301_35.conduct = .yes) :=
  outcomes check_89fe06818301_35 e
example : tests check_89fe06818301_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第八条（节选）　文物行政部门或者有关部门应当公开投诉、举报方式等信息，及时受理并处理涉及文物保护的投诉、举报。
应为事项正反记录核对
-/
def check_f78206499c73_8 : Rule :=
  ⟨"文物行政部门或者有关部门", .duty, "公开投诉、举报方式等信息，及时受理并处理涉及文物保护的投诉、举报"⟩
theorem rule_f78206499c73_8 (e : Evidence) :
    (review check_f78206499c73_8 e = present check_f78206499c73_8.mode ↔ eligible check_f78206499c73_8 e ∧
      e.confirms check_f78206499c73_8.conduct = .yes ∧ e.refutes check_f78206499c73_8.conduct = .no) ∧
    (review check_f78206499c73_8 e = absent check_f78206499c73_8.mode ↔ eligible check_f78206499c73_8 e ∧
      e.confirms check_f78206499c73_8.conduct = .no ∧ e.refutes check_f78206499c73_8.conduct = .yes) ∧
    (review check_f78206499c73_8 e = .conflict ↔ eligible check_f78206499c73_8 e ∧
      e.confirms check_f78206499c73_8.conduct = .yes ∧ e.refutes check_f78206499c73_8.conduct = .yes) :=
  outcomes check_f78206499c73_8 e
example : tests check_f78206499c73_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第二十二条（节选）　昆明市人民政府和石林彝族自治县人民政府，应当对石林风景名胜区有计划地投入保护资金。
应为事项正反记录核对
-/
def check_55771e4f3040_22 : Rule :=
  ⟨"昆明市人民政府和石林彝族自治县人民政府，", .duty, "对石林风景名胜区有计划地投入保护资金"⟩
theorem rule_55771e4f3040_22 (e : Evidence) :
    (review check_55771e4f3040_22 e = present check_55771e4f3040_22.mode ↔ eligible check_55771e4f3040_22 e ∧
      e.confirms check_55771e4f3040_22.conduct = .yes ∧ e.refutes check_55771e4f3040_22.conduct = .no) ∧
    (review check_55771e4f3040_22 e = absent check_55771e4f3040_22.mode ↔ eligible check_55771e4f3040_22 e ∧
      e.confirms check_55771e4f3040_22.conduct = .no ∧ e.refutes check_55771e4f3040_22.conduct = .yes) ∧
    (review check_55771e4f3040_22 e = .conflict ↔ eligible check_55771e4f3040_22 e ∧
      e.confirms check_55771e4f3040_22.conduct = .yes ∧ e.refutes check_55771e4f3040_22.conduct = .yes) :=
  outcomes check_55771e4f3040_22 e
example : tests check_55771e4f3040_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
