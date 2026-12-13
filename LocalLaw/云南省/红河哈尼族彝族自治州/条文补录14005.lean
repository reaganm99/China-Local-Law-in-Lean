import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第二十七条（节选）　申请人违反本条例规定，在申报非遗代表性传承人过程中弄虚作假的，由州、县（市）人民政府文化行政主管部门取消其申报资格，三年内不得参加申报推荐；已经认定为传承人的，取消非遗代表性传承人资格，并责令退还所获得的传承活动经费和生活补助费。
两处明示条件及对应事项核对
-/
def check_9cd403870e4a_27 : Rule :=
  ⟨"申请人违反本条例规定，在申报非遗代表性传承人过程中弄虚作假的", "由州、县（市）人民政府文化行政主管部门取消其申报资格，三年内不得参加申报推荐", "已经认定为传承人的", "取消非遗代表性传承人资格，并责令退还所获得的传承活动经费和生活补助费", .independent⟩
theorem rule_9cd403870e4a_27 (e : Evidence) :
    ((review check_9cd403870e4a_27 e).1 = .refer check_9cd403870e4a_27.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9cd403870e4a_27.first = .yes) ∧
    ((review check_9cd403870e4a_27 e).2 = .refer check_9cd403870e4a_27.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9cd403870e4a_27.second = .yes ∧ additional check_9cd403870e4a_27 e = .yes) :=
  review_iff check_9cd403870e4a_27 e
set_option maxRecDepth 4096 in
example : tests check_9cd403870e4a_27 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
