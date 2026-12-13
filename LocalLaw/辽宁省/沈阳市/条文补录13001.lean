import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第六条（节选）　在文物保护单位的保护范围内的非文物建筑物、构筑物等不得改建、扩建，发生严重损毁或者达到设计使用年限时应当拆除。
同句分段核对禁止与义务
-/
def check_37542dca459f_6 : Rule :=
  ⟨⟨"在文物保护单位的保护范围内的非文物建筑物、构筑物等", .ban, "改建、扩建"⟩, ⟨"发生严重损毁或者达到设计使用年限时", .duty, "拆除"⟩⟩
theorem rule_37542dca459f_6 (a b : Evidence) :
    review check_37542dca459f_6 a b =
      (interpret check_37542dca459f_6.first.mode .yes, interpret check_37542dca459f_6.second.mode .yes) ↔
      (a.applies check_37542dca459f_6.first = .yes ∧ a.occurrence check_37542dca459f_6.first = .yes) ∧
      (b.applies check_37542dca459f_6.second = .yes ∧ b.occurrence check_37542dca459f_6.second = .yes) :=
  review_iff check_37542dca459f_6 a b
example : tests check_37542dca459f_6 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第十条（节选）　在文物保护单位的建设控制地带内不符合文物保护要求的建筑物、构筑物不得改建、扩建，发生严重损毁或者达到设计使用年限时应当拆除。
同句分段核对禁止与义务
-/
def check_37542dca459f_10 : Rule :=
  ⟨⟨"在文物保护单位的建设控制地带内不符合文物保护要求的建筑物、构筑物", .ban, "改建、扩建"⟩, ⟨"发生严重损毁或者达到设计使用年限时", .duty, "拆除"⟩⟩
theorem rule_37542dca459f_10 (a b : Evidence) :
    review check_37542dca459f_10 a b =
      (interpret check_37542dca459f_10.first.mode .yes, interpret check_37542dca459f_10.second.mode .yes) ↔
      (a.applies check_37542dca459f_10.first = .yes ∧ a.occurrence check_37542dca459f_10.first = .yes) ∧
      (b.applies check_37542dca459f_10.second = .yes ∧ b.occurrence check_37542dca459f_10.second = .yes) :=
  review_iff check_37542dca459f_10 a b
example : tests check_37542dca459f_10 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第三十条（节选）　市城建档案馆或者区、县（市）城建档案馆（室）不按照规定开放利用的，单位和个人可以向市或者区、县（市）档案主管部门投诉，接到投诉的档案主管部门应当及时调查处理并将处理结果告知投诉人。
同句分段核对可选行为与义务
-/
def check_0567c9cbefc0_30 : Rule :=
  ⟨⟨"市城建档案馆或者区、县（市）城建档案馆（室）不按照规定开放利用的，单位和个人", .option, "向市或者区、县（市）档案主管部门投诉"⟩, ⟨"接到投诉的档案主管部门", .duty, "及时调查处理并将处理结果告知投诉人"⟩⟩
theorem rule_0567c9cbefc0_30 (a b : Evidence) :
    review check_0567c9cbefc0_30 a b =
      (interpret check_0567c9cbefc0_30.first.mode .yes, interpret check_0567c9cbefc0_30.second.mode .yes) ↔
      (a.applies check_0567c9cbefc0_30.first = .yes ∧ a.occurrence check_0567c9cbefc0_30.first = .yes) ∧
      (b.applies check_0567c9cbefc0_30.second = .yes ∧ b.occurrence check_0567c9cbefc0_30.second = .yes) :=
  review_iff check_0567c9cbefc0_30 a b
example : tests check_0567c9cbefc0_30 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第二十四条（节选）　生活垃圾运输车辆应当密闭、完好、整洁，运输过程中不得丢弃、扬撒、遗漏垃圾以及滴漏污水。
同句分段核对义务与禁止
-/
def check_06c0477e609c_24 : Rule :=
  ⟨⟨"生活垃圾运输车辆", .duty, "密闭、完好、整洁"⟩, ⟨"运输过程中", .ban, "丢弃、扬撒、遗漏垃圾以及滴漏污水"⟩⟩
theorem rule_06c0477e609c_24 (a b : Evidence) :
    review check_06c0477e609c_24 a b =
      (interpret check_06c0477e609c_24.first.mode .yes, interpret check_06c0477e609c_24.second.mode .yes) ↔
      (a.applies check_06c0477e609c_24.first = .yes ∧ a.occurrence check_06c0477e609c_24.first = .yes) ∧
      (b.applies check_06c0477e609c_24.second = .yes ∧ b.occurrence check_06c0477e609c_24.second = .yes) :=
  review_iff check_06c0477e609c_24 a b
example : tests check_06c0477e609c_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
