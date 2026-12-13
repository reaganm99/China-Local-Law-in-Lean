import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第十九条（节选）　传统街巷界面应当保持历史延续和展现传统风貌，
正向行为及其限定核对
-/
def check_f0485f73fb01_19 : Rule :=
  ⟨"传统街巷界面", .duty, none, "保持", "历史延续和展现传统风貌"⟩
theorem rule_f0485f73fb01_19 (e : Evidence) :
    review check_f0485f73fb01_19 e = .fulfilled ∨ review check_f0485f73fb01_19 e = .exercised ∨
      review check_f0485f73fb01_19 e = .prohibited ↔ occurred check_f0485f73fb01_19 e :=
  event_iff check_f0485f73fb01_19 e
example : tests check_f0485f73fb01_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第五十五条（节选）　市、县级市（区）人民政府及其有关部门应当适应人工智能技术、产业、业态、模式快速迭代的特点，
正向行为及其限定核对
-/
def check_0bcad175eeac_55 : Rule :=
  ⟨"市、县级市（区）人民政府及其有关部门", .duty, none, "适应", "人工智能技术、产业、业态、模式快速迭代的特点"⟩
theorem rule_0bcad175eeac_55 (e : Evidence) :
    review check_0bcad175eeac_55 e = .fulfilled ∨ review check_0bcad175eeac_55 e = .exercised ∨
      review check_0bcad175eeac_55 e = .prohibited ↔ occurred check_0bcad175eeac_55 e :=
  event_iff check_0bcad175eeac_55 e
example : tests check_0bcad175eeac_55 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第二十四条（节选）　对在代表议案提出、处理、办理工作中表现突出的单位和个人，常务委员会可以予以表扬与宣传。
可选行为及其限定核对
-/
def check_7041f0cb600a_24 : Rule :=
  ⟨"对在代表议案提出、处理、办理工作中表现突出的单位和个人，常务委员会", .option, none, "予以", "表扬与宣传"⟩
theorem rule_7041f0cb600a_24 (e : Evidence) :
    review check_7041f0cb600a_24 e = .fulfilled ∨ review check_7041f0cb600a_24 e = .exercised ∨
      review check_7041f0cb600a_24 e = .prohibited ↔ occurred check_7041f0cb600a_24 e :=
  event_iff check_7041f0cb600a_24 e
example : tests check_7041f0cb600a_24 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第三条（节选）　物业管理应当符合节约资源、保护生态环境、彰显江南文化、倡导文明新风的要求，
正向行为及其限定核对
-/
def check_fe2ad679a073_3 : Rule :=
  ⟨"物业管理", .duty, none, "符合", "节约资源、保护生态环境、彰显江南文化、倡导文明新风的要求"⟩
theorem rule_fe2ad679a073_3 (e : Evidence) :
    review check_fe2ad679a073_3 e = .fulfilled ∨ review check_fe2ad679a073_3 e = .exercised ∨
      review check_fe2ad679a073_3 e = .prohibited ↔ occurred check_fe2ad679a073_3 e :=
  event_iff check_fe2ad679a073_3 e
example : tests check_fe2ad679a073_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第五条（节选）　船舶、浮动设施、船员应当具备法律、法规规定的条件，
正向行为及其限定核对
-/
def check_633b3e8c3d07_5 : Rule :=
  ⟨"船舶、浮动设施、船员", .duty, none, "具备", "法律、法规规定的条件"⟩
theorem rule_633b3e8c3d07_5 (e : Evidence) :
    review check_633b3e8c3d07_5 e = .fulfilled ∨ review check_633b3e8c3d07_5 e = .exercised ∨
      review check_633b3e8c3d07_5 e = .prohibited ↔ occurred check_633b3e8c3d07_5 e :=
  event_iff check_633b3e8c3d07_5 e
example : tests check_633b3e8c3d07_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第三十五条（节选）　遇险现场和附近的船舶、浮动设施、防治污染设备、人员，应当服从水上搜救中心的统一调度指挥。
正向行为及其限定核对
-/
def check_633b3e8c3d07_35 : Rule :=
  ⟨"遇险现场和附近的船舶、浮动设施、防治污染设备、人员，", .duty, none, "服从", "水上搜救中心的统一调度指挥"⟩
theorem rule_633b3e8c3d07_35 (e : Evidence) :
    review check_633b3e8c3d07_35 e = .fulfilled ∨ review check_633b3e8c3d07_35 e = .exercised ∨
      review check_633b3e8c3d07_35 e = .prohibited ↔ occurred check_633b3e8c3d07_35 e :=
  event_iff check_633b3e8c3d07_35 e
example : tests check_633b3e8c3d07_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第四条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_7b2fa61a8f39_4 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_7b2fa61a8f39_4 (e : Evidence) :
    review check_7b2fa61a8f39_4 e = .fulfilled ∨ review check_7b2fa61a8f39_4 e = .exercised ∨
      review check_7b2fa61a8f39_4 e = .prohibited ↔ occurred check_7b2fa61a8f39_4 e :=
  event_iff check_7b2fa61a8f39_4 e
example : tests check_7b2fa61a8f39_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第五条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_7b2fa61a8f39_5 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_7b2fa61a8f39_5 (e : Evidence) :
    review check_7b2fa61a8f39_5 e = .fulfilled ∨ review check_7b2fa61a8f39_5 e = .exercised ∨
      review check_7b2fa61a8f39_5 e = .prohibited ↔ occurred check_7b2fa61a8f39_5 e :=
  event_iff check_7b2fa61a8f39_5 e
example : tests check_7b2fa61a8f39_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第八条（节选）　立法应当适应改革需要，
正向行为及其限定核对
-/
def check_7b2fa61a8f39_8 : Rule :=
  ⟨"立法", .duty, none, "适应", "改革需要"⟩
theorem rule_7b2fa61a8f39_8 (e : Evidence) :
    review check_7b2fa61a8f39_8 e = .fulfilled ∨ review check_7b2fa61a8f39_8 e = .exercised ∨
      review check_7b2fa61a8f39_8 e = .prohibited ↔ occurred check_7b2fa61a8f39_8 e :=
  event_iff check_7b2fa61a8f39_8 e
example : tests check_7b2fa61a8f39_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第十四条（节选）　各类建（构）筑物及其附属设施应当保持整洁、美观，
正向行为及其限定核对
-/
def check_de15729894bf_14 : Rule :=
  ⟨"各类建（构）筑物及其附属设施", .duty, none, "保持", "整洁、美观"⟩
theorem rule_de15729894bf_14 (e : Evidence) :
    review check_de15729894bf_14 e = .fulfilled ∨ review check_de15729894bf_14 e = .exercised ∨
      review check_de15729894bf_14 e = .prohibited ↔ occurred check_de15729894bf_14 e :=
  event_iff check_de15729894bf_14 e
example : tests check_de15729894bf_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第十一条（节选）　城市住宅区、旧城改造区、开发区等区域的配套市政设施及其与外部市政设施衔接部分，应当纳入该区域的开发建设计划。
正向行为及其限定核对
-/
def check_8cac99031325_11 : Rule :=
  ⟨"城市住宅区、旧城改造区、开发区等区域的配套市政设施及其与外部市政设施衔接部分，", .duty, none, "纳入", "该区域的开发建设计划"⟩
theorem rule_8cac99031325_11 (e : Evidence) :
    review check_8cac99031325_11 e = .fulfilled ∨ review check_8cac99031325_11 e = .exercised ∨
      review check_8cac99031325_11 e = .prohibited ↔ occurred check_8cac99031325_11 e :=
  event_iff check_8cac99031325_11 e
example : tests check_8cac99031325_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第三十八条（节选）　城市新建、改建、扩建项目的功能照明装灯率应当达到百分之百，
正向行为及其限定核对
-/
def check_8cac99031325_38 : Rule :=
  ⟨"城市新建、改建、扩建项目的功能照明装灯率", .duty, none, "达到", "百分之百"⟩
theorem rule_8cac99031325_38 (e : Evidence) :
    review check_8cac99031325_38 e = .fulfilled ∨ review check_8cac99031325_38 e = .exercised ∨
      review check_8cac99031325_38 e = .prohibited ↔ occurred check_8cac99031325_38 e :=
  event_iff check_8cac99031325_38 e
example : tests check_8cac99031325_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第十条（节选）　在本市行政区域内居住、工作、学习、旅游以及从事其他活动的个人，应当自觉遵守文明行为规范，
正向行为及其限定核对
-/
def check_92cac1c3cecb_10 : Rule :=
  ⟨"在本市行政区域内居住、工作、学习、旅游以及从事其他活动的个人，", .duty, (some "自觉"), "遵守", "文明行为规范"⟩
theorem rule_92cac1c3cecb_10 (e : Evidence) :
    review check_92cac1c3cecb_10 e = .fulfilled ∨ review check_92cac1c3cecb_10 e = .exercised ∨
      review check_92cac1c3cecb_10 e = .prohibited ↔ occurred check_92cac1c3cecb_10 e :=
  event_iff check_92cac1c3cecb_10 e
example : tests check_92cac1c3cecb_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第二十条（节选）　市、县级市（区）人民政府在城市规划建设中应当使用符合国家和省标准的交通、旅游、市政服务等公共信息图形符号和语言标识。
正向行为及其限定核对
-/
def check_9154d71e5356_20 : Rule :=
  ⟨"市、县级市（区）人民政府在城市规划建设中", .duty, none, "使用", "符合国家和省标准的交通、旅游、市政服务等公共信息图形符号和语言标识"⟩
theorem rule_9154d71e5356_20 (e : Evidence) :
    review check_9154d71e5356_20 e = .fulfilled ∨ review check_9154d71e5356_20 e = .exercised ∨
      review check_9154d71e5356_20 e = .prohibited ↔ occurred check_9154d71e5356_20 e :=
  event_iff check_9154d71e5356_20 e
example : tests check_9154d71e5356_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第三十六条（节选）　旅游者应当自觉遵守有关安全规定，
正向行为及其限定核对
-/
def check_9154d71e5356_36 : Rule :=
  ⟨"旅游者", .duty, (some "自觉"), "遵守", "有关安全规定"⟩
theorem rule_9154d71e5356_36 (e : Evidence) :
    review check_9154d71e5356_36 e = .fulfilled ∨ review check_9154d71e5356_36 e = .exercised ∨
      review check_9154d71e5356_36 e = .prohibited ↔ occurred check_9154d71e5356_36 e :=
  event_iff check_9154d71e5356_36 e
example : tests check_9154d71e5356_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第二十六条（节选）　市、县级市（区）人民政府应当支持各类创新主体，
正向行为及其限定核对
-/
def check_89dce6e46fe9_26 : Rule :=
  ⟨"市、县级市（区）人民政府", .duty, none, "支持", "各类创新主体"⟩
theorem rule_89dce6e46fe9_26 (e : Evidence) :
    review check_89dce6e46fe9_26 e = .fulfilled ∨ review check_89dce6e46fe9_26 e = .exercised ∨
      review check_89dce6e46fe9_26 e = .prohibited ↔ occurred check_89dce6e46fe9_26 e :=
  event_iff check_89dce6e46fe9_26 e
example : tests check_89dce6e46fe9_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第六条（节选）　全社会应当尊重精神卫生从业人员。
正向行为及其限定核对
-/
def check_d5bf01dbb330_6 : Rule :=
  ⟨"全社会", .duty, none, "尊重", "精神卫生从业人员"⟩
theorem rule_d5bf01dbb330_6 (e : Evidence) :
    review check_d5bf01dbb330_6 e = .fulfilled ∨ review check_d5bf01dbb330_6 e = .exercised ∨
      review check_d5bf01dbb330_6 e = .prohibited ↔ occurred check_d5bf01dbb330_6 e :=
  event_iff check_d5bf01dbb330_6 e
example : tests check_d5bf01dbb330_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第二十四条（节选）　广播、电视、报刊、互联网等媒体应当宣传正确的终身学习知识，
正向行为及其限定核对
-/
def check_20e22f94e454_24 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体", .duty, none, "宣传", "正确的终身学习知识"⟩
theorem rule_20e22f94e454_24 (e : Evidence) :
    review check_20e22f94e454_24 e = .fulfilled ∨ review check_20e22f94e454_24 e = .exercised ∨
      review check_20e22f94e454_24 e = .prohibited ↔ occurred check_20e22f94e454_24 e :=
  event_iff check_20e22f94e454_24 e
example : tests check_20e22f94e454_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第二十三条（节选）　以水为主要原料生产饮料、饮用水等产品的企业，应当采用节约用水生产工艺、技术和设备，
正向行为及其限定核对
-/
def check_768ada05973f_23 : Rule :=
  ⟨"以水为主要原料生产饮料、饮用水等产品的企业，", .duty, none, "采用", "节约用水生产工艺、技术和设备"⟩
theorem rule_768ada05973f_23 (e : Evidence) :
    review check_768ada05973f_23 e = .fulfilled ∨ review check_768ada05973f_23 e = .exercised ∨
      review check_768ada05973f_23 e = .prohibited ↔ occurred check_768ada05973f_23 e :=
  event_iff check_768ada05973f_23 e
example : tests check_768ada05973f_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第三条（节选）　本市道路交通安全管理应当符合现代国际大都市、国家历史文化名城的特点；
正向行为及其限定核对
-/
def check_8c99fac24514_3 : Rule :=
  ⟨"本市道路交通安全管理", .duty, none, "符合", "现代国际大都市、国家历史文化名城的特点"⟩
theorem rule_8c99fac24514_3 (e : Evidence) :
    review check_8c99fac24514_3 e = .fulfilled ∨ review check_8c99fac24514_3 e = .exercised ∨
      review check_8c99fac24514_3 e = .prohibited ↔ occurred check_8c99fac24514_3 e :=
  event_iff check_8c99fac24514_3 e
example : tests check_8c99fac24514_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第二十条（节选）　取得初级职称、国家四级职业资格（中级工）或者达到同等技艺水平的学艺者，文化主管部门应当给予专项资助。
正向行为及其限定核对
-/
def check_188240b1d970_20 : Rule :=
  ⟨"取得初级职称、国家四级职业资格（中级工）或者达到同等技艺水平的学艺者，文化主管部门", .duty, none, "给予", "专项资助"⟩
theorem rule_188240b1d970_20 (e : Evidence) :
    review check_188240b1d970_20 e = .fulfilled ∨ review check_188240b1d970_20 e = .exercised ∨
      review check_188240b1d970_20 e = .prohibited ↔ occurred check_188240b1d970_20 e :=
  event_iff check_188240b1d970_20 e
example : tests check_188240b1d970_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
