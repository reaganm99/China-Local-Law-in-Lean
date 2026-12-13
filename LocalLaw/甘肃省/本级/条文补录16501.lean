import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第五十五条（节选）　任何单位和个人有权对数据处理过程中侵犯其合法权益的行为进行投诉、举报，接到投诉、举报的部门应当按照规定及时处理，并对投诉、举报人的相关信息予以保密，保护投诉、举报人的合法权益。
并列分句核对权利与义务
-/
def check_178da1c14f8d_55 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对数据处理过程中侵犯其合法权益的行为进行投诉、举报"⟩, ⟨"接到投诉、举报的部门", .duty, "按照规定及时处理，并对投诉、举报人的相关信息予以保密，保护投诉、举报人的合法权益"⟩⟩
theorem rule_178da1c14f8d_55 (a b : Evidence) :
    review check_178da1c14f8d_55 a b =
      (interpret check_178da1c14f8d_55.first.mode .yes, interpret check_178da1c14f8d_55.second.mode .yes) ↔
      (a.applies check_178da1c14f8d_55.first = .yes ∧ a.occurrence check_178da1c14f8d_55.first = .yes) ∧
      (b.applies check_178da1c14f8d_55.second = .yes ∧ b.occurrence check_178da1c14f8d_55.second = .yes) :=
  review_iff check_178da1c14f8d_55 a b
example : tests check_178da1c14f8d_55 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第二十一条（节选）　各级人民政府应当对国家给予依法实施退牧（耕）还草、禁牧、休牧、舍饲圈养等措施开展畜牧业生产的草原使用者和承包经营者的补助资金，加强审计监督，做到专款专用，任何单位或者个人不得截留、挪用。
并列分句核对义务与禁止
-/
def check_5b8b8f54d7cc_21 : Rule :=
  ⟨⟨"各级人民政府", .duty, "对国家给予依法实施退牧（耕）还草、禁牧、休牧、舍饲圈养等措施开展畜牧业生产的草原使用者和承包经营者的补助资金，加强审计监督，做到专款专用"⟩, ⟨"任何单位或者个人", .ban, "截留、挪用"⟩⟩
theorem rule_5b8b8f54d7cc_21 (a b : Evidence) :
    review check_5b8b8f54d7cc_21 a b =
      (interpret check_5b8b8f54d7cc_21.first.mode .yes, interpret check_5b8b8f54d7cc_21.second.mode .yes) ↔
      (a.applies check_5b8b8f54d7cc_21.first = .yes ∧ a.occurrence check_5b8b8f54d7cc_21.first = .yes) ∧
      (b.applies check_5b8b8f54d7cc_21.second = .yes ∧ b.occurrence check_5b8b8f54d7cc_21.second = .yes) :=
  review_iff check_5b8b8f54d7cc_21 a b
example : tests check_5b8b8f54d7cc_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第四十二条（节选）　危险货物托运人应当委托具有道路危险货物运输资质的企业承运，危险货物托运人应当严格按照国家有关规定妥善包装并在外包装设置标志，并向承运人说明危险货物的品名、数量、危害、应急措施等情况。
并列分句核对义务与义务
-/
def check_1e792596ecdc_42 : Rule :=
  ⟨⟨"危险货物托运人", .duty, "委托具有道路危险货物运输资质的企业承运"⟩, ⟨"危险货物托运人", .duty, "严格按照国家有关规定妥善包装并在外包装设置标志，并向承运人说明危险货物的品名、数量、危害、应急措施等情况"⟩⟩
theorem rule_1e792596ecdc_42 (a b : Evidence) :
    review check_1e792596ecdc_42 a b =
      (interpret check_1e792596ecdc_42.first.mode .yes, interpret check_1e792596ecdc_42.second.mode .yes) ↔
      (a.applies check_1e792596ecdc_42.first = .yes ∧ a.occurrence check_1e792596ecdc_42.first = .yes) ∧
      (b.applies check_1e792596ecdc_42.second = .yes ∧ b.occurrence check_1e792596ecdc_42.second = .yes) :=
  review_iff check_1e792596ecdc_42 a b
example : tests check_1e792596ecdc_42 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
