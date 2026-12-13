import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第三十五条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、国务院《农药管理条例》等有关法律、法规已作出处罚规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_96e963d41a3b_35 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国生态环境法典》、国务院《农药管理条例》等有关法律、法规已作出处罚规定的", "从其规定", .refer⟩
theorem rule_96e963d41a3b_35 (e : Evidence) :
    inspectCase check_96e963d41a3b_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_96e963d41a3b_35.situation = .yes ∧ e.responseScope check_96e963d41a3b_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_96e963d41a3b_35.branch e = .yes ∧
    e.record check_96e963d41a3b_35.branch check_96e963d41a3b_35.response = .yes :=
  documented_iff check_96e963d41a3b_35 e
example : tests check_96e963d41a3b_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
