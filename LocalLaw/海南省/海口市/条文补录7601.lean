import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第十六条（节选）　新建、改建、扩建的公园建设工程应当依法办理报建手续，
正向行为及其限定核对
-/
def check_91a3e2e534f7_16 : Rule :=
  ⟨"新建、改建、扩建的公园建设工程", .duty, (some "依法"), "办理", "报建手续"⟩
theorem rule_91a3e2e534f7_16 (e : Evidence) :
    review check_91a3e2e534f7_16 e = .fulfilled ∨ review check_91a3e2e534f7_16 e = .exercised ∨
      review check_91a3e2e534f7_16 e = .prohibited ↔ occurred check_91a3e2e534f7_16 e :=
  event_iff check_91a3e2e534f7_16 e
example : tests check_91a3e2e534f7_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第九条（节选）　村庄规划的编制应当体现乡土文化、地域特色和乡村风貌，
正向行为及其限定核对
-/
def check_11d69a996a9d_9 : Rule :=
  ⟨"村庄规划的编制", .duty, none, "体现", "乡土文化、地域特色和乡村风貌"⟩
theorem rule_11d69a996a9d_9 (e : Evidence) :
    review check_11d69a996a9d_9 e = .fulfilled ∨ review check_11d69a996a9d_9 e = .exercised ∨
      review check_11d69a996a9d_9 e = .prohibited ↔ occurred check_11d69a996a9d_9 e :=
  event_iff check_11d69a996a9d_9 e
example : tests check_11d69a996a9d_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第十一条（节选）　对海口市历史文化名城的保护，应当保持传统格局、历史风貌和空间尺度，
正向行为及其限定核对
-/
def check_606fdc3be4c2_11 : Rule :=
  ⟨"对海口市历史文化名城的保护，", .duty, none, "保持", "传统格局、历史风貌和空间尺度"⟩
theorem rule_606fdc3be4c2_11 (e : Evidence) :
    review check_606fdc3be4c2_11 e = .fulfilled ∨ review check_606fdc3be4c2_11 e = .exercised ∨
      review check_606fdc3be4c2_11 e = .prohibited ↔ occurred check_606fdc3be4c2_11 e :=
  event_iff check_606fdc3be4c2_11 e
example : tests check_606fdc3be4c2_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第四十八条（节选）　利用本地非物质文化遗产进行艺术创作、产品开发、旅游活动等，应当尊重其原真形式和文化内涵，
正向行为及其限定核对
-/
def check_606fdc3be4c2_48 : Rule :=
  ⟨"利用本地非物质文化遗产进行艺术创作、产品开发、旅游活动等，", .duty, none, "尊重", "其原真形式和文化内涵"⟩
theorem rule_606fdc3be4c2_48 (e : Evidence) :
    review check_606fdc3be4c2_48 e = .fulfilled ∨ review check_606fdc3be4c2_48 e = .exercised ∨
      review check_606fdc3be4c2_48 e = .prohibited ↔ occurred check_606fdc3be4c2_48 e :=
  event_iff check_606fdc3be4c2_48 e
example : tests check_606fdc3be4c2_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第二十八条（节选）　编制和实施城乡规划，应当使用符合国家测绘标准、现实性较强的合法测绘成果等基础资料，
正向行为及其限定核对
-/
def check_bfbbf9ab7d58_28 : Rule :=
  ⟨"编制和实施城乡规划，", .duty, none, "使用", "符合国家测绘标准、现实性较强的合法测绘成果等基础资料"⟩
theorem rule_bfbbf9ab7d58_28 (e : Evidence) :
    review check_bfbbf9ab7d58_28 e = .fulfilled ∨ review check_bfbbf9ab7d58_28 e = .exercised ∨
      review check_bfbbf9ab7d58_28 e = .prohibited ↔ occurred check_bfbbf9ab7d58_28 e :=
  event_iff check_bfbbf9ab7d58_28 e
example : tests check_bfbbf9ab7d58_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海口市城市环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401682cfd8b66060f
原文节选
第七条（节选）　对在城市环境卫生工作中成绩显著的单位和个人，市、区人民政府应当给予表扬和奖励。
正向行为及其限定核对
-/
def check_e38fa7fd1a7f_7 : Rule :=
  ⟨"对在城市环境卫生工作中成绩显著的单位和个人，市、区人民政府", .duty, none, "给予", "表扬和奖励"⟩
theorem rule_e38fa7fd1a7f_7 (e : Evidence) :
    review check_e38fa7fd1a7f_7 e = .fulfilled ∨ review check_e38fa7fd1a7f_7 e = .exercised ∨
      review check_e38fa7fd1a7f_7 e = .prohibited ↔ occurred check_e38fa7fd1a7f_7 e :=
  event_iff check_e38fa7fd1a7f_7 e
example : tests check_e38fa7fd1a7f_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第五条（节选）　任何单位和个人应当服从城市绿线管理，
正向行为及其限定核对
-/
def check_478a8727bc8a_5 : Rule :=
  ⟨"任何单位和个人", .duty, none, "服从", "城市绿线管理"⟩
theorem rule_478a8727bc8a_5 (e : Evidence) :
    review check_478a8727bc8a_5 e = .fulfilled ∨ review check_478a8727bc8a_5 e = .exercised ∨
      review check_478a8727bc8a_5 e = .prohibited ↔ occurred check_478a8727bc8a_5 e :=
  event_iff check_478a8727bc8a_5 e
example : tests check_478a8727bc8a_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第十八条（节选）　从事城镇园林绿化工程设计、监理的单位，应当依法取得相应的资质，
正向行为及其限定核对
-/
def check_3b0caa63b752_18 : Rule :=
  ⟨"从事城镇园林绿化工程设计、监理的单位，", .duty, (some "依法"), "取得", "相应的资质"⟩
theorem rule_3b0caa63b752_18 (e : Evidence) :
    review check_3b0caa63b752_18 e = .fulfilled ∨ review check_3b0caa63b752_18 e = .exercised ∨
      review check_3b0caa63b752_18 e = .prohibited ↔ occurred check_3b0caa63b752_18 e :=
  event_iff check_3b0caa63b752_18 e
example : tests check_3b0caa63b752_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第二十二条（节选）　禁止非法占用城镇绿地，
禁止行为明示修饰语核对
-/
def check_3b0caa63b752_22 : Rule :=
  ⟨"", .ban, (some "非法"), "占用", "城镇绿地"⟩
theorem rule_3b0caa63b752_22 (e : Evidence) :
    review check_3b0caa63b752_22 e = .fulfilled ∨ review check_3b0caa63b752_22 e = .exercised ∨
      review check_3b0caa63b752_22 e = .prohibited ↔ occurred check_3b0caa63b752_22 e :=
  event_iff check_3b0caa63b752_22 e
example : tests check_3b0caa63b752_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第六条（节选）　共青团应当做好青年志愿服务工作，
正向行为及其限定核对
-/
def check_fd2b0c6a2d57_6 : Rule :=
  ⟨"共青团", .duty, none, "做好", "青年志愿服务工作"⟩
theorem rule_fd2b0c6a2d57_6 (e : Evidence) :
    review check_fd2b0c6a2d57_6 e = .fulfilled ∨ review check_fd2b0c6a2d57_6 e = .exercised ∨
      review check_fd2b0c6a2d57_6 e = .prohibited ↔ occurred check_fd2b0c6a2d57_6 e :=
  event_iff check_fd2b0c6a2d57_6 e
example : tests check_fd2b0c6a2d57_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第十六条（节选）　房地产中介服务机构不得发布虚假、未经核实的信息。
禁止行为与对象同案核对
-/
def check_30a32e3b248e_16 : Rule :=
  ⟨"房地产中介服务机构", .ban, none, "发布", "虚假、未经核实的信息"⟩
theorem rule_30a32e3b248e_16 (e : Evidence) :
    review check_30a32e3b248e_16 e = .fulfilled ∨ review check_30a32e3b248e_16 e = .exercised ∨
      review check_30a32e3b248e_16 e = .prohibited ↔ occurred check_30a32e3b248e_16 e :=
  event_iff check_30a32e3b248e_16 e
example : tests check_30a32e3b248e_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第二十八条（节选）　市房产行政主管部门对中介服务机构和人员实施监管，不得妨碍其正常的经营活动，
禁止行为与对象同案核对
-/
def check_30a32e3b248e_28 : Rule :=
  ⟨"市房产行政主管部门对中介服务机构和人员实施监管，", .ban, none, "妨碍", "其正常的经营活动"⟩
theorem rule_30a32e3b248e_28 (e : Evidence) :
    review check_30a32e3b248e_28 e = .fulfilled ∨ review check_30a32e3b248e_28 e = .exercised ∨
      review check_30a32e3b248e_28 e = .prohibited ↔ occurred check_30a32e3b248e_28 e :=
  event_iff check_30a32e3b248e_28 e
example : tests check_30a32e3b248e_28 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第十九条（节选）　运输土方、垃圾、渣土、砂石、灰浆等散体、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒，
正向行为及其限定核对
-/
def check_11e05a88ce23_19 : Rule :=
  ⟨"运输土方、垃圾、渣土、砂石、灰浆等散体、流体物料的车辆", .duty, none, "采取", "密闭或者其他措施防止物料遗撒"⟩
theorem rule_11e05a88ce23_19 (e : Evidence) :
    review check_11e05a88ce23_19 e = .fulfilled ∨ review check_11e05a88ce23_19 e = .exercised ∨
      review check_11e05a88ce23_19 e = .prohibited ↔ occurred check_11e05a88ce23_19 e :=
  event_iff check_11e05a88ce23_19 e
example : tests check_11e05a88ce23_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第三十二条（节选）　市、区教育行政部门、劳动和社会保障行政部门应当加强对民办学校的日常监督，
正向行为及其限定核对
-/
def check_039f9bb9df6c_32 : Rule :=
  ⟨"市、区教育行政部门、劳动和社会保障行政部门", .duty, none, "加强", "对民办学校的日常监督"⟩
theorem rule_039f9bb9df6c_32 (e : Evidence) :
    review check_039f9bb9df6c_32 e = .fulfilled ∨ review check_039f9bb9df6c_32 e = .exercised ∨
      review check_039f9bb9df6c_32 e = .prohibited ↔ occurred check_039f9bb9df6c_32 e :=
  event_iff check_039f9bb9df6c_32 e
example : tests check_039f9bb9df6c_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第三十一条（节选）　餐饮、食品、旅馆、美容美发、洗浴、文化娱乐等行业应当取得食品经营许可证或者卫生许可证，
正向行为及其限定核对
-/
def check_6b5b02c7cf71_31 : Rule :=
  ⟨"餐饮、食品、旅馆、美容美发、洗浴、文化娱乐等行业", .duty, none, "取得", "食品经营许可证或者卫生许可证"⟩
theorem rule_6b5b02c7cf71_31 (e : Evidence) :
    review check_6b5b02c7cf71_31 e = .fulfilled ∨ review check_6b5b02c7cf71_31 e = .exercised ∨
      review check_6b5b02c7cf71_31 e = .prohibited ↔ occurred check_6b5b02c7cf71_31 e :=
  event_iff check_6b5b02c7cf71_31 e
example : tests check_6b5b02c7cf71_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第十二条（节选）　在美舍河保护管理范围内，不得设置排污口，
禁止行为与对象同案核对
-/
def check_c31ffc7ce71c_12 : Rule :=
  ⟨"在美舍河保护管理范围内，", .ban, none, "设置", "排污口"⟩
theorem rule_c31ffc7ce71c_12 (e : Evidence) :
    review check_c31ffc7ce71c_12 e = .fulfilled ∨ review check_c31ffc7ce71c_12 e = .exercised ∨
      review check_c31ffc7ce71c_12 e = .prohibited ↔ occurred check_c31ffc7ce71c_12 e :=
  event_iff check_c31ffc7ce71c_12 e
example : tests check_c31ffc7ce71c_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第三十条（节选）　造成龙塘饮用水水源污染事故的单位和个人，应当承担治理责任；
正向行为及其限定核对
-/
def check_c3860c10e9f3_30 : Rule :=
  ⟨"造成龙塘饮用水水源污染事故的单位和个人，", .duty, none, "承担", "治理责任"⟩
theorem rule_c3860c10e9f3_30 (e : Evidence) :
    review check_c3860c10e9f3_30 e = .fulfilled ∨ review check_c3860c10e9f3_30 e = .exercised ∨
      review check_c3860c10e9f3_30 e = .prohibited ↔ occurred check_c3860c10e9f3_30 e :=
  event_iff check_c3860c10e9f3_30 e
example : tests check_c3860c10e9f3_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
