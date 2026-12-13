import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第十四条（节选）　因用地形状不规则而无法满足总平面布局要求的学校，应当适当增加占地面积。
应为事项正反记录核对
-/
def check_8fee1b776d0f_14 : Rule :=
  ⟨"因用地形状不规则而无法满足总平面布局要求的学校，", .duty, "适当增加占地面积"⟩
theorem rule_8fee1b776d0f_14 (e : Evidence) :
    (review check_8fee1b776d0f_14 e = present check_8fee1b776d0f_14.mode ↔ eligible check_8fee1b776d0f_14 e ∧
      e.confirms check_8fee1b776d0f_14.conduct = .yes ∧ e.refutes check_8fee1b776d0f_14.conduct = .no) ∧
    (review check_8fee1b776d0f_14 e = absent check_8fee1b776d0f_14.mode ↔ eligible check_8fee1b776d0f_14 e ∧
      e.confirms check_8fee1b776d0f_14.conduct = .no ∧ e.refutes check_8fee1b776d0f_14.conduct = .yes) ∧
    (review check_8fee1b776d0f_14 e = .conflict ↔ eligible check_8fee1b776d0f_14 e ∧
      e.confirms check_8fee1b776d0f_14.conduct = .yes ∧ e.refutes check_8fee1b776d0f_14.conduct = .yes) :=
  outcomes check_8fee1b776d0f_14 e
example : tests check_8fee1b776d0f_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第三十二条（节选）　携带犬只乘坐小型出租车的，应当征得出租车驾驶人同意。
应为事项正反记录核对
-/
def check_6bfb76cfe082_32 : Rule :=
  ⟨"携带犬只乘坐小型出租车的，", .duty, "征得出租车驾驶人同意"⟩
theorem rule_6bfb76cfe082_32 (e : Evidence) :
    (review check_6bfb76cfe082_32 e = present check_6bfb76cfe082_32.mode ↔ eligible check_6bfb76cfe082_32 e ∧
      e.confirms check_6bfb76cfe082_32.conduct = .yes ∧ e.refutes check_6bfb76cfe082_32.conduct = .no) ∧
    (review check_6bfb76cfe082_32 e = absent check_6bfb76cfe082_32.mode ↔ eligible check_6bfb76cfe082_32 e ∧
      e.confirms check_6bfb76cfe082_32.conduct = .no ∧ e.refutes check_6bfb76cfe082_32.conduct = .yes) ∧
    (review check_6bfb76cfe082_32 e = .conflict ↔ eligible check_6bfb76cfe082_32 e ∧
      e.confirms check_6bfb76cfe082_32.conduct = .yes ∧ e.refutes check_6bfb76cfe082_32.conduct = .yes) :=
  outcomes check_6bfb76cfe082_32 e
example : tests check_6bfb76cfe082_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第九条（节选）　市、县级人民政府自然资源和规划主管部门在组织编制详细规划时，应当结合城市公共交通规划和城市公共汽车客运线网规划，充分考虑地块开发强度、人口指标、交通承载力以及各种交通方式有效衔接等因素，合理确定城市公共汽车客运设施的位置、规模和用地面积，并且提出控制要求。
应为事项正反记录核对
-/
def check_5d78b5f33c4b_9 : Rule :=
  ⟨"市、县级人民政府自然资源和规划主管部门在组织编制详细规划时，", .duty, "结合城市公共交通规划和城市公共汽车客运线网规划，充分考虑地块开发强度、人口指标、交通承载力以及各种交通方式有效衔接等因素，合理确定城市公共汽车客运设施的位置、规模和用地面积，并且提出控制要求"⟩
theorem rule_5d78b5f33c4b_9 (e : Evidence) :
    (review check_5d78b5f33c4b_9 e = present check_5d78b5f33c4b_9.mode ↔ eligible check_5d78b5f33c4b_9 e ∧
      e.confirms check_5d78b5f33c4b_9.conduct = .yes ∧ e.refutes check_5d78b5f33c4b_9.conduct = .no) ∧
    (review check_5d78b5f33c4b_9 e = absent check_5d78b5f33c4b_9.mode ↔ eligible check_5d78b5f33c4b_9 e ∧
      e.confirms check_5d78b5f33c4b_9.conduct = .no ∧ e.refutes check_5d78b5f33c4b_9.conduct = .yes) ∧
    (review check_5d78b5f33c4b_9 e = .conflict ↔ eligible check_5d78b5f33c4b_9 e ∧
      e.confirms check_5d78b5f33c4b_9.conduct = .yes ∧ e.refutes check_5d78b5f33c4b_9.conduct = .yes) :=
  outcomes check_5d78b5f33c4b_9 e
example : tests check_5d78b5f33c4b_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
