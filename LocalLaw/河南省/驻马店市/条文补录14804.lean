import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_6bfc63f50cca_41 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_6bfc63f50cca_41 (e : Evidence) :
    inspectCase check_6bfc63f50cca_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6bfc63f50cca_41.situation = .yes ∧ e.responseScope check_6bfc63f50cca_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6bfc63f50cca_41.branch e = .yes ∧
    e.record check_6bfc63f50cca_41.branch check_6bfc63f50cca_41.response = .yes :=
  documented_iff check_6bfc63f50cca_41 e
example : tests check_6bfc63f50cca_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第四十三条（节选）　违反本条例第二十五条第九项、第十项规定的，由市政设施主管部门责令停止违法行为，限期改正，可以处五千元以上二万元以下罚款。
责令事项及前提核对
-/
def check_6bfc63f50cca_43 : Rule :=
  ⟨"违反本条例第二十五条第九项、第十项规定的", "由市政设施主管部门责令停止违法行为，限期改正，可以处五千元以上二万元以下罚款", .rectify⟩
theorem rule_6bfc63f50cca_43 (e : Evidence) :
    inspectCase check_6bfc63f50cca_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6bfc63f50cca_43.situation = .yes ∧ e.responseScope check_6bfc63f50cca_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6bfc63f50cca_43.branch e = .yes ∧
    e.record check_6bfc63f50cca_43.branch check_6bfc63f50cca_43.response = .yes :=
  documented_iff check_6bfc63f50cca_43 e
example : tests check_6bfc63f50cca_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第四十四条（节选）　违反本条例第二十九条第五项至第八项规定的，由市政设施主管部门责令停止违法行为，限期改正，可以处五千元以上二万元以下罚款。
责令事项及前提核对
-/
def check_6bfc63f50cca_44 : Rule :=
  ⟨"违反本条例第二十九条第五项至第八项规定的", "由市政设施主管部门责令停止违法行为，限期改正，可以处五千元以上二万元以下罚款", .rectify⟩
theorem rule_6bfc63f50cca_44 (e : Evidence) :
    inspectCase check_6bfc63f50cca_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6bfc63f50cca_44.situation = .yes ∧ e.responseScope check_6bfc63f50cca_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6bfc63f50cca_44.branch e = .yes ∧
    e.record check_6bfc63f50cca_44.branch check_6bfc63f50cca_44.response = .yes :=
  documented_iff check_6bfc63f50cca_44 e
example : tests check_6bfc63f50cca_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第四十五条（节选）　违反本条例第四十条第七项规定的，由市政设施主管部门处二百元罚款。
处罚条件及认定核对
-/
def check_6bfc63f50cca_45 : Rule :=
  ⟨"违反本条例第四十条第七项规定的", "由市政设施主管部门处二百元罚款", .impose⟩
theorem rule_6bfc63f50cca_45 (e : Evidence) :
    inspectCase check_6bfc63f50cca_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6bfc63f50cca_45.situation = .yes ∧ e.responseScope check_6bfc63f50cca_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6bfc63f50cca_45.branch e = .yes ∧
    e.record check_6bfc63f50cca_45.branch check_6bfc63f50cca_45.response = .yes :=
  documented_iff check_6bfc63f50cca_45 e
example : tests check_6bfc63f50cca_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第二十二条（节选）　有关部门及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的，对直接负责的主管人员和其他直接责任人员依法予以处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_106b3a7d4343_22 : Rule :=
  ⟨"有关部门及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的", "对直接负责的主管人员和其他直接责任人员依法予以处分", .discipline⟩
theorem rule_106b3a7d4343_22 (e : Evidence) :
    inspectCase check_106b3a7d4343_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_106b3a7d4343_22.situation = .yes ∧ e.responseScope check_106b3a7d4343_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_106b3a7d4343_22.branch e = .yes ∧
    e.record check_106b3a7d4343_22.branch check_106b3a7d4343_22.response = .yes :=
  documented_iff check_106b3a7d4343_22 e
example : tests check_106b3a7d4343_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_106b3a7d4343_23 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_106b3a7d4343_23 (e : Evidence) :
    inspectCase check_106b3a7d4343_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_106b3a7d4343_23.situation = .yes ∧ e.responseScope check_106b3a7d4343_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_106b3a7d4343_23.branch e = .yes ∧
    e.record check_106b3a7d4343_23.branch check_106b3a7d4343_23.response = .yes :=
  documented_iff check_106b3a7d4343_23 e
example : tests check_106b3a7d4343_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
