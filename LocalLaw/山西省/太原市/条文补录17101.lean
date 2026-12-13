import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第五十一条（节选）　违反本条例规定，在重点管理区域内饲养犬只未登记的，由公安机关责令限期登记；
明列前提下的责令事项及前提核对
-/
def check_8d9d6755b5dc_51 : Rule :=
  ⟨"违反本条例规定，在重点管理区域内饲养犬只未登记的", "由公安机关责令限期登记", .rectify⟩
theorem rule_8d9d6755b5dc_51 (e : Evidence) :
    inspectCase check_8d9d6755b5dc_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8d9d6755b5dc_51.situation = .yes ∧ e.responseScope check_8d9d6755b5dc_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8d9d6755b5dc_51.branch e = .yes ∧
    e.record check_8d9d6755b5dc_51.branch check_8d9d6755b5dc_51.response = .yes :=
  documented_iff check_8d9d6755b5dc_51 e
example : tests check_8d9d6755b5dc_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第四十八条（节选）　违反本条例规定，急救中心（站）、急救网络医院未按照规定履行医疗急救职责的，由卫生健康主管部门责令限期改正；
明列前提下的责令事项及前提核对
-/
def check_02613bc8e383_48 : Rule :=
  ⟨"违反本条例规定，急救中心（站）、急救网络医院未按照规定履行医疗急救职责的", "由卫生健康主管部门责令限期改正", .rectify⟩
theorem rule_02613bc8e383_48 (e : Evidence) :
    inspectCase check_02613bc8e383_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_02613bc8e383_48.situation = .yes ∧ e.responseScope check_02613bc8e383_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_02613bc8e383_48.branch e = .yes ∧
    e.record check_02613bc8e383_48.branch check_02613bc8e383_48.response = .yes :=
  documented_iff check_02613bc8e383_48 e
example : tests check_02613bc8e383_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
