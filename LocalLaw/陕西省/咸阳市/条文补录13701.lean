import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第六十八条（节选）　违反本条例规定的其他行为，依照《中华人民共和国固体废物污染环境防治法》及相关法律、法规的规定处罚。
处理依据转引核对
-/
def check_ae5fe15a34b6_68 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照《中华人民共和国固体废物污染环境防治法》及相关法律、法规的规定处罚", .refer⟩
theorem rule_ae5fe15a34b6_68 (e : Evidence) :
    inspectCase check_ae5fe15a34b6_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ae5fe15a34b6_68.situation = .yes ∧ e.responseScope check_ae5fe15a34b6_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ae5fe15a34b6_68.branch e = .yes ∧
    e.record check_ae5fe15a34b6_68.branch check_ae5fe15a34b6_68.response = .yes :=
  documented_iff check_ae5fe15a34b6_68 e
example : tests check_ae5fe15a34b6_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
