import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第五十三条（节选）　违反本条例第二十八条规定，在公园内焚烧树枝树叶、垃圾或者其他杂物，向公园排放烟尘或者有毒有害气体，向公园内湖泊、水池等水体倾倒、抛洒废弃物或者排放污水、废水的，按照《中华人民共和国大气污染防治法》《中华人民共和国水污染防治法》《广州市大气污染防治规定》《广州市水务管理条例》《广州市水域市容环境卫生管理条例》等有关法律法规的规定处理。
明列前提下的处理依据转引核对
-/
def check_7f49e8eb3eca_53 : Rule :=
  ⟨"违反本条例第二十八条规定，在公园内焚烧树枝树叶、垃圾或者其他杂物，向公园排放烟尘或者有毒有害气体，向公园内湖泊、水池等水体倾倒、抛洒废弃物或者排放污水、废水的", "按照《中华人民共和国大气污染防治法》《中华人民共和国水污染防治法》《广州市大气污染防治规定》《广州市水务管理条例》《广州市水域市容环境卫生管理条例》等有关法律法规的规定处理", .refer⟩
theorem rule_7f49e8eb3eca_53 (e : Evidence) :
    inspectCase check_7f49e8eb3eca_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f49e8eb3eca_53.situation = .yes ∧ e.responseScope check_7f49e8eb3eca_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f49e8eb3eca_53.branch e = .yes ∧
    e.record check_7f49e8eb3eca_53.branch check_7f49e8eb3eca_53.response = .yes :=
  documented_iff check_7f49e8eb3eca_53 e
example : tests check_7f49e8eb3eca_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
