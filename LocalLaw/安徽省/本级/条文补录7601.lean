import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第五十七条（节选）　自贸试验区应当优化法治环境、政务环境、市场环境、社会环境，
正向行为及其限定核对
-/
def check_9698b9dfea35_57 : Rule :=
  ⟨"自贸试验区", .duty, none, "优化", "法治环境、政务环境、市场环境、社会环境"⟩
theorem rule_9698b9dfea35_57 (e : Evidence) :
    review check_9698b9dfea35_57 e = .fulfilled ∨ review check_9698b9dfea35_57 e = .exercised ∨
      review check_9698b9dfea35_57 e = .prohibited ↔ occurred check_9698b9dfea35_57 e :=
  event_iff check_9698b9dfea35_57 e
example : tests check_9698b9dfea35_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第三十九条（节选）　乡镇人民代表大会代表执行代表职务，乡镇应当给予必要的物质保障，
正向行为及其限定核对
-/
def check_c2c6ff74b783_39 : Rule :=
  ⟨"乡镇人民代表大会代表执行代表职务，乡镇", .duty, none, "给予", "必要的物质保障"⟩
theorem rule_c2c6ff74b783_39 (e : Evidence) :
    review check_c2c6ff74b783_39 e = .fulfilled ∨ review check_c2c6ff74b783_39 e = .exercised ∨
      review check_c2c6ff74b783_39 e = .prohibited ↔ occurred check_c2c6ff74b783_39 e :=
  event_iff check_c2c6ff74b783_39 e
example : tests check_c2c6ff74b783_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第四十条（节选）　乡镇人民代表大会代表应当出席人民代表大会会议，
正向行为及其限定核对
-/
def check_c2c6ff74b783_40 : Rule :=
  ⟨"乡镇人民代表大会代表", .duty, none, "出席", "人民代表大会会议"⟩
theorem rule_c2c6ff74b783_40 (e : Evidence) :
    review check_c2c6ff74b783_40 e = .fulfilled ∨ review check_c2c6ff74b783_40 e = .exercised ∨
      review check_c2c6ff74b783_40 e = .prohibited ↔ occurred check_c2c6ff74b783_40 e :=
  event_iff check_c2c6ff74b783_40 e
example : tests check_c2c6ff74b783_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第四十条（节选）　经营性人力资源服务机构接受用人单位委托，提供人力资源服务外包的，不得改变用人单位与个人的劳动关系，
禁止行为与对象同案核对
-/
def check_9979e6132a52_40 : Rule :=
  ⟨"经营性人力资源服务机构接受用人单位委托，提供人力资源服务外包的，", .ban, none, "改变", "用人单位与个人的劳动关系"⟩
theorem rule_9979e6132a52_40 (e : Evidence) :
    review check_9979e6132a52_40 e = .fulfilled ∨ review check_9979e6132a52_40 e = .exercised ∨
      review check_9979e6132a52_40 e = .prohibited ↔ occurred check_9979e6132a52_40 e :=
  event_iff check_9979e6132a52_40 e
example : tests check_9979e6132a52_40 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第八十三条（节选）　法规草案与其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_f6f074ff7291_83 : Rule :=
  ⟨"法规草案与其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_f6f074ff7291_83 (e : Evidence) :
    review check_f6f074ff7291_83 e = .fulfilled ∨ review check_f6f074ff7291_83 e = .exercised ∨
      review check_f6f074ff7291_83 e = .prohibited ↔ occurred check_f6f074ff7291_83 e :=
  event_iff check_f6f074ff7291_83 e
example : tests check_f6f074ff7291_83 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dce578ea3239
原文节选
第二十条（节选）　担任专门委员会或者常务委员会工作机构职务的常务委员会组成人员，应当遵守专门委员会或者工作机构的工作规则和制度，
正向行为及其限定核对
-/
def check_31e115af7719_20 : Rule :=
  ⟨"担任专门委员会或者常务委员会工作机构职务的常务委员会组成人员，", .duty, none, "遵守", "专门委员会或者工作机构的工作规则和制度"⟩
theorem rule_31e115af7719_20 (e : Evidence) :
    review check_31e115af7719_20 e = .fulfilled ∨ review check_31e115af7719_20 e = .exercised ∨
      review check_31e115af7719_20 e = .prohibited ↔ occurred check_31e115af7719_20 e :=
  event_iff check_31e115af7719_20 e
example : tests check_31e115af7719_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第七条（节选）　各级人民政府对在人民调解工作中做出显著成绩的人民调解委员会和人民调解员，应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_d4b4f63cb8ab_7 : Rule :=
  ⟨"各级人民政府对在人民调解工作中做出显著成绩的人民调解委员会和人民调解员，", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_d4b4f63cb8ab_7 (e : Evidence) :
    review check_d4b4f63cb8ab_7 e = .fulfilled ∨ review check_d4b4f63cb8ab_7 e = .exercised ∨
      review check_d4b4f63cb8ab_7 e = .prohibited ↔ occurred check_d4b4f63cb8ab_7 e :=
  event_iff check_d4b4f63cb8ab_7 e
example : tests check_d4b4f63cb8ab_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第九条（节选）　任何单位或者个人不得侵占企业和企业经营管理者财产及其合法收益，
禁止行为与对象同案核对
-/
def check_7a3bfb0c86f2_9 : Rule :=
  ⟨"任何单位或者个人", .ban, none, "侵占", "企业和企业经营管理者财产及其合法收益"⟩
theorem rule_7a3bfb0c86f2_9 (e : Evidence) :
    review check_7a3bfb0c86f2_9 e = .fulfilled ∨ review check_7a3bfb0c86f2_9 e = .exercised ∨
      review check_7a3bfb0c86f2_9 e = .prohibited ↔ occurred check_7a3bfb0c86f2_9 e :=
  event_iff check_7a3bfb0c86f2_9 e
example : tests check_7a3bfb0c86f2_9 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第三十七条（节选）　公司高级管理人员不得作为职工董事、职工监事候选人。
禁止行为与对象同案核对
-/
def check_a57eea822575_37 : Rule :=
  ⟨"公司高级管理人员", .ban, none, "作为", "职工董事、职工监事候选人"⟩
theorem rule_a57eea822575_37 (e : Evidence) :
    review check_a57eea822575_37 e = .fulfilled ∨ review check_a57eea822575_37 e = .exercised ∨
      review check_a57eea822575_37 e = .prohibited ↔ occurred check_a57eea822575_37 e :=
  event_iff check_a57eea822575_37 e
example : tests check_a57eea822575_37 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第十四条（节选）　邮政、电信、民航、铁路、公路、供电、供水、供气、广播电视等公用事业企业，不得擅自提高政府定价或者超出政府指导价规定的幅度制定价格，
禁止行为明示修饰语核对
-/
def check_638c84fa5d80_14 : Rule :=
  ⟨"邮政、电信、民航、铁路、公路、供电、供水、供气、广播电视等公用事业企业，", .ban, (some "擅自"), "提高", "政府定价或者超出政府指导价规定的幅度制定价格"⟩
theorem rule_638c84fa5d80_14 (e : Evidence) :
    review check_638c84fa5d80_14 e = .fulfilled ∨ review check_638c84fa5d80_14 e = .exercised ∨
      review check_638c84fa5d80_14 e = .prohibited ↔ occurred check_638c84fa5d80_14 e :=
  event_iff check_638c84fa5d80_14 e
example : tests check_638c84fa5d80_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第二十四条（节选）　大中型基础设施建设工程、使用财政资金的建设工程以及开发区、工业园区内的建设工程，应当使用散装水泥、预拌混凝土和预拌砂浆。
正向行为及其限定核对
-/
def check_ac211aa3058c_24 : Rule :=
  ⟨"大中型基础设施建设工程、使用财政资金的建设工程以及开发区、工业园区内的建设工程，", .duty, none, "使用", "散装水泥、预拌混凝土和预拌砂浆"⟩
theorem rule_ac211aa3058c_24 (e : Evidence) :
    review check_ac211aa3058c_24 e = .fulfilled ∨ review check_ac211aa3058c_24 e = .exercised ∨
      review check_ac211aa3058c_24 e = .prohibited ↔ occurred check_ac211aa3058c_24 e :=
  event_iff check_ac211aa3058c_24 e
example : tests check_ac211aa3058c_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第二十九条（节选）　散装水泥、预拌混凝土和预拌砂浆专用车辆的所有人或者管理人应当使用符合国家标准的专用车型，
正向行为及其限定核对
-/
def check_ac211aa3058c_29 : Rule :=
  ⟨"散装水泥、预拌混凝土和预拌砂浆专用车辆的所有人或者管理人", .duty, none, "使用", "符合国家标准的专用车型"⟩
theorem rule_ac211aa3058c_29 (e : Evidence) :
    review check_ac211aa3058c_29 e = .fulfilled ∨ review check_ac211aa3058c_29 e = .exercised ∨
      review check_ac211aa3058c_29 e = .prohibited ↔ occurred check_ac211aa3058c_29 e :=
  event_iff check_ac211aa3058c_29 e
example : tests check_ac211aa3058c_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第十三条（节选）　政府设立的研究开发机构、高等院校应当加强对科技成果转化的管理、组织和协调，
正向行为及其限定核对
-/
def check_b856d81d772a_13 : Rule :=
  ⟨"政府设立的研究开发机构、高等院校", .duty, none, "加强", "对科技成果转化的管理、组织和协调"⟩
theorem rule_b856d81d772a_13 (e : Evidence) :
    review check_b856d81d772a_13 e = .fulfilled ∨ review check_b856d81d772a_13 e = .exercised ∨
      review check_b856d81d772a_13 e = .prohibited ↔ occurred check_b856d81d772a_13 e :=
  event_iff check_b856d81d772a_13 e
example : tests check_b856d81d772a_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第十一条（节选）　任何单位和个人不得妨碍公共信息基础设施建设，
禁止行为与对象同案核对
-/
def check_37bd207a107a_11 : Rule :=
  ⟨"任何单位和个人", .ban, none, "妨碍", "公共信息基础设施建设"⟩
theorem rule_37bd207a107a_11 (e : Evidence) :
    review check_37bd207a107a_11 e = .fulfilled ∨ review check_37bd207a107a_11 e = .exercised ∨
      review check_37bd207a107a_11 e = .prohibited ↔ occurred check_37bd207a107a_11 e :=
  event_iff check_37bd207a107a_11 e
example : tests check_37bd207a107a_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第九条（节选）　担任公证员应当符合《中华人民共和国公证法》规定的条件，
正向行为及其限定核对
-/
def check_76c26e2caae5_9 : Rule :=
  ⟨"担任公证员", .duty, none, "符合", "《中华人民共和国公证法》规定的条件"⟩
theorem rule_76c26e2caae5_9 (e : Evidence) :
    review check_76c26e2caae5_9 e = .fulfilled ∨ review check_76c26e2caae5_9 e = .exercised ∨
      review check_76c26e2caae5_9 e = .prohibited ↔ occurred check_76c26e2caae5_9 e :=
  event_iff check_76c26e2caae5_9 e
example : tests check_76c26e2caae5_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第二十条（节选）　禁止破坏公路、公路用地范围内的绿化物。
禁止行为与对象同案核对
-/
def check_1546c9175fe3_20 : Rule :=
  ⟨"", .ban, none, "破坏", "公路、公路用地范围内的绿化物"⟩
theorem rule_1546c9175fe3_20 (e : Evidence) :
    review check_1546c9175fe3_20 e = .fulfilled ∨ review check_1546c9175fe3_20 e = .exercised ∨
      review check_1546c9175fe3_20 e = .prohibited ↔ occurred check_1546c9175fe3_20 e :=
  event_iff check_1546c9175fe3_20 e
example : tests check_1546c9175fe3_20 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第二条（节选）　律师应当维护当事人合法权益，
正向行为及其限定核对
-/
def check_24e6fb19d3e7_2 : Rule :=
  ⟨"律师", .duty, none, "维护", "当事人合法权益"⟩
theorem rule_24e6fb19d3e7_2 (e : Evidence) :
    review check_24e6fb19d3e7_2 e = .fulfilled ∨ review check_24e6fb19d3e7_2 e = .exercised ∨
      review check_24e6fb19d3e7_2 e = .prohibited ↔ occurred check_24e6fb19d3e7_2 e :=
  event_iff check_24e6fb19d3e7_2 e
example : tests check_24e6fb19d3e7_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第十五条（节选）　任何组织和个人未经法定程序，不得擅自改变养老服务设施建设用地用途或者养老服务设施使用性质，
禁止行为明示修饰语核对
-/
def check_11ce53b2c413_15 : Rule :=
  ⟨"任何组织和个人未经法定程序，", .ban, (some "擅自"), "改变", "养老服务设施建设用地用途或者养老服务设施使用性质"⟩
theorem rule_11ce53b2c413_15 (e : Evidence) :
    review check_11ce53b2c413_15 e = .fulfilled ∨ review check_11ce53b2c413_15 e = .exercised ∨
      review check_11ce53b2c413_15 e = .prohibited ↔ occurred check_11ce53b2c413_15 e :=
  event_iff check_11ce53b2c413_15 e
example : tests check_11ce53b2c413_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第十九条（节选）　探访可以委托村民委员会、居民委员会，
可选行为及其限定核对
-/
def check_11ce53b2c413_19 : Rule :=
  ⟨"探访", .option, none, "委托", "村民委员会、居民委员会"⟩
theorem rule_11ce53b2c413_19 (e : Evidence) :
    review check_11ce53b2c413_19 e = .fulfilled ∨ review check_11ce53b2c413_19 e = .exercised ∨
      review check_11ce53b2c413_19 e = .prohibited ↔ occurred check_11ce53b2c413_19 e :=
  event_iff check_11ce53b2c413_19 e
example : tests check_11ce53b2c413_19 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第八条（节选）　实行省级垂直管理的部门，财政收支、财务收支数额较大或者下属单位较多的国家机关、事业单位、社会团体以及其他单位，应当加强内部审计机构建设，
正向行为及其限定核对
-/
def check_403083af73ea_8 : Rule :=
  ⟨"实行省级垂直管理的部门，财政收支、财务收支数额较大或者下属单位较多的国家机关、事业单位、社会团体以及其他单位，", .duty, none, "加强", "内部审计机构建设"⟩
theorem rule_403083af73ea_8 (e : Evidence) :
    review check_403083af73ea_8 e = .fulfilled ∨ review check_403083af73ea_8 e = .exercised ∨
      review check_403083af73ea_8 e = .prohibited ↔ occurred check_403083af73ea_8 e :=
  event_iff check_403083af73ea_8 e
example : tests check_403083af73ea_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第十条（节选）　内部审计机构和内部审计人员履行职责所需经费，应当列入本单位财务预算，
正向行为及其限定核对
-/
def check_403083af73ea_10 : Rule :=
  ⟨"内部审计机构和内部审计人员履行职责所需经费，", .duty, none, "列入", "本单位财务预算"⟩
theorem rule_403083af73ea_10 (e : Evidence) :
    review check_403083af73ea_10 e = .fulfilled ∨ review check_403083af73ea_10 e = .exercised ∨
      review check_403083af73ea_10 e = .prohibited ↔ occurred check_403083af73ea_10 e :=
  event_iff check_403083af73ea_10 e
example : tests check_403083af73ea_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第十九条（节选）　从事农业机械技术培训的学校应当适应农业机械化事业发展的需要，
正向行为及其限定核对
-/
def check_ad99656251ee_19 : Rule :=
  ⟨"从事农业机械技术培训的学校", .duty, none, "适应", "农业机械化事业发展的需要"⟩
theorem rule_ad99656251ee_19 (e : Evidence) :
    review check_ad99656251ee_19 e = .fulfilled ∨ review check_ad99656251ee_19 e = .exercised ∨
      review check_ad99656251ee_19 e = .prohibited ↔ occurred check_ad99656251ee_19 e :=
  event_iff check_ad99656251ee_19 e
example : tests check_ad99656251ee_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第二十三条（节选）　农村能源产品的生产必须符合国家、行业或者地方标准，
正向行为及其限定核对
-/
def check_4d620c48defe_23 : Rule :=
  ⟨"农村能源产品的生产", .duty, none, "符合", "国家、行业或者地方标准"⟩
theorem rule_4d620c48defe_23 (e : Evidence) :
    review check_4d620c48defe_23 e = .fulfilled ∨ review check_4d620c48defe_23 e = .exercised ∨
      review check_4d620c48defe_23 e = .prohibited ↔ occurred check_4d620c48defe_23 e :=
  event_iff check_4d620c48defe_23 e
example : tests check_4d620c48defe_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第八条（节选）　经营者不得擅自使用他人的企业名称、姓名、字号或者代表其名称、姓名的标志、图形、文字、代号，
禁止行为明示修饰语核对
-/
def check_9dac0ab1fb2e_8 : Rule :=
  ⟨"经营者", .ban, (some "擅自"), "使用", "他人的企业名称、姓名、字号或者代表其名称、姓名的标志、图形、文字、代号"⟩
theorem rule_9dac0ab1fb2e_8 (e : Evidence) :
    review check_9dac0ab1fb2e_8 e = .fulfilled ∨ review check_9dac0ab1fb2e_8 e = .exercised ∨
      review check_9dac0ab1fb2e_8 e = .prohibited ↔ occurred check_9dac0ab1fb2e_8 e :=
  event_iff check_9dac0ab1fb2e_8 e
example : tests check_9dac0ab1fb2e_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第十五条（节选）　经营者不得利用有奖销售手段推销质次价高的商品。
禁止行为与对象同案核对
-/
def check_9dac0ab1fb2e_15 : Rule :=
  ⟨"经营者", .ban, none, "利用", "有奖销售手段推销质次价高的商品"⟩
theorem rule_9dac0ab1fb2e_15 (e : Evidence) :
    review check_9dac0ab1fb2e_15 e = .fulfilled ∨ review check_9dac0ab1fb2e_15 e = .exercised ∨
      review check_9dac0ab1fb2e_15 e = .prohibited ↔ occurred check_9dac0ab1fb2e_15 e :=
  event_iff check_9dac0ab1fb2e_15 e
example : tests check_9dac0ab1fb2e_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第十六条（节选）　财政拨款或者补贴的建筑工程和国家投资的生产性项目，应当使用新型墙体材料。
正向行为及其限定核对
-/
def check_f331111242ed_16 : Rule :=
  ⟨"财政拨款或者补贴的建筑工程和国家投资的生产性项目，", .duty, none, "使用", "新型墙体材料"⟩
theorem rule_f331111242ed_16 (e : Evidence) :
    review check_f331111242ed_16 e = .fulfilled ∨ review check_f331111242ed_16 e = .exercised ∨
      review check_f331111242ed_16 e = .prohibited ↔ occurred check_f331111242ed_16 e :=
  event_iff check_f331111242ed_16 e
example : tests check_f331111242ed_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第六条（节选）　开展备案审查工作应当贯彻全过程人民民主理念，
正向行为及其限定核对
-/
def check_b59bc37483d7_6 : Rule :=
  ⟨"开展备案审查工作", .duty, none, "贯彻", "全过程人民民主理念"⟩
theorem rule_b59bc37483d7_6 (e : Evidence) :
    review check_b59bc37483d7_6 e = .fulfilled ∨ review check_b59bc37483d7_6 e = .exercised ∨
      review check_b59bc37483d7_6 e = .prohibited ↔ occurred check_b59bc37483d7_6 e :=
  event_iff check_b59bc37483d7_6 e
example : tests check_b59bc37483d7_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第六条（节选）　地方各级人民代表大会的代表应当具有广泛的代表性，
正向行为及其限定核对
-/
def check_8238333422ae_6 : Rule :=
  ⟨"地方各级人民代表大会的代表", .duty, none, "具有", "广泛的代表性"⟩
theorem rule_8238333422ae_6 (e : Evidence) :
    review check_8238333422ae_6 e = .fulfilled ∨ review check_8238333422ae_6 e = .exercised ∨
      review check_8238333422ae_6 e = .prohibited ↔ occurred check_8238333422ae_6 e :=
  event_iff check_8238333422ae_6 e
example : tests check_8238333422ae_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第十二条（节选）　商会可以帮助会员与政府及其有关部门之间进行沟通和联系，
可选行为及其限定核对
-/
def check_9a2f85d84462_12 : Rule :=
  ⟨"商会", .option, none, "帮助", "会员与政府及其有关部门之间进行沟通和联系"⟩
theorem rule_9a2f85d84462_12 (e : Evidence) :
    review check_9a2f85d84462_12 e = .fulfilled ∨ review check_9a2f85d84462_12 e = .exercised ∨
      review check_9a2f85d84462_12 e = .prohibited ↔ occurred check_9a2f85d84462_12 e :=
  event_iff check_9a2f85d84462_12 e
example : tests check_9a2f85d84462_12 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第二十条（节选）　工商联应当参与劳动关系协调，
正向行为及其限定核对
-/
def check_9a2f85d84462_20 : Rule :=
  ⟨"工商联", .duty, none, "参与", "劳动关系协调"⟩
theorem rule_9a2f85d84462_20 (e : Evidence) :
    review check_9a2f85d84462_20 e = .fulfilled ∨ review check_9a2f85d84462_20 e = .exercised ∨
      review check_9a2f85d84462_20 e = .prohibited ↔ occurred check_9a2f85d84462_20 e :=
  event_iff check_9a2f85d84462_20 e
example : tests check_9a2f85d84462_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第十九条（节选）　在城市市区行驶的交通运输工具，应当保持外型完好、整洁，
正向行为及其限定核对
-/
def check_1c86b9f9bc44_19 : Rule :=
  ⟨"在城市市区行驶的交通运输工具，", .duty, none, "保持", "外型完好、整洁"⟩
theorem rule_1c86b9f9bc44_19 (e : Evidence) :
    review check_1c86b9f9bc44_19 e = .fulfilled ∨ review check_1c86b9f9bc44_19 e = .exercised ∨
      review check_1c86b9f9bc44_19 e = .prohibited ↔ occurred check_1c86b9f9bc44_19 e :=
  event_iff check_1c86b9f9bc44_19 e
example : tests check_1c86b9f9bc44_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第四十四条（节选）　燃气经营企业应当设置安全生产管理机构或者配备专职安全生产管理人员，
正向行为及其限定核对
-/
def check_5a97323663a8_44 : Rule :=
  ⟨"燃气经营企业", .duty, none, "设置", "安全生产管理机构或者配备专职安全生产管理人员"⟩
theorem rule_5a97323663a8_44 (e : Evidence) :
    review check_5a97323663a8_44 e = .fulfilled ∨ review check_5a97323663a8_44 e = .exercised ∨
      review check_5a97323663a8_44 e = .prohibited ↔ occurred check_5a97323663a8_44 e :=
  event_iff check_5a97323663a8_44 e
example : tests check_5a97323663a8_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第二十九条（节选）　行业调解、商事调解、律师调解等调解活动，可以参照人民调解程序开展。
可选行为及其限定核对
-/
def check_45e59abc919f_29 : Rule :=
  ⟨"行业调解、商事调解、律师调解等调解活动，", .option, none, "参照", "人民调解程序开展"⟩
theorem rule_45e59abc919f_29 (e : Evidence) :
    review check_45e59abc919f_29 e = .fulfilled ∨ review check_45e59abc919f_29 e = .exercised ∨
      review check_45e59abc919f_29 e = .prohibited ↔ occurred check_45e59abc919f_29 e :=
  event_iff check_45e59abc919f_29 e
example : tests check_45e59abc919f_29 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第四条（节选）　学前教育应当贯彻国家教育方针，
正向行为及其限定核对
-/
def check_4a2203e96636_4 : Rule :=
  ⟨"学前教育", .duty, none, "贯彻", "国家教育方针"⟩
theorem rule_4a2203e96636_4 (e : Evidence) :
    review check_4a2203e96636_4 e = .fulfilled ∨ review check_4a2203e96636_4 e = .exercised ∨
      review check_4a2203e96636_4 e = .prohibited ↔ occurred check_4a2203e96636_4 e :=
  event_iff check_4a2203e96636_4 e
example : tests check_4a2203e96636_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第九条（节选）　幼儿园的布局，应当体现本行政区域内幼儿的数量分布、变化、保育和教育需求等情况，
正向行为及其限定核对
-/
def check_4a2203e96636_9 : Rule :=
  ⟨"幼儿园的布局，", .duty, none, "体现", "本行政区域内幼儿的数量分布、变化、保育和教育需求等情况"⟩
theorem rule_4a2203e96636_9 (e : Evidence) :
    review check_4a2203e96636_9 e = .fulfilled ∨ review check_4a2203e96636_9 e = .exercised ∨
      review check_4a2203e96636_9 e = .prohibited ↔ occurred check_4a2203e96636_9 e :=
  event_iff check_4a2203e96636_9 e
example : tests check_4a2203e96636_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第七条（节选）　宗教不得干预行政、司法、教育等国家职能实施。
禁止行为与对象同案核对
-/
def check_761811f510b9_7 : Rule :=
  ⟨"宗教", .ban, none, "干预", "行政、司法、教育等国家职能实施"⟩
theorem rule_761811f510b9_7 (e : Evidence) :
    review check_761811f510b9_7 e = .fulfilled ∨ review check_761811f510b9_7 e = .exercised ∨
      review check_761811f510b9_7 e = .prohibited ↔ occurred check_761811f510b9_7 e :=
  event_iff check_761811f510b9_7 e
example : tests check_761811f510b9_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第二十五条（节选）　有关单位和个人在宗教活动场所内设立商业服务网点、举办陈列展览、拍摄电影电视片和开展其他活动，应当事先征得该宗教活动场所同意，
正向行为及其限定核对
-/
def check_761811f510b9_25 : Rule :=
  ⟨"有关单位和个人在宗教活动场所内设立商业服务网点、举办陈列展览、拍摄电影电视片和开展其他活动，", .duty, (some "事先"), "征得", "该宗教活动场所同意"⟩
theorem rule_761811f510b9_25 (e : Evidence) :
    review check_761811f510b9_25 e = .fulfilled ∨ review check_761811f510b9_25 e = .exercised ∨
      review check_761811f510b9_25 e = .prohibited ↔ occurred check_761811f510b9_25 e :=
  event_iff check_761811f510b9_25 e
example : tests check_761811f510b9_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第二十九条（节选）　代表的活动经费，应当列入本级财政预算予以保障，
正向行为及其限定核对
-/
def check_18ed021294cb_29 : Rule :=
  ⟨"代表的活动经费，", .duty, none, "列入", "本级财政预算予以保障"⟩
theorem rule_18ed021294cb_29 (e : Evidence) :
    review check_18ed021294cb_29 e = .fulfilled ∨ review check_18ed021294cb_29 e = .exercised ∨
      review check_18ed021294cb_29 e = .prohibited ↔ occurred check_18ed021294cb_29 e :=
  event_iff check_18ed021294cb_29 e
example : tests check_18ed021294cb_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第十一条（节选）　公共图书馆的名称、馆址等应当纳入城镇路标、路牌、公共交通等公共标识系统。
正向行为及其限定核对
-/
def check_497408186716_11 : Rule :=
  ⟨"公共图书馆的名称、馆址等", .duty, none, "纳入", "城镇路标、路牌、公共交通等公共标识系统"⟩
theorem rule_497408186716_11 (e : Evidence) :
    review check_497408186716_11 e = .fulfilled ∨ review check_497408186716_11 e = .exercised ∨
      review check_497408186716_11 e = .prohibited ↔ occurred check_497408186716_11 e :=
  event_iff check_497408186716_11 e
example : tests check_497408186716_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第三条（节选）　农村土地承包采取农村集体经济组织内部的家庭承包方式，不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地，可以采取招标、拍卖、公开协商等方式承包。
可选行为及其限定核对
-/
def check_f13257741bc5_3 : Rule :=
  ⟨"农村土地承包采取农村集体经济组织内部的家庭承包方式，不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地，", .option, none, "采取", "招标、拍卖、公开协商等方式承包"⟩
theorem rule_f13257741bc5_3 (e : Evidence) :
    review check_f13257741bc5_3 e = .fulfilled ∨ review check_f13257741bc5_3 e = .exercised ∨
      review check_f13257741bc5_3 e = .prohibited ↔ occurred check_f13257741bc5_3 e :=
  event_iff check_f13257741bc5_3 e
example : tests check_f13257741bc5_3 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第三十一条（节选）　农贸市场、农产品批发市场等应当加强环境卫生管理，
正向行为及其限定核对
-/
def check_0f9032ecef29_31 : Rule :=
  ⟨"农贸市场、农产品批发市场等", .duty, none, "加强", "环境卫生管理"⟩
theorem rule_0f9032ecef29_31 (e : Evidence) :
    review check_0f9032ecef29_31 e = .fulfilled ∨ review check_0f9032ecef29_31 e = .exercised ∨
      review check_0f9032ecef29_31 e = .prohibited ↔ occurred check_0f9032ecef29_31 e :=
  event_iff check_0f9032ecef29_31 e
example : tests check_0f9032ecef29_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第三十四条（节选）　农田灌溉用水应当符合相应的水质标准，
正向行为及其限定核对
-/
def check_f81f171ae96c_34 : Rule :=
  ⟨"农田灌溉用水", .duty, none, "符合", "相应的水质标准"⟩
theorem rule_f81f171ae96c_34 (e : Evidence) :
    review check_f81f171ae96c_34 e = .fulfilled ∨ review check_f81f171ae96c_34 e = .exercised ∨
      review check_f81f171ae96c_34 e = .prohibited ↔ occurred check_f81f171ae96c_34 e :=
  event_iff check_f81f171ae96c_34 e
example : tests check_f81f171ae96c_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第三条（节选）　工会应当提高工作人员思想政治素质和业务知识水平，
正向行为及其限定核对
-/
def check_62a0a78be093_3 : Rule :=
  ⟨"工会", .duty, none, "提高", "工作人员思想政治素质和业务知识水平"⟩
theorem rule_62a0a78be093_3 (e : Evidence) :
    review check_62a0a78be093_3 e = .fulfilled ∨ review check_62a0a78be093_3 e = .exercised ∨
      review check_62a0a78be093_3 e = .prohibited ↔ occurred check_62a0a78be093_3 e :=
  event_iff check_62a0a78be093_3 e
example : tests check_62a0a78be093_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第二十三条（节选）　接受分包的人应当具备相应的资格条件，
正向行为及其限定核对
-/
def check_a387c888d0f2_23 : Rule :=
  ⟨"接受分包的人", .duty, none, "具备", "相应的资格条件"⟩
theorem rule_a387c888d0f2_23 (e : Evidence) :
    review check_a387c888d0f2_23 e = .fulfilled ∨ review check_a387c888d0f2_23 e = .exercised ∨
      review check_a387c888d0f2_23 e = .prohibited ↔ occurred check_a387c888d0f2_23 e :=
  event_iff check_a387c888d0f2_23 e
example : tests check_a387c888d0f2_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第六条（节选）　机关、团体、企业事业单位和其他组织应当加强本单位档案工作，
正向行为及其限定核对
-/
def check_2e0a6486a30a_6 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", .duty, none, "加强", "本单位档案工作"⟩
theorem rule_2e0a6486a30a_6 (e : Evidence) :
    review check_2e0a6486a30a_6 e = .fulfilled ∨ review check_2e0a6486a30a_6 e = .exercised ∨
      review check_2e0a6486a30a_6 e = .prohibited ↔ occurred check_2e0a6486a30a_6 e :=
  event_iff check_2e0a6486a30a_6 e
example : tests check_2e0a6486a30a_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第十九条（节选）　设置渔具、种植水生植物，不得影响航运和行洪。
禁止行为与对象同案核对
-/
def check_8d566647e2ed_19 : Rule :=
  ⟨"设置渔具、种植水生植物，", .ban, none, "影响", "航运和行洪"⟩
theorem rule_8d566647e2ed_19 (e : Evidence) :
    review check_8d566647e2ed_19 e = .fulfilled ∨ review check_8d566647e2ed_19 e = .exercised ∨
      review check_8d566647e2ed_19 e = .prohibited ↔ occurred check_8d566647e2ed_19 e :=
  event_iff check_8d566647e2ed_19 e
example : tests check_8d566647e2ed_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第三条（节选）　各级人民政府应当优化职业教育类型定位，
正向行为及其限定核对
-/
def check_43547675e9f6_3 : Rule :=
  ⟨"各级人民政府", .duty, none, "优化", "职业教育类型定位"⟩
theorem rule_43547675e9f6_3 (e : Evidence) :
    review check_43547675e9f6_3 e = .fulfilled ∨ review check_43547675e9f6_3 e = .exercised ∨
      review check_43547675e9f6_3 e = .prohibited ↔ occurred check_43547675e9f6_3 e :=
  event_iff check_43547675e9f6_3 e
example : tests check_43547675e9f6_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第三十六条（节选）　与防洪有关的水工程设施，采取承包、租赁、股份制或者股份合作制等方式经营的，经营者应当承担相应的防洪责任，
正向行为及其限定核对
-/
def check_e15fc4cfeab0_36 : Rule :=
  ⟨"与防洪有关的水工程设施，采取承包、租赁、股份制或者股份合作制等方式经营的，经营者", .duty, none, "承担", "相应的防洪责任"⟩
theorem rule_e15fc4cfeab0_36 (e : Evidence) :
    review check_e15fc4cfeab0_36 e = .fulfilled ∨ review check_e15fc4cfeab0_36 e = .exercised ∨
      review check_e15fc4cfeab0_36 e = .prohibited ↔ occurred check_e15fc4cfeab0_36 e :=
  event_iff check_e15fc4cfeab0_36 e
example : tests check_e15fc4cfeab0_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第三十六条（节选）　采取暂停拨付款项措施不得影响被审计单位的合法业务活动和生产经营活动。
禁止行为与对象同案核对
-/
def check_21f3867fc71d_36 : Rule :=
  ⟨"采取暂停拨付款项措施", .ban, none, "影响", "被审计单位的合法业务活动和生产经营活动"⟩
theorem rule_21f3867fc71d_36 (e : Evidence) :
    review check_21f3867fc71d_36 e = .fulfilled ∨ review check_21f3867fc71d_36 e = .exercised ∨
      review check_21f3867fc71d_36 e = .prohibited ↔ occurred check_21f3867fc71d_36 e :=
  event_iff check_21f3867fc71d_36 e
example : tests check_21f3867fc71d_36 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第二十条（节选）　父母是实施家庭教育的主体，应当全面履行家庭教育义务；
正向行为及其限定核对
-/
def check_129b2d25c469_20 : Rule :=
  ⟨"父母是实施家庭教育的主体，", .duty, (some "全面"), "履行", "家庭教育义务"⟩
theorem rule_129b2d25c469_20 (e : Evidence) :
    review check_129b2d25c469_20 e = .fulfilled ∨ review check_129b2d25c469_20 e = .exercised ∨
      review check_129b2d25c469_20 e = .prohibited ↔ occurred check_129b2d25c469_20 e :=
  event_iff check_129b2d25c469_20 e
example : tests check_129b2d25c469_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第三条（节选）　市政设施管理应当尊重城市发展规律，
正向行为及其限定核对
-/
def check_e721475e534e_3 : Rule :=
  ⟨"市政设施管理", .duty, none, "尊重", "城市发展规律"⟩
theorem rule_e721475e534e_3 (e : Evidence) :
    review check_e721475e534e_3 e = .fulfilled ∨ review check_e721475e534e_3 e = .exercised ∨
      review check_e721475e534e_3 e = .prohibited ↔ occurred check_e721475e534e_3 e :=
  event_iff check_e721475e534e_3 e
example : tests check_e721475e534e_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第十八条（节选）　市政设施建设工程的建设工期、造价编制和结算，应当符合国家和省制定的规范、标准、计价依据。
正向行为及其限定核对
-/
def check_e721475e534e_18 : Rule :=
  ⟨"市政设施建设工程的建设工期、造价编制和结算，", .duty, none, "符合", "国家和省制定的规范、标准、计价依据"⟩
theorem rule_e721475e534e_18 (e : Evidence) :
    review check_e721475e534e_18 e = .fulfilled ∨ review check_e721475e534e_18 e = .exercised ∨
      review check_e721475e534e_18 e = .prohibited ↔ occurred check_e721475e534e_18 e :=
  event_iff check_e721475e534e_18 e
example : tests check_e721475e534e_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第二十六条（节选）　市政设施养护、维修的专用车辆应当使用统一标志；
正向行为及其限定核对
-/
def check_e721475e534e_26 : Rule :=
  ⟨"市政设施养护、维修的专用车辆", .duty, none, "使用", "统一标志"⟩
theorem rule_e721475e534e_26 (e : Evidence) :
    review check_e721475e534e_26 e = .fulfilled ∨ review check_e721475e534e_26 e = .exercised ∨
      review check_e721475e534e_26 e = .prohibited ↔ occurred check_e721475e534e_26 e :=
  event_iff check_e721475e534e_26 e
example : tests check_e721475e534e_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第十六条（节选）　数字付费广播电视频道由用户自主选择，自愿订购，不得强制用户订购。
禁止行为与对象同案核对
-/
def check_a6fb4b4326b4_16 : Rule :=
  ⟨"数字付费广播电视频道由用户自主选择，自愿订购，", .ban, none, "强制", "用户订购"⟩
theorem rule_a6fb4b4326b4_16 (e : Evidence) :
    review check_a6fb4b4326b4_16 e = .fulfilled ∨ review check_a6fb4b4326b4_16 e = .exercised ∨
      review check_a6fb4b4326b4_16 e = .prohibited ↔ occurred check_a6fb4b4326b4_16 e :=
  event_iff check_a6fb4b4326b4_16 e
example : tests check_a6fb4b4326b4_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第二十三条（节选）　广播电台、电视台及广播电视站对其播放的节目内容，应当实行播前审查、重播重审。
正向行为及其限定核对
-/
def check_a6fb4b4326b4_23 : Rule :=
  ⟨"广播电台、电视台及广播电视站对其播放的节目内容，", .duty, none, "实行", "播前审查、重播重审"⟩
theorem rule_a6fb4b4326b4_23 (e : Evidence) :
    review check_a6fb4b4326b4_23 e = .fulfilled ∨ review check_a6fb4b4326b4_23 e = .exercised ∨
      review check_a6fb4b4326b4_23 e = .prohibited ↔ occurred check_a6fb4b4326b4_23 e :=
  event_iff check_a6fb4b4326b4_23 e
example : tests check_a6fb4b4326b4_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第二十二条（节选）　禁止承包单位将其承包的全部建设工程转包给他人，
禁止行为与对象同案核对
-/
def check_7e4076edc1b0_22 : Rule :=
  ⟨"", .ban, none, "承包", "单位将其承包的全部建设工程转包给他人"⟩
theorem rule_7e4076edc1b0_22 (e : Evidence) :
    review check_7e4076edc1b0_22 e = .fulfilled ∨ review check_7e4076edc1b0_22 e = .exercised ∨
      review check_7e4076edc1b0_22 e = .prohibited ↔ occurred check_7e4076edc1b0_22 e :=
  event_iff check_7e4076edc1b0_22 e
example : tests check_7e4076edc1b0_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第八条（节选）　使用国有资金的建设工程，应当采用工程量清单的计价方式；
正向行为及其限定核对
-/
def check_49976b2cb930_8 : Rule :=
  ⟨"使用国有资金的建设工程，", .duty, none, "采用", "工程量清单的计价方式"⟩
theorem rule_49976b2cb930_8 (e : Evidence) :
    review check_49976b2cb930_8 e = .fulfilled ∨ review check_49976b2cb930_8 e = .exercised ∨
      review check_49976b2cb930_8 e = .prohibited ↔ occurred check_49976b2cb930_8 e :=
  event_iff check_49976b2cb930_8 e
example : tests check_49976b2cb930_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第二十五条（节选）　从事营业性艺术培训，应当具备相应的教学条件，
正向行为及其限定核对
-/
def check_fe34fe33036a_25 : Rule :=
  ⟨"从事营业性艺术培训，", .duty, none, "具备", "相应的教学条件"⟩
theorem rule_fe34fe33036a_25 (e : Evidence) :
    review check_fe34fe33036a_25 e = .fulfilled ∨ review check_fe34fe33036a_25 e = .exercised ∨
      review check_fe34fe33036a_25 e = .prohibited ↔ occurred check_fe34fe33036a_25 e :=
  event_iff check_fe34fe33036a_25 e
example : tests check_fe34fe33036a_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第十三条（节选）　平台企业、平台用工合作企业应当依法保障新就业形态劳动者平等就业和选择职业的权利，
正向行为及其限定核对
-/
def check_e09639a590d7_13 : Rule :=
  ⟨"平台企业、平台用工合作企业", .duty, (some "依法"), "保障", "新就业形态劳动者平等就业和选择职业的权利"⟩
theorem rule_e09639a590d7_13 (e : Evidence) :
    review check_e09639a590d7_13 e = .fulfilled ∨ review check_e09639a590d7_13 e = .exercised ∨
      review check_e09639a590d7_13 e = .prohibited ↔ occurred check_e09639a590d7_13 e :=
  event_iff check_e09639a590d7_13 e
example : tests check_e09639a590d7_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第十五条（节选）　提名村民委员会成员候选人，不得委托他人投票。
禁止行为与对象同案核对
-/
def check_c9e3feb27a86_15 : Rule :=
  ⟨"提名村民委员会成员候选人，", .ban, none, "委托", "他人投票"⟩
theorem rule_c9e3feb27a86_15 (e : Evidence) :
    review check_c9e3feb27a86_15 e = .fulfilled ∨ review check_c9e3feb27a86_15 e = .exercised ∨
      review check_c9e3feb27a86_15 e = .prohibited ↔ occurred check_c9e3feb27a86_15 e :=
  event_iff check_c9e3feb27a86_15 e
example : tests check_c9e3feb27a86_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第二十四条（节选）　用人单位不得虚报安排残疾人就业人数，
禁止行为与对象同案核对
-/
def check_37b92f9c4313_24 : Rule :=
  ⟨"用人单位", .ban, none, "虚报", "安排残疾人就业人数"⟩
theorem rule_37b92f9c4313_24 (e : Evidence) :
    review check_37b92f9c4313_24 e = .fulfilled ∨ review check_37b92f9c4313_24 e = .exercised ∨
      review check_37b92f9c4313_24 e = .prohibited ↔ occurred check_37b92f9c4313_24 e :=
  event_iff check_37b92f9c4313_24 e
example : tests check_37b92f9c4313_24 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第三十一条（节选）　各级公共图书馆应当设立盲人阅览室或者阅览区域，
正向行为及其限定核对
-/
def check_37b92f9c4313_31 : Rule :=
  ⟨"各级公共图书馆", .duty, none, "设立", "盲人阅览室或者阅览区域"⟩
theorem rule_37b92f9c4313_31 (e : Evidence) :
    review check_37b92f9c4313_31 e = .fulfilled ∨ review check_37b92f9c4313_31 e = .exercised ∨
      review check_37b92f9c4313_31 e = .prohibited ↔ occurred check_37b92f9c4313_31 e :=
  event_iff check_37b92f9c4313_31 e
example : tests check_37b92f9c4313_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第四十一条（节选）　对经济困难或者其他原因确需法律援助或者司法救助的残疾人和残疾人家庭，当地法律援助机构应当依法提供法律援助，
正向行为及其限定核对
-/
def check_37b92f9c4313_41 : Rule :=
  ⟨"对经济困难或者其他原因确需法律援助或者司法救助的残疾人和残疾人家庭，当地法律援助机构", .duty, (some "依法"), "提供", "法律援助"⟩
theorem rule_37b92f9c4313_41 (e : Evidence) :
    review check_37b92f9c4313_41 e = .fulfilled ∨ review check_37b92f9c4313_41 e = .exercised ∨
      review check_37b92f9c4313_41 e = .prohibited ↔ occurred check_37b92f9c4313_41 e :=
  event_iff check_37b92f9c4313_41 e
example : tests check_37b92f9c4313_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第三十二条（节选）　生产清真食品、经营清真饮食的企业和个体工商户，应当保证清真食品加工、销售场所，
正向行为及其限定核对
-/
def check_0c2e78fc951c_32 : Rule :=
  ⟨"生产清真食品、经营清真饮食的企业和个体工商户，", .duty, none, "保证", "清真食品加工、销售场所"⟩
theorem rule_0c2e78fc951c_32 (e : Evidence) :
    review check_0c2e78fc951c_32 e = .fulfilled ∨ review check_0c2e78fc951c_32 e = .exercised ∨
      review check_0c2e78fc951c_32 e = .prohibited ↔ occurred check_0c2e78fc951c_32 e :=
  event_iff check_0c2e78fc951c_32 e
example : tests check_0c2e78fc951c_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第三十二条（节选）　水文监测人员在通航河道中或者桥上进行水文监测作业时，应当依法设置警示标志，
正向行为及其限定核对
-/
def check_bca1ff00ceb9_32 : Rule :=
  ⟨"水文监测人员在通航河道中或者桥上进行水文监测作业时，", .duty, (some "依法"), "设置", "警示标志"⟩
theorem rule_bca1ff00ceb9_32 (e : Evidence) :
    review check_bca1ff00ceb9_32 e = .fulfilled ∨ review check_bca1ff00ceb9_32 e = .exercised ∨
      review check_bca1ff00ceb9_32 e = .prohibited ↔ occurred check_bca1ff00ceb9_32 e :=
  event_iff check_bca1ff00ceb9_32 e
example : tests check_bca1ff00ceb9_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第三十八条（节选）　水路运输经营者、水路运输辅助业务经营者应当自觉接受水路运输管理机构的监督检查，
正向行为及其限定核对
-/
def check_ecdabc431c35_38 : Rule :=
  ⟨"水路运输经营者、水路运输辅助业务经营者", .duty, (some "自觉"), "接受", "水路运输管理机构的监督检查"⟩
theorem rule_ecdabc431c35_38 (e : Evidence) :
    review check_ecdabc431c35_38 e = .fulfilled ∨ review check_ecdabc431c35_38 e = .exercised ∨
      review check_ecdabc431c35_38 e = .prohibited ↔ occurred check_ecdabc431c35_38 e :=
  event_iff check_ecdabc431c35_38 e
example : tests check_ecdabc431c35_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第十七条（节选）　在饮用水水源保护区内，禁止设置排污口。
禁止行为与对象同案核对
-/
def check_4cf22a455649_17 : Rule :=
  ⟨"在饮用水水源保护区内，", .ban, none, "设置", "排污口"⟩
theorem rule_4cf22a455649_17 (e : Evidence) :
    review check_4cf22a455649_17 e = .fulfilled ∨ review check_4cf22a455649_17 e = .exercised ∨
      review check_4cf22a455649_17 e = .prohibited ↔ occurred check_4cf22a455649_17 e :=
  event_iff check_4cf22a455649_17 e
example : tests check_4cf22a455649_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第三十四条（节选）　电力行政主管部门可以委托符合法定条件的组织，
可选行为及其限定核对
-/
def check_d623e5a040e0_34 : Rule :=
  ⟨"电力行政主管部门", .option, none, "委托", "符合法定条件的组织"⟩
theorem rule_d623e5a040e0_34 (e : Evidence) :
    review check_d623e5a040e0_34 e = .fulfilled ∨ review check_d623e5a040e0_34 e = .exercised ∨
      review check_d623e5a040e0_34 e = .prohibited ↔ occurred check_d623e5a040e0_34 e :=
  event_iff check_d623e5a040e0_34 e
example : tests check_d623e5a040e0_34 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第九条（节选）　电动自行车生产者或者销售者、进口商应当委托国家认证认可监督管理部门指定的认证机构，
正向行为及其限定核对
-/
def check_8b0b2a698710_9 : Rule :=
  ⟨"电动自行车生产者或者销售者、进口商", .duty, none, "委托", "国家认证认可监督管理部门指定的认证机构"⟩
theorem rule_8b0b2a698710_9 (e : Evidence) :
    review check_8b0b2a698710_9 e = .fulfilled ∨ review check_8b0b2a698710_9 e = .exercised ∨
      review check_8b0b2a698710_9 e = .prohibited ↔ occurred check_8b0b2a698710_9 e :=
  event_iff check_8b0b2a698710_9 e
example : tests check_8b0b2a698710_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第九条（节选）　从事地质勘查活动的单位，必须依法取得地质勘查资格。
正向行为及其限定核对
-/
def check_a5e857bb1b65_9 : Rule :=
  ⟨"从事地质勘查活动的单位，", .duty, (some "依法"), "取得", "地质勘查资格"⟩
theorem rule_a5e857bb1b65_9 (e : Evidence) :
    review check_a5e857bb1b65_9 e = .fulfilled ∨ review check_a5e857bb1b65_9 e = .exercised ∨
      review check_a5e857bb1b65_9 e = .prohibited ↔ occurred check_a5e857bb1b65_9 e :=
  event_iff check_a5e857bb1b65_9 e
example : tests check_a5e857bb1b65_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第四条（节选）　国家机关、社会团体、企业事业单位以及其他组织和个人，应当依法履行禁毒职责或者义务。
正向行为及其限定核对
-/
def check_5438c35b5889_4 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位以及其他组织和个人，", .duty, (some "依法"), "履行", "禁毒职责或者义务"⟩
theorem rule_5438c35b5889_4 (e : Evidence) :
    review check_5438c35b5889_4 e = .fulfilled ∨ review check_5438c35b5889_4 e = .exercised ∨
      review check_5438c35b5889_4 e = .prohibited ↔ occurred check_5438c35b5889_4 e :=
  event_iff check_5438c35b5889_4 e
example : tests check_5438c35b5889_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第十六条（节选）　科协、科学技术团体兼职工作人员应当保持相对稳定，
正向行为及其限定核对
-/
def check_ac090430a75e_16 : Rule :=
  ⟨"科协、科学技术团体兼职工作人员", .duty, none, "保持", "相对稳定"⟩
theorem rule_ac090430a75e_16 (e : Evidence) :
    review check_ac090430a75e_16 e = .fulfilled ∨ review check_ac090430a75e_16 e = .exercised ∨
      review check_ac090430a75e_16 e = .prohibited ↔ occurred check_ac090430a75e_16 e :=
  event_iff check_ac090430a75e_16 e
example : tests check_ac090430a75e_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第二十四条（节选）　申报科学技术奖的单位或者科技人员在提交创新成果时，应当提供介绍该成果或者与该成果相关的科普文章，
正向行为及其限定核对
-/
def check_253f3f6f4997_24 : Rule :=
  ⟨"申报科学技术奖的单位或者科技人员在提交创新成果时，", .duty, none, "提供", "介绍该成果或者与该成果相关的科普文章"⟩
theorem rule_253f3f6f4997_24 (e : Evidence) :
    review check_253f3f6f4997_24 e = .fulfilled ∨ review check_253f3f6f4997_24 e = .exercised ∨
      review check_253f3f6f4997_24 e = .prohibited ↔ occurred check_253f3f6f4997_24 e :=
  event_iff check_253f3f6f4997_24 e
example : tests check_253f3f6f4997_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第二十五条（节选）　有关的公民、法人和其他组织应当服从现场指挥长的指挥。
正向行为及其限定核对
-/
def check_afac3910cb48_25 : Rule :=
  ⟨"有关的公民、法人和其他组织", .duty, none, "服从", "现场指挥长的指挥"⟩
theorem rule_afac3910cb48_25 (e : Evidence) :
    review check_afac3910cb48_25 e = .fulfilled ∨ review check_afac3910cb48_25 e = .exercised ∨
      review check_afac3910cb48_25 e = .prohibited ↔ occurred check_afac3910cb48_25 e :=
  event_iff check_afac3910cb48_25 e
example : tests check_afac3910cb48_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第三条（节选）　绿色建筑发展应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_f0a440e9a47d_3 : Rule :=
  ⟨"绿色建筑发展", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_f0a440e9a47d_3 (e : Evidence) :
    review check_f0a440e9a47d_3 e = .fulfilled ∨ review check_f0a440e9a47d_3 e = .exercised ∨
      review check_f0a440e9a47d_3 e = .prohibited ↔ occurred check_f0a440e9a47d_3 e :=
  event_iff check_f0a440e9a47d_3 e
example : tests check_f0a440e9a47d_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第十条（节选）　设区的市、县（市）人民政府自然资源部门编制详细规划，应当体现绿色建筑发展要求。
正向行为及其限定核对
-/
def check_f0a440e9a47d_10 : Rule :=
  ⟨"设区的市、县（市）人民政府自然资源部门编制详细规划，", .duty, none, "体现", "绿色建筑发展要求"⟩
theorem rule_f0a440e9a47d_10 (e : Evidence) :
    review check_f0a440e9a47d_10 e = .fulfilled ∨ review check_f0a440e9a47d_10 e = .exercised ∨
      review check_f0a440e9a47d_10 e = .prohibited ↔ occurred check_f0a440e9a47d_10 e :=
  event_iff check_f0a440e9a47d_10 e
example : tests check_f0a440e9a47d_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第三十七条（节选）　在再生水输配管线覆盖区域内，工业生产用水应当使用符合用水水质要求的再生水；
正向行为及其限定核对
-/
def check_bbd6fd231906_37 : Rule :=
  ⟨"在再生水输配管线覆盖区域内，工业生产用水", .duty, none, "使用", "符合用水水质要求的再生水"⟩
theorem rule_bbd6fd231906_37 (e : Evidence) :
    review check_bbd6fd231906_37 e = .fulfilled ∨ review check_bbd6fd231906_37 e = .exercised ∨
      review check_bbd6fd231906_37 e = .prohibited ↔ occurred check_bbd6fd231906_37 e :=
  event_iff check_bbd6fd231906_37 e
example : tests check_bbd6fd231906_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第九条（节选）　任何单位和个人都应当依法履行节能义务，
正向行为及其限定核对
-/
def check_2b082d3eb167_9 : Rule :=
  ⟨"任何单位和个人都", .duty, (some "依法"), "履行", "节能义务"⟩
theorem rule_2b082d3eb167_9 (e : Evidence) :
    review check_2b082d3eb167_9 e = .fulfilled ∨ review check_2b082d3eb167_9 e = .exercised ∨
      review check_2b082d3eb167_9 e = .prohibited ↔ occurred check_2b082d3eb167_9 e :=
  event_iff check_2b082d3eb167_9 e
example : tests check_2b082d3eb167_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第二十八条（节选）　因见义勇为牺牲、伤残导致家庭生活困难的，在按照规定纳入最低生活保障的同时，见义勇为行为发生地、户籍所在地有关部门应当给予适当补助；
正向行为及其限定核对
-/
def check_24a5bc6495e9_28 : Rule :=
  ⟨"因见义勇为牺牲、伤残导致家庭生活困难的，在按照规定纳入最低生活保障的同时，见义勇为行为发生地、户籍所在地有关部门", .duty, none, "给予", "适当补助"⟩
theorem rule_24a5bc6495e9_28 (e : Evidence) :
    review check_24a5bc6495e9_28 e = .fulfilled ∨ review check_24a5bc6495e9_28 e = .exercised ∨
      review check_24a5bc6495e9_28 e = .prohibited ↔ occurred check_24a5bc6495e9_28 e :=
  event_iff check_24a5bc6495e9_28 e
example : tests check_24a5bc6495e9_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第三十八条（节选）　汽车租赁经营者出租车辆从事道路运输经营活动，其所出租的车辆应当依法取得车辆营运证。
正向行为及其限定核对
-/
def check_36842c2a0965_38 : Rule :=
  ⟨"汽车租赁经营者出租车辆从事道路运输经营活动，其所出租的车辆", .duty, (some "依法"), "取得", "车辆营运证"⟩
theorem rule_36842c2a0965_38 (e : Evidence) :
    review check_36842c2a0965_38 e = .fulfilled ∨ review check_36842c2a0965_38 e = .exercised ∨
      review check_36842c2a0965_38 e = .prohibited ↔ occurred check_36842c2a0965_38 e :=
  event_iff check_36842c2a0965_38 e
example : tests check_36842c2a0965_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第十八条（节选）　传承人应当符合法律规定的条件，
正向行为及其限定核对
-/
def check_68013b865e6c_18 : Rule :=
  ⟨"传承人", .duty, none, "符合", "法律规定的条件"⟩
theorem rule_68013b865e6c_18 (e : Evidence) :
    review check_68013b865e6c_18 e = .fulfilled ∨ review check_68013b865e6c_18 e = .exercised ∨
      review check_68013b865e6c_18 e = .prohibited ↔ occurred check_68013b865e6c_18 e :=
  event_iff check_68013b865e6c_18 e
example : tests check_68013b865e6c_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第五条（节选）　居民委员会、村民委员会，托幼机构、学校、社会福利机构和有关单位应当协助开展与预防接种有关的宣传、动员和组织工作。
正向行为及其限定核对
-/
def check_03ed492b3fcc_5 : Rule :=
  ⟨"居民委员会、村民委员会，托幼机构、学校、社会福利机构和有关单位", .duty, none, "协助", "开展与预防接种有关的宣传、动员和组织工作"⟩
theorem rule_03ed492b3fcc_5 (e : Evidence) :
    review check_03ed492b3fcc_5 e = .fulfilled ∨ review check_03ed492b3fcc_5 e = .exercised ∨
      review check_03ed492b3fcc_5 e = .prohibited ↔ occurred check_03ed492b3fcc_5 e :=
  event_iff check_03ed492b3fcc_5 e
example : tests check_03ed492b3fcc_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第二十五条（节选）　预防接种经费的使用应当依法接受审计机关的审计监督。
正向行为及其限定核对
-/
def check_03ed492b3fcc_25 : Rule :=
  ⟨"预防接种经费的使用", .duty, (some "依法"), "接受", "审计机关的审计监督"⟩
theorem rule_03ed492b3fcc_25 (e : Evidence) :
    review check_03ed492b3fcc_25 e = .fulfilled ∨ review check_03ed492b3fcc_25 e = .exercised ∨
      review check_03ed492b3fcc_25 e = .prohibited ↔ occurred check_03ed492b3fcc_25 e :=
  event_iff check_03ed492b3fcc_25 e
example : tests check_03ed492b3fcc_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第十条（节选）　从事食品生产活动，应当依法取得食品生产许可。
正向行为及其限定核对
-/
def check_fc44524b33ec_10 : Rule :=
  ⟨"从事食品生产活动，", .duty, (some "依法"), "取得", "食品生产许可"⟩
theorem rule_fc44524b33ec_10 (e : Evidence) :
    review check_fc44524b33ec_10 e = .fulfilled ∨ review check_fc44524b33ec_10 e = .exercised ∨
      review check_fc44524b33ec_10 e = .prohibited ↔ occurred check_fc44524b33ec_10 e :=
  event_iff check_fc44524b33ec_10 e
example : tests check_fc44524b33ec_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第二十四条（节选）　管委会应当提高风景名胜区保护管理信息化水平，
正向行为及其限定核对
-/
def check_f60178427837_24 : Rule :=
  ⟨"管委会", .duty, none, "提高", "风景名胜区保护管理信息化水平"⟩
theorem rule_f60178427837_24 (e : Evidence) :
    review check_f60178427837_24 e = .fulfilled ∨ review check_f60178427837_24 e = .exercised ∨
      review check_f60178427837_24 e = .prohibited ↔ occurred check_f60178427837_24 e :=
  event_iff check_f60178427837_24 e
example : tests check_f60178427837_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
