import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第三十九条（节选）　违反本条例规定，建筑施工或者贮存易产生扬尘的物料未采取有效措施防治扬尘污染，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
责令事项及前提核对
-/
def check_03891d383d89_39 : Rule :=
  ⟨"违反本条例规定，建筑施工或者贮存易产生扬尘的物料未采取有效措施防治扬尘污染，受到罚款处罚，被责令改正，拒不改正的", "依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚", .rectify⟩
theorem rule_03891d383d89_39 (e : Evidence) :
    inspectCase check_03891d383d89_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_03891d383d89_39.situation = .yes ∧ e.responseScope check_03891d383d89_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_03891d383d89_39.branch e = .yes ∧
    e.record check_03891d383d89_39.branch check_03891d383d89_39.response = .yes :=
  documented_iff check_03891d383d89_39 e
example : tests check_03891d383d89_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
