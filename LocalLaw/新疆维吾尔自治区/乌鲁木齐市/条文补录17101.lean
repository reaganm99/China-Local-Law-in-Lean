import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第二十一条（节选）　有关单位及其工作人员在公共文明行为建设工作中应当遵纪守法、热情服务、秉公执法，对不认真履行职责、不文明执法的，由行政监察部门或者其所在单位予以追究责任和行政处分。
明列前提下的处分对象及认定核对
-/
def check_e38a1a1b5c30_21 : Rule :=
  ⟨"有关单位及其工作人员在公共文明行为建设工作中应当遵纪守法、热情服务、秉公执法，对不认真履行职责、不文明执法的", "由行政监察部门或者其所在单位予以追究责任和行政处分", .discipline⟩
theorem rule_e38a1a1b5c30_21 (e : Evidence) :
    inspectCase check_e38a1a1b5c30_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e38a1a1b5c30_21.situation = .yes ∧ e.responseScope check_e38a1a1b5c30_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e38a1a1b5c30_21.branch e = .yes ∧
    e.record check_e38a1a1b5c30_21.branch check_e38a1a1b5c30_21.response = .yes :=
  documented_iff check_e38a1a1b5c30_21 e
example : tests check_e38a1a1b5c30_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
