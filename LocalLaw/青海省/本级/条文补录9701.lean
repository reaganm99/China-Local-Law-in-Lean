import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第十五条（节选）　青海湖景区建设应当严格按照批准的青海湖景区规划进行。
应为事项正反记录核对
-/
def check_ca7e241896f9_15 : Rule :=
  ⟨"青海湖景区建设", .duty, "严格按照批准的青海湖景区规划进行"⟩
theorem rule_ca7e241896f9_15 (e : Evidence) :
    (review check_ca7e241896f9_15 e = present check_ca7e241896f9_15.mode ↔ eligible check_ca7e241896f9_15 e ∧
      e.confirms check_ca7e241896f9_15.conduct = .yes ∧ e.refutes check_ca7e241896f9_15.conduct = .no) ∧
    (review check_ca7e241896f9_15 e = absent check_ca7e241896f9_15.mode ↔ eligible check_ca7e241896f9_15 e ∧
      e.confirms check_ca7e241896f9_15.conduct = .no ∧ e.refutes check_ca7e241896f9_15.conduct = .yes) ∧
    (review check_ca7e241896f9_15 e = .conflict ↔ eligible check_ca7e241896f9_15 e ∧
      e.confirms check_ca7e241896f9_15.conduct = .yes ∧ e.refutes check_ca7e241896f9_15.conduct = .yes) :=
  outcomes check_ca7e241896f9_15 e
example : tests check_ca7e241896f9_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第二十二条（节选）　在青海湖流域进行项目建设和经批准进行采土、采砂、采石等活动的单位或者个人，应当在规定的时间和区域内，按照准许的方式作业，并在规定的期限内恢复植被。
应为事项正反记录核对
-/
def check_4ca40e61779d_22 : Rule :=
  ⟨"在青海湖流域进行项目建设和经批准进行采土、采砂、采石等活动的单位或者个人，", .duty, "在规定的时间和区域内，按照准许的方式作业，并在规定的期限内恢复植被"⟩
theorem rule_4ca40e61779d_22 (e : Evidence) :
    (review check_4ca40e61779d_22 e = present check_4ca40e61779d_22.mode ↔ eligible check_4ca40e61779d_22 e ∧
      e.confirms check_4ca40e61779d_22.conduct = .yes ∧ e.refutes check_4ca40e61779d_22.conduct = .no) ∧
    (review check_4ca40e61779d_22 e = absent check_4ca40e61779d_22.mode ↔ eligible check_4ca40e61779d_22 e ∧
      e.confirms check_4ca40e61779d_22.conduct = .no ∧ e.refutes check_4ca40e61779d_22.conduct = .yes) ∧
    (review check_4ca40e61779d_22 e = .conflict ↔ eligible check_4ca40e61779d_22 e ∧
      e.confirms check_4ca40e61779d_22.conduct = .yes ∧ e.refutes check_4ca40e61779d_22.conduct = .yes) :=
  outcomes check_4ca40e61779d_22 e
example : tests check_4ca40e61779d_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第二十二条（节选）　负责处理和调解专利纠纷的专利管理部门可以委托依法成立并具有管理专利公共事务职能的组织处理本行政区域内的专利纠纷。
可选事项正反记录核对
-/
def check_aeb4c8f906f4_22 : Rule :=
  ⟨"负责处理和调解专利纠纷的专利管理部门", .choice, "委托依法成立并具有管理专利公共事务职能的组织处理本行政区域内的专利纠纷"⟩
theorem rule_aeb4c8f906f4_22 (e : Evidence) :
    (review check_aeb4c8f906f4_22 e = present check_aeb4c8f906f4_22.mode ↔ eligible check_aeb4c8f906f4_22 e ∧
      e.confirms check_aeb4c8f906f4_22.conduct = .yes ∧ e.refutes check_aeb4c8f906f4_22.conduct = .no) ∧
    (review check_aeb4c8f906f4_22 e = absent check_aeb4c8f906f4_22.mode ↔ eligible check_aeb4c8f906f4_22 e ∧
      e.confirms check_aeb4c8f906f4_22.conduct = .no ∧ e.refutes check_aeb4c8f906f4_22.conduct = .yes) ∧
    (review check_aeb4c8f906f4_22 e = .conflict ↔ eligible check_aeb4c8f906f4_22 e ∧
      e.confirms check_aeb4c8f906f4_22.conduct = .yes ∧ e.refutes check_aeb4c8f906f4_22.conduct = .yes) :=
  outcomes check_aeb4c8f906f4_22 e
example : tests check_aeb4c8f906f4_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第六条（节选）　立法应当从本省具体情况和实际需要出发，适应本省经济社会发展和全面深化改革的要求，突出地方特色，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_e847b4816944_6 : Rule :=
  ⟨"立法", .duty, "从本省具体情况和实际需要出发，适应本省经济社会发展和全面深化改革的要求，突出地方特色，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_e847b4816944_6 (e : Evidence) :
    (review check_e847b4816944_6 e = present check_e847b4816944_6.mode ↔ eligible check_e847b4816944_6 e ∧
      e.confirms check_e847b4816944_6.conduct = .yes ∧ e.refutes check_e847b4816944_6.conduct = .no) ∧
    (review check_e847b4816944_6 e = absent check_e847b4816944_6.mode ↔ eligible check_e847b4816944_6 e ∧
      e.confirms check_e847b4816944_6.conduct = .no ∧ e.refutes check_e847b4816944_6.conduct = .yes) ∧
    (review check_e847b4816944_6 e = .conflict ↔ eligible check_e847b4816944_6 e ∧
      e.confirms check_e847b4816944_6.conduct = .yes ∧ e.refutes check_e847b4816944_6.conduct = .yes) :=
  outcomes check_e847b4816944_6 e
example : tests check_e847b4816944_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第四十六条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_e847b4816944_46 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_e847b4816944_46 (e : Evidence) :
    (review check_e847b4816944_46 e = present check_e847b4816944_46.mode ↔ eligible check_e847b4816944_46 e ∧
      e.confirms check_e847b4816944_46.conduct = .yes ∧ e.refutes check_e847b4816944_46.conduct = .no) ∧
    (review check_e847b4816944_46 e = absent check_e847b4816944_46.mode ↔ eligible check_e847b4816944_46 e ∧
      e.confirms check_e847b4816944_46.conduct = .no ∧ e.refutes check_e847b4816944_46.conduct = .yes) ∧
    (review check_e847b4816944_46 e = .conflict ↔ eligible check_e847b4816944_46 e ∧
      e.confirms check_e847b4816944_46.conduct = .yes ∧ e.refutes check_e847b4816944_46.conduct = .yes) :=
  outcomes check_e847b4816944_46 e
example : tests check_e847b4816944_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第四十六条（节选）　常务委员会组成人员应当在会前深入开展调查研究，全面了解议题相关情况，听取人大代表和人民群众等有关方面意见，为审议发言做好准备。
应为事项正反记录核对
-/
def check_e2000a668a9f_46 : Rule :=
  ⟨"常务委员会组成人员", .duty, "在会前深入开展调查研究，全面了解议题相关情况，听取人大代表和人民群众等有关方面意见，为审议发言做好准备"⟩
theorem rule_e2000a668a9f_46 (e : Evidence) :
    (review check_e2000a668a9f_46 e = present check_e2000a668a9f_46.mode ↔ eligible check_e2000a668a9f_46 e ∧
      e.confirms check_e2000a668a9f_46.conduct = .yes ∧ e.refutes check_e2000a668a9f_46.conduct = .no) ∧
    (review check_e2000a668a9f_46 e = absent check_e2000a668a9f_46.mode ↔ eligible check_e2000a668a9f_46 e ∧
      e.confirms check_e2000a668a9f_46.conduct = .no ∧ e.refutes check_e2000a668a9f_46.conduct = .yes) ∧
    (review check_e2000a668a9f_46 e = .conflict ↔ eligible check_e2000a668a9f_46 e ∧
      e.confirms check_e2000a668a9f_46.conduct = .yes ∧ e.refutes check_e2000a668a9f_46.conduct = .yes) :=
  outcomes check_e2000a668a9f_46 e
example : tests check_e2000a668a9f_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第十条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行的一个月前，应当将会议日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的法规草案及有关材料发给代表。
应为事项正反记录核对
-/
def check_b84ce2eb02a2_10 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行的一个月前，", .duty, "将会议日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的法规草案及有关材料发给代表"⟩
theorem rule_b84ce2eb02a2_10 (e : Evidence) :
    (review check_b84ce2eb02a2_10 e = present check_b84ce2eb02a2_10.mode ↔ eligible check_b84ce2eb02a2_10 e ∧
      e.confirms check_b84ce2eb02a2_10.conduct = .yes ∧ e.refutes check_b84ce2eb02a2_10.conduct = .no) ∧
    (review check_b84ce2eb02a2_10 e = absent check_b84ce2eb02a2_10.mode ↔ eligible check_b84ce2eb02a2_10 e ∧
      e.confirms check_b84ce2eb02a2_10.conduct = .no ∧ e.refutes check_b84ce2eb02a2_10.conduct = .yes) ∧
    (review check_b84ce2eb02a2_10 e = .conflict ↔ eligible check_b84ce2eb02a2_10 e ∧
      e.confirms check_b84ce2eb02a2_10.conduct = .yes ∧ e.refutes check_b84ce2eb02a2_10.conduct = .yes) :=
  outcomes check_b84ce2eb02a2_10 e
example : tests check_b84ce2eb02a2_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第十八条（节选）　职工方协商代表在履行职责期间，企业确因工作需要变更其工作岗位的，应当事先征求企业工会或者上一级工会的意见，并征得本人同意。
应为事项正反记录核对
-/
def check_2e4dd505878b_18 : Rule :=
  ⟨"职工方协商代表在履行职责期间，企业确因工作需要变更其工作岗位的，", .duty, "事先征求企业工会或者上一级工会的意见，并征得本人同意"⟩
theorem rule_2e4dd505878b_18 (e : Evidence) :
    (review check_2e4dd505878b_18 e = present check_2e4dd505878b_18.mode ↔ eligible check_2e4dd505878b_18 e ∧
      e.confirms check_2e4dd505878b_18.conduct = .yes ∧ e.refutes check_2e4dd505878b_18.conduct = .no) ∧
    (review check_2e4dd505878b_18 e = absent check_2e4dd505878b_18.mode ↔ eligible check_2e4dd505878b_18 e ∧
      e.confirms check_2e4dd505878b_18.conduct = .no ∧ e.refutes check_2e4dd505878b_18.conduct = .yes) ∧
    (review check_2e4dd505878b_18 e = .conflict ↔ eligible check_2e4dd505878b_18 e ∧
      e.confirms check_2e4dd505878b_18.conduct = .yes ∧ e.refutes check_2e4dd505878b_18.conduct = .yes) :=
  outcomes check_2e4dd505878b_18 e
example : tests check_2e4dd505878b_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第三十一条（节选）　信息主体可以向信息提供主体或者公共信用信息工作机构查询其自身公共信用信息的归集、开放和使用等情况。
可选事项正反记录核对
-/
def check_5798ff94b3e4_31 : Rule :=
  ⟨"信息主体", .choice, "向信息提供主体或者公共信用信息工作机构查询其自身公共信用信息的归集、开放和使用等情况"⟩
theorem rule_5798ff94b3e4_31 (e : Evidence) :
    (review check_5798ff94b3e4_31 e = present check_5798ff94b3e4_31.mode ↔ eligible check_5798ff94b3e4_31 e ∧
      e.confirms check_5798ff94b3e4_31.conduct = .yes ∧ e.refutes check_5798ff94b3e4_31.conduct = .no) ∧
    (review check_5798ff94b3e4_31 e = absent check_5798ff94b3e4_31.mode ↔ eligible check_5798ff94b3e4_31 e ∧
      e.confirms check_5798ff94b3e4_31.conduct = .no ∧ e.refutes check_5798ff94b3e4_31.conduct = .yes) ∧
    (review check_5798ff94b3e4_31 e = .conflict ↔ eligible check_5798ff94b3e4_31 e ∧
      e.confirms check_5798ff94b3e4_31.conduct = .yes ∧ e.refutes check_5798ff94b3e4_31.conduct = .yes) :=
  outcomes check_5798ff94b3e4_31 e
example : tests check_5798ff94b3e4_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第三条（节选）　代表议案经本级人民代表大会或者常务委员会审议通过，即具有法律约束力，有关机关或者组织必须认真办理。
应为事项正反记录核对
-/
def check_19b73bc83fbb_3 : Rule :=
  ⟨"代表议案经本级人民代表大会或者常务委员会审议通过，即具有法律约束力，有关机关或者组织", .duty, "认真办理"⟩
theorem rule_19b73bc83fbb_3 (e : Evidence) :
    (review check_19b73bc83fbb_3 e = present check_19b73bc83fbb_3.mode ↔ eligible check_19b73bc83fbb_3 e ∧
      e.confirms check_19b73bc83fbb_3.conduct = .yes ∧ e.refutes check_19b73bc83fbb_3.conduct = .no) ∧
    (review check_19b73bc83fbb_3 e = absent check_19b73bc83fbb_3.mode ↔ eligible check_19b73bc83fbb_3 e ∧
      e.confirms check_19b73bc83fbb_3.conduct = .no ∧ e.refutes check_19b73bc83fbb_3.conduct = .yes) ∧
    (review check_19b73bc83fbb_3 e = .conflict ↔ eligible check_19b73bc83fbb_3 e ∧
      e.confirms check_19b73bc83fbb_3.conduct = .yes ∧ e.refutes check_19b73bc83fbb_3.conduct = .yes) :=
  outcomes check_19b73bc83fbb_3 e
example : tests check_19b73bc83fbb_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第十八条（节选）　县级以上人民代表大会常务委员会应当畅通提出审查要求、审查建议的渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高审查建议的办理成效。
应为事项正反记录核对
-/
def check_b29b9a103b77_18 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", .duty, "畅通提出审查要求、审查建议的渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高审查建议的办理成效"⟩
theorem rule_b29b9a103b77_18 (e : Evidence) :
    (review check_b29b9a103b77_18 e = present check_b29b9a103b77_18.mode ↔ eligible check_b29b9a103b77_18 e ∧
      e.confirms check_b29b9a103b77_18.conduct = .yes ∧ e.refutes check_b29b9a103b77_18.conduct = .no) ∧
    (review check_b29b9a103b77_18 e = absent check_b29b9a103b77_18.mode ↔ eligible check_b29b9a103b77_18 e ∧
      e.confirms check_b29b9a103b77_18.conduct = .no ∧ e.refutes check_b29b9a103b77_18.conduct = .yes) ∧
    (review check_b29b9a103b77_18 e = .conflict ↔ eligible check_b29b9a103b77_18 e ∧
      e.confirms check_b29b9a103b77_18.conduct = .yes ∧ e.refutes check_b29b9a103b77_18.conduct = .yes) :=
  outcomes check_b29b9a103b77_18 e
example : tests check_b29b9a103b77_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第十三条（节选）　经依法批准的国土空间规划应当严格执行。
应为事项正反记录核对
-/
def check_97e01ac587f5_13 : Rule :=
  ⟨"经依法批准的国土空间规划", .duty, "严格执行"⟩
theorem rule_97e01ac587f5_13 (e : Evidence) :
    (review check_97e01ac587f5_13 e = present check_97e01ac587f5_13.mode ↔ eligible check_97e01ac587f5_13 e ∧
      e.confirms check_97e01ac587f5_13.conduct = .yes ∧ e.refutes check_97e01ac587f5_13.conduct = .no) ∧
    (review check_97e01ac587f5_13 e = absent check_97e01ac587f5_13.mode ↔ eligible check_97e01ac587f5_13 e ∧
      e.confirms check_97e01ac587f5_13.conduct = .no ∧ e.refutes check_97e01ac587f5_13.conduct = .yes) ∧
    (review check_97e01ac587f5_13 e = .conflict ↔ eligible check_97e01ac587f5_13 e ∧
      e.confirms check_97e01ac587f5_13.conduct = .yes ∧ e.refutes check_97e01ac587f5_13.conduct = .yes) :=
  outcomes check_97e01ac587f5_13 e
example : tests check_97e01ac587f5_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第二十八条（节选）　房地产价格评估应当遵循公正、公平、公开的原则，按照国家规定的技术标准和评估程序以基准地价、标定地价和各类房屋的重置价格为基础，参照当地市场价格进行。
应为事项正反记录核对
-/
def check_fbe7b8f32a14_28 : Rule :=
  ⟨"房地产价格评估", .duty, "遵循公正、公平、公开的原则，按照国家规定的技术标准和评估程序以基准地价、标定地价和各类房屋的重置价格为基础，参照当地市场价格进行"⟩
theorem rule_fbe7b8f32a14_28 (e : Evidence) :
    (review check_fbe7b8f32a14_28 e = present check_fbe7b8f32a14_28.mode ↔ eligible check_fbe7b8f32a14_28 e ∧
      e.confirms check_fbe7b8f32a14_28.conduct = .yes ∧ e.refutes check_fbe7b8f32a14_28.conduct = .no) ∧
    (review check_fbe7b8f32a14_28 e = absent check_fbe7b8f32a14_28.mode ↔ eligible check_fbe7b8f32a14_28 e ∧
      e.confirms check_fbe7b8f32a14_28.conduct = .no ∧ e.refutes check_fbe7b8f32a14_28.conduct = .yes) ∧
    (review check_fbe7b8f32a14_28 e = .conflict ↔ eligible check_fbe7b8f32a14_28 e ∧
      e.confirms check_fbe7b8f32a14_28.conduct = .yes ∧ e.refutes check_fbe7b8f32a14_28.conduct = .yes) :=
  outcomes check_fbe7b8f32a14_28 e
example : tests check_fbe7b8f32a14_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第二十四条（节选）　销售者应当建立并严格执行进货检查验收制度，对进货质量、标识、包装进行检查。
应为事项正反记录核对
-/
def check_21f017c20b8f_24 : Rule :=
  ⟨"销售者", .duty, "建立并严格执行进货检查验收制度，对进货质量、标识、包装进行检查"⟩
theorem rule_21f017c20b8f_24 (e : Evidence) :
    (review check_21f017c20b8f_24 e = present check_21f017c20b8f_24.mode ↔ eligible check_21f017c20b8f_24 e ∧
      e.confirms check_21f017c20b8f_24.conduct = .yes ∧ e.refutes check_21f017c20b8f_24.conduct = .no) ∧
    (review check_21f017c20b8f_24 e = absent check_21f017c20b8f_24.mode ↔ eligible check_21f017c20b8f_24 e ∧
      e.confirms check_21f017c20b8f_24.conduct = .no ∧ e.refutes check_21f017c20b8f_24.conduct = .yes) ∧
    (review check_21f017c20b8f_24 e = .conflict ↔ eligible check_21f017c20b8f_24 e ∧
      e.confirms check_21f017c20b8f_24.conduct = .yes ∧ e.refutes check_21f017c20b8f_24.conduct = .yes) :=
  outcomes check_21f017c20b8f_24 e
example : tests check_21f017c20b8f_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第四十八条（节选）　县级以上的地方各级人民代表大会有关专门委员会和常务委员会办事机构、工作机构，乡、民族乡、镇的人民代表大会主席团，应当创新代表建议、批评和意见的领办督办机制，通过调研、视察、开展满意度测评等多种方式，加强对代表建议、批评和意见的督促办理。
应为事项正反记录核对
-/
def check_934efe060df5_48 : Rule :=
  ⟨"县级以上的地方各级人民代表大会有关专门委员会和常务委员会办事机构、工作机构，乡、民族乡、镇的人民代表大会主席团，", .duty, "创新代表建议、批评和意见的领办督办机制，通过调研、视察、开展满意度测评等多种方式，加强对代表建议、批评和意见的督促办理"⟩
theorem rule_934efe060df5_48 (e : Evidence) :
    (review check_934efe060df5_48 e = present check_934efe060df5_48.mode ↔ eligible check_934efe060df5_48 e ∧
      e.confirms check_934efe060df5_48.conduct = .yes ∧ e.refutes check_934efe060df5_48.conduct = .no) ∧
    (review check_934efe060df5_48 e = absent check_934efe060df5_48.mode ↔ eligible check_934efe060df5_48 e ∧
      e.confirms check_934efe060df5_48.conduct = .no ∧ e.refutes check_934efe060df5_48.conduct = .yes) ∧
    (review check_934efe060df5_48 e = .conflict ↔ eligible check_934efe060df5_48 e ∧
      e.confirms check_934efe060df5_48.conduct = .yes ∧ e.refutes check_934efe060df5_48.conduct = .yes) :=
  outcomes check_934efe060df5_48 e
example : tests check_934efe060df5_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第二十五条（节选）　选举县级人民代表大会代表和乡级人民代表大会代表，应当分别划分选区。
应为事项正反记录核对
-/
def check_3f133be2ef77_25 : Rule :=
  ⟨"选举县级人民代表大会代表和乡级人民代表大会代表，", .duty, "分别划分选区"⟩
theorem rule_3f133be2ef77_25 (e : Evidence) :
    (review check_3f133be2ef77_25 e = present check_3f133be2ef77_25.mode ↔ eligible check_3f133be2ef77_25 e ∧
      e.confirms check_3f133be2ef77_25.conduct = .yes ∧ e.refutes check_3f133be2ef77_25.conduct = .no) ∧
    (review check_3f133be2ef77_25 e = absent check_3f133be2ef77_25.mode ↔ eligible check_3f133be2ef77_25 e ∧
      e.confirms check_3f133be2ef77_25.conduct = .no ∧ e.refutes check_3f133be2ef77_25.conduct = .yes) ∧
    (review check_3f133be2ef77_25 e = .conflict ↔ eligible check_3f133be2ef77_25 e ∧
      e.confirms check_3f133be2ef77_25.conduct = .yes ∧ e.refutes check_3f133be2ef77_25.conduct = .yes) :=
  outcomes check_3f133be2ef77_25 e
example : tests check_3f133be2ef77_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第三十六条（节选）　各政党、各人民团体和选民或者代表依法推荐的代表候选人，列入代表候选人名单，选举委员会或者人民代表大会主席团不得调换、增减。
禁止事项正反记录核对
-/
def check_3f133be2ef77_36 : Rule :=
  ⟨"各政党、各人民团体和选民或者代表依法推荐的代表候选人，列入代表候选人名单，选举委员会或者人民代表大会主席团", .ban, "调换、增减"⟩
theorem rule_3f133be2ef77_36 (e : Evidence) :
    (review check_3f133be2ef77_36 e = present check_3f133be2ef77_36.mode ↔ eligible check_3f133be2ef77_36 e ∧
      e.confirms check_3f133be2ef77_36.conduct = .yes ∧ e.refutes check_3f133be2ef77_36.conduct = .no) ∧
    (review check_3f133be2ef77_36 e = absent check_3f133be2ef77_36.mode ↔ eligible check_3f133be2ef77_36 e ∧
      e.confirms check_3f133be2ef77_36.conduct = .no ∧ e.refutes check_3f133be2ef77_36.conduct = .yes) ∧
    (review check_3f133be2ef77_36 e = .conflict ↔ eligible check_3f133be2ef77_36 e ∧
      e.confirms check_3f133be2ef77_36.conduct = .yes ∧ e.refutes check_3f133be2ef77_36.conduct = .yes) :=
  outcomes check_3f133be2ef77_36 e
example : tests check_3f133be2ef77_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第四十条（节选）　选举委员会或者人民代表大会主席团应当向选民或者代表介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_3f133be2ef77_40 : Rule :=
  ⟨"选举委员会或者人民代表大会主席团", .duty, "向选民或者代表介绍代表候选人的情况"⟩
theorem rule_3f133be2ef77_40 (e : Evidence) :
    (review check_3f133be2ef77_40 e = present check_3f133be2ef77_40.mode ↔ eligible check_3f133be2ef77_40 e ∧
      e.confirms check_3f133be2ef77_40.conduct = .yes ∧ e.refutes check_3f133be2ef77_40.conduct = .no) ∧
    (review check_3f133be2ef77_40 e = absent check_3f133be2ef77_40.mode ↔ eligible check_3f133be2ef77_40 e ∧
      e.confirms check_3f133be2ef77_40.conduct = .no ∧ e.refutes check_3f133be2ef77_40.conduct = .yes) ∧
    (review check_3f133be2ef77_40 e = .conflict ↔ eligible check_3f133be2ef77_40 e ∧
      e.confirms check_3f133be2ef77_40.conduct = .yes ∧ e.refutes check_3f133be2ef77_40.conduct = .yes) :=
  outcomes check_3f133be2ef77_40 e
example : tests check_3f133be2ef77_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第二十六条（节选）　人民政府应当在二个月内，将审议意见研究处理情况向常务委员会提出书面报告。
应为事项正反记录核对
-/
def check_29cdf146ee94_26 : Rule :=
  ⟨"人民政府", .duty, "在二个月内，将审议意见研究处理情况向常务委员会提出书面报告"⟩
theorem rule_29cdf146ee94_26 (e : Evidence) :
    (review check_29cdf146ee94_26 e = present check_29cdf146ee94_26.mode ↔ eligible check_29cdf146ee94_26 e ∧
      e.confirms check_29cdf146ee94_26.conduct = .yes ∧ e.refutes check_29cdf146ee94_26.conduct = .no) ∧
    (review check_29cdf146ee94_26 e = absent check_29cdf146ee94_26.mode ↔ eligible check_29cdf146ee94_26 e ∧
      e.confirms check_29cdf146ee94_26.conduct = .no ∧ e.refutes check_29cdf146ee94_26.conduct = .yes) ∧
    (review check_29cdf146ee94_26 e = .conflict ↔ eligible check_29cdf146ee94_26 e ∧
      e.confirms check_29cdf146ee94_26.conduct = .yes ∧ e.refutes check_29cdf146ee94_26.conduct = .yes) :=
  outcomes check_29cdf146ee94_26 e
example : tests check_29cdf146ee94_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第七条（节选）　排污单位必须在规定时限内完成削减任务。
应为事项正反记录核对
-/
def check_3bce4ed058a1_7 : Rule :=
  ⟨"排污单位", .duty, "在规定时限内完成削减任务"⟩
theorem rule_3bce4ed058a1_7 (e : Evidence) :
    (review check_3bce4ed058a1_7 e = present check_3bce4ed058a1_7.mode ↔ eligible check_3bce4ed058a1_7 e ∧
      e.confirms check_3bce4ed058a1_7.conduct = .yes ∧ e.refutes check_3bce4ed058a1_7.conduct = .no) ∧
    (review check_3bce4ed058a1_7 e = absent check_3bce4ed058a1_7.mode ↔ eligible check_3bce4ed058a1_7 e ∧
      e.confirms check_3bce4ed058a1_7.conduct = .no ∧ e.refutes check_3bce4ed058a1_7.conduct = .yes) ∧
    (review check_3bce4ed058a1_7 e = .conflict ↔ eligible check_3bce4ed058a1_7 e ∧
      e.confirms check_3bce4ed058a1_7.conduct = .yes ∧ e.refutes check_3bce4ed058a1_7.conduct = .yes) :=
  outcomes check_3bce4ed058a1_7 e
example : tests check_3bce4ed058a1_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第二条（节选）　国家机关、社会团体、企业事业单位、城乡基层群众性自治组织，应当采取必要措施，逐步完善保障妇女权益的各项制度，消除对妇女一切形式的歧视，保障妇女在政治、经济、文化、社会和家庭生活等各方面享有同男子平等的权利，保护妇女依法享有的特殊权益。
应为事项正反记录核对
-/
def check_dfad5a081c20_2 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、城乡基层群众性自治组织，", .duty, "采取必要措施，逐步完善保障妇女权益的各项制度，消除对妇女一切形式的歧视，保障妇女在政治、经济、文化、社会和家庭生活等各方面享有同男子平等的权利，保护妇女依法享有的特殊权益"⟩
theorem rule_dfad5a081c20_2 (e : Evidence) :
    (review check_dfad5a081c20_2 e = present check_dfad5a081c20_2.mode ↔ eligible check_dfad5a081c20_2 e ∧
      e.confirms check_dfad5a081c20_2.conduct = .yes ∧ e.refutes check_dfad5a081c20_2.conduct = .no) ∧
    (review check_dfad5a081c20_2 e = absent check_dfad5a081c20_2.mode ↔ eligible check_dfad5a081c20_2 e ∧
      e.confirms check_dfad5a081c20_2.conduct = .no ∧ e.refutes check_dfad5a081c20_2.conduct = .yes) ∧
    (review check_dfad5a081c20_2 e = .conflict ↔ eligible check_dfad5a081c20_2 e ∧
      e.confirms check_dfad5a081c20_2.conduct = .yes ∧ e.refutes check_dfad5a081c20_2.conduct = .yes) :=
  outcomes check_dfad5a081c20_2 e
example : tests check_dfad5a081c20_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第十九条（节选）　对生活困难的归侨、侨眷，各级人民政府应当广开就业门路，帮助解决困难。
应为事项正反记录核对
-/
def check_34be0b939556_19 : Rule :=
  ⟨"对生活困难的归侨、侨眷，各级人民政府", .duty, "广开就业门路，帮助解决困难"⟩
theorem rule_34be0b939556_19 (e : Evidence) :
    (review check_34be0b939556_19 e = present check_34be0b939556_19.mode ↔ eligible check_34be0b939556_19 e ∧
      e.confirms check_34be0b939556_19.conduct = .yes ∧ e.refutes check_34be0b939556_19.conduct = .no) ∧
    (review check_34be0b939556_19 e = absent check_34be0b939556_19.mode ↔ eligible check_34be0b939556_19 e ∧
      e.confirms check_34be0b939556_19.conduct = .no ∧ e.refutes check_34be0b939556_19.conduct = .yes) ∧
    (review check_34be0b939556_19 e = .conflict ↔ eligible check_34be0b939556_19 e ∧
      e.confirms check_34be0b939556_19.conduct = .yes ∧ e.refutes check_34be0b939556_19.conduct = .yes) :=
  outcomes check_34be0b939556_19 e
example : tests check_34be0b939556_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第九条（节选）　招标代理机构应当在招标人委托的范围内办理招标事宜，按国家和省有关规定标准或者合同约定收取费用。
应为事项正反记录核对
-/
def check_d9776e78a871_9 : Rule :=
  ⟨"招标代理机构", .duty, "在招标人委托的范围内办理招标事宜，按国家和省有关规定标准或者合同约定收取费用"⟩
theorem rule_d9776e78a871_9 (e : Evidence) :
    (review check_d9776e78a871_9 e = present check_d9776e78a871_9.mode ↔ eligible check_d9776e78a871_9 e ∧
      e.confirms check_d9776e78a871_9.conduct = .yes ∧ e.refutes check_d9776e78a871_9.conduct = .no) ∧
    (review check_d9776e78a871_9 e = absent check_d9776e78a871_9.mode ↔ eligible check_d9776e78a871_9 e ∧
      e.confirms check_d9776e78a871_9.conduct = .no ∧ e.refutes check_d9776e78a871_9.conduct = .yes) ∧
    (review check_d9776e78a871_9 e = .conflict ↔ eligible check_d9776e78a871_9 e ∧
      e.confirms check_d9776e78a871_9.conduct = .yes ∧ e.refutes check_d9776e78a871_9.conduct = .yes) :=
  outcomes check_d9776e78a871_9 e
example : tests check_d9776e78a871_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第二十五条（节选）　招标人应当在评标委员会推荐的中标候选人中确定排名第一的中标候选人为中标人。
应为事项正反记录核对
-/
def check_d9776e78a871_25 : Rule :=
  ⟨"招标人", .duty, "在评标委员会推荐的中标候选人中确定排名第一的中标候选人为中标人"⟩
theorem rule_d9776e78a871_25 (e : Evidence) :
    (review check_d9776e78a871_25 e = present check_d9776e78a871_25.mode ↔ eligible check_d9776e78a871_25 e ∧
      e.confirms check_d9776e78a871_25.conduct = .yes ∧ e.refutes check_d9776e78a871_25.conduct = .no) ∧
    (review check_d9776e78a871_25 e = absent check_d9776e78a871_25.mode ↔ eligible check_d9776e78a871_25 e ∧
      e.confirms check_d9776e78a871_25.conduct = .no ∧ e.refutes check_d9776e78a871_25.conduct = .yes) ∧
    (review check_d9776e78a871_25 e = .conflict ↔ eligible check_d9776e78a871_25 e ∧
      e.confirms check_d9776e78a871_25.conduct = .yes ∧ e.refutes check_d9776e78a871_25.conduct = .yes) :=
  outcomes check_d9776e78a871_25 e
example : tests check_d9776e78a871_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第十条（节选）　县级以上人民政府及其文物行政部门和其他有关部门，应当对文物保护事业做出突出贡献的组织和个人，给予表彰或者奖励。
应为事项正反记录核对
-/
def check_b050fcd417b2_10 : Rule :=
  ⟨"县级以上人民政府及其文物行政部门和其他有关部门，", .duty, "对文物保护事业做出突出贡献的组织和个人，给予表彰或者奖励"⟩
theorem rule_b050fcd417b2_10 (e : Evidence) :
    (review check_b050fcd417b2_10 e = present check_b050fcd417b2_10.mode ↔ eligible check_b050fcd417b2_10 e ∧
      e.confirms check_b050fcd417b2_10.conduct = .yes ∧ e.refutes check_b050fcd417b2_10.conduct = .no) ∧
    (review check_b050fcd417b2_10 e = absent check_b050fcd417b2_10.mode ↔ eligible check_b050fcd417b2_10 e ∧
      e.confirms check_b050fcd417b2_10.conduct = .no ∧ e.refutes check_b050fcd417b2_10.conduct = .yes) ∧
    (review check_b050fcd417b2_10 e = .conflict ↔ eligible check_b050fcd417b2_10 e ∧
      e.confirms check_b050fcd417b2_10.conduct = .yes ∧ e.refutes check_b050fcd417b2_10.conduct = .yes) :=
  outcomes check_b050fcd417b2_10 e
example : tests check_b050fcd417b2_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第三十二条（节选）　取水单位应当执行年度水量分配方案和调度计划。
应为事项正反记录核对
-/
def check_df3cae04d503_32 : Rule :=
  ⟨"取水单位", .duty, "执行年度水量分配方案和调度计划"⟩
theorem rule_df3cae04d503_32 (e : Evidence) :
    (review check_df3cae04d503_32 e = present check_df3cae04d503_32.mode ↔ eligible check_df3cae04d503_32 e ∧
      e.confirms check_df3cae04d503_32.conduct = .yes ∧ e.refutes check_df3cae04d503_32.conduct = .no) ∧
    (review check_df3cae04d503_32 e = absent check_df3cae04d503_32.mode ↔ eligible check_df3cae04d503_32 e ∧
      e.confirms check_df3cae04d503_32.conduct = .no ∧ e.refutes check_df3cae04d503_32.conduct = .yes) ∧
    (review check_df3cae04d503_32 e = .conflict ↔ eligible check_df3cae04d503_32 e ∧
      e.confirms check_df3cae04d503_32.conduct = .yes ∧ e.refutes check_df3cae04d503_32.conduct = .yes) :=
  outcomes check_df3cae04d503_32 e
example : tests check_df3cae04d503_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第二十条（节选）　凭证从事捕捞生产的单位和个人，必须按照捕捞许可证规定的作业类型、场所、时限、渔具、渔法及捕捞限额作业。
应为事项正反记录核对
-/
def check_a0f29f0a6fec_20 : Rule :=
  ⟨"凭证从事捕捞生产的单位和个人，", .duty, "按照捕捞许可证规定的作业类型、场所、时限、渔具、渔法及捕捞限额作业"⟩
theorem rule_a0f29f0a6fec_20 (e : Evidence) :
    (review check_a0f29f0a6fec_20 e = present check_a0f29f0a6fec_20.mode ↔ eligible check_a0f29f0a6fec_20 e ∧
      e.confirms check_a0f29f0a6fec_20.conduct = .yes ∧ e.refutes check_a0f29f0a6fec_20.conduct = .no) ∧
    (review check_a0f29f0a6fec_20 e = absent check_a0f29f0a6fec_20.mode ↔ eligible check_a0f29f0a6fec_20 e ∧
      e.confirms check_a0f29f0a6fec_20.conduct = .no ∧ e.refutes check_a0f29f0a6fec_20.conduct = .yes) ∧
    (review check_a0f29f0a6fec_20 e = .conflict ↔ eligible check_a0f29f0a6fec_20 e ∧
      e.confirms check_a0f29f0a6fec_20.conduct = .yes ∧ e.refutes check_a0f29f0a6fec_20.conduct = .yes) :=
  outcomes check_a0f29f0a6fec_20 e
example : tests check_a0f29f0a6fec_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第三十五条（节选）　根据渔业资源情况，经省人民政府批准，省渔业行政主管部门可以宣布封湖、禁捕。
可选事项正反记录核对
-/
def check_a0f29f0a6fec_35 : Rule :=
  ⟨"根据渔业资源情况，经省人民政府批准，省渔业行政主管部门", .choice, "宣布封湖、禁捕"⟩
theorem rule_a0f29f0a6fec_35 (e : Evidence) :
    (review check_a0f29f0a6fec_35 e = present check_a0f29f0a6fec_35.mode ↔ eligible check_a0f29f0a6fec_35 e ∧
      e.confirms check_a0f29f0a6fec_35.conduct = .yes ∧ e.refutes check_a0f29f0a6fec_35.conduct = .no) ∧
    (review check_a0f29f0a6fec_35 e = absent check_a0f29f0a6fec_35.mode ↔ eligible check_a0f29f0a6fec_35 e ∧
      e.confirms check_a0f29f0a6fec_35.conduct = .no ∧ e.refutes check_a0f29f0a6fec_35.conduct = .yes) ∧
    (review check_a0f29f0a6fec_35 e = .conflict ↔ eligible check_a0f29f0a6fec_35 e ∧
      e.confirms check_a0f29f0a6fec_35.conduct = .yes ∧ e.refutes check_a0f29f0a6fec_35.conduct = .yes) :=
  outcomes check_a0f29f0a6fec_35 e
example : tests check_a0f29f0a6fec_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第二十六条（节选）　草原建设项目应当依据草原保护、建设、利用规划实施，防治草原退化、沙化和水土流失。
应为事项正反记录核对
-/
def check_d4ff5d87c899_26 : Rule :=
  ⟨"草原建设项目", .duty, "依据草原保护、建设、利用规划实施，防治草原退化、沙化和水土流失"⟩
theorem rule_d4ff5d87c899_26 (e : Evidence) :
    (review check_d4ff5d87c899_26 e = present check_d4ff5d87c899_26.mode ↔ eligible check_d4ff5d87c899_26 e ∧
      e.confirms check_d4ff5d87c899_26.conduct = .yes ∧ e.refutes check_d4ff5d87c899_26.conduct = .no) ∧
    (review check_d4ff5d87c899_26 e = absent check_d4ff5d87c899_26.mode ↔ eligible check_d4ff5d87c899_26 e ∧
      e.confirms check_d4ff5d87c899_26.conduct = .no ∧ e.refutes check_d4ff5d87c899_26.conduct = .yes) ∧
    (review check_d4ff5d87c899_26 e = .conflict ↔ eligible check_d4ff5d87c899_26 e ∧
      e.confirms check_d4ff5d87c899_26.conduct = .yes ∧ e.refutes check_d4ff5d87c899_26.conduct = .yes) :=
  outcomes check_d4ff5d87c899_26 e
example : tests check_d4ff5d87c899_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第三条（节选）　枸杞产业发展应当坚持生态保护第一、绿色发展，市场主导、品牌引领，创新驱动、产业融合的原则。
应为事项正反记录核对
-/
def check_bc22e5c01edd_3 : Rule :=
  ⟨"枸杞产业发展", .duty, "坚持生态保护第一、绿色发展，市场主导、品牌引领，创新驱动、产业融合的原则"⟩
theorem rule_bc22e5c01edd_3 (e : Evidence) :
    (review check_bc22e5c01edd_3 e = present check_bc22e5c01edd_3.mode ↔ eligible check_bc22e5c01edd_3 e ∧
      e.confirms check_bc22e5c01edd_3.conduct = .yes ∧ e.refutes check_bc22e5c01edd_3.conduct = .no) ∧
    (review check_bc22e5c01edd_3 e = absent check_bc22e5c01edd_3.mode ↔ eligible check_bc22e5c01edd_3 e ∧
      e.confirms check_bc22e5c01edd_3.conduct = .no ∧ e.refutes check_bc22e5c01edd_3.conduct = .yes) ∧
    (review check_bc22e5c01edd_3 e = .conflict ↔ eligible check_bc22e5c01edd_3 e ∧
      e.confirms check_bc22e5c01edd_3.conduct = .yes ∧ e.refutes check_bc22e5c01edd_3.conduct = .yes) :=
  outcomes check_bc22e5c01edd_3 e
example : tests check_bc22e5c01edd_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第十一条（节选）　档案馆和机关、团体、企业事业单位和其他组织应当围绕铸牢中华民族共同体意识，全面收集反映民族团结进步创建、民族文化传承发展、各民族交往交流交融等方面的档案资料。
应为事项正反记录核对
-/
def check_fe9300b3a859_11 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位和其他组织", .duty, "围绕铸牢中华民族共同体意识，全面收集反映民族团结进步创建、民族文化传承发展、各民族交往交流交融等方面的档案资料"⟩
theorem rule_fe9300b3a859_11 (e : Evidence) :
    (review check_fe9300b3a859_11 e = present check_fe9300b3a859_11.mode ↔ eligible check_fe9300b3a859_11 e ∧
      e.confirms check_fe9300b3a859_11.conduct = .yes ∧ e.refutes check_fe9300b3a859_11.conduct = .no) ∧
    (review check_fe9300b3a859_11 e = absent check_fe9300b3a859_11.mode ↔ eligible check_fe9300b3a859_11 e ∧
      e.confirms check_fe9300b3a859_11.conduct = .no ∧ e.refutes check_fe9300b3a859_11.conduct = .yes) ∧
    (review check_fe9300b3a859_11 e = .conflict ↔ eligible check_fe9300b3a859_11 e ∧
      e.confirms check_fe9300b3a859_11.conduct = .yes ∧ e.refutes check_fe9300b3a859_11.conduct = .yes) :=
  outcomes check_fe9300b3a859_11 e
example : tests check_fe9300b3a859_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第三十三条（节选）　对在省级以上文艺演出和体育比赛中获奖的残疾人组织或者个人，应当给予表彰和奖励。
应为事项正反记录核对
-/
def check_73df013f4bfe_33 : Rule :=
  ⟨"对在省级以上文艺演出和体育比赛中获奖的残疾人组织或者个人，", .duty, "给予表彰和奖励"⟩
theorem rule_73df013f4bfe_33 (e : Evidence) :
    (review check_73df013f4bfe_33 e = present check_73df013f4bfe_33.mode ↔ eligible check_73df013f4bfe_33 e ∧
      e.confirms check_73df013f4bfe_33.conduct = .yes ∧ e.refutes check_73df013f4bfe_33.conduct = .no) ∧
    (review check_73df013f4bfe_33 e = absent check_73df013f4bfe_33.mode ↔ eligible check_73df013f4bfe_33 e ∧
      e.confirms check_73df013f4bfe_33.conduct = .no ∧ e.refutes check_73df013f4bfe_33.conduct = .yes) ∧
    (review check_73df013f4bfe_33 e = .conflict ↔ eligible check_73df013f4bfe_33 e ∧
      e.confirms check_73df013f4bfe_33.conduct = .yes ∧ e.refutes check_73df013f4bfe_33.conduct = .yes) :=
  outcomes check_73df013f4bfe_33 e
example : tests check_73df013f4bfe_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第三十七条（节选）　县级以上人民政府和有关部门应当对失去生活自理能力的智力、精神和重度残疾人实施居家安养或者集中供养。
应为事项正反记录核对
-/
def check_73df013f4bfe_37 : Rule :=
  ⟨"县级以上人民政府和有关部门", .duty, "对失去生活自理能力的智力、精神和重度残疾人实施居家安养或者集中供养"⟩
theorem rule_73df013f4bfe_37 (e : Evidence) :
    (review check_73df013f4bfe_37 e = present check_73df013f4bfe_37.mode ↔ eligible check_73df013f4bfe_37 e ∧
      e.confirms check_73df013f4bfe_37.conduct = .yes ∧ e.refutes check_73df013f4bfe_37.conduct = .no) ∧
    (review check_73df013f4bfe_37 e = absent check_73df013f4bfe_37.mode ↔ eligible check_73df013f4bfe_37 e ∧
      e.confirms check_73df013f4bfe_37.conduct = .no ∧ e.refutes check_73df013f4bfe_37.conduct = .yes) ∧
    (review check_73df013f4bfe_37 e = .conflict ↔ eligible check_73df013f4bfe_37 e ∧
      e.confirms check_73df013f4bfe_37.conduct = .yes ∧ e.refutes check_73df013f4bfe_37.conduct = .yes) :=
  outcomes check_73df013f4bfe_37 e
example : tests check_73df013f4bfe_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文节选
第二十条（节选）　对任何干涉法律援助人员履行职责的行为，法律援助人员有权拒绝，并按照规定如实记录和报告。
权利行使正反记录核对
-/
def check_b5aace081283_20 : Rule :=
  ⟨"对任何干涉法律援助人员履行职责的行为，法律援助人员", .right, "拒绝，并按照规定如实记录和报告"⟩
theorem rule_b5aace081283_20 (e : Evidence) :
    (review check_b5aace081283_20 e = present check_b5aace081283_20.mode ↔ eligible check_b5aace081283_20 e ∧
      e.confirms check_b5aace081283_20.conduct = .yes ∧ e.refutes check_b5aace081283_20.conduct = .no) ∧
    (review check_b5aace081283_20 e = absent check_b5aace081283_20.mode ↔ eligible check_b5aace081283_20 e ∧
      e.confirms check_b5aace081283_20.conduct = .no ∧ e.refutes check_b5aace081283_20.conduct = .yes) ∧
    (review check_b5aace081283_20 e = .conflict ↔ eligible check_b5aace081283_20 e ∧
      e.confirms check_b5aace081283_20.conduct = .yes ∧ e.refutes check_b5aace081283_20.conduct = .yes) :=
  outcomes check_b5aace081283_20 e
example : tests check_b5aace081283_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第七条（节选）　国家安全机关应当书面告知申请人依法申请涉及国家安全事项的建设项目许可。
应为事项正反记录核对
-/
def check_74002ef5e9ea_7 : Rule :=
  ⟨"国家安全机关", .duty, "书面告知申请人依法申请涉及国家安全事项的建设项目许可"⟩
theorem rule_74002ef5e9ea_7 (e : Evidence) :
    (review check_74002ef5e9ea_7 e = present check_74002ef5e9ea_7.mode ↔ eligible check_74002ef5e9ea_7 e ∧
      e.confirms check_74002ef5e9ea_7.conduct = .yes ∧ e.refutes check_74002ef5e9ea_7.conduct = .no) ∧
    (review check_74002ef5e9ea_7 e = absent check_74002ef5e9ea_7.mode ↔ eligible check_74002ef5e9ea_7 e ∧
      e.confirms check_74002ef5e9ea_7.conduct = .no ∧ e.refutes check_74002ef5e9ea_7.conduct = .yes) ∧
    (review check_74002ef5e9ea_7 e = .conflict ↔ eligible check_74002ef5e9ea_7 e ∧
      e.confirms check_74002ef5e9ea_7.conduct = .yes ∧ e.refutes check_74002ef5e9ea_7.conduct = .yes) :=
  outcomes check_74002ef5e9ea_7 e
example : tests check_74002ef5e9ea_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第三条（节选）　清洁能源产业发展应当坚持生态保护第一、绿色发展，规划引领、统筹发展，创新驱动、高效发展，民生为重、共享发展。
应为事项正反记录核对
-/
def check_949359fca10f_3 : Rule :=
  ⟨"清洁能源产业发展", .duty, "坚持生态保护第一、绿色发展，规划引领、统筹发展，创新驱动、高效发展，民生为重、共享发展"⟩
theorem rule_949359fca10f_3 (e : Evidence) :
    (review check_949359fca10f_3 e = present check_949359fca10f_3.mode ↔ eligible check_949359fca10f_3 e ∧
      e.confirms check_949359fca10f_3.conduct = .yes ∧ e.refutes check_949359fca10f_3.conduct = .no) ∧
    (review check_949359fca10f_3 e = absent check_949359fca10f_3.mode ↔ eligible check_949359fca10f_3 e ∧
      e.confirms check_949359fca10f_3.conduct = .no ∧ e.refutes check_949359fca10f_3.conduct = .yes) ∧
    (review check_949359fca10f_3 e = .conflict ↔ eligible check_949359fca10f_3 e ∧
      e.confirms check_949359fca10f_3.conduct = .yes ∧ e.refutes check_949359fca10f_3.conduct = .yes) :=
  outcomes check_949359fca10f_3 e
example : tests check_949359fca10f_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第四十四条（节选）　物业服务企业承接物业前，应当与建设单位按照国家相关规定和前期物业服务合同的约定，共同对物业的共有部分及其附属设施设备进行查验，并由双方签字确认查验记录。
应为事项正反记录核对
-/
def check_e5747f0801cf_44 : Rule :=
  ⟨"物业服务企业承接物业前，", .duty, "与建设单位按照国家相关规定和前期物业服务合同的约定，共同对物业的共有部分及其附属设施设备进行查验，并由双方签字确认查验记录"⟩
theorem rule_e5747f0801cf_44 (e : Evidence) :
    (review check_e5747f0801cf_44 e = present check_e5747f0801cf_44.mode ↔ eligible check_e5747f0801cf_44 e ∧
      e.confirms check_e5747f0801cf_44.conduct = .yes ∧ e.refutes check_e5747f0801cf_44.conduct = .no) ∧
    (review check_e5747f0801cf_44 e = absent check_e5747f0801cf_44.mode ↔ eligible check_e5747f0801cf_44 e ∧
      e.confirms check_e5747f0801cf_44.conduct = .no ∧ e.refutes check_e5747f0801cf_44.conduct = .yes) ∧
    (review check_e5747f0801cf_44 e = .conflict ↔ eligible check_e5747f0801cf_44 e ∧
      e.confirms check_e5747f0801cf_44.conduct = .yes ∧ e.refutes check_e5747f0801cf_44.conduct = .yes) :=
  outcomes check_e5747f0801cf_44 e
example : tests check_e5747f0801cf_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第三条（节选）　生态环境保护应当牢固树立绿水青山就是金山银山的理念，坚持生态保护优先，坚持人与自然和谐共生，统筹山水林田湖草沙冰系统治理，坚持预防为主、综合治理、公众参与、损害担责的原则。
应为事项正反记录核对
-/
def check_d11045ed66cf_3 : Rule :=
  ⟨"生态环境保护", .duty, "牢固树立绿水青山就是金山银山的理念，坚持生态保护优先，坚持人与自然和谐共生，统筹山水林田湖草沙冰系统治理，坚持预防为主、综合治理、公众参与、损害担责的原则"⟩
theorem rule_d11045ed66cf_3 (e : Evidence) :
    (review check_d11045ed66cf_3 e = present check_d11045ed66cf_3.mode ↔ eligible check_d11045ed66cf_3 e ∧
      e.confirms check_d11045ed66cf_3.conduct = .yes ∧ e.refutes check_d11045ed66cf_3.conduct = .no) ∧
    (review check_d11045ed66cf_3 e = absent check_d11045ed66cf_3.mode ↔ eligible check_d11045ed66cf_3 e ∧
      e.confirms check_d11045ed66cf_3.conduct = .no ∧ e.refutes check_d11045ed66cf_3.conduct = .yes) ∧
    (review check_d11045ed66cf_3 e = .conflict ↔ eligible check_d11045ed66cf_3 e ∧
      e.confirms check_d11045ed66cf_3.conduct = .yes ∧ e.refutes check_d11045ed66cf_3.conduct = .yes) :=
  outcomes check_d11045ed66cf_3 e
example : tests check_d11045ed66cf_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第二十一条（节选）　省人民政府生态环境主管部门应当会同有关部门督促被约谈地区的人民政府或者产业园区落实约谈要求，并对整改情况进行监督检查。
应为事项正反记录核对
-/
def check_d11045ed66cf_21 : Rule :=
  ⟨"省人民政府生态环境主管部门", .duty, "会同有关部门督促被约谈地区的人民政府或者产业园区落实约谈要求，并对整改情况进行监督检查"⟩
theorem rule_d11045ed66cf_21 (e : Evidence) :
    (review check_d11045ed66cf_21 e = present check_d11045ed66cf_21.mode ↔ eligible check_d11045ed66cf_21 e ∧
      e.confirms check_d11045ed66cf_21.conduct = .yes ∧ e.refutes check_d11045ed66cf_21.conduct = .no) ∧
    (review check_d11045ed66cf_21 e = absent check_d11045ed66cf_21.mode ↔ eligible check_d11045ed66cf_21 e ∧
      e.confirms check_d11045ed66cf_21.conduct = .no ∧ e.refutes check_d11045ed66cf_21.conduct = .yes) ∧
    (review check_d11045ed66cf_21 e = .conflict ↔ eligible check_d11045ed66cf_21 e ∧
      e.confirms check_d11045ed66cf_21.conduct = .yes ∧ e.refutes check_d11045ed66cf_21.conduct = .yes) :=
  outcomes check_d11045ed66cf_21 e
example : tests check_d11045ed66cf_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第三条（节选）　盐湖资源是国家战略性资源，属于国家所有，任何组织或者个人不得侵占或者破坏。
禁止事项正反记录核对
-/
def check_39a728ffefc6_3 : Rule :=
  ⟨"盐湖资源是国家战略性资源，属于国家所有，任何组织或者个人", .ban, "侵占或者破坏"⟩
theorem rule_39a728ffefc6_3 (e : Evidence) :
    (review check_39a728ffefc6_3 e = present check_39a728ffefc6_3.mode ↔ eligible check_39a728ffefc6_3 e ∧
      e.confirms check_39a728ffefc6_3.conduct = .yes ∧ e.refutes check_39a728ffefc6_3.conduct = .no) ∧
    (review check_39a728ffefc6_3 e = absent check_39a728ffefc6_3.mode ↔ eligible check_39a728ffefc6_3 e ∧
      e.confirms check_39a728ffefc6_3.conduct = .no ∧ e.refutes check_39a728ffefc6_3.conduct = .yes) ∧
    (review check_39a728ffefc6_3 e = .conflict ↔ eligible check_39a728ffefc6_3 e ∧
      e.confirms check_39a728ffefc6_3.conduct = .yes ∧ e.refutes check_39a728ffefc6_3.conduct = .yes) :=
  outcomes check_39a728ffefc6_3 e
example : tests check_39a728ffefc6_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第四条（节选）　盐湖产业高质量发展应当坚持生态保护第一、绿色发展，创新驱动、提质发展，合理布局、集群发展，开放合作、互利发展。
应为事项正反记录核对
-/
def check_39a728ffefc6_4 : Rule :=
  ⟨"盐湖产业高质量发展", .duty, "坚持生态保护第一、绿色发展，创新驱动、提质发展，合理布局、集群发展，开放合作、互利发展"⟩
theorem rule_39a728ffefc6_4 (e : Evidence) :
    (review check_39a728ffefc6_4 e = present check_39a728ffefc6_4.mode ↔ eligible check_39a728ffefc6_4 e ∧
      e.confirms check_39a728ffefc6_4.conduct = .yes ∧ e.refutes check_39a728ffefc6_4.conduct = .no) ∧
    (review check_39a728ffefc6_4 e = absent check_39a728ffefc6_4.mode ↔ eligible check_39a728ffefc6_4 e ∧
      e.confirms check_39a728ffefc6_4.conduct = .no ∧ e.refutes check_39a728ffefc6_4.conduct = .yes) ∧
    (review check_39a728ffefc6_4 e = .conflict ↔ eligible check_39a728ffefc6_4 e ∧
      e.confirms check_39a728ffefc6_4.conduct = .yes ∧ e.refutes check_39a728ffefc6_4.conduct = .yes) :=
  outcomes check_39a728ffefc6_4 e
example : tests check_39a728ffefc6_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第三十三条（节选）　县级以上人民政府鼓励支持农牧业技术推广机构建设科技成果示范、推广基地，推广先进适用的技术成果，农业农村、科学技术行政部门应当给予指导和帮助。
应为事项正反记录核对
-/
def check_522700cae99f_33 : Rule :=
  ⟨"县级以上人民政府鼓励支持农牧业技术推广机构建设科技成果示范、推广基地，推广先进适用的技术成果，农业农村、科学技术行政部门", .duty, "给予指导和帮助"⟩
theorem rule_522700cae99f_33 (e : Evidence) :
    (review check_522700cae99f_33 e = present check_522700cae99f_33.mode ↔ eligible check_522700cae99f_33 e ∧
      e.confirms check_522700cae99f_33.conduct = .yes ∧ e.refutes check_522700cae99f_33.conduct = .no) ∧
    (review check_522700cae99f_33 e = absent check_522700cae99f_33.mode ↔ eligible check_522700cae99f_33 e ∧
      e.confirms check_522700cae99f_33.conduct = .no ∧ e.refutes check_522700cae99f_33.conduct = .yes) ∧
    (review check_522700cae99f_33 e = .conflict ↔ eligible check_522700cae99f_33 e ∧
      e.confirms check_522700cae99f_33.conduct = .yes ∧ e.refutes check_522700cae99f_33.conduct = .yes) :=
  outcomes check_522700cae99f_33 e
example : tests check_522700cae99f_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第十六条（节选）　行政机构可以对其内设机构的设立、撤销、合并方案提出建议。
可选事项正反记录核对
-/
def check_889904a46535_16 : Rule :=
  ⟨"行政机构", .choice, "对其内设机构的设立、撤销、合并方案提出建议"⟩
theorem rule_889904a46535_16 (e : Evidence) :
    (review check_889904a46535_16 e = present check_889904a46535_16.mode ↔ eligible check_889904a46535_16 e ∧
      e.confirms check_889904a46535_16.conduct = .yes ∧ e.refutes check_889904a46535_16.conduct = .no) ∧
    (review check_889904a46535_16 e = absent check_889904a46535_16.mode ↔ eligible check_889904a46535_16 e ∧
      e.confirms check_889904a46535_16.conduct = .no ∧ e.refutes check_889904a46535_16.conduct = .yes) ∧
    (review check_889904a46535_16 e = .conflict ↔ eligible check_889904a46535_16 e ∧
      e.confirms check_889904a46535_16.conduct = .yes ∧ e.refutes check_889904a46535_16.conduct = .yes) :=
  outcomes check_889904a46535_16 e
example : tests check_889904a46535_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第十一条（节选）　委托实施行政许可应当采取书面形式，并向社会公布。
应为事项正反记录核对
-/
def check_3b67ee5ada2f_11 : Rule :=
  ⟨"委托实施行政许可", .duty, "采取书面形式，并向社会公布"⟩
theorem rule_3b67ee5ada2f_11 (e : Evidence) :
    (review check_3b67ee5ada2f_11 e = present check_3b67ee5ada2f_11.mode ↔ eligible check_3b67ee5ada2f_11 e ∧
      e.confirms check_3b67ee5ada2f_11.conduct = .yes ∧ e.refutes check_3b67ee5ada2f_11.conduct = .no) ∧
    (review check_3b67ee5ada2f_11 e = absent check_3b67ee5ada2f_11.mode ↔ eligible check_3b67ee5ada2f_11 e ∧
      e.confirms check_3b67ee5ada2f_11.conduct = .no ∧ e.refutes check_3b67ee5ada2f_11.conduct = .yes) ∧
    (review check_3b67ee5ada2f_11 e = .conflict ↔ eligible check_3b67ee5ada2f_11 e ∧
      e.confirms check_3b67ee5ada2f_11.conduct = .yes ∧ e.refutes check_3b67ee5ada2f_11.conduct = .yes) :=
  outcomes check_3b67ee5ada2f_11 e
example : tests check_3b67ee5ada2f_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第二十一条（节选）　收到报告的部门应当进行登记，出具接收凭证并及时组织调查核实，将核实结果向上一级人民政府地震工作主管部门报告。
应为事项正反记录核对
-/
def check_53400582515a_21 : Rule :=
  ⟨"收到报告的部门", .duty, "进行登记，出具接收凭证并及时组织调查核实，将核实结果向上一级人民政府地震工作主管部门报告"⟩
theorem rule_53400582515a_21 (e : Evidence) :
    (review check_53400582515a_21 e = present check_53400582515a_21.mode ↔ eligible check_53400582515a_21 e ∧
      e.confirms check_53400582515a_21.conduct = .yes ∧ e.refutes check_53400582515a_21.conduct = .no) ∧
    (review check_53400582515a_21 e = absent check_53400582515a_21.mode ↔ eligible check_53400582515a_21 e ∧
      e.confirms check_53400582515a_21.conduct = .no ∧ e.refutes check_53400582515a_21.conduct = .yes) ∧
    (review check_53400582515a_21 e = .conflict ↔ eligible check_53400582515a_21 e ∧
      e.confirms check_53400582515a_21.conduct = .yes ∧ e.refutes check_53400582515a_21.conduct = .yes) :=
  outcomes check_53400582515a_21 e
example : tests check_53400582515a_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第二十四条（节选）　在预算执行中，县级以上人民政府财政部门应当按季度向本级人民代表大会财政经济委员会通报接受上级转移支付的情况。
应为事项正反记录核对
-/
def check_0da8de37db15_24 : Rule :=
  ⟨"在预算执行中，县级以上人民政府财政部门", .duty, "按季度向本级人民代表大会财政经济委员会通报接受上级转移支付的情况"⟩
theorem rule_0da8de37db15_24 (e : Evidence) :
    (review check_0da8de37db15_24 e = present check_0da8de37db15_24.mode ↔ eligible check_0da8de37db15_24 e ∧
      e.confirms check_0da8de37db15_24.conduct = .yes ∧ e.refutes check_0da8de37db15_24.conduct = .no) ∧
    (review check_0da8de37db15_24 e = absent check_0da8de37db15_24.mode ↔ eligible check_0da8de37db15_24 e ∧
      e.confirms check_0da8de37db15_24.conduct = .no ∧ e.refutes check_0da8de37db15_24.conduct = .yes) ∧
    (review check_0da8de37db15_24 e = .conflict ↔ eligible check_0da8de37db15_24 e ∧
      e.confirms check_0da8de37db15_24.conduct = .yes ∧ e.refutes check_0da8de37db15_24.conduct = .yes) :=
  outcomes check_0da8de37db15_24 e
example : tests check_0da8de37db15_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第三条（节选）　预算绩效管理应当坚持总体设计、统筹兼顾，全面推进、突出重点，科学规范、公开透明，权责对等、约束有力的原则。
应为事项正反记录核对
-/
def check_90d2ae39de53_3 : Rule :=
  ⟨"预算绩效管理", .duty, "坚持总体设计、统筹兼顾，全面推进、突出重点，科学规范、公开透明，权责对等、约束有力的原则"⟩
theorem rule_90d2ae39de53_3 (e : Evidence) :
    (review check_90d2ae39de53_3 e = present check_90d2ae39de53_3.mode ↔ eligible check_90d2ae39de53_3 e ∧
      e.confirms check_90d2ae39de53_3.conduct = .yes ∧ e.refutes check_90d2ae39de53_3.conduct = .no) ∧
    (review check_90d2ae39de53_3 e = absent check_90d2ae39de53_3.mode ↔ eligible check_90d2ae39de53_3 e ∧
      e.confirms check_90d2ae39de53_3.conduct = .no ∧ e.refutes check_90d2ae39de53_3.conduct = .yes) ∧
    (review check_90d2ae39de53_3 e = .conflict ↔ eligible check_90d2ae39de53_3 e ∧
      e.confirms check_90d2ae39de53_3.conduct = .yes ∧ e.refutes check_90d2ae39de53_3.conduct = .yes) :=
  outcomes check_90d2ae39de53_3 e
example : tests check_90d2ae39de53_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第十二条（节选）　高原美丽城镇建设应当从城镇风貌、建筑风格、景观设计等方面，突出高原自然特色、地域文化特征，构建地域特点鲜明、历史文化传承、高原山水城相融的美丽城镇。
应为事项正反记录核对
-/
def check_c25e3eea7ada_12 : Rule :=
  ⟨"高原美丽城镇建设", .duty, "从城镇风貌、建筑风格、景观设计等方面，突出高原自然特色、地域文化特征，构建地域特点鲜明、历史文化传承、高原山水城相融的美丽城镇"⟩
theorem rule_c25e3eea7ada_12 (e : Evidence) :
    (review check_c25e3eea7ada_12 e = present check_c25e3eea7ada_12.mode ↔ eligible check_c25e3eea7ada_12 e ∧
      e.confirms check_c25e3eea7ada_12.conduct = .yes ∧ e.refutes check_c25e3eea7ada_12.conduct = .no) ∧
    (review check_c25e3eea7ada_12 e = absent check_c25e3eea7ada_12.mode ↔ eligible check_c25e3eea7ada_12 e ∧
      e.confirms check_c25e3eea7ada_12.conduct = .no ∧ e.refutes check_c25e3eea7ada_12.conduct = .yes) ∧
    (review check_c25e3eea7ada_12 e = .conflict ↔ eligible check_c25e3eea7ada_12 e ∧
      e.confirms check_c25e3eea7ada_12.conduct = .yes ∧ e.refutes check_c25e3eea7ada_12.conduct = .yes) :=
  outcomes check_c25e3eea7ada_12 e
example : tests check_c25e3eea7ada_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
