import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第十七条（节选）　从事河道采砂的单位或者个人应当在采砂现场显著位置竖立公告牌，标明河道采砂许可证号、采砂范围、采砂船船名、控制采砂量、采砂期限、采砂单位名称及负责人姓名、监督举报电话等信息。
应为事项正反记录核对
-/
def check_6a4b5f84a57c_17 : Rule :=
  ⟨"从事河道采砂的单位或者个人", .duty, "在采砂现场显著位置竖立公告牌，标明河道采砂许可证号、采砂范围、采砂船船名、控制采砂量、采砂期限、采砂单位名称及负责人姓名、监督举报电话等信息"⟩
theorem rule_6a4b5f84a57c_17 (e : Evidence) :
    (review check_6a4b5f84a57c_17 e = present check_6a4b5f84a57c_17.mode ↔ eligible check_6a4b5f84a57c_17 e ∧
      e.confirms check_6a4b5f84a57c_17.conduct = .yes ∧ e.refutes check_6a4b5f84a57c_17.conduct = .no) ∧
    (review check_6a4b5f84a57c_17 e = absent check_6a4b5f84a57c_17.mode ↔ eligible check_6a4b5f84a57c_17 e ∧
      e.confirms check_6a4b5f84a57c_17.conduct = .no ∧ e.refutes check_6a4b5f84a57c_17.conduct = .yes) ∧
    (review check_6a4b5f84a57c_17 e = .conflict ↔ eligible check_6a4b5f84a57c_17 e ∧
      e.confirms check_6a4b5f84a57c_17.conduct = .yes ∧ e.refutes check_6a4b5f84a57c_17.conduct = .yes) :=
  outcomes check_6a4b5f84a57c_17 e
example : tests check_6a4b5f84a57c_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
