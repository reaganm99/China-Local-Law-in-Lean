import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第八十五条（节选）　公路客运车辆载客超过额定乘员百分之二十以下或者货运机动车超过核定载质量百分之三十以下的，处三百元罚款。
明列前提下的处罚条件及认定核对
-/
def check_4729a5747ba5_85 : Rule :=
  ⟨"公路客运车辆载客超过额定乘员百分之二十以下或者货运机动车超过核定载质量百分之三十以下的", "处三百元罚款", .impose⟩
theorem rule_4729a5747ba5_85 (e : Evidence) :
    inspectCase check_4729a5747ba5_85 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4729a5747ba5_85.situation = .yes ∧ e.responseScope check_4729a5747ba5_85.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4729a5747ba5_85.branch e = .yes ∧
    e.record check_4729a5747ba5_85.branch check_4729a5747ba5_85.response = .yes :=
  documented_iff check_4729a5747ba5_85 e
example : tests check_4729a5747ba5_85 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第四十条（节选）　标准化工作中涉及国家秘密的，依照《中华人民共和国保守国家秘密法》有关规定执行。
明列前提下的处理依据转引核对
-/
def check_53ed42c2849c_40 : Rule :=
  ⟨"标准化工作中涉及国家秘密的", "依照《中华人民共和国保守国家秘密法》有关规定执行", .refer⟩
theorem rule_53ed42c2849c_40 (e : Evidence) :
    inspectCase check_53ed42c2849c_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_53ed42c2849c_40.situation = .yes ∧ e.responseScope check_53ed42c2849c_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_53ed42c2849c_40.branch e = .yes ∧
    e.record check_53ed42c2849c_40.branch check_53ed42c2849c_40.response = .yes :=
  documented_iff check_53ed42c2849c_40 e
example : tests check_53ed42c2849c_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
