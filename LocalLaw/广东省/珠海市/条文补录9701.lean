import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第五十四条（节选）　法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_4bf95396d49a_54 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_4bf95396d49a_54 (e : Evidence) :
    (review check_4bf95396d49a_54 e = present check_4bf95396d49a_54.mode ↔ eligible check_4bf95396d49a_54 e ∧
      e.confirms check_4bf95396d49a_54.conduct = .yes ∧ e.refutes check_4bf95396d49a_54.conduct = .no) ∧
    (review check_4bf95396d49a_54 e = absent check_4bf95396d49a_54.mode ↔ eligible check_4bf95396d49a_54 e ∧
      e.confirms check_4bf95396d49a_54.conduct = .no ∧ e.refutes check_4bf95396d49a_54.conduct = .yes) ∧
    (review check_4bf95396d49a_54 e = .conflict ↔ eligible check_4bf95396d49a_54 e ∧
      e.confirms check_4bf95396d49a_54.conduct = .yes ∧ e.refutes check_4bf95396d49a_54.conduct = .yes) :=
  outcomes check_4bf95396d49a_54 e
example : tests check_4bf95396d49a_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第二十条（节选）　土地使用年期届满，经批准续期使用的，应当按本条例规定重新办理初始登记。
应为事项正反记录核对
-/
def check_449cd5692bdf_20 : Rule :=
  ⟨"土地使用年期届满，经批准续期使用的，", .duty, "按本条例规定重新办理初始登记"⟩
theorem rule_449cd5692bdf_20 (e : Evidence) :
    (review check_449cd5692bdf_20 e = present check_449cd5692bdf_20.mode ↔ eligible check_449cd5692bdf_20 e ∧
      e.confirms check_449cd5692bdf_20.conduct = .yes ∧ e.refutes check_449cd5692bdf_20.conduct = .no) ∧
    (review check_449cd5692bdf_20 e = absent check_449cd5692bdf_20.mode ↔ eligible check_449cd5692bdf_20 e ∧
      e.confirms check_449cd5692bdf_20.conduct = .no ∧ e.refutes check_449cd5692bdf_20.conduct = .yes) ∧
    (review check_449cd5692bdf_20 e = .conflict ↔ eligible check_449cd5692bdf_20 e ∧
      e.confirms check_449cd5692bdf_20.conduct = .yes ∧ e.refutes check_449cd5692bdf_20.conduct = .yes) :=
  outcomes check_449cd5692bdf_20 e
example : tests check_449cd5692bdf_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第十八条（节选）　市、区重点建设项目、重点科学技术研究项目和技术改造项目、重大活动项目档案管理实行登记制度，主管部门或者主办单位应当于项目开始三十日内填写《重点项目档案管理登记表》或者《重大活动档案管理登记表》报同级档案行政管理部门。
应为事项正反记录核对
-/
def check_fe9a5c343e04_18 : Rule :=
  ⟨"市、区重点建设项目、重点科学技术研究项目和技术改造项目、重大活动项目档案管理实行登记制度，主管部门或者主办单位", .duty, "于项目开始三十日内填写《重点项目档案管理登记表》或者《重大活动档案管理登记表》报同级档案行政管理部门"⟩
theorem rule_fe9a5c343e04_18 (e : Evidence) :
    (review check_fe9a5c343e04_18 e = present check_fe9a5c343e04_18.mode ↔ eligible check_fe9a5c343e04_18 e ∧
      e.confirms check_fe9a5c343e04_18.conduct = .yes ∧ e.refutes check_fe9a5c343e04_18.conduct = .no) ∧
    (review check_fe9a5c343e04_18 e = absent check_fe9a5c343e04_18.mode ↔ eligible check_fe9a5c343e04_18 e ∧
      e.confirms check_fe9a5c343e04_18.conduct = .no ∧ e.refutes check_fe9a5c343e04_18.conduct = .yes) ∧
    (review check_fe9a5c343e04_18 e = .conflict ↔ eligible check_fe9a5c343e04_18 e ∧
      e.confirms check_fe9a5c343e04_18.conduct = .yes ∧ e.refutes check_fe9a5c343e04_18.conduct = .yes) :=
  outcomes check_fe9a5c343e04_18 e
example : tests check_fe9a5c343e04_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
