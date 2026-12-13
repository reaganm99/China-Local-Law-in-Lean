import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第二十五条（节选）　开展创新应用活动的智能网联车辆，违反道路交通安全、道路运输法律法规或者发生交通事故的，由公安机关交通管理部门、交通运输主管部门按照国家有关规定调查和处理。
明示条件分句·处理依据转引核对
-/
def check_88b65eb38de8_25 : Rule :=
  ⟨"开展创新应用活动的智能网联车辆，违反道路交通安全、道路运输法律法规或者发生交通事故的", "由公安机关交通管理部门、交通运输主管部门按照国家有关规定调查和处理", .refer⟩
theorem rule_88b65eb38de8_25 (e : Evidence) :
    inspectCase check_88b65eb38de8_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_88b65eb38de8_25.situation = .yes ∧ e.responseScope check_88b65eb38de8_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_88b65eb38de8_25.branch e = .yes ∧
    e.record check_88b65eb38de8_25.branch check_88b65eb38de8_25.response = .yes :=
  documented_iff check_88b65eb38de8_25 e
example : tests check_88b65eb38de8_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第四十二条（节选）　违反本条例第三十条规定，当事人不履行义务，并且有侮辱、恐吓、殴打等行为，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_eaa655a05615_42 : Rule :=
  ⟨"违反本条例第三十条规定，当事人不履行义务，并且有侮辱、恐吓、殴打等行为，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_eaa655a05615_42 (e : Evidence) :
    inspectCase check_eaa655a05615_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eaa655a05615_42.situation = .yes ∧ e.responseScope check_eaa655a05615_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eaa655a05615_42.branch e = .yes ∧
    e.record check_eaa655a05615_42.branch check_eaa655a05615_42.response = .yes :=
  documented_iff check_eaa655a05615_42 e
example : tests check_eaa655a05615_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
