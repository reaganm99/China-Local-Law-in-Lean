import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第二十六条（节选）　专职从事学会和基层组织工作人员的所在单位，应当将该工作人员从事学会和基层组织工作的业绩视为其本职工作业绩，在其职务晋升、专业技术职务评聘和工资福利、社会保险等待遇上，与其他在职同类工作人员同等对待。
应为事项正反记录核对
-/
def check_4fce27b38f0f_26 : Rule :=
  ⟨"专职从事学会和基层组织工作人员的所在单位，", .duty, "将该工作人员从事学会和基层组织工作的业绩视为其本职工作业绩，在其职务晋升、专业技术职务评聘和工资福利、社会保险等待遇上，与其他在职同类工作人员同等对待"⟩
theorem rule_4fce27b38f0f_26 (e : Evidence) :
    (review check_4fce27b38f0f_26 e = present check_4fce27b38f0f_26.mode ↔ eligible check_4fce27b38f0f_26 e ∧
      e.confirms check_4fce27b38f0f_26.conduct = .yes ∧ e.refutes check_4fce27b38f0f_26.conduct = .no) ∧
    (review check_4fce27b38f0f_26 e = absent check_4fce27b38f0f_26.mode ↔ eligible check_4fce27b38f0f_26 e ∧
      e.confirms check_4fce27b38f0f_26.conduct = .no ∧ e.refutes check_4fce27b38f0f_26.conduct = .yes) ∧
    (review check_4fce27b38f0f_26 e = .conflict ↔ eligible check_4fce27b38f0f_26 e ∧
      e.confirms check_4fce27b38f0f_26.conduct = .yes ∧ e.refutes check_4fce27b38f0f_26.conduct = .yes) :=
  outcomes check_4fce27b38f0f_26 e
example : tests check_4fce27b38f0f_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
