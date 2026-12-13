import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第六条（节选）　任何单位和个人有权对违反本条例的行为进行举报，有权向有关部门和单位了解城市供水用水相关信息，提出意见和建议。
相邻行为分别核对权利与权利
-/
def check_1245f874bc44_6 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对违反本条例的行为进行举报"⟩, ⟨"", .right, "向有关部门和单位了解城市供水用水相关信息，提出意见和建议"⟩⟩
theorem rule_1245f874bc44_6 (a b : Evidence) :
    review check_1245f874bc44_6 a b =
      (interpret check_1245f874bc44_6.first.mode .yes, interpret check_1245f874bc44_6.second.mode .yes) ↔
      (a.applies check_1245f874bc44_6.first = .yes ∧ a.occurrence check_1245f874bc44_6.first = .yes) ∧
      (b.applies check_1245f874bc44_6.second = .yes ∧ b.occurrence check_1245f874bc44_6.second = .yes) :=
  review_iff check_1245f874bc44_6 a b
example : tests check_1245f874bc44_6 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第十三条（节选）　市、县（市）区人民政府应当支持残疾人康复器械、辅助器具生产、供应、维修服务业发展，对贫困家庭中有康复需求的残疾人，应当按照家庭贫困程度适当减免基本的康复训练、辅助器具适配所需费用或者给予适当补助。
相邻行为分别核对义务与义务
-/
def check_c2108b97db0c_13 : Rule :=
  ⟨⟨"市、县（市）区人民政府", .duty, "支持残疾人康复器械、辅助器具生产、供应、维修服务业发展，对贫困家庭中有康复需求的残疾人"⟩, ⟨"", .duty, "按照家庭贫困程度适当减免基本的康复训练、辅助器具适配所需费用或者给予适当补助"⟩⟩
theorem rule_c2108b97db0c_13 (a b : Evidence) :
    review check_c2108b97db0c_13 a b =
      (interpret check_c2108b97db0c_13.first.mode .yes, interpret check_c2108b97db0c_13.second.mode .yes) ↔
      (a.applies check_c2108b97db0c_13.first = .yes ∧ a.occurrence check_c2108b97db0c_13.first = .yes) ∧
      (b.applies check_c2108b97db0c_13.second = .yes ∧ b.occurrence check_c2108b97db0c_13.second = .yes) :=
  review_iff check_c2108b97db0c_13 a b
example : tests check_c2108b97db0c_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第二十三条（节选）　市、县（市）区人民政府应当促进残疾人医疗机构发展，残疾人依法开办的医疗机构，可以纳入基本医疗保险定点医疗机构管理。
相邻行为分别核对义务与可选行为
-/
def check_c2108b97db0c_23 : Rule :=
  ⟨⟨"市、县（市）区人民政府", .duty, "促进残疾人医疗机构发展，残疾人依法开办的医疗机构"⟩, ⟨"", .option, "纳入基本医疗保险定点医疗机构管理"⟩⟩
theorem rule_c2108b97db0c_23 (a b : Evidence) :
    review check_c2108b97db0c_23 a b =
      (interpret check_c2108b97db0c_23.first.mode .yes, interpret check_c2108b97db0c_23.second.mode .yes) ↔
      (a.applies check_c2108b97db0c_23.first = .yes ∧ a.occurrence check_c2108b97db0c_23.first = .yes) ∧
      (b.applies check_c2108b97db0c_23.second = .yes ∧ b.occurrence check_c2108b97db0c_23.second = .yes) :=
  review_iff check_c2108b97db0c_23 a b
example : tests check_c2108b97db0c_23 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
