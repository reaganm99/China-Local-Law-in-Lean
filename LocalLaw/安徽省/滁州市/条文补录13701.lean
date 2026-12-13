import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第四十八条（节选）　各级人民政府及其有关部门以及有管理和服务职责的工作人员在优化营商环境工作中违反本条例相关规定，未依法履行职责或者侵犯市场主体合法权益的，由有权机关责令改正；情节严重的，对直接负责人和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_3a4a2cfe2c46_48 : Rule :=
  ⟨"各级人民政府及其有关部门以及有管理和服务职责的工作人员在优化营商环境工作中违反本条例相关规定，未依法履行职责或者侵犯市场主体合法权益的", "由有权机关责令改正", .rectify⟩
theorem rule_3a4a2cfe2c46_48 (e : Evidence) :
    inspectCase check_3a4a2cfe2c46_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a4a2cfe2c46_48.situation = .yes ∧ e.responseScope check_3a4a2cfe2c46_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a4a2cfe2c46_48.branch e = .yes ∧
    e.record check_3a4a2cfe2c46_48.branch check_3a4a2cfe2c46_48.response = .yes :=
  documented_iff check_3a4a2cfe2c46_48 e
example : tests check_3a4a2cfe2c46_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第三十八条（节选）　违反本条例规定的其他违法行为，依据有关法律、法规处罚。
处理依据转引核对
-/
def check_a247c38206bb_38 : Rule :=
  ⟨"违反本条例规定的其他违法行为", "依据有关法律、法规处罚", .refer⟩
theorem rule_a247c38206bb_38 (e : Evidence) :
    inspectCase check_a247c38206bb_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a247c38206bb_38.situation = .yes ∧ e.responseScope check_a247c38206bb_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a247c38206bb_38.branch e = .yes ∧
    e.record check_a247c38206bb_38.branch check_a247c38206bb_38.response = .yes :=
  documented_iff check_a247c38206bb_38 e
example : tests check_a247c38206bb_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第三十一条（节选）　违反本条例规定的其他违法行为，依据有关法律、法规处罚。
处理依据转引核对
-/
def check_a13211c19c37_31 : Rule :=
  ⟨"违反本条例规定的其他违法行为", "依据有关法律、法规处罚", .refer⟩
theorem rule_a13211c19c37_31 (e : Evidence) :
    inspectCase check_a13211c19c37_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a13211c19c37_31.situation = .yes ∧ e.responseScope check_a13211c19c37_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a13211c19c37_31.branch e = .yes ∧
    e.record check_a13211c19c37_31.branch check_a13211c19c37_31.response = .yes :=
  documented_iff check_a13211c19c37_31 e
example : tests check_a13211c19c37_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
