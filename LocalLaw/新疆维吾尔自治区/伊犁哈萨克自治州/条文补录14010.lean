import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第十六条（节选）　对已经开垦的，实施有计划的退出；已造成沙化、盐碱化、石漠化的，应当予以修复。
两处明示条件及对应事项核对
-/
def check_29e59cab8284_16 : Rule :=
  ⟨"对已经开垦的", "实施有计划的退出", "已造成沙化、盐碱化、石漠化的", "应当予以修复", .independent⟩
theorem rule_29e59cab8284_16 (e : Evidence) :
    ((review check_29e59cab8284_16 e).1 = .refer check_29e59cab8284_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_29e59cab8284_16.first = .yes) ∧
    ((review check_29e59cab8284_16 e).2 = .refer check_29e59cab8284_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_29e59cab8284_16.second = .yes ∧ additional check_29e59cab8284_16 e = .yes) :=
  review_iff check_29e59cab8284_16 e
set_option maxRecDepth 4096 in
example : tests check_29e59cab8284_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
