import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第九条（节选）　任何单位和个人都应当爱护城市园林绿化成果，对破坏城市园林绿化及其设施的行为，有权进行劝阻、投诉和举报。
相邻行为分别核对义务与权利
-/
def check_c0c1300d0bb2_9 : Rule :=
  ⟨⟨"任何单位和个人都", .duty, "爱护城市园林绿化成果，对破坏城市园林绿化及其设施的行为"⟩, ⟨"", .right, "进行劝阻、投诉和举报"⟩⟩
theorem rule_c0c1300d0bb2_9 (a b : Evidence) :
    review check_c0c1300d0bb2_9 a b =
      (interpret check_c0c1300d0bb2_9.first.mode .yes, interpret check_c0c1300d0bb2_9.second.mode .yes) ↔
      (a.applies check_c0c1300d0bb2_9.first = .yes ∧ a.occurrence check_c0c1300d0bb2_9.first = .yes) ∧
      (b.applies check_c0c1300d0bb2_9.second = .yes ∧ b.occurrence check_c0c1300d0bb2_9.second = .yes) :=
  review_iff check_c0c1300d0bb2_9 a b
example : tests check_c0c1300d0bb2_9 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第三十五条（节选）　市热线工作机构和承办单位应当加强数据安全保障，明确共享共用数据的全过程管理责任，对在接诉即办工作中知悉的国家秘密、商业秘密、个人隐私以及有关个人信息依法履行保密义务，不得泄露或者非法向他人提供。
相邻行为分别核对义务与禁止
-/
def check_4ef4e43f5313_35 : Rule :=
  ⟨⟨"市热线工作机构和承办单位", .duty, "加强数据安全保障，明确共享共用数据的全过程管理责任，对在接诉即办工作中知悉的国家秘密、商业秘密、个人隐私以及有关个人信息依法履行保密义务"⟩, ⟨"", .ban, "泄露或者非法向他人提供"⟩⟩
theorem rule_4ef4e43f5313_35 (a b : Evidence) :
    review check_4ef4e43f5313_35 a b =
      (interpret check_4ef4e43f5313_35.first.mode .yes, interpret check_4ef4e43f5313_35.second.mode .yes) ↔
      (a.applies check_4ef4e43f5313_35.first = .yes ∧ a.occurrence check_4ef4e43f5313_35.first = .yes) ∧
      (b.applies check_4ef4e43f5313_35.second = .yes ∧ b.occurrence check_4ef4e43f5313_35.second = .yes) :=
  review_iff check_4ef4e43f5313_35 a b
example : tests check_4ef4e43f5313_35 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
