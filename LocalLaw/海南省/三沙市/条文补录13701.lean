import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第二十六条（节选）　违反本规定第二十一条第一项规定，向海水淡化水源保护区内排放污水、倾倒垃圾或者其他污染物的，由市人民政府水行政主管部门依照《中华人民共和国水污染防治法》第八十五条的规定予以处罚。
处罚条件及认定核对
-/
def check_625b6affa2c4_26 : Rule :=
  ⟨"违反本规定第二十一条第一项规定，向海水淡化水源保护区内排放污水、倾倒垃圾或者其他污染物的", "由市人民政府水行政主管部门依照《中华人民共和国水污染防治法》第八十五条的规定予以处罚", .impose⟩
theorem rule_625b6affa2c4_26 (e : Evidence) :
    inspectCase check_625b6affa2c4_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_625b6affa2c4_26.situation = .yes ∧ e.responseScope check_625b6affa2c4_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_625b6affa2c4_26.branch e = .yes ∧
    e.record check_625b6affa2c4_26.branch check_625b6affa2c4_26.response = .yes :=
  documented_iff check_625b6affa2c4_26 e
example : tests check_625b6affa2c4_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第三十一条（节选）　违反本规定的行为，本规定未设定处罚的，依照有关法律法规的规定处罚。
处理依据转引核对
-/
def check_625b6affa2c4_31 : Rule :=
  ⟨"违反本规定的行为，本规定未设定处罚的", "依照有关法律法规的规定处罚", .refer⟩
theorem rule_625b6affa2c4_31 (e : Evidence) :
    inspectCase check_625b6affa2c4_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_625b6affa2c4_31.situation = .yes ∧ e.responseScope check_625b6affa2c4_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_625b6affa2c4_31.branch e = .yes ∧
    e.record check_625b6affa2c4_31.branch check_625b6affa2c4_31.response = .yes :=
  documented_iff check_625b6affa2c4_31 e
example : tests check_625b6affa2c4_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第二十二条（节选）　违反本规定第十三条的规定，在海龟产卵保护区域内进行采石、挖砂、砍伐，以及倾倒、弃置、堆放、处理垃圾和其他固体废物等破坏产卵场环境的，由有关行政主管部门依照有关法律法规的规定予以处罚。
处罚条件及认定核对
-/
def check_3158c292a873_22 : Rule :=
  ⟨"违反本规定第十三条的规定，在海龟产卵保护区域内进行采石、挖砂、砍伐，以及倾倒、弃置、堆放、处理垃圾和其他固体废物等破坏产卵场环境的", "由有关行政主管部门依照有关法律法规的规定予以处罚", .impose⟩
theorem rule_3158c292a873_22 (e : Evidence) :
    inspectCase check_3158c292a873_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3158c292a873_22.situation = .yes ∧ e.responseScope check_3158c292a873_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3158c292a873_22.branch e = .yes ∧
    e.record check_3158c292a873_22.branch check_3158c292a873_22.response = .yes :=
  documented_iff check_3158c292a873_22 e
example : tests check_3158c292a873_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第三十条（节选）　违反本办法规定的行为，本办法未设定处罚，相关法律法规已设定处罚的，从其规定。
处理依据转引核对
-/
def check_1ce80707bce2_30 : Rule :=
  ⟨"违反本办法规定的行为，本办法未设定处罚，相关法律法规已设定处罚的", "从其规定", .refer⟩
theorem rule_1ce80707bce2_30 (e : Evidence) :
    inspectCase check_1ce80707bce2_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1ce80707bce2_30.situation = .yes ∧ e.responseScope check_1ce80707bce2_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1ce80707bce2_30.branch e = .yes ∧
    e.record check_1ce80707bce2_30.branch check_1ce80707bce2_30.response = .yes :=
  documented_iff check_1ce80707bce2_30 e
example : tests check_1ce80707bce2_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
