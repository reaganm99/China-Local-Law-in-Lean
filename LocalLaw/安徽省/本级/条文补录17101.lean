import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第六十七条（节选）　违反本条例规定，在中药材种植过程中使用剧毒、高毒农药的，由县级以上人民政府农业农村、公安等部门依法给予处罚。
明列前提下的处罚条件及认定核对
-/
def check_bf5cddcf6d71_67 : Rule :=
  ⟨"违反本条例规定，在中药材种植过程中使用剧毒、高毒农药的", "由县级以上人民政府农业农村、公安等部门依法给予处罚", .impose⟩
theorem rule_bf5cddcf6d71_67 (e : Evidence) :
    inspectCase check_bf5cddcf6d71_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf5cddcf6d71_67.situation = .yes ∧ e.responseScope check_bf5cddcf6d71_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf5cddcf6d71_67.branch e = .yes ∧
    e.record check_bf5cddcf6d71_67.branch check_bf5cddcf6d71_67.response = .yes :=
  documented_iff check_bf5cddcf6d71_67 e
example : tests check_bf5cddcf6d71_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第十五条（节选）　公民应据实举报，凡捏造事实、制造伪证、利用举报诬告陷害他人的，应追究其责任；
明列前提下的追责前提及认定核对
-/
def check_16e73e429b23_15 : Rule :=
  ⟨"公民应据实举报，凡捏造事实、制造伪证、利用举报诬告陷害他人的", "应追究其责任", .liability⟩
theorem rule_16e73e429b23_15 (e : Evidence) :
    inspectCase check_16e73e429b23_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16e73e429b23_15.situation = .yes ∧ e.responseScope check_16e73e429b23_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16e73e429b23_15.branch e = .yes ∧
    e.record check_16e73e429b23_15.branch check_16e73e429b23_15.response = .yes :=
  documented_iff check_16e73e429b23_15 e
example : tests check_16e73e429b23_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第四十一条（节选）　违反本条例规定，造成重大农业生态环境污染和破坏事故，导致公私财产重大损失或者人身伤亡等严重后果，构成犯罪的，依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_41386f0ad75b_41 : Rule :=
  ⟨"违反本条例规定，造成重大农业生态环境污染和破坏事故，导致公私财产重大损失或者人身伤亡等严重后果，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_41386f0ad75b_41 (e : Evidence) :
    inspectCase check_41386f0ad75b_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_41386f0ad75b_41.situation = .yes ∧ e.responseScope check_41386f0ad75b_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_41386f0ad75b_41.branch e = .yes ∧
    e.record check_41386f0ad75b_41.branch check_41386f0ad75b_41.response = .yes :=
  documented_iff check_41386f0ad75b_41 e
example : tests check_41386f0ad75b_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第二十九条（节选）　侮辱、殴打教师的，应根据不同情况，分别给予行政处分或行政处罚；
明列前提下的处分对象及认定核对
-/
def check_1c27c6e89571_29 : Rule :=
  ⟨"侮辱、殴打教师的", "应根据不同情况，分别给予行政处分或行政处罚", .discipline⟩
theorem rule_1c27c6e89571_29 (e : Evidence) :
    inspectCase check_1c27c6e89571_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c27c6e89571_29.situation = .yes ∧ e.responseScope check_1c27c6e89571_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c27c6e89571_29.branch e = .yes ∧
    e.record check_1c27c6e89571_29.branch check_1c27c6e89571_29.response = .yes :=
  documented_iff check_1c27c6e89571_29 e
example : tests check_1c27c6e89571_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第七十四条（节选）　驾驶非机动车造成交通事故后逃逸，尚不构成犯罪的，处五百元罚款。
明列前提下的处罚条件及认定核对
-/
def check_aef7a980b8d3_74 : Rule :=
  ⟨"驾驶非机动车造成交通事故后逃逸，尚不构成犯罪的", "处五百元罚款", .impose⟩
theorem rule_aef7a980b8d3_74 (e : Evidence) :
    inspectCase check_aef7a980b8d3_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aef7a980b8d3_74.situation = .yes ∧ e.responseScope check_aef7a980b8d3_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aef7a980b8d3_74.branch e = .yes ∧
    e.record check_aef7a980b8d3_74.branch check_aef7a980b8d3_74.response = .yes :=
  documented_iff check_aef7a980b8d3_74 e
example : tests check_aef7a980b8d3_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第七十八条（节选）　机动车安全技术检验机构不按照机动车国家安全技术标准进行检验，出具虚假检验结果的，处所收检验费用的八倍罚款。
明列前提下的处罚条件及认定核对
-/
def check_aef7a980b8d3_78 : Rule :=
  ⟨"机动车安全技术检验机构不按照机动车国家安全技术标准进行检验，出具虚假检验结果的", "处所收检验费用的八倍罚款", .impose⟩
theorem rule_aef7a980b8d3_78 (e : Evidence) :
    inspectCase check_aef7a980b8d3_78 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aef7a980b8d3_78.situation = .yes ∧ e.responseScope check_aef7a980b8d3_78.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aef7a980b8d3_78.branch e = .yes ∧
    e.record check_aef7a980b8d3_78.branch check_aef7a980b8d3_78.response = .yes :=
  documented_iff check_aef7a980b8d3_78 e
example : tests check_aef7a980b8d3_78 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第四十条（节选）　违反本条例第二十四条第二款规定，医疗机构或者医务人员拒绝、推诿、拖延救治见义勇为负伤人员的，依法追究医疗机构和有关人员责任。
明列前提下的追责前提及认定核对
-/
def check_24a5bc6495e9_40 : Rule :=
  ⟨"违反本条例第二十四条第二款规定，医疗机构或者医务人员拒绝、推诿、拖延救治见义勇为负伤人员的", "依法追究医疗机构和有关人员责任", .liability⟩
theorem rule_24a5bc6495e9_40 (e : Evidence) :
    inspectCase check_24a5bc6495e9_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_24a5bc6495e9_40.situation = .yes ∧ e.responseScope check_24a5bc6495e9_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_24a5bc6495e9_40.branch e = .yes ∧
    e.record check_24a5bc6495e9_40.branch check_24a5bc6495e9_40.response = .yes :=
  documented_iff check_24a5bc6495e9_40 e
example : tests check_24a5bc6495e9_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第二十六条（节选）　各部门、各单位的预算支出应当严格按照预算科目执行，确需进行预算资金调剂的，按照国务院财政部门的规定办理。
明列前提下的处理依据转引核对
-/
def check_b59635758246_26 : Rule :=
  ⟨"各部门、各单位的预算支出应当严格按照预算科目执行，确需进行预算资金调剂的", "按照国务院财政部门的规定办理", .refer⟩
theorem rule_b59635758246_26 (e : Evidence) :
    inspectCase check_b59635758246_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b59635758246_26.situation = .yes ∧ e.responseScope check_b59635758246_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b59635758246_26.branch e = .yes ∧
    e.record check_b59635758246_26.branch check_b59635758246_26.response = .yes :=
  documented_iff check_b59635758246_26 e
example : tests check_b59635758246_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
