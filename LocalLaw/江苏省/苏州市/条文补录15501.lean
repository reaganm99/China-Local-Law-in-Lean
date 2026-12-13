import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第十七条（节选）　因教职员实施的与其职务无关的个人行为造成学生伤害事故的，由致害人承担相应的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_a34320c337fa_17 : Rule :=
  ⟨"因教职员实施的与其职务无关的个人行为造成学生伤害事故的", "由致害人承担相应的法律责任", .liability⟩
theorem rule_a34320c337fa_17 (e : Evidence) :
    inspectCase check_a34320c337fa_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a34320c337fa_17.situation = .yes ∧ e.responseScope check_a34320c337fa_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a34320c337fa_17.branch e = .yes ∧
    e.record check_a34320c337fa_17.branch check_a34320c337fa_17.response = .yes :=
  documented_iff check_a34320c337fa_17 e
example : tests check_a34320c337fa_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第十九条（节选）　因学校和学生以外的第三人的过错造成学生伤害事故的，由第三人承担法律责任。
明示条件分句·追责前提及认定核对
-/
def check_a34320c337fa_19 : Rule :=
  ⟨"因学校和学生以外的第三人的过错造成学生伤害事故的", "由第三人承担法律责任", .liability⟩
theorem rule_a34320c337fa_19 (e : Evidence) :
    inspectCase check_a34320c337fa_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a34320c337fa_19.situation = .yes ∧ e.responseScope check_a34320c337fa_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a34320c337fa_19.branch e = .yes ∧
    e.record check_a34320c337fa_19.branch check_a34320c337fa_19.response = .yes :=
  documented_iff check_a34320c337fa_19 e
example : tests check_a34320c337fa_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第三十七条（节选）　违反本条例第二十三条第一款规定，遗弃或者虐待犬只的，由公安机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_62377885dc7e_37 : Rule :=
  ⟨"违反本条例第二十三条第一款规定，遗弃或者虐待犬只的", "由公安机关责令改正", .rectify⟩
theorem rule_62377885dc7e_37 (e : Evidence) :
    inspectCase check_62377885dc7e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_62377885dc7e_37.situation = .yes ∧ e.responseScope check_62377885dc7e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_62377885dc7e_37.branch e = .yes ∧
    e.record check_62377885dc7e_37.branch check_62377885dc7e_37.response = .yes :=
  documented_iff check_62377885dc7e_37 e
example : tests check_62377885dc7e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
