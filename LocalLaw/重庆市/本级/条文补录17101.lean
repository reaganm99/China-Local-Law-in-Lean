import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第二条（节选）　凡在本市行政区域内拐卖妇女、儿童或收买被拐卖的妇女、儿童，以及阻碍解救被拐卖的妇女、儿童的，依照《中华人民共和国刑法》追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_bf225a005086_2 : Rule :=
  ⟨"凡在本市行政区域内拐卖妇女、儿童或收买被拐卖的妇女、儿童，以及阻碍解救被拐卖的妇女、儿童的", "依照《中华人民共和国刑法》追究刑事责任", .liability⟩
theorem rule_bf225a005086_2 (e : Evidence) :
    inspectCase check_bf225a005086_2 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf225a005086_2.situation = .yes ∧ e.responseScope check_bf225a005086_2.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf225a005086_2.branch e = .yes ∧
    e.record check_bf225a005086_2.branch check_bf225a005086_2.response = .yes :=
  documented_iff check_bf225a005086_2 e
example : tests check_bf225a005086_2 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第五十五条（节选）　对违反本条例规定的行为，《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国防汛条例》等法律、法规已有法律责任规定的，依照有关规定执行。
明列前提下的处理依据转引核对
-/
def check_fc6ab9ce9327_55 : Rule :=
  ⟨"对违反本条例规定的行为，《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国防汛条例》等法律、法规已有法律责任规定的", "依照有关规定执行", .refer⟩
theorem rule_fc6ab9ce9327_55 (e : Evidence) :
    inspectCase check_fc6ab9ce9327_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc6ab9ce9327_55.situation = .yes ∧ e.responseScope check_fc6ab9ce9327_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc6ab9ce9327_55.branch e = .yes ∧
    e.record check_fc6ab9ce9327_55.branch check_fc6ab9ce9327_55.response = .yes :=
  documented_iff check_fc6ab9ce9327_55 e
example : tests check_fc6ab9ce9327_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第五十六条（节选）　违反本条例规定，在复学、升学、就业等方面歧视接受专门教育、专门矫治教育、社区矫正、被采取戒毒措施以及刑满释放的未成年人的，由所在单位或者教育行政、人力资源和社会保障等部门责令改正；
明列前提下的责令事项及前提核对
-/
def check_da9d7d22325c_56 : Rule :=
  ⟨"违反本条例规定，在复学、升学、就业等方面歧视接受专门教育、专门矫治教育、社区矫正、被采取戒毒措施以及刑满释放的未成年人的", "由所在单位或者教育行政、人力资源和社会保障等部门责令改正", .rectify⟩
theorem rule_da9d7d22325c_56 (e : Evidence) :
    inspectCase check_da9d7d22325c_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da9d7d22325c_56.situation = .yes ∧ e.responseScope check_da9d7d22325c_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da9d7d22325c_56.branch e = .yes ∧
    e.record check_da9d7d22325c_56.branch check_da9d7d22325c_56.response = .yes :=
  documented_iff check_da9d7d22325c_56 e
example : tests check_da9d7d22325c_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
