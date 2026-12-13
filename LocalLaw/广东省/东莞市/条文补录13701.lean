import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第二十四条（节选）　城市管理综合执法部门作出罚款的行政处罚决定，当事人在法定期限内不申请行政复议或者不提起行政诉讼，经催告仍不履行的，城市管理综合执法部门可以将查封、扣押的财物依法拍卖抵缴罚款。
处罚条件及认定核对
-/
def check_ddb2befdfc25_24 : Rule :=
  ⟨"城市管理综合执法部门作出罚款的行政处罚决定，当事人在法定期限内不申请行政复议或者不提起行政诉讼，经催告仍不履行的", "城市管理综合执法部门可以将查封、扣押的财物依法拍卖抵缴罚款", .impose⟩
theorem rule_ddb2befdfc25_24 (e : Evidence) :
    inspectCase check_ddb2befdfc25_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ddb2befdfc25_24.situation = .yes ∧ e.responseScope check_ddb2befdfc25_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ddb2befdfc25_24.branch e = .yes ∧
    e.record check_ddb2befdfc25_24.branch check_ddb2befdfc25_24.response = .yes :=
  documented_iff check_ddb2befdfc25_24 e
example : tests check_ddb2befdfc25_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第二十六条（节选）　违反本条例规定，在履行挥发性有机物污染防治监督管理职责中玩忽职守、滥用职权、徇私舞弊的，对负有责任的领导人员和直接责任人员，依法给予处分。
处分对象及认定核对
-/
def check_f323c20a92b8_26 : Rule :=
  ⟨"违反本条例规定，在履行挥发性有机物污染防治监督管理职责中玩忽职守、滥用职权、徇私舞弊的", "对负有责任的领导人员和直接责任人员，依法给予处分", .discipline⟩
theorem rule_f323c20a92b8_26 (e : Evidence) :
    inspectCase check_f323c20a92b8_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f323c20a92b8_26.situation = .yes ∧ e.responseScope check_f323c20a92b8_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f323c20a92b8_26.branch e = .yes ∧
    e.record check_f323c20a92b8_26.branch check_f323c20a92b8_26.response = .yes :=
  documented_iff check_f323c20a92b8_26 e
example : tests check_f323c20a92b8_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第六十三条（节选）　物业服务人违反本条例第四十一条第三项、第四十七条第二款规定，未及时对物业管理区域内发生的违法违规行为予以劝阻、制止，或者在劝阻、制止无效时未及时报告有关部门的，由有关部门依法处罚。
处罚条件及认定核对
-/
def check_0c0536d35958_63 : Rule :=
  ⟨"物业服务人违反本条例第四十一条第三项、第四十七条第二款规定，未及时对物业管理区域内发生的违法违规行为予以劝阻、制止，或者在劝阻、制止无效时未及时报告有关部门的", "由有关部门依法处罚", .impose⟩
theorem rule_0c0536d35958_63 (e : Evidence) :
    inspectCase check_0c0536d35958_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0c0536d35958_63.situation = .yes ∧ e.responseScope check_0c0536d35958_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0c0536d35958_63.branch e = .yes ∧
    e.record check_0c0536d35958_63.branch check_0c0536d35958_63.response = .yes :=
  documented_iff check_0c0536d35958_63 e
example : tests check_0c0536d35958_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第六十四条（节选）　违反本条例第二十五条、第二十八条、第三十三条、第三十四条、第四十条的有关规定，依法处罚。
处罚条件及认定核对
-/
def check_01c1ef5b7e52_64 : Rule :=
  ⟨"违反本条例第二十五条、第二十八条、第三十三条、第三十四条、第四十条的有关规定", "依法处罚", .impose⟩
theorem rule_01c1ef5b7e52_64 (e : Evidence) :
    inspectCase check_01c1ef5b7e52_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_01c1ef5b7e52_64.situation = .yes ∧ e.responseScope check_01c1ef5b7e52_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_01c1ef5b7e52_64.branch e = .yes ∧
    e.record check_01c1ef5b7e52_64.branch check_01c1ef5b7e52_64.response = .yes :=
  documented_iff check_01c1ef5b7e52_64 e
example : tests check_01c1ef5b7e52_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第三十条（节选）　违反本条例第十四条第四项的规定，零散工业废水产生单位将全部或者部分零散工业废水未经转移处理直接排放的，由生态环境部门依法予以处罚。
处罚条件及认定核对
-/
def check_5075cc15ef91_30 : Rule :=
  ⟨"违反本条例第十四条第四项的规定，零散工业废水产生单位将全部或者部分零散工业废水未经转移处理直接排放的", "由生态环境部门依法予以处罚", .impose⟩
theorem rule_5075cc15ef91_30 (e : Evidence) :
    inspectCase check_5075cc15ef91_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5075cc15ef91_30.situation = .yes ∧ e.responseScope check_5075cc15ef91_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5075cc15ef91_30.branch e = .yes ∧
    e.record check_5075cc15ef91_30.branch check_5075cc15ef91_30.response = .yes :=
  documented_iff check_5075cc15ef91_30 e
example : tests check_5075cc15ef91_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第四十六条（节选）　违反本条例第二十三条至第二十七条有关规定，依法处罚。
处罚条件及认定核对
-/
def check_9e981f3d65a4_46 : Rule :=
  ⟨"违反本条例第二十三条至第二十七条有关规定", "依法处罚", .impose⟩
theorem rule_9e981f3d65a4_46 (e : Evidence) :
    inspectCase check_9e981f3d65a4_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9e981f3d65a4_46.situation = .yes ∧ e.responseScope check_9e981f3d65a4_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9e981f3d65a4_46.branch e = .yes ∧
    e.record check_9e981f3d65a4_46.branch check_9e981f3d65a4_46.response = .yes :=
  documented_iff check_9e981f3d65a4_46 e
example : tests check_9e981f3d65a4_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
