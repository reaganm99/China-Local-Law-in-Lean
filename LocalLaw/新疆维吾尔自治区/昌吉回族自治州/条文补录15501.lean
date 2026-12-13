import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第四十条（节选）　违反本条例第三十七条规定，损坏绿化植物及绿化设施的，由城市绿化或者林业和草原主管部门按照职责责令停止违法行为，处一千元以上一万元以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_858cca8d8c7f_40 : Rule :=
  ⟨"违反本条例第三十七条规定，损坏绿化植物及绿化设施的", "由城市绿化或者林业和草原主管部门按照职责责令停止违法行为，处一千元以上一万元以下的罚款", .impose⟩
theorem rule_858cca8d8c7f_40 (e : Evidence) :
    inspectCase check_858cca8d8c7f_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_858cca8d8c7f_40.situation = .yes ∧ e.responseScope check_858cca8d8c7f_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_858cca8d8c7f_40.branch e = .yes ∧
    e.record check_858cca8d8c7f_40.branch check_858cca8d8c7f_40.response = .yes :=
  documented_iff check_858cca8d8c7f_40 e
example : tests check_858cca8d8c7f_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第三十九条（节选）　违反本条例第八条规定的，由城乡容貌环境卫生主管部门或者其委托的组织责令限期改造或者拆除；
明示条件分句·责令事项及前提核对
-/
def check_9c2b5acbd204_39 : Rule :=
  ⟨"违反本条例第八条规定的", "由城乡容貌环境卫生主管部门或者其委托的组织责令限期改造或者拆除", .rectify⟩
theorem rule_9c2b5acbd204_39 (e : Evidence) :
    inspectCase check_9c2b5acbd204_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c2b5acbd204_39.situation = .yes ∧ e.responseScope check_9c2b5acbd204_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c2b5acbd204_39.branch e = .yes ∧
    e.record check_9c2b5acbd204_39.branch check_9c2b5acbd204_39.response = .yes :=
  documented_iff check_9c2b5acbd204_39 e
example : tests check_9c2b5acbd204_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第二十五条（节选）　违反本条例第十三条第九项规定，擅自设置地桩、地锁及其他障碍物阻碍机动车停放和通行的，公共道路范围内由公安机关交通管理部门责令改正，可以处五十元以上五百元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_99fc2cf806ac_25 : Rule :=
  ⟨"违反本条例第十三条第九项规定，擅自设置地桩、地锁及其他障碍物阻碍机动车停放和通行的", "公共道路范围内由公安机关交通管理部门责令改正，可以处五十元以上五百元以下罚款", .impose⟩
theorem rule_99fc2cf806ac_25 (e : Evidence) :
    inspectCase check_99fc2cf806ac_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99fc2cf806ac_25.situation = .yes ∧ e.responseScope check_99fc2cf806ac_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99fc2cf806ac_25.branch e = .yes ∧
    e.record check_99fc2cf806ac_25.branch check_99fc2cf806ac_25.response = .yes :=
  documented_iff check_99fc2cf806ac_25 e
example : tests check_99fc2cf806ac_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
