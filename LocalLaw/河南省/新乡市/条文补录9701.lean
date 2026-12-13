import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第十三条（节选）　环境协调区内，新建、改建、扩建房屋的，应当根据传统村落保护发展规划总体要求，做好自然环境控制，为核心保护区和建设控制地带提供良好的保护屏障和景观背景。
应为事项正反记录核对
-/
def check_1cb0576e86c9_13 : Rule :=
  ⟨"环境协调区内，新建、改建、扩建房屋的，", .duty, "根据传统村落保护发展规划总体要求，做好自然环境控制，为核心保护区和建设控制地带提供良好的保护屏障和景观背景"⟩
theorem rule_1cb0576e86c9_13 (e : Evidence) :
    (review check_1cb0576e86c9_13 e = present check_1cb0576e86c9_13.mode ↔ eligible check_1cb0576e86c9_13 e ∧
      e.confirms check_1cb0576e86c9_13.conduct = .yes ∧ e.refutes check_1cb0576e86c9_13.conduct = .no) ∧
    (review check_1cb0576e86c9_13 e = absent check_1cb0576e86c9_13.mode ↔ eligible check_1cb0576e86c9_13 e ∧
      e.confirms check_1cb0576e86c9_13.conduct = .no ∧ e.refutes check_1cb0576e86c9_13.conduct = .yes) ∧
    (review check_1cb0576e86c9_13 e = .conflict ↔ eligible check_1cb0576e86c9_13 e ∧
      e.confirms check_1cb0576e86c9_13.conduct = .yes ∧ e.refutes check_1cb0576e86c9_13.conduct = .yes) :=
  outcomes check_1cb0576e86c9_13 e
example : tests check_1cb0576e86c9_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第四十四条（节选）　市、卫河流域县级人民政府应当根据海河流域防洪规划、漳卫河系防洪规划和国家、省规定的防洪标准，结合防洪工程实际状况，科学编制本辖区卫河流域防御洪水预案，并及时修订完善。
应为事项正反记录核对
-/
def check_83843349cb10_44 : Rule :=
  ⟨"市、卫河流域县级人民政府", .duty, "根据海河流域防洪规划、漳卫河系防洪规划和国家、省规定的防洪标准，结合防洪工程实际状况，科学编制本辖区卫河流域防御洪水预案，并及时修订完善"⟩
theorem rule_83843349cb10_44 (e : Evidence) :
    (review check_83843349cb10_44 e = present check_83843349cb10_44.mode ↔ eligible check_83843349cb10_44 e ∧
      e.confirms check_83843349cb10_44.conduct = .yes ∧ e.refutes check_83843349cb10_44.conduct = .no) ∧
    (review check_83843349cb10_44 e = absent check_83843349cb10_44.mode ↔ eligible check_83843349cb10_44 e ∧
      e.confirms check_83843349cb10_44.conduct = .no ∧ e.refutes check_83843349cb10_44.conduct = .yes) ∧
    (review check_83843349cb10_44 e = .conflict ↔ eligible check_83843349cb10_44 e ∧
      e.confirms check_83843349cb10_44.conduct = .yes ∧ e.refutes check_83843349cb10_44.conduct = .yes) :=
  outcomes check_83843349cb10_44 e
example : tests check_83843349cb10_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
应为事项正反记录核对
-/
def check_91996095d3f3_3 : Rule :=
  ⟨"大气污染防治", .duty, "以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治"⟩
theorem rule_91996095d3f3_3 (e : Evidence) :
    (review check_91996095d3f3_3 e = present check_91996095d3f3_3.mode ↔ eligible check_91996095d3f3_3 e ∧
      e.confirms check_91996095d3f3_3.conduct = .yes ∧ e.refutes check_91996095d3f3_3.conduct = .no) ∧
    (review check_91996095d3f3_3 e = absent check_91996095d3f3_3.mode ↔ eligible check_91996095d3f3_3 e ∧
      e.confirms check_91996095d3f3_3.conduct = .no ∧ e.refutes check_91996095d3f3_3.conduct = .yes) ∧
    (review check_91996095d3f3_3 e = .conflict ↔ eligible check_91996095d3f3_3 e ∧
      e.confirms check_91996095d3f3_3.conduct = .yes ∧ e.refutes check_91996095d3f3_3.conduct = .yes) :=
  outcomes check_91996095d3f3_3 e
example : tests check_91996095d3f3_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第十一条（节选）　设立部门专业服务大厅的，应当与本级政务服务中心实行一体化管理，按照统一标准、统一规范提供服务。
应为事项正反记录核对
-/
def check_2ddb49be5c22_11 : Rule :=
  ⟨"设立部门专业服务大厅的，", .duty, "与本级政务服务中心实行一体化管理，按照统一标准、统一规范提供服务"⟩
theorem rule_2ddb49be5c22_11 (e : Evidence) :
    (review check_2ddb49be5c22_11 e = present check_2ddb49be5c22_11.mode ↔ eligible check_2ddb49be5c22_11 e ∧
      e.confirms check_2ddb49be5c22_11.conduct = .yes ∧ e.refutes check_2ddb49be5c22_11.conduct = .no) ∧
    (review check_2ddb49be5c22_11 e = absent check_2ddb49be5c22_11.mode ↔ eligible check_2ddb49be5c22_11 e ∧
      e.confirms check_2ddb49be5c22_11.conduct = .no ∧ e.refutes check_2ddb49be5c22_11.conduct = .yes) ∧
    (review check_2ddb49be5c22_11 e = .conflict ↔ eligible check_2ddb49be5c22_11 e ∧
      e.confirms check_2ddb49be5c22_11.conduct = .yes ∧ e.refutes check_2ddb49be5c22_11.conduct = .yes) :=
  outcomes check_2ddb49be5c22_11 e
example : tests check_2ddb49be5c22_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第三十三条（节选）　政务服务管理部门、政务服务部门应当畅通现场、电话、信函、网上等线下线上反映诉求渠道，建立政务服务诉求响应机制，加强部门协作，形成受理、办理、反馈、督办和回访工作机制。
应为事项正反记录核对
-/
def check_2ddb49be5c22_33 : Rule :=
  ⟨"政务服务管理部门、政务服务部门", .duty, "畅通现场、电话、信函、网上等线下线上反映诉求渠道，建立政务服务诉求响应机制，加强部门协作，形成受理、办理、反馈、督办和回访工作机制"⟩
theorem rule_2ddb49be5c22_33 (e : Evidence) :
    (review check_2ddb49be5c22_33 e = present check_2ddb49be5c22_33.mode ↔ eligible check_2ddb49be5c22_33 e ∧
      e.confirms check_2ddb49be5c22_33.conduct = .yes ∧ e.refutes check_2ddb49be5c22_33.conduct = .no) ∧
    (review check_2ddb49be5c22_33 e = absent check_2ddb49be5c22_33.mode ↔ eligible check_2ddb49be5c22_33 e ∧
      e.confirms check_2ddb49be5c22_33.conduct = .no ∧ e.refutes check_2ddb49be5c22_33.conduct = .yes) ∧
    (review check_2ddb49be5c22_33 e = .conflict ↔ eligible check_2ddb49be5c22_33 e ∧
      e.confirms check_2ddb49be5c22_33.conduct = .yes ∧ e.refutes check_2ddb49be5c22_33.conduct = .yes) :=
  outcomes check_2ddb49be5c22_33 e
example : tests check_2ddb49be5c22_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第十一条（节选）　建设单位配套建设的供热设施应当与建筑主体工程同步设计、同步施工、同步验收、同步交付。
应为事项正反记录核对
-/
def check_31d9dd2d0ee7_11 : Rule :=
  ⟨"建设单位配套建设的供热设施", .duty, "与建筑主体工程同步设计、同步施工、同步验收、同步交付"⟩
theorem rule_31d9dd2d0ee7_11 (e : Evidence) :
    (review check_31d9dd2d0ee7_11 e = present check_31d9dd2d0ee7_11.mode ↔ eligible check_31d9dd2d0ee7_11 e ∧
      e.confirms check_31d9dd2d0ee7_11.conduct = .yes ∧ e.refutes check_31d9dd2d0ee7_11.conduct = .no) ∧
    (review check_31d9dd2d0ee7_11 e = absent check_31d9dd2d0ee7_11.mode ↔ eligible check_31d9dd2d0ee7_11 e ∧
      e.confirms check_31d9dd2d0ee7_11.conduct = .no ∧ e.refutes check_31d9dd2d0ee7_11.conduct = .yes) ∧
    (review check_31d9dd2d0ee7_11 e = .conflict ↔ eligible check_31d9dd2d0ee7_11 e ∧
      e.confirms check_31d9dd2d0ee7_11.conduct = .yes ∧ e.refutes check_31d9dd2d0ee7_11.conduct = .yes) :=
  outcomes check_31d9dd2d0ee7_11 e
example : tests check_31d9dd2d0ee7_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
