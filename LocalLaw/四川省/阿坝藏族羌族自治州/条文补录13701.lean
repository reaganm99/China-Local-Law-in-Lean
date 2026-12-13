import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第三十六条（节选）　违反本条例有关规定的公民、法人或者其他组织，由自治州、县（市）人民政府及其有关职能部门责令限期改正；逾期未改正的，依法予以行政处罚。
责令事项及前提核对
-/
def check_13bff76714e9_36 : Rule :=
  ⟨"违反本条例有关规定的公民、法人或者其他组织", "由自治州、县（市）人民政府及其有关职能部门责令限期改正", .rectify⟩
theorem rule_13bff76714e9_36 (e : Evidence) :
    inspectCase check_13bff76714e9_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_13bff76714e9_36.situation = .yes ∧ e.responseScope check_13bff76714e9_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_13bff76714e9_36.branch e = .yes ∧
    e.record check_13bff76714e9_36.branch check_13bff76714e9_36.response = .yes :=
  documented_iff check_13bff76714e9_36 e
example : tests check_13bff76714e9_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第三十八条（节选）　自治州、县（市）人民政府有关部门不依法履行监督管理职责，造成严重后果的，由自治州、县（市）人民政府对主管人员和直接责任人依法予以行政处分。
处分对象及认定核对
-/
def check_13bff76714e9_38 : Rule :=
  ⟨"自治州、县（市）人民政府有关部门不依法履行监督管理职责，造成严重后果的", "由自治州、县（市）人民政府对主管人员和直接责任人依法予以行政处分", .discipline⟩
theorem rule_13bff76714e9_38 (e : Evidence) :
    inspectCase check_13bff76714e9_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_13bff76714e9_38.situation = .yes ∧ e.responseScope check_13bff76714e9_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_13bff76714e9_38.branch e = .yes ∧
    e.record check_13bff76714e9_38.branch check_13bff76714e9_38.response = .yes :=
  documented_iff check_13bff76714e9_38 e
example : tests check_13bff76714e9_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
