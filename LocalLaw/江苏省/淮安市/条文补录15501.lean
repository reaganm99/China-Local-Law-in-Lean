import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第五十条（节选）　违反本条例规定，依法应当由城乡规划、住房和城乡建设、环境保护、工商行政管理（市场监督管理）、公安等部门处罚的，由相关部门按照法律、法规的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_0cf3cf18efbb_50 : Rule :=
  ⟨"违反本条例规定，依法应当由城乡规划、住房和城乡建设、环境保护、工商行政管理（市场监督管理）、公安等部门处罚的", "由相关部门按照法律、法规的规定处罚", .impose⟩
theorem rule_0cf3cf18efbb_50 (e : Evidence) :
    inspectCase check_0cf3cf18efbb_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0cf3cf18efbb_50.situation = .yes ∧ e.responseScope check_0cf3cf18efbb_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0cf3cf18efbb_50.branch e = .yes ∧
    e.record check_0cf3cf18efbb_50.branch check_0cf3cf18efbb_50.response = .yes :=
  documented_iff check_0cf3cf18efbb_50 e
example : tests check_0cf3cf18efbb_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
