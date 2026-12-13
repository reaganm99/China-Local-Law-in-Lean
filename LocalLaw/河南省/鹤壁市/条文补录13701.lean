import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第三十五条（节选）　对违反本条例规定的行为，由市、县（区）市容环境卫生行政主管部门按照本条例规定予以处罚。
处罚条件及认定核对
-/
def check_c9df224107f8_35 : Rule :=
  ⟨"对违反本条例规定的行为", "由市、县（区）市容环境卫生行政主管部门按照本条例规定予以处罚", .impose⟩
theorem rule_c9df224107f8_35 (e : Evidence) :
    inspectCase check_c9df224107f8_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c9df224107f8_35.situation = .yes ∧ e.responseScope check_c9df224107f8_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c9df224107f8_35.branch e = .yes ∧
    e.record check_c9df224107f8_35.branch check_c9df224107f8_35.response = .yes :=
  documented_iff check_c9df224107f8_35 e
example : tests check_c9df224107f8_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第四十七条（节选）　违反本条例第三十条规定的，责令限期处理；逾期未处理的，予以没收，并处禽类每只五十元，畜类每头一百元罚款。
责令事项及前提核对
-/
def check_c9df224107f8_47 : Rule :=
  ⟨"违反本条例第三十条规定的", "责令限期处理", .rectify⟩
theorem rule_c9df224107f8_47 (e : Evidence) :
    inspectCase check_c9df224107f8_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c9df224107f8_47.situation = .yes ∧ e.responseScope check_c9df224107f8_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c9df224107f8_47.branch e = .yes ∧
    e.record check_c9df224107f8_47.branch check_c9df224107f8_47.response = .yes :=
  documented_iff check_c9df224107f8_47 e
example : tests check_c9df224107f8_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
