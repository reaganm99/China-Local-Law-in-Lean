import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第十四条（节选）　梅里斯达斡尔族区人民法院和人民检察院应当有达斡尔族公民担任院长或副院长、检察长或副检察长，工作人员中应当有一定比例的达斡尔族公民。
同句分段核对义务与义务
-/
def check_9ebc8a4e6165_14 : Rule :=
  ⟨⟨"梅里斯达斡尔族区人民法院和人民检察院", .duty, "有达斡尔族公民担任院长或副院长、检察长或副检察长"⟩, ⟨"工作人员中", .duty, "有一定比例的达斡尔族公民"⟩⟩
theorem rule_9ebc8a4e6165_14 (a b : Evidence) :
    review check_9ebc8a4e6165_14 a b =
      (interpret check_9ebc8a4e6165_14.first.mode .yes, interpret check_9ebc8a4e6165_14.second.mode .yes) ↔
      (a.applies check_9ebc8a4e6165_14.first = .yes ∧ a.occurrence check_9ebc8a4e6165_14.first = .yes) ∧
      (b.applies check_9ebc8a4e6165_14.second = .yes ∧ b.occurrence check_9ebc8a4e6165_14.second = .yes) :=
  review_iff check_9ebc8a4e6165_14 a b
example : tests check_9ebc8a4e6165_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第五条（节选）　按照国家规定允许土葬而自愿实行火葬的，应当鼓励和支持，他人不得干涉。
同句分段核对义务与禁止
-/
def check_4c6156388635_5 : Rule :=
  ⟨⟨"按照国家规定允许土葬而自愿实行火葬的，", .duty, "鼓励和支持"⟩, ⟨"他人", .ban, "干涉"⟩⟩
theorem rule_4c6156388635_5 (a b : Evidence) :
    review check_4c6156388635_5 a b =
      (interpret check_4c6156388635_5.first.mode .yes, interpret check_4c6156388635_5.second.mode .yes) ↔
      (a.applies check_4c6156388635_5.first = .yes ∧ a.occurrence check_4c6156388635_5.first = .yes) ∧
      (b.applies check_4c6156388635_5.second = .yes ∧ b.occurrence check_4c6156388635_5.second = .yes) :=
  review_iff check_4c6156388635_5 a b
example : tests check_4c6156388635_5 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
