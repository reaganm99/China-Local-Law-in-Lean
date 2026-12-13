import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第六条（节选）　北部湾经济区应当实行严格的资源环境生态红线管控，
正向行为及其限定核对
-/
def check_2448ebc1a6ee_6 : Rule :=
  ⟨"北部湾经济区", .duty, none, "实行", "严格的资源环境生态红线管控"⟩
theorem rule_2448ebc1a6ee_6 (e : Evidence) :
    review check_2448ebc1a6ee_6 e = .fulfilled ∨ review check_2448ebc1a6ee_6 e = .exercised ∨
      review check_2448ebc1a6ee_6 e = .prohibited ↔ occurred check_2448ebc1a6ee_6 e :=
  event_iff check_2448ebc1a6ee_6 e
example : tests check_2448ebc1a6ee_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第四十六条（节选）　北部湾经济区应当加强基础设施建设，
正向行为及其限定核对
-/
def check_2448ebc1a6ee_46 : Rule :=
  ⟨"北部湾经济区", .duty, none, "加强", "基础设施建设"⟩
theorem rule_2448ebc1a6ee_46 (e : Evidence) :
    review check_2448ebc1a6ee_46 e = .fulfilled ∨ review check_2448ebc1a6ee_46 e = .exercised ∨
      review check_2448ebc1a6ee_46 e = .prohibited ↔ occurred check_2448ebc1a6ee_46 e :=
  event_iff check_2448ebc1a6ee_46 e
example : tests check_2448ebc1a6ee_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第十三条（节选）　各级人民政府应当落实农用地分类管理制度和最严格的耕地保护制度，
正向行为及其限定核对
-/
def check_0abd633ae6c7_13 : Rule :=
  ⟨"各级人民政府", .duty, none, "落实", "农用地分类管理制度和最严格的耕地保护制度"⟩
theorem rule_0abd633ae6c7_13 (e : Evidence) :
    review check_0abd633ae6c7_13 e = .fulfilled ∨ review check_0abd633ae6c7_13 e = .exercised ∨
      review check_0abd633ae6c7_13 e = .prohibited ↔ occurred check_0abd633ae6c7_13 e :=
  event_iff check_0abd633ae6c7_13 e
example : tests check_0abd633ae6c7_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第十一条（节选）　代表应当积极参加统一组织的视察活动，
正向行为及其限定核对
-/
def check_617d30719cef_11 : Rule :=
  ⟨"代表", .duty, (some "积极"), "参加", "统一组织的视察活动"⟩
theorem rule_617d30719cef_11 (e : Evidence) :
    review check_617d30719cef_11 e = .fulfilled ∨ review check_617d30719cef_11 e = .exercised ∨
      review check_617d30719cef_11 e = .prohibited ↔ occurred check_617d30719cef_11 e :=
  event_iff check_617d30719cef_11 e
example : tests check_617d30719cef_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第十六条（节选）　代表所在单位应当支持代表依法参加视察活动，
正向行为及其限定核对
-/
def check_617d30719cef_16 : Rule :=
  ⟨"代表所在单位", .duty, none, "支持", "代表依法参加视察活动"⟩
theorem rule_617d30719cef_16 (e : Evidence) :
    review check_617d30719cef_16 e = .fulfilled ∨ review check_617d30719cef_16 e = .exercised ∨
      review check_617d30719cef_16 e = .prohibited ↔ occurred check_617d30719cef_16 e :=
  event_iff check_617d30719cef_16 e
example : tests check_617d30719cef_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第二十四条（节选）　散装水泥、预拌混凝土和预拌砂浆的生产、运输、储存和使用，应当符合安全生产和环境保护的要求。
正向行为及其限定核对
-/
def check_bb61ac1fccbc_24 : Rule :=
  ⟨"散装水泥、预拌混凝土和预拌砂浆的生产、运输、储存和使用，", .duty, none, "符合", "安全生产和环境保护的要求"⟩
theorem rule_bb61ac1fccbc_24 (e : Evidence) :
    review check_bb61ac1fccbc_24 e = .fulfilled ∨ review check_bb61ac1fccbc_24 e = .exercised ∨
      review check_bb61ac1fccbc_24 e = .prohibited ↔ occurred check_bb61ac1fccbc_24 e :=
  event_iff check_bb61ac1fccbc_24 e
example : tests check_bb61ac1fccbc_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第二十五条（节选）　县级人民政府民政部门和乡镇人民政府、街道办事处应当做好辖区内老年人基本信息核查工作，
正向行为及其限定核对
-/
def check_9d2660b36a4d_25 : Rule :=
  ⟨"县级人民政府民政部门和乡镇人民政府、街道办事处", .duty, none, "做好", "辖区内老年人基本信息核查工作"⟩
theorem rule_9d2660b36a4d_25 (e : Evidence) :
    review check_9d2660b36a4d_25 e = .fulfilled ∨ review check_9d2660b36a4d_25 e = .exercised ∨
      review check_9d2660b36a4d_25 e = .prohibited ↔ occurred check_9d2660b36a4d_25 e :=
  event_iff check_9d2660b36a4d_25 e
example : tests check_9d2660b36a4d_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第十五条（节选）　农村能源设备、器材的生产必须符合国家、行业或者地方标准，
正向行为及其限定核对
-/
def check_81c1f7a66fad_15 : Rule :=
  ⟨"农村能源设备、器材的生产", .duty, none, "符合", "国家、行业或者地方标准"⟩
theorem rule_81c1f7a66fad_15 (e : Evidence) :
    review check_81c1f7a66fad_15 e = .fulfilled ∨ review check_81c1f7a66fad_15 e = .exercised ∨
      review check_81c1f7a66fad_15 e = .prohibited ↔ occurred check_81c1f7a66fad_15 e :=
  event_iff check_81c1f7a66fad_15 e
example : tests check_81c1f7a66fad_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第四条（节选）　各级人民政府应当加强对劳动人事争议预防、调解和仲裁等工作的领导，
正向行为及其限定核对
-/
def check_ee0877faad2f_4 : Rule :=
  ⟨"各级人民政府", .duty, none, "加强", "对劳动人事争议预防、调解和仲裁等工作的领导"⟩
theorem rule_ee0877faad2f_4 (e : Evidence) :
    review check_ee0877faad2f_4 e = .fulfilled ∨ review check_ee0877faad2f_4 e = .exercised ∨
      review check_ee0877faad2f_4 e = .prohibited ↔ occurred check_ee0877faad2f_4 e :=
  event_iff check_ee0877faad2f_4 e
example : tests check_ee0877faad2f_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第四十二条（节选）　劳动者在仲裁期间死亡的，仲裁委员会应当及时通知其继承人作为当事人参加仲裁。
正向行为及其限定核对
-/
def check_ee0877faad2f_42 : Rule :=
  ⟨"劳动者在仲裁期间死亡的，仲裁委员会", .duty, (some "及时"), "通知", "其继承人作为当事人参加仲裁"⟩
theorem rule_ee0877faad2f_42 (e : Evidence) :
    review check_ee0877faad2f_42 e = .fulfilled ∨ review check_ee0877faad2f_42 e = .exercised ∨
      review check_ee0877faad2f_42 e = .prohibited ↔ occurred check_ee0877faad2f_42 e :=
  event_iff check_ee0877faad2f_42 e
example : tests check_ee0877faad2f_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第八条（节选）　经营者不得擅自使用知名商品特有的名称、包装、装潢，
禁止行为明示修饰语核对
-/
def check_1249672d3bd7_8 : Rule :=
  ⟨"经营者", .ban, (some "擅自"), "使用", "知名商品特有的名称、包装、装潢"⟩
theorem rule_1249672d3bd7_8 (e : Evidence) :
    review check_1249672d3bd7_8 e = .fulfilled ∨ review check_1249672d3bd7_8 e = .exercised ∨
      review check_1249672d3bd7_8 e = .prohibited ↔ occurred check_1249672d3bd7_8 e :=
  event_iff check_1249672d3bd7_8 e
example : tests check_1249672d3bd7_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第二十五条（节选）　上级自然资源行政主管部门在必要时，可以处理下级自然资源行政主管部门管辖的土地违法案件，
可选行为及其限定核对
-/
def check_0955e979829f_25 : Rule :=
  ⟨"上级自然资源行政主管部门在必要时，", .option, none, "处理", "下级自然资源行政主管部门管辖的土地违法案件"⟩
theorem rule_0955e979829f_25 (e : Evidence) :
    review check_0955e979829f_25 e = .fulfilled ∨ review check_0955e979829f_25 e = .exercised ∨
      review check_0955e979829f_25 e = .prohibited ↔ occurred check_0955e979829f_25 e :=
  event_iff check_0955e979829f_25 e
example : tests check_0955e979829f_25 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第二十六条（节选）　符合立案条件的土地违法案件，承办人员应当填写《土地违法案件立案呈批表》，
正向行为及其限定核对
-/
def check_0955e979829f_26 : Rule :=
  ⟨"符合立案条件的土地违法案件，承办人员", .duty, none, "填写", "《土地违法案件立案呈批表》"⟩
theorem rule_0955e979829f_26 (e : Evidence) :
    review check_0955e979829f_26 e = .fulfilled ∨ review check_0955e979829f_26 e = .exercised ∨
      review check_0955e979829f_26 e = .prohibited ↔ occurred check_0955e979829f_26 e :=
  event_iff check_0955e979829f_26 e
example : tests check_0955e979829f_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第二十四条（节选）　尾矿库运营、管理单位应当加强尾矿库管理，
正向行为及其限定核对
-/
def check_47c7ed41ecfb_24 : Rule :=
  ⟨"尾矿库运营、管理单位", .duty, none, "加强", "尾矿库管理"⟩
theorem rule_47c7ed41ecfb_24 (e : Evidence) :
    review check_47c7ed41ecfb_24 e = .fulfilled ∨ review check_47c7ed41ecfb_24 e = .exercised ∨
      review check_47c7ed41ecfb_24 e = .prohibited ↔ occurred check_47c7ed41ecfb_24 e :=
  event_iff check_47c7ed41ecfb_24 e
example : tests check_47c7ed41ecfb_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第五条（节选）　房地产开发应当符合国家的产业政策，
正向行为及其限定核对
-/
def check_9dd09d1d19e5_5 : Rule :=
  ⟨"房地产开发", .duty, none, "符合", "国家的产业政策"⟩
theorem rule_9dd09d1d19e5_5 (e : Evidence) :
    review check_9dd09d1d19e5_5 e = .fulfilled ∨ review check_9dd09d1d19e5_5 e = .exercised ∨
      review check_9dd09d1d19e5_5 e = .prohibited ↔ occurred check_9dd09d1d19e5_5 e :=
  event_iff check_9dd09d1d19e5_5 e
example : tests check_9dd09d1d19e5_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第二十七条（节选）　造成损失的，应当承担赔偿责任；
正向行为及其限定核对
-/
def check_168518b7c9d2_27 : Rule :=
  ⟨"造成损失的，", .duty, none, "承担", "赔偿责任"⟩
theorem rule_168518b7c9d2_27 (e : Evidence) :
    review check_168518b7c9d2_27 e = .fulfilled ∨ review check_168518b7c9d2_27 e = .exercised ∨
      review check_168518b7c9d2_27 e = .prohibited ↔ occurred check_168518b7c9d2_27 e :=
  event_iff check_168518b7c9d2_27 e
example : tests check_168518b7c9d2_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第十三条（节选）　人民检察院应当完善参与化解矛盾纠纷工作机制，
正向行为及其限定核对
-/
def check_e482dc81a3c5_13 : Rule :=
  ⟨"人民检察院", .duty, none, "完善", "参与化解矛盾纠纷工作机制"⟩
theorem rule_e482dc81a3c5_13 (e : Evidence) :
    review check_e482dc81a3c5_13 e = .fulfilled ∨ review check_e482dc81a3c5_13 e = .exercised ∨
      review check_e482dc81a3c5_13 e = .prohibited ↔ occurred check_e482dc81a3c5_13 e :=
  event_iff check_e482dc81a3c5_13 e
example : tests check_e482dc81a3c5_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第二十四条（节选）　各级人民政府应当建立健全矛盾纠纷集中排查、专项排查和经常性排查相结合的排查分析工作制度，
正向行为及其限定核对
-/
def check_e482dc81a3c5_24 : Rule :=
  ⟨"各级人民政府", .duty, none, "建立健全", "矛盾纠纷集中排查、专项排查和经常性排查相结合的排查分析工作制度"⟩
theorem rule_e482dc81a3c5_24 (e : Evidence) :
    review check_e482dc81a3c5_24 e = .fulfilled ∨ review check_e482dc81a3c5_24 e = .exercised ∨
      review check_e482dc81a3c5_24 e = .prohibited ↔ occurred check_e482dc81a3c5_24 e :=
  event_iff check_e482dc81a3c5_24 e
example : tests check_e482dc81a3c5_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第二十六条（节选）　生产经营单位应当建立健全安全风险分级管控制度，
正向行为及其限定核对
-/
def check_5a84430c13b4_26 : Rule :=
  ⟨"生产经营单位", .duty, none, "建立健全", "安全风险分级管控制度"⟩
theorem rule_5a84430c13b4_26 (e : Evidence) :
    review check_5a84430c13b4_26 e = .fulfilled ∨ review check_5a84430c13b4_26 e = .exercised ∨
      review check_5a84430c13b4_26 e = .prohibited ↔ occurred check_5a84430c13b4_26 e :=
  event_iff check_5a84430c13b4_26 e
example : tests check_5a84430c13b4_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第四十条（节选）　负有安全生产监督管理职责的部门应当建立安全生产工作协作机制，
正向行为及其限定核对
-/
def check_5a84430c13b4_40 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", .duty, none, "建立", "安全生产工作协作机制"⟩
theorem rule_5a84430c13b4_40 (e : Evidence) :
    review check_5a84430c13b4_40 e = .fulfilled ∨ review check_5a84430c13b4_40 e = .exercised ∨
      review check_5a84430c13b4_40 e = .prohibited ↔ occurred check_5a84430c13b4_40 e :=
  event_iff check_5a84430c13b4_40 e
example : tests check_5a84430c13b4_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第十六条（节选）　义务教育阶段学校周边200米半径范围内禁止设置煤气站，
禁止行为与对象同案核对
-/
def check_ef1d1c65a24d_16 : Rule :=
  ⟨"义务教育阶段学校周边200米半径范围内", .ban, none, "设置", "煤气站"⟩
theorem rule_ef1d1c65a24d_16 (e : Evidence) :
    review check_ef1d1c65a24d_16 e = .fulfilled ∨ review check_ef1d1c65a24d_16 e = .exercised ∨
      review check_ef1d1c65a24d_16 e = .prohibited ↔ occurred check_ef1d1c65a24d_16 e :=
  event_iff check_ef1d1c65a24d_16 e
example : tests check_ef1d1c65a24d_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第二十九条（节选）　各级人民政府应当建立健全整治形式主义为基层减负长效机制，
正向行为及其限定核对
-/
def check_f322ead241b9_29 : Rule :=
  ⟨"各级人民政府", .duty, none, "建立健全", "整治形式主义为基层减负长效机制"⟩
theorem rule_f322ead241b9_29 (e : Evidence) :
    review check_f322ead241b9_29 e = .fulfilled ∨ review check_f322ead241b9_29 e = .exercised ∨
      review check_f322ead241b9_29 e = .prohibited ↔ occurred check_f322ead241b9_29 e :=
  event_iff check_f322ead241b9_29 e
example : tests check_f322ead241b9_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第二十三条（节选）　国家机关、社会团体、企业事业单位和其他组织应当依法保障女职工的住房权益，
正向行为及其限定核对
-/
def check_33663d30cb0a_23 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织", .duty, (some "依法"), "保障", "女职工的住房权益"⟩
theorem rule_33663d30cb0a_23 (e : Evidence) :
    review check_33663d30cb0a_23 e = .fulfilled ∨ review check_33663d30cb0a_23 e = .exercised ∨
      review check_33663d30cb0a_23 e = .prohibited ↔ occurred check_33663d30cb0a_23 e :=
  event_iff check_33663d30cb0a_23 e
example : tests check_33663d30cb0a_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第九条（节选）　教师应当依法维护学校正常的教育教学秩序和校园校产不受损害。
正向行为及其限定核对
-/
def check_dc5ccb12a94a_9 : Rule :=
  ⟨"教师", .duty, (some "依法"), "维护", "学校正常的教育教学秩序和校园校产不受损害"⟩
theorem rule_dc5ccb12a94a_9 (e : Evidence) :
    review check_dc5ccb12a94a_9 e = .fulfilled ∨ review check_dc5ccb12a94a_9 e = .exercised ∨
      review check_dc5ccb12a94a_9 e = .prohibited ↔ occurred check_dc5ccb12a94a_9 e :=
  event_iff check_dc5ccb12a94a_9 e
example : tests check_dc5ccb12a94a_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第二十六条（节选）　学校应当建立健全投诉、建议处理机制，
正向行为及其限定核对
-/
def check_8874921c0d76_26 : Rule :=
  ⟨"学校", .duty, none, "建立健全", "投诉、建议处理机制"⟩
theorem rule_8874921c0d76_26 (e : Evidence) :
    review check_8874921c0d76_26 e = .fulfilled ∨ review check_8874921c0d76_26 e = .exercised ∨
      review check_8874921c0d76_26 e = .prohibited ↔ occurred check_8874921c0d76_26 e :=
  event_iff check_8874921c0d76_26 e
example : tests check_8874921c0d76_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第十七条（节选）　禁止砍伐天然林木烧制木炭。
禁止行为与对象同案核对
-/
def check_62b6d113b4d1_17 : Rule :=
  ⟨"", .ban, none, "砍伐", "天然林木烧制木炭"⟩
theorem rule_62b6d113b4d1_17 (e : Evidence) :
    review check_62b6d113b4d1_17 e = .fulfilled ∨ review check_62b6d113b4d1_17 e = .exercised ∨
      review check_62b6d113b4d1_17 e = .prohibited ↔ occurred check_62b6d113b4d1_17 e :=
  event_iff check_62b6d113b4d1_17 e
example : tests check_62b6d113b4d1_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第十三条（节选）　各级人民政府应当加强对残疾学生、贫困残疾人的子女的教育扶持，
正向行为及其限定核对
-/
def check_aabcd80cb4c1_13 : Rule :=
  ⟨"各级人民政府", .duty, none, "加强", "对残疾学生、贫困残疾人的子女的教育扶持"⟩
theorem rule_aabcd80cb4c1_13 (e : Evidence) :
    review check_aabcd80cb4c1_13 e = .fulfilled ∨ review check_aabcd80cb4c1_13 e = .exercised ∨
      review check_aabcd80cb4c1_13 e = .prohibited ↔ occurred check_aabcd80cb4c1_13 e :=
  event_iff check_aabcd80cb4c1_13 e
example : tests check_aabcd80cb4c1_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第三十八条（节选）　必要时，应当设立现场指挥部，
正向行为及其限定核对
-/
def check_1f21668d2bba_38 : Rule :=
  ⟨"必要时，", .duty, none, "设立", "现场指挥部"⟩
theorem rule_1f21668d2bba_38 (e : Evidence) :
    review check_1f21668d2bba_38 e = .fulfilled ∨ review check_1f21668d2bba_38 e = .exercised ∨
      review check_1f21668d2bba_38 e = .prohibited ↔ occurred check_1f21668d2bba_38 e :=
  event_iff check_1f21668d2bba_38 e
example : tests check_1f21668d2bba_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第十二条（节选）　禁止使用国家和自治区明令淘汰的用能设备、生产工艺。
禁止行为与对象同案核对
-/
def check_42a2ead5104d_12 : Rule :=
  ⟨"", .ban, none, "使用", "国家和自治区明令淘汰的用能设备、生产工艺"⟩
theorem rule_42a2ead5104d_12 (e : Evidence) :
    review check_42a2ead5104d_12 e = .fulfilled ∨ review check_42a2ead5104d_12 e = .exercised ∨
      review check_42a2ead5104d_12 e = .prohibited ↔ occurred check_42a2ead5104d_12 e :=
  event_iff check_42a2ead5104d_12 e
example : tests check_42a2ead5104d_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第十五条（节选）　用能单位应当建立能源管理体系，
正向行为及其限定核对
-/
def check_42a2ead5104d_15 : Rule :=
  ⟨"用能单位", .duty, none, "建立", "能源管理体系"⟩
theorem rule_42a2ead5104d_15 (e : Evidence) :
    review check_42a2ead5104d_15 e = .fulfilled ∨ review check_42a2ead5104d_15 e = .exercised ∨
      review check_42a2ead5104d_15 e = .prohibited ↔ occurred check_42a2ead5104d_15 e :=
  event_iff check_42a2ead5104d_15 e
example : tests check_42a2ead5104d_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第六十一条（节选）　在巴马盘阳河流域生态环境保护范围内居住的养生者，应当遵守各项管理制度，
正向行为及其限定核对
-/
def check_43f787d9297f_61 : Rule :=
  ⟨"在巴马盘阳河流域生态环境保护范围内居住的养生者，", .duty, none, "遵守", "各项管理制度"⟩
theorem rule_43f787d9297f_61 (e : Evidence) :
    review check_43f787d9297f_61 e = .fulfilled ∨ review check_43f787d9297f_61 e = .exercised ∨
      review check_43f787d9297f_61 e = .prohibited ↔ occurred check_43f787d9297f_61 e :=
  event_iff check_43f787d9297f_61 e
example : tests check_43f787d9297f_61 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第十六条（节选）　公共视听载体运营单位或者个人应当配合广播电视等部门的管理，
正向行为及其限定核对
-/
def check_8980488282e3_16 : Rule :=
  ⟨"公共视听载体运营单位或者个人", .duty, none, "配合", "广播电视等部门的管理"⟩
theorem rule_8980488282e3_16 (e : Evidence) :
    review check_8980488282e3_16 e = .fulfilled ∨ review check_8980488282e3_16 e = .exercised ∨
      review check_8980488282e3_16 e = .prohibited ↔ occurred check_8980488282e3_16 e :=
  event_iff check_8980488282e3_16 e
example : tests check_8980488282e3_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第十一条（节选）　工程勘察设计业务发包与承包，应当遵循公开、公正、公平的原则，
正向行为及其限定核对
-/
def check_992dd5d68951_11 : Rule :=
  ⟨"工程勘察设计业务发包与承包，", .duty, none, "遵循", "公开、公正、公平的原则"⟩
theorem rule_992dd5d68951_11 (e : Evidence) :
    review check_992dd5d68951_11 e = .fulfilled ∨ review check_992dd5d68951_11 e = .exercised ∨
      review check_992dd5d68951_11 e = .prohibited ↔ occurred check_992dd5d68951_11 e :=
  event_iff check_992dd5d68951_11 e
example : tests check_992dd5d68951_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第三条（节选）　开展志愿服务，应当遵循自愿、无偿、平等、诚信、合法的原则，
正向行为及其限定核对
-/
def check_36cb7aec25a5_3 : Rule :=
  ⟨"开展志愿服务，", .duty, none, "遵循", "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_36cb7aec25a5_3 (e : Evidence) :
    review check_36cb7aec25a5_3 e = .fulfilled ∨ review check_36cb7aec25a5_3 e = .exercised ∨
      review check_36cb7aec25a5_3 e = .prohibited ↔ occurred check_36cb7aec25a5_3 e :=
  event_iff check_36cb7aec25a5_3 e
example : tests check_36cb7aec25a5_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第三十九条（节选）　自治区人民政府应当建立完善投资促进目标责任制度、激励制度和考评体系，
正向行为及其限定核对
-/
def check_589507efeda6_39 : Rule :=
  ⟨"自治区人民政府", .duty, none, "建立", "完善投资促进目标责任制度、激励制度和考评体系"⟩
theorem rule_589507efeda6_39 (e : Evidence) :
    review check_589507efeda6_39 e = .fulfilled ∨ review check_589507efeda6_39 e = .exercised ∨
      review check_589507efeda6_39 e = .prohibited ↔ occurred check_589507efeda6_39 e :=
  event_iff check_589507efeda6_39 e
example : tests check_589507efeda6_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第二十七条（节选）　广告主、广告经营者和广告发布者应当遵守广告管理规定，
正向行为及其限定核对
-/
def check_641e3d33b94c_27 : Rule :=
  ⟨"广告主、广告经营者和广告发布者", .duty, none, "遵守", "广告管理规定"⟩
theorem rule_641e3d33b94c_27 (e : Evidence) :
    review check_641e3d33b94c_27 e = .fulfilled ∨ review check_641e3d33b94c_27 e = .exercised ∨
      review check_641e3d33b94c_27 e = .prohibited ↔ occurred check_641e3d33b94c_27 e :=
  event_iff check_641e3d33b94c_27 e
example : tests check_641e3d33b94c_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第四十七条（节选）　学校应当加强文明校园建设，
正向行为及其限定核对
-/
def check_641e3d33b94c_47 : Rule :=
  ⟨"学校", .duty, none, "加强", "文明校园建设"⟩
theorem rule_641e3d33b94c_47 (e : Evidence) :
    review check_641e3d33b94c_47 e = .fulfilled ∨ review check_641e3d33b94c_47 e = .exercised ∨
      review check_641e3d33b94c_47 e = .prohibited ↔ occurred check_641e3d33b94c_47 e :=
  event_iff check_641e3d33b94c_47 e
example : tests check_641e3d33b94c_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第十一条（节选）　禁止使用国家明令淘汰的工艺和设备生产墙体材料。
禁止行为与对象同案核对
-/
def check_e11178799758_11 : Rule :=
  ⟨"", .ban, none, "使用", "国家明令淘汰的工艺和设备生产墙体材料"⟩
theorem rule_e11178799758_11 (e : Evidence) :
    review check_e11178799758_11 e = .fulfilled ∨ review check_e11178799758_11 e = .exercised ∨
      review check_e11178799758_11 e = .prohibited ↔ occurred check_e11178799758_11 e :=
  event_iff check_e11178799758_11 e
example : tests check_e11178799758_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第二十七条（节选）　自治区人民政府林业主管部门应当建立林木种苗统一调剂供应机制，
正向行为及其限定核对
-/
def check_a1748d8fa2ae_27 : Rule :=
  ⟨"自治区人民政府林业主管部门", .duty, none, "建立", "林木种苗统一调剂供应机制"⟩
theorem rule_a1748d8fa2ae_27 (e : Evidence) :
    review check_a1748d8fa2ae_27 e = .fulfilled ∨ review check_a1748d8fa2ae_27 e = .exercised ∨
      review check_a1748d8fa2ae_27 e = .prohibited ↔ occurred check_a1748d8fa2ae_27 e :=
  event_iff check_a1748d8fa2ae_27 e
example : tests check_a1748d8fa2ae_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第十条（节选）　在骑楼街区保护范围内从事建设活动，应当符合保护规划的要求，
正向行为及其限定核对
-/
def check_224adb9e9170_10 : Rule :=
  ⟨"在骑楼街区保护范围内从事建设活动，", .duty, none, "符合", "保护规划的要求"⟩
theorem rule_224adb9e9170_10 (e : Evidence) :
    review check_224adb9e9170_10 e = .fulfilled ∨ review check_224adb9e9170_10 e = .exercised ∨
      review check_224adb9e9170_10 e = .prohibited ↔ occurred check_224adb9e9170_10 e :=
  event_iff check_224adb9e9170_10 e
example : tests check_224adb9e9170_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第十一条（节选）　自治区人民政府其他部门所属的气象台站以及市、县人民政府所属的气象台站，应当执行国家统一的气象技术规范和气象技术装备、气象业务等行业标准，
正向行为及其限定核对
-/
def check_9444dac13ef7_11 : Rule :=
  ⟨"自治区人民政府其他部门所属的气象台站以及市、县人民政府所属的气象台站，", .duty, none, "执行", "国家统一的气象技术规范和气象技术装备、气象业务等行业标准"⟩
theorem rule_9444dac13ef7_11 (e : Evidence) :
    review check_9444dac13ef7_11 e = .fulfilled ∨ review check_9444dac13ef7_11 e = .exercised ∨
      review check_9444dac13ef7_11 e = .prohibited ↔ occurred check_9444dac13ef7_11 e :=
  event_iff check_9444dac13ef7_11 e
example : tests check_9444dac13ef7_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第二十四条（节选）　防雷产品应当符合国家规定的质量标准，
正向行为及其限定核对
-/
def check_9444dac13ef7_24 : Rule :=
  ⟨"防雷产品", .duty, none, "符合", "国家规定的质量标准"⟩
theorem rule_9444dac13ef7_24 (e : Evidence) :
    review check_9444dac13ef7_24 e = .fulfilled ∨ review check_9444dac13ef7_24 e = .exercised ∨
      review check_9444dac13ef7_24 e = .prohibited ↔ occurred check_9444dac13ef7_24 e :=
  event_iff check_9444dac13ef7_24 e
example : tests check_9444dac13ef7_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第十二条（节选）　自治区和沿海设区的市、县级人民政府应当组织气象、海洋、农业农村、海事等有关部门和单位完善北部湾气象观测站网，
正向行为及其限定核对
-/
def check_9f0c7729a1d4_12 : Rule :=
  ⟨"自治区和沿海设区的市、县级人民政府", .duty, none, "组织", "气象、海洋、农业农村、海事等有关部门和单位完善北部湾气象观测站网"⟩
theorem rule_9f0c7729a1d4_12 (e : Evidence) :
    review check_9f0c7729a1d4_12 e = .fulfilled ∨ review check_9f0c7729a1d4_12 e = .exercised ∨
      review check_9f0c7729a1d4_12 e = .prohibited ↔ occurred check_9f0c7729a1d4_12 e :=
  event_iff check_9f0c7729a1d4_12 e
example : tests check_9f0c7729a1d4_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第十七条（节选）　在重点流域、大中型水库、生态保护区域、粮食生产功能区、糖料蔗等重要农产品生产保护区、特色农产品优势区、水源区域、干旱灾害高发区域、冰雹灾害高发区域应当建立专项人工影响天气作业点。
正向行为及其限定核对
-/
def check_9f0c7729a1d4_17 : Rule :=
  ⟨"在重点流域、大中型水库、生态保护区域、粮食生产功能区、糖料蔗等重要农产品生产保护区、特色农产品优势区、水源区域、干旱灾害高发区域、冰雹灾害高发区域", .duty, none, "建立", "专项人工影响天气作业点"⟩
theorem rule_9f0c7729a1d4_17 (e : Evidence) :
    review check_9f0c7729a1d4_17 e = .fulfilled ∨ review check_9f0c7729a1d4_17 e = .exercised ∨
      review check_9f0c7729a1d4_17 e = .prohibited ↔ occurred check_9f0c7729a1d4_17 e :=
  event_iff check_9f0c7729a1d4_17 e
example : tests check_9f0c7729a1d4_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第十八条（节选）　水路运输经营者应当遵守环境污染防治法律、法规，
正向行为及其限定核对
-/
def check_df6a4cf76645_18 : Rule :=
  ⟨"水路运输经营者", .duty, none, "遵守", "环境污染防治法律、法规"⟩
theorem rule_df6a4cf76645_18 (e : Evidence) :
    review check_df6a4cf76645_18 e = .fulfilled ∨ review check_df6a4cf76645_18 e = .exercised ∨
      review check_df6a4cf76645_18 e = .prohibited ↔ occurred check_df6a4cf76645_18 e :=
  event_iff check_df6a4cf76645_18 e
example : tests check_df6a4cf76645_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第二十六条（节选）　因施工原因对河道堤防等水工程设施造成毁损或者造成河道淤积的，建设单位应当承担赔偿或者清淤的责任。
正向行为及其限定核对
-/
def check_43bbf5a33ccd_26 : Rule :=
  ⟨"因施工原因对河道堤防等水工程设施造成毁损或者造成河道淤积的，建设单位", .duty, none, "承担", "赔偿或者清淤的责任"⟩
theorem rule_43bbf5a33ccd_26 (e : Evidence) :
    review check_43bbf5a33ccd_26 e = .fulfilled ∨ review check_43bbf5a33ccd_26 e = .exercised ∨
      review check_43bbf5a33ccd_26 e = .prohibited ↔ occurred check_43bbf5a33ccd_26 e :=
  event_iff check_43bbf5a33ccd_26 e
example : tests check_43bbf5a33ccd_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第六条（节选）　各级人民政府应当加强对海上搜寻救助工作的领导，
正向行为及其限定核对
-/
def check_2042e8c3318b_6 : Rule :=
  ⟨"各级人民政府", .duty, none, "加强", "对海上搜寻救助工作的领导"⟩
theorem rule_2042e8c3318b_6 (e : Evidence) :
    review check_2042e8c3318b_6 e = .fulfilled ∨ review check_2042e8c3318b_6 e = .exercised ∨
      review check_2042e8c3318b_6 e = .prohibited ↔ occurred check_2042e8c3318b_6 e :=
  event_iff check_2042e8c3318b_6 e
example : tests check_2042e8c3318b_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第二十六条（节选）　海洋功能区划确定用于渔业养殖的海域，可以优先安排给当地农村集体经济组织成员用于发展海水养殖生产。
可选行为及其限定核对
-/
def check_ed6d36e39005_26 : Rule :=
  ⟨"海洋功能区划确定用于渔业养殖的海域，", .option, (some "优先"), "安排", "给当地农村集体经济组织成员用于发展海水养殖生产"⟩
theorem rule_ed6d36e39005_26 (e : Evidence) :
    review check_ed6d36e39005_26 e = .fulfilled ∨ review check_ed6d36e39005_26 e = .exercised ∨
      review check_ed6d36e39005_26 e = .prohibited ↔ occurred check_ed6d36e39005_26 e :=
  event_iff check_ed6d36e39005_26 e
example : tests check_ed6d36e39005_26 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第十条（节选）　经营者应当使用符合国家规定的计量、计费器具，
正向行为及其限定核对
-/
def check_806d2f66e240_10 : Rule :=
  ⟨"经营者", .duty, none, "使用", "符合国家规定的计量、计费器具"⟩
theorem rule_806d2f66e240_10 (e : Evidence) :
    review check_806d2f66e240_10 e = .fulfilled ∨ review check_806d2f66e240_10 e = .exercised ∨
      review check_806d2f66e240_10 e = .prohibited ↔ occurred check_806d2f66e240_10 e :=
  event_iff check_806d2f66e240_10 e
example : tests check_806d2f66e240_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第十七条（节选）　在渔港水域内禁止从事有碍水上交通安全的捕捞、养殖等生产活动。
禁止行为与对象同案核对
-/
def check_ea0fab5e7bb2_17 : Rule :=
  ⟨"在渔港水域内", .ban, none, "从事", "有碍水上交通安全的捕捞、养殖等生产活动"⟩
theorem rule_ea0fab5e7bb2_17 (e : Evidence) :
    review check_ea0fab5e7bb2_17 e = .fulfilled ∨ review check_ea0fab5e7bb2_17 e = .exercised ∨
      review check_ea0fab5e7bb2_17 e = .prohibited ↔ occurred check_ea0fab5e7bb2_17 e :=
  event_iff check_ea0fab5e7bb2_17 e
example : tests check_ea0fab5e7bb2_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第四十条（节选）　漓江护岸应当保持河道的天然形态，
正向行为及其限定核对
-/
def check_7f50d9566151_40 : Rule :=
  ⟨"漓江护岸", .duty, none, "保持", "河道的天然形态"⟩
theorem rule_7f50d9566151_40 (e : Evidence) :
    review check_7f50d9566151_40 e = .fulfilled ∨ review check_7f50d9566151_40 e = .exercised ∨
      review check_7f50d9566151_40 e = .prohibited ↔ occurred check_7f50d9566151_40 e :=
  event_iff check_7f50d9566151_40 e
example : tests check_7f50d9566151_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第九条（节选）　卷烟、雪茄烟和有包装的烟丝，必须申请注册商标，
正向行为及其限定核对
-/
def check_4d61dcf6cbba_9 : Rule :=
  ⟨"卷烟、雪茄烟和有包装的烟丝，", .duty, none, "申请", "注册商标"⟩
theorem rule_4d61dcf6cbba_9 (e : Evidence) :
    review check_4d61dcf6cbba_9 e = .fulfilled ∨ review check_4d61dcf6cbba_9 e = .exercised ∨
      review check_4d61dcf6cbba_9 e = .prohibited ↔ occurred check_4d61dcf6cbba_9 e :=
  event_iff check_4d61dcf6cbba_9 e
example : tests check_4d61dcf6cbba_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第十八条（节选）　禁止销售霉坏变质、没有注册商标、假冒注册商标的烟草制品。
禁止行为与对象同案核对
-/
def check_4d61dcf6cbba_18 : Rule :=
  ⟨"", .ban, none, "销售", "霉坏变质、没有注册商标、假冒注册商标的烟草制品"⟩
theorem rule_4d61dcf6cbba_18 (e : Evidence) :
    review check_4d61dcf6cbba_18 e = .fulfilled ∨ review check_4d61dcf6cbba_18 e = .exercised ∨
      review check_4d61dcf6cbba_18 e = .prohibited ↔ occurred check_4d61dcf6cbba_18 e :=
  event_iff check_4d61dcf6cbba_18 e
example : tests check_4d61dcf6cbba_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第三十八条（节选）　燃气用户及相关单位和个人应当自觉遵守安全用气规则，
正向行为及其限定核对
-/
def check_b298f7706940_38 : Rule :=
  ⟨"燃气用户及相关单位和个人", .duty, (some "自觉"), "遵守", "安全用气规则"⟩
theorem rule_b298f7706940_38 (e : Evidence) :
    review check_b298f7706940_38 e = .fulfilled ∨ review check_b298f7706940_38 e = .exercised ∨
      review check_b298f7706940_38 e = .prohibited ↔ occurred check_b298f7706940_38 e :=
  event_iff check_b298f7706940_38 e
example : tests check_b298f7706940_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第四十四条（节选）　燃气燃烧器具必须符合产品标准，
正向行为及其限定核对
-/
def check_b298f7706940_44 : Rule :=
  ⟨"燃气燃烧器具", .duty, none, "符合", "产品标准"⟩
theorem rule_b298f7706940_44 (e : Evidence) :
    review check_b298f7706940_44 e = .fulfilled ∨ review check_b298f7706940_44 e = .exercised ∨
      review check_b298f7706940_44 e = .prohibited ↔ occurred check_b298f7706940_44 e :=
  event_iff check_b298f7706940_44 e
example : tests check_b298f7706940_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第三条（节选）　物业管理应当遵循公开、公平、公正、诚信、市场竞争、依法管理的原则，
正向行为及其限定核对
-/
def check_d2c63f5fc350_3 : Rule :=
  ⟨"物业管理", .duty, none, "遵循", "公开、公平、公正、诚信、市场竞争、依法管理的原则"⟩
theorem rule_d2c63f5fc350_3 (e : Evidence) :
    review check_d2c63f5fc350_3 e = .fulfilled ∨ review check_d2c63f5fc350_3 e = .exercised ∨
      review check_d2c63f5fc350_3 e = .prohibited ↔ occurred check_d2c63f5fc350_3 e :=
  event_iff check_d2c63f5fc350_3 e
example : tests check_d2c63f5fc350_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第九十三条（节选）　自治区人民政府住房城乡建设主管部门应当建立物业管理信用信息监管平台，
正向行为及其限定核对
-/
def check_d2c63f5fc350_93 : Rule :=
  ⟨"自治区人民政府住房城乡建设主管部门", .duty, none, "建立", "物业管理信用信息监管平台"⟩
theorem rule_d2c63f5fc350_93 (e : Evidence) :
    review check_d2c63f5fc350_93 e = .fulfilled ∨ review check_d2c63f5fc350_93 e = .exercised ∨
      review check_d2c63f5fc350_93 e = .prohibited ↔ occurred check_d2c63f5fc350_93 e :=
  event_iff check_d2c63f5fc350_93 e
example : tests check_d2c63f5fc350_93 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位、居民委员会、村民委员会，应当协助有关部门做好本单位或者本居住区献血的具体实施工作，
正向行为及其限定核对
-/
def check_7bc53df7de51_7 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、居民委员会、村民委员会，", .duty, none, "协助", "有关部门做好本单位或者本居住区献血的具体实施工作"⟩
theorem rule_7bc53df7de51_7 (e : Evidence) :
    review check_7bc53df7de51_7 e = .fulfilled ∨ review check_7bc53df7de51_7 e = .exercised ∨
      review check_7bc53df7de51_7 e = .prohibited ↔ occurred check_7bc53df7de51_7 e :=
  event_iff check_7bc53df7de51_7 e
example : tests check_7bc53df7de51_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第四十一条（节选）　自治区人民政府知识产权主管部门应当建立健全涉外知识产权纠纷应对指导和维权援助机制，
正向行为及其限定核对
-/
def check_ce6ed26cd901_41 : Rule :=
  ⟨"自治区人民政府知识产权主管部门", .duty, none, "建立健全", "涉外知识产权纠纷应对指导和维权援助机制"⟩
theorem rule_ce6ed26cd901_41 (e : Evidence) :
    review check_ce6ed26cd901_41 e = .fulfilled ∨ review check_ce6ed26cd901_41 e = .exercised ∨
      review check_ce6ed26cd901_41 e = .prohibited ↔ occurred check_ce6ed26cd901_41 e :=
  event_iff check_ce6ed26cd901_41 e
example : tests check_ce6ed26cd901_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第十八条（节选）　信用信息的记录、采集、归集、共享、披露、查询和应用等活动，应当遵循合法、客观、正当、必要、审慎、安全的原则，
正向行为及其限定核对
-/
def check_c7b050c547da_18 : Rule :=
  ⟨"信用信息的记录、采集、归集、共享、披露、查询和应用等活动，", .duty, none, "遵循", "合法、客观、正当、必要、审慎、安全的原则"⟩
theorem rule_c7b050c547da_18 (e : Evidence) :
    review check_c7b050c547da_18 e = .fulfilled ∨ review check_c7b050c547da_18 e = .exercised ∨
      review check_c7b050c547da_18 e = .prohibited ↔ occurred check_c7b050c547da_18 e :=
  event_iff check_c7b050c547da_18 e
example : tests check_c7b050c547da_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第十七条（节选）　自治区人民政府应当积极推动科技创新基金体系建设，
正向行为及其限定核对
-/
def check_54b7a84fb807_17 : Rule :=
  ⟨"自治区人民政府", .duty, (some "积极"), "推动", "科技创新基金体系建设"⟩
theorem rule_54b7a84fb807_17 (e : Evidence) :
    review check_54b7a84fb807_17 e = .fulfilled ∨ review check_54b7a84fb807_17 e = .exercised ∨
      review check_54b7a84fb807_17 e = .prohibited ↔ occurred check_54b7a84fb807_17 e :=
  event_iff check_54b7a84fb807_17 e
example : tests check_54b7a84fb807_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第八条（节选）　任何机关、单位和个人应当遵守税收法律法规，
正向行为及其限定核对
-/
def check_7fee84fa050b_8 : Rule :=
  ⟨"任何机关、单位和个人", .duty, none, "遵守", "税收法律法规"⟩
theorem rule_7fee84fa050b_8 (e : Evidence) :
    review check_7fee84fa050b_8 e = .fulfilled ∨ review check_7fee84fa050b_8 e = .exercised ∨
      review check_7fee84fa050b_8 e = .prohibited ↔ occurred check_7fee84fa050b_8 e :=
  event_iff check_7fee84fa050b_8 e
example : tests check_7fee84fa050b_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第九条（节选）　税务机关应当建立税源综合评价机制，
正向行为及其限定核对
-/
def check_7fee84fa050b_9 : Rule :=
  ⟨"税务机关", .duty, none, "建立", "税源综合评价机制"⟩
theorem rule_7fee84fa050b_9 (e : Evidence) :
    review check_7fee84fa050b_9 e = .fulfilled ∨ review check_7fee84fa050b_9 e = .exercised ∨
      review check_7fee84fa050b_9 e = .prohibited ↔ occurred check_7fee84fa050b_9 e :=
  event_iff check_7fee84fa050b_9 e
example : tests check_7fee84fa050b_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第十五条（节选）　自治区应当加强税收征收管理信息系统现代化建设，
正向行为及其限定核对
-/
def check_7fee84fa050b_15 : Rule :=
  ⟨"自治区", .duty, none, "加强", "税收征收管理信息系统现代化建设"⟩
theorem rule_7fee84fa050b_15 (e : Evidence) :
    review check_7fee84fa050b_15 e = .fulfilled ∨ review check_7fee84fa050b_15 e = .exercised ∨
      review check_7fee84fa050b_15 e = .prohibited ↔ occurred check_7fee84fa050b_15 e :=
  event_iff check_7fee84fa050b_15 e
example : tests check_7fee84fa050b_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第三条（节选）　职业教育必须贯彻国家教育方针，
正向行为及其限定核对
-/
def check_389391b7d573_3 : Rule :=
  ⟨"职业教育", .duty, none, "贯彻", "国家教育方针"⟩
theorem rule_389391b7d573_3 (e : Evidence) :
    review check_389391b7d573_3 e = .fulfilled ∨ review check_389391b7d573_3 e = .exercised ∨
      review check_389391b7d573_3 e = .prohibited ↔ occurred check_389391b7d573_3 e :=
  event_iff check_389391b7d573_3 e
example : tests check_389391b7d573_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第二十六条（节选）　船舶、设施或者其他物体在内河航道水域沉没，影响航道畅通和通航安全的，其所有人或者经营人应当立即报告交通运输主管部门和海事管理机构，
正向行为及其限定核对
-/
def check_d04208e346a6_26 : Rule :=
  ⟨"船舶、设施或者其他物体在内河航道水域沉没，影响航道畅通和通航安全的，其所有人或者经营人", .duty, (some "立即"), "报告", "交通运输主管部门和海事管理机构"⟩
theorem rule_d04208e346a6_26 (e : Evidence) :
    review check_d04208e346a6_26 e = .fulfilled ∨ review check_d04208e346a6_26 e = .exercised ∨
      review check_d04208e346a6_26 e = .prohibited ↔ occurred check_d04208e346a6_26 e :=
  event_iff check_d04208e346a6_26 e
example : tests check_d04208e346a6_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第十四条（节选）　机关、团体、企业事业单位应当组织本单位人员学习艾滋病防治知识，
正向行为及其限定核对
-/
def check_6bd0c9510954_14 : Rule :=
  ⟨"机关、团体、企业事业单位", .duty, none, "组织", "本单位人员学习艾滋病防治知识"⟩
theorem rule_6bd0c9510954_14 (e : Evidence) :
    review check_6bd0c9510954_14 e = .fulfilled ∨ review check_6bd0c9510954_14 e = .exercised ∨
      review check_6bd0c9510954_14 e = .prohibited ↔ occurred check_6bd0c9510954_14 e :=
  event_iff check_6bd0c9510954_14 e
example : tests check_6bd0c9510954_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第八条（节选）　引进国家或者其他省级蚕品种审定委员会审定通过的蚕品种，应当进行区域适应性试养；
正向行为及其限定核对
-/
def check_8917d8171631_8 : Rule :=
  ⟨"引进国家或者其他省级蚕品种审定委员会审定通过的蚕品种，", .duty, none, "进行", "区域适应性试养"⟩
theorem rule_8917d8171631_8 (e : Evidence) :
    review check_8917d8171631_8 e = .fulfilled ∨ review check_8917d8171631_8 e = .exercised ∨
      review check_8917d8171631_8 e = .prohibited ↔ occurred check_8917d8171631_8 e :=
  event_iff check_8917d8171631_8 e
example : tests check_8917d8171631_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第十八条（节选）　有关单位和个人在罚没、估价、拍卖赃物中，应当做好赃物的保管、交接与监督工作，
正向行为及其限定核对
-/
def check_fb53560c8771_18 : Rule :=
  ⟨"有关单位和个人在罚没、估价、拍卖赃物中，", .duty, none, "做好", "赃物的保管、交接与监督工作"⟩
theorem rule_fb53560c8771_18 (e : Evidence) :
    review check_fb53560c8771_18 e = .fulfilled ∨ review check_fb53560c8771_18 e = .exercised ∨
      review check_fb53560c8771_18 e = .prohibited ↔ occurred check_fb53560c8771_18 e :=
  event_iff check_fb53560c8771_18 e
example : tests check_fb53560c8771_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第十四条（节选）　开展非物质文化遗产调查、考察、采访和实物征集等活动时，应当征得当事人的同意，
正向行为及其限定核对
-/
def check_f7666d3403b1_14 : Rule :=
  ⟨"开展非物质文化遗产调查、考察、采访和实物征集等活动时，", .duty, none, "征得", "当事人的同意"⟩
theorem rule_f7666d3403b1_14 (e : Evidence) :
    review check_f7666d3403b1_14 e = .fulfilled ∨ review check_f7666d3403b1_14 e = .exercised ∨
      review check_f7666d3403b1_14 e = .prohibited ↔ occurred check_f7666d3403b1_14 e :=
  event_iff check_f7666d3403b1_14 e
example : tests check_f7666d3403b1_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
