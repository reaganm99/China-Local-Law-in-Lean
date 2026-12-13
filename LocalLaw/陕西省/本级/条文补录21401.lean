import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第十五条（节选）　接受师范教育的学生免交学费，享受专业奖学金。
特定人享有权益或待遇的条件
-/
def check_e0bc554e1d1d_15 : Rule :=
  ⟨"接受师范教育的学生免交学费，", "本分句依上下文确定的适用主体", "", "专业奖学金", .right⟩
theorem rule_e0bc554e1d1d_15 (e : Evidence) :
    review check_e0bc554e1d1d_15 e = outcome check_e0bc554e1d1d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0bc554e1d1d_15.context = .yes ∧ e.party check_e0bc554e1d1d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0bc554e1d1d_15.action = .yes ∧ qualification check_e0bc554e1d1d_15 e = .yes :=
  review_iff check_e0bc554e1d1d_15 e
example : tests check_e0bc554e1d1d_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第二十七条（节选）　从事残疾人教育的教师，享受国家规定的残疾人教育津贴及其他待遇。
特定人享有权益或待遇的条件
-/
def check_e0bc554e1d1d_27 : Rule :=
  ⟨"从事残疾人教育的教师，", "本分句依上下文确定的适用主体", "", "国家规定的残疾人教育津贴及其他待遇", .right⟩
theorem rule_e0bc554e1d1d_27 (e : Evidence) :
    review check_e0bc554e1d1d_27 e = outcome check_e0bc554e1d1d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0bc554e1d1d_27.context = .yes ∧ e.party check_e0bc554e1d1d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0bc554e1d1d_27.action = .yes ∧ qualification check_e0bc554e1d1d_27 e = .yes :=
  review_iff check_e0bc554e1d1d_27 e
example : tests check_e0bc554e1d1d_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第三十一条（节选）　连续从事教育教学工作满三十年的中小学教师，退休后享受退休荣誉金。
特定人享有权益或待遇的条件
-/
def check_e0bc554e1d1d_31 : Rule :=
  ⟨"连续从事教育教学工作满三十年的中小学教师，退休后", "本分句依上下文确定的适用主体", "", "退休荣誉金", .right⟩
theorem rule_e0bc554e1d1d_31 (e : Evidence) :
    review check_e0bc554e1d1d_31 e = outcome check_e0bc554e1d1d_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0bc554e1d1d_31.context = .yes ∧ e.party check_e0bc554e1d1d_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0bc554e1d1d_31.action = .yes ∧ qualification check_e0bc554e1d1d_31 e = .yes :=
  review_iff check_e0bc554e1d1d_31 e
example : tests check_e0bc554e1d1d_31 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第二十四条（节选）　民办高等学校享受国家和本省规定的高等学校后勤社会化改革等方面的政策优惠。
特定人享有权益或待遇的条件
-/
def check_87562f6119c7_24 : Rule :=
  ⟨"本条适用范围与共同条件", "民办高等学校", "", "国家和本省规定的高等学校后勤社会化改革等方面的政策优惠", .right⟩
theorem rule_87562f6119c7_24 (e : Evidence) :
    review check_87562f6119c7_24 e = outcome check_87562f6119c7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_87562f6119c7_24.context = .yes ∧ e.party check_87562f6119c7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87562f6119c7_24.action = .yes ∧ qualification check_87562f6119c7_24 e = .yes :=
  review_iff check_87562f6119c7_24 e
example : tests check_87562f6119c7_24 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第四十五条（节选）　建筑节能和绿色建筑项目依法享受税收优惠。
特定人享有权益或待遇的条件
-/
def check_60dc079f50f2_45 : Rule :=
  ⟨"建筑节能和绿色建筑项目依法", "本分句依上下文确定的适用主体", "", "税收优惠", .right⟩
theorem rule_60dc079f50f2_45 (e : Evidence) :
    review check_60dc079f50f2_45 e = outcome check_60dc079f50f2_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_60dc079f50f2_45.context = .yes ∧ e.party check_60dc079f50f2_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60dc079f50f2_45.action = .yes ∧ qualification check_60dc079f50f2_45 e = .yes :=
  review_iff check_60dc079f50f2_45 e
example : tests check_60dc079f50f2_45 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第十四条（节选）　消费者享有获得消费知识、消费者权利、经营者义务以及消费争议处理方式等相关信息的权利。
特定人享有权益或待遇的条件
-/
def check_79513a30ca8f_14 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "获得消费知识、消费者权利、经营者义务以及消费争议处理方式等相关信息的权利", .right⟩
theorem rule_79513a30ca8f_14 (e : Evidence) :
    review check_79513a30ca8f_14 e = outcome check_79513a30ca8f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_79513a30ca8f_14.context = .yes ∧ e.party check_79513a30ca8f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79513a30ca8f_14.action = .yes ∧ qualification check_79513a30ca8f_14 e = .yes :=
  review_iff check_79513a30ca8f_14 e
example : tests check_79513a30ca8f_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第二十八条（节选）　辅警依法加入所在单位工会组织，参加工会活动并享受会员福利。
特定人享有权益或待遇的条件
-/
def check_e4fbd3fe73ca_28 : Rule :=
  ⟨"辅警依法加入所在单位工会组织，参加工会活动并", "本分句依上下文确定的适用主体", "", "会员福利", .right⟩
theorem rule_e4fbd3fe73ca_28 (e : Evidence) :
    review check_e4fbd3fe73ca_28 e = outcome check_e4fbd3fe73ca_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4fbd3fe73ca_28.context = .yes ∧ e.party check_e4fbd3fe73ca_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4fbd3fe73ca_28.action = .yes ∧ qualification check_e4fbd3fe73ca_28 e = .yes :=
  review_iff check_e4fbd3fe73ca_28 e
example : tests check_e4fbd3fe73ca_28 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第二十条（节选）　各行政管理部门设置、授权或者确认的质量检验机构以及从事质量检验的社会中介机构，依法享有平等的法律地位。
特定人享有权益或待遇的条件
-/
def check_de5a51cdc7f9_20 : Rule :=
  ⟨"各行政管理部门设置、授权或者确认的质量检验机构以及从事质量检验的社会中介机构，依法", "本分句依上下文确定的适用主体", "", "平等的法律地位", .right⟩
theorem rule_de5a51cdc7f9_20 (e : Evidence) :
    review check_de5a51cdc7f9_20 e = outcome check_de5a51cdc7f9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_de5a51cdc7f9_20.context = .yes ∧ e.party check_de5a51cdc7f9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de5a51cdc7f9_20.action = .yes ∧ qualification check_de5a51cdc7f9_20 e = .yes :=
  review_iff check_de5a51cdc7f9_20 e
example : tests check_de5a51cdc7f9_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
