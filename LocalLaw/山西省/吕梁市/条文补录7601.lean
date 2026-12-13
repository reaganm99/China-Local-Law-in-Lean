import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第二十七条（节选）　政府投资建设实行收费管理的公共停车设施和路内停车泊位的所得收入，应当纳入政府非税收入，
正向行为及其限定核对
-/
def check_c0ab153d938a_27 : Rule :=
  ⟨"政府投资建设实行收费管理的公共停车设施和路内停车泊位的所得收入，", .duty, none, "纳入", "政府非税收入"⟩
theorem rule_c0ab153d938a_27 (e : Evidence) :
    review check_c0ab153d938a_27 e = .fulfilled ∨ review check_c0ab153d938a_27 e = .exercised ∨
      review check_c0ab153d938a_27 e = .prohibited ↔ occurred check_c0ab153d938a_27 e :=
  event_iff check_c0ab153d938a_27 e
example : tests check_c0ab153d938a_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文节选
第十二条（节选）　城市道路挖掘的单位或者个人应当委托具有市政工程施工相应资质的施工单位，
正向行为及其限定核对
-/
def check_05e8330a2d58_12 : Rule :=
  ⟨"城市道路挖掘的单位或者个人", .duty, none, "委托", "具有市政工程施工相应资质的施工单位"⟩
theorem rule_05e8330a2d58_12 (e : Evidence) :
    review check_05e8330a2d58_12 e = .fulfilled ∨ review check_05e8330a2d58_12 e = .exercised ∨
      review check_05e8330a2d58_12 e = .prohibited ↔ occurred check_05e8330a2d58_12 e :=
  event_iff check_05e8330a2d58_12 e
example : tests check_05e8330a2d58_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文节选
第十八条（节选）　符合保护区、准保护区内新建、改建、扩建条件的建设项目，应当进行水源水环境影响评价。
正向行为及其限定核对
-/
def check_d1f860fe7ac5_18 : Rule :=
  ⟨"符合保护区、准保护区内新建、改建、扩建条件的建设项目，", .duty, none, "进行", "水源水环境影响评价"⟩
theorem rule_d1f860fe7ac5_18 (e : Evidence) :
    review check_d1f860fe7ac5_18 e = .fulfilled ∨ review check_d1f860fe7ac5_18 e = .exercised ∨
      review check_d1f860fe7ac5_18 e = .prohibited ↔ occurred check_d1f860fe7ac5_18 e :=
  event_iff check_d1f860fe7ac5_18 e
example : tests check_d1f860fe7ac5_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第七条（节选）　直接或者间接排放水污染物的企业事业单位和其他生产经营者应当承担水污染防治主体责任，
正向行为及其限定核对
-/
def check_f9920f949fbf_7 : Rule :=
  ⟨"直接或者间接排放水污染物的企业事业单位和其他生产经营者", .duty, none, "承担", "水污染防治主体责任"⟩
theorem rule_f9920f949fbf_7 (e : Evidence) :
    review check_f9920f949fbf_7 e = .fulfilled ∨ review check_f9920f949fbf_7 e = .exercised ∨
      review check_f9920f949fbf_7 e = .prohibited ↔ occurred check_f9920f949fbf_7 e :=
  event_iff check_f9920f949fbf_7 e
example : tests check_f9920f949fbf_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第二十二条（节选）　城镇污水集中处理设施的运营单位应当保障污水集中处理设施的正常运行，
正向行为及其限定核对
-/
def check_f9920f949fbf_22 : Rule :=
  ⟨"城镇污水集中处理设施的运营单位", .duty, none, "保障", "污水集中处理设施的正常运行"⟩
theorem rule_f9920f949fbf_22 (e : Evidence) :
    review check_f9920f949fbf_22 e = .fulfilled ∨ review check_f9920f949fbf_22 e = .exercised ∨
      review check_f9920f949fbf_22 e = .prohibited ↔ occurred check_f9920f949fbf_22 e :=
  event_iff check_f9920f949fbf_22 e
example : tests check_f9920f949fbf_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第三十二条（节选）　利用河道进行供水、灌溉、水力发电、水产养殖等活动，应当符合流域综合规划、防洪规划、水域岸线保护利用规划、节约用水规划和流域水环境等有关技术要求，
正向行为及其限定核对
-/
def check_18b4a453138b_32 : Rule :=
  ⟨"利用河道进行供水、灌溉、水力发电、水产养殖等活动，", .duty, none, "符合", "流域综合规划、防洪规划、水域岸线保护利用规划、节约用水规划和流域水环境等有关技术要求"⟩
theorem rule_18b4a453138b_32 (e : Evidence) :
    review check_18b4a453138b_32 e = .fulfilled ∨ review check_18b4a453138b_32 e = .exercised ∨
      review check_18b4a453138b_32 e = .prohibited ↔ occurred check_18b4a453138b_32 e :=
  event_iff check_18b4a453138b_32 e
example : tests check_18b4a453138b_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第三十三条（节选）　在河流上建设水工程，应当取得水工程建设规划同意书。
正向行为及其限定核对
-/
def check_18b4a453138b_33 : Rule :=
  ⟨"在河流上建设水工程，", .duty, none, "取得", "水工程建设规划同意书"⟩
theorem rule_18b4a453138b_33 (e : Evidence) :
    review check_18b4a453138b_33 e = .fulfilled ∨ review check_18b4a453138b_33 e = .exercised ∨
      review check_18b4a453138b_33 e = .prohibited ↔ occurred check_18b4a453138b_33 e :=
  event_iff check_18b4a453138b_33 e
example : tests check_18b4a453138b_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第二十三条（节选）　市、县人民政府应当加强对黄河文化、晋商文化、古建筑文化、红色文化、民俗文化等历史文化和民间传统文化的宣传、保护和开发，
正向行为及其限定核对
-/
def check_f835dac31e6c_23 : Rule :=
  ⟨"市、县人民政府", .duty, none, "加强", "对黄河文化、晋商文化、古建筑文化、红色文化、民俗文化等历史文化和民间传统文化的宣传、保护和开发"⟩
theorem rule_f835dac31e6c_23 (e : Evidence) :
    review check_f835dac31e6c_23 e = .fulfilled ∨ review check_f835dac31e6c_23 e = .exercised ∨
      review check_f835dac31e6c_23 e = .prohibited ↔ occurred check_f835dac31e6c_23 e :=
  event_iff check_f835dac31e6c_23 e
example : tests check_f835dac31e6c_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第三十七条（节选）　供热单位对热用户室内测温、核定用热面积、检修供热设施，应当采取张贴公告或者电话通知等方式告知。
正向行为及其限定核对
-/
def check_a3c4bd92e616_37 : Rule :=
  ⟨"供热单位对热用户室内测温、核定用热面积、检修供热设施，", .duty, none, "采取", "张贴公告或者电话通知等方式告知"⟩
theorem rule_a3c4bd92e616_37 (e : Evidence) :
    review check_a3c4bd92e616_37 e = .fulfilled ∨ review check_a3c4bd92e616_37 e = .exercised ∨
      review check_a3c4bd92e616_37 e = .prohibited ↔ occurred check_a3c4bd92e616_37 e :=
  event_iff check_a3c4bd92e616_37 e
example : tests check_a3c4bd92e616_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第二十四条（节选）　广播、电视、报刊、互联网等媒体应当宣传非物质文化遗产保护工作，
正向行为及其限定核对
-/
def check_ee9e0fdf7f8b_24 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体", .duty, none, "宣传", "非物质文化遗产保护工作"⟩
theorem rule_ee9e0fdf7f8b_24 (e : Evidence) :
    review check_ee9e0fdf7f8b_24 e = .fulfilled ∨ review check_ee9e0fdf7f8b_24 e = .exercised ∨
      review check_ee9e0fdf7f8b_24 e = .prohibited ↔ occurred check_ee9e0fdf7f8b_24 e :=
  event_iff check_ee9e0fdf7f8b_24 e
example : tests check_ee9e0fdf7f8b_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
