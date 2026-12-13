import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第四十四条（节选）　违反本条例第二十四条第三项规定，擅自拆除或者损坏文物保护单位、历史建筑的，由文物、规划等主管部门按照各自职责责令改正，并依法予以处罚。
责令事项及前提核对
-/
def check_234192e19514_44 : Rule :=
  ⟨"违反本条例第二十四条第三项规定，擅自拆除或者损坏文物保护单位、历史建筑的", "由文物、规划等主管部门按照各自职责责令改正，并依法予以处罚", .rectify⟩
theorem rule_234192e19514_44 (e : Evidence) :
    inspectCase check_234192e19514_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_234192e19514_44.situation = .yes ∧ e.responseScope check_234192e19514_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_234192e19514_44.branch e = .yes ∧
    e.record check_234192e19514_44.branch check_234192e19514_44.response = .yes :=
  documented_iff check_234192e19514_44 e
example : tests check_234192e19514_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，适用其规定。
处理依据转引核对
-/
def check_8833c3937c2f_38 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "适用其规定", .refer⟩
theorem rule_8833c3937c2f_38 (e : Evidence) :
    inspectCase check_8833c3937c2f_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8833c3937c2f_38.situation = .yes ∧ e.responseScope check_8833c3937c2f_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8833c3937c2f_38.branch e = .yes ∧
    e.record check_8833c3937c2f_38.branch check_8833c3937c2f_38.response = .yes :=
  documented_iff check_8833c3937c2f_38 e
example : tests check_8833c3937c2f_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《扬州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
原文节选
第二十一条（节选）　对违反本条例规定的行为，依据有关法律、法规追究其责任。
处理依据转引核对
-/
def check_c75f1b44cabf_21 : Rule :=
  ⟨"对违反本条例规定的行为", "依据有关法律、法规追究其责任", .refer⟩
theorem rule_c75f1b44cabf_21 (e : Evidence) :
    inspectCase check_c75f1b44cabf_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c75f1b44cabf_21.situation = .yes ∧ e.responseScope check_c75f1b44cabf_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c75f1b44cabf_21.branch e = .yes ∧
    e.record check_c75f1b44cabf_21.branch check_c75f1b44cabf_21.response = .yes :=
  documented_iff check_c75f1b44cabf_21 e
example : tests check_c75f1b44cabf_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
