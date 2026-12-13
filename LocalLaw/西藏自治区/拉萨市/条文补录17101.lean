import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第三十七条（节选）　违反本条例规定，在禁止养犬区饲养、繁殖、经营犬只或者在重点管理区内饲养、繁殖、经营禁养犬只的，由公安机关责令限期改正；
明列前提下的责令事项及前提核对
-/
def check_d62ee5de5ed7_37 : Rule :=
  ⟨"违反本条例规定，在禁止养犬区饲养、繁殖、经营犬只或者在重点管理区内饲养、繁殖、经营禁养犬只的", "由公安机关责令限期改正", .rectify⟩
theorem rule_d62ee5de5ed7_37 (e : Evidence) :
    inspectCase check_d62ee5de5ed7_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d62ee5de5ed7_37.situation = .yes ∧ e.responseScope check_d62ee5de5ed7_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d62ee5de5ed7_37.branch e = .yes ∧
    e.record check_d62ee5de5ed7_37.branch check_d62ee5de5ed7_37.response = .yes :=
  documented_iff check_d62ee5de5ed7_37 e
example : tests check_d62ee5de5ed7_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
