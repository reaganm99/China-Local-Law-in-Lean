import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第四十条（节选）　侵占、盗窃或者抢夺农村居民饮水安全工程设备和器材，贪污或者挪用国家水利建设款物，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_fa45f9e20bd7_40 : Rule :=
  ⟨"侵占、盗窃或者抢夺农村居民饮水安全工程设备和器材，贪污或者挪用国家水利建设款物，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_fa45f9e20bd7_40 (e : Evidence) :
    inspectCase check_fa45f9e20bd7_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fa45f9e20bd7_40.situation = .yes ∧ e.responseScope check_fa45f9e20bd7_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fa45f9e20bd7_40.branch e = .yes ∧
    e.record check_fa45f9e20bd7_40.branch check_fa45f9e20bd7_40.response = .yes :=
  documented_iff check_fa45f9e20bd7_40 e
example : tests check_fa45f9e20bd7_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第六十一条（节选）　违反本条例规定，进口、销售超过污染物排放标准的机动车船、非道路移动机械、发动机的，由市场监督管理部门、海关按照职责分工没收违法所得，并处货值金额三倍以下的罚款，没收销毁无法达到污染物排放标准的机动车船、非道路移动机械、发动机。
处罚条件及认定核对
-/
def check_b5e6b62656eb_61 : Rule :=
  ⟨"违反本条例规定，进口、销售超过污染物排放标准的机动车船、非道路移动机械、发动机的", "由市场监督管理部门、海关按照职责分工没收违法所得，并处货值金额三倍以下的罚款，没收销毁无法达到污染物排放标准的机动车船、非道路移动机械、发动机", .impose⟩
theorem rule_b5e6b62656eb_61 (e : Evidence) :
    inspectCase check_b5e6b62656eb_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b5e6b62656eb_61.situation = .yes ∧ e.responseScope check_b5e6b62656eb_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b5e6b62656eb_61.branch e = .yes ∧
    e.record check_b5e6b62656eb_61.branch check_b5e6b62656eb_61.response = .yes :=
  documented_iff check_b5e6b62656eb_61 e
example : tests check_b5e6b62656eb_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
