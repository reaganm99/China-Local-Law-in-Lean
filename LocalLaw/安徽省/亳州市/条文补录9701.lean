import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第十四条（节选）　北关历史文化街区、历史城区和历史风貌保护区保护规划应当依据历史文化名城保护规划单独编制，依法批准后向社会公开。
应为事项正反记录核对
-/
def check_58af7047817d_14 : Rule :=
  ⟨"北关历史文化街区、历史城区和历史风貌保护区保护规划", .duty, "依据历史文化名城保护规划单独编制，依法批准后向社会公开"⟩
theorem rule_58af7047817d_14 (e : Evidence) :
    (review check_58af7047817d_14 e = present check_58af7047817d_14.mode ↔ eligible check_58af7047817d_14 e ∧
      e.confirms check_58af7047817d_14.conduct = .yes ∧ e.refutes check_58af7047817d_14.conduct = .no) ∧
    (review check_58af7047817d_14 e = absent check_58af7047817d_14.mode ↔ eligible check_58af7047817d_14 e ∧
      e.confirms check_58af7047817d_14.conduct = .no ∧ e.refutes check_58af7047817d_14.conduct = .yes) ∧
    (review check_58af7047817d_14 e = .conflict ↔ eligible check_58af7047817d_14 e ∧
      e.confirms check_58af7047817d_14.conduct = .yes ∧ e.refutes check_58af7047817d_14.conduct = .yes) :=
  outcomes check_58af7047817d_14 e
example : tests check_58af7047817d_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第二十九条（节选）　经百分之二十以上的业主提议，业主委员会应当委托专业机构对公共收益收支情况进行审计。
应为事项正反记录核对
-/
def check_fc821af5943a_29 : Rule :=
  ⟨"经百分之二十以上的业主提议，业主委员会", .duty, "委托专业机构对公共收益收支情况进行审计"⟩
theorem rule_fc821af5943a_29 (e : Evidence) :
    (review check_fc821af5943a_29 e = present check_fc821af5943a_29.mode ↔ eligible check_fc821af5943a_29 e ∧
      e.confirms check_fc821af5943a_29.conduct = .yes ∧ e.refutes check_fc821af5943a_29.conduct = .no) ∧
    (review check_fc821af5943a_29 e = absent check_fc821af5943a_29.mode ↔ eligible check_fc821af5943a_29 e ∧
      e.confirms check_fc821af5943a_29.conduct = .no ∧ e.refutes check_fc821af5943a_29.conduct = .yes) ∧
    (review check_fc821af5943a_29 e = .conflict ↔ eligible check_fc821af5943a_29 e ∧
      e.confirms check_fc821af5943a_29.conduct = .yes ∧ e.refutes check_fc821af5943a_29.conduct = .yes) :=
  outcomes check_fc821af5943a_29 e
example : tests check_fc821af5943a_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第三条（节选）　居家养老服务应当以居家老年人的服务需求为导向，坚持政府主导、家庭尽责、社会参与、保障基本、适度普惠、自愿选择、就近便利的原则。
应为事项正反记录核对
-/
def check_6008dd937911_3 : Rule :=
  ⟨"居家养老服务", .duty, "以居家老年人的服务需求为导向，坚持政府主导、家庭尽责、社会参与、保障基本、适度普惠、自愿选择、就近便利的原则"⟩
theorem rule_6008dd937911_3 (e : Evidence) :
    (review check_6008dd937911_3 e = present check_6008dd937911_3.mode ↔ eligible check_6008dd937911_3 e ∧
      e.confirms check_6008dd937911_3.conduct = .yes ∧ e.refutes check_6008dd937911_3.conduct = .no) ∧
    (review check_6008dd937911_3 e = absent check_6008dd937911_3.mode ↔ eligible check_6008dd937911_3 e ∧
      e.confirms check_6008dd937911_3.conduct = .no ∧ e.refutes check_6008dd937911_3.conduct = .yes) ∧
    (review check_6008dd937911_3 e = .conflict ↔ eligible check_6008dd937911_3 e ∧
      e.confirms check_6008dd937911_3.conduct = .yes ∧ e.refutes check_6008dd937911_3.conduct = .yes) :=
  outcomes check_6008dd937911_3 e
example : tests check_6008dd937911_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
