import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第三十四条（节选）　县级以上地方各级人民代表大会常务委员会、各级人民政府、人民法院和人民检察院，应当及时向本级人民代表大会代表通报工作情况，提供信息资料,保障代表的知情权。
应为事项正反记录核对
-/
def check_b2b4f1052571_34 : Rule :=
  ⟨"县级以上地方各级人民代表大会常务委员会、各级人民政府、人民法院和人民检察院，", .duty, "及时向本级人民代表大会代表通报工作情况，提供信息资料,保障代表的知情权"⟩
theorem rule_b2b4f1052571_34 (e : Evidence) :
    (review check_b2b4f1052571_34 e = present check_b2b4f1052571_34.mode ↔ eligible check_b2b4f1052571_34 e ∧
      e.confirms check_b2b4f1052571_34.conduct = .yes ∧ e.refutes check_b2b4f1052571_34.conduct = .no) ∧
    (review check_b2b4f1052571_34 e = absent check_b2b4f1052571_34.mode ↔ eligible check_b2b4f1052571_34 e ∧
      e.confirms check_b2b4f1052571_34.conduct = .no ∧ e.refutes check_b2b4f1052571_34.conduct = .yes) ∧
    (review check_b2b4f1052571_34 e = .conflict ↔ eligible check_b2b4f1052571_34 e ∧
      e.confirms check_b2b4f1052571_34.conduct = .yes ∧ e.refutes check_b2b4f1052571_34.conduct = .yes) :=
  outcomes check_b2b4f1052571_34 e
example : tests check_b2b4f1052571_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第三十六条（节选）　县级以上地方各级人民代表大会常务委员会的办事机构和工作机构，应当为代表视察、专题调研、执法检查、列席会议、提出议案与建议、批评和意见等执行代表职务活动，提供服务保障。
应为事项正反记录核对
-/
def check_b2b4f1052571_36 : Rule :=
  ⟨"县级以上地方各级人民代表大会常务委员会的办事机构和工作机构，", .duty, "为代表视察、专题调研、执法检查、列席会议、提出议案与建议、批评和意见等执行代表职务活动，提供服务保障"⟩
theorem rule_b2b4f1052571_36 (e : Evidence) :
    (review check_b2b4f1052571_36 e = present check_b2b4f1052571_36.mode ↔ eligible check_b2b4f1052571_36 e ∧
      e.confirms check_b2b4f1052571_36.conduct = .yes ∧ e.refutes check_b2b4f1052571_36.conduct = .no) ∧
    (review check_b2b4f1052571_36 e = absent check_b2b4f1052571_36.mode ↔ eligible check_b2b4f1052571_36 e ∧
      e.confirms check_b2b4f1052571_36.conduct = .no ∧ e.refutes check_b2b4f1052571_36.conduct = .yes) ∧
    (review check_b2b4f1052571_36 e = .conflict ↔ eligible check_b2b4f1052571_36 e ∧
      e.confirms check_b2b4f1052571_36.conduct = .yes ∧ e.refutes check_b2b4f1052571_36.conduct = .yes) :=
  outcomes check_b2b4f1052571_36 e
example : tests check_b2b4f1052571_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
