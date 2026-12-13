import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第三十四条（节选）　提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_ddab9aed31ca_34 : Rule :=
  ⟨"提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会", .choice, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_ddab9aed31ca_34 (e : Evidence) :
    (review check_ddab9aed31ca_34 e = present check_ddab9aed31ca_34.mode ↔ eligible check_ddab9aed31ca_34 e ∧
      e.confirms check_ddab9aed31ca_34.conduct = .yes ∧ e.refutes check_ddab9aed31ca_34.conduct = .no) ∧
    (review check_ddab9aed31ca_34 e = absent check_ddab9aed31ca_34.mode ↔ eligible check_ddab9aed31ca_34 e ∧
      e.confirms check_ddab9aed31ca_34.conduct = .no ∧ e.refutes check_ddab9aed31ca_34.conduct = .yes) ∧
    (review check_ddab9aed31ca_34 e = .conflict ↔ eligible check_ddab9aed31ca_34 e ∧
      e.confirms check_ddab9aed31ca_34.conduct = .yes ∧ e.refutes check_ddab9aed31ca_34.conduct = .yes) :=
  outcomes check_ddab9aed31ca_34 e
example : tests check_ddab9aed31ca_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第三条（节选）　陕北民歌的保护传承发展应当坚持党的全面领导，以保护优先、活态传承、守正创新为原则，构建政府主导、社会参与、区域协作、科技赋能的保护传承发展体系。
应为事项正反记录核对
-/
def check_ec45eede29ec_3 : Rule :=
  ⟨"陕北民歌的保护传承发展", .duty, "坚持党的全面领导，以保护优先、活态传承、守正创新为原则，构建政府主导、社会参与、区域协作、科技赋能的保护传承发展体系"⟩
theorem rule_ec45eede29ec_3 (e : Evidence) :
    (review check_ec45eede29ec_3 e = present check_ec45eede29ec_3.mode ↔ eligible check_ec45eede29ec_3 e ∧
      e.confirms check_ec45eede29ec_3.conduct = .yes ∧ e.refutes check_ec45eede29ec_3.conduct = .no) ∧
    (review check_ec45eede29ec_3 e = absent check_ec45eede29ec_3.mode ↔ eligible check_ec45eede29ec_3 e ∧
      e.confirms check_ec45eede29ec_3.conduct = .no ∧ e.refutes check_ec45eede29ec_3.conduct = .yes) ∧
    (review check_ec45eede29ec_3 e = .conflict ↔ eligible check_ec45eede29ec_3 e ∧
      e.confirms check_ec45eede29ec_3.conduct = .yes ∧ e.refutes check_ec45eede29ec_3.conduct = .yes) :=
  outcomes check_ec45eede29ec_3 e
example : tests check_ec45eede29ec_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
