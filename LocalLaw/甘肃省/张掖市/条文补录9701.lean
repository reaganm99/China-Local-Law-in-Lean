import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第十二条（节选）　取用地下水的单位和个人，应当依法取得取水许可证，严格按照许可事项取水用水，实行有偿使用制度。
应为事项正反记录核对
-/
def check_1df3539796b1_12 : Rule :=
  ⟨"取用地下水的单位和个人，", .duty, "依法取得取水许可证，严格按照许可事项取水用水，实行有偿使用制度"⟩
theorem rule_1df3539796b1_12 (e : Evidence) :
    (review check_1df3539796b1_12 e = present check_1df3539796b1_12.mode ↔ eligible check_1df3539796b1_12 e ∧
      e.confirms check_1df3539796b1_12.conduct = .yes ∧ e.refutes check_1df3539796b1_12.conduct = .no) ∧
    (review check_1df3539796b1_12 e = absent check_1df3539796b1_12.mode ↔ eligible check_1df3539796b1_12 e ∧
      e.confirms check_1df3539796b1_12.conduct = .no ∧ e.refutes check_1df3539796b1_12.conduct = .yes) ∧
    (review check_1df3539796b1_12 e = .conflict ↔ eligible check_1df3539796b1_12 e ∧
      e.confirms check_1df3539796b1_12.conduct = .yes ∧ e.refutes check_1df3539796b1_12.conduct = .yes) :=
  outcomes check_1df3539796b1_12 e
example : tests check_1df3539796b1_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第三条（节选）　文明行为促进工作应当坚持党委统一领导、政府组织实施、部门各负其责、社会共同参与的原则，坚持提升道德认知与推动道德实践相结合，充分发挥社会主义法治的保障作用，实现共建、共治、共享。
应为事项正反记录核对
-/
def check_f91168fe104d_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "坚持党委统一领导、政府组织实施、部门各负其责、社会共同参与的原则，坚持提升道德认知与推动道德实践相结合，充分发挥社会主义法治的保障作用，实现共建、共治、共享"⟩
theorem rule_f91168fe104d_3 (e : Evidence) :
    (review check_f91168fe104d_3 e = present check_f91168fe104d_3.mode ↔ eligible check_f91168fe104d_3 e ∧
      e.confirms check_f91168fe104d_3.conduct = .yes ∧ e.refutes check_f91168fe104d_3.conduct = .no) ∧
    (review check_f91168fe104d_3 e = absent check_f91168fe104d_3.mode ↔ eligible check_f91168fe104d_3 e ∧
      e.confirms check_f91168fe104d_3.conduct = .no ∧ e.refutes check_f91168fe104d_3.conduct = .yes) ∧
    (review check_f91168fe104d_3 e = .conflict ↔ eligible check_f91168fe104d_3 e ∧
      e.confirms check_f91168fe104d_3.conduct = .yes ∧ e.refutes check_f91168fe104d_3.conduct = .yes) :=
  outcomes check_f91168fe104d_3 e
example : tests check_f91168fe104d_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第七条（节选）　市场主体应当在经济活动中恪守诚信原则，依法诚信经营，履行约定义务，遵守信用承诺。
应为事项正反记录核对
-/
def check_409d5a319aa2_7 : Rule :=
  ⟨"市场主体", .duty, "在经济活动中恪守诚信原则，依法诚信经营，履行约定义务，遵守信用承诺"⟩
theorem rule_409d5a319aa2_7 (e : Evidence) :
    (review check_409d5a319aa2_7 e = present check_409d5a319aa2_7.mode ↔ eligible check_409d5a319aa2_7 e ∧
      e.confirms check_409d5a319aa2_7.conduct = .yes ∧ e.refutes check_409d5a319aa2_7.conduct = .no) ∧
    (review check_409d5a319aa2_7 e = absent check_409d5a319aa2_7.mode ↔ eligible check_409d5a319aa2_7 e ∧
      e.confirms check_409d5a319aa2_7.conduct = .no ∧ e.refutes check_409d5a319aa2_7.conduct = .yes) ∧
    (review check_409d5a319aa2_7 e = .conflict ↔ eligible check_409d5a319aa2_7 e ∧
      e.confirms check_409d5a319aa2_7.conduct = .yes ∧ e.refutes check_409d5a319aa2_7.conduct = .yes) :=
  outcomes check_409d5a319aa2_7 e
example : tests check_409d5a319aa2_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第十七条（节选）　负责起草地方性法规的单位和部门，应当就法规的立法目的、调整范围、涉及的主要事项、需要建立的制度和拟设定采取的措施、权利义务关系、与上位法的衔接、对不同利益群体的影响等问题进行深入调研论证，充分征求人大代表、相关部门、基层单位、群众代表、管理相对人和专家的意见。
应为事项正反记录核对
-/
def check_0c81645cd16c_17 : Rule :=
  ⟨"负责起草地方性法规的单位和部门，", .duty, "就法规的立法目的、调整范围、涉及的主要事项、需要建立的制度和拟设定采取的措施、权利义务关系、与上位法的衔接、对不同利益群体的影响等问题进行深入调研论证，充分征求人大代表、相关部门、基层单位、群众代表、管理相对人和专家的意见"⟩
theorem rule_0c81645cd16c_17 (e : Evidence) :
    (review check_0c81645cd16c_17 e = present check_0c81645cd16c_17.mode ↔ eligible check_0c81645cd16c_17 e ∧
      e.confirms check_0c81645cd16c_17.conduct = .yes ∧ e.refutes check_0c81645cd16c_17.conduct = .no) ∧
    (review check_0c81645cd16c_17 e = absent check_0c81645cd16c_17.mode ↔ eligible check_0c81645cd16c_17 e ∧
      e.confirms check_0c81645cd16c_17.conduct = .no ∧ e.refutes check_0c81645cd16c_17.conduct = .yes) ∧
    (review check_0c81645cd16c_17 e = .conflict ↔ eligible check_0c81645cd16c_17 e ∧
      e.confirms check_0c81645cd16c_17.conduct = .yes ∧ e.refutes check_0c81645cd16c_17.conduct = .yes) :=
  outcomes check_0c81645cd16c_17 e
example : tests check_0c81645cd16c_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第四十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会，县区人民代表大会常务委员会可以向常务委员会提出地方性法规解释要求。
可选事项正反记录核对
-/
def check_0c81645cd16c_49 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会，县区人民代表大会常务委员会", .choice, "向常务委员会提出地方性法规解释要求"⟩
theorem rule_0c81645cd16c_49 (e : Evidence) :
    (review check_0c81645cd16c_49 e = present check_0c81645cd16c_49.mode ↔ eligible check_0c81645cd16c_49 e ∧
      e.confirms check_0c81645cd16c_49.conduct = .yes ∧ e.refutes check_0c81645cd16c_49.conduct = .no) ∧
    (review check_0c81645cd16c_49 e = absent check_0c81645cd16c_49.mode ↔ eligible check_0c81645cd16c_49 e ∧
      e.confirms check_0c81645cd16c_49.conduct = .no ∧ e.refutes check_0c81645cd16c_49.conduct = .yes) ∧
    (review check_0c81645cd16c_49 e = .conflict ↔ eligible check_0c81645cd16c_49 e ∧
      e.confirms check_0c81645cd16c_49.conduct = .yes ∧ e.refutes check_0c81645cd16c_49.conduct = .yes) :=
  outcomes check_0c81645cd16c_49 e
example : tests check_0c81645cd16c_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
