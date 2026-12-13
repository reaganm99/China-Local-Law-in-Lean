import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第十三条（节选）　立档单位对列入市综合档案馆收集范围的档案，自档案形成之日起满20年的，向市综合档案馆移交；对列入区综合档案馆收集范围的档案，自档案形成之日起满10年的，向区综合档案馆移交。
两处明示条件及对应事项核对
-/
def check_2b7db9dc2ddb_13 : Rule :=
  ⟨"立档单位对列入市综合档案馆收集范围的档案，自档案形成之日起满20年的", "向市综合档案馆移交", "对列入区综合档案馆收集范围的档案，自档案形成之日起满10年的", "向区综合档案馆移交", .independent⟩
theorem rule_2b7db9dc2ddb_13 (e : Evidence) :
    ((review check_2b7db9dc2ddb_13 e).1 = .refer check_2b7db9dc2ddb_13.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2b7db9dc2ddb_13.first = .yes) ∧
    ((review check_2b7db9dc2ddb_13 e).2 = .refer check_2b7db9dc2ddb_13.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2b7db9dc2ddb_13.second = .yes ∧ additional check_2b7db9dc2ddb_13 e = .yes) :=
  review_iff check_2b7db9dc2ddb_13 e
set_option maxRecDepth 4096 in
example : tests check_2b7db9dc2ddb_13 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
