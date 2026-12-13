import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第四十六条（节选）　农民专业合作社享受国家和省有关扶持中小企业、民营经济发展的优惠政策。
特定人享有权益或待遇的条件
-/
def check_902dd3cdc014_46 : Rule :=
  ⟨"农民专业合作社", "本分句依上下文确定的适用主体", "", "国家和省有关扶持中小企业、民营经济发展的优惠政策", .right⟩
theorem rule_902dd3cdc014_46 (e : Evidence) :
    review check_902dd3cdc014_46 e = outcome check_902dd3cdc014_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_902dd3cdc014_46.context = .yes ∧ e.party check_902dd3cdc014_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_902dd3cdc014_46.action = .yes ∧ qualification check_902dd3cdc014_46 e = .yes :=
  review_iff check_902dd3cdc014_46 e
example : tests check_902dd3cdc014_46 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第六条（节选）　国有林场对其经营管理的森林资源资产，享有占有、使用和依法处分的权利，并负有保值、增值的责任。
特定人享有权益或待遇的条件
-/
def check_da28f18c756f_6 : Rule :=
  ⟨"国有林场对其经营管理的森林资源资产，", "本分句依上下文确定的适用主体", "", "占有、使用和依法处分的权利", .right⟩
theorem rule_da28f18c756f_6 (e : Evidence) :
    review check_da28f18c756f_6 e = outcome check_da28f18c756f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_da28f18c756f_6.context = .yes ∧ e.party check_da28f18c756f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da28f18c756f_6.action = .yes ∧ qualification check_da28f18c756f_6 e = .yes :=
  review_iff check_da28f18c756f_6 e
example : tests check_da28f18c756f_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第二十六条（节选）　经认定的高新技术成果转化项目，享受国家和省有关促进高新技术发展、技术成果转化的优惠政策。
特定人享有权益或待遇的条件
-/
def check_65ecae6791f3_26 : Rule :=
  ⟨"经认定的高新技术成果转化项目，", "本分句依上下文确定的适用主体", "", "国家和省有关促进高新技术发展、技术成果转化的优惠政策", .right⟩
theorem rule_65ecae6791f3_26 (e : Evidence) :
    review check_65ecae6791f3_26 e = outcome check_65ecae6791f3_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_65ecae6791f3_26.context = .yes ∧ e.party check_65ecae6791f3_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65ecae6791f3_26.action = .yes ∧ qualification check_65ecae6791f3_26 e = .yes :=
  review_iff check_65ecae6791f3_26 e
example : tests check_65ecae6791f3_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第三十二条（节选）　高新技术企业凭高新技术企业证书享受国家和本省各级人民政府规定的有关优惠政策。
特定人享有权益或待遇的条件
-/
def check_320154dd1bad_32 : Rule :=
  ⟨"高新技术企业凭高新技术企业证书", "本分句依上下文确定的适用主体", "", "国家和本省各级人民政府规定的有关优惠政策", .right⟩
theorem rule_320154dd1bad_32 (e : Evidence) :
    review check_320154dd1bad_32 e = outcome check_320154dd1bad_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_320154dd1bad_32.context = .yes ∧ e.party check_320154dd1bad_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_320154dd1bad_32.action = .yes ∧ qualification check_320154dd1bad_32 e = .yes :=
  review_iff check_320154dd1bad_32 e
example : tests check_320154dd1bad_32 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
