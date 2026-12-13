import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第三十四条（节选）　对违反本实施办法的行为，任何单位与个人均有权向乡、民族乡、镇人民代表大会主席团、人民政府或者县级以上地方人民代表大会常务委员会、人民政府及其相关部门反映，或者提出申诉、控告或检举，有关国家机关应当依法及时处理。
相邻行为分别核对权利与义务
-/
def check_e485c6895669_34 : Rule :=
  ⟨⟨"对违反本实施办法的行为，任何单位与个人均", .right, "向乡、民族乡、镇人民代表大会主席团、人民政府或者县级以上地方人民代表大会常务委员会、人民政府及其相关部门反映，或者提出申诉、控告或检举"⟩, ⟨"有关国家机关", .duty, "依法及时处理"⟩⟩
theorem rule_e485c6895669_34 (a b : Evidence) :
    review check_e485c6895669_34 a b =
      (interpret check_e485c6895669_34.first.mode .yes, interpret check_e485c6895669_34.second.mode .yes) ↔
      (a.applies check_e485c6895669_34.first = .yes ∧ a.occurrence check_e485c6895669_34.first = .yes) ∧
      (b.applies check_e485c6895669_34.second = .yes ∧ b.occurrence check_e485c6895669_34.second = .yes) :=
  review_iff check_e485c6895669_34 a b
example : tests check_e485c6895669_34 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第十五条（节选）　各级人民政府安排的矿山安全技术措施专项费和矿山企业主管部门经省政府批准收取的有关矿山安全生产的费用，必须全部用于矿山安全生产工作，不得挪作他用。
相邻行为分别核对义务与禁止
-/
def check_c96271d04ce1_15 : Rule :=
  ⟨⟨"各级人民政府安排的矿山安全技术措施专项费和矿山企业主管部门经省政府批准收取的有关矿山安全生产的费用，", .duty, "全部用于矿山安全生产工作"⟩, ⟨"", .ban, "挪作他用"⟩⟩
theorem rule_c96271d04ce1_15 (a b : Evidence) :
    review check_c96271d04ce1_15 a b =
      (interpret check_c96271d04ce1_15.first.mode .yes, interpret check_c96271d04ce1_15.second.mode .yes) ↔
      (a.applies check_c96271d04ce1_15.first = .yes ∧ a.occurrence check_c96271d04ce1_15.first = .yes) ∧
      (b.applies check_c96271d04ce1_15.second = .yes ∧ b.occurrence check_c96271d04ce1_15.second = .yes) :=
  review_iff check_c96271d04ce1_15 a b
example : tests check_c96271d04ce1_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第四十五条（节选）　管理专利工作的部门依法行使前款规定职权时，有关单位或者个人应当予以协助，不得拒绝或阻碍。
相邻行为分别核对义务与禁止
-/
def check_f1f6318e690d_45 : Rule :=
  ⟨⟨"管理专利工作的部门依法行使前款规定职权时，有关单位或者个人", .duty, "予以协助"⟩, ⟨"", .ban, "拒绝或阻碍"⟩⟩
theorem rule_f1f6318e690d_45 (a b : Evidence) :
    review check_f1f6318e690d_45 a b =
      (interpret check_f1f6318e690d_45.first.mode .yes, interpret check_f1f6318e690d_45.second.mode .yes) ↔
      (a.applies check_f1f6318e690d_45.first = .yes ∧ a.occurrence check_f1f6318e690d_45.first = .yes) ∧
      (b.applies check_f1f6318e690d_45.second = .yes ∧ b.occurrence check_f1f6318e690d_45.second = .yes) :=
  review_iff check_f1f6318e690d_45 a b
example : tests check_f1f6318e690d_45 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第三十四条（节选）　在省人民代表大会闭会期间，省人民代表大会常务委员会可以对省人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_1760ab9b4aa8_34 : Rule :=
  ⟨⟨"在省人民代表大会闭会期间，省人民代表大会常务委员会", .option, "对省人民代表大会制定的地方性法规进行部分补充和修改"⟩, ⟨"但是", .ban, "同该地方性法规的基本原则相抵触"⟩⟩
theorem rule_1760ab9b4aa8_34 (a b : Evidence) :
    review check_1760ab9b4aa8_34 a b =
      (interpret check_1760ab9b4aa8_34.first.mode .yes, interpret check_1760ab9b4aa8_34.second.mode .yes) ↔
      (a.applies check_1760ab9b4aa8_34.first = .yes ∧ a.occurrence check_1760ab9b4aa8_34.first = .yes) ∧
      (b.applies check_1760ab9b4aa8_34.second = .yes ∧ b.occurrence check_1760ab9b4aa8_34.second = .yes) :=
  review_iff check_1760ab9b4aa8_34 a b
example : tests check_1760ab9b4aa8_34 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第七十六条（节选）　省人民代表大会有关的专门委员会、常务委员会工作机构应当加强与提出审查建议的国家机关、社会团体、企业事业组织以及公民沟通，增强审查研究的针对性、时效性，按照规定要求，将审查情况向其反馈，并可以向社会公开。
相邻行为分别核对义务与可选行为
-/
def check_1760ab9b4aa8_76 : Rule :=
  ⟨⟨"省人民代表大会有关的专门委员会、常务委员会工作机构", .duty, "加强与提出审查建议的国家机关、社会团体、企业事业组织以及公民沟通，增强审查研究的针对性、时效性，按照规定要求，将审查情况向其反馈"⟩, ⟨"并", .option, "向社会公开"⟩⟩
theorem rule_1760ab9b4aa8_76 (a b : Evidence) :
    review check_1760ab9b4aa8_76 a b =
      (interpret check_1760ab9b4aa8_76.first.mode .yes, interpret check_1760ab9b4aa8_76.second.mode .yes) ↔
      (a.applies check_1760ab9b4aa8_76.first = .yes ∧ a.occurrence check_1760ab9b4aa8_76.first = .yes) ∧
      (b.applies check_1760ab9b4aa8_76.second = .yes ∧ b.occurrence check_1760ab9b4aa8_76.second = .yes) :=
  review_iff check_1760ab9b4aa8_76 a b
example : tests check_1760ab9b4aa8_76 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第四十六条（节选）　易燃易爆物品的包装、运输、储存应当有符合规定的醒目标志，包装应当严密封实，轻装轻卸。
相邻行为分别核对义务与义务
-/
def check_57de30009e03_46 : Rule :=
  ⟨⟨"易燃易爆物品的包装、运输、储存", .duty, "有符合规定的醒目标志"⟩, ⟨"包装", .duty, "严密封实，轻装轻卸"⟩⟩
theorem rule_57de30009e03_46 (a b : Evidence) :
    review check_57de30009e03_46 a b =
      (interpret check_57de30009e03_46.first.mode .yes, interpret check_57de30009e03_46.second.mode .yes) ↔
      (a.applies check_57de30009e03_46.first = .yes ∧ a.occurrence check_57de30009e03_46.first = .yes) ∧
      (b.applies check_57de30009e03_46.second = .yes ∧ b.occurrence check_57de30009e03_46.second = .yes) :=
  review_iff check_57de30009e03_46 a b
example : tests check_57de30009e03_46 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
