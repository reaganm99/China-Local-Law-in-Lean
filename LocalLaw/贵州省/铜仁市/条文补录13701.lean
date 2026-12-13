import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第三十条（节选）　相关主管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_aa4f062b9e25_30 : Rule :=
  ⟨"相关主管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_aa4f062b9e25_30 (e : Evidence) :
    inspectCase check_aa4f062b9e25_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa4f062b9e25_30.situation = .yes ∧ e.responseScope check_aa4f062b9e25_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa4f062b9e25_30.branch e = .yes ∧
    e.record check_aa4f062b9e25_30.branch check_aa4f062b9e25_30.response = .yes :=
  documented_iff check_aa4f062b9e25_30 e
example : tests check_aa4f062b9e25_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第三十一条（节选）　国家机关及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_04718a3f0212_31 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_04718a3f0212_31 (e : Evidence) :
    inspectCase check_04718a3f0212_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_04718a3f0212_31.situation = .yes ∧ e.responseScope check_04718a3f0212_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_04718a3f0212_31.branch e = .yes ∧
    e.record check_04718a3f0212_31.branch check_04718a3f0212_31.response = .yes :=
  documented_iff check_04718a3f0212_31 e
example : tests check_04718a3f0212_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第三十八条（节选）　相关主管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_adebd5adb14a_38 : Rule :=
  ⟨"相关主管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_adebd5adb14a_38 (e : Evidence) :
    inspectCase check_adebd5adb14a_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_adebd5adb14a_38.situation = .yes ∧ e.responseScope check_adebd5adb14a_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_adebd5adb14a_38.branch e = .yes ∧
    e.record check_adebd5adb14a_38.branch check_adebd5adb14a_38.response = .yes :=
  documented_iff check_adebd5adb14a_38 e
example : tests check_adebd5adb14a_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第三十条（节选）　有关主管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_3a95945bff37_30 : Rule :=
  ⟨"有关主管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_3a95945bff37_30 (e : Evidence) :
    inspectCase check_3a95945bff37_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a95945bff37_30.situation = .yes ∧ e.responseScope check_3a95945bff37_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a95945bff37_30.branch e = .yes ∧
    e.record check_3a95945bff37_30.branch check_3a95945bff37_30.response = .yes :=
  documented_iff check_3a95945bff37_30 e
example : tests check_3a95945bff37_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第二十条（节选）　相关主管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_fb2863c7aff1_20 : Rule :=
  ⟨"相关主管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_fb2863c7aff1_20 (e : Evidence) :
    inspectCase check_fb2863c7aff1_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fb2863c7aff1_20.situation = .yes ∧ e.responseScope check_fb2863c7aff1_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fb2863c7aff1_20.branch e = .yes ∧
    e.record check_fb2863c7aff1_20.branch check_fb2863c7aff1_20.response = .yes :=
  documented_iff check_fb2863c7aff1_20 e
example : tests check_fb2863c7aff1_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
