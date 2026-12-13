import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_0c7313950453_34 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0c7313950453_34 (e : Evidence) :
    inspectCase check_0c7313950453_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0c7313950453_34.situation = .yes ∧ e.responseScope check_0c7313950453_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0c7313950453_34.branch e = .yes ∧
    e.record check_0c7313950453_34.branch check_0c7313950453_34.response = .yes :=
  documented_iff check_0c7313950453_34 e
example : tests check_0c7313950453_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第三十二条（节选）　节能监督管理人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位给予行政处分；涉嫌犯罪的，移交司法机关处理。
处分对象及认定核对
-/
def check_0939d49d0a2d_32 : Rule :=
  ⟨"节能监督管理人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位给予行政处分", .discipline⟩
theorem rule_0939d49d0a2d_32 (e : Evidence) :
    inspectCase check_0939d49d0a2d_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0939d49d0a2d_32.situation = .yes ∧ e.responseScope check_0939d49d0a2d_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0939d49d0a2d_32.branch e = .yes ∧
    e.record check_0939d49d0a2d_32.branch check_0939d49d0a2d_32.response = .yes :=
  documented_iff check_0939d49d0a2d_32 e
example : tests check_0939d49d0a2d_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第五十九条（节选）　造成损失的，应当依法承担赔偿责任；涉嫌犯罪的，依法追究刑事责任。
赔偿和致损归属核对
-/
def check_0ecadfda04d0_59 : Rule :=
  ⟨"造成损失的", "应当依法承担赔偿责任", .compensate⟩
theorem rule_0ecadfda04d0_59 (e : Evidence) :
    inspectCase check_0ecadfda04d0_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ecadfda04d0_59.situation = .yes ∧ e.responseScope check_0ecadfda04d0_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ecadfda04d0_59.branch e = .yes ∧
    e.record check_0ecadfda04d0_59.branch check_0ecadfda04d0_59.response = .yes :=
  documented_iff check_0ecadfda04d0_59 e
example : tests check_0ecadfda04d0_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
