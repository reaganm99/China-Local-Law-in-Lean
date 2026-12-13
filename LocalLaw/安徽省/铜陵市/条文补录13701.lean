import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第三十二条（节选）　对违反本条例规定的行为，已实行相对集中行政处罚权的，按照城市管理相对集中行政处罚权相关规定执行。
处理依据转引核对
-/
def check_118ab32d3244_32 : Rule :=
  ⟨"对违反本条例规定的行为，已实行相对集中行政处罚权的", "按照城市管理相对集中行政处罚权相关规定执行", .refer⟩
theorem rule_118ab32d3244_32 (e : Evidence) :
    inspectCase check_118ab32d3244_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_118ab32d3244_32.situation = .yes ∧ e.responseScope check_118ab32d3244_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_118ab32d3244_32.branch e = .yes ∧
    e.record check_118ab32d3244_32.branch check_118ab32d3244_32.response = .yes :=
  documented_iff check_118ab32d3244_32 e
example : tests check_118ab32d3244_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第三十五条（节选）　违反本办法规定，建筑施工或者贮存易产生扬尘的物料未采取有效措施防治扬尘污染受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
责令事项及前提核对
-/
def check_94eb813a40e6_35 : Rule :=
  ⟨"违反本办法规定，建筑施工或者贮存易产生扬尘的物料未采取有效措施防治扬尘污染受到罚款处罚，被责令改正，拒不改正的", "依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚", .rectify⟩
theorem rule_94eb813a40e6_35 (e : Evidence) :
    inspectCase check_94eb813a40e6_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94eb813a40e6_35.situation = .yes ∧ e.responseScope check_94eb813a40e6_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94eb813a40e6_35.branch e = .yes ∧
    e.record check_94eb813a40e6_35.branch check_94eb813a40e6_35.response = .yes :=
  documented_iff check_94eb813a40e6_35 e
example : tests check_94eb813a40e6_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
