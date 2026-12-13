import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第三十六条（节选）　违反本条例第十七条规定，伪造、变造或者买卖养犬登记证、犬牌的，由公安机关依照《中华人民共和国治安管理处罚法》相关规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_6274aa828133_36 : Rule :=
  ⟨"违反本条例第十七条规定，伪造、变造或者买卖养犬登记证、犬牌的", "由公安机关依照《中华人民共和国治安管理处罚法》相关规定予以处罚", .impose⟩
theorem rule_6274aa828133_36 (e : Evidence) :
    inspectCase check_6274aa828133_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6274aa828133_36.situation = .yes ∧ e.responseScope check_6274aa828133_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6274aa828133_36.branch e = .yes ∧
    e.record check_6274aa828133_36.branch check_6274aa828133_36.response = .yes :=
  documented_iff check_6274aa828133_36 e
example : tests check_6274aa828133_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
