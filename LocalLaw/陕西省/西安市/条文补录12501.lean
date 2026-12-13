import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第三十七条（节选）　遇有重大文物发现需要实施原址保护的，由市、区县人民政府或者开发区管理委员会与建设单位协商后，可以另行置换土地或者收回土地使用权、退还土地出让金；造成建设单位经济损失的，依法给予补偿。
两处明示条件及对应事项核对
-/
def check_01dfc3440344_37 : Rule :=
  ⟨"遇有重大文物发现需要实施原址保护的", "由市、区县人民政府或者开发区管理委员会与建设单位协商后，可以另行置换土地或者收回土地使用权、退还土地出让金", "造成建设单位经济损失的", "依法给予补偿", .independent⟩
theorem rule_01dfc3440344_37 (e : Evidence) :
    ((review check_01dfc3440344_37 e).1 = .refer check_01dfc3440344_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_01dfc3440344_37.first = .yes) ∧
    ((review check_01dfc3440344_37 e).2 = .refer check_01dfc3440344_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_01dfc3440344_37.second = .yes ∧ additional check_01dfc3440344_37 e = .yes) :=
  review_iff check_01dfc3440344_37 e
set_option maxRecDepth 4096 in
example : tests check_01dfc3440344_37 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第三十七条（节选）　中等职业教育机构达不到办学要求的，由审批机关责令限期整顿；经整顿仍达不到标准的，责令停止招生或者取消办学资格。
两处明示条件及对应事项核对
-/
def check_ab9b3469abc2_37 : Rule :=
  ⟨"中等职业教育机构达不到办学要求的", "由审批机关责令限期整顿", "经整顿仍达不到标准的", "责令停止招生或者取消办学资格", .independent⟩
theorem rule_ab9b3469abc2_37 (e : Evidence) :
    ((review check_ab9b3469abc2_37 e).1 = .refer check_ab9b3469abc2_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ab9b3469abc2_37.first = .yes) ∧
    ((review check_ab9b3469abc2_37 e).2 = .refer check_ab9b3469abc2_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ab9b3469abc2_37.second = .yes ∧ additional check_ab9b3469abc2_37 e = .yes) :=
  review_iff check_ab9b3469abc2_37 e
set_option maxRecDepth 4096 in
example : tests check_ab9b3469abc2_37 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第十条（节选）　业主下落不明、房屋权属不清的，代管人为房屋使用安全责任人；无代管人的，使用人为房屋使用安全责任人。
两处明示条件及对应事项核对
-/
def check_6308d9e71cf0_10 : Rule :=
  ⟨"业主下落不明、房屋权属不清的", "代管人为房屋使用安全责任人", "无代管人的", "使用人为房屋使用安全责任人", .independent⟩
theorem rule_6308d9e71cf0_10 (e : Evidence) :
    ((review check_6308d9e71cf0_10 e).1 = .refer check_6308d9e71cf0_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6308d9e71cf0_10.first = .yes) ∧
    ((review check_6308d9e71cf0_10 e).2 = .refer check_6308d9e71cf0_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6308d9e71cf0_10.second = .yes ∧ additional check_6308d9e71cf0_10 e = .yes) :=
  review_iff check_6308d9e71cf0_10 e
set_option maxRecDepth 4096 in
example : tests check_6308d9e71cf0_10 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
