import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第十二条（节选）　供热企业应当实行热源、管网、换热站经营管理一体化，
正向行为及其限定核对
-/
def check_48a761f06ac4_12 : Rule :=
  ⟨"供热企业", .duty, none, "实行", "热源、管网、换热站经营管理一体化"⟩
theorem rule_48a761f06ac4_12 (e : Evidence) :
    review check_48a761f06ac4_12 e = .fulfilled ∨ review check_48a761f06ac4_12 e = .exercised ∨
      review check_48a761f06ac4_12 e = .prohibited ↔ occurred check_48a761f06ac4_12 e :=
  event_iff check_48a761f06ac4_12 e
example : tests check_48a761f06ac4_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第四条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_a839ff582847_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_a839ff582847_4 (e : Evidence) :
    review check_a839ff582847_4 e = .fulfilled ∨ review check_a839ff582847_4 e = .exercised ∨
      review check_a839ff582847_4 e = .prohibited ↔ occurred check_a839ff582847_4 e :=
  event_iff check_a839ff582847_4 e
example : tests check_a839ff582847_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第五十七条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_a839ff582847_57 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_a839ff582847_57 (e : Evidence) :
    review check_a839ff582847_57 e = .fulfilled ∨ review check_a839ff582847_57 e = .exercised ∨
      review check_a839ff582847_57 e = .prohibited ↔ occurred check_a839ff582847_57 e :=
  event_iff check_a839ff582847_57 e
example : tests check_a839ff582847_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第四十四条（节选）　建设工程开工前和基础垫层完成后，建设单位或者个人应当委托具备相应资质的规划技术服务单位分别进行验线，
正向行为及其限定核对
-/
def check_d85671a16a8c_44 : Rule :=
  ⟨"建设工程开工前和基础垫层完成后，建设单位或者个人", .duty, none, "委托", "具备相应资质的规划技术服务单位分别进行验线"⟩
theorem rule_d85671a16a8c_44 (e : Evidence) :
    review check_d85671a16a8c_44 e = .fulfilled ∨ review check_d85671a16a8c_44 e = .exercised ∨
      review check_d85671a16a8c_44 e = .prohibited ↔ occurred check_d85671a16a8c_44 e :=
  event_iff check_d85671a16a8c_44 e
example : tests check_d85671a16a8c_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第十七条（节选）　在城镇建（构）筑物外立面或者顶部架设管线，安装窗栏、太阳能热水器、空调外机、防盗网等设施设备，应当符合城镇容貌标准，
正向行为及其限定核对
-/
def check_0321c164980a_17 : Rule :=
  ⟨"在城镇建（构）筑物外立面或者顶部架设管线，安装窗栏、太阳能热水器、空调外机、防盗网等设施设备，", .duty, none, "符合", "城镇容貌标准"⟩
theorem rule_0321c164980a_17 (e : Evidence) :
    review check_0321c164980a_17 e = .fulfilled ∨ review check_0321c164980a_17 e = .exercised ∨
      review check_0321c164980a_17 e = .prohibited ↔ occurred check_0321c164980a_17 e :=
  event_iff check_0321c164980a_17 e
example : tests check_0321c164980a_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第三十八条（节选）　市人民代表大会常务委员会、市人民政府应当加强涉农法规、规章的立法以及立法后评估工作，
正向行为及其限定核对
-/
def check_a625f311ba97_38 : Rule :=
  ⟨"市人民代表大会常务委员会、市人民政府", .duty, none, "加强", "涉农法规、规章的立法以及立法后评估工作"⟩
theorem rule_a625f311ba97_38 (e : Evidence) :
    review check_a625f311ba97_38 e = .fulfilled ∨ review check_a625f311ba97_38 e = .exercised ∨
      review check_a625f311ba97_38 e = .prohibited ↔ occurred check_a625f311ba97_38 e :=
  event_iff check_a625f311ba97_38 e
example : tests check_a625f311ba97_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第十条（节选）　海绵城市的规划和建设应当尊重城市自然地形地貌和天然水系，
正向行为及其限定核对
-/
def check_8e079a8d6a6a_10 : Rule :=
  ⟨"海绵城市的规划和建设", .duty, none, "尊重", "城市自然地形地貌和天然水系"⟩
theorem rule_8e079a8d6a6a_10 (e : Evidence) :
    review check_8e079a8d6a6a_10 e = .fulfilled ∨ review check_8e079a8d6a6a_10 e = .exercised ∨
      review check_8e079a8d6a6a_10 e = .prohibited ↔ occurred check_8e079a8d6a6a_10 e :=
  event_iff check_8e079a8d6a6a_10 e
example : tests check_8e079a8d6a6a_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第十一条（节选）　编制国土空间总体规划，应当贯彻海绵城市理念，
正向行为及其限定核对
-/
def check_8e079a8d6a6a_11 : Rule :=
  ⟨"编制国土空间总体规划，", .duty, none, "贯彻", "海绵城市理念"⟩
theorem rule_8e079a8d6a6a_11 (e : Evidence) :
    review check_8e079a8d6a6a_11 e = .fulfilled ∨ review check_8e079a8d6a6a_11 e = .exercised ∨
      review check_8e079a8d6a6a_11 e = .prohibited ↔ occurred check_8e079a8d6a6a_11 e :=
  event_iff check_8e079a8d6a6a_11 e
example : tests check_8e079a8d6a6a_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第二十四条（节选）　血站在采供血业务活动中的所有收入，全部用于献血事业发展，不得挪作他用。
禁止行为与对象同案核对
-/
def check_ac1a5c626e46_24 : Rule :=
  ⟨"血站在采供血业务活动中的所有收入，全部用于献血事业发展，", .ban, none, "挪作", "他用"⟩
theorem rule_ac1a5c626e46_24 (e : Evidence) :
    review check_ac1a5c626e46_24 e = .fulfilled ∨ review check_ac1a5c626e46_24 e = .exercised ∨
      review check_ac1a5c626e46_24 e = .prohibited ↔ occurred check_ac1a5c626e46_24 e :=
  event_iff check_ac1a5c626e46_24 e
example : tests check_ac1a5c626e46_24 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第二十六条（节选）　献血工作情况应当纳入文明县（区）、文明村镇、文明社区、文明单位的考核指标体系。
正向行为及其限定核对
-/
def check_ac1a5c626e46_26 : Rule :=
  ⟨"献血工作情况", .duty, none, "纳入", "文明县（区）、文明村镇、文明社区、文明单位的考核指标体系"⟩
theorem rule_ac1a5c626e46_26 (e : Evidence) :
    review check_ac1a5c626e46_26 e = .fulfilled ∨ review check_ac1a5c626e46_26 e = .exercised ∨
      review check_ac1a5c626e46_26 e = .prohibited ↔ occurred check_ac1a5c626e46_26 e :=
  event_iff check_ac1a5c626e46_26 e
example : tests check_ac1a5c626e46_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第三十一条（节选）　传承与弘扬沂蒙精神应当尊重历史史实，
正向行为及其限定核对
-/
def check_8f262eb76525_31 : Rule :=
  ⟨"传承与弘扬沂蒙精神", .duty, none, "尊重", "历史史实"⟩
theorem rule_8f262eb76525_31 (e : Evidence) :
    review check_8f262eb76525_31 e = .fulfilled ∨ review check_8f262eb76525_31 e = .exercised ∨
      review check_8f262eb76525_31 e = .prohibited ↔ occurred check_8f262eb76525_31 e :=
  event_iff check_8f262eb76525_31 e
example : tests check_8f262eb76525_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第三十九条（节选）　任何单位和个人都应当自觉维护村容村貌，
正向行为及其限定核对
-/
def check_43f16a4da418_39 : Rule :=
  ⟨"任何单位和个人都", .duty, (some "自觉"), "维护", "村容村貌"⟩
theorem rule_43f16a4da418_39 (e : Evidence) :
    review check_43f16a4da418_39 e = .fulfilled ∨ review check_43f16a4da418_39 e = .exercised ∨
      review check_43f16a4da418_39 e = .prohibited ↔ occurred check_43f16a4da418_39 e :=
  event_iff check_43f16a4da418_39 e
example : tests check_43f16a4da418_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
