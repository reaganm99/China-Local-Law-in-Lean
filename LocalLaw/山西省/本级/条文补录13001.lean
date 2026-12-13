import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第四十五条（节选）　代表大会补选全国人民代表大会代表，常务委员会组成人员，省长、副省长，省监察委员会主任，省高级人民法院院长和省人民检察院检察长时，候选人人数可以多于应选人数，也可以与应选人数相等。
同句分段核对可选行为与可选行为
-/
def check_0e2a86c0d302_45 : Rule :=
  ⟨⟨"代表大会补选全国人民代表大会代表，常务委员会组成人员，省长、副省长，省监察委员会主任，省高级人民法院院长和省人民检察院检察长时，候选人人数", .option, "多于应选人数"⟩, ⟨"也", .option, "与应选人数相等"⟩⟩
theorem rule_0e2a86c0d302_45 (a b : Evidence) :
    review check_0e2a86c0d302_45 a b =
      (interpret check_0e2a86c0d302_45.first.mode .yes, interpret check_0e2a86c0d302_45.second.mode .yes) ↔
      (a.applies check_0e2a86c0d302_45.first = .yes ∧ a.occurrence check_0e2a86c0d302_45.first = .yes) ∧
      (b.applies check_0e2a86c0d302_45.second = .yes ∧ b.occurrence check_0e2a86c0d302_45.second = .yes) :=
  review_iff check_0e2a86c0d302_45 a b
example : tests check_0e2a86c0d302_45 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第四十二条（节选）　公路管理机构在查处非法超限行为时，应当将运输车辆、运输企业及从业人员等相关信息抄送同级人民政府所属的治超机构，治超机构应当督促有关部门依法做出处理。
同句分段核对义务与义务
-/
def check_42190a381f1e_42 : Rule :=
  ⟨⟨"公路管理机构在查处非法超限行为时，", .duty, "将运输车辆、运输企业及从业人员等相关信息抄送同级人民政府所属的治超机构"⟩, ⟨"治超机构", .duty, "督促有关部门依法做出处理"⟩⟩
theorem rule_42190a381f1e_42 (a b : Evidence) :
    review check_42190a381f1e_42 a b =
      (interpret check_42190a381f1e_42.first.mode .yes, interpret check_42190a381f1e_42.second.mode .yes) ↔
      (a.applies check_42190a381f1e_42.first = .yes ∧ a.occurrence check_42190a381f1e_42.first = .yes) ∧
      (b.applies check_42190a381f1e_42.second = .yes ∧ b.occurrence check_42190a381f1e_42.second = .yes) :=
  review_iff check_42190a381f1e_42 a b
example : tests check_42190a381f1e_42 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第十二条（节选）　实行差额选举，主任、副主任的候选人数可以比应选人数多1人，委员的候选人数可以比应选人数多1至2人。
同句分段核对可选行为与可选行为
-/
def check_01a905e14c02_12 : Rule :=
  ⟨⟨"实行差额选举，主任、副主任的候选人数", .option, "比应选人数多1人"⟩, ⟨"委员的候选人数", .option, "比应选人数多1至2人"⟩⟩
theorem rule_01a905e14c02_12 (a b : Evidence) :
    review check_01a905e14c02_12 a b =
      (interpret check_01a905e14c02_12.first.mode .yes, interpret check_01a905e14c02_12.second.mode .yes) ↔
      (a.applies check_01a905e14c02_12.first = .yes ∧ a.occurrence check_01a905e14c02_12.first = .yes) ∧
      (b.applies check_01a905e14c02_12.second = .yes ∧ b.occurrence check_01a905e14c02_12.second = .yes) :=
  review_iff check_01a905e14c02_12 a b
example : tests check_01a905e14c02_12 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第二十一条（节选）　任何单位和个人不得非法引水、截水、凿井，不得破坏、损毁旱灾预防和抗旱减灾设施、设备。
同句分段核对禁止与禁止
-/
def check_8f1c61244536_21 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "非法引水、截水、凿井"⟩, ⟨"", .ban, "破坏、损毁旱灾预防和抗旱减灾设施、设备"⟩⟩
theorem rule_8f1c61244536_21 (a b : Evidence) :
    review check_8f1c61244536_21 a b =
      (interpret check_8f1c61244536_21.first.mode .yes, interpret check_8f1c61244536_21.second.mode .yes) ↔
      (a.applies check_8f1c61244536_21.first = .yes ∧ a.occurrence check_8f1c61244536_21.first = .yes) ∧
      (b.applies check_8f1c61244536_21.second = .yes ∧ b.occurrence check_8f1c61244536_21.second = .yes) :=
  review_iff check_8f1c61244536_21 a b
example : tests check_8f1c61244536_21 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第四十三条（节选）　依照本省有关规定取得导游证的旅游景区、景点导游人员必须在旅游景区、景点的导游服务单位从业，从事景区、景点导游活动必须由所在单位委派。
同句分段核对义务与义务
-/
def check_d1eefdaebe9d_43 : Rule :=
  ⟨⟨"依照本省有关规定取得导游证的旅游景区、景点导游人员", .duty, "在旅游景区、景点的导游服务单位从业"⟩, ⟨"从事景区、景点导游活动", .duty, "由所在单位委派"⟩⟩
theorem rule_d1eefdaebe9d_43 (a b : Evidence) :
    review check_d1eefdaebe9d_43 a b =
      (interpret check_d1eefdaebe9d_43.first.mode .yes, interpret check_d1eefdaebe9d_43.second.mode .yes) ↔
      (a.applies check_d1eefdaebe9d_43.first = .yes ∧ a.occurrence check_d1eefdaebe9d_43.first = .yes) ∧
      (b.applies check_d1eefdaebe9d_43.second = .yes ∧ b.occurrence check_d1eefdaebe9d_43.second = .yes) :=
  review_iff check_d1eefdaebe9d_43 a b
example : tests check_d1eefdaebe9d_43 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第十三条（节选）　学校、幼儿园的教职员工不得体罚、侮辱、恐吓未成年人，不得因家庭、身体、心理、学习能力、个人好恶等情况歧视未成年人。
同句分段核对禁止与禁止
-/
def check_cb49d8ffcad8_13 : Rule :=
  ⟨⟨"学校、幼儿园的教职员工", .ban, "体罚、侮辱、恐吓未成年人"⟩, ⟨"", .ban, "因家庭、身体、心理、学习能力、个人好恶等情况歧视未成年人"⟩⟩
theorem rule_cb49d8ffcad8_13 (a b : Evidence) :
    review check_cb49d8ffcad8_13 a b =
      (interpret check_cb49d8ffcad8_13.first.mode .yes, interpret check_cb49d8ffcad8_13.second.mode .yes) ↔
      (a.applies check_cb49d8ffcad8_13.first = .yes ∧ a.occurrence check_cb49d8ffcad8_13.first = .yes) ∧
      (b.applies check_cb49d8ffcad8_13.second = .yes ∧ b.occurrence check_cb49d8ffcad8_13.second = .yes) :=
  review_iff check_cb49d8ffcad8_13 a b
example : tests check_cb49d8ffcad8_13 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
