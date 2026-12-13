import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第十七条（节选）　未按照规定配建停车设施的，由市、县(市、区)城乡规划主管部门责令限期改正并依法处罚。
责令事项及前提核对
-/
def check_9d8a6119fcd8_17 : Rule :=
  ⟨"未按照规定配建停车设施的", "由市、县(市、区)城乡规划主管部门责令限期改正并依法处罚", .rectify⟩
theorem rule_9d8a6119fcd8_17 (e : Evidence) :
    inspectCase check_9d8a6119fcd8_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d8a6119fcd8_17.situation = .yes ∧ e.responseScope check_9d8a6119fcd8_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d8a6119fcd8_17.branch e = .yes ∧
    e.record check_9d8a6119fcd8_17.branch check_9d8a6119fcd8_17.response = .yes :=
  documented_iff check_9d8a6119fcd8_17 e
example : tests check_9d8a6119fcd8_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第二十二条（节选）　违反本规定规定的行为，其他法律、法规已有处罚规定，由有关部门按照其规定予以处罚。
处罚条件及认定核对
-/
def check_f69eb893d04a_22 : Rule :=
  ⟨"违反本规定规定的行为", "其他法律、法规已有处罚规定，由有关部门按照其规定予以处罚", .impose⟩
theorem rule_f69eb893d04a_22 (e : Evidence) :
    inspectCase check_f69eb893d04a_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f69eb893d04a_22.situation = .yes ∧ e.responseScope check_f69eb893d04a_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f69eb893d04a_22.branch e = .yes ∧
    e.record check_f69eb893d04a_22.branch check_f69eb893d04a_22.response = .yes :=
  documented_iff check_f69eb893d04a_22 e
example : tests check_f69eb893d04a_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第十九条（节选）　单位或者个人在责任区内的饮食业油烟净化、排放不符合国家饮食业油烟排放标准的，由市、区城市管理行政执法部门或者县人民政府生态环境主管部门依法给予处罚。
处罚条件及认定核对
-/
def check_9f76b7a09ac8_19 : Rule :=
  ⟨"单位或者个人在责任区内的饮食业油烟净化、排放不符合国家饮食业油烟排放标准的", "由市、区城市管理行政执法部门或者县人民政府生态环境主管部门依法给予处罚", .impose⟩
theorem rule_9f76b7a09ac8_19 (e : Evidence) :
    inspectCase check_9f76b7a09ac8_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9f76b7a09ac8_19.situation = .yes ∧ e.responseScope check_9f76b7a09ac8_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9f76b7a09ac8_19.branch e = .yes ∧
    e.record check_9f76b7a09ac8_19.branch check_9f76b7a09ac8_19.response = .yes :=
  documented_iff check_9f76b7a09ac8_19 e
example : tests check_9f76b7a09ac8_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
