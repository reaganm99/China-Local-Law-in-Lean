import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第十一条（节选）　市人民代表大会会议举行前，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院应当通过多种形式，征求市人民代表大会代表对拟提请会议审议的有关工作报告的意见。
应为事项正反记录核对
-/
def check_b6a7b4277352_11 : Rule :=
  ⟨"市人民代表大会会议举行前，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院", .duty, "通过多种形式，征求市人民代表大会代表对拟提请会议审议的有关工作报告的意见"⟩
theorem rule_b6a7b4277352_11 (e : Evidence) :
    (review check_b6a7b4277352_11 e = present check_b6a7b4277352_11.mode ↔ eligible check_b6a7b4277352_11 e ∧
      e.confirms check_b6a7b4277352_11.conduct = .yes ∧ e.refutes check_b6a7b4277352_11.conduct = .no) ∧
    (review check_b6a7b4277352_11 e = absent check_b6a7b4277352_11.mode ↔ eligible check_b6a7b4277352_11 e ∧
      e.confirms check_b6a7b4277352_11.conduct = .no ∧ e.refutes check_b6a7b4277352_11.conduct = .yes) ∧
    (review check_b6a7b4277352_11 e = .conflict ↔ eligible check_b6a7b4277352_11 e ∧
      e.confirms check_b6a7b4277352_11.conduct = .yes ∧ e.refutes check_b6a7b4277352_11.conduct = .yes) :=
  outcomes check_b6a7b4277352_11 e
example : tests check_b6a7b4277352_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第八条（节选）　地方立法应当坚持立法法确定的基本原则，防止不适当地强调地方和部门利益，避免不合理地规定公民、法人、其他组织的义务。
应为事项正反记录核对
-/
def check_832ca0ef4d41_8 : Rule :=
  ⟨"地方立法", .duty, "坚持立法法确定的基本原则，防止不适当地强调地方和部门利益，避免不合理地规定公民、法人、其他组织的义务"⟩
theorem rule_832ca0ef4d41_8 (e : Evidence) :
    (review check_832ca0ef4d41_8 e = present check_832ca0ef4d41_8.mode ↔ eligible check_832ca0ef4d41_8 e ∧
      e.confirms check_832ca0ef4d41_8.conduct = .yes ∧ e.refutes check_832ca0ef4d41_8.conduct = .no) ∧
    (review check_832ca0ef4d41_8 e = absent check_832ca0ef4d41_8.mode ↔ eligible check_832ca0ef4d41_8 e ∧
      e.confirms check_832ca0ef4d41_8.conduct = .no ∧ e.refutes check_832ca0ef4d41_8.conduct = .yes) ∧
    (review check_832ca0ef4d41_8 e = .conflict ↔ eligible check_832ca0ef4d41_8 e ∧
      e.confirms check_832ca0ef4d41_8.conduct = .yes ∧ e.refutes check_832ca0ef4d41_8.conduct = .yes) :=
  outcomes check_832ca0ef4d41_8 e
example : tests check_832ca0ef4d41_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第四十一条（节选）　组成人员应当对法规草案的有关问题进行调查研究。
应为事项正反记录核对
-/
def check_832ca0ef4d41_41 : Rule :=
  ⟨"组成人员", .duty, "对法规草案的有关问题进行调查研究"⟩
theorem rule_832ca0ef4d41_41 (e : Evidence) :
    (review check_832ca0ef4d41_41 e = present check_832ca0ef4d41_41.mode ↔ eligible check_832ca0ef4d41_41 e ∧
      e.confirms check_832ca0ef4d41_41.conduct = .yes ∧ e.refutes check_832ca0ef4d41_41.conduct = .no) ∧
    (review check_832ca0ef4d41_41 e = absent check_832ca0ef4d41_41.mode ↔ eligible check_832ca0ef4d41_41 e ∧
      e.confirms check_832ca0ef4d41_41.conduct = .no ∧ e.refutes check_832ca0ef4d41_41.conduct = .yes) ∧
    (review check_832ca0ef4d41_41 e = .conflict ↔ eligible check_832ca0ef4d41_41 e ∧
      e.confirms check_832ca0ef4d41_41.conduct = .yes ∧ e.refutes check_832ca0ef4d41_41.conduct = .yes) :=
  outcomes check_832ca0ef4d41_41 e
example : tests check_832ca0ef4d41_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第十九条（节选）　医务人员应当文明行医，尊重患者，恪守医德。
应为事项正反记录核对
-/
def check_f2d790909ac1_19 : Rule :=
  ⟨"医务人员", .duty, "文明行医，尊重患者，恪守医德"⟩
theorem rule_f2d790909ac1_19 (e : Evidence) :
    (review check_f2d790909ac1_19 e = present check_f2d790909ac1_19.mode ↔ eligible check_f2d790909ac1_19 e ∧
      e.confirms check_f2d790909ac1_19.conduct = .yes ∧ e.refutes check_f2d790909ac1_19.conduct = .no) ∧
    (review check_f2d790909ac1_19 e = absent check_f2d790909ac1_19.mode ↔ eligible check_f2d790909ac1_19 e ∧
      e.confirms check_f2d790909ac1_19.conduct = .no ∧ e.refutes check_f2d790909ac1_19.conduct = .yes) ∧
    (review check_f2d790909ac1_19 e = .conflict ↔ eligible check_f2d790909ac1_19 e ∧
      e.confirms check_f2d790909ac1_19.conduct = .yes ∧ e.refutes check_f2d790909ac1_19.conduct = .yes) :=
  outcomes check_f2d790909ac1_19 e
example : tests check_f2d790909ac1_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第二十七条（节选）　鼓励和支持志愿服务者参加红色文化资源保护传承志愿服务活动，有关部门应当给予指导和支持。
应为事项正反记录核对
-/
def check_91d93685b12e_27 : Rule :=
  ⟨"鼓励和支持志愿服务者参加红色文化资源保护传承志愿服务活动，有关部门", .duty, "给予指导和支持"⟩
theorem rule_91d93685b12e_27 (e : Evidence) :
    (review check_91d93685b12e_27 e = present check_91d93685b12e_27.mode ↔ eligible check_91d93685b12e_27 e ∧
      e.confirms check_91d93685b12e_27.conduct = .yes ∧ e.refutes check_91d93685b12e_27.conduct = .no) ∧
    (review check_91d93685b12e_27 e = absent check_91d93685b12e_27.mode ↔ eligible check_91d93685b12e_27 e ∧
      e.confirms check_91d93685b12e_27.conduct = .no ∧ e.refutes check_91d93685b12e_27.conduct = .yes) ∧
    (review check_91d93685b12e_27 e = .conflict ↔ eligible check_91d93685b12e_27 e ∧
      e.confirms check_91d93685b12e_27.conduct = .yes ∧ e.refutes check_91d93685b12e_27.conduct = .yes) :=
  outcomes check_91d93685b12e_27 e
example : tests check_91d93685b12e_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
