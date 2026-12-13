import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第三十四条（节选）　违反本条例规定的行为，《中华人民共和国消防法》《内蒙古自治区消防条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_15495d608bd7_34 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国消防法》《内蒙古自治区消防条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_15495d608bd7_34 (e : Evidence) :
    inspectCase check_15495d608bd7_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_15495d608bd7_34.situation = .yes ∧ e.responseScope check_15495d608bd7_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_15495d608bd7_34.branch e = .yes ∧
    e.record check_15495d608bd7_34.branch check_15495d608bd7_34.response = .yes :=
  documented_iff check_15495d608bd7_34 e
example : tests check_15495d608bd7_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
