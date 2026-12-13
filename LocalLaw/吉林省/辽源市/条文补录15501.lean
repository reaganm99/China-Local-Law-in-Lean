import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第三十三条（节选）　违反本条例规定，未办理养犬登记的，由公安机关责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_3d12b3eb342e_33 : Rule :=
  ⟨"违反本条例规定，未办理养犬登记的", "由公安机关责令限期改正", .rectify⟩
theorem rule_3d12b3eb342e_33 (e : Evidence) :
    inspectCase check_3d12b3eb342e_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d12b3eb342e_33.situation = .yes ∧ e.responseScope check_3d12b3eb342e_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d12b3eb342e_33.branch e = .yes ∧
    e.record check_3d12b3eb342e_33.branch check_3d12b3eb342e_33.response = .yes :=
  documented_iff check_3d12b3eb342e_33 e
example : tests check_3d12b3eb342e_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第三十四条（节选）　违反本条例规定，在居民住宅的共用区域养犬的，由公安机关责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_3d12b3eb342e_34 : Rule :=
  ⟨"违反本条例规定，在居民住宅的共用区域养犬的", "由公安机关责令限期改正", .rectify⟩
theorem rule_3d12b3eb342e_34 (e : Evidence) :
    inspectCase check_3d12b3eb342e_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d12b3eb342e_34.situation = .yes ∧ e.responseScope check_3d12b3eb342e_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d12b3eb342e_34.branch e = .yes ∧
    e.record check_3d12b3eb342e_34.branch check_3d12b3eb342e_34.response = .yes :=
  documented_iff check_3d12b3eb342e_34 e
example : tests check_3d12b3eb342e_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第三十九条（节选）　本条例第二十四条规定的犬只禁入场所的监管责任人未履行犬只监管责任的，由公安机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_3d12b3eb342e_39 : Rule :=
  ⟨"本条例第二十四条规定的犬只禁入场所的监管责任人未履行犬只监管责任的", "由公安机关责令改正", .rectify⟩
theorem rule_3d12b3eb342e_39 (e : Evidence) :
    inspectCase check_3d12b3eb342e_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d12b3eb342e_39.situation = .yes ∧ e.responseScope check_3d12b3eb342e_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d12b3eb342e_39.branch e = .yes ∧
    e.record check_3d12b3eb342e_39.branch check_3d12b3eb342e_39.response = .yes :=
  documented_iff check_3d12b3eb342e_39 e
example : tests check_3d12b3eb342e_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第三十七条（节选）　对制止、劝阻不文明行为的公民进行威胁、殴打、侮辱，构成违反治安管理行为的，由公安机关按照《中华人民共和国治安管理处罚法》的有关规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_4bd7faafca9d_37 : Rule :=
  ⟨"对制止、劝阻不文明行为的公民进行威胁、殴打、侮辱，构成违反治安管理行为的", "由公安机关按照《中华人民共和国治安管理处罚法》的有关规定处罚", .impose⟩
theorem rule_4bd7faafca9d_37 (e : Evidence) :
    inspectCase check_4bd7faafca9d_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4bd7faafca9d_37.situation = .yes ∧ e.responseScope check_4bd7faafca9d_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4bd7faafca9d_37.branch e = .yes ∧
    e.record check_4bd7faafca9d_37.branch check_4bd7faafca9d_37.response = .yes :=
  documented_iff check_4bd7faafca9d_37 e
example : tests check_4bd7faafca9d_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
