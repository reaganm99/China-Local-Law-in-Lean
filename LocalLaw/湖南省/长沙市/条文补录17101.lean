import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第三十八条（节选）　违反本条例第十三条规定，在禁止养犬区饲养、繁殖、经营犬只或者在严格管理区内饲养、繁殖、经营危险犬只的，由公安机关责令限期改正；
明列前提下的责令事项及前提核对
-/
def check_ec363f4c69fb_38 : Rule :=
  ⟨"违反本条例第十三条规定，在禁止养犬区饲养、繁殖、经营犬只或者在严格管理区内饲养、繁殖、经营危险犬只的", "由公安机关责令限期改正", .rectify⟩
theorem rule_ec363f4c69fb_38 (e : Evidence) :
    inspectCase check_ec363f4c69fb_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ec363f4c69fb_38.situation = .yes ∧ e.responseScope check_ec363f4c69fb_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ec363f4c69fb_38.branch e = .yes ∧
    e.record check_ec363f4c69fb_38.branch check_ec363f4c69fb_38.response = .yes :=
  documented_iff check_ec363f4c69fb_38 e
example : tests check_ec363f4c69fb_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第四十一条（节选）　违反本条例第十六条第一款规定，未经公安机关许可饲养犬只的，由公安机关责令限期改正；
明列前提下的责令事项及前提核对
-/
def check_ec363f4c69fb_41 : Rule :=
  ⟨"违反本条例第十六条第一款规定，未经公安机关许可饲养犬只的", "由公安机关责令限期改正", .rectify⟩
theorem rule_ec363f4c69fb_41 (e : Evidence) :
    inspectCase check_ec363f4c69fb_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ec363f4c69fb_41.situation = .yes ∧ e.responseScope check_ec363f4c69fb_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ec363f4c69fb_41.branch e = .yes ∧
    e.record check_ec363f4c69fb_41.branch check_ec363f4c69fb_41.response = .yes :=
  documented_iff check_ec363f4c69fb_41 e
example : tests check_ec363f4c69fb_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第三十六条（节选）　卫生、公安、交通等部门和单位及其工作人员在院前医疗急救工作中，玩忽职守、滥用职权、徇私舞弊的，依法追究责任。
明列前提下的追责前提及认定核对
-/
def check_83b81b3316f7_36 : Rule :=
  ⟨"卫生、公安、交通等部门和单位及其工作人员在院前医疗急救工作中，玩忽职守、滥用职权、徇私舞弊的", "依法追究责任", .liability⟩
theorem rule_83b81b3316f7_36 (e : Evidence) :
    inspectCase check_83b81b3316f7_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_83b81b3316f7_36.situation = .yes ∧ e.responseScope check_83b81b3316f7_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_83b81b3316f7_36.branch e = .yes ∧
    e.record check_83b81b3316f7_36.branch check_83b81b3316f7_36.response = .yes :=
  documented_iff check_83b81b3316f7_36 e
example : tests check_83b81b3316f7_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
