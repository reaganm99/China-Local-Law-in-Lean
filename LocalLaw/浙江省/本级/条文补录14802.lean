import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第三十三条（节选）　对道路交通有不利影响的，应当提出改进措施，消除不利影响；对道路交通有重大不利影响，又无法消除的，不予批准建设。
两处明示条件及对应事项核对
-/
def check_8466f6c8c5a3_33 : Rule :=
  ⟨"对道路交通有不利影响的", "应当提出改进措施，消除不利影响", "对道路交通有重大不利影响，又无法消除的", "不予批准建设", .independent⟩
theorem rule_8466f6c8c5a3_33 (e : Evidence) :
    ((review check_8466f6c8c5a3_33 e).1 = .refer check_8466f6c8c5a3_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8466f6c8c5a3_33.first = .yes) ∧
    ((review check_8466f6c8c5a3_33 e).2 = .refer check_8466f6c8c5a3_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8466f6c8c5a3_33.second = .yes ∧ additional check_8466f6c8c5a3_33 e = .yes) :=
  review_iff check_8466f6c8c5a3_33 e
set_option maxRecDepth 4096 in
example : tests check_8466f6c8c5a3_33 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
