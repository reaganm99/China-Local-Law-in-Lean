import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《邵阳市武冈历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7e1efc795a
原文节选
第七条（节选）　新建、扩建必要的基础设施和公共服务设施的，武冈市人民政府自然资源主管部门在核发建设工程规划许可证前，应当征求武冈市人民政府住房和城乡建设、文物主管部门、古城保护中心的意见。
应为事项正反记录核对
-/
def check_18fa914de3e6_7 : Rule :=
  ⟨"新建、扩建必要的基础设施和公共服务设施的，武冈市人民政府自然资源主管部门在核发建设工程规划许可证前，", .duty, "征求武冈市人民政府住房和城乡建设、文物主管部门、古城保护中心的意见"⟩
theorem rule_18fa914de3e6_7 (e : Evidence) :
    (review check_18fa914de3e6_7 e = present check_18fa914de3e6_7.mode ↔ eligible check_18fa914de3e6_7 e ∧
      e.confirms check_18fa914de3e6_7.conduct = .yes ∧ e.refutes check_18fa914de3e6_7.conduct = .no) ∧
    (review check_18fa914de3e6_7 e = absent check_18fa914de3e6_7.mode ↔ eligible check_18fa914de3e6_7 e ∧
      e.confirms check_18fa914de3e6_7.conduct = .no ∧ e.refutes check_18fa914de3e6_7.conduct = .yes) ∧
    (review check_18fa914de3e6_7 e = .conflict ↔ eligible check_18fa914de3e6_7 e ∧
      e.confirms check_18fa914de3e6_7.conduct = .yes ∧ e.refutes check_18fa914de3e6_7.conduct = .yes) :=
  outcomes check_18fa914de3e6_7 e
example : tests check_18fa914de3e6_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第二十三条（节选）　邵水河道管理范围内已建违法建筑物、构筑物及其附属设施应当限期拆除。
应为事项正反记录核对
-/
def check_324d4842daa0_23 : Rule :=
  ⟨"邵水河道管理范围内已建违法建筑物、构筑物及其附属设施", .duty, "限期拆除"⟩
theorem rule_324d4842daa0_23 (e : Evidence) :
    (review check_324d4842daa0_23 e = present check_324d4842daa0_23.mode ↔ eligible check_324d4842daa0_23 e ∧
      e.confirms check_324d4842daa0_23.conduct = .yes ∧ e.refutes check_324d4842daa0_23.conduct = .no) ∧
    (review check_324d4842daa0_23 e = absent check_324d4842daa0_23.mode ↔ eligible check_324d4842daa0_23 e ∧
      e.confirms check_324d4842daa0_23.conduct = .no ∧ e.refutes check_324d4842daa0_23.conduct = .yes) ∧
    (review check_324d4842daa0_23 e = .conflict ↔ eligible check_324d4842daa0_23 e ∧
      e.confirms check_324d4842daa0_23.conduct = .yes ∧ e.refutes check_324d4842daa0_23.conduct = .yes) :=
  outcomes check_324d4842daa0_23 e
example : tests check_324d4842daa0_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
