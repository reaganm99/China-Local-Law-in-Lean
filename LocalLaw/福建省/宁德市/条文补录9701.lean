import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第十二条（节选）　排放工业噪声的企业事业单位和其他生产经营者，应当合理布局生产设施、改进生产工艺，采取消声、隔声、减振等措施，消除或者减轻噪声对周围生活环境的影响，依法申请取得排污许可证或者填报排污登记表。
应为事项正反记录核对
-/
def check_b1ed619d3fc4_12 : Rule :=
  ⟨"排放工业噪声的企业事业单位和其他生产经营者，", .duty, "合理布局生产设施、改进生产工艺，采取消声、隔声、减振等措施，消除或者减轻噪声对周围生活环境的影响，依法申请取得排污许可证或者填报排污登记表"⟩
theorem rule_b1ed619d3fc4_12 (e : Evidence) :
    (review check_b1ed619d3fc4_12 e = present check_b1ed619d3fc4_12.mode ↔ eligible check_b1ed619d3fc4_12 e ∧
      e.confirms check_b1ed619d3fc4_12.conduct = .yes ∧ e.refutes check_b1ed619d3fc4_12.conduct = .no) ∧
    (review check_b1ed619d3fc4_12 e = absent check_b1ed619d3fc4_12.mode ↔ eligible check_b1ed619d3fc4_12 e ∧
      e.confirms check_b1ed619d3fc4_12.conduct = .no ∧ e.refutes check_b1ed619d3fc4_12.conduct = .yes) ∧
    (review check_b1ed619d3fc4_12 e = .conflict ↔ eligible check_b1ed619d3fc4_12 e ∧
      e.confirms check_b1ed619d3fc4_12.conduct = .yes ∧ e.refutes check_b1ed619d3fc4_12.conduct = .yes) :=
  outcomes check_b1ed619d3fc4_12 e
example : tests check_b1ed619d3fc4_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第二十五条（节选）　行政服务中心、会议中心、公共文化服务场所应当在服务期间向服务对象免费开放停车场。
应为事项正反记录核对
-/
def check_9fa9361329b2_25 : Rule :=
  ⟨"行政服务中心、会议中心、公共文化服务场所", .duty, "在服务期间向服务对象免费开放停车场"⟩
theorem rule_9fa9361329b2_25 (e : Evidence) :
    (review check_9fa9361329b2_25 e = present check_9fa9361329b2_25.mode ↔ eligible check_9fa9361329b2_25 e ∧
      e.confirms check_9fa9361329b2_25.conduct = .yes ∧ e.refutes check_9fa9361329b2_25.conduct = .no) ∧
    (review check_9fa9361329b2_25 e = absent check_9fa9361329b2_25.mode ↔ eligible check_9fa9361329b2_25 e ∧
      e.confirms check_9fa9361329b2_25.conduct = .no ∧ e.refutes check_9fa9361329b2_25.conduct = .yes) ∧
    (review check_9fa9361329b2_25 e = .conflict ↔ eligible check_9fa9361329b2_25 e ∧
      e.confirms check_9fa9361329b2_25.conduct = .yes ∧ e.refutes check_9fa9361329b2_25.conduct = .yes) :=
  outcomes check_9fa9361329b2_25 e
example : tests check_9fa9361329b2_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第二十七条（节选）　流域内公共污水管网未覆盖的工矿企业、工业园区、居住小区、旅游宾馆、餐饮企业应当自行建设配套的污水处理设施，确保其排放的污水符合污染物排放标准。
应为事项正反记录核对
-/
def check_7d4f54d272e5_27 : Rule :=
  ⟨"流域内公共污水管网未覆盖的工矿企业、工业园区、居住小区、旅游宾馆、餐饮企业", .duty, "自行建设配套的污水处理设施，确保其排放的污水符合污染物排放标准"⟩
theorem rule_7d4f54d272e5_27 (e : Evidence) :
    (review check_7d4f54d272e5_27 e = present check_7d4f54d272e5_27.mode ↔ eligible check_7d4f54d272e5_27 e ∧
      e.confirms check_7d4f54d272e5_27.conduct = .yes ∧ e.refutes check_7d4f54d272e5_27.conduct = .no) ∧
    (review check_7d4f54d272e5_27 e = absent check_7d4f54d272e5_27.mode ↔ eligible check_7d4f54d272e5_27 e ∧
      e.confirms check_7d4f54d272e5_27.conduct = .no ∧ e.refutes check_7d4f54d272e5_27.conduct = .yes) ∧
    (review check_7d4f54d272e5_27 e = .conflict ↔ eligible check_7d4f54d272e5_27 e ∧
      e.confirms check_7d4f54d272e5_27.conduct = .yes ∧ e.refutes check_7d4f54d272e5_27.conduct = .yes) :=
  outcomes check_7d4f54d272e5_27 e
example : tests check_7d4f54d272e5_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
