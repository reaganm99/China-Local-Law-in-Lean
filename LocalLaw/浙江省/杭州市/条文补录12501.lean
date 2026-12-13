import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第十条（节选）　房屋所有权人与房屋使用人不一致的，房屋所有权人与房屋使用人按照约定承担房屋使用安全责任；没有约定或者约定不明的，房屋所有权人承担房屋使用安全责任。
两处明示条件及对应事项核对
-/
def check_f55caa1537d5_10 : Rule :=
  ⟨"房屋所有权人与房屋使用人不一致的", "房屋所有权人与房屋使用人按照约定承担房屋使用安全责任", "没有约定或者约定不明的", "房屋所有权人承担房屋使用安全责任", .independent⟩
theorem rule_f55caa1537d5_10 (e : Evidence) :
    ((review check_f55caa1537d5_10 e).1 = .refer check_f55caa1537d5_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f55caa1537d5_10.first = .yes) ∧
    ((review check_f55caa1537d5_10 e).2 = .refer check_f55caa1537d5_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f55caa1537d5_10.second = .yes ∧ additional check_f55caa1537d5_10 e = .yes) :=
  review_iff check_f55caa1537d5_10 e
set_option maxRecDepth 4096 in
example : tests check_f55caa1537d5_10 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第十八条（节选）　所有权人以出租、出借或者其他方式转移附有电梯的建筑物使用权时，明确约定使用权人为电梯使用单位的，使用权人为电梯使用单位；未约定的，所有权人为电梯使用单位。
两处明示条件及对应事项核对
-/
def check_def53be66664_18 : Rule :=
  ⟨"所有权人以出租、出借或者其他方式转移附有电梯的建筑物使用权时，明确约定使用权人为电梯使用单位的", "使用权人为电梯使用单位", "未约定的", "所有权人为电梯使用单位", .independent⟩
theorem rule_def53be66664_18 (e : Evidence) :
    ((review check_def53be66664_18 e).1 = .refer check_def53be66664_18.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_def53be66664_18.first = .yes) ∧
    ((review check_def53be66664_18 e).2 = .refer check_def53be66664_18.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_def53be66664_18.second = .yes ∧ additional check_def53be66664_18 e = .yes) :=
  review_iff check_def53be66664_18 e
set_option maxRecDepth 4096 in
example : tests check_def53be66664_18 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第六十三条（节选）　市人民代表大会及其常务委员会制定的地方性法规，特别规定与一般规定不一致的，适用特别规定；新的规定与旧的规定不一致的，适用新的规定。
两处明示条件及对应事项核对
-/
def check_5a09125f22fb_63 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，特别规定与一般规定不一致的", "适用特别规定", "新的规定与旧的规定不一致的", "适用新的规定", .independent⟩
theorem rule_5a09125f22fb_63 (e : Evidence) :
    ((review check_5a09125f22fb_63 e).1 = .refer check_5a09125f22fb_63.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5a09125f22fb_63.first = .yes) ∧
    ((review check_5a09125f22fb_63 e).2 = .refer check_5a09125f22fb_63.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5a09125f22fb_63.second = .yes ∧ additional check_5a09125f22fb_63 e = .yes) :=
  review_iff check_5a09125f22fb_63 e
set_option maxRecDepth 4096 in
example : tests check_5a09125f22fb_63 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
