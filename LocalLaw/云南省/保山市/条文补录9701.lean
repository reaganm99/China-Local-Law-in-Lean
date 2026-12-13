import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第四十九条（节选）　拟提请常务委员会会议审议通过的地方性法规案，法制工作委员会可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_6ff3f224b483_49 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，法制工作委员会", .choice, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_6ff3f224b483_49 (e : Evidence) :
    (review check_6ff3f224b483_49 e = present check_6ff3f224b483_49.mode ↔ eligible check_6ff3f224b483_49 e ∧
      e.confirms check_6ff3f224b483_49.conduct = .yes ∧ e.refutes check_6ff3f224b483_49.conduct = .no) ∧
    (review check_6ff3f224b483_49 e = absent check_6ff3f224b483_49.mode ↔ eligible check_6ff3f224b483_49 e ∧
      e.confirms check_6ff3f224b483_49.conduct = .no ∧ e.refutes check_6ff3f224b483_49.conduct = .yes) ∧
    (review check_6ff3f224b483_49 e = .conflict ↔ eligible check_6ff3f224b483_49 e ∧
      e.confirms check_6ff3f224b483_49.conduct = .yes ∧ e.refutes check_6ff3f224b483_49.conduct = .yes) :=
  outcomes check_6ff3f224b483_49 e
example : tests check_6ff3f224b483_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文节选
第十六条（节选）　在和顺古镇保护范围内从事建设活动应当依法经过批准。
应为事项正反记录核对
-/
def check_28c0b26859f3_16 : Rule :=
  ⟨"在和顺古镇保护范围内从事建设活动", .duty, "依法经过批准"⟩
theorem rule_28c0b26859f3_16 (e : Evidence) :
    (review check_28c0b26859f3_16 e = present check_28c0b26859f3_16.mode ↔ eligible check_28c0b26859f3_16 e ∧
      e.confirms check_28c0b26859f3_16.conduct = .yes ∧ e.refutes check_28c0b26859f3_16.conduct = .no) ∧
    (review check_28c0b26859f3_16 e = absent check_28c0b26859f3_16.mode ↔ eligible check_28c0b26859f3_16 e ∧
      e.confirms check_28c0b26859f3_16.conduct = .no ∧ e.refutes check_28c0b26859f3_16.conduct = .yes) ∧
    (review check_28c0b26859f3_16 e = .conflict ↔ eligible check_28c0b26859f3_16 e ∧
      e.confirms check_28c0b26859f3_16.conduct = .yes ∧ e.refutes check_28c0b26859f3_16.conduct = .yes) :=
  outcomes check_28c0b26859f3_16 e
example : tests check_28c0b26859f3_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第九条（节选）　国家规定的机关或者法律规定的组织对污染、损害集中式饮用水水源地的行为可以依法向人民法院提起诉讼。
可选事项正反记录核对
-/
def check_98ccfe2faed2_9 : Rule :=
  ⟨"国家规定的机关或者法律规定的组织对污染、损害集中式饮用水水源地的行为", .choice, "依法向人民法院提起诉讼"⟩
theorem rule_98ccfe2faed2_9 (e : Evidence) :
    (review check_98ccfe2faed2_9 e = present check_98ccfe2faed2_9.mode ↔ eligible check_98ccfe2faed2_9 e ∧
      e.confirms check_98ccfe2faed2_9.conduct = .yes ∧ e.refutes check_98ccfe2faed2_9.conduct = .no) ∧
    (review check_98ccfe2faed2_9 e = absent check_98ccfe2faed2_9.mode ↔ eligible check_98ccfe2faed2_9 e ∧
      e.confirms check_98ccfe2faed2_9.conduct = .no ∧ e.refutes check_98ccfe2faed2_9.conduct = .yes) ∧
    (review check_98ccfe2faed2_9 e = .conflict ↔ eligible check_98ccfe2faed2_9 e ∧
      e.confirms check_98ccfe2faed2_9.conduct = .yes ∧ e.refutes check_98ccfe2faed2_9.conduct = .yes) :=
  outcomes check_98ccfe2faed2_9 e
example : tests check_98ccfe2faed2_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
