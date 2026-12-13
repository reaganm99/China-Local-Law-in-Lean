import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第四十二条（节选）　供热企业应当在接到检测申请后二十四小时内到达现场检测。
应为事项正反记录核对
-/
def check_bc7809cddabc_42 : Rule :=
  ⟨"供热企业", .duty, "在接到检测申请后二十四小时内到达现场检测"⟩
theorem rule_bc7809cddabc_42 (e : Evidence) :
    (review check_bc7809cddabc_42 e = present check_bc7809cddabc_42.mode ↔ eligible check_bc7809cddabc_42 e ∧
      e.confirms check_bc7809cddabc_42.conduct = .yes ∧ e.refutes check_bc7809cddabc_42.conduct = .no) ∧
    (review check_bc7809cddabc_42 e = absent check_bc7809cddabc_42.mode ↔ eligible check_bc7809cddabc_42 e ∧
      e.confirms check_bc7809cddabc_42.conduct = .no ∧ e.refutes check_bc7809cddabc_42.conduct = .yes) ∧
    (review check_bc7809cddabc_42 e = .conflict ↔ eligible check_bc7809cddabc_42 e ∧
      e.confirms check_bc7809cddabc_42.conduct = .yes ∧ e.refutes check_bc7809cddabc_42.conduct = .yes) :=
  outcomes check_bc7809cddabc_42 e
example : tests check_bc7809cddabc_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第三十八条（节选）　城镇道路、公共场地清扫保洁和城镇生活垃圾清扫、收集、运输、处理实行市场化运作、专业化经营，环境卫生责任单位可以委托专业服务企业经营。
可选事项正反记录核对
-/
def check_8a8b041c14cb_38 : Rule :=
  ⟨"城镇道路、公共场地清扫保洁和城镇生活垃圾清扫、收集、运输、处理实行市场化运作、专业化经营，环境卫生责任单位", .choice, "委托专业服务企业经营"⟩
theorem rule_8a8b041c14cb_38 (e : Evidence) :
    (review check_8a8b041c14cb_38 e = present check_8a8b041c14cb_38.mode ↔ eligible check_8a8b041c14cb_38 e ∧
      e.confirms check_8a8b041c14cb_38.conduct = .yes ∧ e.refutes check_8a8b041c14cb_38.conduct = .no) ∧
    (review check_8a8b041c14cb_38 e = absent check_8a8b041c14cb_38.mode ↔ eligible check_8a8b041c14cb_38 e ∧
      e.confirms check_8a8b041c14cb_38.conduct = .no ∧ e.refutes check_8a8b041c14cb_38.conduct = .yes) ∧
    (review check_8a8b041c14cb_38 e = .conflict ↔ eligible check_8a8b041c14cb_38 e ∧
      e.confirms check_8a8b041c14cb_38.conduct = .yes ∧ e.refutes check_8a8b041c14cb_38.conduct = .yes) :=
  outcomes check_8a8b041c14cb_38 e
example : tests check_8a8b041c14cb_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第四条（节选）　本市旅游业发展应当突出地方自然资源、人文历史、风俗民情等特色，打造牡丹文化旅游核心区，建设鲁苏豫皖四省交界休闲度假目的地、水浒文化旅游目的地和国家黄河文化旅游带重要节点城市。
应为事项正反记录核对
-/
def check_309a301c4f9c_4 : Rule :=
  ⟨"本市旅游业发展", .duty, "突出地方自然资源、人文历史、风俗民情等特色，打造牡丹文化旅游核心区，建设鲁苏豫皖四省交界休闲度假目的地、水浒文化旅游目的地和国家黄河文化旅游带重要节点城市"⟩
theorem rule_309a301c4f9c_4 (e : Evidence) :
    (review check_309a301c4f9c_4 e = present check_309a301c4f9c_4.mode ↔ eligible check_309a301c4f9c_4 e ∧
      e.confirms check_309a301c4f9c_4.conduct = .yes ∧ e.refutes check_309a301c4f9c_4.conduct = .no) ∧
    (review check_309a301c4f9c_4 e = absent check_309a301c4f9c_4.mode ↔ eligible check_309a301c4f9c_4 e ∧
      e.confirms check_309a301c4f9c_4.conduct = .no ∧ e.refutes check_309a301c4f9c_4.conduct = .yes) ∧
    (review check_309a301c4f9c_4 e = .conflict ↔ eligible check_309a301c4f9c_4 e ∧
      e.confirms check_309a301c4f9c_4.conduct = .yes ∧ e.refutes check_309a301c4f9c_4.conduct = .yes) :=
  outcomes check_309a301c4f9c_4 e
example : tests check_309a301c4f9c_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第六条（节选）　物业服务区域内的全体业主组成业主大会，业主大会应当代表和维护物业服务区域内全体业主在物业管理活动中的合法权益。
应为事项正反记录核对
-/
def check_1eda1e2d04f7_6 : Rule :=
  ⟨"物业服务区域内的全体业主组成业主大会，业主大会", .duty, "代表和维护物业服务区域内全体业主在物业管理活动中的合法权益"⟩
theorem rule_1eda1e2d04f7_6 (e : Evidence) :
    (review check_1eda1e2d04f7_6 e = present check_1eda1e2d04f7_6.mode ↔ eligible check_1eda1e2d04f7_6 e ∧
      e.confirms check_1eda1e2d04f7_6.conduct = .yes ∧ e.refutes check_1eda1e2d04f7_6.conduct = .no) ∧
    (review check_1eda1e2d04f7_6 e = absent check_1eda1e2d04f7_6.mode ↔ eligible check_1eda1e2d04f7_6 e ∧
      e.confirms check_1eda1e2d04f7_6.conduct = .no ∧ e.refutes check_1eda1e2d04f7_6.conduct = .yes) ∧
    (review check_1eda1e2d04f7_6 e = .conflict ↔ eligible check_1eda1e2d04f7_6 e ∧
      e.confirms check_1eda1e2d04f7_6.conduct = .yes ∧ e.refutes check_1eda1e2d04f7_6.conduct = .yes) :=
  outcomes check_1eda1e2d04f7_6 e
example : tests check_1eda1e2d04f7_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第二十三条（节选）　实行政府指导价的物业服务收费标准，价格主管部门应当根据当地经济社会发展水平以及物业服务成本变动等情况适时调整。
应为事项正反记录核对
-/
def check_1eda1e2d04f7_23 : Rule :=
  ⟨"实行政府指导价的物业服务收费标准，价格主管部门", .duty, "根据当地经济社会发展水平以及物业服务成本变动等情况适时调整"⟩
theorem rule_1eda1e2d04f7_23 (e : Evidence) :
    (review check_1eda1e2d04f7_23 e = present check_1eda1e2d04f7_23.mode ↔ eligible check_1eda1e2d04f7_23 e ∧
      e.confirms check_1eda1e2d04f7_23.conduct = .yes ∧ e.refutes check_1eda1e2d04f7_23.conduct = .no) ∧
    (review check_1eda1e2d04f7_23 e = absent check_1eda1e2d04f7_23.mode ↔ eligible check_1eda1e2d04f7_23 e ∧
      e.confirms check_1eda1e2d04f7_23.conduct = .no ∧ e.refutes check_1eda1e2d04f7_23.conduct = .yes) ∧
    (review check_1eda1e2d04f7_23 e = .conflict ↔ eligible check_1eda1e2d04f7_23 e ∧
      e.confirms check_1eda1e2d04f7_23.conduct = .yes ∧ e.refutes check_1eda1e2d04f7_23.conduct = .yes) :=
  outcomes check_1eda1e2d04f7_23 e
example : tests check_1eda1e2d04f7_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第二十四条（节选）　业主应当按照物业服务合同的约定交纳物业费。
应为事项正反记录核对
-/
def check_1eda1e2d04f7_24 : Rule :=
  ⟨"业主", .duty, "按照物业服务合同的约定交纳物业费"⟩
theorem rule_1eda1e2d04f7_24 (e : Evidence) :
    (review check_1eda1e2d04f7_24 e = present check_1eda1e2d04f7_24.mode ↔ eligible check_1eda1e2d04f7_24 e ∧
      e.confirms check_1eda1e2d04f7_24.conduct = .yes ∧ e.refutes check_1eda1e2d04f7_24.conduct = .no) ∧
    (review check_1eda1e2d04f7_24 e = absent check_1eda1e2d04f7_24.mode ↔ eligible check_1eda1e2d04f7_24 e ∧
      e.confirms check_1eda1e2d04f7_24.conduct = .no ∧ e.refutes check_1eda1e2d04f7_24.conduct = .yes) ∧
    (review check_1eda1e2d04f7_24 e = .conflict ↔ eligible check_1eda1e2d04f7_24 e ∧
      e.confirms check_1eda1e2d04f7_24.conduct = .yes ∧ e.refutes check_1eda1e2d04f7_24.conduct = .yes) :=
  outcomes check_1eda1e2d04f7_24 e
example : tests check_1eda1e2d04f7_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第二十六条（节选）　物业服务区域内供水、供电、供气、供热、环卫、有线电视、通信、宽带数据传输等专业经营单位应当按照与业主签订的服务合同，向最终用户收取费用。
应为事项正反记录核对
-/
def check_1eda1e2d04f7_26 : Rule :=
  ⟨"物业服务区域内供水、供电、供气、供热、环卫、有线电视、通信、宽带数据传输等专业经营单位", .duty, "按照与业主签订的服务合同，向最终用户收取费用"⟩
theorem rule_1eda1e2d04f7_26 (e : Evidence) :
    (review check_1eda1e2d04f7_26 e = present check_1eda1e2d04f7_26.mode ↔ eligible check_1eda1e2d04f7_26 e ∧
      e.confirms check_1eda1e2d04f7_26.conduct = .yes ∧ e.refutes check_1eda1e2d04f7_26.conduct = .no) ∧
    (review check_1eda1e2d04f7_26 e = absent check_1eda1e2d04f7_26.mode ↔ eligible check_1eda1e2d04f7_26 e ∧
      e.confirms check_1eda1e2d04f7_26.conduct = .no ∧ e.refutes check_1eda1e2d04f7_26.conduct = .yes) ∧
    (review check_1eda1e2d04f7_26 e = .conflict ↔ eligible check_1eda1e2d04f7_26 e ∧
      e.confirms check_1eda1e2d04f7_26.conduct = .yes ∧ e.refutes check_1eda1e2d04f7_26.conduct = .yes) :=
  outcomes check_1eda1e2d04f7_26 e
example : tests check_1eda1e2d04f7_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第三十一条（节选）　业主出租房屋的，应当告知业主委员会和物业服务人。
应为事项正反记录核对
-/
def check_1eda1e2d04f7_31 : Rule :=
  ⟨"业主出租房屋的，", .duty, "告知业主委员会和物业服务人"⟩
theorem rule_1eda1e2d04f7_31 (e : Evidence) :
    (review check_1eda1e2d04f7_31 e = present check_1eda1e2d04f7_31.mode ↔ eligible check_1eda1e2d04f7_31 e ∧
      e.confirms check_1eda1e2d04f7_31.conduct = .yes ∧ e.refutes check_1eda1e2d04f7_31.conduct = .no) ∧
    (review check_1eda1e2d04f7_31 e = absent check_1eda1e2d04f7_31.mode ↔ eligible check_1eda1e2d04f7_31 e ∧
      e.confirms check_1eda1e2d04f7_31.conduct = .no ∧ e.refutes check_1eda1e2d04f7_31.conduct = .yes) ∧
    (review check_1eda1e2d04f7_31 e = .conflict ↔ eligible check_1eda1e2d04f7_31 e ∧
      e.confirms check_1eda1e2d04f7_31.conduct = .yes ∧ e.refutes check_1eda1e2d04f7_31.conduct = .yes) :=
  outcomes check_1eda1e2d04f7_31 e
example : tests check_1eda1e2d04f7_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
