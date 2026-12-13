import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第五十六条（节选）　市住房公积金管理中心违反本条例行为，法律、行政法规有处罚规定的，依照其规定予以处罚。
处理依据转引核对
-/
def check_545467a8a381_56 : Rule :=
  ⟨"市住房公积金管理中心违反本条例行为，法律、行政法规有处罚规定的", "依照其规定予以处罚", .refer⟩
theorem rule_545467a8a381_56 (e : Evidence) :
    inspectCase check_545467a8a381_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_545467a8a381_56.situation = .yes ∧ e.responseScope check_545467a8a381_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_545467a8a381_56.branch e = .yes ∧
    e.record check_545467a8a381_56.branch check_545467a8a381_56.response = .yes :=
  documented_iff check_545467a8a381_56 e
example : tests check_545467a8a381_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第四十八条（节选）　科学技术等相关行政部门及其工作人员，在科技成果转化活动中玩忽职守、滥用职权、徇私舞弊或者有其他失职、渎职行为的，由任免机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_6fa23c517bf7_48 : Rule :=
  ⟨"科学技术等相关行政部门及其工作人员，在科技成果转化活动中玩忽职守、滥用职权、徇私舞弊或者有其他失职、渎职行为的", "由任免机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_6fa23c517bf7_48 (e : Evidence) :
    inspectCase check_6fa23c517bf7_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6fa23c517bf7_48.situation = .yes ∧ e.responseScope check_6fa23c517bf7_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6fa23c517bf7_48.branch e = .yes ∧
    e.record check_6fa23c517bf7_48.branch check_6fa23c517bf7_48.response = .yes :=
  documented_iff check_6fa23c517bf7_48 e
example : tests check_6fa23c517bf7_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第三十七条（节选）　被欺凌的学生受到损害的，可以依法提出民事赔偿的要求。
赔偿和致损归属核对
-/
def check_7c815777aa26_37 : Rule :=
  ⟨"被欺凌的学生受到损害的", "可以依法提出民事赔偿的要求", .compensate⟩
theorem rule_7c815777aa26_37 (e : Evidence) :
    inspectCase check_7c815777aa26_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7c815777aa26_37.situation = .yes ∧ e.responseScope check_7c815777aa26_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7c815777aa26_37.branch e = .yes ∧
    e.record check_7c815777aa26_37.branch check_7c815777aa26_37.response = .yes :=
  documented_iff check_7c815777aa26_37 e
example : tests check_7c815777aa26_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第五十五条（节选）　违反本条例规定，在复学、升学、就业等方面歧视有不良行为、严重不良行为、犯罪行为未成年人的，由所在单位或者教育行政、人力资源和社会保障等部门责令改正；拒不改正的，对直接负责的主管人员或者其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_7748fcb17c58_55 : Rule :=
  ⟨"违反本条例规定，在复学、升学、就业等方面歧视有不良行为、严重不良行为、犯罪行为未成年人的", "由所在单位或者教育行政、人力资源和社会保障等部门责令改正", .rectify⟩
theorem rule_7748fcb17c58_55 (e : Evidence) :
    inspectCase check_7748fcb17c58_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7748fcb17c58_55.situation = .yes ∧ e.responseScope check_7748fcb17c58_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7748fcb17c58_55.branch e = .yes ∧
    e.record check_7748fcb17c58_55.branch check_7748fcb17c58_55.response = .yes :=
  documented_iff check_7748fcb17c58_55 e
example : tests check_7748fcb17c58_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
