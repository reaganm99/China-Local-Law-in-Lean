import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第三十四条（节选）　任何单位和个人不得对古树名木进行非保护性修剪，不得对古树后备资源进行截掉主干或者修剪掉三分之一以上树冠的重度修剪。
相邻行为分别核对禁止与禁止
-/
def check_c7ab1e3d7b23_34 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "对古树名木进行非保护性修剪"⟩, ⟨"", .ban, "对古树后备资源进行截掉主干或者修剪掉三分之一以上树冠的重度修剪"⟩⟩
theorem rule_c7ab1e3d7b23_34 (a b : Evidence) :
    review check_c7ab1e3d7b23_34 a b =
      (interpret check_c7ab1e3d7b23_34.first.mode .yes, interpret check_c7ab1e3d7b23_34.second.mode .yes) ↔
      (a.applies check_c7ab1e3d7b23_34.first = .yes ∧ a.occurrence check_c7ab1e3d7b23_34.first = .yes) ∧
      (b.applies check_c7ab1e3d7b23_34.second = .yes ∧ b.occurrence check_c7ab1e3d7b23_34.second = .yes) :=
  review_iff check_c7ab1e3d7b23_34 a b
example : tests check_c7ab1e3d7b23_34 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第三十五条（节选）　对于违反城市更新有关规定的行为，任何单位和个人有权向市、县（市）、区城市更新主管部门及其他有关部门投诉、举报，有关部门应当按照规定及时处理。
相邻行为分别核对权利与义务
-/
def check_acfc08276f16_35 : Rule :=
  ⟨⟨"对于违反城市更新有关规定的行为，任何单位和个人", .right, "向市、县（市）、区城市更新主管部门及其他有关部门投诉、举报"⟩, ⟨"有关部门", .duty, "按照规定及时处理"⟩⟩
theorem rule_acfc08276f16_35 (a b : Evidence) :
    review check_acfc08276f16_35 a b =
      (interpret check_acfc08276f16_35.first.mode .yes, interpret check_acfc08276f16_35.second.mode .yes) ↔
      (a.applies check_acfc08276f16_35.first = .yes ∧ a.occurrence check_acfc08276f16_35.first = .yes) ∧
      (b.applies check_acfc08276f16_35.second = .yes ∧ b.occurrence check_acfc08276f16_35.second = .yes) :=
  review_iff check_acfc08276f16_35 a b
example : tests check_acfc08276f16_35 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第三十五条（节选）　交通事故损害赔偿争议，当事人可以自行协商解决，也可以共同请求市公安机关交通管理部门进行调解，或者向人民法院提起民事诉讼。
相邻行为分别核对可选行为与可选行为
-/
def check_aa2dbb1b1725_35 : Rule :=
  ⟨⟨"交通事故损害赔偿争议，当事人", .option, "自行协商解决"⟩, ⟨"也", .option, "共同请求市公安机关交通管理部门进行调解，或者向人民法院提起民事诉讼"⟩⟩
theorem rule_aa2dbb1b1725_35 (a b : Evidence) :
    review check_aa2dbb1b1725_35 a b =
      (interpret check_aa2dbb1b1725_35.first.mode .yes, interpret check_aa2dbb1b1725_35.second.mode .yes) ↔
      (a.applies check_aa2dbb1b1725_35.first = .yes ∧ a.occurrence check_aa2dbb1b1725_35.first = .yes) ∧
      (b.applies check_aa2dbb1b1725_35.second = .yes ∧ b.occurrence check_aa2dbb1b1725_35.second = .yes) :=
  review_iff check_aa2dbb1b1725_35 a b
example : tests check_aa2dbb1b1725_35 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第二十一条（节选）　接诊医疗机构应当按照规定接收急救伤病员，办理书面交接手续，不得以任何理由推诿、拖延和拒绝。
相邻行为分别核对义务与禁止
-/
def check_1fed1a9eb02e_21 : Rule :=
  ⟨⟨"接诊医疗机构", .duty, "按照规定接收急救伤病员，办理书面交接手续"⟩, ⟨"", .ban, "以任何理由推诿、拖延和拒绝"⟩⟩
theorem rule_1fed1a9eb02e_21 (a b : Evidence) :
    review check_1fed1a9eb02e_21 a b =
      (interpret check_1fed1a9eb02e_21.first.mode .yes, interpret check_1fed1a9eb02e_21.second.mode .yes) ↔
      (a.applies check_1fed1a9eb02e_21.first = .yes ∧ a.occurrence check_1fed1a9eb02e_21.first = .yes) ∧
      (b.applies check_1fed1a9eb02e_21.second = .yes ∧ b.occurrence check_1fed1a9eb02e_21.second = .yes) :=
  review_iff check_1fed1a9eb02e_21 a b
example : tests check_1fed1a9eb02e_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
