import Std

/- 《宁波市全民健身条例》
宁波市人民代表大会常务委员会 · 索引公布日 2021-06-11，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市全民健身条例»

/- 原文
第十九条　公共体育设施应当免费向公众开放。管理维护责任单位在提供服务过程中确有服务成本开支的，可以适当收取成本费用，但是应当对未成年人、老年人、残疾人等群体实行减免。收费收入应当专项用于公共体育设施的日常维修、保养和管理，不得挪作他用。具体收费标准应当报经价格行政主管部门批准。
公共体育设施因维修等原因需要暂时停止开放的，应当至少提前七日向公众公示停止开放原因以及时间，涉及重大安全隐患整改等紧急情况的除外。
-/

/- 公共体育设施因维修等原因暂时停止开放的公示。一般情形须提前至少七日公示原因及时间。紧急情况适用例外。 -/
def closureNoticeCompliant (emergency : Bool) (days : Nat) (reason time : Bool) : Prop :=
  emergency = true ∨ (7 ≤ days ∧ reason = true ∧ time = true)

theorem ordinaryClosureNotice_iff (days : Nat) (reason time : Bool) :
    closureNoticeCompliant false days reason time ↔
      (7 ≤ days ∧ reason = true ∧ time = true) := by
  simp [closureNoticeCompliant]

example : closureNoticeCompliant false 7 true true := by
  unfold closureNoticeCompliant
  decide

example : ¬ closureNoticeCompliant false 6 true true := by
  unfold closureNoticeCompliant
  decide

example : ¬ closureNoticeCompliant false 7 true false := by
  unfold closureNoticeCompliant
  decide

example : closureNoticeCompliant true 0 false false := by
  unfold closureNoticeCompliant
  decide

/- 原文
第四十四条　违反本条例第二十九条规定，管理维护责任单位应当及时予以制止，构成违反治安管理处罚行为的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚。
-/

/- 违反第二十九条后的处置。管理维护责任单位应及时制止违反第二十九条的行为。其中构成违反治安管理处罚行为的，由公安机关依法处罚。 -/
def requiredResponses (violatesArticle29 publicOrderOffense : Bool) : Bool × Bool :=
  (violatesArticle29, violatesArticle29 && publicOrderOffense)

theorem bothResponses_iff (violation offense : Bool) :
    requiredResponses violation offense = (true, true) ↔
      violation = true ∧ offense = true := by
  cases violation <;> cases offense <;> decide

example : requiredResponses true true = (true, true) := by decide
example : requiredResponses true false = (true, false) := by decide
example : requiredResponses false true ≠ (true, true) := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市全民健身条例»
