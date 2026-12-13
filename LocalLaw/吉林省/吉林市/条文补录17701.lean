import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第四条（节选）　任何单位和个人都必须爱护和维护园林绿化成果，并有权对违反本条例的行为进行检举或者控告。
相邻行为分别核对义务与权利
-/
def check_64316005f936_4 : Rule :=
  ⟨⟨"任何单位和个人都", .duty, "爱护和维护园林绿化成果"⟩, ⟨"并", .right, "对违反本条例的行为进行检举或者控告"⟩⟩
theorem rule_64316005f936_4 (a b : Evidence) :
    review check_64316005f936_4 a b =
      (interpret check_64316005f936_4.first.mode .yes, interpret check_64316005f936_4.second.mode .yes) ↔
      (a.applies check_64316005f936_4.first = .yes ∧ a.occurrence check_64316005f936_4.first = .yes) ∧
      (b.applies check_64316005f936_4.second = .yes ∧ b.occurrence check_64316005f936_4.second = .yes) :=
  review_iff check_64316005f936_4 a b
example : tests check_64316005f936_4 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第三十三条（节选）　房屋所有权人和使用人应当对鉴定工作予以配合，提供房屋档案资料及必要的现场鉴定条件，不得拒绝或者阻挠房屋安全鉴定工作。
相邻行为分别核对义务与禁止
-/
def check_2b4bde82e44b_33 : Rule :=
  ⟨⟨"房屋所有权人和使用人", .duty, "对鉴定工作予以配合，提供房屋档案资料及必要的现场鉴定条件"⟩, ⟨"", .ban, "拒绝或者阻挠房屋安全鉴定工作"⟩⟩
theorem rule_2b4bde82e44b_33 (a b : Evidence) :
    review check_2b4bde82e44b_33 a b =
      (interpret check_2b4bde82e44b_33.first.mode .yes, interpret check_2b4bde82e44b_33.second.mode .yes) ↔
      (a.applies check_2b4bde82e44b_33.first = .yes ∧ a.occurrence check_2b4bde82e44b_33.first = .yes) ∧
      (b.applies check_2b4bde82e44b_33.second = .yes ∧ b.occurrence check_2b4bde82e44b_33.second = .yes) :=
  review_iff check_2b4bde82e44b_33 a b
example : tests check_2b4bde82e44b_33 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第二十九条（节选）　人员聚集场所、易孳生病媒生物场所的开办者或者经营管理者应当建立健全病媒生物预防控制等卫生管理制度，设置病媒生物预防控制设施及废弃物存放专用设施设备，不得擅自停止使用、拆除预防控制鼠、蚊、蝇、蟑螂和其他病媒生物的设施设备以及废弃物存放专用设施设备；
相邻行为分别核对义务与禁止
-/
def check_331f7a43daa4_29 : Rule :=
  ⟨⟨"人员聚集场所、易孳生病媒生物场所的开办者或者经营管理者", .duty, "建立健全病媒生物预防控制等卫生管理制度，设置病媒生物预防控制设施及废弃物存放专用设施设备"⟩, ⟨"", .ban, "擅自停止使用、拆除预防控制鼠、蚊、蝇、蟑螂和其他病媒生物的设施设备以及废弃物存放专用设施设备"⟩⟩
theorem rule_331f7a43daa4_29 (a b : Evidence) :
    review check_331f7a43daa4_29 a b =
      (interpret check_331f7a43daa4_29.first.mode .yes, interpret check_331f7a43daa4_29.second.mode .yes) ↔
      (a.applies check_331f7a43daa4_29.first = .yes ∧ a.occurrence check_331f7a43daa4_29.first = .yes) ∧
      (b.applies check_331f7a43daa4_29.second = .yes ∧ b.occurrence check_331f7a43daa4_29.second = .yes) :=
  review_iff check_331f7a43daa4_29 a b
example : tests check_331f7a43daa4_29 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
