import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第四十四条（节选）　违反本条例规定，制造社会生活噪声，干扰他人正常生活、工作和学习的，依照《中华人民共和国生态环境法典》处罚；
明示条件分句·处理依据转引核对
-/
def check_6e514d429798_44 : Rule :=
  ⟨"违反本条例规定，制造社会生活噪声，干扰他人正常生活、工作和学习的", "依照《中华人民共和国生态环境法典》处罚", .refer⟩
theorem rule_6e514d429798_44 (e : Evidence) :
    inspectCase check_6e514d429798_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6e514d429798_44.situation = .yes ∧ e.responseScope check_6e514d429798_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6e514d429798_44.branch e = .yes ∧
    e.record check_6e514d429798_44.branch check_6e514d429798_44.response = .yes :=
  documented_iff check_6e514d429798_44 e
example : tests check_6e514d429798_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第三十二条（节选）　违反本条例第十三条规定，驾驶的电动自行车未登记的，由公安机关交通管理部门责令改正，对驾驶人处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_0d4b833aeb67_32 : Rule :=
  ⟨"违反本条例第十三条规定，驾驶的电动自行车未登记的", "由公安机关交通管理部门责令改正，对驾驶人处五十元罚款", .impose⟩
theorem rule_0d4b833aeb67_32 (e : Evidence) :
    inspectCase check_0d4b833aeb67_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0d4b833aeb67_32.situation = .yes ∧ e.responseScope check_0d4b833aeb67_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0d4b833aeb67_32.branch e = .yes ∧
    e.record check_0d4b833aeb67_32.branch check_0d4b833aeb67_32.response = .yes :=
  documented_iff check_0d4b833aeb67_32 e
example : tests check_0d4b833aeb67_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
