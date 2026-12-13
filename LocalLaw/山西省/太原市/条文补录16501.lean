import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第三十三条（节选）　城市排水设施维护现场、专用车辆和机具，应当设置明显标志，公安交通管理部门应当为其提供便利，保证通行。
并列分句核对义务与义务
-/
def check_67c417e9b154_33 : Rule :=
  ⟨⟨"城市排水设施维护现场、专用车辆和机具，", .duty, "设置明显标志"⟩, ⟨"公安交通管理部门", .duty, "为其提供便利，保证通行"⟩⟩
theorem rule_67c417e9b154_33 (a b : Evidence) :
    review check_67c417e9b154_33 a b =
      (interpret check_67c417e9b154_33.first.mode .yes, interpret check_67c417e9b154_33.second.mode .yes) ↔
      (a.applies check_67c417e9b154_33.first = .yes ∧ a.occurrence check_67c417e9b154_33.first = .yes) ∧
      (b.applies check_67c417e9b154_33.second = .yes ∧ b.occurrence check_67c417e9b154_33.second = .yes) :=
  review_iff check_67c417e9b154_33 a b
example : tests check_67c417e9b154_33 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第二十七条（节选）　公安机关、人民检察院、人民法院通知辩护的，应当将相关材料直接送交法律援助机构，其他任何机构、个人不得代领或者转接。
并列分句核对义务与禁止
-/
def check_7b021c09fea8_27 : Rule :=
  ⟨⟨"公安机关、人民检察院、人民法院通知辩护的，", .duty, "将相关材料直接送交法律援助机构"⟩, ⟨"其他任何机构、个人", .ban, "代领或者转接"⟩⟩
theorem rule_7b021c09fea8_27 (a b : Evidence) :
    review check_7b021c09fea8_27 a b =
      (interpret check_7b021c09fea8_27.first.mode .yes, interpret check_7b021c09fea8_27.second.mode .yes) ↔
      (a.applies check_7b021c09fea8_27.first = .yes ∧ a.occurrence check_7b021c09fea8_27.first = .yes) ∧
      (b.applies check_7b021c09fea8_27.second = .yes ∧ b.occurrence check_7b021c09fea8_27.second = .yes) :=
  review_iff check_7b021c09fea8_27 a b
example : tests check_7b021c09fea8_27 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
