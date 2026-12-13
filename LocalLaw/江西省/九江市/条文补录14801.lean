import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第二十四条（节选）　对不符合电动自行车强制性国家标准，未列入江西省非机动车产品目录的电动自行车，在电动自行车强制性国家标准实施前购买的，实行临时通行标志管理，设置过渡期，过渡期截止2023年5月1日；在电动自行车强制性国家标准实施后购买的，不予发放临时通行标志，不得上城市道路行驶。
两处明示条件及对应事项核对
-/
def check_b8255bb92e67_24 : Rule :=
  ⟨"对不符合电动自行车强制性国家标准，未列入江西省非机动车产品目录的电动自行车，在电动自行车强制性国家标准实施前购买的", "实行临时通行标志管理，设置过渡期，过渡期截止2023年5月1日", "在电动自行车强制性国家标准实施后购买的", "不予发放临时通行标志，不得上城市道路行驶", .independent⟩
theorem rule_b8255bb92e67_24 (e : Evidence) :
    ((review check_b8255bb92e67_24 e).1 = .refer check_b8255bb92e67_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b8255bb92e67_24.first = .yes) ∧
    ((review check_b8255bb92e67_24 e).2 = .refer check_b8255bb92e67_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b8255bb92e67_24.second = .yes ∧ additional check_b8255bb92e67_24 e = .yes) :=
  review_iff check_b8255bb92e67_24 e
set_option maxRecDepth 4096 in
example : tests check_b8255bb92e67_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
