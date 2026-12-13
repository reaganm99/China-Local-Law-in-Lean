import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第五十四条（节选）　违反本条例规定，违规新建旱厕和露天粪坑的，由乡镇人民政府、街道办事处或者其他依法行使监督管理权的部门责令停止建设、限期改正；逾期不改正的，依法予以拆除。
后续条件和初始情形分开核对
-/
def check_3599a8bb4526_54 : Rule :=
  ⟨"违反本条例规定，违规新建旱厕和露天粪坑的", "由乡镇人民政府、街道办事处或者其他依法行使监督管理权的部门责令停止建设、限期改正", "逾期不改正的", "依法予以拆除", .later⟩
theorem rule_3599a8bb4526_54 (e : Evidence) :
    ((review check_3599a8bb4526_54 e).1 = .refer check_3599a8bb4526_54.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3599a8bb4526_54.first = .yes) ∧
    ((review check_3599a8bb4526_54 e).2 = .refer check_3599a8bb4526_54.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3599a8bb4526_54.second = .yes ∧ additional check_3599a8bb4526_54 e = .yes) :=
  review_iff check_3599a8bb4526_54 e
set_option maxRecDepth 4096 in
example : tests check_3599a8bb4526_54 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
