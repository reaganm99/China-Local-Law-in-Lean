import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第三十五条（节选）　违反本条例第二十一条规定，未取得动物诊疗许可证从事犬只诊疗活动的，由县级以上地方人民政府农业农村主管部门责令停止诊疗活动，按照国家有关规定给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d1a1f976935f_35 : Rule :=
  ⟨"违反本条例第二十一条规定，未取得动物诊疗许可证从事犬只诊疗活动的", "由县级以上地方人民政府农业农村主管部门责令停止诊疗活动，按照国家有关规定给予处罚", .impose⟩
theorem rule_d1a1f976935f_35 (e : Evidence) :
    inspectCase check_d1a1f976935f_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d1a1f976935f_35.situation = .yes ∧ e.responseScope check_d1a1f976935f_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d1a1f976935f_35.branch e = .yes ∧
    e.record check_d1a1f976935f_35.branch check_d1a1f976935f_35.response = .yes :=
  documented_iff check_d1a1f976935f_35 e
example : tests check_d1a1f976935f_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
