import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第四十三条（节选）　选举时应当设有秘密写票处，填写选票，应当使用藏文或者国家通用的文字。
并列分句核对义务与义务
-/
def check_758e72528b0c_43 : Rule :=
  ⟨⟨"选举时", .duty, "设有秘密写票处，填写选票"⟩, ⟨"", .duty, "使用藏文或者国家通用的文字"⟩⟩
theorem rule_758e72528b0c_43 (a b : Evidence) :
    review check_758e72528b0c_43 a b =
      (interpret check_758e72528b0c_43.first.mode .yes, interpret check_758e72528b0c_43.second.mode .yes) ↔
      (a.applies check_758e72528b0c_43.first = .yes ∧ a.occurrence check_758e72528b0c_43.first = .yes) ∧
      (b.applies check_758e72528b0c_43.second = .yes ∧ b.occurrence check_758e72528b0c_43.second = .yes) :=
  review_iff check_758e72528b0c_43 a b
example : tests check_758e72528b0c_43 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第十七条（节选）　父母对未成年的继子女、养子女、非婚生子女，应当依法履行监护职责，不得歧视、虐待、伤害或者遗弃。
并列分句核对义务与禁止
-/
def check_4bf38e4a815f_17 : Rule :=
  ⟨⟨"父母对未成年的继子女、养子女、非婚生子女，", .duty, "依法履行监护职责"⟩, ⟨"", .ban, "歧视、虐待、伤害或者遗弃"⟩⟩
theorem rule_4bf38e4a815f_17 (a b : Evidence) :
    review check_4bf38e4a815f_17 a b =
      (interpret check_4bf38e4a815f_17.first.mode .yes, interpret check_4bf38e4a815f_17.second.mode .yes) ↔
      (a.applies check_4bf38e4a815f_17.first = .yes ∧ a.occurrence check_4bf38e4a815f_17.first = .yes) ∧
      (b.applies check_4bf38e4a815f_17.second = .yes ∧ b.occurrence check_4bf38e4a815f_17.second = .yes) :=
  review_iff check_4bf38e4a815f_17 a b
example : tests check_4bf38e4a815f_17 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第三十四条（节选）　餐饮、洗车、洗衣、洗浴、美容美发等行业经营者应当按照国家有关规定将污水排入城镇排水设施，有关主管部门应当推动餐饮等行业设置隔油池等污水预处理设施。
并列分句核对义务与义务
-/
def check_1b3607fc53e0_34 : Rule :=
  ⟨⟨"餐饮、洗车、洗衣、洗浴、美容美发等行业经营者", .duty, "按照国家有关规定将污水排入城镇排水设施"⟩, ⟨"有关主管部门", .duty, "推动餐饮等行业设置隔油池等污水预处理设施"⟩⟩
theorem rule_1b3607fc53e0_34 (a b : Evidence) :
    review check_1b3607fc53e0_34 a b =
      (interpret check_1b3607fc53e0_34.first.mode .yes, interpret check_1b3607fc53e0_34.second.mode .yes) ↔
      (a.applies check_1b3607fc53e0_34.first = .yes ∧ a.occurrence check_1b3607fc53e0_34.first = .yes) ∧
      (b.applies check_1b3607fc53e0_34.second = .yes ∧ b.occurrence check_1b3607fc53e0_34.second = .yes) :=
  review_iff check_1b3607fc53e0_34 a b
example : tests check_1b3607fc53e0_34 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
