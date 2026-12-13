import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第三十一条（节选）　经检定，误差在国家规定的允差范围内的，由居民燃气用户支付检定费用；误差超过国家规定的允差范围的，燃气费实行多退少补，由管道燃气经营者支付检定费用，无偿更换合格的燃气计量装置。
两处明示条件及对应事项核对
-/
def check_c0fb7ef6d5ce_31 : Rule :=
  ⟨"经检定，误差在国家规定的允差范围内的", "由居民燃气用户支付检定费用", "误差超过国家规定的允差范围的", "燃气费实行多退少补，由管道燃气经营者支付检定费用，无偿更换合格的燃气计量装置", .independent⟩
theorem rule_c0fb7ef6d5ce_31 (e : Evidence) :
    ((review check_c0fb7ef6d5ce_31 e).1 = .refer check_c0fb7ef6d5ce_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c0fb7ef6d5ce_31.first = .yes) ∧
    ((review check_c0fb7ef6d5ce_31 e).2 = .refer check_c0fb7ef6d5ce_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c0fb7ef6d5ce_31.second = .yes ∧ additional check_c0fb7ef6d5ce_31 e = .yes) :=
  review_iff check_c0fb7ef6d5ce_31 e
set_option maxRecDepth 4096 in
example : tests check_c0fb7ef6d5ce_31 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第十四条（节选）　市城市管理综合执法部门自收到养犬登记材料之日起五个工作日内进行审核，符合养犬条件的，应当予以登记，发放养犬登记证；不符合养犬条件的，不予登记。
两处明示条件及对应事项核对
-/
def check_abde26052107_14 : Rule :=
  ⟨"市城市管理综合执法部门自收到养犬登记材料之日起五个工作日内进行审核，符合养犬条件的", "应当予以登记，发放养犬登记证", "不符合养犬条件的", "不予登记", .independent⟩
theorem rule_abde26052107_14 (e : Evidence) :
    ((review check_abde26052107_14 e).1 = .refer check_abde26052107_14.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_abde26052107_14.first = .yes) ∧
    ((review check_abde26052107_14 e).2 = .refer check_abde26052107_14.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_abde26052107_14.second = .yes ∧ additional check_abde26052107_14 e = .yes) :=
  review_iff check_abde26052107_14 e
set_option maxRecDepth 4096 in
example : tests check_abde26052107_14 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第三十二条（节选）　养犬人领回犬只的，应当依法承担犬只收容期间发生的饲养等相应费用；养犬人收到通知逾期不领回或者在十个工作日内无法通知养犬人的，按照无主犬处理。
两处明示条件及对应事项核对
-/
def check_abde26052107_32 : Rule :=
  ⟨"养犬人领回犬只的", "应当依法承担犬只收容期间发生的饲养等相应费用", "养犬人收到通知逾期不领回或者在十个工作日内无法通知养犬人的", "按照无主犬处理", .independent⟩
theorem rule_abde26052107_32 (e : Evidence) :
    ((review check_abde26052107_32 e).1 = .refer check_abde26052107_32.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_abde26052107_32.first = .yes) ∧
    ((review check_abde26052107_32 e).2 = .refer check_abde26052107_32.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_abde26052107_32.second = .yes ∧ additional check_abde26052107_32 e = .yes) :=
  review_iff check_abde26052107_32 e
set_option maxRecDepth 4096 in
example : tests check_abde26052107_32 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
