import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第七条（节选）　地方立法应当和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本市治理体系和治理能力现代化中的重要作用。
应为事项正反记录核对
-/
def check_36c6976a8d08_7 : Rule :=
  ⟨"地方立法", .duty, "和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本市治理体系和治理能力现代化中的重要作用"⟩
theorem rule_36c6976a8d08_7 (e : Evidence) :
    (review check_36c6976a8d08_7 e = present check_36c6976a8d08_7.mode ↔ eligible check_36c6976a8d08_7 e ∧
      e.confirms check_36c6976a8d08_7.conduct = .yes ∧ e.refutes check_36c6976a8d08_7.conduct = .no) ∧
    (review check_36c6976a8d08_7 e = absent check_36c6976a8d08_7.mode ↔ eligible check_36c6976a8d08_7 e ∧
      e.confirms check_36c6976a8d08_7.conduct = .no ∧ e.refutes check_36c6976a8d08_7.conduct = .yes) ∧
    (review check_36c6976a8d08_7 e = .conflict ↔ eligible check_36c6976a8d08_7 e ∧
      e.confirms check_36c6976a8d08_7.conduct = .yes ∧ e.refutes check_36c6976a8d08_7.conduct = .yes) :=
  outcomes check_36c6976a8d08_7 e
example : tests check_36c6976a8d08_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第六十七条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_36c6976a8d08_67 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_36c6976a8d08_67 (e : Evidence) :
    (review check_36c6976a8d08_67 e = present check_36c6976a8d08_67.mode ↔ eligible check_36c6976a8d08_67 e ∧
      e.confirms check_36c6976a8d08_67.conduct = .yes ∧ e.refutes check_36c6976a8d08_67.conduct = .no) ∧
    (review check_36c6976a8d08_67 e = absent check_36c6976a8d08_67.mode ↔ eligible check_36c6976a8d08_67 e ∧
      e.confirms check_36c6976a8d08_67.conduct = .no ∧ e.refutes check_36c6976a8d08_67.conduct = .yes) ∧
    (review check_36c6976a8d08_67 e = .conflict ↔ eligible check_36c6976a8d08_67 e ∧
      e.confirms check_36c6976a8d08_67.conduct = .yes ∧ e.refutes check_36c6976a8d08_67.conduct = .yes) :=
  outcomes check_36c6976a8d08_67 e
example : tests check_36c6976a8d08_67 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第十九条（节选）　市人大常委会会议审议重大事项不需要作出决定、决议的，有关国家机关应当自收到市人大常委会审议意见后六个月内将办理情况书面报告市人大常委会。
应为事项正反记录核对
-/
def check_99d4e1d7223e_19 : Rule :=
  ⟨"市人大常委会会议审议重大事项不需要作出决定、决议的，有关国家机关", .duty, "自收到市人大常委会审议意见后六个月内将办理情况书面报告市人大常委会"⟩
theorem rule_99d4e1d7223e_19 (e : Evidence) :
    (review check_99d4e1d7223e_19 e = present check_99d4e1d7223e_19.mode ↔ eligible check_99d4e1d7223e_19 e ∧
      e.confirms check_99d4e1d7223e_19.conduct = .yes ∧ e.refutes check_99d4e1d7223e_19.conduct = .no) ∧
    (review check_99d4e1d7223e_19 e = absent check_99d4e1d7223e_19.mode ↔ eligible check_99d4e1d7223e_19 e ∧
      e.confirms check_99d4e1d7223e_19.conduct = .no ∧ e.refutes check_99d4e1d7223e_19.conduct = .yes) ∧
    (review check_99d4e1d7223e_19 e = .conflict ↔ eligible check_99d4e1d7223e_19 e ∧
      e.confirms check_99d4e1d7223e_19.conduct = .yes ∧ e.refutes check_99d4e1d7223e_19.conduct = .yes) :=
  outcomes check_99d4e1d7223e_19 e
example : tests check_99d4e1d7223e_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第二十七条（节选）　用户未在规定时间内交纳用热费用的，供热单位应当书面催告。
应为事项正反记录核对
-/
def check_374104cb7bb5_27 : Rule :=
  ⟨"用户未在规定时间内交纳用热费用的，供热单位", .duty, "书面催告"⟩
theorem rule_374104cb7bb5_27 (e : Evidence) :
    (review check_374104cb7bb5_27 e = present check_374104cb7bb5_27.mode ↔ eligible check_374104cb7bb5_27 e ∧
      e.confirms check_374104cb7bb5_27.conduct = .yes ∧ e.refutes check_374104cb7bb5_27.conduct = .no) ∧
    (review check_374104cb7bb5_27 e = absent check_374104cb7bb5_27.mode ↔ eligible check_374104cb7bb5_27 e ∧
      e.confirms check_374104cb7bb5_27.conduct = .no ∧ e.refutes check_374104cb7bb5_27.conduct = .yes) ∧
    (review check_374104cb7bb5_27 e = .conflict ↔ eligible check_374104cb7bb5_27 e ∧
      e.confirms check_374104cb7bb5_27.conduct = .yes ∧ e.refutes check_374104cb7bb5_27.conduct = .yes) :=
  outcomes check_374104cb7bb5_27 e
example : tests check_374104cb7bb5_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第十二条（节选）　对难以取得相应经济回报的、以服务为宗旨的科技中介服务单位，可以按照非营利机构运行和管理。
可选事项正反记录核对
-/
def check_48f4f5e7cbf3_12 : Rule :=
  ⟨"对难以取得相应经济回报的、以服务为宗旨的科技中介服务单位，", .choice, "按照非营利机构运行和管理"⟩
theorem rule_48f4f5e7cbf3_12 (e : Evidence) :
    (review check_48f4f5e7cbf3_12 e = present check_48f4f5e7cbf3_12.mode ↔ eligible check_48f4f5e7cbf3_12 e ∧
      e.confirms check_48f4f5e7cbf3_12.conduct = .yes ∧ e.refutes check_48f4f5e7cbf3_12.conduct = .no) ∧
    (review check_48f4f5e7cbf3_12 e = absent check_48f4f5e7cbf3_12.mode ↔ eligible check_48f4f5e7cbf3_12 e ∧
      e.confirms check_48f4f5e7cbf3_12.conduct = .no ∧ e.refutes check_48f4f5e7cbf3_12.conduct = .yes) ∧
    (review check_48f4f5e7cbf3_12 e = .conflict ↔ eligible check_48f4f5e7cbf3_12 e ∧
      e.confirms check_48f4f5e7cbf3_12.conduct = .yes ∧ e.refutes check_48f4f5e7cbf3_12.conduct = .yes) :=
  outcomes check_48f4f5e7cbf3_12 e
example : tests check_48f4f5e7cbf3_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第四条（节选）　本市文明行为促进工作应当以创建文明城市为引领，以规范有序的社会秩序、美丽整洁的生活环境、丰富多彩的文化生活、便捷高效的公共服务、人与自然和谐共生的生态环境为目标，打造热情友好、开放包容、和谐宜居、浪漫美丽的现代文明城市形象。
应为事项正反记录核对
-/
def check_32261f92ae51_4 : Rule :=
  ⟨"本市文明行为促进工作", .duty, "以创建文明城市为引领，以规范有序的社会秩序、美丽整洁的生活环境、丰富多彩的文化生活、便捷高效的公共服务、人与自然和谐共生的生态环境为目标，打造热情友好、开放包容、和谐宜居、浪漫美丽的现代文明城市形象"⟩
theorem rule_32261f92ae51_4 (e : Evidence) :
    (review check_32261f92ae51_4 e = present check_32261f92ae51_4.mode ↔ eligible check_32261f92ae51_4 e ∧
      e.confirms check_32261f92ae51_4.conduct = .yes ∧ e.refutes check_32261f92ae51_4.conduct = .no) ∧
    (review check_32261f92ae51_4 e = absent check_32261f92ae51_4.mode ↔ eligible check_32261f92ae51_4 e ∧
      e.confirms check_32261f92ae51_4.conduct = .no ∧ e.refutes check_32261f92ae51_4.conduct = .yes) ∧
    (review check_32261f92ae51_4 e = .conflict ↔ eligible check_32261f92ae51_4 e ∧
      e.confirms check_32261f92ae51_4.conduct = .yes ∧ e.refutes check_32261f92ae51_4.conduct = .yes) :=
  outcomes check_32261f92ae51_4 e
example : tests check_32261f92ae51_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第十九条（节选）　残疾人参加省级以上或者政府及有关部门组织的文体活动，所在单位应当给予支持。
应为事项正反记录核对
-/
def check_074fdcd7c4ad_19 : Rule :=
  ⟨"残疾人参加省级以上或者政府及有关部门组织的文体活动，所在单位", .duty, "给予支持"⟩
theorem rule_074fdcd7c4ad_19 (e : Evidence) :
    (review check_074fdcd7c4ad_19 e = present check_074fdcd7c4ad_19.mode ↔ eligible check_074fdcd7c4ad_19 e ∧
      e.confirms check_074fdcd7c4ad_19.conduct = .yes ∧ e.refutes check_074fdcd7c4ad_19.conduct = .no) ∧
    (review check_074fdcd7c4ad_19 e = absent check_074fdcd7c4ad_19.mode ↔ eligible check_074fdcd7c4ad_19 e ∧
      e.confirms check_074fdcd7c4ad_19.conduct = .no ∧ e.refutes check_074fdcd7c4ad_19.conduct = .yes) ∧
    (review check_074fdcd7c4ad_19 e = .conflict ↔ eligible check_074fdcd7c4ad_19 e ∧
      e.confirms check_074fdcd7c4ad_19.conduct = .yes ∧ e.refutes check_074fdcd7c4ad_19.conduct = .yes) :=
  outcomes check_074fdcd7c4ad_19 e
example : tests check_074fdcd7c4ad_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第二十条（节选）　有两个以上申请人申请使用同一海域的，应当通过招标或者拍卖方式取得海域使用权。
应为事项正反记录核对
-/
def check_b0d9c219fc9c_20 : Rule :=
  ⟨"有两个以上申请人申请使用同一海域的，", .duty, "通过招标或者拍卖方式取得海域使用权"⟩
theorem rule_b0d9c219fc9c_20 (e : Evidence) :
    (review check_b0d9c219fc9c_20 e = present check_b0d9c219fc9c_20.mode ↔ eligible check_b0d9c219fc9c_20 e ∧
      e.confirms check_b0d9c219fc9c_20.conduct = .yes ∧ e.refutes check_b0d9c219fc9c_20.conduct = .no) ∧
    (review check_b0d9c219fc9c_20 e = absent check_b0d9c219fc9c_20.mode ↔ eligible check_b0d9c219fc9c_20 e ∧
      e.confirms check_b0d9c219fc9c_20.conduct = .no ∧ e.refutes check_b0d9c219fc9c_20.conduct = .yes) ∧
    (review check_b0d9c219fc9c_20 e = .conflict ↔ eligible check_b0d9c219fc9c_20 e ∧
      e.confirms check_b0d9c219fc9c_20.conduct = .yes ∧ e.refutes check_b0d9c219fc9c_20.conduct = .yes) :=
  outcomes check_b0d9c219fc9c_20 e
example : tests check_b0d9c219fc9c_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第二十八条（节选）　因公共利益、国家安全需要或者海洋功能区划的调整，原批准用海的人民政府可以依法收回海域使用权。
可选事项正反记录核对
-/
def check_b0d9c219fc9c_28 : Rule :=
  ⟨"因公共利益、国家安全需要或者海洋功能区划的调整，原批准用海的人民政府", .choice, "依法收回海域使用权"⟩
theorem rule_b0d9c219fc9c_28 (e : Evidence) :
    (review check_b0d9c219fc9c_28 e = present check_b0d9c219fc9c_28.mode ↔ eligible check_b0d9c219fc9c_28 e ∧
      e.confirms check_b0d9c219fc9c_28.conduct = .yes ∧ e.refutes check_b0d9c219fc9c_28.conduct = .no) ∧
    (review check_b0d9c219fc9c_28 e = absent check_b0d9c219fc9c_28.mode ↔ eligible check_b0d9c219fc9c_28 e ∧
      e.confirms check_b0d9c219fc9c_28.conduct = .no ∧ e.refutes check_b0d9c219fc9c_28.conduct = .yes) ∧
    (review check_b0d9c219fc9c_28 e = .conflict ↔ eligible check_b0d9c219fc9c_28 e ∧
      e.confirms check_b0d9c219fc9c_28.conduct = .yes ∧ e.refutes check_b0d9c219fc9c_28.conduct = .yes) :=
  outcomes check_b0d9c219fc9c_28 e
example : tests check_b0d9c219fc9c_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第二十六条（节选）　限制开发区域应当控制开发强度，预留未来发展空间，严格海域使用审批，严格控制改变海岸自然形态和影响海岸生态功能的开发利用活动。
应为事项正反记录核对
-/
def check_5dad91f0e2d5_26 : Rule :=
  ⟨"限制开发区域", .duty, "控制开发强度，预留未来发展空间，严格海域使用审批，严格控制改变海岸自然形态和影响海岸生态功能的开发利用活动"⟩
theorem rule_5dad91f0e2d5_26 (e : Evidence) :
    (review check_5dad91f0e2d5_26 e = present check_5dad91f0e2d5_26.mode ↔ eligible check_5dad91f0e2d5_26 e ∧
      e.confirms check_5dad91f0e2d5_26.conduct = .yes ∧ e.refutes check_5dad91f0e2d5_26.conduct = .no) ∧
    (review check_5dad91f0e2d5_26 e = absent check_5dad91f0e2d5_26.mode ↔ eligible check_5dad91f0e2d5_26 e ∧
      e.confirms check_5dad91f0e2d5_26.conduct = .no ∧ e.refutes check_5dad91f0e2d5_26.conduct = .yes) ∧
    (review check_5dad91f0e2d5_26 e = .conflict ↔ eligible check_5dad91f0e2d5_26 e ∧
      e.confirms check_5dad91f0e2d5_26.conduct = .yes ∧ e.refutes check_5dad91f0e2d5_26.conduct = .yes) :=
  outcomes check_5dad91f0e2d5_26 e
example : tests check_5dad91f0e2d5_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第六十条（节选）　重点排污单位应当通过大连市企业事业单位环境信息公开平台依法公开其基础信息、排污信息以及环境保护设施的建设和运行信息等，接受社会监督。
应为事项正反记录核对
-/
def check_320925f3caed_60 : Rule :=
  ⟨"重点排污单位", .duty, "通过大连市企业事业单位环境信息公开平台依法公开其基础信息、排污信息以及环境保护设施的建设和运行信息等，接受社会监督"⟩
theorem rule_320925f3caed_60 (e : Evidence) :
    (review check_320925f3caed_60 e = present check_320925f3caed_60.mode ↔ eligible check_320925f3caed_60 e ∧
      e.confirms check_320925f3caed_60.conduct = .yes ∧ e.refutes check_320925f3caed_60.conduct = .no) ∧
    (review check_320925f3caed_60 e = absent check_320925f3caed_60.mode ↔ eligible check_320925f3caed_60 e ∧
      e.confirms check_320925f3caed_60.conduct = .no ∧ e.refutes check_320925f3caed_60.conduct = .yes) ∧
    (review check_320925f3caed_60 e = .conflict ↔ eligible check_320925f3caed_60 e ∧
      e.confirms check_320925f3caed_60.conduct = .yes ∧ e.refutes check_320925f3caed_60.conduct = .yes) :=
  outcomes check_320925f3caed_60 e
example : tests check_320925f3caed_60 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第十七条（节选）　风景名胜区主管部门或者管理机构应当成立专门管理队伍，配备管理人员，建立健全各项规章制度，依据规划，定期对风景名胜区的保护、开发和利用等进行检查。
应为事项正反记录核对
-/
def check_5dda7c4c56ac_17 : Rule :=
  ⟨"风景名胜区主管部门或者管理机构", .duty, "成立专门管理队伍，配备管理人员，建立健全各项规章制度，依据规划，定期对风景名胜区的保护、开发和利用等进行检查"⟩
theorem rule_5dda7c4c56ac_17 (e : Evidence) :
    (review check_5dda7c4c56ac_17 e = present check_5dda7c4c56ac_17.mode ↔ eligible check_5dda7c4c56ac_17 e ∧
      e.confirms check_5dda7c4c56ac_17.conduct = .yes ∧ e.refutes check_5dda7c4c56ac_17.conduct = .no) ∧
    (review check_5dda7c4c56ac_17 e = absent check_5dda7c4c56ac_17.mode ↔ eligible check_5dda7c4c56ac_17 e ∧
      e.confirms check_5dda7c4c56ac_17.conduct = .no ∧ e.refutes check_5dda7c4c56ac_17.conduct = .yes) ∧
    (review check_5dda7c4c56ac_17 e = .conflict ↔ eligible check_5dda7c4c56ac_17 e ∧
      e.confirms check_5dda7c4c56ac_17.conduct = .yes ∧ e.refutes check_5dda7c4c56ac_17.conduct = .yes) :=
  outcomes check_5dda7c4c56ac_17 e
example : tests check_5dda7c4c56ac_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
