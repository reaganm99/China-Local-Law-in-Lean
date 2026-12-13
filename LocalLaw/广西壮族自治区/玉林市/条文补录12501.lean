import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第二十条（节选）　绩效责任单位未按照年度绩效考评细则有关标准完成任务的，由绩效管理工作机构在绩效考评中予以扣分；情节严重的，予以降低考评结果等次。
程度条件与前段情形分开核对
-/
def check_9e157b928472_20 : Rule :=
  ⟨"绩效责任单位未按照年度绩效考评细则有关标准完成任务的", "由绩效管理工作机构在绩效考评中予以扣分", "情节严重的", "予以降低考评结果等次", .degree⟩
theorem rule_9e157b928472_20 (e : Evidence) :
    ((review check_9e157b928472_20 e).1 = .refer check_9e157b928472_20.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9e157b928472_20.first = .yes) ∧
    ((review check_9e157b928472_20 e).2 = .refer check_9e157b928472_20.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9e157b928472_20.second = .yes ∧ additional check_9e157b928472_20 e = .yes) :=
  review_iff check_9e157b928472_20 e
set_option maxRecDepth 4096 in
example : tests check_9e157b928472_20 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
