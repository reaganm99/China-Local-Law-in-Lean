import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第二十二条（节选）　临时禁入区域划定后，应当提前予以公布。
应为事项正反记录核对
-/
def check_f5c7de060190_22 : Rule :=
  ⟨"临时禁入区域划定后，", .duty, "提前予以公布"⟩
theorem rule_f5c7de060190_22 (e : Evidence) :
    (review check_f5c7de060190_22 e = present check_f5c7de060190_22.mode ↔ eligible check_f5c7de060190_22 e ∧
      e.confirms check_f5c7de060190_22.conduct = .yes ∧ e.refutes check_f5c7de060190_22.conduct = .no) ∧
    (review check_f5c7de060190_22 e = absent check_f5c7de060190_22.mode ↔ eligible check_f5c7de060190_22 e ∧
      e.confirms check_f5c7de060190_22.conduct = .no ∧ e.refutes check_f5c7de060190_22.conduct = .yes) ∧
    (review check_f5c7de060190_22 e = .conflict ↔ eligible check_f5c7de060190_22 e ∧
      e.confirms check_f5c7de060190_22.conduct = .yes ∧ e.refutes check_f5c7de060190_22.conduct = .yes) :=
  outcomes check_f5c7de060190_22 e
example : tests check_f5c7de060190_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第三十九条（节选）　养老机构床位设置应当以护理型养老床位为主。
应为事项正反记录核对
-/
def check_cb2e96c044b7_39 : Rule :=
  ⟨"养老机构床位设置", .duty, "以护理型养老床位为主"⟩
theorem rule_cb2e96c044b7_39 (e : Evidence) :
    (review check_cb2e96c044b7_39 e = present check_cb2e96c044b7_39.mode ↔ eligible check_cb2e96c044b7_39 e ∧
      e.confirms check_cb2e96c044b7_39.conduct = .yes ∧ e.refutes check_cb2e96c044b7_39.conduct = .no) ∧
    (review check_cb2e96c044b7_39 e = absent check_cb2e96c044b7_39.mode ↔ eligible check_cb2e96c044b7_39 e ∧
      e.confirms check_cb2e96c044b7_39.conduct = .no ∧ e.refutes check_cb2e96c044b7_39.conduct = .yes) ∧
    (review check_cb2e96c044b7_39 e = .conflict ↔ eligible check_cb2e96c044b7_39 e ∧
      e.confirms check_cb2e96c044b7_39.conduct = .yes ∧ e.refutes check_cb2e96c044b7_39.conduct = .yes) :=
  outcomes check_cb2e96c044b7_39 e
example : tests check_cb2e96c044b7_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第三十一条（节选）　常务委员会会议审议地方性法规案时，应当邀请提出地方性法规案或者立法建议的市人民代表大会代表，以及有关的市人民代表大会代表列席会议。
应为事项正反记录核对
-/
def check_2dca31dee04a_31 : Rule :=
  ⟨"常务委员会会议审议地方性法规案时，", .duty, "邀请提出地方性法规案或者立法建议的市人民代表大会代表，以及有关的市人民代表大会代表列席会议"⟩
theorem rule_2dca31dee04a_31 (e : Evidence) :
    (review check_2dca31dee04a_31 e = present check_2dca31dee04a_31.mode ↔ eligible check_2dca31dee04a_31 e ∧
      e.confirms check_2dca31dee04a_31.conduct = .yes ∧ e.refutes check_2dca31dee04a_31.conduct = .no) ∧
    (review check_2dca31dee04a_31 e = absent check_2dca31dee04a_31.mode ↔ eligible check_2dca31dee04a_31 e ∧
      e.confirms check_2dca31dee04a_31.conduct = .no ∧ e.refutes check_2dca31dee04a_31.conduct = .yes) ∧
    (review check_2dca31dee04a_31 e = .conflict ↔ eligible check_2dca31dee04a_31 e ∧
      e.confirms check_2dca31dee04a_31.conduct = .yes ∧ e.refutes check_2dca31dee04a_31.conduct = .yes) :=
  outcomes check_2dca31dee04a_31 e
example : tests check_2dca31dee04a_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第三十四条（节选）　镇人民政府、街道办事处应当根据保护规划，将历史建筑的保护使用要求及权利义务书面告知保护责任人。
应为事项正反记录核对
-/
def check_998ca2410280_34 : Rule :=
  ⟨"镇人民政府、街道办事处", .duty, "根据保护规划，将历史建筑的保护使用要求及权利义务书面告知保护责任人"⟩
theorem rule_998ca2410280_34 (e : Evidence) :
    (review check_998ca2410280_34 e = present check_998ca2410280_34.mode ↔ eligible check_998ca2410280_34 e ∧
      e.confirms check_998ca2410280_34.conduct = .yes ∧ e.refutes check_998ca2410280_34.conduct = .no) ∧
    (review check_998ca2410280_34 e = absent check_998ca2410280_34.mode ↔ eligible check_998ca2410280_34 e ∧
      e.confirms check_998ca2410280_34.conduct = .no ∧ e.refutes check_998ca2410280_34.conduct = .yes) ∧
    (review check_998ca2410280_34 e = .conflict ↔ eligible check_998ca2410280_34 e ∧
      e.confirms check_998ca2410280_34.conduct = .yes ∧ e.refutes check_998ca2410280_34.conduct = .yes) :=
  outcomes check_998ca2410280_34 e
example : tests check_998ca2410280_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第二十九条（节选）　排水设施养护责任主体委托的维护运营单位或者管理单位应当根据有关合同约定，按照国家、地方有关技术标准对排水设施进行养护维修，保证排水设施完好和正常运行，并接受相关主管部门的监督检查。
应为事项正反记录核对
-/
def check_a285240b510d_29 : Rule :=
  ⟨"排水设施养护责任主体委托的维护运营单位或者管理单位", .duty, "根据有关合同约定，按照国家、地方有关技术标准对排水设施进行养护维修，保证排水设施完好和正常运行，并接受相关主管部门的监督检查"⟩
theorem rule_a285240b510d_29 (e : Evidence) :
    (review check_a285240b510d_29 e = present check_a285240b510d_29.mode ↔ eligible check_a285240b510d_29 e ∧
      e.confirms check_a285240b510d_29.conduct = .yes ∧ e.refutes check_a285240b510d_29.conduct = .no) ∧
    (review check_a285240b510d_29 e = absent check_a285240b510d_29.mode ↔ eligible check_a285240b510d_29 e ∧
      e.confirms check_a285240b510d_29.conduct = .no ∧ e.refutes check_a285240b510d_29.conduct = .yes) ∧
    (review check_a285240b510d_29 e = .conflict ↔ eligible check_a285240b510d_29 e ∧
      e.confirms check_a285240b510d_29.conduct = .yes ∧ e.refutes check_a285240b510d_29.conduct = .yes) :=
  outcomes check_a285240b510d_29 e
example : tests check_a285240b510d_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第三条（节选）　文明行为促进工作应当遵循党委统一领导、政府组织实施、部门各负其责、社会共同参与的原则，坚持法治与德治相结合，坚持教育先行、奖惩并举，实现共建、共治、共享。
应为事项正反记录核对
-/
def check_8449a2a20fc1_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "遵循党委统一领导、政府组织实施、部门各负其责、社会共同参与的原则，坚持法治与德治相结合，坚持教育先行、奖惩并举，实现共建、共治、共享"⟩
theorem rule_8449a2a20fc1_3 (e : Evidence) :
    (review check_8449a2a20fc1_3 e = present check_8449a2a20fc1_3.mode ↔ eligible check_8449a2a20fc1_3 e ∧
      e.confirms check_8449a2a20fc1_3.conduct = .yes ∧ e.refutes check_8449a2a20fc1_3.conduct = .no) ∧
    (review check_8449a2a20fc1_3 e = absent check_8449a2a20fc1_3.mode ↔ eligible check_8449a2a20fc1_3 e ∧
      e.confirms check_8449a2a20fc1_3.conduct = .no ∧ e.refutes check_8449a2a20fc1_3.conduct = .yes) ∧
    (review check_8449a2a20fc1_3 e = .conflict ↔ eligible check_8449a2a20fc1_3 e ∧
      e.confirms check_8449a2a20fc1_3.conduct = .yes ∧ e.refutes check_8449a2a20fc1_3.conduct = .yes) :=
  outcomes check_8449a2a20fc1_3 e
example : tests check_8449a2a20fc1_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第四十三条（节选）　任何单位和个人不得擅自占用、损毁无障碍设施或者改变其用途。
禁止事项正反记录核对
-/
def check_ad368ed28607_43 : Rule :=
  ⟨"任何单位和个人", .ban, "擅自占用、损毁无障碍设施或者改变其用途"⟩
theorem rule_ad368ed28607_43 (e : Evidence) :
    (review check_ad368ed28607_43 e = present check_ad368ed28607_43.mode ↔ eligible check_ad368ed28607_43 e ∧
      e.confirms check_ad368ed28607_43.conduct = .yes ∧ e.refutes check_ad368ed28607_43.conduct = .no) ∧
    (review check_ad368ed28607_43 e = absent check_ad368ed28607_43.mode ↔ eligible check_ad368ed28607_43 e ∧
      e.confirms check_ad368ed28607_43.conduct = .no ∧ e.refutes check_ad368ed28607_43.conduct = .yes) ∧
    (review check_ad368ed28607_43 e = .conflict ↔ eligible check_ad368ed28607_43 e ∧
      e.confirms check_ad368ed28607_43.conduct = .yes ∧ e.refutes check_ad368ed28607_43.conduct = .yes) :=
  outcomes check_ad368ed28607_43 e
example : tests check_ad368ed28607_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第十一条（节选）　各级人民政府住房城乡建设、自然资源、农业农村、市场监管、城市管理和综合执法等相关部门应当将有关土地、经营性自建房基础数据、经营性自建房调查资料以及涉及经营性自建房使用安全的相关监督管理、查处工作等信息通过经营性自建房使用安全信息管理平台进行共享。
应为事项正反记录核对
-/
def check_e9b4d559a1b3_11 : Rule :=
  ⟨"各级人民政府住房城乡建设、自然资源、农业农村、市场监管、城市管理和综合执法等相关部门", .duty, "将有关土地、经营性自建房基础数据、经营性自建房调查资料以及涉及经营性自建房使用安全的相关监督管理、查处工作等信息通过经营性自建房使用安全信息管理平台进行共享"⟩
theorem rule_e9b4d559a1b3_11 (e : Evidence) :
    (review check_e9b4d559a1b3_11 e = present check_e9b4d559a1b3_11.mode ↔ eligible check_e9b4d559a1b3_11 e ∧
      e.confirms check_e9b4d559a1b3_11.conduct = .yes ∧ e.refutes check_e9b4d559a1b3_11.conduct = .no) ∧
    (review check_e9b4d559a1b3_11 e = absent check_e9b4d559a1b3_11.mode ↔ eligible check_e9b4d559a1b3_11 e ∧
      e.confirms check_e9b4d559a1b3_11.conduct = .no ∧ e.refutes check_e9b4d559a1b3_11.conduct = .yes) ∧
    (review check_e9b4d559a1b3_11 e = .conflict ↔ eligible check_e9b4d559a1b3_11 e ∧
      e.confirms check_e9b4d559a1b3_11.conduct = .yes ∧ e.refutes check_e9b4d559a1b3_11.conduct = .yes) :=
  outcomes check_e9b4d559a1b3_11 e
example : tests check_e9b4d559a1b3_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
