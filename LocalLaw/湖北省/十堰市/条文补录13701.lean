import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第五十七条（节选）　建设单位、物业服务人违反本条例第四十八条第一款、第三款，销售或者变相销售车位（库）的，由房屋主管部门或者政府指定的其他部门，责令改正，退还违法所得，并处违法所得一倍以上三倍以下罚款；未按照规定出租车位（库）的，责令限期改正，没收违法所得，并处违法所得一倍以上三倍以下罚款。
责令事项及前提核对
-/
def check_2c1429b4073b_57 : Rule :=
  ⟨"建设单位、物业服务人违反本条例第四十八条第一款、第三款，销售或者变相销售车位（库）的", "由房屋主管部门或者政府指定的其他部门，责令改正，退还违法所得，并处违法所得一倍以上三倍以下罚款", .rectify⟩
theorem rule_2c1429b4073b_57 (e : Evidence) :
    inspectCase check_2c1429b4073b_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2c1429b4073b_57.situation = .yes ∧ e.responseScope check_2c1429b4073b_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2c1429b4073b_57.branch e = .yes ∧
    e.record check_2c1429b4073b_57.branch check_2c1429b4073b_57.response = .yes :=
  documented_iff check_2c1429b4073b_57 e
example : tests check_2c1429b4073b_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第二十九条（节选）　违反本条例规定构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_9e6c0abf6ecb_29 : Rule :=
  ⟨"违反本条例规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_9e6c0abf6ecb_29 (e : Evidence) :
    inspectCase check_9e6c0abf6ecb_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9e6c0abf6ecb_29.situation = .yes ∧ e.responseScope check_9e6c0abf6ecb_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9e6c0abf6ecb_29.branch e = .yes ∧
    e.record check_9e6c0abf6ecb_29.branch check_9e6c0abf6ecb_29.response = .yes :=
  documented_iff check_9e6c0abf6ecb_29 e
example : tests check_9e6c0abf6ecb_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
