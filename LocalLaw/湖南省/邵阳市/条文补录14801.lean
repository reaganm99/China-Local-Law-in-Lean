import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《邵阳市小广告发布管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018aac9a45243732
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处和居（村）民委员会、物业管理人发现违反本规定发布小广告的，应当进行劝阻，并要求违法行为人及时清除；违法行为人拒不清除的，立即向城市管理主管部门报告。
两处明示条件及对应事项核对
-/
def check_e0c8da5680cb_8 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处和居（村）民委员会、物业管理人发现违反本规定发布小广告的", "应当进行劝阻，并要求违法行为人及时清除", "违法行为人拒不清除的", "立即向城市管理主管部门报告", .independent⟩
theorem rule_e0c8da5680cb_8 (e : Evidence) :
    ((review check_e0c8da5680cb_8 e).1 = .refer check_e0c8da5680cb_8.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e0c8da5680cb_8.first = .yes) ∧
    ((review check_e0c8da5680cb_8 e).2 = .refer check_e0c8da5680cb_8.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e0c8da5680cb_8.second = .yes ∧ additional check_e0c8da5680cb_8 e = .yes) :=
  review_iff check_e0c8da5680cb_8 e
set_option maxRecDepth 4096 in
example : tests check_e0c8da5680cb_8 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
