import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第四十条（节选）　违反本条例第三十二条第四项规定，在道路临时停车泊位设施、设备上涂抹刻划或者张贴悬挂广告、招牌、标语等的，由城市管理综合执法主管部门责令限期改正；逾期不改正的，处二千元以下罚款。
责令事项及前提核对
-/
def check_f0c272dc9683_40 : Rule :=
  ⟨"违反本条例第三十二条第四项规定，在道路临时停车泊位设施、设备上涂抹刻划或者张贴悬挂广告、招牌、标语等的", "由城市管理综合执法主管部门责令限期改正", .rectify⟩
theorem rule_f0c272dc9683_40 (e : Evidence) :
    inspectCase check_f0c272dc9683_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0c272dc9683_40.situation = .yes ∧ e.responseScope check_f0c272dc9683_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0c272dc9683_40.branch e = .yes ∧
    e.record check_f0c272dc9683_40.branch check_f0c272dc9683_40.response = .yes :=
  documented_iff check_f0c272dc9683_40 e
example : tests check_f0c272dc9683_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
