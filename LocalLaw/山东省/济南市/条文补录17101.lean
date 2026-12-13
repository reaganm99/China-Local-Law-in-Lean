import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
原文节选
第十一条（节选）　盗窃、损毁、擅自移动、违法收购井盖设施，构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_50cc0b53432a_11 : Rule :=
  ⟨"盗窃、损毁、擅自移动、违法收购井盖设施，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_50cc0b53432a_11 (e : Evidence) :
    inspectCase check_50cc0b53432a_11 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50cc0b53432a_11.situation = .yes ∧ e.responseScope check_50cc0b53432a_11.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50cc0b53432a_11.branch e = .yes ∧
    e.record check_50cc0b53432a_11.branch check_50cc0b53432a_11.response = .yes :=
  documented_iff check_50cc0b53432a_11 e
example : tests check_50cc0b53432a_11 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第四十一条（节选）　违反本条例规定，急救网络医院将急救站出租、承包给单位或者个人的，由县级以上卫生健康行政部门依照《中华人民共和国基本医疗卫生与健康促进法》第一百条的规定予以处罚。
明列前提下的处罚条件及认定核对
-/
def check_cbf5d8cc7190_41 : Rule :=
  ⟨"违反本条例规定，急救网络医院将急救站出租、承包给单位或者个人的", "由县级以上卫生健康行政部门依照《中华人民共和国基本医疗卫生与健康促进法》第一百条的规定予以处罚", .impose⟩
theorem rule_cbf5d8cc7190_41 (e : Evidence) :
    inspectCase check_cbf5d8cc7190_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbf5d8cc7190_41.situation = .yes ∧ e.responseScope check_cbf5d8cc7190_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbf5d8cc7190_41.branch e = .yes ∧
    e.record check_cbf5d8cc7190_41.branch check_cbf5d8cc7190_41.response = .yes :=
  documented_iff check_cbf5d8cc7190_41 e
example : tests check_cbf5d8cc7190_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
