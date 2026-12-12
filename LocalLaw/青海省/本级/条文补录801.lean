import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第八条（节选）　州、县人民政府负责本行政区域内青海湖流域生态环境的保护工作。
直接负责事项
-/
def check_4ca40e61779d_8 : Rule := ⟨.direct, "州、县人民政府", "本行政区域内青海湖流域生态环境的保护工作"⟩
theorem rule_4ca40e61779d_8 (x : Record) :
    assess check_4ca40e61779d_8 x = .missing ↔
      x.inScope check_4ca40e61779d_8.office check_4ca40e61779d_8.matter = .yes ∧
      allocation check_4ca40e61779d_8 x = .yes ∧ x.performed check_4ca40e61779d_8.office check_4ca40e61779d_8.matter = .no :=
  missing_iff _ _
example : tests check_4ca40e61779d_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第五条（节选）　县级以上人民政府管理专利工作的部门负责本行政区域内的专利促进与保护工作。
直接负责事项
-/
def check_aeb4c8f906f4_5 : Rule := ⟨.direct, "县级以上人民政府管理专利工作的部门", "本行政区域内的专利促进与保护工作"⟩
theorem rule_aeb4c8f906f4_5 (x : Record) :
    assess check_aeb4c8f906f4_5 x = .missing ↔
      x.inScope check_aeb4c8f906f4_5.office check_aeb4c8f906f4_5.matter = .yes ∧
      allocation check_aeb4c8f906f4_5 x = .yes ∧ x.performed check_aeb4c8f906f4_5.office check_aeb4c8f906f4_5.matter = .no :=
  missing_iff _ _
example : tests check_aeb4c8f906f4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第六条（节选）　县级以上人民政府中医药主管部门负责本行政区域内的中医药管理工作。
直接负责事项
-/
def check_2856aecad94c_6 : Rule := ⟨.direct, "县级以上人民政府中医药主管部门", "本行政区域内的中医药管理工作"⟩
theorem rule_2856aecad94c_6 (x : Record) :
    assess check_2856aecad94c_6 x = .missing ↔
      x.inScope check_2856aecad94c_6.office check_2856aecad94c_6.matter = .yes ∧
      allocation check_2856aecad94c_6 x = .yes ∧ x.performed check_2856aecad94c_6.office check_2856aecad94c_6.matter = .no :=
  missing_iff _ _
example : tests check_2856aecad94c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第三十四条（节选）　代表资格审查委员会负责对补选的本届人民代表大会代表和新选出的下一届人民代表大会代表的资格进行审查。
直接负责事项
-/
def check_9b97a36c3f65_34 : Rule := ⟨.direct, "代表资格审查委员会", "对补选的本届人民代表大会代表和新选出的下一届人民代表大会代表的资格进行审查"⟩
theorem rule_9b97a36c3f65_34 (x : Record) :
    assess check_9b97a36c3f65_34 x = .missing ↔
      x.inScope check_9b97a36c3f65_34.office check_9b97a36c3f65_34.matter = .yes ∧
      allocation check_9b97a36c3f65_34 x = .yes ∧ x.performed check_9b97a36c3f65_34.office check_9b97a36c3f65_34.matter = .no :=
  missing_iff _ _
example : tests check_9b97a36c3f65_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查。
直接负责事项
-/
def check_442e73224606_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查"⟩
theorem rule_442e73224606_5 (x : Record) :
    assess check_442e73224606_5 x = .missing ↔
      x.inScope check_442e73224606_5.office check_442e73224606_5.matter = .yes ∧
      allocation check_442e73224606_5 x = .yes ∧ x.performed check_442e73224606_5.office check_442e73224606_5.matter = .no :=
  missing_iff _ _
example : tests check_442e73224606_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第三十三条（节选）　法制委员会负责对列入省人民代表大会及其常务委员会会议议程的地方性法规草案的统一审议。
直接负责事项
-/
def check_07c7abefa00e_33 : Rule := ⟨.direct, "法制委员会", "对列入省人民代表大会及其常务委员会会议议程的地方性法规草案的统一审议"⟩
theorem rule_07c7abefa00e_33 (x : Record) :
    assess check_07c7abefa00e_33 x = .missing ↔
      x.inScope check_07c7abefa00e_33.office check_07c7abefa00e_33.matter = .yes ∧
      allocation check_07c7abefa00e_33 x = .yes ∧ x.performed check_07c7abefa00e_33.office check_07c7abefa00e_33.matter = .no :=
  missing_iff _ _
example : tests check_07c7abefa00e_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第五条（节选）　县级以上人民政府体育主管部门负责本行政区域内的全民健身工作。
直接负责事项
-/
def check_525242599ec7_5 : Rule := ⟨.direct, "县级以上人民政府体育主管部门", "本行政区域内的全民健身工作"⟩
theorem rule_525242599ec7_5 (x : Record) :
    assess check_525242599ec7_5 x = .missing ↔
      x.inScope check_525242599ec7_5.office check_525242599ec7_5.matter = .yes ∧
      allocation check_525242599ec7_5 x = .yes ∧ x.performed check_525242599ec7_5.office check_525242599ec7_5.matter = .no :=
  missing_iff _ _
example : tests check_525242599ec7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第十九条（节选）　县级以上人民政府体育、公安、应急管理、市场监管等部门按照各自职责对依法开展的大型全民健身活动进行监督管理。
职责分工事项
-/
def check_525242599ec7_19 : Rule := ⟨.allocated, "县级以上人民政府体育、公安、应急管理、市场监管等部门", "对依法开展的大型全民健身活动进行监督管理"⟩
theorem rule_525242599ec7_19 (x : Record) :
    assess check_525242599ec7_19 x = .missing ↔
      x.inScope check_525242599ec7_19.office check_525242599ec7_19.matter = .yes ∧
      allocation check_525242599ec7_19 x = .yes ∧ x.performed check_525242599ec7_19.office check_525242599ec7_19.matter = .no :=
  missing_iff _ _
example : tests check_525242599ec7_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第六条（节选）　县级以上人民政府公安机关负责本行政区域内辅警管理工作。
直接负责事项
-/
def check_8259e09b21f0_6 : Rule := ⟨.direct, "县级以上人民政府公安机关", "本行政区域内辅警管理工作"⟩
theorem rule_8259e09b21f0_6 (x : Record) :
    assess check_8259e09b21f0_6 x = .missing ↔
      x.inScope check_8259e09b21f0_6.office check_8259e09b21f0_6.matter = .yes ∧
      allocation check_8259e09b21f0_6 x = .yes ∧ x.performed check_8259e09b21f0_6.office check_8259e09b21f0_6.matter = .no :=
  missing_iff _ _
example : tests check_8259e09b21f0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第五条（节选）　县级以上人民政府农业机械管理部门负责本行政区域内的农业机械管理和农业机械化宣传教育、推广、促进工作。
直接负责事项
-/
def check_1da674b2f354_5 : Rule := ⟨.direct, "县级以上人民政府农业机械管理部门", "本行政区域内的农业机械管理和农业机械化宣传教育、推广、促进工作"⟩
theorem rule_1da674b2f354_5 (x : Record) :
    assess check_1da674b2f354_5 x = .missing ↔
      x.inScope check_1da674b2f354_5.office check_1da674b2f354_5.matter = .yes ∧
      allocation check_1da674b2f354_5 x = .yes ∧ x.performed check_1da674b2f354_5.office check_1da674b2f354_5.matter = .no :=
  missing_iff _ _
example : tests check_1da674b2f354_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第七条（节选）　县级以上人民政府农业机械管理部门负责本行政区域内的农业机械产品质量监督工作。
直接负责事项
-/
def check_1da674b2f354_7 : Rule := ⟨.direct, "县级以上人民政府农业机械管理部门", "本行政区域内的农业机械产品质量监督工作"⟩
theorem rule_1da674b2f354_7 (x : Record) :
    assess check_1da674b2f354_7 x = .missing ↔
      x.inScope check_1da674b2f354_7.office check_1da674b2f354_7.matter = .yes ∧
      allocation check_1da674b2f354_7 x = .yes ∧ x.performed check_1da674b2f354_7.office check_1da674b2f354_7.matter = .no :=
  missing_iff _ _
example : tests check_1da674b2f354_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第三条（节选）　县级以上人民政府出版行政主管部门负责本行政区域内出版物发行活动的监督管理工作。
直接负责事项
-/
def check_4a241f85d914_3 : Rule := ⟨.direct, "县级以上人民政府出版行政主管部门", "本行政区域内出版物发行活动的监督管理工作"⟩
theorem rule_4a241f85d914_3 (x : Record) :
    assess check_4a241f85d914_3 x = .missing ↔
      x.inScope check_4a241f85d914_3.office check_4a241f85d914_3.matter = .yes ∧
      allocation check_4a241f85d914_3 x = .yes ∧ x.performed check_4a241f85d914_3.office check_4a241f85d914_3.matter = .no :=
  missing_iff _ _
example : tests check_4a241f85d914_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第五条（节选）　县级以上人民政府公安、市场监管、财政、住房城乡建设、卫生健康、应急管理等有关行政部门按照各自职责，支持、协助人力资源社会保障部门进行劳动保障监察工作。
职责分工事项
-/
def check_8f6298c8bfef_5 : Rule := ⟨.allocated, "县级以上人民政府公安、市场监管、财政、住房城乡建设、卫生健康、应急管理等有关行政部门", "支持、协助人力资源社会保障部门进行劳动保障监察工作"⟩
theorem rule_8f6298c8bfef_5 (x : Record) :
    assess check_8f6298c8bfef_5 x = .missing ↔
      x.inScope check_8f6298c8bfef_5.office check_8f6298c8bfef_5.matter = .yes ∧
      allocation check_8f6298c8bfef_5 x = .yes ∧ x.performed check_8f6298c8bfef_5.office check_8f6298c8bfef_5.matter = .no :=
  missing_iff _ _
example : tests check_8f6298c8bfef_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第六条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内土地管理和监督工作。
直接负责事项
-/
def check_97e01ac587f5_6 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域内土地管理和监督工作"⟩
theorem rule_97e01ac587f5_6 (x : Record) :
    assess check_97e01ac587f5_6 x = .missing ↔
      x.inScope check_97e01ac587f5_6.office check_97e01ac587f5_6.matter = .yes ∧
      allocation check_97e01ac587f5_6 x = .yes ∧ x.performed check_97e01ac587f5_6.office check_97e01ac587f5_6.matter = .no :=
  missing_iff _ _
example : tests check_97e01ac587f5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第五条（节选）　农牧、环保、水利、交通、工商行政管理、旅游、铁路、民航等部门和盐业主管机构按照各自职责，做好地方病防治的有关工作。
职责分工事项
-/
def check_1a5f89e11c3b_5 : Rule := ⟨.allocated, "农牧、环保、水利、交通、工商行政管理、旅游、铁路、民航等部门和盐业主管机构", "做好地方病防治的有关工作"⟩
theorem rule_1a5f89e11c3b_5 (x : Record) :
    assess check_1a5f89e11c3b_5 x = .missing ↔
      x.inScope check_1a5f89e11c3b_5.office check_1a5f89e11c3b_5.matter = .yes ∧
      allocation check_1a5f89e11c3b_5 x = .yes ∧ x.performed check_1a5f89e11c3b_5.office check_1a5f89e11c3b_5.matter = .no :=
  missing_iff _ _
example : tests check_1a5f89e11c3b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第十七条（节选）　疾病预防控制机构负责碘缺乏病病情监测、碘盐监测以及防治效果的评估。
直接负责事项
-/
def check_1a5f89e11c3b_17 : Rule := ⟨.direct, "疾病预防控制机构", "碘缺乏病病情监测、碘盐监测以及防治效果的评估"⟩
theorem rule_1a5f89e11c3b_17 (x : Record) :
    assess check_1a5f89e11c3b_17 x = .missing ↔
      x.inScope check_1a5f89e11c3b_17.office check_1a5f89e11c3b_17.matter = .yes ∧
      allocation check_1a5f89e11c3b_17 x = .yes ∧ x.performed check_1a5f89e11c3b_17.office check_1a5f89e11c3b_17.matter = .no :=
  missing_iff _ _
example : tests check_1a5f89e11c3b_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第四条（节选）　州（市）、县人民政府房产行政主管部门、自然资源管理部门依照各自的职责，负责本行政区域内城市房地产的管理工作。
职责分工事项
-/
def check_fbe7b8f32a14_4 : Rule := ⟨.allocated, "州（市）、县人民政府房产行政主管部门、自然资源管理部门", "负责本行政区域内城市房地产的管理工作"⟩
theorem rule_fbe7b8f32a14_4 (x : Record) :
    assess check_fbe7b8f32a14_4 x = .missing ↔
      x.inScope check_fbe7b8f32a14_4.office check_fbe7b8f32a14_4.matter = .yes ∧
      allocation check_fbe7b8f32a14_4 x = .yes ∧ x.performed check_fbe7b8f32a14_4.office check_fbe7b8f32a14_4.matter = .no :=
  missing_iff _ _
example : tests check_fbe7b8f32a14_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第五条（节选）　县级以上人民政府其他有关部门在各自职责范围内对大气污染防治实施监督管理。
职责分工事项
-/
def check_938f4dc14bcd_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "对大气污染防治实施监督管理"⟩
theorem rule_938f4dc14bcd_5 (x : Record) :
    assess check_938f4dc14bcd_5 x = .missing ↔
      x.inScope check_938f4dc14bcd_5.office check_938f4dc14bcd_5.matter = .yes ∧
      allocation check_938f4dc14bcd_5 x = .yes ∧ x.performed check_938f4dc14bcd_5.office check_938f4dc14bcd_5.matter = .no :=
  missing_iff _ _
example : tests check_938f4dc14bcd_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第五条（节选）　县级以上人民政府农牧、林业等行政主管部门依照各自的职责，负责本行政区域内农村牧区土地承包及承包合同、土地承包经营权流转及流转合同的监督管理工作。
职责分工事项
-/
def check_3f743455ffc4_5 : Rule := ⟨.allocated, "县级以上人民政府农牧、林业等行政主管部门", "负责本行政区域内农村牧区土地承包及承包合同、土地承包经营权流转及流转合同的监督管理工作"⟩
theorem rule_3f743455ffc4_5 (x : Record) :
    assess check_3f743455ffc4_5 x = .missing ↔
      x.inScope check_3f743455ffc4_5.office check_3f743455ffc4_5.matter = .yes ∧
      allocation check_3f743455ffc4_5 x = .yes ∧ x.performed check_3f743455ffc4_5.office check_3f743455ffc4_5.matter = .no :=
  missing_iff _ _
example : tests check_3f743455ffc4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第二十五条（节选）　公安、交通、铁路等管理部门根据各自的职责，协助环境保护行政主管部门依法对机动车大气污染物排放进行监督管理。
职责分工事项
-/
def check_3bce4ed058a1_25 : Rule := ⟨.allocated, "公安、交通、铁路等管理部门", "协助环境保护行政主管部门依法对机动车大气污染物排放进行监督管理"⟩
theorem rule_3bce4ed058a1_25 (x : Record) :
    assess check_3bce4ed058a1_25 x = .missing ↔
      x.inScope check_3bce4ed058a1_25.office check_3bce4ed058a1_25.matter = .yes ∧
      allocation check_3bce4ed058a1_25 x = .yes ∧ x.performed check_3bce4ed058a1_25.office check_3bce4ed058a1_25.matter = .no :=
  missing_iff _ _
example : tests check_3bce4ed058a1_25 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第六条（节选）　其他有关行政部门应当按照各自的职责，配合各级侨务主管部门做好归侨、侨眷合法权益的保护工作。
职责分工事项
-/
def check_34be0b939556_6 : Rule := ⟨.allocated, "其他有关行政部门", "配合各级侨务主管部门做好归侨、侨眷合法权益的保护工作"⟩
theorem rule_34be0b939556_6 (x : Record) :
    assess check_34be0b939556_6 x = .missing ↔
      x.inScope check_34be0b939556_6.office check_34be0b939556_6.matter = .yes ∧
      allocation check_34be0b939556_6 x = .yes ∧ x.performed check_34be0b939556_6.office check_34be0b939556_6.matter = .no :=
  missing_iff _ _
example : tests check_34be0b939556_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第三条（节选）　县级以上人民政府发展改革等部门按照各自职责对本行政区域内的招标投标活动实施监督管理。
职责分工事项
-/
def check_d9776e78a871_3 : Rule := ⟨.allocated, "县级以上人民政府发展改革等部门", "对本行政区域内的招标投标活动实施监督管理"⟩
theorem rule_d9776e78a871_3 (x : Record) :
    assess check_d9776e78a871_3 x = .missing ↔
      x.inScope check_d9776e78a871_3.office check_d9776e78a871_3.matter = .yes ∧
      allocation check_d9776e78a871_3 x = .yes ∧ x.performed check_d9776e78a871_3.office check_d9776e78a871_3.matter = .no :=
  missing_iff _ _
example : tests check_d9776e78a871_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第八条（节选）　民政、人力资源社会保障等部门在各自的职责范围内，配合卫生健康行政部门做好母婴保健工作。
职责分工事项
-/
def check_6fb228e6e27c_8 : Rule := ⟨.allocated, "民政、人力资源社会保障等部门", "配合卫生健康行政部门做好母婴保健工作"⟩
theorem rule_6fb228e6e27c_8 (x : Record) :
    assess check_6fb228e6e27c_8 x = .missing ↔
      x.inScope check_6fb228e6e27c_8.office check_6fb228e6e27c_8.matter = .yes ∧
      allocation check_6fb228e6e27c_8 x = .yes ∧ x.performed check_6fb228e6e27c_8.office check_6fb228e6e27c_8.matter = .no :=
  missing_iff _ _
example : tests check_6fb228e6e27c_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第五条（节选）　县级以上人民政府发展改革、财政、生态环境、农业农村、林业草原、自然资源、交通运输、住房城乡建设等有关部门按照各自职责，依法做好相关的水土流失预防和治理工作。
职责分工事项
-/
def check_c2d07e3a94ca_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、财政、生态环境、农业农村、林业草原、自然资源、交通运输、住房城乡建设等有关部门", "依法做好相关的水土流失预防和治理工作"⟩
theorem rule_c2d07e3a94ca_5 (x : Record) :
    assess check_c2d07e3a94ca_5 x = .missing ↔
      x.inScope check_c2d07e3a94ca_5.office check_c2d07e3a94ca_5.matter = .yes ∧
      allocation check_c2d07e3a94ca_5 x = .yes ∧ x.performed check_c2d07e3a94ca_5.office check_c2d07e3a94ca_5.matter = .no :=
  missing_iff _ _
example : tests check_c2d07e3a94ca_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第六条（节选）　省人民政府水行政管理部门负责全省水资源的统一管理和监督工作。
直接负责事项
-/
def check_df3cae04d503_6 : Rule := ⟨.direct, "省人民政府水行政管理部门", "全省水资源的统一管理和监督工作"⟩
theorem rule_df3cae04d503_6 (x : Record) :
    assess check_df3cae04d503_6 x = .missing ↔
      x.inScope check_df3cae04d503_6.office check_df3cae04d503_6.matter = .yes ∧
      allocation check_df3cae04d503_6 x = .yes ∧ x.performed check_df3cae04d503_6.office check_df3cae04d503_6.matter = .no :=
  missing_iff _ _
example : tests check_df3cae04d503_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第二十九条（节选）　省人民政府发展改革和水行政管理部门负责全省水资源的宏观调配。
直接负责事项
-/
def check_df3cae04d503_29 : Rule := ⟨.direct, "省人民政府发展改革和水行政管理部门", "全省水资源的宏观调配"⟩
theorem rule_df3cae04d503_29 (x : Record) :
    assess check_df3cae04d503_29 x = .missing ↔
      x.inScope check_df3cae04d503_29.office check_df3cae04d503_29.matter = .yes ∧
      allocation check_df3cae04d503_29 x = .yes ∧ x.performed check_df3cae04d503_29.office check_df3cae04d503_29.matter = .no :=
  missing_iff _ _
example : tests check_df3cae04d503_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第三十三条（节选）　测绘行政主管部门负责本行政区域内地图、地图产品和地图市场的统一监督管理。
直接负责事项
-/
def check_21a7bf31c675_33 : Rule := ⟨.direct, "测绘行政主管部门", "本行政区域内地图、地图产品和地图市场的统一监督管理"⟩
theorem rule_21a7bf31c675_33 (x : Record) :
    assess check_21a7bf31c675_33 x = .missing ↔
      x.inScope check_21a7bf31c675_33.office check_21a7bf31c675_33.matter = .yes ∧
      allocation check_21a7bf31c675_33 x = .yes ∧ x.performed check_21a7bf31c675_33.office check_21a7bf31c675_33.matter = .no :=
  missing_iff _ _
example : tests check_21a7bf31c675_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第五条（节选）　省人民政府渔业行政主管部门负责全省渔业管理工作；
直接负责事项
-/
def check_a0f29f0a6fec_5 : Rule := ⟨.direct, "省人民政府渔业行政主管部门", "全省渔业管理工作"⟩
theorem rule_a0f29f0a6fec_5 (x : Record) :
    assess check_a0f29f0a6fec_5 x = .missing ↔
      x.inScope check_a0f29f0a6fec_5.office check_a0f29f0a6fec_5.matter = .yes ∧
      allocation check_a0f29f0a6fec_5 x = .yes ∧ x.performed check_a0f29f0a6fec_5.office check_a0f29f0a6fec_5.matter = .no :=
  missing_iff _ _
example : tests check_a0f29f0a6fec_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第七条（节选）　州、县级人民政府节能行政主管部门负责本行政区域内节能监督管理工作。
直接负责事项
-/
def check_c7cf16e358ea_7 : Rule := ⟨.direct, "州、县级人民政府节能行政主管部门", "本行政区域内节能监督管理工作"⟩
theorem rule_c7cf16e358ea_7 (x : Record) :
    assess check_c7cf16e358ea_7 x = .missing ↔
      x.inScope check_c7cf16e358ea_7.office check_c7cf16e358ea_7.matter = .yes ∧
      allocation check_c7cf16e358ea_7 x = .yes ∧ x.performed check_c7cf16e358ea_7.office check_c7cf16e358ea_7.matter = .no :=
  missing_iff _ _
example : tests check_c7cf16e358ea_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第五条（节选）　县级以上人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_066e86fbdc3a_5 : Rule := ⟨.direct, "县级以上人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_066e86fbdc3a_5 (x : Record) :
    assess check_066e86fbdc3a_5 x = .missing ↔
      x.inScope check_066e86fbdc3a_5.office check_066e86fbdc3a_5.matter = .yes ∧
      allocation check_066e86fbdc3a_5 x = .yes ∧ x.performed check_066e86fbdc3a_5.office check_066e86fbdc3a_5.matter = .no :=
  missing_iff _ _
example : tests check_066e86fbdc3a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第五条（节选）　省人民政府建设行政管理部门负责全省建筑市场的监督管理工作；
直接负责事项
-/
def check_37664d9b87a1_5 : Rule := ⟨.direct, "省人民政府建设行政管理部门", "全省建筑市场的监督管理工作"⟩
theorem rule_37664d9b87a1_5 (x : Record) :
    assess check_37664d9b87a1_5 x = .missing ↔
      x.inScope check_37664d9b87a1_5.office check_37664d9b87a1_5.matter = .yes ∧
      allocation check_37664d9b87a1_5 x = .yes ∧ x.performed check_37664d9b87a1_5.office check_37664d9b87a1_5.matter = .no :=
  missing_iff _ _
example : tests check_37664d9b87a1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第七条（节选）　省人民政府建设行政管理部门负责建设工程勘察、设计、施工和中介服务等单位资质的管理工作。
直接负责事项
-/
def check_37664d9b87a1_7 : Rule := ⟨.direct, "省人民政府建设行政管理部门", "建设工程勘察、设计、施工和中介服务等单位资质的管理工作"⟩
theorem rule_37664d9b87a1_7 (x : Record) :
    assess check_37664d9b87a1_7 x = .missing ↔
      x.inScope check_37664d9b87a1_7.office check_37664d9b87a1_7.matter = .yes ∧
      allocation check_37664d9b87a1_7 x = .yes ∧ x.performed check_37664d9b87a1_7.office check_37664d9b87a1_7.matter = .no :=
  missing_iff _ _
example : tests check_37664d9b87a1_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第五条（节选）　县级以上人民政府发展改革主管部门负责组织协调、监督管理本行政区域的循环经济发展工作。
直接负责事项
-/
def check_a8790f13aa39_5 : Rule := ⟨.direct, "县级以上人民政府发展改革主管部门", "组织协调、监督管理本行政区域的循环经济发展工作"⟩
theorem rule_a8790f13aa39_5 (x : Record) :
    assess check_a8790f13aa39_5 x = .missing ↔
      x.inScope check_a8790f13aa39_5.office check_a8790f13aa39_5.matter = .yes ∧
      allocation check_a8790f13aa39_5 x = .yes ∧ x.performed check_a8790f13aa39_5.office check_a8790f13aa39_5.matter = .no :=
  missing_iff _ _
example : tests check_a8790f13aa39_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第五条（节选）　县级以上人民政府文化和旅游主管部门负责本行政区域内旅游业的指导、协调、管理、监督及相关公共服务工作。
直接负责事项
-/
def check_6b7d01b36648_5 : Rule := ⟨.direct, "县级以上人民政府文化和旅游主管部门", "本行政区域内旅游业的指导、协调、管理、监督及相关公共服务工作"⟩
theorem rule_6b7d01b36648_5 (x : Record) :
    assess check_6b7d01b36648_5 x = .missing ↔
      x.inScope check_6b7d01b36648_5.office check_6b7d01b36648_5.matter = .yes ∧
      allocation check_6b7d01b36648_5 x = .yes ∧ x.performed check_6b7d01b36648_5.office check_6b7d01b36648_5.matter = .no :=
  missing_iff _ _
example : tests check_6b7d01b36648_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第三十六条（节选）　网信部门负责统筹协调未成年人网络保护工作。
直接负责事项
-/
def check_d6fcc620bbf9_36 : Rule := ⟨.direct, "网信部门", "统筹协调未成年人网络保护工作"⟩
theorem rule_d6fcc620bbf9_36 (x : Record) :
    assess check_d6fcc620bbf9_36 x = .missing ↔
      x.inScope check_d6fcc620bbf9_36.office check_d6fcc620bbf9_36.matter = .yes ∧
      allocation check_d6fcc620bbf9_36 x = .yes ∧ x.performed check_d6fcc620bbf9_36.office check_d6fcc620bbf9_36.matter = .no :=
  missing_iff _ _
example : tests check_d6fcc620bbf9_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第五条（节选）　县级以上人民政府民政部门负责指导本行政区域内村民委员会选举的日常工作。
直接负责事项
-/
def check_a93a589f7836_5 : Rule := ⟨.direct, "县级以上人民政府民政部门", "指导本行政区域内村民委员会选举的日常工作"⟩
theorem rule_a93a589f7836_5 (x : Record) :
    assess check_a93a589f7836_5 x = .missing ↔
      x.inScope check_a93a589f7836_5.office check_a93a589f7836_5.matter = .yes ∧
      allocation check_a93a589f7836_5 x = .yes ∧ x.performed check_a93a589f7836_5.office check_a93a589f7836_5.matter = .no :=
  missing_iff _ _
example : tests check_a93a589f7836_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第三十三条（节选）　农业农村、商务等部门按照各自职责依法向社会发布相关信息、提供资讯服务。
职责分工事项
-/
def check_bc22e5c01edd_33 : Rule := ⟨.allocated, "农业农村、商务等部门", "依法向社会发布相关信息、提供资讯服务"⟩
theorem rule_bc22e5c01edd_33 (x : Record) :
    assess check_bc22e5c01edd_33 x = .missing ↔
      x.inScope check_bc22e5c01edd_33.office check_bc22e5c01edd_33.matter = .yes ∧
      allocation check_bc22e5c01edd_33 x = .yes ∧ x.performed check_bc22e5c01edd_33.office check_bc22e5c01edd_33.matter = .no :=
  missing_iff _ _
example : tests check_bc22e5c01edd_33 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第三条（节选）　县级以上人民政府有关部门按照各自的职责，做好残疾人工作。
职责分工事项
-/
def check_73df013f4bfe_3 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好残疾人工作"⟩
theorem rule_73df013f4bfe_3 (x : Record) :
    assess check_73df013f4bfe_3 x = .missing ↔
      x.inScope check_73df013f4bfe_3.office check_73df013f4bfe_3.matter = .yes ∧
      allocation check_73df013f4bfe_3 x = .yes ∧ x.performed check_73df013f4bfe_3.office check_73df013f4bfe_3.matter = .no :=
  missing_iff _ _
example : tests check_73df013f4bfe_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第五条（节选）　省人民政府发展改革部门负责民用机场规划、建设、运营、管理等方面的组织协调工作；
直接负责事项
-/
def check_a87929740bc3_5 : Rule := ⟨.direct, "省人民政府发展改革部门", "民用机场规划、建设、运营、管理等方面的组织协调工作"⟩
theorem rule_a87929740bc3_5 (x : Record) :
    assess check_a87929740bc3_5 x = .missing ↔
      x.inScope check_a87929740bc3_5.office check_a87929740bc3_5.matter = .yes ∧
      allocation check_a87929740bc3_5 x = .yes ∧ x.performed check_a87929740bc3_5.office check_a87929740bc3_5.matter = .no :=
  missing_iff _ _
example : tests check_a87929740bc3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第六条（节选）　机场管理机构负责机场的安全运营和服务、公共秩序和场容环境等管理工作。
直接负责事项
-/
def check_a87929740bc3_6 : Rule := ⟨.direct, "机场管理机构", "机场的安全运营和服务、公共秩序和场容环境等管理工作"⟩
theorem rule_a87929740bc3_6 (x : Record) :
    assess check_a87929740bc3_6 x = .missing ↔
      x.inScope check_a87929740bc3_6.office check_a87929740bc3_6.matter = .yes ∧
      allocation check_a87929740bc3_6 x = .yes ∧ x.performed check_a87929740bc3_6.office check_a87929740bc3_6.matter = .no :=
  missing_iff _ _
example : tests check_a87929740bc3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第三十条（节选）　省气象主管机构负责飞机增雨（雪）作业区域和地面增雨（雪）、防雹布点、人工影响天气专用技术装备的管理和技术指导并开展作业效果评估。
直接负责事项
-/
def check_88d50fc3e043_30 : Rule := ⟨.direct, "省气象主管机构", "飞机增雨（雪）作业区域和地面增雨（雪）、防雹布点、人工影响天气专用技术装备的管理和技术指导并开展作业效果评估"⟩
theorem rule_88d50fc3e043_30 (x : Record) :
    assess check_88d50fc3e043_30 x = .missing ↔
      x.inScope check_88d50fc3e043_30.office check_88d50fc3e043_30.matter = .yes ∧
      allocation check_88d50fc3e043_30 x = .yes ∧ x.performed check_88d50fc3e043_30.office check_88d50fc3e043_30.matter = .no :=
  missing_iff _ _
example : tests check_88d50fc3e043_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第六条（节选）　县级以上气象主管机构负责本行政区域内气象灾害的监测、预报、预警、风险评估和气候可行性论证、雷电防护及人工影响天气等气象灾害防御工作。
直接负责事项
-/
def check_6da46b3c6fbf_6 : Rule := ⟨.direct, "县级以上气象主管机构", "本行政区域内气象灾害的监测、预报、预警、风险评估和气候可行性论证、雷电防护及人工影响天气等气象灾害防御工作"⟩
theorem rule_6da46b3c6fbf_6 (x : Record) :
    assess check_6da46b3c6fbf_6 x = .missing ↔
      x.inScope check_6da46b3c6fbf_6.office check_6da46b3c6fbf_6.matter = .yes ∧
      allocation check_6da46b3c6fbf_6 x = .yes ∧ x.performed check_6da46b3c6fbf_6.office check_6da46b3c6fbf_6.matter = .no :=
  missing_iff _ _
example : tests check_6da46b3c6fbf_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第四条（节选）　县级以上人民政府其他有关部门在各自职责范围内，依法做好消防工作。
职责分工事项
-/
def check_355d2b53d59e_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "依法做好消防工作"⟩
theorem rule_355d2b53d59e_4 (x : Record) :
    assess check_355d2b53d59e_4 x = .missing ↔
      x.inScope check_355d2b53d59e_4.office check_355d2b53d59e_4.matter = .yes ∧
      allocation check_355d2b53d59e_4 x = .yes ∧ x.performed check_355d2b53d59e_4.office check_355d2b53d59e_4.matter = .no :=
  missing_iff _ _
example : tests check_355d2b53d59e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第四条（节选）　县级以上人民政府发展改革、工业和信息化、公安、自然资源、住房和城乡建设、交通运输、水利、商务、市场监督管理、国防动员等部门应当在各自职责范围内，做好涉及国家安全事项的建设项目相关工作。
职责分工事项
-/
def check_74002ef5e9ea_4 : Rule := ⟨.allocated, "县级以上人民政府发展改革、工业和信息化、公安、自然资源、住房和城乡建设、交通运输、水利、商务、市场监督管理、国防动员等部门", "做好涉及国家安全事项的建设项目相关工作"⟩
theorem rule_74002ef5e9ea_4 (x : Record) :
    assess check_74002ef5e9ea_4 x = .missing ↔
      x.inScope check_74002ef5e9ea_4.office check_74002ef5e9ea_4.matter = .yes ∧
      allocation check_74002ef5e9ea_4 x = .yes ∧ x.performed check_74002ef5e9ea_4.office check_74002ef5e9ea_4.matter = .no :=
  missing_iff _ _
example : tests check_74002ef5e9ea_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第六条（节选）　县级以上人民政府能源主管部门负责本行政区域内清洁能源产业发展工作。
直接负责事项
-/
def check_949359fca10f_6 : Rule := ⟨.direct, "县级以上人民政府能源主管部门", "本行政区域内清洁能源产业发展工作"⟩
theorem rule_949359fca10f_6 (x : Record) :
    assess check_949359fca10f_6 x = .missing ↔
      x.inScope check_949359fca10f_6.office check_949359fca10f_6.matter = .yes ∧
      allocation check_949359fca10f_6 x = .yes ∧ x.performed check_949359fca10f_6.office check_949359fca10f_6.matter = .no :=
  missing_iff _ _
example : tests check_949359fca10f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第五条（节选）　省电信管理机构负责本行政区域内电信设施规划、建设与保护的组织协调和监督管理工作。
直接负责事项
-/
def check_78c568db1442_5 : Rule := ⟨.direct, "省电信管理机构", "本行政区域内电信设施规划、建设与保护的组织协调和监督管理工作"⟩
theorem rule_78c568db1442_5 (x : Record) :
    assess check_78c568db1442_5 x = .missing ↔
      x.inScope check_78c568db1442_5.office check_78c568db1442_5.matter = .yes ∧
      allocation check_78c568db1442_5 x = .yes ∧ x.performed check_78c568db1442_5.office check_78c568db1442_5.matter = .no :=
  missing_iff _ _
example : tests check_78c568db1442_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第五条（节选）　县级以上人民政府市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_f59bb485620d_5 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_f59bb485620d_5 (x : Record) :
    assess check_f59bb485620d_5 x = .missing ↔
      x.inScope check_f59bb485620d_5.office check_f59bb485620d_5.matter = .yes ∧
      allocation check_f59bb485620d_5 x = .yes ∧ x.performed check_f59bb485620d_5.office check_f59bb485620d_5.matter = .no :=
  missing_iff _ _
example : tests check_f59bb485620d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内畜禽屠宰监督管理工作。
直接负责事项
-/
def check_0c10d2f0eeb1_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内畜禽屠宰监督管理工作"⟩
theorem rule_0c10d2f0eeb1_5 (x : Record) :
    assess check_0c10d2f0eeb1_5 x = .missing ↔
      x.inScope check_0c10d2f0eeb1_5.office check_0c10d2f0eeb1_5.matter = .yes ∧
      allocation check_0c10d2f0eeb1_5 x = .yes ∧ x.performed check_0c10d2f0eeb1_5.office check_0c10d2f0eeb1_5.matter = .no :=
  missing_iff _ _
example : tests check_0c10d2f0eeb1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第六条（节选）　县级以上人民政府工业和信息化主管部门负责本行政区域内盐湖产业高质量发展的指导协调、监督管理等工作。
直接负责事项
-/
def check_39a728ffefc6_6 : Rule := ⟨.direct, "县级以上人民政府工业和信息化主管部门", "本行政区域内盐湖产业高质量发展的指导协调、监督管理等工作"⟩
theorem rule_39a728ffefc6_6 (x : Record) :
    assess check_39a728ffefc6_6 x = .missing ↔
      x.inScope check_39a728ffefc6_6.office check_39a728ffefc6_6.matter = .yes ∧
      allocation check_39a728ffefc6_6 x = .yes ∧ x.performed check_39a728ffefc6_6.office check_39a728ffefc6_6.matter = .no :=
  missing_iff _ _
example : tests check_39a728ffefc6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第五条（节选）　州（市）、县（区）人民政府科学技术行政部门负责本行政区域内的科学技术进步工作。
直接负责事项
-/
def check_522700cae99f_5 : Rule := ⟨.direct, "州（市）、县（区）人民政府科学技术行政部门", "本行政区域内的科学技术进步工作"⟩
theorem rule_522700cae99f_5 (x : Record) :
    assess check_522700cae99f_5 x = .missing ↔
      x.inScope check_522700cae99f_5.office check_522700cae99f_5.matter = .yes ∧
      allocation check_522700cae99f_5 x = .yes ∧ x.performed check_522700cae99f_5.office check_522700cae99f_5.matter = .no :=
  missing_iff _ _
example : tests check_522700cae99f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2a62d1a4cdf
原文节选
第四条（节选）　县级以上人民政府其他有关部门在各自职责范围内做好统计相关工作。
职责分工事项
-/
def check_2cfdc4feda78_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好统计相关工作"⟩
theorem rule_2cfdc4feda78_4 (x : Record) :
    assess check_2cfdc4feda78_4 x = .missing ↔
      x.inScope check_2cfdc4feda78_4.office check_2cfdc4feda78_4.matter = .yes ∧
      allocation check_2cfdc4feda78_4 x = .yes ∧ x.performed check_2cfdc4feda78_4.office check_2cfdc4feda78_4.matter = .no :=
  missing_iff _ _
example : tests check_2cfdc4feda78_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第四条（节选）　林业草原行政主管部门负责绿化的监督管理工作。
直接负责事项
-/
def check_485e4db4bdc5_4 : Rule := ⟨.direct, "林业草原行政主管部门", "绿化的监督管理工作"⟩
theorem rule_485e4db4bdc5_4 (x : Record) :
    assess check_485e4db4bdc5_4 x = .missing ↔
      x.inScope check_485e4db4bdc5_4.office check_485e4db4bdc5_4.matter = .yes ∧
      allocation check_485e4db4bdc5_4 x = .yes ∧ x.performed check_485e4db4bdc5_4.office check_485e4db4bdc5_4.matter = .no :=
  missing_iff _ _
example : tests check_485e4db4bdc5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第四条（节选）　县级以上人民政府的财政部门负责同级执法机关罚没收入的票据管理和财务结算工作。
直接负责事项
-/
def check_0ae117306670_4 : Rule := ⟨.direct, "县级以上人民政府的财政部门", "同级执法机关罚没收入的票据管理和财务结算工作"⟩
theorem rule_0ae117306670_4 (x : Record) :
    assess check_0ae117306670_4 x = .missing ↔
      x.inScope check_0ae117306670_4.office check_0ae117306670_4.matter = .yes ∧
      allocation check_0ae117306670_4 x = .yes ∧ x.performed check_0ae117306670_4.office check_0ae117306670_4.matter = .no :=
  missing_iff _ _
example : tests check_0ae117306670_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第四条（节选）　监察、财政、人事、审计等部门在各自职责范围内，配合机构编制工作部门进行机构编制管理和监督工作。
职责分工事项
-/
def check_889904a46535_4 : Rule := ⟨.allocated, "监察、财政、人事、审计等部门", "配合机构编制工作部门进行机构编制管理和监督工作"⟩
theorem rule_889904a46535_4 (x : Record) :
    assess check_889904a46535_4 x = .missing ↔
      x.inScope check_889904a46535_4.office check_889904a46535_4.matter = .yes ∧
      allocation check_889904a46535_4 x = .yes ∧ x.performed check_889904a46535_4.office check_889904a46535_4.matter = .no :=
  missing_iff _ _
example : tests check_889904a46535_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第二十四条（节选）　机构编制工作部门负责本级和下级行政机构设置和编制执行情况的监督检查。
直接负责事项
-/
def check_889904a46535_24 : Rule := ⟨.direct, "机构编制工作部门", "本级和下级行政机构设置和编制执行情况的监督检查"⟩
theorem rule_889904a46535_24 (x : Record) :
    assess check_889904a46535_24 x = .missing ↔
      x.inScope check_889904a46535_24.office check_889904a46535_24.matter = .yes ∧
      allocation check_889904a46535_24 x = .yes ∧ x.performed check_889904a46535_24.office check_889904a46535_24.matter = .no :=
  missing_iff _ _
example : tests check_889904a46535_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第三条（节选）　省邮政管理部门负责全省邮政普遍服务和邮政市场的监督管理。
直接负责事项
-/
def check_66dc5d6ff3a0_3 : Rule := ⟨.direct, "省邮政管理部门", "全省邮政普遍服务和邮政市场的监督管理"⟩
theorem rule_66dc5d6ff3a0_3 (x : Record) :
    assess check_66dc5d6ff3a0_3 x = .missing ↔
      x.inScope check_66dc5d6ff3a0_3.office check_66dc5d6ff3a0_3.matter = .yes ∧
      allocation check_66dc5d6ff3a0_3 x = .yes ∧ x.performed check_66dc5d6ff3a0_3.office check_66dc5d6ff3a0_3.matter = .no :=
  missing_iff _ _
example : tests check_66dc5d6ff3a0_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第十五条（节选）　省地震工作主管部门负责全省地震预警系统建设、运行及其信息发布等地震预警相关活动的管理工作。
直接负责事项
-/
def check_53400582515a_15 : Rule := ⟨.direct, "省地震工作主管部门", "全省地震预警系统建设、运行及其信息发布等地震预警相关活动的管理工作"⟩
theorem rule_53400582515a_15 (x : Record) :
    assess check_53400582515a_15 x = .missing ↔
      x.inScope check_53400582515a_15.office check_53400582515a_15.matter = .yes ∧
      allocation check_53400582515a_15 x = .yes ∧ x.performed check_53400582515a_15.office check_53400582515a_15.matter = .no :=
  missing_iff _ _
example : tests check_53400582515a_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第二十八条（节选）　县级以上地震工作主管部门负责本行政区域内建设工程地震安全性评价工作的监督管理。
直接负责事项
-/
def check_53400582515a_28 : Rule := ⟨.direct, "县级以上地震工作主管部门", "本行政区域内建设工程地震安全性评价工作的监督管理"⟩
theorem rule_53400582515a_28 (x : Record) :
    assess check_53400582515a_28 x = .missing ↔
      x.inScope check_53400582515a_28.office check_53400582515a_28.matter = .yes ∧
      allocation check_53400582515a_28 x = .yes ∧ x.performed check_53400582515a_28.office check_53400582515a_28.matter = .no :=
  missing_iff _ _
example : tests check_53400582515a_28 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第五条（节选）　监察、审计机关和价格等有关部门按照各自职责，负责非税收入的相关工作。
职责分工事项
-/
def check_a90a90ede142_5 : Rule := ⟨.allocated, "监察、审计机关和价格等有关部门", "负责非税收入的相关工作"⟩
theorem rule_a90a90ede142_5 (x : Record) :
    assess check_a90a90ede142_5 x = .missing ↔
      x.inScope check_a90a90ede142_5.office check_a90a90ede142_5.matter = .yes ∧
      allocation check_a90a90ede142_5 x = .yes ∧ x.performed check_a90a90ede142_5.office check_a90a90ede142_5.matter = .no :=
  missing_iff _ _
example : tests check_a90a90ede142_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第七条（节选）　县级以上人民政府水行政主管部门负责对本行政区域内饮用水水源的统一管理和监督工作。
直接负责事项
-/
def check_138ffd036f79_7 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "对本行政区域内饮用水水源的统一管理和监督工作"⟩
theorem rule_138ffd036f79_7 (x : Record) :
    assess check_138ffd036f79_7 x = .missing ↔
      x.inScope check_138ffd036f79_7.office check_138ffd036f79_7.matter = .yes ∧
      allocation check_138ffd036f79_7 x = .yes ∧ x.performed check_138ffd036f79_7.office check_138ffd036f79_7.matter = .no :=
  missing_iff _ _
example : tests check_138ffd036f79_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第三十一条（节选）　生态环境、水行政主管部门应当按照各自职责定期对饮用水水源进行监测；
职责分工事项
-/
def check_138ffd036f79_31 : Rule := ⟨.allocated, "生态环境、水行政主管部门", "定期对饮用水水源进行监测"⟩
theorem rule_138ffd036f79_31 (x : Record) :
    assess check_138ffd036f79_31 x = .missing ↔
      x.inScope check_138ffd036f79_31.office check_138ffd036f79_31.matter = .yes ∧
      allocation check_138ffd036f79_31 x = .yes ∧ x.performed check_138ffd036f79_31.office check_138ffd036f79_31.matter = .no :=
  missing_iff _ _
example : tests check_138ffd036f79_31 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第六条（节选）　县级以上人民政府住房和城乡建设主管部门负责本行政区域内高原美丽城镇建设的组织协调、统筹推进和督导检查等管理工作。
直接负责事项
-/
def check_c25e3eea7ada_6 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "本行政区域内高原美丽城镇建设的组织协调、统筹推进和督导检查等管理工作"⟩
theorem rule_c25e3eea7ada_6 (x : Record) :
    assess check_c25e3eea7ada_6 x = .missing ↔
      x.inScope check_c25e3eea7ada_6.office check_c25e3eea7ada_6.matter = .yes ∧
      allocation check_c25e3eea7ada_6 x = .yes ∧ x.performed check_c25e3eea7ada_6.office check_c25e3eea7ada_6.matter = .no :=
  missing_iff _ _
example : tests check_c25e3eea7ada_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
