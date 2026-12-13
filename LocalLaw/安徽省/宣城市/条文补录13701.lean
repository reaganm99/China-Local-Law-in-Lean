import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第六十条（节选）　违反本条例第三十条第一项、第三项、第八项、第九项规定的，由城市管理部门责令改正，依法给予处罚。
责令事项及前提核对
-/
def check_48202f8019e7_60 : Rule :=
  ⟨"违反本条例第三十条第一项、第三项、第八项、第九项规定的", "由城市管理部门责令改正，依法给予处罚", .rectify⟩
theorem rule_48202f8019e7_60 (e : Evidence) :
    inspectCase check_48202f8019e7_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_48202f8019e7_60.situation = .yes ∧ e.responseScope check_48202f8019e7_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_48202f8019e7_60.branch e = .yes ∧
    e.record check_48202f8019e7_60.branch check_48202f8019e7_60.response = .yes :=
  documented_iff check_48202f8019e7_60 e
example : tests check_48202f8019e7_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
