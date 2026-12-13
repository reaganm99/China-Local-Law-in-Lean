import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第二十三条（节选）　任何单位和个人不得随意抛弃犬只尸体，犬只尸体应当进行无害化处理。
同句分段核对禁止与义务
-/
def check_4695495632b4_23 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "随意抛弃犬只尸体"⟩, ⟨"犬只尸体", .duty, "进行无害化处理"⟩⟩
theorem rule_4695495632b4_23 (a b : Evidence) :
    review check_4695495632b4_23 a b =
      (interpret check_4695495632b4_23.first.mode .yes, interpret check_4695495632b4_23.second.mode .yes) ↔
      (a.applies check_4695495632b4_23.first = .yes ∧ a.occurrence check_4695495632b4_23.first = .yes) ∧
      (b.applies check_4695495632b4_23.second = .yes ∧ b.occurrence check_4695495632b4_23.second = .yes) :=
  review_iff check_4695495632b4_23 a b
example : tests check_4695495632b4_23 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第二十二条（节选）　市、县（市、区）人民政府负责妇女儿童工作的机构对严重侵害妇女权益的行为和事件，可以向有关部门或者单位发出调查处理建议书，有关部门或者单位应当依法及时查处，并予以答复。
同句分段核对可选行为与义务
-/
def check_b5fa0ed35a9c_22 : Rule :=
  ⟨⟨"市、县（市、区）人民政府负责妇女儿童工作的机构对严重侵害妇女权益的行为和事件，", .option, "向有关部门或者单位发出调查处理建议书"⟩, ⟨"有关部门或者单位", .duty, "依法及时查处，并予以答复"⟩⟩
theorem rule_b5fa0ed35a9c_22 (a b : Evidence) :
    review check_b5fa0ed35a9c_22 a b =
      (interpret check_b5fa0ed35a9c_22.first.mode .yes, interpret check_b5fa0ed35a9c_22.second.mode .yes) ↔
      (a.applies check_b5fa0ed35a9c_22.first = .yes ∧ a.occurrence check_b5fa0ed35a9c_22.first = .yes) ∧
      (b.applies check_b5fa0ed35a9c_22.second = .yes ∧ b.occurrence check_b5fa0ed35a9c_22.second = .yes) :=
  review_iff check_b5fa0ed35a9c_22 a b
example : tests check_b5fa0ed35a9c_22 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
