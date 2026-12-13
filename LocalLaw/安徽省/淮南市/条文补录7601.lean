import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第十六条（节选）　行政审批机关实施行政审批，不得要求申请人购买指定商品，
禁止行为与对象同案核对
-/
def check_0e9bc235eedd_16 : Rule :=
  ⟨"行政审批机关实施行政审批，", .ban, none, "要求", "申请人购买指定商品"⟩
theorem rule_0e9bc235eedd_16 (e : Evidence) :
    review check_0e9bc235eedd_16 e = .fulfilled ∨ review check_0e9bc235eedd_16 e = .exercised ∨
      review check_0e9bc235eedd_16 e = .prohibited ↔ occurred check_0e9bc235eedd_16 e :=
  event_iff check_0e9bc235eedd_16 e
example : tests check_0e9bc235eedd_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第十一条（节选）　经批准建成的停车场，任何单位和个人不得擅自停止使用或者改作他用。
禁止行为明示修饰语核对
-/
def check_6c355f97f29f_11 : Rule :=
  ⟨"经批准建成的停车场，任何单位和个人", .ban, (some "擅自"), "停止", "使用或者改作他用"⟩
theorem rule_6c355f97f29f_11 (e : Evidence) :
    review check_6c355f97f29f_11 e = .fulfilled ∨ review check_6c355f97f29f_11 e = .exercised ∨
      review check_6c355f97f29f_11 e = .prohibited ↔ occurred check_6c355f97f29f_11 e :=
  event_iff check_6c355f97f29f_11 e
example : tests check_6c355f97f29f_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第十四条（节选）　婚丧嫁娶、商务等各类宴会的组织者应当合理选择用餐形式、用餐标准、餐品种类和数量，
正向行为及其限定核对
-/
def check_6d7eafdbf981_14 : Rule :=
  ⟨"婚丧嫁娶、商务等各类宴会的组织者", .duty, (some "合理"), "选择", "用餐形式、用餐标准、餐品种类和数量"⟩
theorem rule_6d7eafdbf981_14 (e : Evidence) :
    review check_6d7eafdbf981_14 e = .fulfilled ∨ review check_6d7eafdbf981_14 e = .exercised ∨
      review check_6d7eafdbf981_14 e = .prohibited ↔ occurred check_6d7eafdbf981_14 e :=
  event_iff check_6d7eafdbf981_14 e
example : tests check_6d7eafdbf981_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第二十五条（节选）　新建、改建、扩建工程的地名标志设置经费应当列入工程预算。
正向行为及其限定核对
-/
def check_d817c29c4d9b_25 : Rule :=
  ⟨"新建、改建、扩建工程的地名标志设置经费", .duty, none, "列入", "工程预算"⟩
theorem rule_d817c29c4d9b_25 (e : Evidence) :
    review check_d817c29c4d9b_25 e = .fulfilled ∨ review check_d817c29c4d9b_25 e = .exercised ∨
      review check_d817c29c4d9b_25 e = .prohibited ↔ occurred check_d817c29c4d9b_25 e :=
  event_iff check_d817c29c4d9b_25 e
example : tests check_d817c29c4d9b_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第十三条（节选）　保障性住房应当选择在交通便利、基础设施和公共配套设施比较完善的区域建设，
正向行为及其限定核对
-/
def check_9e2aeb89dcff_13 : Rule :=
  ⟨"保障性住房", .duty, none, "选择", "在交通便利、基础设施和公共配套设施比较完善的区域建设"⟩
theorem rule_9e2aeb89dcff_13 (e : Evidence) :
    review check_9e2aeb89dcff_13 e = .fulfilled ∨ review check_9e2aeb89dcff_13 e = .exercised ∨
      review check_9e2aeb89dcff_13 e = .prohibited ↔ occurred check_9e2aeb89dcff_13 e :=
  event_iff check_9e2aeb89dcff_13 e
example : tests check_9e2aeb89dcff_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第十四条（节选）　保障性住房建设用地应当纳入本市年度土地供应计划，
正向行为及其限定核对
-/
def check_9e2aeb89dcff_14 : Rule :=
  ⟨"保障性住房建设用地", .duty, none, "纳入", "本市年度土地供应计划"⟩
theorem rule_9e2aeb89dcff_14 (e : Evidence) :
    review check_9e2aeb89dcff_14 e = .fulfilled ∨ review check_9e2aeb89dcff_14 e = .exercised ∨
      review check_9e2aeb89dcff_14 e = .prohibited ↔ occurred check_9e2aeb89dcff_14 e :=
  event_iff check_9e2aeb89dcff_14 e
example : tests check_9e2aeb89dcff_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第三十六条（节选）　城市街道两侧、居住区或者人流密集地区和公共场所应当设置垃圾容器、果皮箱等设施。
正向行为及其限定核对
-/
def check_8c9f6a70c9f2_36 : Rule :=
  ⟨"城市街道两侧、居住区或者人流密集地区和公共场所", .duty, none, "设置", "垃圾容器、果皮箱等设施"⟩
theorem rule_8c9f6a70c9f2_36 (e : Evidence) :
    review check_8c9f6a70c9f2_36 e = .fulfilled ∨ review check_8c9f6a70c9f2_36 e = .exercised ∨
      review check_8c9f6a70c9f2_36 e = .prohibited ↔ occurred check_8c9f6a70c9f2_36 e :=
  event_iff check_8c9f6a70c9f2_36 e
example : tests check_8c9f6a70c9f2_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第十二条（节选）　公民、法人和其他组织应当积极参与文明城市创建活动，
正向行为及其限定核对
-/
def check_46977e581c83_12 : Rule :=
  ⟨"公民、法人和其他组织", .duty, (some "积极"), "参与", "文明城市创建活动"⟩
theorem rule_46977e581c83_12 (e : Evidence) :
    review check_46977e581c83_12 e = .fulfilled ∨ review check_46977e581c83_12 e = .exercised ∨
      review check_46977e581c83_12 e = .prohibited ↔ occurred check_46977e581c83_12 e :=
  event_iff check_46977e581c83_12 e
example : tests check_46977e581c83_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第十一条（节选）　寿州古城核心保护范围内，除实施《寿县历史文化名城保护规划》《寿县历史城区控制性详细规划》项目外，不得进行其他新建、改建、扩建活动。
禁止行为与对象同案核对
-/
def check_946d9b13395d_11 : Rule :=
  ⟨"寿州古城核心保护范围内，除实施《寿县历史文化名城保护规划》《寿县历史城区控制性详细规划》项目外，", .ban, none, "进行", "其他新建、改建、扩建活动"⟩
theorem rule_946d9b13395d_11 (e : Evidence) :
    review check_946d9b13395d_11 e = .fulfilled ∨ review check_946d9b13395d_11 e = .exercised ∨
      review check_946d9b13395d_11 e = .prohibited ↔ occurred check_946d9b13395d_11 e :=
  event_iff check_946d9b13395d_11 e
example : tests check_946d9b13395d_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第五条（节选）　市政设施的建设资金可以采取政府投资、受益人出资或者其他方式筹措。
可选行为及其限定核对
-/
def check_060a05c4725d_5 : Rule :=
  ⟨"市政设施的建设资金", .option, none, "采取", "政府投资、受益人出资或者其他方式筹措"⟩
theorem rule_060a05c4725d_5 (e : Evidence) :
    review check_060a05c4725d_5 e = .fulfilled ∨ review check_060a05c4725d_5 e = .exercised ∨
      review check_060a05c4725d_5 e = .prohibited ↔ occurred check_060a05c4725d_5 e :=
  event_iff check_060a05c4725d_5 e
example : tests check_060a05c4725d_5 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第二十一条（节选）　市场监督管理部门应当加强对机动车检验机构和机动车维修单位计量器具的监督管理，
正向行为及其限定核对
-/
def check_f7d4b1485ddf_21 : Rule :=
  ⟨"市场监督管理部门", .duty, none, "加强", "对机动车检验机构和机动车维修单位计量器具的监督管理"⟩
theorem rule_f7d4b1485ddf_21 (e : Evidence) :
    review check_f7d4b1485ddf_21 e = .fulfilled ∨ review check_f7d4b1485ddf_21 e = .exercised ∨
      review check_f7d4b1485ddf_21 e = .prohibited ↔ occurred check_f7d4b1485ddf_21 e :=
  event_iff check_f7d4b1485ddf_21 e
example : tests check_f7d4b1485ddf_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第十七条（节选）　市和县、区人民政府应当依法划定饮用水水源保护区，
正向行为及其限定核对
-/
def check_7faa80535d7c_17 : Rule :=
  ⟨"市和县、区人民政府", .duty, (some "依法"), "划定", "饮用水水源保护区"⟩
theorem rule_7faa80535d7c_17 (e : Evidence) :
    review check_7faa80535d7c_17 e = .fulfilled ∨ review check_7faa80535d7c_17 e = .exercised ∨
      review check_7faa80535d7c_17 e = .prohibited ↔ occurred check_7faa80535d7c_17 e :=
  event_iff check_7faa80535d7c_17 e
example : tests check_7faa80535d7c_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第二十一条（节选）　开采矿藏或者建设地下工程，因疏干排水导致地下水水位下降、水源枯竭或者地面塌陷，采矿单位或者建设单位应当采取补救措施；
正向行为及其限定核对
-/
def check_7faa80535d7c_21 : Rule :=
  ⟨"开采矿藏或者建设地下工程，因疏干排水导致地下水水位下降、水源枯竭或者地面塌陷，采矿单位或者建设单位", .duty, none, "采取", "补救措施"⟩
theorem rule_7faa80535d7c_21 (e : Evidence) :
    review check_7faa80535d7c_21 e = .fulfilled ∨ review check_7faa80535d7c_21 e = .exercised ∨
      review check_7faa80535d7c_21 e = .prohibited ↔ occurred check_7faa80535d7c_21 e :=
  event_iff check_7faa80535d7c_21 e
example : tests check_7faa80535d7c_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第二十条（节选）　市和县、区人民政府应当引导多元化投资主体建设各类科技企业孵化器，
正向行为及其限定核对
-/
def check_f6f7d46389e4_20 : Rule :=
  ⟨"市和县、区人民政府", .duty, none, "引导", "多元化投资主体建设各类科技企业孵化器"⟩
theorem rule_f6f7d46389e4_20 (e : Evidence) :
    review check_f6f7d46389e4_20 e = .fulfilled ∨ review check_f6f7d46389e4_20 e = .exercised ∨
      review check_f6f7d46389e4_20 e = .prohibited ↔ occurred check_f6f7d46389e4_20 e :=
  event_iff check_f6f7d46389e4_20 e
example : tests check_f6f7d46389e4_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
