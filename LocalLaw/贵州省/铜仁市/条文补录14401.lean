import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第三十六条（节选）　相关主管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_4e55d11009e5_36 : Rule :=
  ⟨"相关主管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_4e55d11009e5_36 (e : Evidence) :
    inspectCase check_4e55d11009e5_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4e55d11009e5_36.situation = .yes ∧ e.responseScope check_4e55d11009e5_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4e55d11009e5_36.branch e = .yes ∧
    e.record check_4e55d11009e5_36.branch check_4e55d11009e5_36.response = .yes :=
  documented_iff check_4e55d11009e5_36 e
example : tests check_4e55d11009e5_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第二十五条（节选）　国家机关工作人员在电动摩托车管理工作中不依法履行职责，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_a1ac5bac45f4_25 : Rule :=
  ⟨"国家机关工作人员在电动摩托车管理工作中不依法履行职责，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_a1ac5bac45f4_25 (e : Evidence) :
    inspectCase check_a1ac5bac45f4_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1ac5bac45f4_25.situation = .yes ∧ e.responseScope check_a1ac5bac45f4_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1ac5bac45f4_25.branch e = .yes ∧
    e.record check_a1ac5bac45f4_25.branch check_a1ac5bac45f4_25.response = .yes :=
  documented_iff check_a1ac5bac45f4_25 e
example : tests check_a1ac5bac45f4_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
