import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第四十二条（节选）　住房城乡建设部门应当加强对学校以及校园周边安全区域建筑工程施工工地的监督检查，发现有安全隐患的，应当责令施工单位及时整改。
明列前提下的责令事项及前提核对
-/
def check_1f6be3fb7d81_42 : Rule :=
  ⟨"住房城乡建设部门应当加强对学校以及校园周边安全区域建筑工程施工工地的监督检查，发现有安全隐患的", "应当责令施工单位及时整改", .rectify⟩
theorem rule_1f6be3fb7d81_42 (e : Evidence) :
    inspectCase check_1f6be3fb7d81_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1f6be3fb7d81_42.situation = .yes ∧ e.responseScope check_1f6be3fb7d81_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1f6be3fb7d81_42.branch e = .yes ∧
    e.record check_1f6be3fb7d81_42.branch check_1f6be3fb7d81_42.response = .yes :=
  documented_iff check_1f6be3fb7d81_42 e
example : tests check_1f6be3fb7d81_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第五十九条（节选）　政府投资工程项目因拖欠工程款引发拖欠、克扣劳动者工资的，追究项目负责人的责任。
明列前提下的追责前提及认定核对
-/
def check_f9550d03b971_59 : Rule :=
  ⟨"政府投资工程项目因拖欠工程款引发拖欠、克扣劳动者工资的", "追究项目负责人的责任", .liability⟩
theorem rule_f9550d03b971_59 (e : Evidence) :
    inspectCase check_f9550d03b971_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9550d03b971_59.situation = .yes ∧ e.responseScope check_f9550d03b971_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9550d03b971_59.branch e = .yes ∧
    e.record check_f9550d03b971_59.branch check_f9550d03b971_59.response = .yes :=
  documented_iff check_f9550d03b971_59 e
example : tests check_f9550d03b971_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第二十八条（节选）　对投诉举报、风险监测、转办交办、媒体报道、检验检测发现的问题，监管部门应当进行核查，需要立案查处的，按照行政处罚程序规定进行调查处理。
明列前提下的处理依据转引核对
-/
def check_4dc9ee201108_28 : Rule :=
  ⟨"对投诉举报、风险监测、转办交办、媒体报道、检验检测发现的问题，监管部门应当进行核查，需要立案查处的", "按照行政处罚程序规定进行调查处理", .refer⟩
theorem rule_4dc9ee201108_28 (e : Evidence) :
    inspectCase check_4dc9ee201108_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4dc9ee201108_28.situation = .yes ∧ e.responseScope check_4dc9ee201108_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4dc9ee201108_28.branch e = .yes ∧
    e.record check_4dc9ee201108_28.branch check_4dc9ee201108_28.response = .yes :=
  documented_iff check_4dc9ee201108_28 e
example : tests check_4dc9ee201108_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第三十五条（节选）　医疗机构违反本条例第二十一条规定，拒绝、推诿或者拖延救治因见义勇为负伤人员的，依法追究医疗机构和有关人员的责任。
明列前提下的追责前提及认定核对
-/
def check_7bee37c14c0c_35 : Rule :=
  ⟨"医疗机构违反本条例第二十一条规定，拒绝、推诿或者拖延救治因见义勇为负伤人员的", "依法追究医疗机构和有关人员的责任", .liability⟩
theorem rule_7bee37c14c0c_35 (e : Evidence) :
    inspectCase check_7bee37c14c0c_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7bee37c14c0c_35.situation = .yes ∧ e.responseScope check_7bee37c14c0c_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7bee37c14c0c_35.branch e = .yes ∧
    e.record check_7bee37c14c0c_35.branch check_7bee37c14c0c_35.response = .yes :=
  documented_iff check_7bee37c14c0c_35 e
example : tests check_7bee37c14c0c_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第六十八条（节选）　对能够确认驾驶人的，依法对驾驶人予以处罚。
明列前提下的处罚条件及认定核对
-/
def check_9798e26ad56c_68 : Rule :=
  ⟨"对能够确认驾驶人的", "依法对驾驶人予以处罚", .impose⟩
theorem rule_9798e26ad56c_68 (e : Evidence) :
    inspectCase check_9798e26ad56c_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9798e26ad56c_68.situation = .yes ∧ e.responseScope check_9798e26ad56c_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9798e26ad56c_68.branch e = .yes ∧
    e.record check_9798e26ad56c_68.branch check_9798e26ad56c_68.response = .yes :=
  documented_iff check_9798e26ad56c_68 e
example : tests check_9798e26ad56c_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
