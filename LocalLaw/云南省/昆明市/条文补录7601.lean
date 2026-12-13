import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第十二条（节选）　中小学、幼儿园建设项目应当严格执行基本建设程序，
正向行为及其限定核对
-/
def check_2bcc2f292a39_12 : Rule :=
  ⟨"中小学、幼儿园建设项目", .duty, (some "严格"), "执行", "基本建设程序"⟩
theorem rule_2bcc2f292a39_12 (e : Evidence) :
    review check_2bcc2f292a39_12 e = .fulfilled ∨ review check_2bcc2f292a39_12 e = .exercised ∨
      review check_2bcc2f292a39_12 e = .prohibited ↔ occurred check_2bcc2f292a39_12 e :=
  event_iff check_2bcc2f292a39_12 e
example : tests check_2bcc2f292a39_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第三十四条（节选）　家长应当尊重子女的健康情趣，
正向行为及其限定核对
-/
def check_72f7661f52a4_34 : Rule :=
  ⟨"家长", .duty, none, "尊重", "子女的健康情趣"⟩
theorem rule_72f7661f52a4_34 (e : Evidence) :
    review check_72f7661f52a4_34 e = .fulfilled ∨ review check_72f7661f52a4_34 e = .exercised ∨
      review check_72f7661f52a4_34 e = .prohibited ↔ occurred check_72f7661f52a4_34 e :=
  event_iff check_72f7661f52a4_34 e
example : tests check_72f7661f52a4_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第五条（节选）　代表提出的法规案应当提供法规草案文本及说明或者详细资料。
正向行为及其限定核对
-/
def check_d6e0292b4402_5 : Rule :=
  ⟨"代表提出的法规案", .duty, none, "提供", "法规草案文本及说明或者详细资料"⟩
theorem rule_d6e0292b4402_5 (e : Evidence) :
    review check_d6e0292b4402_5 e = .fulfilled ∨ review check_d6e0292b4402_5 e = .exercised ∨
      review check_d6e0292b4402_5 e = .prohibited ↔ occurred check_d6e0292b4402_5 e :=
  event_iff check_d6e0292b4402_5 e
example : tests check_d6e0292b4402_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第四十九条（节选）　对政府投资举办或者接受政府补贴、补助资金的养老服务机构、组织，应当自觉接受财政、审计、民政等部门的监督。
正向行为及其限定核对
-/
def check_314241a8136c_49 : Rule :=
  ⟨"对政府投资举办或者接受政府补贴、补助资金的养老服务机构、组织，", .duty, (some "自觉"), "接受", "财政、审计、民政等部门的监督"⟩
theorem rule_314241a8136c_49 (e : Evidence) :
    review check_314241a8136c_49 e = .fulfilled ∨ review check_314241a8136c_49 e = .exercised ∨
      review check_314241a8136c_49 e = .prohibited ↔ occurred check_314241a8136c_49 e :=
  event_iff check_314241a8136c_49 e
example : tests check_314241a8136c_49 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第二十条（节选）　自然资源规划主管部门在新建住宅项目审批过程中应当结合垃圾回收设施统筹规划再生资源回收站（点）场所。
正向行为及其限定核对
-/
def check_95439ec4bd5f_20 : Rule :=
  ⟨"自然资源规划主管部门在新建住宅项目审批过程中", .duty, none, "结合", "垃圾回收设施统筹规划再生资源回收站（点）场所"⟩
theorem rule_95439ec4bd5f_20 (e : Evidence) :
    review check_95439ec4bd5f_20 e = .fulfilled ∨ review check_95439ec4bd5f_20 e = .exercised ∨
      review check_95439ec4bd5f_20 e = .prohibited ↔ occurred check_95439ec4bd5f_20 e :=
  event_iff check_95439ec4bd5f_20 e
example : tests check_95439ec4bd5f_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第二十二条（节选）　从事再生资源回收经营活动，应当符合工商行政管理登记条件，
正向行为及其限定核对
-/
def check_95439ec4bd5f_22 : Rule :=
  ⟨"从事再生资源回收经营活动，", .duty, none, "符合", "工商行政管理登记条件"⟩
theorem rule_95439ec4bd5f_22 (e : Evidence) :
    review check_95439ec4bd5f_22 e = .fulfilled ∨ review check_95439ec4bd5f_22 e = .exercised ∨
      review check_95439ec4bd5f_22 e = .prohibited ↔ occurred check_95439ec4bd5f_22 e :=
  event_iff check_95439ec4bd5f_22 e
example : tests check_95439ec4bd5f_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第二十七条（节选）　再生资源回收经营活动不得干扰居民正常生活，
禁止行为与对象同案核对
-/
def check_95439ec4bd5f_27 : Rule :=
  ⟨"再生资源回收经营活动", .ban, none, "干扰", "居民正常生活"⟩
theorem rule_95439ec4bd5f_27 (e : Evidence) :
    review check_95439ec4bd5f_27 e = .fulfilled ∨ review check_95439ec4bd5f_27 e = .exercised ∨
      review check_95439ec4bd5f_27 e = .prohibited ↔ occurred check_95439ec4bd5f_27 e :=
  event_iff check_95439ec4bd5f_27 e
example : tests check_95439ec4bd5f_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
原文节选
第六条（节选）　人大街道工委主任、副主任和委员不得担任国家行政机关、监察机关、审判机关和检察机关的职务，
禁止行为与对象同案核对
-/
def check_40cac6144dfc_6 : Rule :=
  ⟨"人大街道工委主任、副主任和委员", .ban, none, "担任", "国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_40cac6144dfc_6 (e : Evidence) :
    review check_40cac6144dfc_6 e = .fulfilled ∨ review check_40cac6144dfc_6 e = .exercised ∨
      review check_40cac6144dfc_6 e = .prohibited ↔ occurred check_40cac6144dfc_6 e :=
  event_iff check_40cac6144dfc_6 e
example : tests check_40cac6144dfc_6 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
原文节选
第十五条（节选）　人大街道工委工作经费，应当列入区（市）本级年度财政预算。
正向行为及其限定核对
-/
def check_40cac6144dfc_15 : Rule :=
  ⟨"人大街道工委工作经费，", .duty, none, "列入", "区（市）本级年度财政预算"⟩
theorem rule_40cac6144dfc_15 (e : Evidence) :
    review check_40cac6144dfc_15 e = .fulfilled ∨ review check_40cac6144dfc_15 e = .exercised ∨
      review check_40cac6144dfc_15 e = .prohibited ↔ occurred check_40cac6144dfc_15 e :=
  event_iff check_40cac6144dfc_15 e
example : tests check_40cac6144dfc_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第二十七条（节选）　环境协调区应当保护其依存的自然与人文环境，
正向行为及其限定核对
-/
def check_1fb030bb8a9d_27 : Rule :=
  ⟨"环境协调区", .duty, none, "保护", "其依存的自然与人文环境"⟩
theorem rule_1fb030bb8a9d_27 (e : Evidence) :
    review check_1fb030bb8a9d_27 e = .fulfilled ∨ review check_1fb030bb8a9d_27 e = .exercised ∨
      review check_1fb030bb8a9d_27 e = .prohibited ↔ occurred check_1fb030bb8a9d_27 e :=
  event_iff check_1fb030bb8a9d_27 e
example : tests check_1fb030bb8a9d_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第十九条（节选）　城市供水单位所用的净水剂及与制水、供水有关的设备、管网材料等，应当符合国家标准和饮用水水质安全的要求，
正向行为及其限定核对
-/
def check_bc9b53592022_19 : Rule :=
  ⟨"城市供水单位所用的净水剂及与制水、供水有关的设备、管网材料等，", .duty, none, "符合", "国家标准和饮用水水质安全的要求"⟩
theorem rule_bc9b53592022_19 (e : Evidence) :
    review check_bc9b53592022_19 e = .fulfilled ∨ review check_bc9b53592022_19 e = .exercised ∨
      review check_bc9b53592022_19 e = .prohibited ↔ occurred check_bc9b53592022_19 e :=
  event_iff check_bc9b53592022_19 e
example : tests check_bc9b53592022_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第二十九条（节选）　工业用水应当采用先进技术、工艺和设备，
正向行为及其限定核对
-/
def check_07a174633bef_29 : Rule :=
  ⟨"工业用水", .duty, none, "采用", "先进技术、工艺和设备"⟩
theorem rule_07a174633bef_29 (e : Evidence) :
    review check_07a174633bef_29 e = .fulfilled ∨ review check_07a174633bef_29 e = .exercised ∨
      review check_07a174633bef_29 e = .prohibited ↔ occurred check_07a174633bef_29 e :=
  event_iff check_07a174633bef_29 e
example : tests check_07a174633bef_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第三十四条（节选）　再生水主要用于厕所冲洗、园林绿化、道路清洁、车辆冲洗、基建施工、景观环境、设备冷却、工业生产等可以接受其水质标准的用水。
可选行为及其限定核对
-/
def check_07a174633bef_34 : Rule :=
  ⟨"再生水主要用于厕所冲洗、园林绿化、道路清洁、车辆冲洗、基建施工、景观环境、设备冷却、工业生产等", .option, none, "接受", "其水质标准的用水"⟩
theorem rule_07a174633bef_34 (e : Evidence) :
    review check_07a174633bef_34 e = .fulfilled ∨ review check_07a174633bef_34 e = .exercised ∨
      review check_07a174633bef_34 e = .prohibited ↔ occurred check_07a174633bef_34 e :=
  event_iff check_07a174633bef_34 e
example : tests check_07a174633bef_34 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第八条（节选）　经依法批准的国土空间详细规划中确定的排水用地，未经法定程序不得改变用地性质和指标。
禁止行为与对象同案核对
-/
def check_b731d81dfe0d_8 : Rule :=
  ⟨"经依法批准的国土空间详细规划中确定的排水用地，未经法定程序", .ban, none, "改变", "用地性质和指标"⟩
theorem rule_b731d81dfe0d_8 (e : Evidence) :
    review check_b731d81dfe0d_8 e = .fulfilled ∨ review check_b731d81dfe0d_8 e = .exercised ∨
      review check_b731d81dfe0d_8 e = .prohibited ↔ occurred check_b731d81dfe0d_8 e :=
  event_iff check_b731d81dfe0d_8 e
example : tests check_b731d81dfe0d_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第二十七条（节选）　城镇规划区范围内所有可绿化的空地，应当进行绿化建设。
正向行为及其限定核对
-/
def check_9068056a7dfd_27 : Rule :=
  ⟨"城镇规划区范围内所有可绿化的空地，", .duty, none, "进行", "绿化建设"⟩
theorem rule_9068056a7dfd_27 (e : Evidence) :
    review check_9068056a7dfd_27 e = .fulfilled ∨ review check_9068056a7dfd_27 e = .exercised ∨
      review check_9068056a7dfd_27 e = .prohibited ↔ occurred check_9068056a7dfd_27 e :=
  event_iff check_9068056a7dfd_27 e
example : tests check_9068056a7dfd_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第三十三条（节选）　本市生产、进口或者销售的机动车船、非道路移动机械用燃料和氮氧化物还原剂应当达到国家规定的标准。
正向行为及其限定核对
-/
def check_2de1d706e95b_33 : Rule :=
  ⟨"本市生产、进口或者销售的机动车船、非道路移动机械用燃料和氮氧化物还原剂", .duty, none, "达到", "国家规定的标准"⟩
theorem rule_2de1d706e95b_33 (e : Evidence) :
    review check_2de1d706e95b_33 e = .fulfilled ∨ review check_2de1d706e95b_33 e = .exercised ∨
      review check_2de1d706e95b_33 e = .prohibited ↔ occurred check_2de1d706e95b_33 e :=
  event_iff check_2de1d706e95b_33 e
example : tests check_2de1d706e95b_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第四十条（节选）　城市道路清扫保洁应当达到市容环境卫生作业质量标准，
正向行为及其限定核对
-/
def check_2de1d706e95b_40 : Rule :=
  ⟨"城市道路清扫保洁", .duty, none, "达到", "市容环境卫生作业质量标准"⟩
theorem rule_2de1d706e95b_40 (e : Evidence) :
    review check_2de1d706e95b_40 e = .fulfilled ∨ review check_2de1d706e95b_40 e = .exercised ∨
      review check_2de1d706e95b_40 e = .prohibited ↔ occurred check_2de1d706e95b_40 e :=
  event_iff check_2de1d706e95b_40 e
example : tests check_2de1d706e95b_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第四十一条（节选）　矿产资源开采、露天物料堆场等应当采用防风抑尘工艺、技术和设备，
正向行为及其限定核对
-/
def check_2de1d706e95b_41 : Rule :=
  ⟨"矿产资源开采、露天物料堆场等", .duty, none, "采用", "防风抑尘工艺、技术和设备"⟩
theorem rule_2de1d706e95b_41 (e : Evidence) :
    review check_2de1d706e95b_41 e = .fulfilled ∨ review check_2de1d706e95b_41 e = .exercised ∨
      review check_2de1d706e95b_41 e = .prohibited ↔ occurred check_2de1d706e95b_41 e :=
  event_iff check_2de1d706e95b_41 e
example : tests check_2de1d706e95b_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第八条（节选）　生产经营单位的主要负责人应当依法履行安全生产职责，
正向行为及其限定核对
-/
def check_805215e0c397_8 : Rule :=
  ⟨"生产经营单位的主要负责人", .duty, (some "依法"), "履行", "安全生产职责"⟩
theorem rule_805215e0c397_8 (e : Evidence) :
    review check_805215e0c397_8 e = .fulfilled ∨ review check_805215e0c397_8 e = .exercised ∨
      review check_805215e0c397_8 e = .prohibited ↔ occurred check_805215e0c397_8 e :=
  event_iff check_805215e0c397_8 e
example : tests check_805215e0c397_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第十八条（节选）　在道路沿线设置户外广告设施，不得妨碍安全视距、影响通行，
禁止行为与对象同案核对
-/
def check_9ba129a496f0_18 : Rule :=
  ⟨"在道路沿线设置户外广告设施，", .ban, none, "妨碍", "安全视距、影响通行"⟩
theorem rule_9ba129a496f0_18 (e : Evidence) :
    review check_9ba129a496f0_18 e = .fulfilled ∨ review check_9ba129a496f0_18 e = .exercised ∨
      review check_9ba129a496f0_18 e = .prohibited ↔ occurred check_9ba129a496f0_18 e :=
  event_iff check_9ba129a496f0_18 e
example : tests check_9ba129a496f0_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第十九条（节选）　利用建筑物、构筑物设置户外广告设施，不得破坏建筑物、构筑物的立面形式和轮廓线，
禁止行为与对象同案核对
-/
def check_9ba129a496f0_19 : Rule :=
  ⟨"利用建筑物、构筑物设置户外广告设施，", .ban, none, "破坏", "建筑物、构筑物的立面形式和轮廓线"⟩
theorem rule_9ba129a496f0_19 (e : Evidence) :
    review check_9ba129a496f0_19 e = .fulfilled ∨ review check_9ba129a496f0_19 e = .exercised ∨
      review check_9ba129a496f0_19 e = .prohibited ↔ occurred check_9ba129a496f0_19 e :=
  event_iff check_9ba129a496f0_19 e
example : tests check_9ba129a496f0_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第十二条（节选）　社会团体、企业事业单位和其他组织应当设置档案机构或者配备专（兼）职档案工作人员，
正向行为及其限定核对
-/
def check_89fe06818301_12 : Rule :=
  ⟨"社会团体、企业事业单位和其他组织", .duty, none, "设置", "档案机构或者配备专（兼）职档案工作人员"⟩
theorem rule_89fe06818301_12 (e : Evidence) :
    review check_89fe06818301_12 e = .fulfilled ∨ review check_89fe06818301_12 e = .exercised ∨
      review check_89fe06818301_12 e = .prohibited ↔ occurred check_89fe06818301_12 e :=
  event_iff check_89fe06818301_12 e
example : tests check_89fe06818301_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第二十七条（节选）　国家机关、社会团体、企业事业单位和其他组织应当使用符合国家和省、市数据标准的档案管理系统。
正向行为及其限定核对
-/
def check_89fe06818301_27 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织", .duty, none, "使用", "符合国家和省、市数据标准的档案管理系统"⟩
theorem rule_89fe06818301_27 (e : Evidence) :
    review check_89fe06818301_27 e = .fulfilled ∨ review check_89fe06818301_27 e = .exercised ∨
      review check_89fe06818301_27 e = .prohibited ↔ occurred check_89fe06818301_27 e :=
  event_iff check_89fe06818301_27 e
example : tests check_89fe06818301_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第三十二条（节选）　电子档案应当实行异地备份。
正向行为及其限定核对
-/
def check_89fe06818301_32 : Rule :=
  ⟨"电子档案", .duty, none, "实行", "异地备份"⟩
theorem rule_89fe06818301_32 (e : Evidence) :
    review check_89fe06818301_32 e = .fulfilled ∨ review check_89fe06818301_32 e = .exercised ∨
      review check_89fe06818301_32 e = .prohibited ↔ occurred check_89fe06818301_32 e :=
  event_iff check_89fe06818301_32 e
example : tests check_89fe06818301_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第十九条（节选）　房屋出租人、学校和用人单位等申报义务人应当配合有关行政管理部门或者流动人口服务管理中心（站）做好流动人口服务管理工作。
正向行为及其限定核对
-/
def check_3ea0235e0099_19 : Rule :=
  ⟨"房屋出租人、学校和用人单位等申报义务人", .duty, none, "配合", "有关行政管理部门或者流动人口服务管理中心（站）做好流动人口服务管理工作"⟩
theorem rule_3ea0235e0099_19 (e : Evidence) :
    review check_3ea0235e0099_19 e = .fulfilled ∨ review check_3ea0235e0099_19 e = .exercised ∨
      review check_3ea0235e0099_19 e = .prohibited ↔ occurred check_3ea0235e0099_19 e :=
  event_iff check_3ea0235e0099_19 e
example : tests check_3ea0235e0099_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第二十五条（节选）　食品生产经营者应当保障生产经营场所的环境卫生达标，
正向行为及其限定核对
-/
def check_52a38d29d67c_25 : Rule :=
  ⟨"食品生产经营者", .duty, none, "保障", "生产经营场所的环境卫生达标"⟩
theorem rule_52a38d29d67c_25 (e : Evidence) :
    review check_52a38d29d67c_25 e = .fulfilled ∨ review check_52a38d29d67c_25 e = .exercised ∨
      review check_52a38d29d67c_25 e = .prohibited ↔ occurred check_52a38d29d67c_25 e :=
  event_iff check_52a38d29d67c_25 e
example : tests check_52a38d29d67c_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第三十六条（节选）　接受委托提供物业服务的企业应当具有独立法人资格，
正向行为及其限定核对
-/
def check_d9b6de488bcc_36 : Rule :=
  ⟨"接受委托提供物业服务的企业", .duty, none, "具有", "独立法人资格"⟩
theorem rule_d9b6de488bcc_36 (e : Evidence) :
    review check_d9b6de488bcc_36 e = .fulfilled ∨ review check_d9b6de488bcc_36 e = .exercised ∨
      review check_d9b6de488bcc_36 e = .prohibited ↔ occurred check_d9b6de488bcc_36 e :=
  event_iff check_d9b6de488bcc_36 e
example : tests check_d9b6de488bcc_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第二十六条（节选）　从事生活垃圾经营性清扫、收集、运输、处置的单位，应当取得生活垃圾经营性清扫、收集、运输、处置服务许可证。
正向行为及其限定核对
-/
def check_8e05d4791ce3_26 : Rule :=
  ⟨"从事生活垃圾经营性清扫、收集、运输、处置的单位，", .duty, none, "取得", "生活垃圾经营性清扫、收集、运输、处置服务许可证"⟩
theorem rule_8e05d4791ce3_26 (e : Evidence) :
    review check_8e05d4791ce3_26 e = .fulfilled ∨ review check_8e05d4791ce3_26 e = .exercised ∨
      review check_8e05d4791ce3_26 e = .prohibited ↔ occurred check_8e05d4791ce3_26 e :=
  event_iff check_8e05d4791ce3_26 e
example : tests check_8e05d4791ce3_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第十条（节选）　石林风景名胜区内的建筑物、构筑物和其他设施应当符合石林风景名胜区规划，
正向行为及其限定核对
-/
def check_55771e4f3040_10 : Rule :=
  ⟨"石林风景名胜区内的建筑物、构筑物和其他设施", .duty, none, "符合", "石林风景名胜区规划"⟩
theorem rule_55771e4f3040_10 (e : Evidence) :
    review check_55771e4f3040_10 e = .fulfilled ∨ review check_55771e4f3040_10 e = .exercised ∨
      review check_55771e4f3040_10 e = .prohibited ↔ occurred check_55771e4f3040_10 e :=
  event_iff check_55771e4f3040_10 e
example : tests check_55771e4f3040_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第二十一条（节选）　石林风景名胜区内的建筑物、构筑物及其他设施，应当体现历史风貌，
正向行为及其限定核对
-/
def check_55771e4f3040_21 : Rule :=
  ⟨"石林风景名胜区内的建筑物、构筑物及其他设施，", .duty, none, "体现", "历史风貌"⟩
theorem rule_55771e4f3040_21 (e : Evidence) :
    review check_55771e4f3040_21 e = .fulfilled ∨ review check_55771e4f3040_21 e = .exercised ∨
      review check_55771e4f3040_21 e = .prohibited ↔ occurred check_55771e4f3040_21 e :=
  event_iff check_55771e4f3040_21 e
example : tests check_55771e4f3040_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第十六条（节选）　保护区的建设或者利用，应当保护其历史风貌和传统文化生态。
正向行为及其限定核对
-/
def check_7574ffbe1e09_16 : Rule :=
  ⟨"保护区的建设或者利用，", .duty, none, "保护", "其历史风貌和传统文化生态"⟩
theorem rule_7574ffbe1e09_16 (e : Evidence) :
    review check_7574ffbe1e09_16 e = .fulfilled ∨ review check_7574ffbe1e09_16 e = .exercised ∨
      review check_7574ffbe1e09_16 e = .prohibited ↔ occurred check_7574ffbe1e09_16 e :=
  event_iff check_7574ffbe1e09_16 e
example : tests check_7574ffbe1e09_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第四条（节选）　高新区的建设与发展应当纳入本市国民经济和社会发展规划。
正向行为及其限定核对
-/
def check_6603e1f86389_4 : Rule :=
  ⟨"高新区的建设与发展", .duty, none, "纳入", "本市国民经济和社会发展规划"⟩
theorem rule_6603e1f86389_4 (e : Evidence) :
    review check_6603e1f86389_4 e = .fulfilled ∨ review check_6603e1f86389_4 e = .exercised ∨
      review check_6603e1f86389_4 e = .prohibited ↔ occurred check_6603e1f86389_4 e :=
  event_iff check_6603e1f86389_4 e
example : tests check_6603e1f86389_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第二十七条（节选）　高新区的建设项目，应当征得管委会同意，
正向行为及其限定核对
-/
def check_6603e1f86389_27 : Rule :=
  ⟨"高新区的建设项目，", .duty, none, "征得", "管委会同意"⟩
theorem rule_6603e1f86389_27 (e : Evidence) :
    review check_6603e1f86389_27 e = .fulfilled ∨ review check_6603e1f86389_27 e = .exercised ∨
      review check_6603e1f86389_27 e = .prohibited ↔ occurred check_6603e1f86389_27 e :=
  event_iff check_6603e1f86389_27 e
example : tests check_6603e1f86389_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
