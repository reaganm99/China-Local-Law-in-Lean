import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第十一条（节选）　履行出资人职责的机构代表本级人民政府对国家出资企业依法享有资产收益、参与重大决策和选择管理者等出资人权利。
特定人享有权益或待遇的条件
-/
def check_f2e590ff8ada_11 : Rule :=
  ⟨"履行出资人职责的机构代表本级人民政府对国家出资企业依法", "本分句依上下文确定的适用主体", "", "资产收益、参与重大决策和选择管理者等出资人权利", .right⟩
theorem rule_f2e590ff8ada_11 (e : Evidence) :
    review check_f2e590ff8ada_11 e = outcome check_f2e590ff8ada_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2e590ff8ada_11.context = .yes ∧ e.party check_f2e590ff8ada_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2e590ff8ada_11.action = .yes ∧ qualification check_f2e590ff8ada_11 e = .yes :=
  review_iff check_f2e590ff8ada_11 e
example : tests check_f2e590ff8ada_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文节选
第十六条（节选）　在自治区行政区域内举办经营性体育竞赛、表演活动，经营者对注册登记的名称、徽记、旗帜以及吉祥物等标志享有专用权；
特定人享有权益或待遇的条件
-/
def check_89fee36667d9_16 : Rule :=
  ⟨"在自治区行政区域内举办经营性体育竞赛、表演活动", "经营者对注册登记的名称、徽记、旗帜以及吉祥物等标志", "", "专用权", .right⟩
theorem rule_89fee36667d9_16 (e : Evidence) :
    review check_89fee36667d9_16 e = outcome check_89fee36667d9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_89fee36667d9_16.context = .yes ∧ e.party check_89fee36667d9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89fee36667d9_16.action = .yes ∧ qualification check_89fee36667d9_16 e = .yes :=
  review_iff check_89fee36667d9_16 e
example : tests check_89fee36667d9_16 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第二十九条（节选）　辅警依法参加所在单位的工会组织，享有相应权利，履行相应义务。
特定人享有权益或待遇的条件
-/
def check_44d81e1be872_29 : Rule :=
  ⟨"辅警依法参加所在单位的工会组织，", "本分句依上下文确定的适用主体", "", "相应权利", .right⟩
theorem rule_44d81e1be872_29 (e : Evidence) :
    review check_44d81e1be872_29 e = outcome check_44d81e1be872_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_44d81e1be872_29.context = .yes ∧ e.party check_44d81e1be872_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44d81e1be872_29.action = .yes ∧ qualification check_44d81e1be872_29 e = .yes :=
  review_iff check_44d81e1be872_29 e
example : tests check_44d81e1be872_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第七条（节选）　农牧户内家庭成员依法平等享有承包土地的各项权益。
特定人享有权益或待遇的条件
-/
def check_b4e427d19eb2_7 : Rule :=
  ⟨"农牧户内家庭成员依法平等", "本分句依上下文确定的适用主体", "", "承包土地的各项权益", .right⟩
theorem rule_b4e427d19eb2_7 (e : Evidence) :
    review check_b4e427d19eb2_7 e = outcome check_b4e427d19eb2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4e427d19eb2_7.context = .yes ∧ e.party check_b4e427d19eb2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4e427d19eb2_7.action = .yes ∧ qualification check_b4e427d19eb2_7 e = .yes :=
  review_iff check_b4e427d19eb2_7 e
example : tests check_b4e427d19eb2_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第三十二条（节选）　安排残疾人就业达到、超过规定比例或者集中安排残疾人就业的用人单位和从事个体经营的残疾人，依法享受税收优惠和相关扶持。
特定人享有权益或待遇的条件
-/
def check_19b0aed66228_32 : Rule :=
  ⟨"安排残疾人就业达到、超过规定比例或者集中安排残疾人就业的用人单位和从事个体经营的残疾人，依法", "本分句依上下文确定的适用主体", "", "税收优惠和相关扶持", .right⟩
theorem rule_19b0aed66228_32 (e : Evidence) :
    review check_19b0aed66228_32 e = outcome check_19b0aed66228_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_19b0aed66228_32.context = .yes ∧ e.party check_19b0aed66228_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19b0aed66228_32.action = .yes ∧ qualification check_19b0aed66228_32 e = .yes :=
  review_iff check_19b0aed66228_32 e
example : tests check_19b0aed66228_32 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第八十四条（节选）　民办学校享受国家规定的税收优惠政策；
特定人享有权益或待遇的条件
-/
def check_b3f9693070ff_84 : Rule :=
  ⟨"本条适用范围与共同条件", "民办学校", "", "国家规定的税收优惠政策", .right⟩
theorem rule_b3f9693070ff_84 (e : Evidence) :
    review check_b3f9693070ff_84 e = outcome check_b3f9693070ff_84.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3f9693070ff_84.context = .yes ∧ e.party check_b3f9693070ff_84.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3f9693070ff_84.action = .yes ∧ qualification check_b3f9693070ff_84 e = .yes :=
  review_iff check_b3f9693070ff_84 e
example : tests check_b3f9693070ff_84 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第四十八条（节选）　旗县级以上人民政府自然资源主管部门和其他有关部门及其工作人员对监督管理过程中知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息依法负有保密义务。
特定人义务与承担记录
-/
def check_4b2c6d067d90_48 : Rule :=
  ⟨"旗县级以上人民政府自然资源主管部门和其他有关部门及其工作人员对监督管理过程中知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息依法", "本分句依上下文确定的适用主体", "", "保密义务", .duty⟩
theorem rule_4b2c6d067d90_48 (e : Evidence) :
    review check_4b2c6d067d90_48 e = outcome check_4b2c6d067d90_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b2c6d067d90_48.context = .yes ∧ e.party check_4b2c6d067d90_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b2c6d067d90_48.action = .yes ∧ qualification check_4b2c6d067d90_48 e = .yes :=
  review_iff check_4b2c6d067d90_48 e
example : tests check_4b2c6d067d90_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第二十七条（节选）　红十字会兴办的医疗、康复、养老等与其宗旨相符的公益事业，依法享受税收优惠。
特定人享有权益或待遇的条件
-/
def check_6d56e5c5938b_27 : Rule :=
  ⟨"红十字会兴办的医疗、康复、养老等与其宗旨相符的公益事业，依法", "本分句依上下文确定的适用主体", "", "税收优惠", .right⟩
theorem rule_6d56e5c5938b_27 (e : Evidence) :
    review check_6d56e5c5938b_27 e = outcome check_6d56e5c5938b_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d56e5c5938b_27.context = .yes ∧ e.party check_6d56e5c5938b_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d56e5c5938b_27.action = .yes ∧ qualification check_6d56e5c5938b_27 e = .yes :=
  review_iff check_6d56e5c5938b_27 e
example : tests check_6d56e5c5938b_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
