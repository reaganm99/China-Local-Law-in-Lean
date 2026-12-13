import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第四十八条（节选）　各级行政执法机关依法规范、细化量化行政执法自由裁量基准，杜绝执法随意性，不得妨碍企业正常的生产经营活动，提高行政执法规范性和公信力。
单项禁止记录核对
-/
def check_b0874dab98fa_48 : Rule :=
  ⟨"各级行政执法机关依法规范、细化量化行政执法自由裁量基准，杜绝执法随意性，", ["不得妨碍企业正常的生产经营活动，提高行政执法规范性和公信力"]⟩
theorem rule_b0874dab98fa_48 (e : Evidence) :
    (review check_b0874dab98fa_48 e = .noneOccurred ↔
      check_b0874dab98fa_48.prohibitions ≠ [] ∧ e.scope check_b0874dab98fa_48.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b0874dab98fa_48.prohibitions, e.occurred s = .no) ∧
    (review check_b0874dab98fa_48 e = .prohibitedSeen ↔
      check_b0874dab98fa_48.prohibitions ≠ [] ∧ e.scope check_b0874dab98fa_48.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b0874dab98fa_48.prohibitions, e.occurred s = .yes) :=
  outcomes check_b0874dab98fa_48 e
example : tests check_b0874dab98fa_48 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第九条（节选）　中小企业的合法权益受法律保护，任何组织或者个人不得侵犯。
单项禁止记录核对
-/
def check_a8c0584e3717_9 : Rule :=
  ⟨"中小企业的合法权益受法律保护，任何组织或者个人", ["不得侵犯"]⟩
theorem rule_a8c0584e3717_9 (e : Evidence) :
    (review check_a8c0584e3717_9 e = .noneOccurred ↔
      check_a8c0584e3717_9.prohibitions ≠ [] ∧ e.scope check_a8c0584e3717_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a8c0584e3717_9.prohibitions, e.occurred s = .no) ∧
    (review check_a8c0584e3717_9 e = .prohibitedSeen ↔
      check_a8c0584e3717_9.prohibitions ≠ [] ∧ e.scope check_a8c0584e3717_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a8c0584e3717_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_a8c0584e3717_9 e
example : tests check_a8c0584e3717_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第二十八条（节选）　县级以上人民政府农业机械管理部门的安全监督管理机构除按照国家有关规定收取农业机械监理费外，不得增加收费项目，提高收费标准。
单项禁止记录核对
-/
def check_1da674b2f354_28 : Rule :=
  ⟨"县级以上人民政府农业机械管理部门的安全监督管理机构除按照国家有关规定收取农业机械监理费外，", ["不得增加收费项目，提高收费标准"]⟩
theorem rule_1da674b2f354_28 (e : Evidence) :
    (review check_1da674b2f354_28 e = .noneOccurred ↔
      check_1da674b2f354_28.prohibitions ≠ [] ∧ e.scope check_1da674b2f354_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1da674b2f354_28.prohibitions, e.occurred s = .no) ∧
    (review check_1da674b2f354_28 e = .prohibitedSeen ↔
      check_1da674b2f354_28.prohibitions ≠ [] ∧ e.scope check_1da674b2f354_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1da674b2f354_28.prohibitions, e.occurred s = .yes) :=
  outcomes check_1da674b2f354_28 e
example : tests check_1da674b2f354_28 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第四十三条（节选）　非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点不得组织、举行宗教活动，不得接受宗教性的捐赠。
并列禁止记录核对
-/
def check_f3c20823b84a_43 : Rule :=
  ⟨"非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点", ["不得组织、举行宗教活动", "不得接受宗教性的捐赠"]⟩
theorem rule_f3c20823b84a_43 (e : Evidence) :
    (review check_f3c20823b84a_43 e = .noneOccurred ↔
      check_f3c20823b84a_43.prohibitions ≠ [] ∧ e.scope check_f3c20823b84a_43.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f3c20823b84a_43.prohibitions, e.occurred s = .no) ∧
    (review check_f3c20823b84a_43 e = .prohibitedSeen ↔
      check_f3c20823b84a_43.prohibitions ≠ [] ∧ e.scope check_f3c20823b84a_43.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f3c20823b84a_43.prohibitions, e.occurred s = .yes) :=
  outcomes check_f3c20823b84a_43 e
example : tests check_f3c20823b84a_43 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第十五条（节选）　承包期内，发包方不得调整承包地。
单项禁止记录核对
-/
def check_3f743455ffc4_15 : Rule :=
  ⟨"承包期内，发包方", ["不得调整承包地"]⟩
theorem rule_3f743455ffc4_15 (e : Evidence) :
    (review check_3f743455ffc4_15 e = .noneOccurred ↔
      check_3f743455ffc4_15.prohibitions ≠ [] ∧ e.scope check_3f743455ffc4_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3f743455ffc4_15.prohibitions, e.occurred s = .no) ∧
    (review check_3f743455ffc4_15 e = .prohibitedSeen ↔
      check_3f743455ffc4_15.prohibitions ≠ [] ∧ e.scope check_3f743455ffc4_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3f743455ffc4_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_3f743455ffc4_15 e
example : tests check_3f743455ffc4_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第六条（节选）　经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序不得修改。
单项禁止记录核对
-/
def check_06da40a84176_6 : Rule :=
  ⟨"经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序", ["不得修改"]⟩
theorem rule_06da40a84176_6 (e : Evidence) :
    (review check_06da40a84176_6 e = .noneOccurred ↔
      check_06da40a84176_6.prohibitions ≠ [] ∧ e.scope check_06da40a84176_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_06da40a84176_6.prohibitions, e.occurred s = .no) ∧
    (review check_06da40a84176_6 e = .prohibitedSeen ↔
      check_06da40a84176_6.prohibitions ≠ [] ∧ e.scope check_06da40a84176_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_06da40a84176_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_06da40a84176_6 e
example : tests check_06da40a84176_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第十六条（节选）　学校在录取学生时，除国家规定的特殊专业外，不得以性别为由拒绝录取女性，不得提高女性的录取标准，不得限定女性录取比例。
并列禁止记录核对
-/
def check_dfad5a081c20_16 : Rule :=
  ⟨"学校在录取学生时，除国家规定的特殊专业外，", ["不得以性别为由拒绝录取女性", "不得提高女性的录取标准", "不得限定女性录取比例"]⟩
theorem rule_dfad5a081c20_16 (e : Evidence) :
    (review check_dfad5a081c20_16 e = .noneOccurred ↔
      check_dfad5a081c20_16.prohibitions ≠ [] ∧ e.scope check_dfad5a081c20_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dfad5a081c20_16.prohibitions, e.occurred s = .no) ∧
    (review check_dfad5a081c20_16 e = .prohibitedSeen ↔
      check_dfad5a081c20_16.prohibitions ≠ [] ∧ e.scope check_dfad5a081c20_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dfad5a081c20_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_dfad5a081c20_16 e
example : tests check_dfad5a081c20_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第二条（节选）　工会的合法权益受法律保护，任何组织和个人不得侵犯。
单项禁止记录核对
-/
def check_caa763980188_2 : Rule :=
  ⟨"工会的合法权益受法律保护，任何组织和个人", ["不得侵犯"]⟩
theorem rule_caa763980188_2 (e : Evidence) :
    (review check_caa763980188_2 e = .noneOccurred ↔
      check_caa763980188_2.prohibitions ≠ [] ∧ e.scope check_caa763980188_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_caa763980188_2.prohibitions, e.occurred s = .no) ∧
    (review check_caa763980188_2 e = .prohibitedSeen ↔
      check_caa763980188_2.prohibitions ≠ [] ∧ e.scope check_caa763980188_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_caa763980188_2.prohibitions, e.occurred s = .yes) :=
  outcomes check_caa763980188_2 e
example : tests check_caa763980188_2 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第五条（节选）　归侨、侨眷享有宪法和法律规定的公民权利，并履行宪法、法律规定的公民义务，任何组织和个人不得歧视。
单项禁止记录核对
-/
def check_34be0b939556_5 : Rule :=
  ⟨"归侨、侨眷享有宪法和法律规定的公民权利，并履行宪法、法律规定的公民义务，任何组织和个人", ["不得歧视"]⟩
theorem rule_34be0b939556_5 (e : Evidence) :
    (review check_34be0b939556_5 e = .noneOccurred ↔
      check_34be0b939556_5.prohibitions ≠ [] ∧ e.scope check_34be0b939556_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_34be0b939556_5.prohibitions, e.occurred s = .no) ∧
    (review check_34be0b939556_5 e = .prohibitedSeen ↔
      check_34be0b939556_5.prohibitions ≠ [] ∧ e.scope check_34be0b939556_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_34be0b939556_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_34be0b939556_5 e
example : tests check_34be0b939556_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第十一条（节选）　归侨、侨眷有使用侨汇的自由，任何单位和个人不得干涉。
单项禁止记录核对
-/
def check_34be0b939556_11 : Rule :=
  ⟨"归侨、侨眷有使用侨汇的自由，任何单位和个人", ["不得干涉"]⟩
theorem rule_34be0b939556_11 (e : Evidence) :
    (review check_34be0b939556_11 e = .noneOccurred ↔
      check_34be0b939556_11.prohibitions ≠ [] ∧ e.scope check_34be0b939556_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_34be0b939556_11.prohibitions, e.occurred s = .no) ∧
    (review check_34be0b939556_11 e = .prohibitedSeen ↔
      check_34be0b939556_11.prohibitions ≠ [] ∧ e.scope check_34be0b939556_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_34be0b939556_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_34be0b939556_11 e
example : tests check_34be0b939556_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第十八条（节选）　归侨、侨眷与境外亲友的往来和通信受法律保护，任何组织和个人不得非法限制、干涉，不得非法扣压、开拆、隐匿、毁弃、盗窃归侨、侨眷的邮件。
并列禁止记录核对
-/
def check_34be0b939556_18 : Rule :=
  ⟨"归侨、侨眷与境外亲友的往来和通信受法律保护，任何组织和个人", ["不得非法限制、干涉", "不得非法扣压、开拆、隐匿、毁弃、盗窃归侨、侨眷的邮件"]⟩
theorem rule_34be0b939556_18 (e : Evidence) :
    (review check_34be0b939556_18 e = .noneOccurred ↔
      check_34be0b939556_18.prohibitions ≠ [] ∧ e.scope check_34be0b939556_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_34be0b939556_18.prohibitions, e.occurred s = .no) ∧
    (review check_34be0b939556_18 e = .prohibitedSeen ↔
      check_34be0b939556_18.prohibitions ≠ [] ∧ e.scope check_34be0b939556_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_34be0b939556_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_34be0b939556_18 e
example : tests check_34be0b939556_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第四十五条（节选）　内容涉及国家疆域、外交、民族关系的石刻文物，不得拓印出售或者翻刻。
单项禁止记录核对
-/
def check_b050fcd417b2_45 : Rule :=
  ⟨"内容涉及国家疆域、外交、民族关系的石刻文物，", ["不得拓印出售或者翻刻"]⟩
theorem rule_b050fcd417b2_45 (e : Evidence) :
    (review check_b050fcd417b2_45 e = .noneOccurred ↔
      check_b050fcd417b2_45.prohibitions ≠ [] ∧ e.scope check_b050fcd417b2_45.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b050fcd417b2_45.prohibitions, e.occurred s = .no) ∧
    (review check_b050fcd417b2_45 e = .prohibitedSeen ↔
      check_b050fcd417b2_45.prohibitions ≠ [] ∧ e.scope check_b050fcd417b2_45.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b050fcd417b2_45.prohibitions, e.occurred s = .yes) :=
  outcomes check_b050fcd417b2_45 e
example : tests check_b050fcd417b2_45 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第三十九条（节选）　自卸货运机动车车厢内禁止载人。
单项禁止记录核对
-/
def check_066e86fbdc3a_39 : Rule :=
  ⟨"自卸货运机动车车厢内", ["禁止载人"]⟩
theorem rule_066e86fbdc3a_39 (e : Evidence) :
    (review check_066e86fbdc3a_39 e = .noneOccurred ↔
      check_066e86fbdc3a_39.prohibitions ≠ [] ∧ e.scope check_066e86fbdc3a_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_066e86fbdc3a_39.prohibitions, e.occurred s = .no) ∧
    (review check_066e86fbdc3a_39 e = .prohibitedSeen ↔
      check_066e86fbdc3a_39.prohibitions ≠ [] ∧ e.scope check_066e86fbdc3a_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_066e86fbdc3a_39.prohibitions, e.occurred s = .yes) :=
  outcomes check_066e86fbdc3a_39 e
example : tests check_066e86fbdc3a_39 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第二十九条（节选）　电梯制造、维护保养单位不得通过更改软件程序、设定密码等方式设置技术障碍，影响电梯正常运行。
单项禁止记录核对
-/
def check_f59bb485620d_29 : Rule :=
  ⟨"电梯制造、维护保养单位", ["不得通过更改软件程序、设定密码等方式设置技术障碍，影响电梯正常运行"]⟩
theorem rule_f59bb485620d_29 (e : Evidence) :
    (review check_f59bb485620d_29 e = .noneOccurred ↔
      check_f59bb485620d_29.prohibitions ≠ [] ∧ e.scope check_f59bb485620d_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f59bb485620d_29.prohibitions, e.occurred s = .no) ∧
    (review check_f59bb485620d_29 e = .prohibitedSeen ↔
      check_f59bb485620d_29.prohibitions ≠ [] ∧ e.scope check_f59bb485620d_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f59bb485620d_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_f59bb485620d_29 e
example : tests check_f59bb485620d_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第六条（节选）　老年人的合法权益受法律保护，任何组织或者个人不得侵犯。
单项禁止记录核对
-/
def check_c62b7ada4f1a_6 : Rule :=
  ⟨"老年人的合法权益受法律保护，任何组织或者个人", ["不得侵犯"]⟩
theorem rule_c62b7ada4f1a_6 (e : Evidence) :
    (review check_c62b7ada4f1a_6 e = .noneOccurred ↔
      check_c62b7ada4f1a_6.prohibitions ≠ [] ∧ e.scope check_c62b7ada4f1a_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c62b7ada4f1a_6.prohibitions, e.occurred s = .no) ∧
    (review check_c62b7ada4f1a_6 e = .prohibitedSeen ↔
      check_c62b7ada4f1a_6.prohibitions ≠ [] ∧ e.scope check_c62b7ada4f1a_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c62b7ada4f1a_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_c62b7ada4f1a_6 e
example : tests check_c62b7ada4f1a_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第十九条（节选）　实施行政许可和对行政许可事项进行监督检查，不得收取任何费用。
单项禁止记录核对
-/
def check_3b67ee5ada2f_19 : Rule :=
  ⟨"实施行政许可和对行政许可事项进行监督检查，", ["不得收取任何费用"]⟩
theorem rule_3b67ee5ada2f_19 (e : Evidence) :
    (review check_3b67ee5ada2f_19 e = .noneOccurred ↔
      check_3b67ee5ada2f_19.prohibitions ≠ [] ∧ e.scope check_3b67ee5ada2f_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3b67ee5ada2f_19.prohibitions, e.occurred s = .no) ∧
    (review check_3b67ee5ada2f_19 e = .prohibitedSeen ↔
      check_3b67ee5ada2f_19.prohibitions ≠ [] ∧ e.scope check_3b67ee5ada2f_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3b67ee5ada2f_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_3b67ee5ada2f_19 e
example : tests check_3b67ee5ada2f_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
