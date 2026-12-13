import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第二十六条（节选）　违反本条例规定的行为，《中华人民共和国水法》、《内蒙古自治区农业节水灌溉条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_9230279037de_26 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国水法》、《内蒙古自治区农业节水灌溉条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_9230279037de_26 (e : Evidence) :
    inspectCase check_9230279037de_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9230279037de_26.situation = .yes ∧ e.responseScope check_9230279037de_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9230279037de_26.branch e = .yes ∧
    e.record check_9230279037de_26.branch check_9230279037de_26.response = .yes :=
  documented_iff check_9230279037de_26 e
example : tests check_9230279037de_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第二十七条（节选）　违反本条例规定的行为，有关法律法规已经做出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_846b11b91c01_27 : Rule :=
  ⟨"违反本条例规定的行为，有关法律法规已经做出具体处罚规定的", "从其规定", .refer⟩
theorem rule_846b11b91c01_27 (e : Evidence) :
    inspectCase check_846b11b91c01_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_846b11b91c01_27.situation = .yes ∧ e.responseScope check_846b11b91c01_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_846b11b91c01_27.branch e = .yes ∧
    e.record check_846b11b91c01_27.branch check_846b11b91c01_27.response = .yes :=
  documented_iff check_846b11b91c01_27 e
example : tests check_846b11b91c01_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《巴彦淖尔市阴山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
原文节选
第十五条（节选）　违反本条例第十一条第一款第二项规定的，按照《中华人民共和国文物保护法》第六十六条的规定给予处罚。
处理依据转引核对
-/
def check_fdd9be111385_15 : Rule :=
  ⟨"违反本条例第十一条第一款第二项规定的", "按照《中华人民共和国文物保护法》第六十六条的规定给予处罚", .refer⟩
theorem rule_fdd9be111385_15 (e : Evidence) :
    inspectCase check_fdd9be111385_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fdd9be111385_15.situation = .yes ∧ e.responseScope check_fdd9be111385_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fdd9be111385_15.branch e = .yes ∧
    e.record check_fdd9be111385_15.branch check_fdd9be111385_15.response = .yes :=
  documented_iff check_fdd9be111385_15 e
example : tests check_fdd9be111385_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第三十二条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规已作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_53f7e8d3f7b3_32 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规已作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_53f7e8d3f7b3_32 (e : Evidence) :
    inspectCase check_53f7e8d3f7b3_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_53f7e8d3f7b3_32.situation = .yes ∧ e.responseScope check_53f7e8d3f7b3_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_53f7e8d3f7b3_32.branch e = .yes ∧
    e.record check_53f7e8d3f7b3_32.branch check_53f7e8d3f7b3_32.response = .yes :=
  documented_iff check_53f7e8d3f7b3_32 e
example : tests check_53f7e8d3f7b3_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
