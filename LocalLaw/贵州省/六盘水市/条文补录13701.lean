import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第二十一条（节选）　国家机关及其工作人员在风景名胜区规划、保护、建设、利用和管理等工作中有滥用职权、玩忽职守、徇私舞弊等行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_68ce973a0821_21 : Rule :=
  ⟨"国家机关及其工作人员在风景名胜区规划、保护、建设、利用和管理等工作中有滥用职权、玩忽职守、徇私舞弊等行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_68ce973a0821_21 (e : Evidence) :
    inspectCase check_68ce973a0821_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_68ce973a0821_21.situation = .yes ∧ e.responseScope check_68ce973a0821_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_68ce973a0821_21.branch e = .yes ∧
    e.record check_68ce973a0821_21.branch check_68ce973a0821_21.response = .yes :=
  documented_iff check_68ce973a0821_21 e
example : tests check_68ce973a0821_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文节选
第二十四条（节选）　国家机关及其工作人员在六枝河水资源保护、水污染防治和河道管理等工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_e150380bf383_24 : Rule :=
  ⟨"国家机关及其工作人员在六枝河水资源保护、水污染防治和河道管理等工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_e150380bf383_24 (e : Evidence) :
    inspectCase check_e150380bf383_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e150380bf383_24.situation = .yes ∧ e.responseScope check_e150380bf383_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e150380bf383_24.branch e = .yes ∧
    e.record check_e150380bf383_24.branch check_e150380bf383_24.response = .yes :=
  documented_iff check_e150380bf383_24 e
example : tests check_e150380bf383_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第三十六条（节选）　国家机关及其工作人员违反本条例规定有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_057b76f6d51c_36 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_057b76f6d51c_36 (e : Evidence) :
    inspectCase check_057b76f6d51c_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_057b76f6d51c_36.situation = .yes ∧ e.responseScope check_057b76f6d51c_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_057b76f6d51c_36.branch e = .yes ∧
    e.record check_057b76f6d51c_36.branch check_057b76f6d51c_36.response = .yes :=
  documented_iff check_057b76f6d51c_36 e
example : tests check_057b76f6d51c_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第二十七条（节选）　国家机关及其工作人员在景区管理活动中玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_d6174c76a2a0_27 : Rule :=
  ⟨"国家机关及其工作人员在景区管理活动中玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_d6174c76a2a0_27 (e : Evidence) :
    inspectCase check_d6174c76a2a0_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d6174c76a2a0_27.situation = .yes ∧ e.responseScope check_d6174c76a2a0_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d6174c76a2a0_27.branch e = .yes ∧
    e.record check_d6174c76a2a0_27.branch check_d6174c76a2a0_27.response = .yes :=
  documented_iff check_d6174c76a2a0_27 e
example : tests check_d6174c76a2a0_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
