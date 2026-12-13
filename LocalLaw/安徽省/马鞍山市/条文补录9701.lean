import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文节选
第四条（节选）　健康影响评估工作应当坚持以人民为中心，为人民健康服务，遵循党委领导、政府主导、部门负责、社会参与、法治保障、科技赋能的原则。
应为事项正反记录核对
-/
def check_7ec458a6a509_4 : Rule :=
  ⟨"健康影响评估工作", .duty, "坚持以人民为中心，为人民健康服务，遵循党委领导、政府主导、部门负责、社会参与、法治保障、科技赋能的原则"⟩
theorem rule_7ec458a6a509_4 (e : Evidence) :
    (review check_7ec458a6a509_4 e = present check_7ec458a6a509_4.mode ↔ eligible check_7ec458a6a509_4 e ∧
      e.confirms check_7ec458a6a509_4.conduct = .yes ∧ e.refutes check_7ec458a6a509_4.conduct = .no) ∧
    (review check_7ec458a6a509_4 e = absent check_7ec458a6a509_4.mode ↔ eligible check_7ec458a6a509_4 e ∧
      e.confirms check_7ec458a6a509_4.conduct = .no ∧ e.refutes check_7ec458a6a509_4.conduct = .yes) ∧
    (review check_7ec458a6a509_4 e = .conflict ↔ eligible check_7ec458a6a509_4 e ∧
      e.confirms check_7ec458a6a509_4.conduct = .yes ∧ e.refutes check_7ec458a6a509_4.conduct = .yes) :=
  outcomes check_7ec458a6a509_4 e
example : tests check_7ec458a6a509_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文节选
第十条（节选）　评估实施主体应当组建专家组进行健康影响评估。
应为事项正反记录核对
-/
def check_7ec458a6a509_10 : Rule :=
  ⟨"评估实施主体", .duty, "组建专家组进行健康影响评估"⟩
theorem rule_7ec458a6a509_10 (e : Evidence) :
    (review check_7ec458a6a509_10 e = present check_7ec458a6a509_10.mode ↔ eligible check_7ec458a6a509_10 e ∧
      e.confirms check_7ec458a6a509_10.conduct = .yes ∧ e.refutes check_7ec458a6a509_10.conduct = .no) ∧
    (review check_7ec458a6a509_10 e = absent check_7ec458a6a509_10.mode ↔ eligible check_7ec458a6a509_10 e ∧
      e.confirms check_7ec458a6a509_10.conduct = .no ∧ e.refutes check_7ec458a6a509_10.conduct = .yes) ∧
    (review check_7ec458a6a509_10 e = .conflict ↔ eligible check_7ec458a6a509_10 e ∧
      e.confirms check_7ec458a6a509_10.conduct = .yes ∧ e.refutes check_7ec458a6a509_10.conduct = .yes) :=
  outcomes check_7ec458a6a509_10 e
example : tests check_7ec458a6a509_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第三条（节选）　养老服务应当坚持党委领导、政府主导、家庭尽责、社会参与、市场运作、统筹发展、保障基本、普惠多样的原则，构建居家社区机构相协调、医养康养相结合、养老事业和养老产业相协同的养老服务体系，满足老年人多样化、多层次的养老服务需求。
应为事项正反记录核对
-/
def check_9fdd23174186_3 : Rule :=
  ⟨"养老服务", .duty, "坚持党委领导、政府主导、家庭尽责、社会参与、市场运作、统筹发展、保障基本、普惠多样的原则，构建居家社区机构相协调、医养康养相结合、养老事业和养老产业相协同的养老服务体系，满足老年人多样化、多层次的养老服务需求"⟩
theorem rule_9fdd23174186_3 (e : Evidence) :
    (review check_9fdd23174186_3 e = present check_9fdd23174186_3.mode ↔ eligible check_9fdd23174186_3 e ∧
      e.confirms check_9fdd23174186_3.conduct = .yes ∧ e.refutes check_9fdd23174186_3.conduct = .no) ∧
    (review check_9fdd23174186_3 e = absent check_9fdd23174186_3.mode ↔ eligible check_9fdd23174186_3 e ∧
      e.confirms check_9fdd23174186_3.conduct = .no ∧ e.refutes check_9fdd23174186_3.conduct = .yes) ∧
    (review check_9fdd23174186_3 e = .conflict ↔ eligible check_9fdd23174186_3 e ∧
      e.confirms check_9fdd23174186_3.conduct = .yes ∧ e.refutes check_9fdd23174186_3.conduct = .yes) :=
  outcomes check_9fdd23174186_3 e
example : tests check_9fdd23174186_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第二十六条（节选）　养老机构床位设置应当以护理型床位为主。
应为事项正反记录核对
-/
def check_9fdd23174186_26 : Rule :=
  ⟨"养老机构床位设置", .duty, "以护理型床位为主"⟩
theorem rule_9fdd23174186_26 (e : Evidence) :
    (review check_9fdd23174186_26 e = present check_9fdd23174186_26.mode ↔ eligible check_9fdd23174186_26 e ∧
      e.confirms check_9fdd23174186_26.conduct = .yes ∧ e.refutes check_9fdd23174186_26.conduct = .no) ∧
    (review check_9fdd23174186_26 e = absent check_9fdd23174186_26.mode ↔ eligible check_9fdd23174186_26 e ∧
      e.confirms check_9fdd23174186_26.conduct = .no ∧ e.refutes check_9fdd23174186_26.conduct = .yes) ∧
    (review check_9fdd23174186_26 e = .conflict ↔ eligible check_9fdd23174186_26 e ∧
      e.confirms check_9fdd23174186_26.conduct = .yes ∧ e.refutes check_9fdd23174186_26.conduct = .yes) :=
  outcomes check_9fdd23174186_26 e
example : tests check_9fdd23174186_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第十六条（节选）　倡导文明用餐，餐饮经营者应当在餐饮服务场所设置不剩餐的醒目标志，在服务过程中提示消费者适量点餐，合理消费。
应为事项正反记录核对
-/
def check_4bf8addc7eae_16 : Rule :=
  ⟨"倡导文明用餐，餐饮经营者", .duty, "在餐饮服务场所设置不剩餐的醒目标志，在服务过程中提示消费者适量点餐，合理消费"⟩
theorem rule_4bf8addc7eae_16 (e : Evidence) :
    (review check_4bf8addc7eae_16 e = present check_4bf8addc7eae_16.mode ↔ eligible check_4bf8addc7eae_16 e ∧
      e.confirms check_4bf8addc7eae_16.conduct = .yes ∧ e.refutes check_4bf8addc7eae_16.conduct = .no) ∧
    (review check_4bf8addc7eae_16 e = absent check_4bf8addc7eae_16.mode ↔ eligible check_4bf8addc7eae_16 e ∧
      e.confirms check_4bf8addc7eae_16.conduct = .no ∧ e.refutes check_4bf8addc7eae_16.conduct = .yes) ∧
    (review check_4bf8addc7eae_16 e = .conflict ↔ eligible check_4bf8addc7eae_16 e ∧
      e.confirms check_4bf8addc7eae_16.conduct = .yes ∧ e.refutes check_4bf8addc7eae_16.conduct = .yes) :=
  outcomes check_4bf8addc7eae_16 e
example : tests check_4bf8addc7eae_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
