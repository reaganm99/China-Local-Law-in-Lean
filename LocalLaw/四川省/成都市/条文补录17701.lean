import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第六条（节选）　对举报或者协助查处违反产品质量法律、法规行为的，有关行政管理部门应当为其保密，并可以予以表彰、奖励。
相邻行为分别核对义务与可选行为
-/
def check_6c9af649edd1_6 : Rule :=
  ⟨⟨"对举报或者协助查处违反产品质量法律、法规行为的，有关行政管理部门", .duty, "为其保密"⟩, ⟨"并", .option, "予以表彰、奖励"⟩⟩
theorem rule_6c9af649edd1_6 (a b : Evidence) :
    review check_6c9af649edd1_6 a b =
      (interpret check_6c9af649edd1_6.first.mode .yes, interpret check_6c9af649edd1_6.second.mode .yes) ↔
      (a.applies check_6c9af649edd1_6.first = .yes ∧ a.occurrence check_6c9af649edd1_6.first = .yes) ∧
      (b.applies check_6c9af649edd1_6.second = .yes ∧ b.occurrence check_6c9af649edd1_6.second = .yes) :=
  review_iff check_6c9af649edd1_6 a b
example : tests check_6c9af649edd1_6 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第八条（节选）　养犬人是犬只的管理责任人，应当依法养犬、文明养犬，不得违反社会公德、破坏公共环境、损害公共利益和他人合法权益，依法承担因养犬行为产生的法律责任。
相邻行为分别核对义务与禁止
-/
def check_ee8c05b55d4d_8 : Rule :=
  ⟨⟨"养犬人是犬只的管理责任人，", .duty, "依法养犬、文明养犬"⟩, ⟨"", .ban, "违反社会公德、破坏公共环境、损害公共利益和他人合法权益，依法承担因养犬行为产生的法律责任"⟩⟩
theorem rule_ee8c05b55d4d_8 (a b : Evidence) :
    review check_ee8c05b55d4d_8 a b =
      (interpret check_ee8c05b55d4d_8.first.mode .yes, interpret check_ee8c05b55d4d_8.second.mode .yes) ↔
      (a.applies check_ee8c05b55d4d_8.first = .yes ∧ a.occurrence check_ee8c05b55d4d_8.first = .yes) ∧
      (b.applies check_ee8c05b55d4d_8.second = .yes ∧ b.occurrence check_ee8c05b55d4d_8.second = .yes) :=
  review_iff check_ee8c05b55d4d_8 a b
example : tests check_ee8c05b55d4d_8 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第三十九条（节选）　行为人因实施不文明行为，多次受到行政处理仍不改正的，负责处理的市和区（市）县行政机关，可以依法在合理范围内公开其不文明行为，但应当依法保护行为人的隐私和其他合法权益。
相邻行为分别核对可选行为与义务
-/
def check_fb6b8ec3676f_39 : Rule :=
  ⟨⟨"行为人因实施不文明行为，多次受到行政处理仍不改正的，负责处理的市和区（市）县行政机关，", .option, "依法在合理范围内公开其不文明行为"⟩, ⟨"但", .duty, "依法保护行为人的隐私和其他合法权益"⟩⟩
theorem rule_fb6b8ec3676f_39 (a b : Evidence) :
    review check_fb6b8ec3676f_39 a b =
      (interpret check_fb6b8ec3676f_39.first.mode .yes, interpret check_fb6b8ec3676f_39.second.mode .yes) ↔
      (a.applies check_fb6b8ec3676f_39.first = .yes ∧ a.occurrence check_fb6b8ec3676f_39.first = .yes) ∧
      (b.applies check_fb6b8ec3676f_39.second = .yes ∧ b.occurrence check_fb6b8ec3676f_39.second = .yes) :=
  review_iff check_fb6b8ec3676f_39 a b
example : tests check_fb6b8ec3676f_39 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第七条（节选）　任何单位和个人都有权对违反本条例规定的行为进行劝阻，也可以通过12345政务服务热线进行投诉和举报。
相邻行为分别核对权利与可选行为
-/
def check_096caa27ca8f_7 : Rule :=
  ⟨⟨"任何单位和个人都", .right, "对违反本条例规定的行为进行劝阻"⟩, ⟨"也", .option, "通过12345政务服务热线进行投诉和举报"⟩⟩
theorem rule_096caa27ca8f_7 (a b : Evidence) :
    review check_096caa27ca8f_7 a b =
      (interpret check_096caa27ca8f_7.first.mode .yes, interpret check_096caa27ca8f_7.second.mode .yes) ↔
      (a.applies check_096caa27ca8f_7.first = .yes ∧ a.occurrence check_096caa27ca8f_7.first = .yes) ∧
      (b.applies check_096caa27ca8f_7.second = .yes ∧ b.occurrence check_096caa27ca8f_7.second = .yes) :=
  review_iff check_096caa27ca8f_7 a b
example : tests check_096caa27ca8f_7 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

end LocalLaw.Supplement
