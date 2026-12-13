import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第五十六条（节选）　违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由城市管理综合执法部门责令停止建设；
明示条件分句·责令事项及前提核对
-/
def check_bfe44ea86808_56 : Rule :=
  ⟨"违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "由城市管理综合执法部门责令停止建设", .rectify⟩
theorem rule_bfe44ea86808_56 (e : Evidence) :
    inspectCase check_bfe44ea86808_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bfe44ea86808_56.situation = .yes ∧ e.responseScope check_bfe44ea86808_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bfe44ea86808_56.branch e = .yes ∧
    e.record check_bfe44ea86808_56.branch check_bfe44ea86808_56.response = .yes :=
  documented_iff check_bfe44ea86808_56 e
example : tests check_bfe44ea86808_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
