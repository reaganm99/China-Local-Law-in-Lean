import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第三十九条（节选）　国家机关工作人员有实施、参与、包庇违法建设以及阻挠违法建设处理工作行为的，依法给予行政处分。
处分对象及认定核对
-/
def check_fc9e81568cf3_39 : Rule :=
  ⟨"国家机关工作人员有实施、参与、包庇违法建设以及阻挠违法建设处理工作行为的", "依法给予行政处分", .discipline⟩
theorem rule_fc9e81568cf3_39 (e : Evidence) :
    inspectCase check_fc9e81568cf3_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc9e81568cf3_39.situation = .yes ∧ e.responseScope check_fc9e81568cf3_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc9e81568cf3_39.branch e = .yes ∧
    e.record check_fc9e81568cf3_39.branch check_fc9e81568cf3_39.response = .yes :=
  documented_iff check_fc9e81568cf3_39 e
example : tests check_fc9e81568cf3_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第五十条（节选）　违反第二十三条第二款规定的，责令限期清理，对单位处以每处（张）五百元罚款，罚款最高不超过一万元；对个人处以每处（张）五十元罚款，罚款最高不超过五千元。
责令事项及前提核对
-/
def check_f98936faa82b_50 : Rule :=
  ⟨"违反第二十三条第二款规定的", "责令限期清理，对单位处以每处（张）五百元罚款，罚款最高不超过一万元", .rectify⟩
theorem rule_f98936faa82b_50 (e : Evidence) :
    inspectCase check_f98936faa82b_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f98936faa82b_50.situation = .yes ∧ e.responseScope check_f98936faa82b_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f98936faa82b_50.branch e = .yes ∧
    e.record check_f98936faa82b_50.branch check_f98936faa82b_50.response = .yes :=
  documented_iff check_f98936faa82b_50 e
example : tests check_f98936faa82b_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
