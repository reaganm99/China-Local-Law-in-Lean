import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第二十七条（节选）　实行物业管理的，由物业管理单位指定或者设置临时堆放地点，并集中交运，所需费用由产生建筑垃圾的业主承担；未实行物业管理的，由所在居（村）民委员会就近指定临时堆放地点，由产生建筑垃圾的业主及时交运。
两处明示条件及对应事项核对
-/
def check_98cb4917326c_27 : Rule :=
  ⟨"实行物业管理的", "由物业管理单位指定或者设置临时堆放地点，并集中交运，所需费用由产生建筑垃圾的业主承担", "未实行物业管理的", "由所在居（村）民委员会就近指定临时堆放地点，由产生建筑垃圾的业主及时交运", .independent⟩
theorem rule_98cb4917326c_27 (e : Evidence) :
    ((review check_98cb4917326c_27 e).1 = .refer check_98cb4917326c_27.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_98cb4917326c_27.first = .yes) ∧
    ((review check_98cb4917326c_27 e).2 = .refer check_98cb4917326c_27.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_98cb4917326c_27.second = .yes ∧ additional check_98cb4917326c_27 e = .yes) :=
  review_iff check_98cb4917326c_27 e
set_option maxRecDepth 4096 in
example : tests check_98cb4917326c_27 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
