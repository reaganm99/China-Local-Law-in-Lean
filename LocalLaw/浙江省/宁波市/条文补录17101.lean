import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第四十一条（节选）　海关对私自携带、运输、邮寄属于国家所有的档案、属于集体和个人所有的对国家和社会具有保存价值或者应当保密的档案以及这些档案复制件出境的，依照《中华人民共和国海关法》的有关规定予以处罚。
明列前提下的处罚条件及认定核对
-/
def check_3cae32e0732e_41 : Rule :=
  ⟨"海关对私自携带、运输、邮寄属于国家所有的档案、属于集体和个人所有的对国家和社会具有保存价值或者应当保密的档案以及这些档案复制件出境的", "依照《中华人民共和国海关法》的有关规定予以处罚", .impose⟩
theorem rule_3cae32e0732e_41 (e : Evidence) :
    inspectCase check_3cae32e0732e_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3cae32e0732e_41.situation = .yes ∧ e.responseScope check_3cae32e0732e_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3cae32e0732e_41.branch e = .yes ∧
    e.record check_3cae32e0732e_41.branch check_3cae32e0732e_41.response = .yes :=
  documented_iff check_3cae32e0732e_41 e
example : tests check_3cae32e0732e_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
