import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第七十八条（节选）　违反本条例规定，有破坏自然资源、污染环境、损害生态系统或者破坏黄河文化遗产等违法行为的，依据有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_14ccc0c73646_78 : Rule :=
  ⟨"违反本条例规定，有破坏自然资源、污染环境、损害生态系统或者破坏黄河文化遗产等违法行为的", "依据有关法律、法规的规定予以处罚", .refer⟩
theorem rule_14ccc0c73646_78 (e : Evidence) :
    inspectCase check_14ccc0c73646_78 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_14ccc0c73646_78.situation = .yes ∧ e.responseScope check_14ccc0c73646_78.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_14ccc0c73646_78.branch e = .yes ∧
    e.record check_14ccc0c73646_78.branch check_14ccc0c73646_78.response = .yes :=
  documented_iff check_14ccc0c73646_78 e
example : tests check_14ccc0c73646_78 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
