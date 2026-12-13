import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第九条（节选）　自贸试验区应当建立精简高效、权责明晰、公开透明的行政管理体制。
正向行为及其限定核对
-/
def check_655c23a0381a_9 : Rule :=
  ⟨"自贸试验区", .duty, none, "建立", "精简高效、权责明晰、公开透明的行政管理体制"⟩
theorem rule_655c23a0381a_9 (e : Evidence) :
    review check_655c23a0381a_9 e = .fulfilled ∨ review check_655c23a0381a_9 e = .exercised ∨
      review check_655c23a0381a_9 e = .prohibited ↔ occurred check_655c23a0381a_9 e :=
  event_iff check_655c23a0381a_9 e
example : tests check_655c23a0381a_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第六十条（节选）　自贸试验区应当建立京津冀人才跨区域资质互认、双向聘任等制度，
正向行为及其限定核对
-/
def check_655c23a0381a_60 : Rule :=
  ⟨"自贸试验区", .duty, none, "建立", "京津冀人才跨区域资质互认、双向聘任等制度"⟩
theorem rule_655c23a0381a_60 (e : Evidence) :
    review check_655c23a0381a_60 e = .fulfilled ∨ review check_655c23a0381a_60 e = .exercised ∨
      review check_655c23a0381a_60 e = .prohibited ↔ occurred check_655c23a0381a_60 e :=
  event_iff check_655c23a0381a_60 e
example : tests check_655c23a0381a_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第十一条（节选）　承德避暑山庄及周围寺庙应当设置保护标志和保护范围界桩，
正向行为及其限定核对
-/
def check_110a8015eabd_11 : Rule :=
  ⟨"承德避暑山庄及周围寺庙", .duty, none, "设置", "保护标志和保护范围界桩"⟩
theorem rule_110a8015eabd_11 (e : Evidence) :
    review check_110a8015eabd_11 e = .fulfilled ∨ review check_110a8015eabd_11 e = .exercised ∨
      review check_110a8015eabd_11 e = .prohibited ↔ occurred check_110a8015eabd_11 e :=
  event_iff check_110a8015eabd_11 e
example : tests check_110a8015eabd_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第三十二条（节选）　乡镇人民代表大会代表执行代表职务，其所在单位应当给予时间保障，
正向行为及其限定核对
-/
def check_adb475454362_32 : Rule :=
  ⟨"乡镇人民代表大会代表执行代表职务，其所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_adb475454362_32 (e : Evidence) :
    review check_adb475454362_32 e = .fulfilled ∨ review check_adb475454362_32 e = .exercised ∨
      review check_adb475454362_32 e = .prohibited ↔ occurred check_adb475454362_32 e :=
  event_iff check_adb475454362_32 e
example : tests check_adb475454362_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第三条（节选）　扬尘污染防治应当遵循源头治理、规划先行，
正向行为及其限定核对
-/
def check_0f9c5f9df0f8_3 : Rule :=
  ⟨"扬尘污染防治", .duty, none, "遵循", "源头治理、规划先行"⟩
theorem rule_0f9c5f9df0f8_3 (e : Evidence) :
    review check_0f9c5f9df0f8_3 e = .fulfilled ∨ review check_0f9c5f9df0f8_3 e = .exercised ∨
      review check_0f9c5f9df0f8_3 e = .prohibited ↔ occurred check_0f9c5f9df0f8_3 e :=
  event_iff check_0f9c5f9df0f8_3 e
example : tests check_0f9c5f9df0f8_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第十五条（节选）　省人大常委会应当选择年度重大立法项目以及提请代表大会审议的法规草案开展立法协商，
正向行为及其限定核对
-/
def check_1d20e7b2c661_15 : Rule :=
  ⟨"省人大常委会", .duty, none, "选择", "年度重大立法项目以及提请代表大会审议的法规草案开展立法协商"⟩
theorem rule_1d20e7b2c661_15 (e : Evidence) :
    review check_1d20e7b2c661_15 e = .fulfilled ∨ review check_1d20e7b2c661_15 e = .exercised ∨
      review check_1d20e7b2c661_15 e = .prohibited ↔ occurred check_1d20e7b2c661_15 e :=
  event_iff check_1d20e7b2c661_15 e
example : tests check_1d20e7b2c661_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第三十四条（节选）　常务委员会会议审议各项报告，应当提出审议意见，
正向行为及其限定核对
-/
def check_f3694bfb8133_34 : Rule :=
  ⟨"常务委员会会议审议各项报告，", .duty, none, "提出", "审议意见"⟩
theorem rule_f3694bfb8133_34 (e : Evidence) :
    review check_f3694bfb8133_34 e = .fulfilled ∨ review check_f3694bfb8133_34 e = .exercised ∨
      review check_f3694bfb8133_34 e = .prohibited ↔ occurred check_f3694bfb8133_34 e :=
  event_iff check_f3694bfb8133_34 e
example : tests check_f3694bfb8133_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第二条（节选）　本条例适用于本省行政区域内以制造业为重点的企业职工职业技能竞赛，其他竞赛可以参照执行或者按照国家和本省有关规定执行。
可选行为及其限定核对
-/
def check_a2bb8f6914d8_2 : Rule :=
  ⟨"本条例适用于本省行政区域内以制造业为重点的企业职工职业技能竞赛，其他竞赛", .option, none, "参照", "执行或者按照国家和本省有关规定执行"⟩
theorem rule_a2bb8f6914d8_2 (e : Evidence) :
    review check_a2bb8f6914d8_2 e = .fulfilled ∨ review check_a2bb8f6914d8_2 e = .exercised ∨
      review check_a2bb8f6914d8_2 e = .prohibited ↔ occurred check_a2bb8f6914d8_2 e :=
  event_iff check_a2bb8f6914d8_2 e
example : tests check_a2bb8f6914d8_2 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第十四条（节选）　行政审批部门、承担行政审批的行业主管部门应当制定行政许可事项审查细则,具体明确每一事项的受理条件、材料标准,压缩行政审批自由裁量权。
正向行为及其限定核对
-/
def check_cf896130120c_14 : Rule :=
  ⟨"行政审批部门、承担行政审批的行业主管部门", .duty, none, "制定", "行政许可事项审查细则,具体明确每一事项的受理条件、材料标准,压缩行政审批自由裁量权"⟩
theorem rule_cf896130120c_14 (e : Evidence) :
    review check_cf896130120c_14 e = .fulfilled ∨ review check_cf896130120c_14 e = .exercised ∨
      review check_cf896130120c_14 e = .prohibited ↔ occurred check_cf896130120c_14 e :=
  event_iff check_cf896130120c_14 e
example : tests check_cf896130120c_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第三十二条（节选）　行政审批部门、市场监管部门应当优化市场主体注销办理流程,加强与税务、社保、金融等部门的协同办理,推行网上注销服务,提升市场主体注销便利度。
正向行为及其限定核对
-/
def check_cf896130120c_32 : Rule :=
  ⟨"行政审批部门、市场监管部门", .duty, none, "优化", "市场主体注销办理流程,加强与税务、社保、金融等部门的协同办理,推行网上注销服务,提升市场主体注销便利度"⟩
theorem rule_cf896130120c_32 (e : Evidence) :
    review check_cf896130120c_32 e = .fulfilled ∨ review check_cf896130120c_32 e = .exercised ∨
      review check_cf896130120c_32 e = .prohibited ↔ occurred check_cf896130120c_32 e :=
  event_iff check_cf896130120c_32 e
example : tests check_cf896130120c_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第四十三条（节选）　省人民政府政务服务管理机构、行政审批部门应当推动集成式自助终端向村(社区)、园区、商场、楼宇和银行、邮政、电信网点等场所延伸,方便申请人就近自助申请办理行政许可事项。
正向行为及其限定核对
-/
def check_cf896130120c_43 : Rule :=
  ⟨"省人民政府政务服务管理机构、行政审批部门", .duty, none, "推动", "集成式自助终端向村(社区)、园区、商场、楼宇和银行、邮政、电信网点等场所延伸,方便申请人就近自助申请办理行政许可事项"⟩
theorem rule_cf896130120c_43 (e : Evidence) :
    review check_cf896130120c_43 e = .fulfilled ∨ review check_cf896130120c_43 e = .exercised ∨
      review check_cf896130120c_43 e = .prohibited ↔ occurred check_cf896130120c_43 e :=
  event_iff check_cf896130120c_43 e
example : tests check_cf896130120c_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第四条（节选）　科技成果转化活动应当尊重市场规律，
正向行为及其限定核对
-/
def check_71bf86719977_4 : Rule :=
  ⟨"科技成果转化活动", .duty, none, "尊重", "市场规律"⟩
theorem rule_71bf86719977_4 (e : Evidence) :
    review check_71bf86719977_4 e = .fulfilled ∨ review check_71bf86719977_4 e = .exercised ∨
      review check_71bf86719977_4 e = .prohibited ↔ occurred check_71bf86719977_4 e :=
  event_iff check_71bf86719977_4 e
example : tests check_71bf86719977_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第八条（节选）　科技成果转化形成的权益受法律保护，任何单位和个人不得侵占他人科技成果，
禁止行为与对象同案核对
-/
def check_71bf86719977_8 : Rule :=
  ⟨"科技成果转化形成的权益受法律保护，任何单位和个人", .ban, none, "侵占", "他人科技成果"⟩
theorem rule_71bf86719977_8 (e : Evidence) :
    review check_71bf86719977_8 e = .fulfilled ∨ review check_71bf86719977_8 e = .exercised ∨
      review check_71bf86719977_8 e = .prohibited ↔ occurred check_71bf86719977_8 e :=
  event_iff check_71bf86719977_8 e
example : tests check_71bf86719977_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第三十八条（节选）　研究开发机构、高等院校的主管部门以及科学技术、财政等有关部门应当建立有利于促进科技成果转化的绩效考核评价体系，
正向行为及其限定核对
-/
def check_71bf86719977_38 : Rule :=
  ⟨"研究开发机构、高等院校的主管部门以及科学技术、财政等有关部门", .duty, none, "建立", "有利于促进科技成果转化的绩效考核评价体系"⟩
theorem rule_71bf86719977_38 (e : Evidence) :
    review check_71bf86719977_38 e = .fulfilled ∨ review check_71bf86719977_38 e = .exercised ∨
      review check_71bf86719977_38 e = .prohibited ↔ occurred check_71bf86719977_38 e :=
  event_iff check_71bf86719977_38 e
example : tests check_71bf86719977_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第四十三条（节选）　国家设立的研究开发机构、高等院校取得的科技成果转化资产处置收益为科研事业收入，应当纳入部门预算管理和单位统一会计核算。
正向行为及其限定核对
-/
def check_71bf86719977_43 : Rule :=
  ⟨"国家设立的研究开发机构、高等院校取得的科技成果转化资产处置收益为科研事业收入，", .duty, none, "纳入", "部门预算管理和单位统一会计核算"⟩
theorem rule_71bf86719977_43 (e : Evidence) :
    review check_71bf86719977_43 e = .fulfilled ∨ review check_71bf86719977_43 e = .exercised ∨
      review check_71bf86719977_43 e = .prohibited ↔ occurred check_71bf86719977_43 e :=
  event_iff check_71bf86719977_43 e
example : tests check_71bf86719977_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第十四条（节选）　招聘辅警应当遵循公开平等、竞争择优的原则，
正向行为及其限定核对
-/
def check_b4cb86695b0f_14 : Rule :=
  ⟨"招聘辅警", .duty, none, "遵循", "公开平等、竞争择优的原则"⟩
theorem rule_b4cb86695b0f_14 (e : Evidence) :
    review check_b4cb86695b0f_14 e = .fulfilled ∨ review check_b4cb86695b0f_14 e = .exercised ∨
      review check_b4cb86695b0f_14 e = .prohibited ↔ occurred check_b4cb86695b0f_14 e :=
  event_iff check_b4cb86695b0f_14 e
example : tests check_b4cb86695b0f_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第十七条（节选）　任何单位和个人不得擅自迁移改造配套工程设施或者新增分水口门，
禁止行为明示修饰语核对
-/
def check_2d3df403292f_17 : Rule :=
  ⟨"任何单位和个人", .ban, (some "擅自"), "迁移", "改造配套工程设施或者新增分水口门"⟩
theorem rule_2d3df403292f_17 (e : Evidence) :
    review check_2d3df403292f_17 e = .fulfilled ∨ review check_2d3df403292f_17 e = .exercised ∨
      review check_2d3df403292f_17 e = .prohibited ↔ occurred check_2d3df403292f_17 e :=
  event_iff check_2d3df403292f_17 e
example : tests check_2d3df403292f_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第三十八条（节选）　建设穿越、跨越、邻接配套工程的桥梁、公路、铁路、石油天然气管道、雨污水管道等工程设施，施工单位应当设置警示标志，
正向行为及其限定核对
-/
def check_2d3df403292f_38 : Rule :=
  ⟨"建设穿越、跨越、邻接配套工程的桥梁、公路、铁路、石油天然气管道、雨污水管道等工程设施，施工单位", .duty, none, "设置", "警示标志"⟩
theorem rule_2d3df403292f_38 (e : Evidence) :
    review check_2d3df403292f_38 e = .fulfilled ∨ review check_2d3df403292f_38 e = .exercised ∨
      review check_2d3df403292f_38 e = .prohibited ↔ occurred check_2d3df403292f_38 e :=
  event_iff check_2d3df403292f_38 e
example : tests check_2d3df403292f_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第九条（节选）　经营者不得擅自使用他人的企业名称或者姓名以及代表其名称或者姓名的文字、图形、代号，
禁止行为明示修饰语核对
-/
def check_6cd6b81ec9d7_9 : Rule :=
  ⟨"经营者", .ban, (some "擅自"), "使用", "他人的企业名称或者姓名以及代表其名称或者姓名的文字、图形、代号"⟩
theorem rule_6cd6b81ec9d7_9 (e : Evidence) :
    review check_6cd6b81ec9d7_9 e = .fulfilled ∨ review check_6cd6b81ec9d7_9 e = .exercised ∨
      review check_6cd6b81ec9d7_9 e = .prohibited ↔ occurred check_6cd6b81ec9d7_9 e :=
  event_iff check_6cd6b81ec9d7_9 e
example : tests check_6cd6b81ec9d7_9 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第十三条（节选）　实施现场检查，可以采取现场监测、采集样品、查阅或者复制与固体废物污染环境防治相关的资料等措施；
可选行为及其限定核对
-/
def check_9283ed4b6456_13 : Rule :=
  ⟨"实施现场检查，", .option, none, "采取", "现场监测、采集样品、查阅或者复制与固体废物污染环境防治相关的资料等措施"⟩
theorem rule_9283ed4b6456_13 (e : Evidence) :
    review check_9283ed4b6456_13 e = .fulfilled ∨ review check_9283ed4b6456_13 e = .exercised ∨
      review check_9283ed4b6456_13 e = .prohibited ↔ occurred check_9283ed4b6456_13 e :=
  event_iff check_9283ed4b6456_13 e
example : tests check_9283ed4b6456_13 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第十条（节选）　下级国土空间规划应当服从上级国土空间规划，
正向行为及其限定核对
-/
def check_ee9f3207d4c1_10 : Rule :=
  ⟨"下级国土空间规划", .duty, none, "服从", "上级国土空间规划"⟩
theorem rule_ee9f3207d4c1_10 (e : Evidence) :
    review check_ee9f3207d4c1_10 e = .fulfilled ∨ review check_ee9f3207d4c1_10 e = .exercised ∨
      review check_ee9f3207d4c1_10 e = .prohibited ↔ occurred check_ee9f3207d4c1_10 e :=
  event_iff check_ee9f3207d4c1_10 e
example : tests check_ee9f3207d4c1_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第二十二条（节选）　省人民政府提出的法规案在提请审议前，对地方性法规草案中存在的重大分歧问题，应当做好协调工作。
正向行为及其限定核对
-/
def check_acb76ce5812d_22 : Rule :=
  ⟨"省人民政府提出的法规案在提请审议前，对地方性法规草案中存在的重大分歧问题，", .duty, none, "做好", "协调工作"⟩
theorem rule_acb76ce5812d_22 (e : Evidence) :
    review check_acb76ce5812d_22 e = .fulfilled ∨ review check_acb76ce5812d_22 e = .exercised ∨
      review check_acb76ce5812d_22 e = .prohibited ↔ occurred check_acb76ce5812d_22 e :=
  event_iff check_acb76ce5812d_22 e
example : tests check_acb76ce5812d_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第八条（节选）　从事地方金融服务，应当依法取得相应的经营资格，
正向行为及其限定核对
-/
def check_62e00ae2e86d_8 : Rule :=
  ⟨"从事地方金融服务，", .duty, (some "依法"), "取得", "相应的经营资格"⟩
theorem rule_62e00ae2e86d_8 (e : Evidence) :
    review check_62e00ae2e86d_8 e = .fulfilled ∨ review check_62e00ae2e86d_8 e = .exercised ∨
      review check_62e00ae2e86d_8 e = .prohibited ↔ occurred check_62e00ae2e86d_8 e :=
  event_iff check_62e00ae2e86d_8 e
example : tests check_62e00ae2e86d_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第十四条（节选）　从事地方铁路建设工程勘察、设计、施工和工程监理、咨询等活动的单位，应当依法取得相应专业资质，
正向行为及其限定核对
-/
def check_7f664a7cd69b_14 : Rule :=
  ⟨"从事地方铁路建设工程勘察、设计、施工和工程监理、咨询等活动的单位，", .duty, (some "依法"), "取得", "相应专业资质"⟩
theorem rule_7f664a7cd69b_14 (e : Evidence) :
    review check_7f664a7cd69b_14 e = .fulfilled ∨ review check_7f664a7cd69b_14 e = .exercised ∨
      review check_7f664a7cd69b_14 e = .prohibited ↔ occurred check_7f664a7cd69b_14 e :=
  event_iff check_7f664a7cd69b_14 e
example : tests check_7f664a7cd69b_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第十三条（节选）　勘查矿产资源必须依法取得探矿权。
正向行为及其限定核对
-/
def check_edd9a7f1d50c_13 : Rule :=
  ⟨"勘查矿产资源", .duty, (some "依法"), "取得", "探矿权"⟩
theorem rule_edd9a7f1d50c_13 (e : Evidence) :
    review check_edd9a7f1d50c_13 e = .fulfilled ∨ review check_edd9a7f1d50c_13 e = .exercised ∨
      review check_edd9a7f1d50c_13 e = .prohibited ↔ occurred check_edd9a7f1d50c_13 e :=
  event_iff check_edd9a7f1d50c_13 e
example : tests check_edd9a7f1d50c_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第五条（节选）　特定地区的规划应当纳入城镇体系规划、城市总体规划。
正向行为及其限定核对
-/
def check_0713ee63705a_5 : Rule :=
  ⟨"特定地区的规划", .duty, none, "纳入", "城镇体系规划、城市总体规划"⟩
theorem rule_0713ee63705a_5 (e : Evidence) :
    review check_0713ee63705a_5 e = .fulfilled ∨ review check_0713ee63705a_5 e = .exercised ∨
      review check_0713ee63705a_5 e = .prohibited ↔ occurred check_0713ee63705a_5 e :=
  event_iff check_0713ee63705a_5 e
example : tests check_0713ee63705a_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第六条（节选）　单独编制的各类专项规划应当分别纳入城镇体系规划、城市总体规划、镇总体规划。
正向行为及其限定核对
-/
def check_0713ee63705a_6 : Rule :=
  ⟨"单独编制的各类专项规划", .duty, (some "分别"), "纳入", "城镇体系规划、城市总体规划、镇总体规划"⟩
theorem rule_0713ee63705a_6 (e : Evidence) :
    review check_0713ee63705a_6 e = .fulfilled ∨ review check_0713ee63705a_6 e = .exercised ∨
      review check_0713ee63705a_6 e = .prohibited ↔ occurred check_0713ee63705a_6 e :=
  event_iff check_0713ee63705a_6 e
example : tests check_0713ee63705a_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第十二条（节选）　城市建筑物、构筑物和其他设施，应当符合国家或者本省规定的城市容貌标准，
正向行为及其限定核对
-/
def check_204ded70c591_12 : Rule :=
  ⟨"城市建筑物、构筑物和其他设施，", .duty, none, "符合", "国家或者本省规定的城市容貌标准"⟩
theorem rule_204ded70c591_12 (e : Evidence) :
    review check_204ded70c591_12 e = .fulfilled ∨ review check_204ded70c591_12 e = .exercised ∨
      review check_204ded70c591_12 e = .prohibited ↔ occurred check_204ded70c591_12 e :=
  event_iff check_204ded70c591_12 e
example : tests check_204ded70c591_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第二十五条（节选）　在城市内行驶的交通运输工具，应当保持外型完好、整洁。
正向行为及其限定核对
-/
def check_204ded70c591_25 : Rule :=
  ⟨"在城市内行驶的交通运输工具，", .duty, none, "保持", "外型完好、整洁"⟩
theorem rule_204ded70c591_25 (e : Evidence) :
    review check_204ded70c591_25 e = .fulfilled ∨ review check_204ded70c591_25 e = .exercised ∨
      review check_204ded70c591_25 e = .prohibited ↔ occurred check_204ded70c591_25 e :=
  event_iff check_204ded70c591_25 e
example : tests check_204ded70c591_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第三十八条（节选）　矿产资源开采、加工企业应当采用减尘工艺、技术和设备，
正向行为及其限定核对
-/
def check_72943cdb3206_38 : Rule :=
  ⟨"矿产资源开采、加工企业", .duty, none, "采用", "减尘工艺、技术和设备"⟩
theorem rule_72943cdb3206_38 (e : Evidence) :
    review check_72943cdb3206_38 e = .fulfilled ∨ review check_72943cdb3206_38 e = .exercised ∨
      review check_72943cdb3206_38 e = .prohibited ↔ occurred check_72943cdb3206_38 e :=
  event_iff check_72943cdb3206_38 e
example : tests check_72943cdb3206_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第二十五条（节选）　在同一顺序的法定继承人中，不得歧视妇女。
禁止行为与对象同案核对
-/
def check_efb3addc320f_25 : Rule :=
  ⟨"在同一顺序的法定继承人中，", .ban, none, "歧视", "妇女"⟩
theorem rule_efb3addc320f_25 (e : Evidence) :
    review check_efb3addc320f_25 e = .fulfilled ∨ review check_efb3addc320f_25 e = .exercised ∨
      review check_efb3addc320f_25 e = .prohibited ↔ occurred check_efb3addc320f_25 e :=
  event_iff check_efb3addc320f_25 e
example : tests check_efb3addc320f_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第三十二条（节选）　国家机关、社会团体、企业事业单位和其他组织，应当依法保障妇女的人身自由和人格尊严等人身权利不受侵犯，
正向行为及其限定核对
-/
def check_efb3addc320f_32 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织，", .duty, (some "依法"), "保障", "妇女的人身自由和人格尊严等人身权利不受侵犯"⟩
theorem rule_efb3addc320f_32 (e : Evidence) :
    review check_efb3addc320f_32 e = .fulfilled ∨ review check_efb3addc320f_32 e = .exercised ∨
      review check_efb3addc320f_32 e = .prohibited ↔ occurred check_efb3addc320f_32 e :=
  event_iff check_efb3addc320f_32 e
example : tests check_efb3addc320f_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第六条（节选）　其他组织或者个人在对外经济、文化等合作、交流活动中不得接受附加的宗教条件。
禁止行为与对象同案核对
-/
def check_111af4b3a8ea_6 : Rule :=
  ⟨"其他组织或者个人在对外经济、文化等合作、交流活动中", .ban, none, "接受", "附加的宗教条件"⟩
theorem rule_111af4b3a8ea_6 (e : Evidence) :
    review check_111af4b3a8ea_6 e = .fulfilled ∨ review check_111af4b3a8ea_6 e = .exercised ∨
      review check_111af4b3a8ea_6 e = .prohibited ↔ occurred check_111af4b3a8ea_6 e :=
  event_iff check_111af4b3a8ea_6 e
example : tests check_111af4b3a8ea_6 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第三条（节选）　义务教育必须贯彻国家的教育方针，
正向行为及其限定核对
-/
def check_f9114d1f9da8_3 : Rule :=
  ⟨"义务教育", .duty, none, "贯彻", "国家的教育方针"⟩
theorem rule_f9114d1f9da8_3 (e : Evidence) :
    review check_f9114d1f9da8_3 e = .fulfilled ∨ review check_f9114d1f9da8_3 e = .exercised ∨
      review check_f9114d1f9da8_3 e = .prohibited ↔ occurred check_f9114d1f9da8_3 e :=
  event_iff check_f9114d1f9da8_3 e
example : tests check_f9114d1f9da8_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第二十五条（节选）　学校不得采取考试、测试、面试等形式招收学生，
禁止行为与对象同案核对
-/
def check_f9114d1f9da8_25 : Rule :=
  ⟨"学校", .ban, none, "采取", "考试、测试、面试等形式招收学生"⟩
theorem rule_f9114d1f9da8_25 (e : Evidence) :
    review check_f9114d1f9da8_25 e = .fulfilled ∨ review check_f9114d1f9da8_25 e = .exercised ∨
      review check_f9114d1f9da8_25 e = .prohibited ↔ occurred check_f9114d1f9da8_25 e :=
  event_iff check_f9114d1f9da8_25 e
example : tests check_f9114d1f9da8_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第十条（节选）　企业主要负责人的近亲属不得作为本企业基层工会委员会成员人选。
禁止行为与对象同案核对
-/
def check_a3679e52960b_10 : Rule :=
  ⟨"企业主要负责人的近亲属", .ban, none, "作为", "本企业基层工会委员会成员人选"⟩
theorem rule_a3679e52960b_10 (e : Evidence) :
    review check_a3679e52960b_10 e = .fulfilled ∨ review check_a3679e52960b_10 e = .exercised ∨
      review check_a3679e52960b_10 e = .prohibited ↔ occurred check_a3679e52960b_10 e :=
  event_iff check_a3679e52960b_10 e
example : tests check_a3679e52960b_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第五条（节选）　归国华侨联合会和归侨、侨眷依法成立的其他社会团体及其所从事的合法社会活动，各级人民政府和有关部门应当给予支持、保护；
正向行为及其限定核对
-/
def check_5f2a07c0d2c5_5 : Rule :=
  ⟨"归国华侨联合会和归侨、侨眷依法成立的其他社会团体及其所从事的合法社会活动，各级人民政府和有关部门", .duty, none, "给予", "支持、保护"⟩
theorem rule_5f2a07c0d2c5_5 (e : Evidence) :
    review check_5f2a07c0d2c5_5 e = .fulfilled ∨ review check_5f2a07c0d2c5_5 e = .exercised ∨
      review check_5f2a07c0d2c5_5 e = .prohibited ↔ occurred check_5f2a07c0d2c5_5 e :=
  event_iff check_5f2a07c0d2c5_5 e
example : tests check_5f2a07c0d2c5_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第三条（节选）　教师应当具有良好的职业道德和业务素质，
正向行为及其限定核对
-/
def check_63b1c111e238_3 : Rule :=
  ⟨"教师", .duty, none, "具有", "良好的职业道德和业务素质"⟩
theorem rule_63b1c111e238_3 (e : Evidence) :
    review check_63b1c111e238_3 e = .fulfilled ∨ review check_63b1c111e238_3 e = .exercised ∨
      review check_63b1c111e238_3 e = .prohibited ↔ occurred check_63b1c111e238_3 e :=
  event_iff check_63b1c111e238_3 e
example : tests check_63b1c111e238_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第三条（节选）　国家、社会、学校和家庭，应当保障未成年人的合法权益，
正向行为及其限定核对
-/
def check_49adac10ca29_3 : Rule :=
  ⟨"国家、社会、学校和家庭，", .duty, none, "保障", "未成年人的合法权益"⟩
theorem rule_49adac10ca29_3 (e : Evidence) :
    review check_49adac10ca29_3 e = .fulfilled ∨ review check_49adac10ca29_3 e = .exercised ∨
      review check_49adac10ca29_3 e = .prohibited ↔ occurred check_49adac10ca29_3 e :=
  event_iff check_49adac10ca29_3 e
example : tests check_49adac10ca29_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第十二条（节选）　各级人民政府和有关部门对在经济发展和社会建设中做出突出贡献的残疾人，对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出显著成绩的单位和个人，应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_cfdf99c13294_12 : Rule :=
  ⟨"各级人民政府和有关部门对在经济发展和社会建设中做出突出贡献的残疾人，对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出显著成绩的单位和个人，", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_cfdf99c13294_12 (e : Evidence) :
    review check_cfdf99c13294_12 e = .fulfilled ∨ review check_cfdf99c13294_12 e = .exercised ∨
      review check_cfdf99c13294_12 e = .prohibited ↔ occurred check_cfdf99c13294_12 e :=
  event_iff check_cfdf99c13294_12 e
example : tests check_cfdf99c13294_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
原文节选
第二条（节选）　自治县的自治机关应当保证宪法、法律、法规和民族政策在本地的贯彻执行，
正向行为及其限定核对
-/
def check_5756c71ddf44_2 : Rule :=
  ⟨"自治县的自治机关", .duty, none, "保证", "宪法、法律、法规和民族政策在本地的贯彻执行"⟩
theorem rule_5756c71ddf44_2 (e : Evidence) :
    review check_5756c71ddf44_2 e = .fulfilled ∨ review check_5756c71ddf44_2 e = .exercised ∨
      review check_5756c71ddf44_2 e = .prohibited ↔ occurred check_5756c71ddf44_2 e :=
  event_iff check_5756c71ddf44_2 e
example : tests check_5756c71ddf44_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第二十二条（节选）　发生矿山事故，应当保护事故现场，
正向行为及其限定核对
-/
def check_c27ae4528192_22 : Rule :=
  ⟨"发生矿山事故，", .duty, none, "保护", "事故现场"⟩
theorem rule_c27ae4528192_22 (e : Evidence) :
    review check_c27ae4528192_22 e = .fulfilled ∨ review check_c27ae4528192_22 e = .exercised ∨
      review check_c27ae4528192_22 e = .prohibited ↔ occurred check_c27ae4528192_22 e :=
  event_iff check_c27ae4528192_22 e
example : tests check_c27ae4528192_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第三十六条（节选）　货运机动车载运易遗洒、飘散的载运物，应当使用封闭货厢或者采用其他方式封盖严密。
正向行为及其限定核对
-/
def check_50416c5d08e1_36 : Rule :=
  ⟨"货运机动车载运易遗洒、飘散的载运物，", .duty, none, "使用", "封闭货厢或者采用其他方式封盖严密"⟩
theorem rule_50416c5d08e1_36 (e : Evidence) :
    review check_50416c5d08e1_36 e = .fulfilled ∨ review check_50416c5d08e1_36 e = .exercised ∨
      review check_50416c5d08e1_36 e = .prohibited ↔ occurred check_50416c5d08e1_36 e :=
  event_iff check_50416c5d08e1_36 e
example : tests check_50416c5d08e1_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第五条（节选）　防洪排水工程设施建设，应当纳入国民经济和社会发展规划，
正向行为及其限定核对
-/
def check_b1dc87ef592f_5 : Rule :=
  ⟨"防洪排水工程设施建设，", .duty, none, "纳入", "国民经济和社会发展规划"⟩
theorem rule_b1dc87ef592f_5 (e : Evidence) :
    review check_b1dc87ef592f_5 e = .fulfilled ∨ review check_b1dc87ef592f_5 e = .exercised ∨
      review check_b1dc87ef592f_5 e = .prohibited ↔ occurred check_b1dc87ef592f_5 e :=
  event_iff check_b1dc87ef592f_5 e
example : tests check_b1dc87ef592f_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第二十九条（节选）　采用承包、租赁、股份制及股份合作制等方式经营的与防洪有关的水利工程，其经营者必须保证工程设施的安全运行和防洪、排水等原设计功能，
正向行为及其限定核对
-/
def check_b1dc87ef592f_29 : Rule :=
  ⟨"采用承包、租赁、股份制及股份合作制等方式经营的与防洪有关的水利工程，其经营者", .duty, none, "保证", "工程设施的安全运行和防洪、排水等原设计功能"⟩
theorem rule_b1dc87ef592f_29 (e : Evidence) :
    review check_b1dc87ef592f_29 e = .fulfilled ∨ review check_b1dc87ef592f_29 e = .exercised ∨
      review check_b1dc87ef592f_29 e = .prohibited ↔ occurred check_b1dc87ef592f_29 e :=
  event_iff check_b1dc87ef592f_29 e
example : tests check_b1dc87ef592f_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164e9b3f91d099e
原文节选
第五条（节选）　宣誓仪式根据实际情况，可以采取单独宣誓或者集体宣誓形式。
可选行为及其限定核对
-/
def check_c8db9eda92ee_5 : Rule :=
  ⟨"宣誓仪式根据实际情况，", .option, none, "采取", "单独宣誓或者集体宣誓形式"⟩
theorem rule_c8db9eda92ee_5 (e : Evidence) :
    review check_c8db9eda92ee_5 e = .fulfilled ∨ review check_c8db9eda92ee_5 e = .exercised ∨
      review check_c8db9eda92ee_5 e = .prohibited ↔ occurred check_c8db9eda92ee_5 e :=
  event_iff check_c8db9eda92ee_5 e
example : tests check_c8db9eda92ee_5 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《河北省封山育林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
原文节选
第十九条（节选）　实行半封的林地，在林木主要生长季节，禁止从事本条例第十八条所列活动；
禁止行为与对象同案核对
-/
def check_d9a14071480b_19 : Rule :=
  ⟨"实行半封的林地，在林木主要生长季节，", .ban, none, "从事", "本条例第十八条所列活动"⟩
theorem rule_d9a14071480b_19 (e : Evidence) :
    review check_d9a14071480b_19 e = .fulfilled ∨ review check_d9a14071480b_19 e = .exercised ∨
      review check_d9a14071480b_19 e = .prohibited ↔ occurred check_d9a14071480b_19 e :=
  event_iff check_d9a14071480b_19 e
example : tests check_d9a14071480b_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第四十一条（节选）　建设单位应当委托具有相应资质的工程质量检测单位对建筑工程的室内环境实施检测。
正向行为及其限定核对
-/
def check_71241f330ea1_41 : Rule :=
  ⟨"建设单位", .duty, none, "委托", "具有相应资质的工程质量检测单位对建筑工程的室内环境实施检测"⟩
theorem rule_71241f330ea1_41 (e : Evidence) :
    review check_71241f330ea1_41 e = .fulfilled ∨ review check_71241f330ea1_41 e = .exercised ∨
      review check_71241f330ea1_41 e = .prohibited ↔ occurred check_71241f330ea1_41 e :=
  event_iff check_71241f330ea1_41 e
example : tests check_71241f330ea1_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第三十一条（节选）　开展志愿服务活动，应当使用统一的标识。
正向行为及其限定核对
-/
def check_7e0768fe959d_31 : Rule :=
  ⟨"开展志愿服务活动，", .duty, none, "使用", "统一的标识"⟩
theorem rule_7e0768fe959d_31 (e : Evidence) :
    review check_7e0768fe959d_31 e = .fulfilled ∨ review check_7e0768fe959d_31 e = .exercised ∨
      review check_7e0768fe959d_31 e = .prohibited ↔ occurred check_7e0768fe959d_31 e :=
  event_iff check_7e0768fe959d_31 e
example : tests check_7e0768fe959d_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第三十七条（节选）　任何国家机关、社会团体和个人不得强制少数民族公民信仰宗教或者不信仰宗教。
禁止行为与对象同案核对
-/
def check_3a2385d78f22_37 : Rule :=
  ⟨"任何国家机关、社会团体和个人", .ban, none, "强制", "少数民族公民信仰宗教或者不信仰宗教"⟩
theorem rule_3a2385d78f22_37 (e : Evidence) :
    review check_3a2385d78f22_37 e = .fulfilled ∨ review check_3a2385d78f22_37 e = .exercised ∨
      review check_3a2385d78f22_37 e = .prohibited ↔ occurred check_3a2385d78f22_37 e :=
  event_iff check_3a2385d78f22_37 e
example : tests check_3a2385d78f22_37 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第三十九条（节选）　报纸、广播、电视、网络等媒体应当宣传文明行为促进工作，
正向行为及其限定核对
-/
def check_011995cd4a72_39 : Rule :=
  ⟨"报纸、广播、电视、网络等媒体", .duty, none, "宣传", "文明行为促进工作"⟩
theorem rule_011995cd4a72_39 (e : Evidence) :
    review check_011995cd4a72_39 e = .fulfilled ∨ review check_011995cd4a72_39 e = .exercised ∨
      review check_011995cd4a72_39 e = .prohibited ↔ occurred check_011995cd4a72_39 e :=
  event_iff check_011995cd4a72_39 e
example : tests check_011995cd4a72_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第二十五条（节选）　发表新闻应当使用国家规范的语言文字。
正向行为及其限定核对
-/
def check_8a75f6250797_25 : Rule :=
  ⟨"发表新闻", .duty, none, "使用", "国家规范的语言文字"⟩
theorem rule_8a75f6250797_25 (e : Evidence) :
    review check_8a75f6250797_25 e = .fulfilled ∨ review check_8a75f6250797_25 e = .exercised ∨
      review check_8a75f6250797_25 e = .prohibited ↔ occurred check_8a75f6250797_25 e :=
  event_iff check_8a75f6250797_25 e
example : tests check_8a75f6250797_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第二十四条（节选）　施工单位和个体工匠必须保证施工质量，
正向行为及其限定核对
-/
def check_b963c3a0416f_24 : Rule :=
  ⟨"施工单位和个体工匠", .duty, none, "保证", "施工质量"⟩
theorem rule_b963c3a0416f_24 (e : Evidence) :
    review check_b963c3a0416f_24 e = .fulfilled ∨ review check_b963c3a0416f_24 e = .exercised ∨
      review check_b963c3a0416f_24 e = .prohibited ↔ occurred check_b963c3a0416f_24 e :=
  event_iff check_b963c3a0416f_24 e
example : tests check_b963c3a0416f_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第十七条（节选）　村集体经济组织或者村民委员会支出现金，应当取得真实、合法的原始凭证，
正向行为及其限定核对
-/
def check_59bcded3f42a_17 : Rule :=
  ⟨"村集体经济组织或者村民委员会支出现金，", .duty, none, "取得", "真实、合法的原始凭证"⟩
theorem rule_59bcded3f42a_17 (e : Evidence) :
    review check_59bcded3f42a_17 e = .fulfilled ∨ review check_59bcded3f42a_17 e = .exercised ∨
      review check_59bcded3f42a_17 e = .prohibited ↔ occurred check_59bcded3f42a_17 e :=
  event_iff check_59bcded3f42a_17 e
example : tests check_59bcded3f42a_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第十八条（节选）　村集体经济组织或者村民委员会应当加强对存入银行款项的帐目管理。
正向行为及其限定核对
-/
def check_59bcded3f42a_18 : Rule :=
  ⟨"村集体经济组织或者村民委员会", .duty, none, "加强", "对存入银行款项的帐目管理"⟩
theorem rule_59bcded3f42a_18 (e : Evidence) :
    review check_59bcded3f42a_18 e = .fulfilled ∨ review check_59bcded3f42a_18 e = .exercised ∨
      review check_59bcded3f42a_18 e = .prohibited ↔ occurred check_59bcded3f42a_18 e :=
  event_iff check_59bcded3f42a_18 e
example : tests check_59bcded3f42a_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第十一条（节选）　各级人民政府及有关部门应当依法保障民营经济组织平等获取使用生产要素和公共服务资源，
正向行为及其限定核对
-/
def check_f6a8a87281b7_11 : Rule :=
  ⟨"各级人民政府及有关部门", .duty, (some "依法"), "保障", "民营经济组织平等获取使用生产要素和公共服务资源"⟩
theorem rule_f6a8a87281b7_11 (e : Evidence) :
    review check_f6a8a87281b7_11 e = .fulfilled ∨ review check_f6a8a87281b7_11 e = .exercised ∨
      review check_f6a8a87281b7_11 e = .prohibited ↔ occurred check_f6a8a87281b7_11 e :=
  event_iff check_f6a8a87281b7_11 e
example : tests check_f6a8a87281b7_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第五十五条（节选）　生态保护补偿可以采取资金补偿、对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等多种方式。
可选行为及其限定核对
-/
def check_6f3c9167d9fc_55 : Rule :=
  ⟨"生态保护补偿", .option, none, "采取", "资金补偿、对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等多种方式"⟩
theorem rule_6f3c9167d9fc_55 (e : Evidence) :
    review check_6f3c9167d9fc_55 e = .fulfilled ∨ review check_6f3c9167d9fc_55 e = .exercised ∨
      review check_6f3c9167d9fc_55 e = .prohibited ↔ occurred check_6f3c9167d9fc_55 e :=
  event_iff check_6f3c9167d9fc_55 e
example : tests check_6f3c9167d9fc_55 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第五条（节选）　从事测绘活动应当使用国家规定的测绘基准和测绘系统，
正向行为及其限定核对
-/
def check_cd176c1254da_5 : Rule :=
  ⟨"从事测绘活动", .duty, none, "使用", "国家规定的测绘基准和测绘系统"⟩
theorem rule_cd176c1254da_5 (e : Evidence) :
    review check_cd176c1254da_5 e = .fulfilled ∨ review check_cd176c1254da_5 e = .exercised ∨
      review check_cd176c1254da_5 e = .prohibited ↔ occurred check_cd176c1254da_5 e :=
  event_iff check_cd176c1254da_5 e
example : tests check_cd176c1254da_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第四条（节选）　单位和个人使用海域，应当依法取得海域使用权。
正向行为及其限定核对
-/
def check_67c069c82dd8_4 : Rule :=
  ⟨"单位和个人使用海域，", .duty, (some "依法"), "取得", "海域使用权"⟩
theorem rule_67c069c82dd8_4 (e : Evidence) :
    review check_67c069c82dd8_4 e = .fulfilled ∨ review check_67c069c82dd8_4 e = .exercised ∨
      review check_67c069c82dd8_4 e = .prohibited ↔ occurred check_67c069c82dd8_4 e :=
  event_iff check_67c069c82dd8_4 e
example : tests check_67c069c82dd8_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第五条（节选）　价格主管部门开展价格认定不得收取任何费用。
禁止行为与对象同案核对
-/
def check_a2ba1dbb9968_5 : Rule :=
  ⟨"价格主管部门开展价格认定", .ban, none, "收取", "任何费用"⟩
theorem rule_a2ba1dbb9968_5 (e : Evidence) :
    review check_a2ba1dbb9968_5 e = .fulfilled ∨ review check_a2ba1dbb9968_5 e = .exercised ∨
      review check_a2ba1dbb9968_5 e = .prohibited ↔ occurred check_a2ba1dbb9968_5 e :=
  event_iff check_a2ba1dbb9968_5 e
example : tests check_a2ba1dbb9968_5 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第十一条（节选）　生产经营清真食品的单位和个人，不得生产经营有清真饮食习惯少数民族禁食的食品，
禁止行为与对象同案核对
-/
def check_68f1d18be020_11 : Rule :=
  ⟨"生产经营清真食品的单位和个人，", .ban, none, "生产", "经营有清真饮食习惯少数民族禁食的食品"⟩
theorem rule_68f1d18be020_11 (e : Evidence) :
    review check_68f1d18be020_11 e = .fulfilled ∨ review check_68f1d18be020_11 e = .exercised ∨
      review check_68f1d18be020_11 e = .prohibited ↔ occurred check_68f1d18be020_11 e :=
  event_iff check_68f1d18be020_11 e
example : tests check_68f1d18be020_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第十二条（节选）　制造、改造、维修渔业船舶的单位和个人应当具备国家规定的设施设备和技术条件，
正向行为及其限定核对
-/
def check_aadfa7586b43_12 : Rule :=
  ⟨"制造、改造、维修渔业船舶的单位和个人", .duty, none, "具备", "国家规定的设施设备和技术条件"⟩
theorem rule_aadfa7586b43_12 (e : Evidence) :
    review check_aadfa7586b43_12 e = .fulfilled ∨ review check_aadfa7586b43_12 e = .exercised ∨
      review check_aadfa7586b43_12 e = .prohibited ↔ occurred check_aadfa7586b43_12 e :=
  event_iff check_aadfa7586b43_12 e
example : tests check_aadfa7586b43_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第三十六条（节选）　船舶应当使用符合船舶大气污染物排放控制区要求的燃油，
正向行为及其限定核对
-/
def check_abfd3a490c9c_36 : Rule :=
  ⟨"船舶", .duty, none, "使用", "符合船舶大气污染物排放控制区要求的燃油"⟩
theorem rule_abfd3a490c9c_36 (e : Evidence) :
    review check_abfd3a490c9c_36 e = .fulfilled ∨ review check_abfd3a490c9c_36 e = .exercised ∨
      review check_abfd3a490c9c_36 e = .prohibited ↔ occurred check_abfd3a490c9c_36 e :=
  event_iff check_abfd3a490c9c_36 e
example : tests check_abfd3a490c9c_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第五十条（节选）　湿地的保护、修复和管理情况，应当纳入本省领导干部自然资源资产离任审计。
正向行为及其限定核对
-/
def check_a1e3bca57542_50 : Rule :=
  ⟨"湿地的保护、修复和管理情况，", .duty, none, "纳入", "本省领导干部自然资源资产离任审计"⟩
theorem rule_a1e3bca57542_50 (e : Evidence) :
    review check_a1e3bca57542_50 e = .fulfilled ∨ review check_a1e3bca57542_50 e = .exercised ∨
      review check_a1e3bca57542_50 e = .prohibited ↔ occurred check_a1e3bca57542_50 e :=
  event_iff check_a1e3bca57542_50 e
example : tests check_a1e3bca57542_50 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第三十三条（节选）　从事瓶装燃气经营的，应当加强对送气人员的管理，
正向行为及其限定核对
-/
def check_b321c6bf1871_33 : Rule :=
  ⟨"从事瓶装燃气经营的，", .duty, none, "加强", "对送气人员的管理"⟩
theorem rule_b321c6bf1871_33 (e : Evidence) :
    review check_b321c6bf1871_33 e = .fulfilled ∨ review check_b321c6bf1871_33 e = .exercised ∨
      review check_b321c6bf1871_33 e = .prohibited ↔ occurred check_b321c6bf1871_33 e :=
  event_iff check_b321c6bf1871_33 e
example : tests check_b321c6bf1871_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第三十条（节选）　畜禽定点屠宰厂（点）对未及时出厂（点）的畜禽产品，应当采取冷冻或者冷藏等必要措施予以储存。
正向行为及其限定核对
-/
def check_66b50374a6d6_30 : Rule :=
  ⟨"畜禽定点屠宰厂（点）对未及时出厂（点）的畜禽产品，", .duty, none, "采取", "冷冻或者冷藏等必要措施予以储存"⟩
theorem rule_66b50374a6d6_30 (e : Evidence) :
    review check_66b50374a6d6_30 e = .fulfilled ∨ review check_66b50374a6d6_30 e = .exercised ∨
      review check_66b50374a6d6_30 e = .prohibited ↔ occurred check_66b50374a6d6_30 e :=
  event_iff check_66b50374a6d6_30 e
example : tests check_66b50374a6d6_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第三十四条（节选）　矿产品加工企业的加工工艺和技术指标应当符合国家规定。
正向行为及其限定核对
-/
def check_b5e7776a47e1_34 : Rule :=
  ⟨"矿产品加工企业的加工工艺和技术指标", .duty, none, "符合", "国家规定"⟩
theorem rule_b5e7776a47e1_34 (e : Evidence) :
    review check_b5e7776a47e1_34 e = .fulfilled ∨ review check_b5e7776a47e1_34 e = .exercised ∨
      review check_b5e7776a47e1_34 e = .prohibited ↔ occurred check_b5e7776a47e1_34 e :=
  event_iff check_b5e7776a47e1_34 e
example : tests check_b5e7776a47e1_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第三条（节选）　国家机关、社会团体、企业事业单位以及其他组织和个人，应当依法履行禁毒职责或者义务。
正向行为及其限定核对
-/
def check_4797477adf6c_3 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位以及其他组织和个人，", .duty, (some "依法"), "履行", "禁毒职责或者义务"⟩
theorem rule_4797477adf6c_3 (e : Evidence) :
    review check_4797477adf6c_3 e = .fulfilled ∨ review check_4797477adf6c_3 e = .exercised ∨
      review check_4797477adf6c_3 e = .prohibited ↔ occurred check_4797477adf6c_3 e :=
  event_iff check_4797477adf6c_3 e
example : tests check_4797477adf6c_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第三十三条（节选）　对高层次创新团队、基础研究和应用基础研究、共性关键技术研发、公益性科技项目和平台建设，应当给予周期性稳定支持；
正向行为及其限定核对
-/
def check_cbd3cffa2f55_33 : Rule :=
  ⟨"对高层次创新团队、基础研究和应用基础研究、共性关键技术研发、公益性科技项目和平台建设，", .duty, none, "给予", "周期性稳定支持"⟩
theorem rule_cbd3cffa2f55_33 (e : Evidence) :
    review check_cbd3cffa2f55_33 e = .fulfilled ∨ review check_cbd3cffa2f55_33 e = .exercised ∨
      review check_cbd3cffa2f55_33 e = .prohibited ↔ occurred check_cbd3cffa2f55_33 e :=
  event_iff check_cbd3cffa2f55_33 e
example : tests check_cbd3cffa2f55_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第二十七条（节选）　从事终身教育工作的专职教师应当取得相应的教师资格，
正向行为及其限定核对
-/
def check_1b439d67e303_27 : Rule :=
  ⟨"从事终身教育工作的专职教师", .duty, none, "取得", "相应的教师资格"⟩
theorem rule_1b439d67e303_27 (e : Evidence) :
    review check_1b439d67e303_27 e = .fulfilled ∨ review check_1b439d67e303_27 e = .exercised ∨
      review check_1b439d67e303_27 e = .prohibited ↔ occurred check_1b439d67e303_27 e :=
  event_iff check_1b439d67e303_27 e
example : tests check_1b439d67e303_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第十七条（节选）　子女或者其他亲属不得干涉老年人离婚、再婚以及婚后的生活，
禁止行为与对象同案核对
-/
def check_278e2a2c3dd0_17 : Rule :=
  ⟨"子女或者其他亲属", .ban, none, "干涉", "老年人离婚、再婚以及婚后的生活"⟩
theorem rule_278e2a2c3dd0_17 (e : Evidence) :
    review check_278e2a2c3dd0_17 e = .fulfilled ∨ review check_278e2a2c3dd0_17 e = .exercised ∨
      review check_278e2a2c3dd0_17 e = .prohibited ↔ occurred check_278e2a2c3dd0_17 e :=
  event_iff check_278e2a2c3dd0_17 e
example : tests check_278e2a2c3dd0_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第四十二条（节选）　物业服务企业应当做好社区公共用水场所节水器具的日常维护，
正向行为及其限定核对
-/
def check_353a25516855_42 : Rule :=
  ⟨"物业服务企业", .duty, none, "做好", "社区公共用水场所节水器具的日常维护"⟩
theorem rule_353a25516855_42 (e : Evidence) :
    review check_353a25516855_42 e = .fulfilled ∨ review check_353a25516855_42 e = .exercised ∨
      review check_353a25516855_42 e = .prohibited ↔ occurred check_353a25516855_42 e :=
  event_iff check_353a25516855_42 e
example : tests check_353a25516855_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第四十九条（节选）　市政管网未覆盖的城区，可以采用分散式、小型化的处理回用设施对住宅小区、学校、企事业单位的生活污水进行达标处理，
可选行为及其限定核对
-/
def check_353a25516855_49 : Rule :=
  ⟨"市政管网未覆盖的城区，", .option, none, "采用", "分散式、小型化的处理回用设施对住宅小区、学校、企事业单位的生活污水进行达标处理"⟩
theorem rule_353a25516855_49 (e : Evidence) :
    review check_353a25516855_49 e = .fulfilled ∨ review check_353a25516855_49 e = .exercised ∨
      review check_353a25516855_49 e = .prohibited ↔ occurred check_353a25516855_49 e :=
  event_iff check_353a25516855_49 e
example : tests check_353a25516855_49 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第九条（节选）　任何单位和个人都应当依法履行节能义务，
正向行为及其限定核对
-/
def check_4c37fd95da13_9 : Rule :=
  ⟨"任何单位和个人都", .duty, (some "依法"), "履行", "节能义务"⟩
theorem rule_4c37fd95da13_9 (e : Evidence) :
    review check_4c37fd95da13_9 e = .fulfilled ∨ review check_4c37fd95da13_9 e = .exercised ∨
      review check_4c37fd95da13_9 e = .prohibited ↔ occurred check_4c37fd95da13_9 e :=
  event_iff check_4c37fd95da13_9 e
example : tests check_4c37fd95da13_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第十九条（节选）　邮政企业委托其他单位或者个人代办邮政普遍服务业务，应当符合国家和省的有关规定，
正向行为及其限定核对
-/
def check_65ee4754b1f2_19 : Rule :=
  ⟨"邮政企业委托其他单位或者个人代办邮政普遍服务业务，", .duty, none, "符合", "国家和省的有关规定"⟩
theorem rule_65ee4754b1f2_19 (e : Evidence) :
    review check_65ee4754b1f2_19 e = .fulfilled ∨ review check_65ee4754b1f2_19 e = .exercised ∨
      review check_65ee4754b1f2_19 e = .prohibited ↔ occurred check_65ee4754b1f2_19 e :=
  event_iff check_65ee4754b1f2_19 e
example : tests check_65ee4754b1f2_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第七条（节选）　划定风景名胜区范围，应当保持自然景观和生态环境的完整，
正向行为及其限定核对
-/
def check_f177ee929501_7 : Rule :=
  ⟨"划定风景名胜区范围，", .duty, none, "保持", "自然景观和生态环境的完整"⟩
theorem rule_f177ee929501_7 (e : Evidence) :
    review check_f177ee929501_7 e = .fulfilled ∨ review check_f177ee929501_7 e = .exercised ∨
      review check_f177ee929501_7 e = .prohibited ↔ occurred check_f177ee929501_7 e :=
  event_iff check_f177ee929501_7 e
example : tests check_f177ee929501_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第二十九条（节选）　小餐饮不得经营生食类动物性水产品、自制冷加工糕点、以生鲜乳为原料的自制饮品，
禁止行为与对象同案核对
-/
def check_aa22771d1c87_29 : Rule :=
  ⟨"小餐饮", .ban, none, "经营", "生食类动物性水产品、自制冷加工糕点、以生鲜乳为原料的自制饮品"⟩
theorem rule_aa22771d1c87_29 (e : Evidence) :
    review check_aa22771d1c87_29 e = .fulfilled ∨ review check_aa22771d1c87_29 e = .exercised ∨
      review check_aa22771d1c87_29 e = .prohibited ↔ occurred check_aa22771d1c87_29 e :=
  event_iff check_aa22771d1c87_29 e
example : tests check_aa22771d1c87_29 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第二十七条（节选）　雄安新区应当发展绿色生态农业，
正向行为及其限定核对
-/
def check_c3cbbfd622d8_27 : Rule :=
  ⟨"雄安新区", .duty, none, "发展", "绿色生态农业"⟩
theorem rule_c3cbbfd622d8_27 (e : Evidence) :
    review check_c3cbbfd622d8_27 e = .fulfilled ∨ review check_c3cbbfd622d8_27 e = .exercised ∨
      review check_c3cbbfd622d8_27 e = .prohibited ↔ occurred check_c3cbbfd622d8_27 e :=
  event_iff check_c3cbbfd622d8_27 e
example : tests check_c3cbbfd622d8_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第四十六条（节选）　雄安新区应当优化境外人才引进和服务管理，
正向行为及其限定核对
-/
def check_c3cbbfd622d8_46 : Rule :=
  ⟨"雄安新区", .duty, none, "优化", "境外人才引进和服务管理"⟩
theorem rule_c3cbbfd622d8_46 (e : Evidence) :
    review check_c3cbbfd622d8_46 e = .fulfilled ∨ review check_c3cbbfd622d8_46 e = .exercised ∨
      review check_c3cbbfd622d8_46 e = .prohibited ↔ occurred check_c3cbbfd622d8_46 e :=
  event_iff check_c3cbbfd622d8_46 e
example : tests check_c3cbbfd622d8_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第三条（节选）　白洋淀生态环境治理和保护应当贯彻习近平生态文明思想，
正向行为及其限定核对
-/
def check_907bf1a50a3d_3 : Rule :=
  ⟨"白洋淀生态环境治理和保护", .duty, none, "贯彻", "习近平生态文明思想"⟩
theorem rule_907bf1a50a3d_3 (e : Evidence) :
    review check_907bf1a50a3d_3 e = .fulfilled ∨ review check_907bf1a50a3d_3 e = .exercised ∨
      review check_907bf1a50a3d_3 e = .prohibited ↔ occurred check_907bf1a50a3d_3 e :=
  event_iff check_907bf1a50a3d_3 e
example : tests check_907bf1a50a3d_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第五条（节选）　白洋淀流域应当实行最严格的生态环境保护制度，
正向行为及其限定核对
-/
def check_907bf1a50a3d_5 : Rule :=
  ⟨"白洋淀流域", .duty, none, "实行", "最严格的生态环境保护制度"⟩
theorem rule_907bf1a50a3d_5 (e : Evidence) :
    review check_907bf1a50a3d_5 e = .fulfilled ∨ review check_907bf1a50a3d_5 e = .exercised ∨
      review check_907bf1a50a3d_5 e = .prohibited ↔ occurred check_907bf1a50a3d_5 e :=
  event_iff check_907bf1a50a3d_5 e
example : tests check_907bf1a50a3d_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第五十三条（节选）　汛期运用流域内水库、闸坝和其他水工程设施，应当服从有关防汛指挥机构的调度指挥和监督。
正向行为及其限定核对
-/
def check_907bf1a50a3d_53 : Rule :=
  ⟨"汛期运用流域内水库、闸坝和其他水工程设施，", .duty, none, "服从", "有关防汛指挥机构的调度指挥和监督"⟩
theorem rule_907bf1a50a3d_53 (e : Evidence) :
    review check_907bf1a50a3d_53 e = .fulfilled ∨ review check_907bf1a50a3d_53 e = .exercised ∨
      review check_907bf1a50a3d_53 e = .prohibited ↔ occurred check_907bf1a50a3d_53 e :=
  event_iff check_907bf1a50a3d_53 e
example : tests check_907bf1a50a3d_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第五十五条（节选）　开发利用和保护水资源，应当服从防洪排涝总体安排。
正向行为及其限定核对
-/
def check_907bf1a50a3d_55 : Rule :=
  ⟨"开发利用和保护水资源，", .duty, none, "服从", "防洪排涝总体安排"⟩
theorem rule_907bf1a50a3d_55 (e : Evidence) :
    review check_907bf1a50a3d_55 e = .fulfilled ∨ review check_907bf1a50a3d_55 e = .exercised ∨
      review check_907bf1a50a3d_55 e = .prohibited ↔ occurred check_907bf1a50a3d_55 e :=
  event_iff check_907bf1a50a3d_55 e
example : tests check_907bf1a50a3d_55 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第六条（节选）　衡水市、自然保护区内县级人民政府应当优化产业布局，
正向行为及其限定核对
-/
def check_98953e5f8e97_6 : Rule :=
  ⟨"衡水市、自然保护区内县级人民政府", .duty, none, "优化", "产业布局"⟩
theorem rule_98953e5f8e97_6 (e : Evidence) :
    review check_98953e5f8e97_6 e = .fulfilled ∨ review check_98953e5f8e97_6 e = .exercised ∨
      review check_98953e5f8e97_6 e = .prohibited ↔ occurred check_98953e5f8e97_6 e :=
  event_iff check_98953e5f8e97_6 e
example : tests check_98953e5f8e97_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第三十二条（节选）　自然保护区内的旅游景区经营者应当做好污水、垃圾集中收集处理，
正向行为及其限定核对
-/
def check_98953e5f8e97_32 : Rule :=
  ⟨"自然保护区内的旅游景区经营者", .duty, none, "做好", "污水、垃圾集中收集处理"⟩
theorem rule_98953e5f8e97_32 (e : Evidence) :
    review check_98953e5f8e97_32 e = .fulfilled ∨ review check_98953e5f8e97_32 e = .exercised ∨
      review check_98953e5f8e97_32 e = .prohibited ↔ occurred check_98953e5f8e97_32 e :=
  event_iff check_98953e5f8e97_32 e
example : tests check_98953e5f8e97_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
