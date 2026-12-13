import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第二十五条（节选）　梅里斯达斡尔族区在地方税收上享有国家对少数民族地区的优惠政策。
特定人享有权益或待遇的条件
-/
def check_9ebc8a4e6165_25 : Rule :=
  ⟨"梅里斯达斡尔族区在地方税收上", "本分句依上下文确定的适用主体", "", "国家对少数民族地区的优惠政策", .right⟩
theorem rule_9ebc8a4e6165_25 (e : Evidence) :
    review check_9ebc8a4e6165_25 e = outcome check_9ebc8a4e6165_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ebc8a4e6165_25.context = .yes ∧ e.party check_9ebc8a4e6165_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ebc8a4e6165_25.action = .yes ∧ qualification check_9ebc8a4e6165_25 e = .yes :=
  review_iff check_9ebc8a4e6165_25 e
example : tests check_9ebc8a4e6165_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第二十九条（节选）　在梅里斯达斡尔族区机关、企业、事业单位工作的职工（含离退休职工）享受少数民族地区补贴，标准为基本工资额的百分之十。
特定人享有权益或待遇的条件
-/
def check_9ebc8a4e6165_29 : Rule :=
  ⟨"在梅里斯达斡尔族区机关、企业、事业单位工作的职工（含离退休职工）", "本分句依上下文确定的适用主体", "", "少数民族地区补贴，标准为基本工资额的百分之十", .right⟩
theorem rule_9ebc8a4e6165_29 (e : Evidence) :
    review check_9ebc8a4e6165_29 e = outcome check_9ebc8a4e6165_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ebc8a4e6165_29.context = .yes ∧ e.party check_9ebc8a4e6165_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ebc8a4e6165_29.action = .yes ∧ qualification check_9ebc8a4e6165_29 e = .yes :=
  review_iff check_9ebc8a4e6165_29 e
example : tests check_9ebc8a4e6165_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第三十六条（节选）　盲人、重度肢体残疾人持有效证件免费乘坐市内公共汽车、电车以及渡船等公共交通工具，其他残疾人持有效证件享受半价优惠。
特定人享有权益或待遇的条件
-/
def check_c2108b97db0c_36 : Rule :=
  ⟨"盲人、重度肢体残疾人持有效证件免费乘坐市内公共汽车、电车以及渡船等公共交通工具，其他残疾人持有效证件", "本分句依上下文确定的适用主体", "", "半价优惠", .right⟩
theorem rule_c2108b97db0c_36 (e : Evidence) :
    review check_c2108b97db0c_36 e = outcome check_c2108b97db0c_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2108b97db0c_36.context = .yes ∧ e.party check_c2108b97db0c_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2108b97db0c_36.action = .yes ∧ qualification check_c2108b97db0c_36 e = .yes :=
  review_iff check_c2108b97db0c_36 e
example : tests check_c2108b97db0c_36 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
