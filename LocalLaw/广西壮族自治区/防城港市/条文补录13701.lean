import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第三十一条（节选）　违反本条例第二十六条第二款、第三款规定，未按指定的区域停放车辆，或者装卸货物的车辆进入农贸市场未按照规定的路线、区域行驶和装卸，或者将非装卸货物车辆驶入市场商品交易区的，由城市管理部门对机动车处二百元罚款，对非机动车处二十元罚款。
处罚条件及认定核对
-/
def check_46ffe9ea3ee1_31 : Rule :=
  ⟨"违反本条例第二十六条第二款、第三款规定，未按指定的区域停放车辆，或者装卸货物的车辆进入农贸市场未按照规定的路线、区域行驶和装卸，或者将非装卸货物车辆驶入市场商品交易区的", "由城市管理部门对机动车处二百元罚款，对非机动车处二十元罚款", .impose⟩
theorem rule_46ffe9ea3ee1_31 (e : Evidence) :
    inspectCase check_46ffe9ea3ee1_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_46ffe9ea3ee1_31.situation = .yes ∧ e.responseScope check_46ffe9ea3ee1_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_46ffe9ea3ee1_31.branch e = .yes ∧
    e.record check_46ffe9ea3ee1_31.branch check_46ffe9ea3ee1_31.response = .yes :=
  documented_iff check_46ffe9ea3ee1_31 e
example : tests check_46ffe9ea3ee1_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第五十六条（节选）　违反本条例第二十八条第一项规定，破坏或者擅自占用城市绿地或者挤占公共场地垦殖的，责令停止侵害，限期恢复原状，处五百元以上五千元以下罚款。
责令事项及前提核对
-/
def check_4ea739918036_56 : Rule :=
  ⟨"违反本条例第二十八条第一项规定，破坏或者擅自占用城市绿地或者挤占公共场地垦殖的", "责令停止侵害，限期恢复原状，处五百元以上五千元以下罚款", .rectify⟩
theorem rule_4ea739918036_56 (e : Evidence) :
    inspectCase check_4ea739918036_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ea739918036_56.situation = .yes ∧ e.responseScope check_4ea739918036_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ea739918036_56.branch e = .yes ∧
    e.record check_4ea739918036_56.branch check_4ea739918036_56.response = .yes :=
  documented_iff check_4ea739918036_56 e
example : tests check_4ea739918036_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
