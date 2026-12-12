import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第十七条（节选）　任何单位和个人未经批准不得在景区内开展经营活动。
须事先取得批准
-/
def check_68ce973a0821_17 : Rule := ⟨.prior .approval, "任何单位和个人未经批准", "未经批准", "在景区内开展经营活动"⟩
theorem rule_68ce973a0821_17 (e : Evidence) :
    review check_68ce973a0821_17 e = .conflict ↔ conflictFacts check_68ce973a0821_17 e :=
  conflict_iff check_68ce973a0821_17 e
example : tests check_68ce973a0821_17 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第十四条（节选）　不得擅自拆除、闲置、改装污染控制装置或者破坏车载排放诊断系统。
擅自行为限制
-/
def check_1967c8443af3_14 : Rule := ⟨.unilateral, "", "擅自", "拆除、闲置、改装污染控制装置或者破坏车载排放诊断系统"⟩
theorem rule_1967c8443af3_14 (e : Evidence) :
    review check_1967c8443af3_14 e = .conflict ↔ conflictFacts check_1967c8443af3_14 e :=
  conflict_iff check_1967c8443af3_14 e
example : tests check_1967c8443af3_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第十九条（节选）　达到报废标准的机动车不得上道路行驶。
直接禁止行为
-/
def check_1967c8443af3_19 : Rule := ⟨.direct, "达到报废标准的机动车", "", "上道路行驶"⟩
theorem rule_1967c8443af3_19 (e : Evidence) :
    review check_1967c8443af3_19 e = .conflict ↔ conflictFacts check_1967c8443af3_19 e :=
  conflict_iff check_1967c8443af3_19 e
example : tests check_1967c8443af3_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第二十九条（节选）　城市供水管网到达区域内的单位和个人，不得新建、扩建、自建供水设施。
直接禁止行为
-/
def check_39885dfe01e3_29 : Rule := ⟨.direct, "城市供水管网到达区域内的单位和个人，", "", "新建、扩建、自建供水设施"⟩
theorem rule_39885dfe01e3_29 (e : Evidence) :
    review check_39885dfe01e3_29 e = .conflict ↔ conflictFacts check_39885dfe01e3_29 e :=
  conflict_iff check_39885dfe01e3_29 e
example : tests check_39885dfe01e3_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第十二条（节选）　不得建设与景区保护无关的建筑物、构筑物以及其他设施。
直接禁止行为
-/
def check_d6174c76a2a0_12 : Rule := ⟨.direct, "", "", "建设与景区保护无关的建筑物、构筑物以及其他设施"⟩
theorem rule_d6174c76a2a0_12 (e : Evidence) :
    review check_d6174c76a2a0_12 e = .conflict ↔ conflictFacts check_d6174c76a2a0_12 e :=
  conflict_iff check_d6174c76a2a0_12 e
example : tests check_d6174c76a2a0_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第十五条（节选）　任何单位和个人未经批准不得在景区内开展经营活动。
须事先取得批准
-/
def check_d6174c76a2a0_15 : Rule := ⟨.prior .approval, "任何单位和个人未经批准", "未经批准", "在景区内开展经营活动"⟩
theorem rule_d6174c76a2a0_15 (e : Evidence) :
    review check_d6174c76a2a0_15 e = .conflict ↔ conflictFacts check_d6174c76a2a0_15 e :=
  conflict_iff check_d6174c76a2a0_15 e
example : tests check_d6174c76a2a0_15 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
