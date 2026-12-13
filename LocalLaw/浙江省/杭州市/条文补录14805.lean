import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第三十八条（节选）　未经审核擅自出版地名密集出版物的，由地名主管部门责令停止发行，没收非法所得，并可处以３００元以上３０００元以下的罚款。
责令事项及前提核对
-/
def check_de0b118bafec_38 : Rule :=
  ⟨"未经审核擅自出版地名密集出版物的", "由地名主管部门责令停止发行，没收非法所得，并可处以３００元以上３０００元以下的罚款", .rectify⟩
theorem rule_de0b118bafec_38 (e : Evidence) :
    inspectCase check_de0b118bafec_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_de0b118bafec_38.situation = .yes ∧ e.responseScope check_de0b118bafec_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_de0b118bafec_38.branch e = .yes ∧
    e.record check_de0b118bafec_38.branch check_de0b118bafec_38.response = .yes :=
  documented_iff check_de0b118bafec_38 e
example : tests check_de0b118bafec_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第四十三条（节选）　违反本条例第二十七条第一款第三项、第六项、第七项规定的，由燃气主管部门责令限期改正；逾期不改正的，对单位处一万元以上十万元以下罚款，对个人处五百元以上一千元以下罚款。
责令事项及前提核对
-/
def check_3538b5e4481e_43 : Rule :=
  ⟨"违反本条例第二十七条第一款第三项、第六项、第七项规定的", "由燃气主管部门责令限期改正", .rectify⟩
theorem rule_3538b5e4481e_43 (e : Evidence) :
    inspectCase check_3538b5e4481e_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3538b5e4481e_43.situation = .yes ∧ e.responseScope check_3538b5e4481e_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3538b5e4481e_43.branch e = .yes ∧
    e.record check_3538b5e4481e_43.branch check_3538b5e4481e_43.response = .yes :=
  documented_iff check_3538b5e4481e_43 e
example : tests check_3538b5e4481e_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
