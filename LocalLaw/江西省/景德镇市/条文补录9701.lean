import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第十一条（节选）　城市山体保护专项规划应当根据区域位置、城市山体植被、生态功能等因素划定城市山体保护线，保护线范围内的城市山体按照核心保护区和一般保护区进行分类保护。
应为事项正反记录核对
-/
def check_01a0ac92ed24_11 : Rule :=
  ⟨"城市山体保护专项规划", .duty, "根据区域位置、城市山体植被、生态功能等因素划定城市山体保护线，保护线范围内的城市山体按照核心保护区和一般保护区进行分类保护"⟩
theorem rule_01a0ac92ed24_11 (e : Evidence) :
    (review check_01a0ac92ed24_11 e = present check_01a0ac92ed24_11.mode ↔ eligible check_01a0ac92ed24_11 e ∧
      e.confirms check_01a0ac92ed24_11.conduct = .yes ∧ e.refutes check_01a0ac92ed24_11.conduct = .no) ∧
    (review check_01a0ac92ed24_11 e = absent check_01a0ac92ed24_11.mode ↔ eligible check_01a0ac92ed24_11 e ∧
      e.confirms check_01a0ac92ed24_11.conduct = .no ∧ e.refutes check_01a0ac92ed24_11.conduct = .yes) ∧
    (review check_01a0ac92ed24_11 e = .conflict ↔ eligible check_01a0ac92ed24_11 e ∧
      e.confirms check_01a0ac92ed24_11.conduct = .yes ∧ e.refutes check_01a0ac92ed24_11.conduct = .yes) :=
  outcomes check_01a0ac92ed24_11 e
example : tests check_01a0ac92ed24_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第二十条（节选）　新建、扩建必要的基础设施和公共服务设施的，浮梁县人民政府城乡规划主管部门核发建设工程规划许可证、乡村建设规划许可证前，应当征求同级文物主管部门的意见。
应为事项正反记录核对
-/
def check_c261f9d6802e_20 : Rule :=
  ⟨"新建、扩建必要的基础设施和公共服务设施的，浮梁县人民政府城乡规划主管部门核发建设工程规划许可证、乡村建设规划许可证前，", .duty, "征求同级文物主管部门的意见"⟩
theorem rule_c261f9d6802e_20 (e : Evidence) :
    (review check_c261f9d6802e_20 e = present check_c261f9d6802e_20.mode ↔ eligible check_c261f9d6802e_20 e ∧
      e.confirms check_c261f9d6802e_20.conduct = .yes ∧ e.refutes check_c261f9d6802e_20.conduct = .no) ∧
    (review check_c261f9d6802e_20 e = absent check_c261f9d6802e_20.mode ↔ eligible check_c261f9d6802e_20 e ∧
      e.confirms check_c261f9d6802e_20.conduct = .no ∧ e.refutes check_c261f9d6802e_20.conduct = .yes) ∧
    (review check_c261f9d6802e_20 e = .conflict ↔ eligible check_c261f9d6802e_20 e ∧
      e.confirms check_c261f9d6802e_20.conduct = .yes ∧ e.refutes check_c261f9d6802e_20.conduct = .yes) :=
  outcomes check_c261f9d6802e_20 e
example : tests check_c261f9d6802e_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第二十三条（节选）　瑶里古镇内不符合瑶里历史文化名镇保护规划的建筑和设施，浮梁县人民政府应当按照规划的要求逐步改造、迁出或者依法拆除，并依法给予补偿。
应为事项正反记录核对
-/
def check_c261f9d6802e_23 : Rule :=
  ⟨"瑶里古镇内不符合瑶里历史文化名镇保护规划的建筑和设施，浮梁县人民政府", .duty, "按照规划的要求逐步改造、迁出或者依法拆除，并依法给予补偿"⟩
theorem rule_c261f9d6802e_23 (e : Evidence) :
    (review check_c261f9d6802e_23 e = present check_c261f9d6802e_23.mode ↔ eligible check_c261f9d6802e_23 e ∧
      e.confirms check_c261f9d6802e_23.conduct = .yes ∧ e.refutes check_c261f9d6802e_23.conduct = .no) ∧
    (review check_c261f9d6802e_23 e = absent check_c261f9d6802e_23.mode ↔ eligible check_c261f9d6802e_23 e ∧
      e.confirms check_c261f9d6802e_23.conduct = .no ∧ e.refutes check_c261f9d6802e_23.conduct = .yes) ∧
    (review check_c261f9d6802e_23 e = .conflict ↔ eligible check_c261f9d6802e_23 e ∧
      e.confirms check_c261f9d6802e_23.conduct = .yes ∧ e.refutes check_c261f9d6802e_23.conduct = .yes) :=
  outcomes check_c261f9d6802e_23 e
example : tests check_c261f9d6802e_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
