import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第一条（节选）　为了鼓励发明创造，推动专利运用，保护专利权人的合法权益，促进科学技术进步和经济社会发展
立法目的中相邻的多项目标
-/
def check_8db0bf5a8a17_1 : Rule :=
  ⟨["鼓励发明创造", "推动专利运用", "保护专利权人的合法权益", "促进科学技术进步和经济社会发展"], none, none⟩
theorem rule_8db0bf5a8a17_1 (e : Review) :
    linked check_8db0bf5a8a17_1 e = true ↔ e.sameVersion = true ∧ check_8db0bf5a8a17_1.goals ≠ [] ∧
      (∀ g ∈ check_8db0bf5a8a17_1.goals, e.supported g = true) ∧
      (∀ s, check_8db0bf5a8a17_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8db0bf5a8a17_1.background = some s → e.identified s = true) :=
  linked_iff check_8db0bf5a8a17_1 e
set_option maxRecDepth 4096 in
example : tests check_8db0bf5a8a17_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第一条（节选）　为加强产品质量的监督管理，保护用户、消费者的合法权益，维护社会主义市场经济秩序
立法目的中相邻的多项目标
-/
def check_a038fca6cae9_1 : Rule :=
  ⟨["加强产品质量的监督管理", "保护用户、消费者的合法权益", "维护社会主义市场经济秩序"], none, none⟩
theorem rule_a038fca6cae9_1 (e : Review) :
    linked check_a038fca6cae9_1 e = true ↔ e.sameVersion = true ∧ check_a038fca6cae9_1.goals ≠ [] ∧
      (∀ g ∈ check_a038fca6cae9_1.goals, e.supported g = true) ∧
      (∀ s, check_a038fca6cae9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a038fca6cae9_1.background = some s → e.identified s = true) :=
  linked_iff check_a038fca6cae9_1 e
set_option maxRecDepth 4096 in
example : tests check_a038fca6cae9_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第一条（节选）　为了加强对农业机械及其驾驶、操作人员的安全监督管理，预防和减少农业机械事故，保障农业生产和人民生命财产安全
立法目的中相邻的多项目标
-/
def check_20cb3e65ad13_1 : Rule :=
  ⟨["加强对农业机械及其驾驶、操作人员的安全监督管理", "预防和减少农业机械事故", "保障农业生产和人民生命财产安全"], none, none⟩
theorem rule_20cb3e65ad13_1 (e : Review) :
    linked check_20cb3e65ad13_1 e = true ↔ e.sameVersion = true ∧ check_20cb3e65ad13_1.goals ≠ [] ∧
      (∀ g ∈ check_20cb3e65ad13_1.goals, e.supported g = true) ∧
      (∀ s, check_20cb3e65ad13_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_20cb3e65ad13_1.background = some s → e.identified s = true) :=
  linked_iff check_20cb3e65ad13_1 e
set_option maxRecDepth 4096 in
example : tests check_20cb3e65ad13_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第一条（节选）　为了加强对农业机械的管理，维护农业机械所有者、使用者的合法权益，促进农业机械化事业的发展
立法目的中相邻的多项目标
-/
def check_98bcad48424e_1 : Rule :=
  ⟨["加强对农业机械的管理", "维护农业机械所有者、使用者的合法权益", "促进农业机械化事业的发展"], none, none⟩
theorem rule_98bcad48424e_1 (e : Review) :
    linked check_98bcad48424e_1 e = true ↔ e.sameVersion = true ∧ check_98bcad48424e_1.goals ≠ [] ∧
      (∀ g ∈ check_98bcad48424e_1.goals, e.supported g = true) ∧
      (∀ s, check_98bcad48424e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_98bcad48424e_1.background = some s → e.identified s = true) :=
  linked_iff check_98bcad48424e_1 e
set_option maxRecDepth 4096 in
example : tests check_98bcad48424e_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第一条（节选）　为了保护和改善农业生态环境，防治农业环境污染，促进农业生产的可持续发展
立法目的中相邻的多项目标
-/
def check_5daa6db1bd0f_1 : Rule :=
  ⟨["保护和改善农业生态环境", "防治农业环境污染", "促进农业生产的可持续发展"], none, none⟩
theorem rule_5daa6db1bd0f_1 (e : Review) :
    linked check_5daa6db1bd0f_1 e = true ↔ e.sameVersion = true ∧ check_5daa6db1bd0f_1.goals ≠ [] ∧
      (∀ g ∈ check_5daa6db1bd0f_1.goals, e.supported g = true) ∧
      (∀ s, check_5daa6db1bd0f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5daa6db1bd0f_1.background = some s → e.identified s = true) :=
  linked_iff check_5daa6db1bd0f_1 e
set_option maxRecDepth 4096 in
example : tests check_5daa6db1bd0f_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第一条（节选）　为了加强对农药生产、经营、使用和检测的监督管理，保障人畜安全和健康，保护农业生产和生态环境，促进可持续发展
立法目的中相邻的多项目标
-/
def check_7d44156e580f_1 : Rule :=
  ⟨["加强对农药生产、经营、使用和检测的监督管理", "保障人畜安全和健康", "保护农业生产和生态环境", "促进可持续发展"], none, none⟩
theorem rule_7d44156e580f_1 (e : Review) :
    linked check_7d44156e580f_1 e = true ↔ e.sameVersion = true ∧ check_7d44156e580f_1.goals ≠ [] ∧
      (∀ g ∈ check_7d44156e580f_1.goals, e.supported g = true) ∧
      (∀ s, check_7d44156e580f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7d44156e580f_1.background = some s → e.identified s = true) :=
  linked_iff check_7d44156e580f_1 e
set_option maxRecDepth 4096 in
example : tests check_7d44156e580f_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第一条（节选）　为了推进生态文明建设，筑牢国家西南生态安全屏障
立法目的中相邻的多项目标
-/
def check_289c28b8adbc_1 : Rule :=
  ⟨["推进生态文明建设", "筑牢国家西南生态安全屏障"], none, none⟩
theorem rule_289c28b8adbc_1 (e : Review) :
    linked check_289c28b8adbc_1 e = true ↔ e.sameVersion = true ∧ check_289c28b8adbc_1.goals ≠ [] ∧
      (∀ g ∈ check_289c28b8adbc_1.goals, e.supported g = true) ∧
      (∀ s, check_289c28b8adbc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_289c28b8adbc_1.background = some s → e.identified s = true) :=
  linked_iff check_289c28b8adbc_1 e
set_option maxRecDepth 4096 in
example : tests check_289c28b8adbc_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第一条（节选）　预防、控制、扑灭动物疫病，促进养殖业发展，保护人体健康
立法目的中相邻的多项目标
-/
def check_423421a802a5_1 : Rule :=
  ⟨["预防、控制、扑灭动物疫病", "促进养殖业发展", "保护人体健康"], none, none⟩
theorem rule_423421a802a5_1 (e : Review) :
    linked check_423421a802a5_1 e = true ↔ e.sameVersion = true ∧ check_423421a802a5_1.goals ≠ [] ∧
      (∀ g ∈ check_423421a802a5_1.goals, e.supported g = true) ∧
      (∀ s, check_423421a802a5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_423421a802a5_1.background = some s → e.identified s = true) :=
  linked_iff check_423421a802a5_1 e
set_option maxRecDepth 4096 in
example : tests check_423421a802a5_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第一条（节选）　为了保护园艺植物新品种注册登记人的合法权益，鼓励培育、引进和使用园艺植物新品种，促进合作交流和园艺业的发展
立法目的中相邻的多项目标
-/
def check_d5fb545428a6_1 : Rule :=
  ⟨["保护园艺植物新品种注册登记人的合法权益", "鼓励培育、引进和使用园艺植物新品种", "促进合作交流和园艺业的发展"], none, none⟩
theorem rule_d5fb545428a6_1 (e : Review) :
    linked check_d5fb545428a6_1 e = true ↔ e.sameVersion = true ∧ check_d5fb545428a6_1.goals ≠ [] ∧
      (∀ g ∈ check_d5fb545428a6_1.goals, e.supported g = true) ∧
      (∀ s, check_d5fb545428a6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d5fb545428a6_1.background = some s → e.identified s = true) :=
  linked_iff check_d5fb545428a6_1 e
set_option maxRecDepth 4096 in
example : tests check_d5fb545428a6_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第一条（节选）　为加强地热水资源管理，有效保护、合理开发利用地热水资源
立法目的中相邻的多项目标
-/
def check_edc736bcaab6_1 : Rule :=
  ⟨["加强地热水资源管理", "有效保护、合理开发利用地热水资源"], none, none⟩
theorem rule_edc736bcaab6_1 (e : Review) :
    linked check_edc736bcaab6_1 e = true ↔ e.sameVersion = true ∧ check_edc736bcaab6_1.goals ≠ [] ∧
      (∀ g ∈ check_edc736bcaab6_1.goals, e.supported g = true) ∧
      (∀ s, check_edc736bcaab6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_edc736bcaab6_1.background = some s → e.identified s = true) :=
  linked_iff check_edc736bcaab6_1 e
set_option maxRecDepth 4096 in
example : tests check_edc736bcaab6_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第一条（节选）　为了加强国防建设，保证兵员质量，保障征兵工作的顺利进行
立法目的中相邻的多项目标
-/
def check_4cf538d97d2c_1 : Rule :=
  ⟨["加强国防建设", "保证兵员质量", "保障征兵工作的顺利进行"], none, none⟩
theorem rule_4cf538d97d2c_1 (e : Review) :
    linked check_4cf538d97d2c_1 e = true ↔ e.sameVersion = true ∧ check_4cf538d97d2c_1.goals ≠ [] ∧
      (∀ g ∈ check_4cf538d97d2c_1.goals, e.supported g = true) ∧
      (∀ s, check_4cf538d97d2c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4cf538d97d2c_1.background = some s → e.identified s = true) :=
  linked_iff check_4cf538d97d2c_1 e
set_option maxRecDepth 4096 in
example : tests check_4cf538d97d2c_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第一条（节选）　为了规范招标投标活动，保护国家利益、社会公共利益和招标投标活动当事人的合法权益，提高经济效益，保证项目质量
立法目的中相邻的多项目标
-/
def check_9f542fa7761f_1 : Rule :=
  ⟨["规范招标投标活动", "保护国家利益、社会公共利益和招标投标活动当事人的合法权益", "提高经济效益", "保证项目质量"], none, none⟩
theorem rule_9f542fa7761f_1 (e : Review) :
    linked check_9f542fa7761f_1 e = true ↔ e.sameVersion = true ∧ check_9f542fa7761f_1.goals ≠ [] ∧
      (∀ g ∈ check_9f542fa7761f_1.goals, e.supported g = true) ∧
      (∀ s, check_9f542fa7761f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9f542fa7761f_1.background = some s → e.identified s = true) :=
  linked_iff check_9f542fa7761f_1 e
set_option maxRecDepth 4096 in
example : tests check_9f542fa7761f_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第一条（节选）　增强公民的法律意识和法制观念，推进依法治省进程
立法目的中相邻的多项目标
-/
def check_1b19e59470e3_1 : Rule :=
  ⟨["增强公民的法律意识和法制观念", "推进依法治省进程"], none, none⟩
theorem rule_1b19e59470e3_1 (e : Review) :
    linked check_1b19e59470e3_1 e = true ↔ e.sameVersion = true ∧ check_1b19e59470e3_1.goals ≠ [] ∧
      (∀ g ∈ check_1b19e59470e3_1.goals, e.supported g = true) ∧
      (∀ s, check_1b19e59470e3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1b19e59470e3_1.background = some s → e.identified s = true) :=
  linked_iff check_1b19e59470e3_1 e
set_option maxRecDepth 4096 in
example : tests check_1b19e59470e3_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第一条（节选）　为加强矿产资源的勘查、开发利用和保护工作，促进全省矿业经济可持续发展
立法目的中相邻的多项目标
-/
def check_6f9021159113_1 : Rule :=
  ⟨["加强矿产资源的勘查、开发利用和保护工作", "促进全省矿业经济可持续发展"], none, none⟩
theorem rule_6f9021159113_1 (e : Review) :
    linked check_6f9021159113_1 e = true ↔ e.sameVersion = true ∧ check_6f9021159113_1.goals ≠ [] ∧
      (∀ g ∈ check_6f9021159113_1.goals, e.supported g = true) ∧
      (∀ s, check_6f9021159113_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6f9021159113_1.background = some s → e.identified s = true) :=
  linked_iff check_6f9021159113_1 e
set_option maxRecDepth 4096 in
example : tests check_6f9021159113_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_0b7bf317dc4a_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_0b7bf317dc4a_1 (e : Review) :
    linked check_0b7bf317dc4a_1 e = true ↔ e.sameVersion = true ∧ check_0b7bf317dc4a_1.goals ≠ [] ∧
      (∀ g ∈ check_0b7bf317dc4a_1.goals, e.supported g = true) ∧
      (∀ s, check_0b7bf317dc4a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0b7bf317dc4a_1.background = some s → e.identified s = true) :=
  linked_iff check_0b7bf317dc4a_1 e
set_option maxRecDepth 4096 in
example : tests check_0b7bf317dc4a_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第一条（节选）　为了预防、控制艾滋病的发生和流行，保障人体健康和公共卫生安全
立法目的中相邻的多项目标
-/
def check_e18947a3f914_1 : Rule :=
  ⟨["预防、控制艾滋病的发生和流行", "保障人体健康和公共卫生安全"], none, none⟩
theorem rule_e18947a3f914_1 (e : Review) :
    linked check_e18947a3f914_1 e = true ↔ e.sameVersion = true ∧ check_e18947a3f914_1.goals ≠ [] ∧
      (∀ g ∈ check_e18947a3f914_1.goals, e.supported g = true) ∧
      (∀ s, check_e18947a3f914_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e18947a3f914_1.background = some s → e.identified s = true) :=
  linked_iff check_e18947a3f914_1 e
set_option maxRecDepth 4096 in
example : tests check_e18947a3f914_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第一条（节选）　为加强行政执法监督工作，促进依法行政，保护公民、法人和其他组织的合法权益
立法目的中相邻的多项目标
-/
def check_c082dad216e7_1 : Rule :=
  ⟨["加强行政执法监督工作", "促进依法行政", "保护公民、法人和其他组织的合法权益"], none, none⟩
theorem rule_c082dad216e7_1 (e : Review) :
    linked check_c082dad216e7_1 e = true ↔ e.sameVersion = true ∧ check_c082dad216e7_1.goals ≠ [] ∧
      (∀ g ∈ check_c082dad216e7_1.goals, e.supported g = true) ∧
      (∀ s, check_c082dad216e7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c082dad216e7_1.background = some s → e.identified s = true) :=
  linked_iff check_c082dad216e7_1 e
set_option maxRecDepth 4096 in
example : tests check_c082dad216e7_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第一条（节选）　为了加强重点高原湖泊入湖河道（以下简称入湖河道）保护，防治水污染，保护和改善流域生态环境，保障湖泊生态安全
立法目的中相邻的多项目标
-/
def check_4579c6346962_1 : Rule :=
  ⟨["加强重点高原湖泊入湖河道（以下简称入湖河道）保护", "防治水污染", "保护和改善流域生态环境", "保障湖泊生态安全"], none, none⟩
theorem rule_4579c6346962_1 (e : Review) :
    linked check_4579c6346962_1 e = true ↔ e.sameVersion = true ∧ check_4579c6346962_1.goals ≠ [] ∧
      (∀ g ∈ check_4579c6346962_1.goals, e.supported g = true) ∧
      (∀ s, check_4579c6346962_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4579c6346962_1.background = some s → e.identified s = true) :=
  linked_iff check_4579c6346962_1 e
set_option maxRecDepth 4096 in
example : tests check_4579c6346962_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
