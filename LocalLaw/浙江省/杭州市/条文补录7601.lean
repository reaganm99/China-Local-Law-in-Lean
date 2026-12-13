import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第三十二条（节选）　居民个人应当提高体重管理意识，
正向行为及其限定核对
-/
def check_f7979d994ea1_32 : Rule :=
  ⟨"居民个人", .duty, none, "提高", "体重管理意识"⟩
theorem rule_f7979d994ea1_32 (e : Evidence) :
    review check_f7979d994ea1_32 e = .fulfilled ∨ review check_f7979d994ea1_32 e = .exercised ∨
      review check_f7979d994ea1_32 e = .prohibited ↔ occurred check_f7979d994ea1_32 e :=
  event_iff check_f7979d994ea1_32 e
example : tests check_f7979d994ea1_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第四十二条（节选）　从事公共汽车客运服务的驾驶员应当具有相应的公共交通车辆驾驶证件，
正向行为及其限定核对
-/
def check_817154cf3755_42 : Rule :=
  ⟨"从事公共汽车客运服务的驾驶员", .duty, none, "具有", "相应的公共交通车辆驾驶证件"⟩
theorem rule_817154cf3755_42 (e : Evidence) :
    review check_817154cf3755_42 e = .fulfilled ∨ review check_817154cf3755_42 e = .exercised ∨
      review check_817154cf3755_42 e = .prohibited ↔ occurred check_817154cf3755_42 e :=
  event_iff check_817154cf3755_42 e
example : tests check_817154cf3755_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第五条（节选）　市和区、县（市）交通运输主管部门及公路管理机构应当采用科学的管理方法和先进的技术手段，
正向行为及其限定核对
-/
def check_a731c7e7d414_5 : Rule :=
  ⟨"市和区、县（市）交通运输主管部门及公路管理机构", .duty, none, "采用", "科学的管理方法和先进的技术手段"⟩
theorem rule_a731c7e7d414_5 (e : Evidence) :
    review check_a731c7e7d414_5 e = .fulfilled ∨ review check_a731c7e7d414_5 e = .exercised ∨
      review check_a731c7e7d414_5 e = .prohibited ↔ occurred check_a731c7e7d414_5 e :=
  event_iff check_a731c7e7d414_5 e
example : tests check_a731c7e7d414_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第二十四条（节选）　公路高架桥桥下空间应当进行隔离或者绿化，
正向行为及其限定核对
-/
def check_a731c7e7d414_24 : Rule :=
  ⟨"公路高架桥桥下空间", .duty, none, "进行", "隔离或者绿化"⟩
theorem rule_a731c7e7d414_24 (e : Evidence) :
    review check_a731c7e7d414_24 e = .fulfilled ∨ review check_a731c7e7d414_24 e = .exercised ∨
      review check_a731c7e7d414_24 e = .prohibited ↔ occurred check_a731c7e7d414_24 e :=
  event_iff check_a731c7e7d414_24 e
example : tests check_a731c7e7d414_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第三十六条（节选）　土地使用权出让金等土地收益，应当列入市、县（市）的财政预算，
正向行为及其限定核对
-/
def check_05bb26118c4f_36 : Rule :=
  ⟨"土地使用权出让金等土地收益，", .duty, none, "列入", "市、县（市）的财政预算"⟩
theorem rule_05bb26118c4f_36 (e : Evidence) :
    review check_05bb26118c4f_36 e = .fulfilled ∨ review check_05bb26118c4f_36 e = .exercised ∨
      review check_05bb26118c4f_36 e = .prohibited ↔ occurred check_05bb26118c4f_36 e :=
  event_iff check_05bb26118c4f_36 e
example : tests check_05bb26118c4f_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第三十五条（节选）　地名标志的设置人应当使用统一样式的地名标志。
正向行为及其限定核对
-/
def check_de0b118bafec_35 : Rule :=
  ⟨"地名标志的设置人", .duty, none, "使用", "统一样式的地名标志"⟩
theorem rule_de0b118bafec_35 (e : Evidence) :
    review check_de0b118bafec_35 e = .fulfilled ∨ review check_de0b118bafec_35 e = .exercised ∨
      review check_de0b118bafec_35 e = .prohibited ↔ occurred check_de0b118bafec_35 e :=
  event_iff check_de0b118bafec_35 e
example : tests check_de0b118bafec_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第三十六条（节选）　地名标志的设置人应当保持地名标志的清晰和完好，
正向行为及其限定核对
-/
def check_de0b118bafec_36 : Rule :=
  ⟨"地名标志的设置人", .duty, none, "保持", "地名标志的清晰和完好"⟩
theorem rule_de0b118bafec_36 (e : Evidence) :
    review check_de0b118bafec_36 e = .fulfilled ∨ review check_de0b118bafec_36 e = .exercised ∨
      review check_de0b118bafec_36 e = .prohibited ↔ occurred check_de0b118bafec_36 e :=
  event_iff check_de0b118bafec_36 e
example : tests check_de0b118bafec_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第二十六条（节选）　城市供水管网条件允许的新建多层住宅，应当采用城市公共管道直接供水，
正向行为及其限定核对
-/
def check_0d59ff57251f_26 : Rule :=
  ⟨"城市供水管网条件允许的新建多层住宅，", .duty, none, "采用", "城市公共管道直接供水"⟩
theorem rule_0d59ff57251f_26 (e : Evidence) :
    review check_0d59ff57251f_26 e = .fulfilled ∨ review check_0d59ff57251f_26 e = .exercised ∨
      review check_0d59ff57251f_26 e = .prohibited ↔ occurred check_0d59ff57251f_26 e :=
  event_iff check_0d59ff57251f_26 e
example : tests check_0d59ff57251f_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第三条（节选）　学前教育应当纳入教育优先发展范畴，
正向行为及其限定核对
-/
def check_6414920be96c_3 : Rule :=
  ⟨"学前教育", .duty, none, "纳入", "教育优先发展范畴"⟩
theorem rule_6414920be96c_3 (e : Evidence) :
    review check_6414920be96c_3 e = .fulfilled ∨ review check_6414920be96c_3 e = .exercised ∨
      review check_6414920be96c_3 e = .prohibited ↔ occurred check_6414920be96c_3 e :=
  event_iff check_6414920be96c_3 e
example : tests check_6414920be96c_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第十三条（节选）　举办学前教育机构应当符合本地学前教育发展规划，
正向行为及其限定核对
-/
def check_6414920be96c_13 : Rule :=
  ⟨"举办学前教育机构", .duty, none, "符合", "本地学前教育发展规划"⟩
theorem rule_6414920be96c_13 (e : Evidence) :
    review check_6414920be96c_13 e = .fulfilled ∨ review check_6414920be96c_13 e = .exercised ∨
      review check_6414920be96c_13 e = .prohibited ↔ occurred check_6414920be96c_13 e :=
  event_iff check_6414920be96c_13 e
example : tests check_6414920be96c_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第三十条（节选）　学前教育生均公用经费应当列入财政预算，
正向行为及其限定核对
-/
def check_6414920be96c_30 : Rule :=
  ⟨"学前教育生均公用经费", .duty, none, "列入", "财政预算"⟩
theorem rule_6414920be96c_30 (e : Evidence) :
    review check_6414920be96c_30 e = .fulfilled ∨ review check_6414920be96c_30 e = .exercised ∨
      review check_6414920be96c_30 e = .prohibited ↔ occurred check_6414920be96c_30 e :=
  event_iff check_6414920be96c_30 e
example : tests check_6414920be96c_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第三十七条（节选）　学前教育机构工作人员应当具备国家、省、市规定的任职条件或者取得相应的职业资格。
正向行为及其限定核对
-/
def check_6414920be96c_37 : Rule :=
  ⟨"学前教育机构工作人员", .duty, none, "具备", "国家、省、市规定的任职条件或者取得相应的职业资格"⟩
theorem rule_6414920be96c_37 (e : Evidence) :
    review check_6414920be96c_37 e = .fulfilled ∨ review check_6414920be96c_37 e = .exercised ∨
      review check_6414920be96c_37 e = .prohibited ↔ occurred check_6414920be96c_37 e :=
  event_iff check_6414920be96c_37 e
example : tests check_6414920be96c_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第三十条（节选）　特许经营产品、服务的价格和收费，应当保持相对稳定。
正向行为及其限定核对
-/
def check_e7856c8760e3_30 : Rule :=
  ⟨"特许经营产品、服务的价格和收费，", .duty, none, "保持", "相对稳定"⟩
theorem rule_e7856c8760e3_30 (e : Evidence) :
    review check_e7856c8760e3_30 e = .fulfilled ∨ review check_e7856c8760e3_30 e = .exercised ∨
      review check_e7856c8760e3_30 e = .prohibited ↔ occurred check_e7856c8760e3_30 e :=
  event_iff check_e7856c8760e3_30 e
example : tests check_e7856c8760e3_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第十七条（节选）　施工单位应当保证施工安全生产条件，
正向行为及其限定核对
-/
def check_9068ab1e158f_17 : Rule :=
  ⟨"施工单位", .duty, none, "保证", "施工安全生产条件"⟩
theorem rule_9068ab1e158f_17 (e : Evidence) :
    review check_9068ab1e158f_17 e = .fulfilled ∨ review check_9068ab1e158f_17 e = .exercised ∨
      review check_9068ab1e158f_17 e = .prohibited ↔ occurred check_9068ab1e158f_17 e :=
  event_iff check_9068ab1e158f_17 e
example : tests check_9068ab1e158f_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第二十二条（节选）　施工单位在建设工程外墙施工时不得采用吊绳或吊板的作业方式。
禁止行为与对象同案核对
-/
def check_9068ab1e158f_22 : Rule :=
  ⟨"施工单位在建设工程外墙施工时", .ban, none, "采用", "吊绳或吊板的作业方式"⟩
theorem rule_9068ab1e158f_22 (e : Evidence) :
    review check_9068ab1e158f_22 e = .fulfilled ∨ review check_9068ab1e158f_22 e = .exercised ∨
      review check_9068ab1e158f_22 e = .prohibited ↔ occurred check_9068ab1e158f_22 e :=
  event_iff check_9068ab1e158f_22 e
example : tests check_9068ab1e158f_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第二十四条（节选）　施工单位应当委托具有相应资质的单位安装、拆卸施工起重机械和整体提升脚手架、模板等自升式架设设施，
正向行为及其限定核对
-/
def check_9068ab1e158f_24 : Rule :=
  ⟨"施工单位", .duty, none, "委托", "具有相应资质的单位安装、拆卸施工起重机械和整体提升脚手架、模板等自升式架设设施"⟩
theorem rule_9068ab1e158f_24 (e : Evidence) :
    review check_9068ab1e158f_24 e = .fulfilled ∨ review check_9068ab1e158f_24 e = .exercised ∨
      review check_9068ab1e158f_24 e = .prohibited ↔ occurred check_9068ab1e158f_24 e :=
  event_iff check_9068ab1e158f_24 e
example : tests check_9068ab1e158f_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第十六条（节选）　市发展和改革部门或者其他有关部门应当委托具有相应资质的设计单位、符合相应专业和资信等级要求的工程咨询机构对政府投资项目初步设计及其提出的投资概算开展咨询评估。
正向行为及其限定核对
-/
def check_97a4c46834ed_16 : Rule :=
  ⟨"市发展和改革部门或者其他有关部门", .duty, none, "委托", "具有相应资质的设计单位、符合相应专业和资信等级要求的工程咨询机构对政府投资项目初步设计及其提出的投资概算开展咨询评估"⟩
theorem rule_97a4c46834ed_16 (e : Evidence) :
    review check_97a4c46834ed_16 e = .fulfilled ∨ review check_97a4c46834ed_16 e = .exercised ∨
      review check_97a4c46834ed_16 e = .prohibited ↔ occurred check_97a4c46834ed_16 e :=
  event_iff check_97a4c46834ed_16 e
example : tests check_97a4c46834ed_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第十五条（节选）　开展授权运营活动，不得滥用行政权力或者市场支配地位排除、限制竞争，
禁止行为与对象同案核对
-/
def check_920313a43a78_15 : Rule :=
  ⟨"开展授权运营活动，", .ban, none, "滥用", "行政权力或者市场支配地位排除、限制竞争"⟩
theorem rule_920313a43a78_15 (e : Evidence) :
    review check_920313a43a78_15 e = .fulfilled ∨ review check_920313a43a78_15 e = .exercised ∨
      review check_920313a43a78_15 e = .prohibited ↔ occurred check_920313a43a78_15 e :=
  event_iff check_920313a43a78_15 e
example : tests check_920313a43a78_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第十一条（节选）　在本市已公布的地下文物重点保护区和地下文物丰富的区域内不得进行工程建设。
禁止行为与对象同案核对
-/
def check_a32a112b6f94_11 : Rule :=
  ⟨"在本市已公布的地下文物重点保护区和地下文物丰富的区域内", .ban, none, "进行", "工程建设"⟩
theorem rule_a32a112b6f94_11 (e : Evidence) :
    review check_a32a112b6f94_11 e = .fulfilled ∨ review check_a32a112b6f94_11 e = .exercised ∨
      review check_a32a112b6f94_11 e = .prohibited ↔ occurred check_a32a112b6f94_11 e :=
  event_iff check_a32a112b6f94_11 e
example : tests check_a32a112b6f94_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第四十七条（节选）　旅游车站（旅游集散中心）和旅游码头应当依法取得道路运输站（场）经营许可证和港口经营许可证，
正向行为及其限定核对
-/
def check_03816d55ea45_47 : Rule :=
  ⟨"旅游车站（旅游集散中心）和旅游码头", .duty, (some "依法"), "取得", "道路运输站（场）经营许可证和港口经营许可证"⟩
theorem rule_03816d55ea45_47 (e : Evidence) :
    review check_03816d55ea45_47 e = .fulfilled ∨ review check_03816d55ea45_47 e = .exercised ∨
      review check_03816d55ea45_47 e = .prohibited ↔ occurred check_03816d55ea45_47 e :=
  event_iff check_03816d55ea45_47 e
example : tests check_03816d55ea45_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第三十八条（节选）　市和区、县（市）人民政府应当建设智慧城市综合管理平台，
正向行为及其限定核对
-/
def check_f7d7a0ce10e0_38 : Rule :=
  ⟨"市和区、县（市）人民政府", .duty, none, "建设", "智慧城市综合管理平台"⟩
theorem rule_f7d7a0ce10e0_38 (e : Evidence) :
    review check_f7d7a0ce10e0_38 e = .fulfilled ∨ review check_f7d7a0ce10e0_38 e = .exercised ∨
      review check_f7d7a0ce10e0_38 e = .prohibited ↔ occurred check_f7d7a0ce10e0_38 e :=
  event_iff check_f7d7a0ce10e0_38 e
example : tests check_f7d7a0ce10e0_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第三十九条（节选）　市和区、县（市）人民政府应当建设城市宜居生活环境智慧化应用平台，
正向行为及其限定核对
-/
def check_f7d7a0ce10e0_39 : Rule :=
  ⟨"市和区、县（市）人民政府", .duty, none, "建设", "城市宜居生活环境智慧化应用平台"⟩
theorem rule_f7d7a0ce10e0_39 (e : Evidence) :
    review check_f7d7a0ce10e0_39 e = .fulfilled ∨ review check_f7d7a0ce10e0_39 e = .exercised ∨
      review check_f7d7a0ce10e0_39 e = .prohibited ↔ occurred check_f7d7a0ce10e0_39 e :=
  event_iff check_f7d7a0ce10e0_39 e
example : tests check_f7d7a0ce10e0_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第二十九条（节选）　实施节能改造应当委托具有相应资质的设计单位或者节能服务机构制定既有民用建筑节能改造方案，
正向行为及其限定核对
-/
def check_847d4b1e5572_29 : Rule :=
  ⟨"实施节能改造", .duty, none, "委托", "具有相应资质的设计单位或者节能服务机构制定既有民用建筑节能改造方案"⟩
theorem rule_847d4b1e5572_29 (e : Evidence) :
    review check_847d4b1e5572_29 e = .fulfilled ∨ review check_847d4b1e5572_29 e = .exercised ∨
      review check_847d4b1e5572_29 e = .prohibited ↔ occurred check_847d4b1e5572_29 e :=
  event_iff check_847d4b1e5572_29 e
example : tests check_847d4b1e5572_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第三十五条（节选）　严格控制建筑物装饰性景观照明的能耗，建筑物景观照明应当采用节能环保产品。
正向行为及其限定核对
-/
def check_847d4b1e5572_35 : Rule :=
  ⟨"严格控制建筑物装饰性景观照明的能耗，建筑物景观照明", .duty, none, "采用", "节能环保产品"⟩
theorem rule_847d4b1e5572_35 (e : Evidence) :
    review check_847d4b1e5572_35 e = .fulfilled ∨ review check_847d4b1e5572_35 e = .exercised ∨
      review check_847d4b1e5572_35 e = .prohibited ↔ occurred check_847d4b1e5572_35 e :=
  event_iff check_847d4b1e5572_35 e
example : tests check_847d4b1e5572_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第二十条（节选）　船舶应当加强主机、辅机设备维修保养，
正向行为及其限定核对
-/
def check_c5fc6d525c75_20 : Rule :=
  ⟨"船舶", .duty, none, "加强", "主机、辅机设备维修保养"⟩
theorem rule_c5fc6d525c75_20 (e : Evidence) :
    review check_c5fc6d525c75_20 e = .fulfilled ∨ review check_c5fc6d525c75_20 e = .exercised ∨
      review check_c5fc6d525c75_20 e = .prohibited ↔ occurred check_c5fc6d525c75_20 e :=
  event_iff check_c5fc6d525c75_20 e
example : tests check_c5fc6d525c75_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第二十九条（节选）　用于船舶通航、调配水或者其他功能的涵闸、堰坝、泵站等设施，其设置和使用应当符合防汛排涝要求，
正向行为及其限定核对
-/
def check_71edcb100373_29 : Rule :=
  ⟨"用于船舶通航、调配水或者其他功能的涵闸、堰坝、泵站等设施，其设置和使用", .duty, none, "符合", "防汛排涝要求"⟩
theorem rule_71edcb100373_29 (e : Evidence) :
    review check_71edcb100373_29 e = .fulfilled ∨ review check_71edcb100373_29 e = .exercised ∨
      review check_71edcb100373_29 e = .prohibited ↔ occurred check_71edcb100373_29 e :=
  event_iff check_71edcb100373_29 e
example : tests check_71edcb100373_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第六十六条（节选）　市和区、县（市）人民政府应当采取措施提升公众对本地区生态环境的满意度。
正向行为及其限定核对
-/
def check_f0b4232fc984_66 : Rule :=
  ⟨"市和区、县（市）人民政府", .duty, none, "采取措施", "提升公众对本地区生态环境的满意度"⟩
theorem rule_f0b4232fc984_66 (e : Evidence) :
    review check_f0b4232fc984_66 e = .fulfilled ∨ review check_f0b4232fc984_66 e = .exercised ∨
      review check_f0b4232fc984_66 e = .prohibited ↔ occurred check_f0b4232fc984_66 e :=
  event_iff check_f0b4232fc984_66 e
example : tests check_f0b4232fc984_66 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第十八条（节选）　生活垃圾收集容器应当符合环境卫生设施设置标准的规定，
正向行为及其限定核对
-/
def check_29d522835563_18 : Rule :=
  ⟨"生活垃圾收集容器", .duty, none, "符合", "环境卫生设施设置标准的规定"⟩
theorem rule_29d522835563_18 (e : Evidence) :
    review check_29d522835563_18 e = .fulfilled ∨ review check_29d522835563_18 e = .exercised ∨
      review check_29d522835563_18 e = .prohibited ↔ occurred check_29d522835563_18 e :=
  event_iff check_29d522835563_18 e
example : tests check_29d522835563_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第四十五条（节选）　农村村民日常生活中产生的灰土，应当选择在远离水源和居住地的适宜地点，
正向行为及其限定核对
-/
def check_29d522835563_45 : Rule :=
  ⟨"农村村民日常生活中产生的灰土，", .duty, none, "选择", "在远离水源和居住地的适宜地点"⟩
theorem rule_29d522835563_45 (e : Evidence) :
    review check_29d522835563_45 e = .fulfilled ∨ review check_29d522835563_45 e = .exercised ∨
      review check_29d522835563_45 e = .prohibited ↔ occurred check_29d522835563_45 e :=
  event_iff check_29d522835563_45 e
example : tests check_29d522835563_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第四条（节选）　科普工作应当适应经济建设和社会发展的需要，
正向行为及其限定核对
-/
def check_beb278225c00_4 : Rule :=
  ⟨"科普工作", .duty, none, "适应", "经济建设和社会发展的需要"⟩
theorem rule_beb278225c00_4 (e : Evidence) :
    review check_beb278225c00_4 e = .fulfilled ∨ review check_beb278225c00_4 e = .exercised ∨
      review check_beb278225c00_4 e = .prohibited ↔ occurred check_beb278225c00_4 e :=
  event_iff check_beb278225c00_4 e
example : tests check_beb278225c00_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第二十一条（节选）　工会、共青团、妇联等社会团体应当结合各自工作对象的特点组织开展科普活动。
正向行为及其限定核对
-/
def check_beb278225c00_21 : Rule :=
  ⟨"工会、共青团、妇联等社会团体", .duty, none, "结合", "各自工作对象的特点组织开展科普活动"⟩
theorem rule_beb278225c00_21 (e : Evidence) :
    review check_beb278225c00_21 e = .fulfilled ∨ review check_beb278225c00_21 e = .exercised ∨
      review check_beb278225c00_21 e = .prohibited ↔ occurred check_beb278225c00_21 e :=
  event_iff check_beb278225c00_21 e
example : tests check_beb278225c00_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第十三条（节选）　市和区、县（市）人民政府应当鼓励公民、法人或者其他组织依法创办民营科学技术研究开发机构，
正向行为及其限定核对
-/
def check_36a13ff6c870_13 : Rule :=
  ⟨"市和区、县（市）人民政府", .duty, none, "鼓励", "公民、法人或者其他组织依法创办民营科学技术研究开发机构"⟩
theorem rule_36a13ff6c870_13 (e : Evidence) :
    review check_36a13ff6c870_13 e = .fulfilled ∨ review check_36a13ff6c870_13 e = .exercised ∨
      review check_36a13ff6c870_13 e = .prohibited ↔ occurred check_36a13ff6c870_13 e :=
  event_iff check_36a13ff6c870_13 e
example : tests check_36a13ff6c870_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第五十五条（节选）　地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_5a09125f22fb_55 : Rule :=
  ⟨"地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_5a09125f22fb_55 (e : Evidence) :
    review check_5a09125f22fb_55 e = .fulfilled ∨ review check_5a09125f22fb_55 e = .exercised ∨
      review check_5a09125f22fb_55 e = .prohibited ↔ occurred check_5a09125f22fb_55 e :=
  event_iff check_5a09125f22fb_55 e
example : tests check_5a09125f22fb_55 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第十四条（节选）　风景区管委会应当参与涉及风景区的各项专业规划和风景区外围保护地带所在地城市分区规划、村镇规划编制的会审。
正向行为及其限定核对
-/
def check_c7039608f55f_14 : Rule :=
  ⟨"风景区管委会", .duty, none, "参与", "涉及风景区的各项专业规划和风景区外围保护地带所在地城市分区规划、村镇规划编制的会审"⟩
theorem rule_c7039608f55f_14 (e : Evidence) :
    review check_c7039608f55f_14 e = .fulfilled ∨ review check_c7039608f55f_14 e = .exercised ∨
      review check_c7039608f55f_14 e = .prohibited ↔ occurred check_c7039608f55f_14 e :=
  event_iff check_c7039608f55f_14 e
example : tests check_c7039608f55f_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第十一条（节选）　湿地公园总体规划应当确定湿地公园的范围、规模、性质，
正向行为及其限定核对
-/
def check_4a4ad3f009f2_11 : Rule :=
  ⟨"湿地公园总体规划", .duty, none, "确定", "湿地公园的范围、规模、性质"⟩
theorem rule_4a4ad3f009f2_11 (e : Evidence) :
    review check_4a4ad3f009f2_11 e = .fulfilled ∨ review check_4a4ad3f009f2_11 e = .exercised ∨
      review check_4a4ad3f009f2_11 e = .prohibited ↔ occurred check_4a4ad3f009f2_11 e :=
  event_iff check_4a4ad3f009f2_11 e
example : tests check_4a4ad3f009f2_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第三十三条（节选）　进入湿地公园的人员，应当自觉遵守湿地公园的管理规定，
正向行为及其限定核对
-/
def check_4a4ad3f009f2_33 : Rule :=
  ⟨"进入湿地公园的人员，", .duty, (some "自觉"), "遵守", "湿地公园的管理规定"⟩
theorem rule_4a4ad3f009f2_33 (e : Evidence) :
    review check_4a4ad3f009f2_33 e = .fulfilled ∨ review check_4a4ad3f009f2_33 e = .exercised ∨
      review check_4a4ad3f009f2_33 e = .prohibited ↔ occurred check_4a4ad3f009f2_33 e :=
  event_iff check_4a4ad3f009f2_33 e
example : tests check_4a4ad3f009f2_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第二十六条（节选）　钱塘新区应当建设先进的信息基础设施，
正向行为及其限定核对
-/
def check_00a0a3d1088b_26 : Rule :=
  ⟨"钱塘新区", .duty, none, "建设", "先进的信息基础设施"⟩
theorem rule_00a0a3d1088b_26 (e : Evidence) :
    review check_00a0a3d1088b_26 e = .fulfilled ∨ review check_00a0a3d1088b_26 e = .exercised ∨
      review check_00a0a3d1088b_26 e = .prohibited ↔ occurred check_00a0a3d1088b_26 e :=
  event_iff check_00a0a3d1088b_26 e
example : tests check_00a0a3d1088b_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第二十二条（节选）　高新区应当建设人工智能特色产业园区，
正向行为及其限定核对
-/
def check_d85438399aa2_22 : Rule :=
  ⟨"高新区", .duty, none, "建设", "人工智能特色产业园区"⟩
theorem rule_d85438399aa2_22 (e : Evidence) :
    review check_d85438399aa2_22 e = .fulfilled ∨ review check_d85438399aa2_22 e = .exercised ∨
      review check_d85438399aa2_22 e = .prohibited ↔ occurred check_d85438399aa2_22 e :=
  event_iff check_d85438399aa2_22 e
example : tests check_d85438399aa2_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
