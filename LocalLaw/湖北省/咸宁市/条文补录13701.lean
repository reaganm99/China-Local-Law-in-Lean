import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第二十九条（节选）　违反本条例第十一条第二款规定，未按照规定对古桂花树进行日常养护的，由古桂花树主管部门进行批评教育，责令限期改正；逾期不改正，造成古桂花树损害或者死亡的，根据古桂花树受损程度追缴其所得的部分或者全部养护补助。
责令事项及前提核对
-/
def check_1d395759dc42_29 : Rule :=
  ⟨"违反本条例第十一条第二款规定，未按照规定对古桂花树进行日常养护的", "由古桂花树主管部门进行批评教育，责令限期改正", .rectify⟩
theorem rule_1d395759dc42_29 (e : Evidence) :
    inspectCase check_1d395759dc42_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1d395759dc42_29.situation = .yes ∧ e.responseScope check_1d395759dc42_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1d395759dc42_29.branch e = .yes ∧
    e.record check_1d395759dc42_29.branch check_1d395759dc42_29.response = .yes :=
  documented_iff check_1d395759dc42_29 e
example : tests check_1d395759dc42_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第三十条（节选）　违反本条例规定，未取得勘查许可证、取水许可证、采矿许可证，擅自勘探、开采、取水，或者未按照相关许可证载明的事项勘探、开采、取水的，由市、县（市、区）人民政府国土资源行政主管部门、水行政主管部门依法予以处罚。
处罚条件及认定核对
-/
def check_78057e6cea68_30 : Rule :=
  ⟨"违反本条例规定，未取得勘查许可证、取水许可证、采矿许可证，擅自勘探、开采、取水，或者未按照相关许可证载明的事项勘探、开采、取水的", "由市、县（市、区）人民政府国土资源行政主管部门、水行政主管部门依法予以处罚", .impose⟩
theorem rule_78057e6cea68_30 (e : Evidence) :
    inspectCase check_78057e6cea68_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_78057e6cea68_30.situation = .yes ∧ e.responseScope check_78057e6cea68_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_78057e6cea68_30.branch e = .yes ∧
    e.record check_78057e6cea68_30.branch check_78057e6cea68_30.response = .yes :=
  documented_iff check_78057e6cea68_30 e
example : tests check_78057e6cea68_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
