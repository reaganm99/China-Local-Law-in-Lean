import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第四十四条（节选）　任何个人可以依法对精神文明建设工作向有关部门提出批评和建议，有权劝阻不文明行为。
同句分段核对可选行为与权利
-/
def check_11b3d906f18f_44 : Rule :=
  ⟨⟨"任何个人", .option, "依法对精神文明建设工作向有关部门提出批评和建议"⟩, ⟨"", .right, "劝阻不文明行为"⟩⟩
theorem rule_11b3d906f18f_44 (a b : Evidence) :
    review check_11b3d906f18f_44 a b =
      (interpret check_11b3d906f18f_44.first.mode .yes, interpret check_11b3d906f18f_44.second.mode .yes) ↔
      (a.applies check_11b3d906f18f_44.first = .yes ∧ a.occurrence check_11b3d906f18f_44.first = .yes) ∧
      (b.applies check_11b3d906f18f_44.second = .yes ∧ b.occurrence check_11b3d906f18f_44.second = .yes) :=
  review_iff check_11b3d906f18f_44 a b
example : tests check_11b3d906f18f_44 =
    [.chosen, .notExercised, .unused, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .chosen] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第九条（节选）　市、区人民政府在事关本级行政区域内的重大财政政策出台前，应当向本级人大常委会报告；地方重大财政政策发布后，应当及时报本级人大常委会备案。
同句分段核对义务与义务
-/
def check_83d7a4b95db2_9 : Rule :=
  ⟨⟨"市、区人民政府在事关本级行政区域内的重大财政政策出台前，", .duty, "向本级人大常委会报告"⟩, ⟨"地方重大财政政策发布后，", .duty, "及时报本级人大常委会备案"⟩⟩
theorem rule_83d7a4b95db2_9 (a b : Evidence) :
    review check_83d7a4b95db2_9 a b =
      (interpret check_83d7a4b95db2_9.first.mode .yes, interpret check_83d7a4b95db2_9.second.mode .yes) ↔
      (a.applies check_83d7a4b95db2_9.first = .yes ∧ a.occurrence check_83d7a4b95db2_9.first = .yes) ∧
      (b.applies check_83d7a4b95db2_9.second = .yes ∧ b.occurrence check_83d7a4b95db2_9.second = .yes) :=
  review_iff check_83d7a4b95db2_9 a b
example : tests check_83d7a4b95db2_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第二十七条（节选）　任何单位和个人，不得通过网络等各种形式扩散、传播校园欺凌事件的具体情节，不得披露相关学生的姓名、住所、照片等信息。
同句分段核对禁止与禁止
-/
def check_7c815777aa26_27 : Rule :=
  ⟨⟨"任何单位和个人，", .ban, "通过网络等各种形式扩散、传播校园欺凌事件的具体情节"⟩, ⟨"", .ban, "披露相关学生的姓名、住所、照片等信息"⟩⟩
theorem rule_7c815777aa26_27 (a b : Evidence) :
    review check_7c815777aa26_27 a b =
      (interpret check_7c815777aa26_27.first.mode .yes, interpret check_7c815777aa26_27.second.mode .yes) ↔
      (a.applies check_7c815777aa26_27.first = .yes ∧ a.occurrence check_7c815777aa26_27.first = .yes) ∧
      (b.applies check_7c815777aa26_27.second = .yes ∧ b.occurrence check_7c815777aa26_27.second = .yes) :=
  review_iff check_7c815777aa26_27 a b
example : tests check_7c815777aa26_27 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
