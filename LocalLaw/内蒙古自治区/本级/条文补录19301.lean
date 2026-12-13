import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第四十九条（节选）　扶贫开发行政主管部门或者其他有关部门工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_c79355125bd7_49 : Rule :=
  ⟨"扶贫开发行政主管部门或者其他有关部门工作人员违反本条例规定，有下列行为之一的", "由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_c79355125bd7_49 (e : Evidence) :
    inspectCase check_c79355125bd7_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c79355125bd7_49.situation = .yes ∧ e.responseScope check_c79355125bd7_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c79355125bd7_49.branch e = .yes ∧
    e.record check_c79355125bd7_49.branch check_c79355125bd7_49.response = .yes :=
  documented_iff check_c79355125bd7_49 e
example : tests check_c79355125bd7_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第五十六条（节选）　行人、乘车人、非机动车驾驶人违反道路交通安全法律、法规等有关规定，处警告或者5元至50元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_01492ff1935c_56 : Rule :=
  ⟨"行人、乘车人、非机动车驾驶人违反道路交通安全法律、法规等有关规定", "处警告或者5元至50元罚款", .impose⟩
theorem rule_01492ff1935c_56 (e : Evidence) :
    inspectCase check_01492ff1935c_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_01492ff1935c_56.situation = .yes ∧ e.responseScope check_01492ff1935c_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_01492ff1935c_56.branch e = .yes ∧
    e.record check_01492ff1935c_56.branch check_01492ff1935c_56.response = .yes :=
  documented_iff check_01492ff1935c_56 e
example : tests check_01492ff1935c_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第六十四条（节选）　未取得机动车驾驶证驾驶机动车的，或者将机动车交由未取得机动车驾驶证的人驾驶的，处2000元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_01492ff1935c_64 : Rule :=
  ⟨"未取得机动车驾驶证驾驶机动车的，或者将机动车交由未取得机动车驾驶证的人驾驶的", "处2000元罚款", .impose⟩
theorem rule_01492ff1935c_64 (e : Evidence) :
    inspectCase check_01492ff1935c_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_01492ff1935c_64.situation = .yes ∧ e.responseScope check_01492ff1935c_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_01492ff1935c_64.branch e = .yes ∧
    e.record check_01492ff1935c_64.branch check_01492ff1935c_64.response = .yes :=
  documented_iff check_01492ff1935c_64 e
example : tests check_01492ff1935c_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第五十六条（节选）　违反本条例规定，各级人民政府及其有关部门未经公平竞争审查或者未通过公平竞争审查出台政策措施以及违反法律法规、国家有关规定，限制或者排斥民营经济组织参与政府采购、招标投标活动的，由有权机关责令改正，造成不良后果或者影响的，对负有责任的领导人员和直接责任人员依法给予处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_0905180b55ea_56 : Rule :=
  ⟨"违反本条例规定，各级人民政府及其有关部门未经公平竞争审查或者未通过公平竞争审查出台政策措施以及违反法律法规、国家有关规定，限制或者排斥民营经济组织参与政府采购、招标投标活动的，由有权机关责令改正，造成不良后果或者影响的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_0905180b55ea_56 (e : Evidence) :
    inspectCase check_0905180b55ea_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0905180b55ea_56.situation = .yes ∧ e.responseScope check_0905180b55ea_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0905180b55ea_56.branch e = .yes ∧
    e.record check_0905180b55ea_56.branch check_0905180b55ea_56.response = .yes :=
  documented_iff check_0905180b55ea_56 e
example : tests check_0905180b55ea_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第五十六条（节选）　拒不改正的，处违法生产、销售产品货值金额百分之三十的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_ebdd3694c9a4_56 : Rule :=
  ⟨"拒不改正的", "处违法生产、销售产品货值金额百分之三十的罚款", .impose⟩
theorem rule_ebdd3694c9a4_56 (e : Evidence) :
    inspectCase check_ebdd3694c9a4_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ebdd3694c9a4_56.situation = .yes ∧ e.responseScope check_ebdd3694c9a4_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ebdd3694c9a4_56.branch e = .yes ∧
    e.record check_ebdd3694c9a4_56.branch check_ebdd3694c9a4_56.response = .yes :=
  documented_iff check_ebdd3694c9a4_56 e
example : tests check_ebdd3694c9a4_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
