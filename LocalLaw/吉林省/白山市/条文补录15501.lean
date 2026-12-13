import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第三十四条（节选）　违反本条例规定，组织犬只互相争斗的，由公安机关没收犬只，注销养犬登记。
明示条件分句·处罚条件及认定核对
-/
def check_95e45d76a4ab_34 : Rule :=
  ⟨"违反本条例规定，组织犬只互相争斗的", "由公安机关没收犬只，注销养犬登记", .impose⟩
theorem rule_95e45d76a4ab_34 (e : Evidence) :
    inspectCase check_95e45d76a4ab_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_95e45d76a4ab_34.situation = .yes ∧ e.responseScope check_95e45d76a4ab_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_95e45d76a4ab_34.branch e = .yes ∧
    e.record check_95e45d76a4ab_34.branch check_95e45d76a4ab_34.response = .yes :=
  documented_iff check_95e45d76a4ab_34 e
example : tests check_95e45d76a4ab_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第三十五条（节选）　违反本条例规定，犬只禁入场所的使用者或者管理者未履行制止犬只进入该场所管理责任的，由公安机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_95e45d76a4ab_35 : Rule :=
  ⟨"违反本条例规定，犬只禁入场所的使用者或者管理者未履行制止犬只进入该场所管理责任的", "由公安机关责令改正", .rectify⟩
theorem rule_95e45d76a4ab_35 (e : Evidence) :
    inspectCase check_95e45d76a4ab_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_95e45d76a4ab_35.situation = .yes ∧ e.responseScope check_95e45d76a4ab_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_95e45d76a4ab_35.branch e = .yes ∧
    e.record check_95e45d76a4ab_35.branch check_95e45d76a4ab_35.response = .yes :=
  documented_iff check_95e45d76a4ab_35 e
example : tests check_95e45d76a4ab_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
