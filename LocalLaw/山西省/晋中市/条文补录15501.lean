import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第三十七条（节选）　违反本条例第十五条第一款规定的，由城市管理综合行政执法部门予以警告，并处五十元以上一百元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_57b87593fd10_37 : Rule :=
  ⟨"违反本条例第十五条第一款规定的", "由城市管理综合行政执法部门予以警告，并处五十元以上一百元以下罚款", .impose⟩
theorem rule_57b87593fd10_37 (e : Evidence) :
    inspectCase check_57b87593fd10_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57b87593fd10_37.situation = .yes ∧ e.responseScope check_57b87593fd10_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57b87593fd10_37.branch e = .yes ∧
    e.record check_57b87593fd10_37.branch check_57b87593fd10_37.response = .yes :=
  documented_iff check_57b87593fd10_37 e
example : tests check_57b87593fd10_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第四十条（节选）　违反本条例第十八条第一款至第三款规定的，由公安机关交通管理部门依照相关规定进行处理。
明示条件分句·处理依据转引核对
-/
def check_57b87593fd10_40 : Rule :=
  ⟨"违反本条例第十八条第一款至第三款规定的", "由公安机关交通管理部门依照相关规定进行处理", .refer⟩
theorem rule_57b87593fd10_40 (e : Evidence) :
    inspectCase check_57b87593fd10_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57b87593fd10_40.situation = .yes ∧ e.responseScope check_57b87593fd10_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57b87593fd10_40.branch e = .yes ∧
    e.record check_57b87593fd10_40.branch check_57b87593fd10_40.response = .yes :=
  documented_iff check_57b87593fd10_40 e
example : tests check_57b87593fd10_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第四十五条（节选）　违反本条例第二十三条规定的，由公安机关交通管理部门依照相关规定进行处理。
明示条件分句·处理依据转引核对
-/
def check_57b87593fd10_45 : Rule :=
  ⟨"违反本条例第二十三条规定的", "由公安机关交通管理部门依照相关规定进行处理", .refer⟩
theorem rule_57b87593fd10_45 (e : Evidence) :
    inspectCase check_57b87593fd10_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57b87593fd10_45.situation = .yes ∧ e.responseScope check_57b87593fd10_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57b87593fd10_45.branch e = .yes ∧
    e.record check_57b87593fd10_45.branch check_57b87593fd10_45.response = .yes :=
  documented_iff check_57b87593fd10_45 e
example : tests check_57b87593fd10_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
