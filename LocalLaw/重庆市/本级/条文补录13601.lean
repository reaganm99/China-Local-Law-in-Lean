import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第二十九条（节选）　主席团在乡、民族乡、镇人民代表大会闭会期间，负责处理日常工作。
活动期间的办理记录
-/
def check_2469a33f4d6e_29 : Rule :=
  ⟨"主席团在乡、民族乡、镇人民代表大会闭会", "负责处理日常工作", .within⟩
theorem rule_2469a33f4d6e_29 (e : Evidence) :
    recordedInPhase check_2469a33f4d6e_29 e = true ↔ e.sameCase = true ∧
    e.context check_2469a33f4d6e_29.anchor = .yes ∧ e.occurrence check_2469a33f4d6e_29.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2469a33f4d6e_29.mode e = true :=
  timing_iff check_2469a33f4d6e_29 e
example : tests check_2469a33f4d6e_29 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第十四条（节选）　规划自然资源部门在审批城市规划区范围内公园建设项目规划设计方案前，应征求城市园林绿化主管部门的意见。
指定事件之前的办理记录
-/
def check_52d3e02b61e6_14 : Rule :=
  ⟨"规划自然资源部门在审批城市规划区范围内公园建设项目规划设计方案", "应征求城市园林绿化主管部门的意见", .before⟩
theorem rule_52d3e02b61e6_14 (e : Evidence) :
    recordedInPhase check_52d3e02b61e6_14 e = true ↔ e.sameCase = true ∧
    e.context check_52d3e02b61e6_14.anchor = .yes ∧ e.occurrence check_52d3e02b61e6_14.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_52d3e02b61e6_14.mode e = true :=
  timing_iff check_52d3e02b61e6_14 e
example : tests check_52d3e02b61e6_14 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第四十六条（节选）　投票结束后，由选民或者代表推选的监票、计票人员和选举委员会或者人民代表大会主席团的人员核对投票人数和票数，作出记录，并由选举主持人、监票人和计票人签字。
指定事件之后的办理记录
-/
def check_2a1150c521ab_46 : Rule :=
  ⟨"投票结束", "由选民或者代表推选的监票、计票人员和选举委员会或者人民代表大会主席团的人员核对投票人数和票数，作出记录，并由选举主持人、监票人和计票人签字", .after⟩
theorem rule_2a1150c521ab_46 (e : Evidence) :
    recordedInPhase check_2a1150c521ab_46 e = true ↔ e.sameCase = true ∧
    e.context check_2a1150c521ab_46.anchor = .yes ∧ e.occurrence check_2a1150c521ab_46.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2a1150c521ab_46.mode e = true :=
  timing_iff check_2a1150c521ab_46 e
example : tests check_2a1150c521ab_46 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第二十二条（节选）　村民小组的设立、撤销、范围调整，由村民委员会召集相关村民小组会议讨论决定后提出，经村民会议或者村民代表会议表决通过后，报乡、民族乡、镇人民政府批准，并报区县（自治县）人民政府民政主管部门备案。
指定事件之后的办理记录
-/
def check_ec5f7c1f0bbc_22 : Rule :=
  ⟨"村民小组的设立、撤销、范围调整，由村民委员会召集相关村民小组会议讨论决定后提出，经村民会议或者村民代表会议表决通过", "报乡、民族乡、镇人民政府批准，并报区县（自治县）人民政府民政主管部门备案", .after⟩
theorem rule_ec5f7c1f0bbc_22 (e : Evidence) :
    recordedInPhase check_ec5f7c1f0bbc_22 e = true ↔ e.sameCase = true ∧
    e.context check_ec5f7c1f0bbc_22.anchor = .yes ∧ e.occurrence check_ec5f7c1f0bbc_22.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ec5f7c1f0bbc_22.mode e = true :=
  timing_iff check_ec5f7c1f0bbc_22 e
example : tests check_ec5f7c1f0bbc_22 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第九条（节选）　居民委员会换届选举前，街道办事处应当在区县（自治县）财政部门、审计部门指导下，对居民委员会主任进行离任经济责任审计，审计结果应当在居民选举委员会推选产生三日前张榜公布。
指定事件之前的办理记录
-/
def check_5dc78122069b_9 : Rule :=
  ⟨"居民委员会换届选举", "街道办事处应当在区县（自治县）财政部门、审计部门指导下，对居民委员会主任进行离任经济责任审计，审计结果应当在居民选举委员会推选产生三日前张榜公布", .before⟩
theorem rule_5dc78122069b_9 (e : Evidence) :
    recordedInPhase check_5dc78122069b_9 e = true ↔ e.sameCase = true ∧
    e.context check_5dc78122069b_9.anchor = .yes ∧ e.occurrence check_5dc78122069b_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5dc78122069b_9.mode e = true :=
  timing_iff check_5dc78122069b_9 e
example : tests check_5dc78122069b_9 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第二十七条（节选）　既有建筑节能改造工程竣工后，建筑物所有权人可以向住房城乡建设主管部门申请建筑能效测评。
指定事件之后的办理记录
-/
def check_16d9b2888cc0_27 : Rule :=
  ⟨"既有建筑节能改造工程竣工", "建筑物所有权人可以向住房城乡建设主管部门申请建筑能效测评", .after⟩
theorem rule_16d9b2888cc0_27 (e : Evidence) :
    recordedInPhase check_16d9b2888cc0_27 e = true ↔ e.sameCase = true ∧
    e.context check_16d9b2888cc0_27.anchor = .yes ∧ e.occurrence check_16d9b2888cc0_27.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_16d9b2888cc0_27.mode e = true :=
  timing_iff check_16d9b2888cc0_27 e
example : tests check_16d9b2888cc0_27 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第五十九条（节选）　依法必须进行招标的项目，招标人应当在签订书面合同后，通过招标公告发布媒介公开中标合同基本信息。
指定事件之后的办理记录
-/
def check_52e643524797_59 : Rule :=
  ⟨"依法必须进行招标的项目，招标人应当在签订书面合同", "通过招标公告发布媒介公开中标合同基本信息", .after⟩
theorem rule_52e643524797_59 (e : Evidence) :
    recordedInPhase check_52e643524797_59 e = true ↔ e.sameCase = true ∧
    e.context check_52e643524797_59.anchor = .yes ∧ e.occurrence check_52e643524797_59.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_52e643524797_59.mode e = true :=
  timing_iff check_52e643524797_59 e
example : tests check_52e643524797_59 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
