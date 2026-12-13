import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第三十三条（节选）　各级人民政府和县级以上人民政府有关部门及其工作人员擅自增加或者变相增加办事环节、办事材料、办事时限，或者违法实施行政检查、行政处罚、行政强制等侵犯市场主体合法权益、损害营商环境行为的，依法追究责任。
追责前提及认定核对
-/
def check_10063d1d9c6d_33 : Rule :=
  ⟨"各级人民政府和县级以上人民政府有关部门及其工作人员擅自增加或者变相增加办事环节、办事材料、办事时限，或者违法实施行政检查、行政处罚、行政强制等侵犯市场主体合法权益、损害营商环境行为的", "依法追究责任", .liability⟩
theorem rule_10063d1d9c6d_33 (e : Evidence) :
    inspectCase check_10063d1d9c6d_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10063d1d9c6d_33.situation = .yes ∧ e.responseScope check_10063d1d9c6d_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10063d1d9c6d_33.branch e = .yes ∧
    e.record check_10063d1d9c6d_33.branch check_10063d1d9c6d_33.response = .yes :=
  documented_iff check_10063d1d9c6d_33 e
example : tests check_10063d1d9c6d_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第五十四条（节选）　未经批准进行临时建设、未按照批准内容进行临时建设或者临时建（构）筑物超过批准期限不拆除的，由城市管理综合执法部门责令限期拆除，可以并处临时建设工程造价一倍的罚款。
责令事项及前提核对
-/
def check_8f1c9dab5d9a_54 : Rule :=
  ⟨"未经批准进行临时建设、未按照批准内容进行临时建设或者临时建（构）筑物超过批准期限不拆除的", "由城市管理综合执法部门责令限期拆除，可以并处临时建设工程造价一倍的罚款", .rectify⟩
theorem rule_8f1c9dab5d9a_54 (e : Evidence) :
    inspectCase check_8f1c9dab5d9a_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f1c9dab5d9a_54.situation = .yes ∧ e.responseScope check_8f1c9dab5d9a_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f1c9dab5d9a_54.branch e = .yes ∧
    e.record check_8f1c9dab5d9a_54.branch check_8f1c9dab5d9a_54.response = .yes :=
  documented_iff check_8f1c9dab5d9a_54 e
example : tests check_8f1c9dab5d9a_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第四十二条（节选）　违反本条例第三十一条、第三十四条规定的，由林业行政主管部门依照《中华人民共和国森林法》《中华人民共和国森林法实施条例》《森林防火条例》等法律法规予以处罚。
处罚条件及认定核对
-/
def check_846c0842bf23_42 : Rule :=
  ⟨"违反本条例第三十一条、第三十四条规定的", "由林业行政主管部门依照《中华人民共和国森林法》《中华人民共和国森林法实施条例》《森林防火条例》等法律法规予以处罚", .impose⟩
theorem rule_846c0842bf23_42 (e : Evidence) :
    inspectCase check_846c0842bf23_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_846c0842bf23_42.situation = .yes ∧ e.responseScope check_846c0842bf23_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_846c0842bf23_42.branch e = .yes ∧
    e.record check_846c0842bf23_42.branch check_846c0842bf23_42.response = .yes :=
  documented_iff check_846c0842bf23_42 e
example : tests check_846c0842bf23_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第四十四条（节选）　违反本条例规定的其他违法行为，按照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_846c0842bf23_44 : Rule :=
  ⟨"违反本条例规定的其他违法行为", "按照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_846c0842bf23_44 (e : Evidence) :
    inspectCase check_846c0842bf23_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_846c0842bf23_44.situation = .yes ∧ e.responseScope check_846c0842bf23_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_846c0842bf23_44.branch e = .yes ∧
    e.record check_846c0842bf23_44.branch check_846c0842bf23_44.response = .yes :=
  documented_iff check_846c0842bf23_44 e
example : tests check_846c0842bf23_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
