import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第四十四条（节选）　各代表团审议议案和有关报告的时候，有关机关应当派负责人到会，听取意见，回答代表提出的询问。
应为事项正反记录核对
-/
def check_ebd26707a46a_44 : Rule :=
  ⟨"各代表团审议议案和有关报告的时候，有关机关", .duty, "派负责人到会，听取意见，回答代表提出的询问"⟩
theorem rule_ebd26707a46a_44 (e : Evidence) :
    (review check_ebd26707a46a_44 e = present check_ebd26707a46a_44.mode ↔ eligible check_ebd26707a46a_44 e ∧
      e.confirms check_ebd26707a46a_44.conduct = .yes ∧ e.refutes check_ebd26707a46a_44.conduct = .no) ∧
    (review check_ebd26707a46a_44 e = absent check_ebd26707a46a_44.mode ↔ eligible check_ebd26707a46a_44 e ∧
      e.confirms check_ebd26707a46a_44.conduct = .no ∧ e.refutes check_ebd26707a46a_44.conduct = .yes) ∧
    (review check_ebd26707a46a_44 e = .conflict ↔ eligible check_ebd26707a46a_44 e ∧
      e.confirms check_ebd26707a46a_44.conduct = .yes ∧ e.refutes check_ebd26707a46a_44.conduct = .yes) :=
  outcomes check_ebd26707a46a_44 e
example : tests check_ebd26707a46a_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第十一条（节选）　商品销售场所应当向依法设立的非超薄塑料购物袋生产厂家、批发商或者进口商采购非超薄塑料购物袋，并索取相关证照，建立非超薄塑料购物袋购销台账，以备查验。
应为事项正反记录核对
-/
def check_2d1ca9f2a705_11 : Rule :=
  ⟨"商品销售场所", .duty, "向依法设立的非超薄塑料购物袋生产厂家、批发商或者进口商采购非超薄塑料购物袋，并索取相关证照，建立非超薄塑料购物袋购销台账，以备查验"⟩
theorem rule_2d1ca9f2a705_11 (e : Evidence) :
    (review check_2d1ca9f2a705_11 e = present check_2d1ca9f2a705_11.mode ↔ eligible check_2d1ca9f2a705_11 e ∧
      e.confirms check_2d1ca9f2a705_11.conduct = .yes ∧ e.refutes check_2d1ca9f2a705_11.conduct = .no) ∧
    (review check_2d1ca9f2a705_11 e = absent check_2d1ca9f2a705_11.mode ↔ eligible check_2d1ca9f2a705_11 e ∧
      e.confirms check_2d1ca9f2a705_11.conduct = .no ∧ e.refutes check_2d1ca9f2a705_11.conduct = .yes) ∧
    (review check_2d1ca9f2a705_11 e = .conflict ↔ eligible check_2d1ca9f2a705_11 e ∧
      e.confirms check_2d1ca9f2a705_11.conduct = .yes ∧ e.refutes check_2d1ca9f2a705_11.conduct = .yes) :=
  outcomes check_2d1ca9f2a705_11 e
example : tests check_2d1ca9f2a705_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第四十九条（节选）　新建、改建住宅区，开发建设单位应当按照规划要求配套建设公共厕所、密闭式垃圾收集站和其它环境卫生设施。
应为事项正反记录核对
-/
def check_bd5b83cfad63_49 : Rule :=
  ⟨"新建、改建住宅区，开发建设单位", .duty, "按照规划要求配套建设公共厕所、密闭式垃圾收集站和其它环境卫生设施"⟩
theorem rule_bd5b83cfad63_49 (e : Evidence) :
    (review check_bd5b83cfad63_49 e = present check_bd5b83cfad63_49.mode ↔ eligible check_bd5b83cfad63_49 e ∧
      e.confirms check_bd5b83cfad63_49.conduct = .yes ∧ e.refutes check_bd5b83cfad63_49.conduct = .no) ∧
    (review check_bd5b83cfad63_49 e = absent check_bd5b83cfad63_49.mode ↔ eligible check_bd5b83cfad63_49 e ∧
      e.confirms check_bd5b83cfad63_49.conduct = .no ∧ e.refutes check_bd5b83cfad63_49.conduct = .yes) ∧
    (review check_bd5b83cfad63_49 e = .conflict ↔ eligible check_bd5b83cfad63_49 e ∧
      e.confirms check_bd5b83cfad63_49.conduct = .yes ∧ e.refutes check_bd5b83cfad63_49.conduct = .yes) :=
  outcomes check_bd5b83cfad63_49 e
example : tests check_bd5b83cfad63_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第二十一条（节选）　市精神文明建设指导机构应当制定并定期对重点治理工作进行评估，根据评估结果调整不文明行为重点治理清单内容。
应为事项正反记录核对
-/
def check_4f8c9b50beff_21 : Rule :=
  ⟨"市精神文明建设指导机构", .duty, "制定并定期对重点治理工作进行评估，根据评估结果调整不文明行为重点治理清单内容"⟩
theorem rule_4f8c9b50beff_21 (e : Evidence) :
    (review check_4f8c9b50beff_21 e = present check_4f8c9b50beff_21.mode ↔ eligible check_4f8c9b50beff_21 e ∧
      e.confirms check_4f8c9b50beff_21.conduct = .yes ∧ e.refutes check_4f8c9b50beff_21.conduct = .no) ∧
    (review check_4f8c9b50beff_21 e = absent check_4f8c9b50beff_21.mode ↔ eligible check_4f8c9b50beff_21 e ∧
      e.confirms check_4f8c9b50beff_21.conduct = .no ∧ e.refutes check_4f8c9b50beff_21.conduct = .yes) ∧
    (review check_4f8c9b50beff_21 e = .conflict ↔ eligible check_4f8c9b50beff_21 e ∧
      e.confirms check_4f8c9b50beff_21.conduct = .yes ∧ e.refutes check_4f8c9b50beff_21.conduct = .yes) :=
  outcomes check_4f8c9b50beff_21 e
example : tests check_4f8c9b50beff_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
