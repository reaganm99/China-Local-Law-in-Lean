import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第四十七条（节选）　违反本条例第十八条规定，擅自改变停车场使用性质或者缩小使用范围的，由市公安机关交通管理部门责令限期恢复使用；
明示条件分句·责令事项及前提核对
-/
def check_ba7e7447f6be_47 : Rule :=
  ⟨"违反本条例第十八条规定，擅自改变停车场使用性质或者缩小使用范围的", "由市公安机关交通管理部门责令限期恢复使用", .rectify⟩
theorem rule_ba7e7447f6be_47 (e : Evidence) :
    inspectCase check_ba7e7447f6be_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ba7e7447f6be_47.situation = .yes ∧ e.responseScope check_ba7e7447f6be_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ba7e7447f6be_47.branch e = .yes ∧
    e.record check_ba7e7447f6be_47.branch check_ba7e7447f6be_47.response = .yes :=
  documented_iff check_ba7e7447f6be_47 e
example : tests check_ba7e7447f6be_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第三十六条（节选）　违反本条例第十七条第八项规定，向水井、沟渠、池塘、河流等水体直接排放畜禽养殖粪便、污水、丢弃禽畜尸体，倾倒其他废物的，由昭平县人民政府环境保护主管部门委托黄姚镇人民政府依照《中华人民共和国水污染防治法》的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_ce885d2d1320_36 : Rule :=
  ⟨"违反本条例第十七条第八项规定，向水井、沟渠、池塘、河流等水体直接排放畜禽养殖粪便、污水、丢弃禽畜尸体，倾倒其他废物的", "由昭平县人民政府环境保护主管部门委托黄姚镇人民政府依照《中华人民共和国水污染防治法》的规定予以处罚", .impose⟩
theorem rule_ce885d2d1320_36 (e : Evidence) :
    inspectCase check_ce885d2d1320_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce885d2d1320_36.situation = .yes ∧ e.responseScope check_ce885d2d1320_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce885d2d1320_36.branch e = .yes ∧
    e.record check_ce885d2d1320_36.branch check_ce885d2d1320_36.response = .yes :=
  documented_iff check_ce885d2d1320_36 e
example : tests check_ce885d2d1320_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
