import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第二十条（节选）　人工影响天气工作机构应当将实施人工影响天气作业的指挥车辆和作业车辆向县级以上公安交通管理部门报备，并统一张贴标志，公安交通管理部门应当按照防灾减灾应急车辆管理的有关规定保障通行。
并列分句核对义务与义务
-/
def check_ee558237ce8d_20 : Rule :=
  ⟨⟨"人工影响天气工作机构", .duty, "将实施人工影响天气作业的指挥车辆和作业车辆向县级以上公安交通管理部门报备，并统一张贴标志"⟩, ⟨"公安交通管理部门", .duty, "按照防灾减灾应急车辆管理的有关规定保障通行"⟩⟩
theorem rule_ee558237ce8d_20 (a b : Evidence) :
    review check_ee558237ce8d_20 a b =
      (interpret check_ee558237ce8d_20.first.mode .yes, interpret check_ee558237ce8d_20.second.mode .yes) ↔
      (a.applies check_ee558237ce8d_20.first = .yes ∧ a.occurrence check_ee558237ce8d_20.first = .yes) ∧
      (b.applies check_ee558237ce8d_20.second = .yes ∧ b.occurrence check_ee558237ce8d_20.second = .yes) :=
  review_iff check_ee558237ce8d_20 a b
example : tests check_ee558237ce8d_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第三十四条（节选）　任何单位和个人不得利用信息网络和信息系统从事危害国家安全，损害国家利益、集体利益和公民、法人合法权益，散布和传播虚假信息、违法信息等活动，不得危害信息网络和信息系统的安全。
并列分句核对禁止与禁止
-/
def check_ad01ba2e01b0_34 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "利用信息网络和信息系统从事危害国家安全，损害国家利益、集体利益和公民、法人合法权益，散布和传播虚假信息、违法信息等活动"⟩, ⟨"", .ban, "危害信息网络和信息系统的安全"⟩⟩
theorem rule_ad01ba2e01b0_34 (a b : Evidence) :
    review check_ad01ba2e01b0_34 a b =
      (interpret check_ad01ba2e01b0_34.first.mode .yes, interpret check_ad01ba2e01b0_34.second.mode .yes) ↔
      (a.applies check_ad01ba2e01b0_34.first = .yes ∧ a.occurrence check_ad01ba2e01b0_34.first = .yes) ∧
      (b.applies check_ad01ba2e01b0_34.second = .yes ∧ b.occurrence check_ad01ba2e01b0_34.second = .yes) :=
  review_iff check_ad01ba2e01b0_34 a b
example : tests check_ad01ba2e01b0_34 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第五条（节选）　辅警应当在公安机关人民警察的指挥或者带领下履行职责，公民、法人和其他组织应当支持和配合。
并列分句核对义务与义务
-/
def check_0eed7c43ff5b_5 : Rule :=
  ⟨⟨"辅警", .duty, "在公安机关人民警察的指挥或者带领下履行职责"⟩, ⟨"公民、法人和其他组织", .duty, "支持和配合"⟩⟩
theorem rule_0eed7c43ff5b_5 (a b : Evidence) :
    review check_0eed7c43ff5b_5 a b =
      (interpret check_0eed7c43ff5b_5.first.mode .yes, interpret check_0eed7c43ff5b_5.second.mode .yes) ↔
      (a.applies check_0eed7c43ff5b_5.first = .yes ∧ a.occurrence check_0eed7c43ff5b_5.first = .yes) ∧
      (b.applies check_0eed7c43ff5b_5.second = .yes ∧ b.occurrence check_0eed7c43ff5b_5.second = .yes) :=
  review_iff check_0eed7c43ff5b_5 a b
example : tests check_0eed7c43ff5b_5 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第三十二条（节选）　任何单位或者个人对获取到的有条件共享开放的政府数据，不得擅自转让、改变用途或者使用范围，不得利用政府数据从事违法犯罪活动。
并列分句核对禁止与禁止
-/
def check_edf5d9e01731_32 : Rule :=
  ⟨⟨"任何单位或者个人对获取到的有条件共享开放的政府数据，", .ban, "擅自转让、改变用途或者使用范围"⟩, ⟨"", .ban, "利用政府数据从事违法犯罪活动"⟩⟩
theorem rule_edf5d9e01731_32 (a b : Evidence) :
    review check_edf5d9e01731_32 a b =
      (interpret check_edf5d9e01731_32.first.mode .yes, interpret check_edf5d9e01731_32.second.mode .yes) ↔
      (a.applies check_edf5d9e01731_32.first = .yes ∧ a.occurrence check_edf5d9e01731_32.first = .yes) ∧
      (b.applies check_edf5d9e01731_32.second = .yes ∧ b.occurrence check_edf5d9e01731_32.second = .yes) :=
  review_iff check_edf5d9e01731_32 a b
example : tests check_edf5d9e01731_32 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第十二条（节选）　研制、生产、销售和维修大功率无线电发射设备，应当采取措施有效抑制电波发射，不得对依法设置、使用的无线电台（站）产生有害干扰。
并列分句核对义务与禁止
-/
def check_930d5c4b7697_12 : Rule :=
  ⟨⟨"研制、生产、销售和维修大功率无线电发射设备，", .duty, "采取措施有效抑制电波发射"⟩, ⟨"", .ban, "对依法设置、使用的无线电台（站）产生有害干扰"⟩⟩
theorem rule_930d5c4b7697_12 (a b : Evidence) :
    review check_930d5c4b7697_12 a b =
      (interpret check_930d5c4b7697_12.first.mode .yes, interpret check_930d5c4b7697_12.second.mode .yes) ↔
      (a.applies check_930d5c4b7697_12.first = .yes ∧ a.occurrence check_930d5c4b7697_12.first = .yes) ∧
      (b.applies check_930d5c4b7697_12.second = .yes ∧ b.occurrence check_930d5c4b7697_12.second = .yes) :=
  review_iff check_930d5c4b7697_12 a b
example : tests check_930d5c4b7697_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第十七条（节选）　父母对未成年的继子女、养子女、非婚生子女，应当依法履行监护职责、抚养义务和家庭教育，不得歧视、虐待、伤害或者遗弃。
并列分句核对义务与禁止
-/
def check_89d8fa268aac_17 : Rule :=
  ⟨⟨"父母对未成年的继子女、养子女、非婚生子女，", .duty, "依法履行监护职责、抚养义务和家庭教育"⟩, ⟨"", .ban, "歧视、虐待、伤害或者遗弃"⟩⟩
theorem rule_89d8fa268aac_17 (a b : Evidence) :
    review check_89d8fa268aac_17 a b =
      (interpret check_89d8fa268aac_17.first.mode .yes, interpret check_89d8fa268aac_17.second.mode .yes) ↔
      (a.applies check_89d8fa268aac_17.first = .yes ∧ a.occurrence check_89d8fa268aac_17.first = .yes) ∧
      (b.applies check_89d8fa268aac_17.second = .yes ∧ b.occurrence check_89d8fa268aac_17.second = .yes) :=
  review_iff check_89d8fa268aac_17 a b
example : tests check_89d8fa268aac_17 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第七条（节选）　对无偿献血者，发给国务院卫生行政部门制作的无偿献血证书，每次献血可以享受3天休假，有关单位可以给予误餐、交通费等补贴。
并列分句核对可选行为与可选行为
-/
def check_fc22918bcd9f_7 : Rule :=
  ⟨⟨"对无偿献血者，发给国务院卫生行政部门制作的无偿献血证书，每次献血", .option, "享受3天休假"⟩, ⟨"有关单位", .option, "给予误餐、交通费等补贴"⟩⟩
theorem rule_fc22918bcd9f_7 (a b : Evidence) :
    review check_fc22918bcd9f_7 a b =
      (interpret check_fc22918bcd9f_7.first.mode .yes, interpret check_fc22918bcd9f_7.second.mode .yes) ↔
      (a.applies check_fc22918bcd9f_7.first = .yes ∧ a.occurrence check_fc22918bcd9f_7.first = .yes) ∧
      (b.applies check_fc22918bcd9f_7.second = .yes ∧ b.occurrence check_fc22918bcd9f_7.second = .yes) :=
  review_iff check_fc22918bcd9f_7 a b
example : tests check_fc22918bcd9f_7 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
