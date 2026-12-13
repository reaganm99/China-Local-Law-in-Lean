import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第二十五条（节选）　国家机关及其工作人员对在湿地保护管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_f2c6e0804ee0_25 : Rule :=
  ⟨"国家机关及其工作人员对在湿地保护管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_f2c6e0804ee0_25 (e : Evidence) :
    inspectCase check_f2c6e0804ee0_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f2c6e0804ee0_25.situation = .yes ∧ e.responseScope check_f2c6e0804ee0_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f2c6e0804ee0_25.branch e = .yes ∧
    e.record check_f2c6e0804ee0_25.branch check_f2c6e0804ee0_25.response = .yes :=
  documented_iff check_f2c6e0804ee0_25 e
example : tests check_f2c6e0804ee0_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
