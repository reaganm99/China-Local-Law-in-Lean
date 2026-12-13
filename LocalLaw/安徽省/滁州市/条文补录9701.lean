import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第二十六条（节选）　有关部门应当对与市场主体生产生活密切相关的重点领域和办件量较大的高频事项，以办一件事为主题，依托政务服务平台，推动实现网上并联审批。
应为事项正反记录核对
-/
def check_3a4a2cfe2c46_26 : Rule :=
  ⟨"有关部门", .duty, "对与市场主体生产生活密切相关的重点领域和办件量较大的高频事项，以办一件事为主题，依托政务服务平台，推动实现网上并联审批"⟩
theorem rule_3a4a2cfe2c46_26 (e : Evidence) :
    (review check_3a4a2cfe2c46_26 e = present check_3a4a2cfe2c46_26.mode ↔ eligible check_3a4a2cfe2c46_26 e ∧
      e.confirms check_3a4a2cfe2c46_26.conduct = .yes ∧ e.refutes check_3a4a2cfe2c46_26.conduct = .no) ∧
    (review check_3a4a2cfe2c46_26 e = absent check_3a4a2cfe2c46_26.mode ↔ eligible check_3a4a2cfe2c46_26 e ∧
      e.confirms check_3a4a2cfe2c46_26.conduct = .no ∧ e.refutes check_3a4a2cfe2c46_26.conduct = .yes) ∧
    (review check_3a4a2cfe2c46_26 e = .conflict ↔ eligible check_3a4a2cfe2c46_26 e ∧
      e.confirms check_3a4a2cfe2c46_26.conduct = .yes ∧ e.refutes check_3a4a2cfe2c46_26.conduct = .yes) :=
  outcomes check_3a4a2cfe2c46_26 e
example : tests check_3a4a2cfe2c46_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第二十七条（节选）　街道办事处、乡镇人民政府应当做好对公共收益账户的监督管理。
应为事项正反记录核对
-/
def check_a25b383dc692_27 : Rule :=
  ⟨"街道办事处、乡镇人民政府", .duty, "做好对公共收益账户的监督管理"⟩
theorem rule_a25b383dc692_27 (e : Evidence) :
    (review check_a25b383dc692_27 e = present check_a25b383dc692_27.mode ↔ eligible check_a25b383dc692_27 e ∧
      e.confirms check_a25b383dc692_27.conduct = .yes ∧ e.refutes check_a25b383dc692_27.conduct = .no) ∧
    (review check_a25b383dc692_27 e = absent check_a25b383dc692_27.mode ↔ eligible check_a25b383dc692_27 e ∧
      e.confirms check_a25b383dc692_27.conduct = .no ∧ e.refutes check_a25b383dc692_27.conduct = .yes) ∧
    (review check_a25b383dc692_27 e = .conflict ↔ eligible check_a25b383dc692_27 e ∧
      e.confirms check_a25b383dc692_27.conduct = .yes ∧ e.refutes check_a25b383dc692_27.conduct = .yes) :=
  outcomes check_a25b383dc692_27 e
example : tests check_a25b383dc692_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
