import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第四十条（节选）　提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_eda75d09a9c1_40 : Rule :=
  ⟨"提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会", .choice, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_eda75d09a9c1_40 (e : Evidence) :
    (review check_eda75d09a9c1_40 e = present check_eda75d09a9c1_40.mode ↔ eligible check_eda75d09a9c1_40 e ∧
      e.confirms check_eda75d09a9c1_40.conduct = .yes ∧ e.refutes check_eda75d09a9c1_40.conduct = .no) ∧
    (review check_eda75d09a9c1_40 e = absent check_eda75d09a9c1_40.mode ↔ eligible check_eda75d09a9c1_40 e ∧
      e.confirms check_eda75d09a9c1_40.conduct = .no ∧ e.refutes check_eda75d09a9c1_40.conduct = .yes) ∧
    (review check_eda75d09a9c1_40 e = .conflict ↔ eligible check_eda75d09a9c1_40 e ∧
      e.confirms check_eda75d09a9c1_40.conduct = .yes ∧ e.refutes check_eda75d09a9c1_40.conduct = .yes) :=
  outcomes check_eda75d09a9c1_40 e
example : tests check_eda75d09a9c1_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第五十五条（节选）　市地方性法规修改后，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_eda75d09a9c1_55 : Rule :=
  ⟨"市地方性法规修改后，", .duty, "公布新的法规文本"⟩
theorem rule_eda75d09a9c1_55 (e : Evidence) :
    (review check_eda75d09a9c1_55 e = present check_eda75d09a9c1_55.mode ↔ eligible check_eda75d09a9c1_55 e ∧
      e.confirms check_eda75d09a9c1_55.conduct = .yes ∧ e.refutes check_eda75d09a9c1_55.conduct = .no) ∧
    (review check_eda75d09a9c1_55 e = absent check_eda75d09a9c1_55.mode ↔ eligible check_eda75d09a9c1_55 e ∧
      e.confirms check_eda75d09a9c1_55.conduct = .no ∧ e.refutes check_eda75d09a9c1_55.conduct = .yes) ∧
    (review check_eda75d09a9c1_55 e = .conflict ↔ eligible check_eda75d09a9c1_55 e ∧
      e.confirms check_eda75d09a9c1_55.conduct = .yes ∧ e.refutes check_eda75d09a9c1_55.conduct = .yes) :=
  outcomes check_eda75d09a9c1_55 e
example : tests check_eda75d09a9c1_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
应为事项正反记录核对
-/
def check_9baf11b4df71_3 : Rule :=
  ⟨"大气污染防治", .duty, "以改善大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_9baf11b4df71_3 (e : Evidence) :
    (review check_9baf11b4df71_3 e = present check_9baf11b4df71_3.mode ↔ eligible check_9baf11b4df71_3 e ∧
      e.confirms check_9baf11b4df71_3.conduct = .yes ∧ e.refutes check_9baf11b4df71_3.conduct = .no) ∧
    (review check_9baf11b4df71_3 e = absent check_9baf11b4df71_3.mode ↔ eligible check_9baf11b4df71_3 e ∧
      e.confirms check_9baf11b4df71_3.conduct = .no ∧ e.refutes check_9baf11b4df71_3.conduct = .yes) ∧
    (review check_9baf11b4df71_3 e = .conflict ↔ eligible check_9baf11b4df71_3 e ∧
      e.confirms check_9baf11b4df71_3.conduct = .yes ∧ e.refutes check_9baf11b4df71_3.conduct = .yes) :=
  outcomes check_9baf11b4df71_3 e
example : tests check_9baf11b4df71_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第三条（节选）　陕北民歌的保护传承发展应当坚持党的全面领导，以保护优先、活态传承、守正创新为原则，构建政府主导、社会参与、区域协作、科技赋能的保护传承发展体系。
应为事项正反记录核对
-/
def check_b33a8b7e0bf3_3 : Rule :=
  ⟨"陕北民歌的保护传承发展", .duty, "坚持党的全面领导，以保护优先、活态传承、守正创新为原则，构建政府主导、社会参与、区域协作、科技赋能的保护传承发展体系"⟩
theorem rule_b33a8b7e0bf3_3 (e : Evidence) :
    (review check_b33a8b7e0bf3_3 e = present check_b33a8b7e0bf3_3.mode ↔ eligible check_b33a8b7e0bf3_3 e ∧
      e.confirms check_b33a8b7e0bf3_3.conduct = .yes ∧ e.refutes check_b33a8b7e0bf3_3.conduct = .no) ∧
    (review check_b33a8b7e0bf3_3 e = absent check_b33a8b7e0bf3_3.mode ↔ eligible check_b33a8b7e0bf3_3 e ∧
      e.confirms check_b33a8b7e0bf3_3.conduct = .no ∧ e.refutes check_b33a8b7e0bf3_3.conduct = .yes) ∧
    (review check_b33a8b7e0bf3_3 e = .conflict ↔ eligible check_b33a8b7e0bf3_3 e ∧
      e.confirms check_b33a8b7e0bf3_3.conduct = .yes ∧ e.refutes check_b33a8b7e0bf3_3.conduct = .yes) :=
  outcomes check_b33a8b7e0bf3_3 e
example : tests check_b33a8b7e0bf3_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
