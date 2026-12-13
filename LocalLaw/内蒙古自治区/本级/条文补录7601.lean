import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第十条（节选）　乌兰牧骑队员应当具备履行职能所需要的政治素质、专业知识和专业技能，
正向行为及其限定核对
-/
def check_72351ed1f65a_10 : Rule :=
  ⟨"乌兰牧骑队员", .duty, none, "具备", "履行职能所需要的政治素质、专业知识和专业技能"⟩
theorem rule_72351ed1f65a_10 (e : Evidence) :
    review check_72351ed1f65a_10 e = .fulfilled ∨ review check_72351ed1f65a_10 e = .exercised ∨
      review check_72351ed1f65a_10 e = .prohibited ↔ occurred check_72351ed1f65a_10 e :=
  event_iff check_72351ed1f65a_10 e
example : tests check_72351ed1f65a_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第二十一条（节选）　承办单位应当结合工作职责和工作重点拟定办理工作方案；
正向行为及其限定核对
-/
def check_9fc243516b90_21 : Rule :=
  ⟨"承办单位", .duty, none, "结合", "工作职责和工作重点拟定办理工作方案"⟩
theorem rule_9fc243516b90_21 (e : Evidence) :
    review check_9fc243516b90_21 e = .fulfilled ∨ review check_9fc243516b90_21 e = .exercised ∨
      review check_9fc243516b90_21 e = .prohibited ↔ occurred check_9fc243516b90_21 e :=
  event_iff check_9fc243516b90_21 e
example : tests check_9fc243516b90_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第二条（节选）　自治区行政区域内的各级国家机关、社会团体、企业事业单位、其他组织和个人都必须尊重代表的权利，
正向行为及其限定核对
-/
def check_353ec9772371_2 : Rule :=
  ⟨"自治区行政区域内的各级国家机关、社会团体、企业事业单位、其他组织和个人都", .duty, none, "尊重", "代表的权利"⟩
theorem rule_353ec9772371_2 (e : Evidence) :
    review check_353ec9772371_2 e = .fulfilled ∨ review check_353ec9772371_2 e = .exercised ∨
      review check_353ec9772371_2 e = .prohibited ↔ occurred check_353ec9772371_2 e :=
  event_iff check_353ec9772371_2 e
example : tests check_353ec9772371_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第四条（节选）　代表视察可以采取集中视察、专题视察和持证视察等形式。
可选行为及其限定核对
-/
def check_353ec9772371_4 : Rule :=
  ⟨"代表视察", .option, none, "采取", "集中视察、专题视察和持证视察等形式"⟩
theorem rule_353ec9772371_4 (e : Evidence) :
    review check_353ec9772371_4 e = .fulfilled ∨ review check_353ec9772371_4 e = .exercised ∨
      review check_353ec9772371_4 e = .prohibited ↔ occurred check_353ec9772371_4 e :=
  event_iff check_353ec9772371_4 e
example : tests check_353ec9772371_4 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第四条（节选）　有关机关或者机构应当履行法定职责，
正向行为及其限定核对
-/
def check_6e1a6b7767d7_4 : Rule :=
  ⟨"有关机关或者机构", .duty, none, "履行", "法定职责"⟩
theorem rule_6e1a6b7767d7_4 (e : Evidence) :
    review check_6e1a6b7767d7_4 e = .fulfilled ∨ review check_6e1a6b7767d7_4 e = .exercised ∨
      review check_6e1a6b7767d7_4 e = .prohibited ↔ occurred check_6e1a6b7767d7_4 e :=
  event_iff check_6e1a6b7767d7_4 e
example : tests check_6e1a6b7767d7_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第十五条（节选）　起草部门应当进行调查研究，
正向行为及其限定核对
-/
def check_da16ed88b4cb_15 : Rule :=
  ⟨"起草部门", .duty, none, "进行", "调查研究"⟩
theorem rule_da16ed88b4cb_15 (e : Evidence) :
    review check_da16ed88b4cb_15 e = .fulfilled ∨ review check_da16ed88b4cb_15 e = .exercised ∨
      review check_da16ed88b4cb_15 e = .prohibited ↔ occurred check_da16ed88b4cb_15 e :=
  event_iff check_da16ed88b4cb_15 e
example : tests check_da16ed88b4cb_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第七十八条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_da16ed88b4cb_78 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_da16ed88b4cb_78 (e : Evidence) :
    review check_da16ed88b4cb_78 e = .fulfilled ∨ review check_da16ed88b4cb_78 e = .exercised ∨
      review check_da16ed88b4cb_78 e = .prohibited ↔ occurred check_da16ed88b4cb_78 e :=
  event_iff check_da16ed88b4cb_78 e
example : tests check_da16ed88b4cb_78 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第十八条（节选）　集体合同草案应当提交职工代表大会或者职工大会讨论通过。
正向行为及其限定核对
-/
def check_29dc5e47fe27_18 : Rule :=
  ⟨"集体合同草案", .duty, none, "提交", "职工代表大会或者职工大会讨论通过"⟩
theorem rule_29dc5e47fe27_18 (e : Evidence) :
    review check_29dc5e47fe27_18 e = .fulfilled ∨ review check_29dc5e47fe27_18 e = .exercised ∨
      review check_29dc5e47fe27_18 e = .prohibited ↔ occurred check_29dc5e47fe27_18 e :=
  event_iff check_29dc5e47fe27_18 e
example : tests check_29dc5e47fe27_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第九条（节选）　促进民族团结进步，应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_097263a8fa0a_9 : Rule :=
  ⟨"促进民族团结进步，", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_097263a8fa0a_9 (e : Evidence) :
    review check_097263a8fa0a_9 e = .fulfilled ∨ review check_097263a8fa0a_9 e = .exercised ∨
      review check_097263a8fa0a_9 e = .prohibited ↔ occurred check_097263a8fa0a_9 e :=
  event_iff check_097263a8fa0a_9 e
example : tests check_097263a8fa0a_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第四十四条（节选）　宗教团体、宗教活动场所、宗教院校应当全面贯彻党的宗教工作基本方针，
正向行为及其限定核对
-/
def check_097263a8fa0a_44 : Rule :=
  ⟨"宗教团体、宗教活动场所、宗教院校", .duty, (some "全面"), "贯彻", "党的宗教工作基本方针"⟩
theorem rule_097263a8fa0a_44 (e : Evidence) :
    review check_097263a8fa0a_44 e = .fulfilled ∨ review check_097263a8fa0a_44 e = .exercised ∨
      review check_097263a8fa0a_44 e = .prohibited ↔ occurred check_097263a8fa0a_44 e :=
  event_iff check_097263a8fa0a_44 e
example : tests check_097263a8fa0a_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第五十三条（节选）　图书馆、博物馆、展览馆、文化馆、美术馆、纪念馆、少年宫等公共文化场所，应当做好体现中华民族共同体意识和促进民族团结进步宣传教育工作。
正向行为及其限定核对
-/
def check_097263a8fa0a_53 : Rule :=
  ⟨"图书馆、博物馆、展览馆、文化馆、美术馆、纪念馆、少年宫等公共文化场所，", .duty, none, "做好", "体现中华民族共同体意识和促进民族团结进步宣传教育工作"⟩
theorem rule_097263a8fa0a_53 (e : Evidence) :
    review check_097263a8fa0a_53 e = .fulfilled ∨ review check_097263a8fa0a_53 e = .exercised ∨
      review check_097263a8fa0a_53 e = .prohibited ↔ occurred check_097263a8fa0a_53 e :=
  event_iff check_097263a8fa0a_53 e
example : tests check_097263a8fa0a_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第五十七条（节选）　民族团结进步工作应当实行领导责任制和年度目标责任考核制，
正向行为及其限定核对
-/
def check_097263a8fa0a_57 : Rule :=
  ⟨"民族团结进步工作", .duty, none, "实行", "领导责任制和年度目标责任考核制"⟩
theorem rule_097263a8fa0a_57 (e : Evidence) :
    review check_097263a8fa0a_57 e = .fulfilled ∨ review check_097263a8fa0a_57 e = .exercised ∨
      review check_097263a8fa0a_57 e = .prohibited ↔ occurred check_097263a8fa0a_57 e :=
  event_iff check_097263a8fa0a_57 e
example : tests check_097263a8fa0a_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第十二条（节选）　研究开发机构、高等院校等事业单位应当加强科技成果转化的专业化队伍建设，
正向行为及其限定核对
-/
def check_f430d07044b0_12 : Rule :=
  ⟨"研究开发机构、高等院校等事业单位", .duty, none, "加强", "科技成果转化的专业化队伍建设"⟩
theorem rule_f430d07044b0_12 (e : Evidence) :
    review check_f430d07044b0_12 e = .fulfilled ∨ review check_f430d07044b0_12 e = .exercised ∨
      review check_f430d07044b0_12 e = .prohibited ↔ occurred check_f430d07044b0_12 e :=
  event_iff check_f430d07044b0_12 e
example : tests check_f430d07044b0_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第五条（节选）　元上都遗址的保护、管理和利用工作，应当纳入自治区、锡林郭勒盟及遗址所在地旗县的国民经济和社会发展规划、土地利用总体规划和城乡规划。
正向行为及其限定核对
-/
def check_853764cc5acd_5 : Rule :=
  ⟨"元上都遗址的保护、管理和利用工作，", .duty, none, "纳入", "自治区、锡林郭勒盟及遗址所在地旗县的国民经济和社会发展规划、土地利用总体规划和城乡规划"⟩
theorem rule_853764cc5acd_5 (e : Evidence) :
    review check_853764cc5acd_5 e = .fulfilled ∨ review check_853764cc5acd_5 e = .exercised ∨
      review check_853764cc5acd_5 e = .prohibited ↔ occurred check_853764cc5acd_5 e :=
  event_iff check_853764cc5acd_5 e
example : tests check_853764cc5acd_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第四十五条（节选）　各级人民政府应当严格落实基本草原保护制度，
正向行为及其限定核对
-/
def check_930d1af38599_45 : Rule :=
  ⟨"各级人民政府", .duty, (some "严格"), "落实", "基本草原保护制度"⟩
theorem rule_930d1af38599_45 (e : Evidence) :
    review check_930d1af38599_45 e = .fulfilled ∨ review check_930d1af38599_45 e = .exercised ∨
      review check_930d1af38599_45 e = .prohibited ↔ occurred check_930d1af38599_45 e :=
  event_iff check_930d1af38599_45 e
example : tests check_930d1af38599_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第十四条（节选）　辖区单位对社区居民健身组织开展的全民健身活动，应当给予支持、配合。
正向行为及其限定核对
-/
def check_1ed447b22618_14 : Rule :=
  ⟨"辖区单位对社区居民健身组织开展的全民健身活动，", .duty, none, "给予", "支持、配合"⟩
theorem rule_1ed447b22618_14 (e : Evidence) :
    review check_1ed447b22618_14 e = .fulfilled ∨ review check_1ed447b22618_14 e = .exercised ∨
      review check_1ed447b22618_14 e = .prohibited ↔ occurred check_1ed447b22618_14 e :=
  event_iff check_1ed447b22618_14 e
example : tests check_1ed447b22618_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第四十三条（节选）　行业体育协会经自治区体育行政部门授权，可以负责本行业内社会体育指导员的管理工作。
可选行为及其限定核对
-/
def check_1ed447b22618_43 : Rule :=
  ⟨"行业体育协会经自治区体育行政部门授权，", .option, none, "负责", "本行业内社会体育指导员的管理工作"⟩
theorem rule_1ed447b22618_43 (e : Evidence) :
    review check_1ed447b22618_43 e = .fulfilled ∨ review check_1ed447b22618_43 e = .exercised ∨
      review check_1ed447b22618_43 e = .prohibited ↔ occurred check_1ed447b22618_43 e :=
  event_iff check_1ed447b22618_43 e
example : tests check_1ed447b22618_43 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第九条（节选）　任何单位、个人安装技防产品或者技防系统，应当符合维护公共安全，
正向行为及其限定核对
-/
def check_6747831494dc_9 : Rule :=
  ⟨"任何单位、个人安装技防产品或者技防系统，", .duty, none, "符合", "维护公共安全"⟩
theorem rule_6747831494dc_9 (e : Evidence) :
    review check_6747831494dc_9 e = .fulfilled ∨ review check_6747831494dc_9 e = .exercised ∨
      review check_6747831494dc_9 e = .prohibited ↔ occurred check_6747831494dc_9 e :=
  event_iff check_6747831494dc_9 e
example : tests check_6747831494dc_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第八条（节选）　其他组织、个人不得非法干预公证机构从事公证活动，
禁止行为明示修饰语核对
-/
def check_72f411ea4910_8 : Rule :=
  ⟨"其他组织、个人", .ban, (some "非法"), "干预", "公证机构从事公证活动"⟩
theorem rule_72f411ea4910_8 (e : Evidence) :
    review check_72f411ea4910_8 e = .fulfilled ∨ review check_72f411ea4910_8 e = .exercised ∨
      review check_72f411ea4910_8 e = .prohibited ↔ occurred check_72f411ea4910_8 e :=
  event_iff check_72f411ea4910_8 e
example : tests check_72f411ea4910_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第四十条（节选）　政府还贷公路机动车通行费收入应当纳入自治区财政专户，
正向行为及其限定核对
-/
def check_4efbf2d4673e_40 : Rule :=
  ⟨"政府还贷公路机动车通行费收入", .duty, none, "纳入", "自治区财政专户"⟩
theorem rule_4efbf2d4673e_40 (e : Evidence) :
    review check_4efbf2d4673e_40 e = .fulfilled ∨ review check_4efbf2d4673e_40 e = .exercised ∨
      review check_4efbf2d4673e_40 e = .prohibited ↔ occurred check_4efbf2d4673e_40 e :=
  event_iff check_4efbf2d4673e_40 e
example : tests check_4efbf2d4673e_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第二十三条（节选）　有条件的社区应当建立具备全托功能养老服务站或者日间照料中心。
正向行为及其限定核对
-/
def check_91f81fe3da07_23 : Rule :=
  ⟨"有条件的社区", .duty, none, "建立", "具备全托功能养老服务站或者日间照料中心"⟩
theorem rule_91f81fe3da07_23 (e : Evidence) :
    review check_91f81fe3da07_23 e = .fulfilled ∨ review check_91f81fe3da07_23 e = .exercised ∨
      review check_91f81fe3da07_23 e = .prohibited ↔ occurred check_91f81fe3da07_23 e :=
  event_iff check_91f81fe3da07_23 e
example : tests check_91f81fe3da07_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第十九条（节选）　项目业主对农村牧区公路质量负总责，应当具备建设项目相应的管理和技术能力。
正向行为及其限定核对
-/
def check_96b796410faf_19 : Rule :=
  ⟨"项目业主对农村牧区公路质量负总责，", .duty, none, "具备", "建设项目相应的管理和技术能力"⟩
theorem rule_96b796410faf_19 (e : Evidence) :
    review check_96b796410faf_19 e = .fulfilled ∨ review check_96b796410faf_19 e = .exercised ∨
      review check_96b796410faf_19 e = .prohibited ↔ occurred check_96b796410faf_19 e :=
  event_iff check_96b796410faf_19 e
example : tests check_96b796410faf_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第二十三条（节选）　农村牧区公路建设项目应当选择具备相应资质的单位施工。
正向行为及其限定核对
-/
def check_96b796410faf_23 : Rule :=
  ⟨"农村牧区公路建设项目", .duty, none, "选择", "具备相应资质的单位施工"⟩
theorem rule_96b796410faf_23 (e : Evidence) :
    review check_96b796410faf_23 e = .fulfilled ∨ review check_96b796410faf_23 e = .exercised ∨
      review check_96b796410faf_23 e = .prohibited ↔ occurred check_96b796410faf_23 e :=
  event_iff check_96b796410faf_23 e
example : tests check_96b796410faf_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第五条（节选）　自治区各级人民代表大会的代表应当具有广泛的代表性，
正向行为及其限定核对
-/
def check_7af522fa468a_5 : Rule :=
  ⟨"自治区各级人民代表大会的代表", .duty, none, "具有", "广泛的代表性"⟩
theorem rule_7af522fa468a_5 (e : Evidence) :
    review check_7af522fa468a_5 e = .fulfilled ∨ review check_7af522fa468a_5 e = .exercised ∨
      review check_7af522fa468a_5 e = .prohibited ↔ occurred check_7af522fa468a_5 e :=
  event_iff check_7af522fa468a_5 e
example : tests check_7af522fa468a_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第八条（节选）　选民证、代表候选人名单、选票、代表当选证书和选举委员会印章等，应当使用规范汉字和蒙古文两种文字。
正向行为及其限定核对
-/
def check_7af522fa468a_8 : Rule :=
  ⟨"选民证、代表候选人名单、选票、代表当选证书和选举委员会印章等，", .duty, none, "使用", "规范汉字和蒙古文两种文字"⟩
theorem rule_7af522fa468a_8 (e : Evidence) :
    review check_7af522fa468a_8 e = .fulfilled ∨ review check_7af522fa468a_8 e = .exercised ∨
      review check_7af522fa468a_8 e = .prohibited ↔ occurred check_7af522fa468a_8 e :=
  event_iff check_7af522fa468a_8 e
example : tests check_7af522fa468a_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第二十二条（节选）　禁止驾驶拆除或者损坏消声器、加装排气管等擅自改装的机动车以轰鸣、疾驶等方式造成噪声污染。
禁止行为与对象同案核对
-/
def check_66d365ca3cf3_22 : Rule :=
  ⟨"", .ban, none, "驾驶", "拆除或者损坏消声器、加装排气管等擅自改装的机动车以轰鸣、疾驶等方式造成噪声污染"⟩
theorem rule_66d365ca3cf3_22 (e : Evidence) :
    review check_66d365ca3cf3_22 e = .fulfilled ∨ review check_66d365ca3cf3_22 e = .exercised ∨
      review check_66d365ca3cf3_22 e = .prohibited ↔ occurred check_66d365ca3cf3_22 e :=
  event_iff check_66d365ca3cf3_22 e
example : tests check_66d365ca3cf3_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第十四条（节选）　矿山、电力、冶金、化工等行业的企业应当采用先进的生产工艺和设备，
正向行为及其限定核对
-/
def check_36263f3e8730_14 : Rule :=
  ⟨"矿山、电力、冶金、化工等行业的企业", .duty, none, "采用", "先进的生产工艺和设备"⟩
theorem rule_36263f3e8730_14 (e : Evidence) :
    review check_36263f3e8730_14 e = .fulfilled ∨ review check_36263f3e8730_14 e = .exercised ∨
      review check_36263f3e8730_14 e = .prohibited ↔ occurred check_36263f3e8730_14 e :=
  event_iff check_36263f3e8730_14 e
example : tests check_36263f3e8730_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第二十六条（节选）　输油输气管线、污水管网设施、储油罐、加油站的设计、建设和使用应当符合防腐蚀、防渗漏等要求，
正向行为及其限定核对
-/
def check_9e57b1f6a8cd_26 : Rule :=
  ⟨"输油输气管线、污水管网设施、储油罐、加油站的设计、建设和使用", .duty, none, "符合", "防腐蚀、防渗漏等要求"⟩
theorem rule_9e57b1f6a8cd_26 (e : Evidence) :
    review check_9e57b1f6a8cd_26 e = .fulfilled ∨ review check_9e57b1f6a8cd_26 e = .exercised ∨
      review check_9e57b1f6a8cd_26 e = .prohibited ↔ occurred check_9e57b1f6a8cd_26 e :=
  event_iff check_9e57b1f6a8cd_26 e
example : tests check_9e57b1f6a8cd_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第二十二条（节选）　已完成拆迁补偿安置的，对可能出现的遗留问题，应当明确责任方。
正向行为及其限定核对
-/
def check_d7887108c40f_22 : Rule :=
  ⟨"已完成拆迁补偿安置的，对可能出现的遗留问题，", .duty, none, "明确", "责任方"⟩
theorem rule_d7887108c40f_22 (e : Evidence) :
    review check_d7887108c40f_22 e = .fulfilled ∨ review check_d7887108c40f_22 e = .exercised ∨
      review check_d7887108c40f_22 e = .prohibited ↔ occurred check_d7887108c40f_22 e :=
  event_iff check_d7887108c40f_22 e
example : tests check_d7887108c40f_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第十条（节选）　从事供热工程的勘察、设计、施工、监理等活动的单位，应当依法取得相应等级的资质证书。
正向行为及其限定核对
-/
def check_bf8296c44935_10 : Rule :=
  ⟨"从事供热工程的勘察、设计、施工、监理等活动的单位，", .duty, (some "依法"), "取得", "相应等级的资质证书"⟩
theorem rule_bf8296c44935_10 (e : Evidence) :
    review check_bf8296c44935_10 e = .fulfilled ∨ review check_bf8296c44935_10 e = .exercised ∨
      review check_bf8296c44935_10 e = .prohibited ↔ occurred check_bf8296c44935_10 e :=
  event_iff check_bf8296c44935_10 e
example : tests check_bf8296c44935_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第二十六条（节选）　供热单位工作人员进行供热设施维护、抢修以及室温检测、查表及收费等工作时，应当出示有效证件，
正向行为及其限定核对
-/
def check_bf8296c44935_26 : Rule :=
  ⟨"供热单位工作人员进行供热设施维护、抢修以及室温检测、查表及收费等工作时，", .duty, none, "出示", "有效证件"⟩
theorem rule_bf8296c44935_26 (e : Evidence) :
    review check_bf8296c44935_26 e = .fulfilled ∨ review check_bf8296c44935_26 e = .exercised ∨
      review check_bf8296c44935_26 e = .prohibited ↔ occurred check_bf8296c44935_26 e :=
  event_iff check_bf8296c44935_26 e
example : tests check_bf8296c44935_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第三十条（节选）　公共建筑应当实行供热计量收费。
正向行为及其限定核对
-/
def check_bf8296c44935_30 : Rule :=
  ⟨"公共建筑", .duty, none, "实行", "供热计量收费"⟩
theorem rule_bf8296c44935_30 (e : Evidence) :
    review check_bf8296c44935_30 e = .fulfilled ∨ review check_bf8296c44935_30 e = .exercised ∨
      review check_bf8296c44935_30 e = .prohibited ↔ occurred check_bf8296c44935_30 e :=
  event_iff check_bf8296c44935_30 e
example : tests check_bf8296c44935_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第二十条（节选）　建设工程项目附属绿化工程应当纳入建设工程竣工验收范围。
正向行为及其限定核对
-/
def check_06852a159302_20 : Rule :=
  ⟨"建设工程项目附属绿化工程", .duty, none, "纳入", "建设工程竣工验收范围"⟩
theorem rule_06852a159302_20 (e : Evidence) :
    review check_06852a159302_20 e = .fulfilled ∨ review check_06852a159302_20 e = .exercised ∨
      review check_06852a159302_20 e = .prohibited ↔ occurred check_06852a159302_20 e :=
  event_iff check_06852a159302_20 e
example : tests check_06852a159302_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第七条（节选）　其他组织或者个人在对外经济、文化等合作、交流活动中不得接受附加的宗教条件。
禁止行为与对象同案核对
-/
def check_2e018201071f_7 : Rule :=
  ⟨"其他组织或者个人在对外经济、文化等合作、交流活动中", .ban, none, "接受", "附加的宗教条件"⟩
theorem rule_2e018201071f_7 (e : Evidence) :
    review check_2e018201071f_7 e = .fulfilled ∨ review check_2e018201071f_7 e = .exercised ∨
      review check_2e018201071f_7 e = .prohibited ↔ occurred check_2e018201071f_7 e :=
  event_iff check_2e018201071f_7 e
example : tests check_2e018201071f_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第四十二条（节选）　代表在本级人民代表大会闭会期间，参加统一组织和安排的代表履职活动，代表所在单位必须给予时间保障。
正向行为及其限定核对
-/
def check_527de15b9cc5_42 : Rule :=
  ⟨"代表在本级人民代表大会闭会期间，参加统一组织和安排的代表履职活动，代表所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_527de15b9cc5_42 (e : Evidence) :
    review check_527de15b9cc5_42 e = .fulfilled ∨ review check_527de15b9cc5_42 e = .exercised ∨
      review check_527de15b9cc5_42 e = .prohibited ↔ occurred check_527de15b9cc5_42 e :=
  event_iff check_527de15b9cc5_42 e
example : tests check_527de15b9cc5_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第五条（节选）　不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地，可以采取招标、拍卖、公开协商等方式承包。
可选行为及其限定核对
-/
def check_b4e427d19eb2_5 : Rule :=
  ⟨"不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地，", .option, none, "采取", "招标、拍卖、公开协商等方式承包"⟩
theorem rule_b4e427d19eb2_5 (e : Evidence) :
    review check_b4e427d19eb2_5 e = .fulfilled ∨ review check_b4e427d19eb2_5 e = .exercised ∨
      review check_b4e427d19eb2_5 e = .prohibited ↔ occurred check_b4e427d19eb2_5 e :=
  event_iff check_b4e427d19eb2_5 e
example : tests check_b4e427d19eb2_5 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第八条（节选）　苏木乡镇人民政府、街道办事处应当做好辖区内国家通用语言文字的相关工作。
正向行为及其限定核对
-/
def check_8b478eeaee30_8 : Rule :=
  ⟨"苏木乡镇人民政府、街道办事处", .duty, none, "做好", "辖区内国家通用语言文字的相关工作"⟩
theorem rule_8b478eeaee30_8 (e : Evidence) :
    review check_8b478eeaee30_8 e = .fulfilled ∨ review check_8b478eeaee30_8 e = .exercised ∨
      review check_8b478eeaee30_8 e = .prohibited ↔ occurred check_8b478eeaee30_8 e :=
  event_iff check_8b478eeaee30_8 e
example : tests check_8b478eeaee30_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第二十条（节选）　国家机关工作人员、教师、编辑、记者、普通高等学校学生、校对人员和广告业从业人员等的汉字应用水平，应当分别达到国家规定的等级标准。
正向行为及其限定核对
-/
def check_8b478eeaee30_20 : Rule :=
  ⟨"国家机关工作人员、教师、编辑、记者、普通高等学校学生、校对人员和广告业从业人员等的汉字应用水平，", .duty, (some "分别"), "达到", "国家规定的等级标准"⟩
theorem rule_8b478eeaee30_20 (e : Evidence) :
    review check_8b478eeaee30_20 e = .fulfilled ∨ review check_8b478eeaee30_20 e = .exercised ∨
      review check_8b478eeaee30_20 e = .prohibited ↔ occurred check_8b478eeaee30_20 e :=
  event_iff check_8b478eeaee30_20 e
example : tests check_8b478eeaee30_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第四十九条（节选）　在夫妻共同财产、家庭共有财产关系中，不得侵害妇女依法享有的权益。
禁止行为与对象同案核对
-/
def check_f4b089e6a679_49 : Rule :=
  ⟨"在夫妻共同财产、家庭共有财产关系中，", .ban, none, "侵害", "妇女依法享有的权益"⟩
theorem rule_f4b089e6a679_49 (e : Evidence) :
    review check_f4b089e6a679_49 e = .fulfilled ∨ review check_f4b089e6a679_49 e = .exercised ∨
      review check_f4b089e6a679_49 e = .prohibited ↔ occurred check_f4b089e6a679_49 e :=
  event_iff check_f4b089e6a679_49 e
example : tests check_f4b089e6a679_49 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第十一条（节选）　企业主要负责人的近亲属不得作为本企业基层工会委员会成员的人选。
禁止行为与对象同案核对
-/
def check_f543a1a9dfc6_11 : Rule :=
  ⟨"企业主要负责人的近亲属", .ban, none, "作为", "本企业基层工会委员会成员的人选"⟩
theorem rule_f543a1a9dfc6_11 (e : Evidence) :
    review check_f543a1a9dfc6_11 e = .fulfilled ∨ review check_f543a1a9dfc6_11 e = .exercised ∨
      review check_f543a1a9dfc6_11 e = .prohibited ↔ occurred check_f543a1a9dfc6_11 e :=
  event_iff check_f543a1a9dfc6_11 e
example : tests check_f543a1a9dfc6_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第十八条（节选）　集体合同草案应当提交职工代表大会或者全体职工讨论、表决。
正向行为及其限定核对
-/
def check_f543a1a9dfc6_18 : Rule :=
  ⟨"集体合同草案", .duty, none, "提交", "职工代表大会或者全体职工讨论、表决"⟩
theorem rule_f543a1a9dfc6_18 (e : Evidence) :
    review check_f543a1a9dfc6_18 e = .fulfilled ∨ review check_f543a1a9dfc6_18 e = .exercised ∨
      review check_f543a1a9dfc6_18 e = .prohibited ↔ occurred check_f543a1a9dfc6_18 e :=
  event_iff check_f543a1a9dfc6_18 e
example : tests check_f543a1a9dfc6_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第十九条（节选）　为自治区经济发展和社会进步做出贡献的归侨、侨眷以及在保护归侨、侨眷合法权益方面做出显著成绩的单位和个人，各级人民政府应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_a6b2de6fe3bb_19 : Rule :=
  ⟨"为自治区经济发展和社会进步做出贡献的归侨、侨眷以及在保护归侨、侨眷合法权益方面做出显著成绩的单位和个人，各级人民政府", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_a6b2de6fe3bb_19 (e : Evidence) :
    review check_a6b2de6fe3bb_19 e = .fulfilled ∨ review check_a6b2de6fe3bb_19 e = .exercised ∨
      review check_a6b2de6fe3bb_19 e = .prohibited ↔ occurred check_a6b2de6fe3bb_19 e :=
  event_iff check_a6b2de6fe3bb_19 e
example : tests check_a6b2de6fe3bb_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第二十条（节选）　各级归国华侨联合会应当给予支持和帮助。
正向行为及其限定核对
-/
def check_a6b2de6fe3bb_20 : Rule :=
  ⟨"各级归国华侨联合会", .duty, none, "给予", "支持和帮助"⟩
theorem rule_a6b2de6fe3bb_20 (e : Evidence) :
    review check_a6b2de6fe3bb_20 e = .fulfilled ∨ review check_a6b2de6fe3bb_20 e = .exercised ∨
      review check_a6b2de6fe3bb_20 e = .prohibited ↔ occurred check_a6b2de6fe3bb_20 e :=
  event_iff check_a6b2de6fe3bb_20 e
example : tests check_a6b2de6fe3bb_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第二十八条（节选）　道路管理部门以及道路经营、养护单位应当保障道路完好，
正向行为及其限定核对
-/
def check_01492ff1935c_28 : Rule :=
  ⟨"道路管理部门以及道路经营、养护单位", .duty, none, "保障", "道路完好"⟩
theorem rule_01492ff1935c_28 (e : Evidence) :
    review check_01492ff1935c_28 e = .fulfilled ∨ review check_01492ff1935c_28 e = .exercised ∨
      review check_01492ff1935c_28 e = .prohibited ↔ occurred check_01492ff1935c_28 e :=
  event_iff check_01492ff1935c_28 e
example : tests check_01492ff1935c_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第十九条（节选）　集会、游行、示威的负责人应当保证集会、游行、示威按照主管机关许可的事项进行，
正向行为及其限定核对
-/
def check_c1c170cfee18_19 : Rule :=
  ⟨"集会、游行、示威的负责人", .duty, none, "保证", "集会、游行、示威按照主管机关许可的事项进行"⟩
theorem rule_c1c170cfee18_19 (e : Evidence) :
    review check_c1c170cfee18_19 e = .fulfilled ∨ review check_c1c170cfee18_19 e = .exercised ∨
      review check_c1c170cfee18_19 e = .prohibited ↔ occurred check_c1c170cfee18_19 e :=
  event_iff check_c1c170cfee18_19 e
example : tests check_c1c170cfee18_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第四十一条（节选）　中小学校、幼儿园应当协助有关部门和单位建立困境未成年人的信息档案，
正向行为及其限定核对
-/
def check_96cd3e3aa08c_41 : Rule :=
  ⟨"中小学校、幼儿园", .duty, none, "协助", "有关部门和单位建立困境未成年人的信息档案"⟩
theorem rule_96cd3e3aa08c_41 (e : Evidence) :
    review check_96cd3e3aa08c_41 e = .fulfilled ∨ review check_96cd3e3aa08c_41 e = .exercised ∨
      review check_96cd3e3aa08c_41 e = .prohibited ↔ occurred check_96cd3e3aa08c_41 e :=
  event_iff check_96cd3e3aa08c_41 e
example : tests check_96cd3e3aa08c_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第三十二条（节选）　工会实施劳动法律监督工作所需经费应当纳入本级工会预算，
正向行为及其限定核对
-/
def check_2def0354ec73_32 : Rule :=
  ⟨"工会实施劳动法律监督工作所需经费", .duty, none, "纳入", "本级工会预算"⟩
theorem rule_2def0354ec73_32 (e : Evidence) :
    review check_2def0354ec73_32 e = .fulfilled ∨ review check_2def0354ec73_32 e = .exercised ∨
      review check_2def0354ec73_32 e = .prohibited ↔ occurred check_2def0354ec73_32 e :=
  event_iff check_2def0354ec73_32 e
example : tests check_2def0354ec73_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第八十一条（节选）　建设国家向北开放重要桥头堡工作应当实行领导责任制和目标责任考核制，
正向行为及其限定核对
-/
def check_2f8fc2b24433_81 : Rule :=
  ⟨"建设国家向北开放重要桥头堡工作", .duty, none, "实行", "领导责任制和目标责任考核制"⟩
theorem rule_2f8fc2b24433_81 (e : Evidence) :
    review check_2f8fc2b24433_81 e = .fulfilled ∨ review check_2f8fc2b24433_81 e = .exercised ∨
      review check_2f8fc2b24433_81 e = .prohibited ↔ occurred check_2f8fc2b24433_81 e :=
  event_iff check_2f8fc2b24433_81 e
example : tests check_2f8fc2b24433_81 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第七十五条（节选）　建设国家重要农畜产品生产基地工作应当实行领导责任制和目标考核制，
正向行为及其限定核对
-/
def check_27724aaca072_75 : Rule :=
  ⟨"建设国家重要农畜产品生产基地工作", .duty, none, "实行", "领导责任制和目标考核制"⟩
theorem rule_27724aaca072_75 (e : Evidence) :
    review check_27724aaca072_75 e = .fulfilled ∨ review check_27724aaca072_75 e = .exercised ∨
      review check_27724aaca072_75 e = .prohibited ↔ occurred check_27724aaca072_75 e :=
  event_iff check_27724aaca072_75 e
example : tests check_27724aaca072_75 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第五十一条（节选）　投资建设稀土采选项目或者稀土冶炼分离项目，应当依法办理核准手续。
正向行为及其限定核对
-/
def check_ef5c8663406c_51 : Rule :=
  ⟨"投资建设稀土采选项目或者稀土冶炼分离项目，", .duty, (some "依法"), "办理", "核准手续"⟩
theorem rule_ef5c8663406c_51 (e : Evidence) :
    review check_ef5c8663406c_51 e = .fulfilled ∨ review check_ef5c8663406c_51 e = .exercised ∨
      review check_ef5c8663406c_51 e = .prohibited ↔ occurred check_ef5c8663406c_51 e :=
  event_iff check_ef5c8663406c_51 e
example : tests check_ef5c8663406c_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第七十四条（节选）　建设国家重要能源和战略资源基地工作应当实行领导责任制和目标责任考核制，
正向行为及其限定核对
-/
def check_ef5c8663406c_74 : Rule :=
  ⟨"建设国家重要能源和战略资源基地工作", .duty, none, "实行", "领导责任制和目标责任考核制"⟩
theorem rule_ef5c8663406c_74 (e : Evidence) :
    review check_ef5c8663406c_74 e = .fulfilled ∨ review check_ef5c8663406c_74 e = .exercised ∨
      review check_ef5c8663406c_74 e = .prohibited ↔ occurred check_ef5c8663406c_74 e :=
  event_iff check_ef5c8663406c_74 e
example : tests check_ef5c8663406c_74 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第四条（节选）　建设我国北方重要生态安全屏障，应当尊重自然、顺应自然、保护自然，
正向行为及其限定核对
-/
def check_32c322bcd58d_4 : Rule :=
  ⟨"建设我国北方重要生态安全屏障，", .duty, none, "尊重", "自然、顺应自然、保护自然"⟩
theorem rule_32c322bcd58d_4 (e : Evidence) :
    review check_32c322bcd58d_4 e = .fulfilled ∨ review check_32c322bcd58d_4 e = .exercised ∨
      review check_32c322bcd58d_4 e = .prohibited ↔ occurred check_32c322bcd58d_4 e :=
  event_iff check_32c322bcd58d_4 e
example : tests check_32c322bcd58d_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第十二条（节选）　严格保护生态保护红线内草原，禁止随意改变生态保护红线内草原用途，
禁止行为明示修饰语核对
-/
def check_32c322bcd58d_12 : Rule :=
  ⟨"严格保护生态保护红线内草原，", .ban, (some "随意"), "改变", "生态保护红线内草原用途"⟩
theorem rule_32c322bcd58d_12 (e : Evidence) :
    review check_32c322bcd58d_12 e = .fulfilled ∨ review check_32c322bcd58d_12 e = .exercised ∨
      review check_32c322bcd58d_12 e = .prohibited ↔ occurred check_32c322bcd58d_12 e :=
  event_iff check_32c322bcd58d_12 e
example : tests check_32c322bcd58d_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第三十八条（节选）　土地沙化荒漠化防治应当科学选择植被恢复模式，
正向行为及其限定核对
-/
def check_32c322bcd58d_38 : Rule :=
  ⟨"土地沙化荒漠化防治", .duty, (some "科学"), "选择", "植被恢复模式"⟩
theorem rule_32c322bcd58d_38 (e : Evidence) :
    review check_32c322bcd58d_38 e = .fulfilled ∨ review check_32c322bcd58d_38 e = .exercised ∨
      review check_32c322bcd58d_38 e = .prohibited ↔ occurred check_32c322bcd58d_38 e :=
  event_iff check_32c322bcd58d_38 e
example : tests check_32c322bcd58d_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第七十七条（节选）　组织或者参加生态旅游、户外运动等活动，应当符合生态环境保护的要求，
正向行为及其限定核对
-/
def check_32c322bcd58d_77 : Rule :=
  ⟨"组织或者参加生态旅游、户外运动等活动，", .duty, none, "符合", "生态环境保护的要求"⟩
theorem rule_32c322bcd58d_77 (e : Evidence) :
    review check_32c322bcd58d_77 e = .fulfilled ∨ review check_32c322bcd58d_77 e = .exercised ∨
      review check_32c322bcd58d_77 e = .prohibited ↔ occurred check_32c322bcd58d_77 e :=
  event_iff check_32c322bcd58d_77 e
example : tests check_32c322bcd58d_77 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第八条（节选）　任何单位和个人都应当保护引绰济辽工程，
正向行为及其限定核对
-/
def check_41255d3280e0_8 : Rule :=
  ⟨"任何单位和个人都", .duty, none, "保护", "引绰济辽工程"⟩
theorem rule_41255d3280e0_8 (e : Evidence) :
    review check_41255d3280e0_8 e = .fulfilled ∨ review check_41255d3280e0_8 e = .exercised ∨
      review check_41255d3280e0_8 e = .prohibited ↔ occurred check_41255d3280e0_8 e :=
  event_iff check_41255d3280e0_8 e
example : tests check_41255d3280e0_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第七条（节选）　共产主义青年团应当做好青年志愿服务工作，
正向行为及其限定核对
-/
def check_14c79919037a_7 : Rule :=
  ⟨"共产主义青年团", .duty, none, "做好", "青年志愿服务工作"⟩
theorem rule_14c79919037a_7 (e : Evidence) :
    review check_14c79919037a_7 e = .fulfilled ∨ review check_14c79919037a_7 e = .exercised ∨
      review check_14c79919037a_7 e = .prohibited ↔ occurred check_14c79919037a_7 e :=
  event_iff check_14c79919037a_7 e
example : tests check_14c79919037a_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第三十五条（节选）　志愿者、志愿服务组织和其他组织开展志愿服务活动，应当尊重志愿服务对象的意愿、人格尊严和个人隐私；
正向行为及其限定核对
-/
def check_14c79919037a_35 : Rule :=
  ⟨"志愿者、志愿服务组织和其他组织开展志愿服务活动，", .duty, none, "尊重", "志愿服务对象的意愿、人格尊严和个人隐私"⟩
theorem rule_14c79919037a_35 (e : Evidence) :
    review check_14c79919037a_35 e = .fulfilled ∨ review check_14c79919037a_35 e = .exercised ∨
      review check_14c79919037a_35 e = .prohibited ↔ occurred check_14c79919037a_35 e :=
  event_iff check_14c79919037a_35 e
example : tests check_14c79919037a_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第九条（节选）　国家通用语言文字为学校及其他教育机构的基本教育教学语言文字，学校及其他教育机构应当使用国家通用语言文字进行教育教学。
正向行为及其限定核对
-/
def check_b3f9693070ff_9 : Rule :=
  ⟨"国家通用语言文字为学校及其他教育机构的基本教育教学语言文字，学校及其他教育机构", .duty, none, "使用", "国家通用语言文字进行教育教学"⟩
theorem rule_b3f9693070ff_9 (e : Evidence) :
    review check_b3f9693070ff_9 e = .fulfilled ∨ review check_b3f9693070ff_9 e = .exercised ∨
      review check_b3f9693070ff_9 e = .prohibited ↔ occurred check_b3f9693070ff_9 e :=
  event_iff check_b3f9693070ff_9 e
example : tests check_b3f9693070ff_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第七十二条（节选）　职业学校的专业课教师、实习指导教师应当具有一定年限的相应工作经历或者实践经验，
正向行为及其限定核对
-/
def check_b3f9693070ff_72 : Rule :=
  ⟨"职业学校的专业课教师、实习指导教师", .duty, none, "具有", "一定年限的相应工作经历或者实践经验"⟩
theorem rule_b3f9693070ff_72 (e : Evidence) :
    review check_b3f9693070ff_72 e = .fulfilled ∨ review check_b3f9693070ff_72 e = .exercised ∨
      review check_b3f9693070ff_72 e = .prohibited ↔ occurred check_b3f9693070ff_72 e :=
  event_iff check_b3f9693070ff_72 e
example : tests check_b3f9693070ff_72 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第七十九条（节选）　公办学校举办或者参与举办的民办学校应当具有独立的法人资格，
正向行为及其限定核对
-/
def check_b3f9693070ff_79 : Rule :=
  ⟨"公办学校举办或者参与举办的民办学校", .duty, none, "具有", "独立的法人资格"⟩
theorem rule_b3f9693070ff_79 (e : Evidence) :
    review check_b3f9693070ff_79 e = .fulfilled ∨ review check_b3f9693070ff_79 e = .exercised ∨
      review check_b3f9693070ff_79 e = .prohibited ↔ occurred check_b3f9693070ff_79 e :=
  event_iff check_b3f9693070ff_79 e
example : tests check_b3f9693070ff_79 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第八十三条（节选）　非营利性民办学校收取费用、开展活动的资金往来，应当使用在有关主管部门备案的账户。
正向行为及其限定核对
-/
def check_b3f9693070ff_83 : Rule :=
  ⟨"非营利性民办学校收取费用、开展活动的资金往来，", .duty, none, "使用", "在有关主管部门备案的账户"⟩
theorem rule_b3f9693070ff_83 (e : Evidence) :
    review check_b3f9693070ff_83 e = .fulfilled ∨ review check_b3f9693070ff_83 e = .exercised ∨
      review check_b3f9693070ff_83 e = .prohibited ↔ occurred check_b3f9693070ff_83 e :=
  event_iff check_b3f9693070ff_83 e
example : tests check_b3f9693070ff_83 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第九条（节选）　广播、电视、报刊、网络等媒体应当宣传文明行为和文明行为促进工作，
正向行为及其限定核对
-/
def check_65c2a0754ffb_9 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", .duty, none, "宣传", "文明行为和文明行为促进工作"⟩
theorem rule_65c2a0754ffb_9 (e : Evidence) :
    review check_65c2a0754ffb_9 e = .fulfilled ∨ review check_65c2a0754ffb_9 e = .exercised ∨
      review check_65c2a0754ffb_9 e = .prohibited ↔ occurred check_65c2a0754ffb_9 e :=
  event_iff check_65c2a0754ffb_9 e
example : tests check_65c2a0754ffb_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第三十一条（节选）　国家机关、企业事业单位、社会组织应当实行文明行为促进工作目标责任制，
正向行为及其限定核对
-/
def check_65c2a0754ffb_31 : Rule :=
  ⟨"国家机关、企业事业单位、社会组织", .duty, none, "实行", "文明行为促进工作目标责任制"⟩
theorem rule_65c2a0754ffb_31 (e : Evidence) :
    review check_65c2a0754ffb_31 e = .fulfilled ∨ review check_65c2a0754ffb_31 e = .exercised ∨
      review check_65c2a0754ffb_31 e = .prohibited ↔ occurred check_65c2a0754ffb_31 e :=
  event_iff check_65c2a0754ffb_31 e
example : tests check_65c2a0754ffb_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第二十一条（节选）　建设工程不得破坏文物保护单位的历史风貌，
禁止行为与对象同案核对
-/
def check_7a8372014cb8_21 : Rule :=
  ⟨"建设工程", .ban, none, "破坏", "文物保护单位的历史风貌"⟩
theorem rule_7a8372014cb8_21 (e : Evidence) :
    review check_7a8372014cb8_21 e = .fulfilled ∨ review check_7a8372014cb8_21 e = .exercised ∨
      review check_7a8372014cb8_21 e = .prohibited ↔ occurred check_7a8372014cb8_21 e :=
  event_iff check_7a8372014cb8_21 e
example : tests check_7a8372014cb8_21 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第三十一条（节选）　常务委员会组成人员和列席人员发言，应当使用国家通用语言。
正向行为及其限定核对
-/
def check_875b7914b391_31 : Rule :=
  ⟨"常务委员会组成人员和列席人员发言，", .duty, none, "使用", "国家通用语言"⟩
theorem rule_875b7914b391_31 (e : Evidence) :
    review check_875b7914b391_31 e = .fulfilled ∨ review check_875b7914b391_31 e = .exercised ∨
      review check_875b7914b391_31 e = .prohibited ↔ occurred check_875b7914b391_31 e :=
  event_iff check_875b7914b391_31 e
example : tests check_875b7914b391_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第三十三条（节选）　常务委员会会议表决议案，可以采用无记名方式、举手方式或者其他方式。
可选行为及其限定核对
-/
def check_875b7914b391_33 : Rule :=
  ⟨"常务委员会会议表决议案，", .option, none, "采用", "无记名方式、举手方式或者其他方式"⟩
theorem rule_875b7914b391_33 (e : Evidence) :
    review check_875b7914b391_33 e = .fulfilled ∨ review check_875b7914b391_33 e = .exercised ∨
      review check_875b7914b391_33 e = .prohibited ↔ occurred check_875b7914b391_33 e :=
  event_iff check_875b7914b391_33 e
example : tests check_875b7914b391_33 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第七条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，应当协助各级人民政府及其有关部门、人民检察院、人民法院在各自职责范围内做好未成年人保护工作。
正向行为及其限定核对
-/
def check_061993441a02_7 : Rule :=
  ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，", .duty, none, "协助", "各级人民政府及其有关部门、人民检察院、人民法院在各自职责范围内做好未成年人保护工作"⟩
theorem rule_061993441a02_7 (e : Evidence) :
    review check_061993441a02_7 e = .fulfilled ∨ review check_061993441a02_7 e = .exercised ∨
      review check_061993441a02_7 e = .prohibited ↔ occurred check_061993441a02_7 e :=
  event_iff check_061993441a02_7 e
example : tests check_061993441a02_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第三十五条（节选）　各级机关应当承担社会责任，
正向行为及其限定核对
-/
def check_aee5d3896f66_35 : Rule :=
  ⟨"各级机关", .duty, none, "承担", "社会责任"⟩
theorem rule_aee5d3896f66_35 (e : Evidence) :
    review check_aee5d3896f66_35 e = .fulfilled ∨ review check_aee5d3896f66_35 e = .exercised ∨
      review check_aee5d3896f66_35 e = .prohibited ↔ occurred check_aee5d3896f66_35 e :=
  event_iff check_aee5d3896f66_35 e
example : tests check_aee5d3896f66_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第三十六条（节选）　档案馆公布和利用寄存的档案，应当征得档案所有者的同意。
正向行为及其限定核对
-/
def check_83290b3f8b79_36 : Rule :=
  ⟨"档案馆公布和利用寄存的档案，", .duty, none, "征得", "档案所有者的同意"⟩
theorem rule_83290b3f8b79_36 (e : Evidence) :
    review check_83290b3f8b79_36 e = .fulfilled ∨ review check_83290b3f8b79_36 e = .exercised ∨
      review check_83290b3f8b79_36 e = .prohibited ↔ occurred check_83290b3f8b79_36 e :=
  event_iff check_83290b3f8b79_36 e
example : tests check_83290b3f8b79_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第十四条（节选）　广播、电视、报刊、通信等信息传播媒体公开报道供各级人民政府和有关部门使用的气象预测信息，必须征得当地气象主管机构同意。
正向行为及其限定核对
-/
def check_eb56db333575_14 : Rule :=
  ⟨"广播、电视、报刊、通信等信息传播媒体公开报道供各级人民政府和有关部门使用的气象预测信息，", .duty, none, "征得", "当地气象主管机构同意"⟩
theorem rule_eb56db333575_14 (e : Evidence) :
    review check_eb56db333575_14 e = .fulfilled ∨ review check_eb56db333575_14 e = .exercised ∨
      review check_eb56db333575_14 e = .prohibited ↔ occurred check_eb56db333575_14 e :=
  event_iff check_eb56db333575_14 e
example : tests check_eb56db333575_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第四十一条（节选）　畜禽养殖场应当保证其畜禽粪污的综合利用或者无害化处理设施正常运行，
正向行为及其限定核对
-/
def check_1e405dbf05f4_41 : Rule :=
  ⟨"畜禽养殖场", .duty, none, "保证", "其畜禽粪污的综合利用或者无害化处理设施正常运行"⟩
theorem rule_1e405dbf05f4_41 (e : Evidence) :
    review check_1e405dbf05f4_41 e = .fulfilled ∨ review check_1e405dbf05f4_41 e = .exercised ∨
      review check_1e405dbf05f4_41 e = .prohibited ↔ occurred check_1e405dbf05f4_41 e :=
  event_iff check_1e405dbf05f4_41 e
example : tests check_1e405dbf05f4_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第七条（节选）　从事测绘活动，应当使用国家规定的测绘基准和测绘系统。
正向行为及其限定核对
-/
def check_4b2772e0d3f8_7 : Rule :=
  ⟨"从事测绘活动，", .duty, none, "使用", "国家规定的测绘基准和测绘系统"⟩
theorem rule_4b2772e0d3f8_7 (e : Evidence) :
    review check_4b2772e0d3f8_7 e = .fulfilled ∨ review check_4b2772e0d3f8_7 e = .exercised ∨
      review check_4b2772e0d3f8_7 e = .prohibited ↔ occurred check_4b2772e0d3f8_7 e :=
  event_iff check_4b2772e0d3f8_7 e
example : tests check_4b2772e0d3f8_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第十四条（节选）　建立全区性或者区域性地理信息系统，必须采用符合国家标准的基础地理信息数据。
正向行为及其限定核对
-/
def check_4b2772e0d3f8_14 : Rule :=
  ⟨"建立全区性或者区域性地理信息系统，", .duty, none, "采用", "符合国家标准的基础地理信息数据"⟩
theorem rule_4b2772e0d3f8_14 (e : Evidence) :
    review check_4b2772e0d3f8_14 e = .fulfilled ∨ review check_4b2772e0d3f8_14 e = .exercised ∨
      review check_4b2772e0d3f8_14 e = .prohibited ↔ occurred check_4b2772e0d3f8_14 e :=
  event_iff check_4b2772e0d3f8_14 e
example : tests check_4b2772e0d3f8_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第三十七条（节选）　从事地图编制的单位，应当依法取得相应的测绘资质。
正向行为及其限定核对
-/
def check_4b2772e0d3f8_37 : Rule :=
  ⟨"从事地图编制的单位，", .duty, (some "依法"), "取得", "相应的测绘资质"⟩
theorem rule_4b2772e0d3f8_37 (e : Evidence) :
    review check_4b2772e0d3f8_37 e = .fulfilled ∨ review check_4b2772e0d3f8_37 e = .exercised ∨
      review check_4b2772e0d3f8_37 e = .prohibited ↔ occurred check_4b2772e0d3f8_37 e :=
  event_iff check_4b2772e0d3f8_37 e
example : tests check_4b2772e0d3f8_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第十七条（节选）　具有湿地生态系统典型性、特殊保护意义、重要科学研究价值或者较高历史文化价值的湿地应当列入自治区级重要湿地名录。
正向行为及其限定核对
-/
def check_a1bf5b9fc344_17 : Rule :=
  ⟨"具有湿地生态系统典型性、特殊保护意义、重要科学研究价值或者较高历史文化价值的湿地", .duty, none, "列入", "自治区级重要湿地名录"⟩
theorem rule_a1bf5b9fc344_17 (e : Evidence) :
    review check_a1bf5b9fc344_17 e = .fulfilled ∨ review check_a1bf5b9fc344_17 e = .exercised ∨
      review check_a1bf5b9fc344_17 e = .prohibited ↔ occurred check_a1bf5b9fc344_17 e :=
  event_iff check_a1bf5b9fc344_17 e
example : tests check_a1bf5b9fc344_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第四十四条（节选）　湿地的保护、修复和管理情况，应当纳入领导干部自然资源资产离任审计。
正向行为及其限定核对
-/
def check_a1bf5b9fc344_44 : Rule :=
  ⟨"湿地的保护、修复和管理情况，", .duty, none, "纳入", "领导干部自然资源资产离任审计"⟩
theorem rule_a1bf5b9fc344_44 (e : Evidence) :
    review check_a1bf5b9fc344_44 e = .fulfilled ∨ review check_a1bf5b9fc344_44 e = .exercised ∨
      review check_a1bf5b9fc344_44 e = .prohibited ↔ occurred check_a1bf5b9fc344_44 e :=
  event_iff check_a1bf5b9fc344_44 e
example : tests check_a1bf5b9fc344_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第三十三条（节选）　露天煤矿应当加强生态环境保护，
正向行为及其限定核对
-/
def check_907ec407a9dd_33 : Rule :=
  ⟨"露天煤矿", .duty, none, "加强", "生态环境保护"⟩
theorem rule_907ec407a9dd_33 (e : Evidence) :
    review check_907ec407a9dd_33 e = .fulfilled ∨ review check_907ec407a9dd_33 e = .exercised ∨
      review check_907ec407a9dd_33 e = .prohibited ↔ occurred check_907ec407a9dd_33 e :=
  event_iff check_907ec407a9dd_33 e
example : tests check_907ec407a9dd_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第十七条（节选）　具备管道燃气供气条件的高层民用建筑，应当采用管道燃气供气。
正向行为及其限定核对
-/
def check_ef5ac17367ca_17 : Rule :=
  ⟨"具备管道燃气供气条件的高层民用建筑，", .duty, none, "采用", "管道燃气供气"⟩
theorem rule_ef5ac17367ca_17 (e : Evidence) :
    review check_ef5ac17367ca_17 e = .fulfilled ∨ review check_ef5ac17367ca_17 e = .exercised ∨
      review check_ef5ac17367ca_17 e = .prohibited ↔ occurred check_ef5ac17367ca_17 e :=
  event_iff check_ef5ac17367ca_17 e
example : tests check_ef5ac17367ca_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第四十四条（节选）　建设工程项目施工过程中应当保护项目现场周围生态环境，
正向行为及其限定核对
-/
def check_9dc84a2dd00b_44 : Rule :=
  ⟨"建设工程项目施工过程中", .duty, none, "保护", "项目现场周围生态环境"⟩
theorem rule_9dc84a2dd00b_44 (e : Evidence) :
    review check_9dc84a2dd00b_44 e = .fulfilled ∨ review check_9dc84a2dd00b_44 e = .exercised ∨
      review check_9dc84a2dd00b_44 e = .prohibited ↔ occurred check_9dc84a2dd00b_44 e :=
  event_iff check_9dc84a2dd00b_44 e
example : tests check_9dc84a2dd00b_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第六条（节选）　电信管理机构、环境保护部门、电信设施建设单位和新闻媒体应当做好电信设施安全、电磁辐射等相关知识的宣传和普及工作，
正向行为及其限定核对
-/
def check_4ec95f7c3ceb_6 : Rule :=
  ⟨"电信管理机构、环境保护部门、电信设施建设单位和新闻媒体", .duty, none, "做好", "电信设施安全、电磁辐射等相关知识的宣传和普及工作"⟩
theorem rule_4ec95f7c3ceb_6 (e : Evidence) :
    review check_4ec95f7c3ceb_6 e = .fulfilled ∨ review check_4ec95f7c3ceb_6 e = .exercised ∨
      review check_4ec95f7c3ceb_6 e = .prohibited ↔ occurred check_4ec95f7c3ceb_6 e :=
  event_iff check_4ec95f7c3ceb_6 e
example : tests check_4ec95f7c3ceb_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第二十五条（节选）　国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织应当加强社会心理服务建设，
正向行为及其限定核对
-/
def check_e2f459ca545e_25 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织", .duty, none, "加强", "社会心理服务建设"⟩
theorem rule_e2f459ca545e_25 (e : Evidence) :
    review check_e2f459ca545e_25 e = .fulfilled ∨ review check_e2f459ca545e_25 e = .exercised ∨
      review check_e2f459ca545e_25 e = .prohibited ↔ occurred check_e2f459ca545e_25 e :=
  event_iff check_e2f459ca545e_25 e
example : tests check_e2f459ca545e_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第四十一条（节选）　法律援助机构、律师事务所、司法鉴定机构、基层法律服务所等法律服务机构、各类评估机构以及公益慈善类、城乡社区服务类社会组织，应当依法提供矛盾纠纷调解服务或者参与矛盾纠纷调解工作。
正向行为及其限定核对
-/
def check_e2f459ca545e_41 : Rule :=
  ⟨"法律援助机构、律师事务所、司法鉴定机构、基层法律服务所等法律服务机构、各类评估机构以及公益慈善类、城乡社区服务类社会组织，", .duty, (some "依法"), "提供", "矛盾纠纷调解服务或者参与矛盾纠纷调解工作"⟩
theorem rule_e2f459ca545e_41 (e : Evidence) :
    review check_e2f459ca545e_41 e = .fulfilled ∨ review check_e2f459ca545e_41 e = .exercised ∨
      review check_e2f459ca545e_41 e = .prohibited ↔ occurred check_e2f459ca545e_41 e :=
  event_iff check_e2f459ca545e_41 e
example : tests check_e2f459ca545e_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第四条（节选）　国家机关、人民团体、企业事业单位和社会各界应当结合各自实际开展社会科学普及活动。
正向行为及其限定核对
-/
def check_2b2d1807d4ea_4 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和社会各界", .duty, none, "结合", "各自实际开展社会科学普及活动"⟩
theorem rule_2b2d1807d4ea_4 (e : Evidence) :
    review check_2b2d1807d4ea_4 e = .fulfilled ∨ review check_2b2d1807d4ea_4 e = .exercised ∨
      review check_2b2d1807d4ea_4 e = .prohibited ↔ occurred check_2b2d1807d4ea_4 e :=
  event_iff check_2b2d1807d4ea_4 e
example : tests check_2b2d1807d4ea_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第二十九条（节选）　自治区人民政府应当加强技术转移转化综合服务平台建设，
正向行为及其限定核对
-/
def check_455e1f8db19a_29 : Rule :=
  ⟨"自治区人民政府", .duty, none, "加强", "技术转移转化综合服务平台建设"⟩
theorem rule_455e1f8db19a_29 (e : Evidence) :
    review check_455e1f8db19a_29 e = .fulfilled ∨ review check_455e1f8db19a_29 e = .exercised ∨
      review check_455e1f8db19a_29 e = .prohibited ↔ occurred check_455e1f8db19a_29 e :=
  event_iff check_455e1f8db19a_29 e
example : tests check_455e1f8db19a_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第四条（节选）　筑牢祖国北疆安全稳定屏障，应当贯彻总体国家安全观，
正向行为及其限定核对
-/
def check_18b607b76238_4 : Rule :=
  ⟨"筑牢祖国北疆安全稳定屏障，", .duty, none, "贯彻", "总体国家安全观"⟩
theorem rule_18b607b76238_4 (e : Evidence) :
    review check_18b607b76238_4 e = .fulfilled ∨ review check_18b607b76238_4 e = .exercised ∨
      review check_18b607b76238_4 e = .prohibited ↔ occurred check_18b607b76238_4 e :=
  event_iff check_18b607b76238_4 e
example : tests check_18b607b76238_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第八十四条（节选）　筑牢祖国北疆安全稳定屏障工作应当实行领导责任制和目标责任考核制，
正向行为及其限定核对
-/
def check_18b607b76238_84 : Rule :=
  ⟨"筑牢祖国北疆安全稳定屏障工作", .duty, none, "实行", "领导责任制和目标责任考核制"⟩
theorem rule_18b607b76238_84 (e : Evidence) :
    review check_18b607b76238_84 e = .fulfilled ∨ review check_18b607b76238_84 e = .exercised ∨
      review check_18b607b76238_84 e = .prohibited ↔ occurred check_18b607b76238_84 e :=
  event_iff check_18b607b76238_84 e
example : tests check_18b607b76238_84 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第二十九条（节选）　广播、电视、报刊、互联网等媒体应当宣传红十字会开展的人道救助活动，
正向行为及其限定核对
-/
def check_6d56e5c5938b_29 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体", .duty, none, "宣传", "红十字会开展的人道救助活动"⟩
theorem rule_6d56e5c5938b_29 (e : Evidence) :
    review check_6d56e5c5938b_29 e = .fulfilled ∨ review check_6d56e5c5938b_29 e = .exercised ∨
      review check_6d56e5c5938b_29 e = .prohibited ↔ occurred check_6d56e5c5938b_29 e :=
  event_iff check_6d56e5c5938b_29 e
example : tests check_6d56e5c5938b_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第六条（节选）　苏木、乡镇人民政府应当设立统计工作站或者专职统计人员，
正向行为及其限定核对
-/
def check_1ff5b670963e_6 : Rule :=
  ⟨"苏木、乡镇人民政府", .duty, none, "设立", "统计工作站或者专职统计人员"⟩
theorem rule_1ff5b670963e_6 (e : Evidence) :
    review check_1ff5b670963e_6 e = .fulfilled ∨ review check_1ff5b670963e_6 e = .exercised ∨
      review check_1ff5b670963e_6 e = .prohibited ↔ occurred check_1ff5b670963e_6 e :=
  event_iff check_1ff5b670963e_6 e
example : tests check_1ff5b670963e_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第九条（节选）　任何单位和个人都应当依法履行节水义务，
正向行为及其限定核对
-/
def check_ca4ab8dafed7_9 : Rule :=
  ⟨"任何单位和个人都", .duty, (some "依法"), "履行", "节水义务"⟩
theorem rule_ca4ab8dafed7_9 (e : Evidence) :
    review check_ca4ab8dafed7_9 e = .fulfilled ∨ review check_ca4ab8dafed7_9 e = .exercised ∨
      review check_ca4ab8dafed7_9 e = .prohibited ↔ occurred check_ca4ab8dafed7_9 e :=
  event_iff check_ca4ab8dafed7_9 e
example : tests check_ca4ab8dafed7_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第三十七条（节选）　水上娱乐、游泳场馆、高尔夫球场和人工滑雪场等高耗水服务业经营场所应当采用一水多用、循环用水等节水技术，
正向行为及其限定核对
-/
def check_ca4ab8dafed7_37 : Rule :=
  ⟨"水上娱乐、游泳场馆、高尔夫球场和人工滑雪场等高耗水服务业经营场所", .duty, none, "采用", "一水多用、循环用水等节水技术"⟩
theorem rule_ca4ab8dafed7_37 (e : Evidence) :
    review check_ca4ab8dafed7_37 e = .fulfilled ∨ review check_ca4ab8dafed7_37 e = .exercised ∨
      review check_ca4ab8dafed7_37 e = .prohibited ↔ occurred check_ca4ab8dafed7_37 e :=
  event_iff check_ca4ab8dafed7_37 e
example : tests check_ca4ab8dafed7_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第十八条（节选）　苏木、乡、民族乡、镇人民代表大会举行会议，应当使用国家通用语言文字。
正向行为及其限定核对
-/
def check_5f6b287f57d4_18 : Rule :=
  ⟨"苏木、乡、民族乡、镇人民代表大会举行会议，", .duty, none, "使用", "国家通用语言文字"⟩
theorem rule_5f6b287f57d4_18 (e : Evidence) :
    review check_5f6b287f57d4_18 e = .fulfilled ∨ review check_5f6b287f57d4_18 e = .exercised ∨
      review check_5f6b287f57d4_18 e = .prohibited ↔ occurred check_5f6b287f57d4_18 e :=
  event_iff check_5f6b287f57d4_18 e
example : tests check_5f6b287f57d4_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第三十条（节选）　禁止非法占用草原或者擅自改变草原用途，
禁止行为明示修饰语核对
-/
def check_0a9b6a3c3d84_30 : Rule :=
  ⟨"", .ban, (some "非法"), "占用", "草原或者擅自改变草原用途"⟩
theorem rule_0a9b6a3c3d84_30 (e : Evidence) :
    review check_0a9b6a3c3d84_30 e = .fulfilled ∨ review check_0a9b6a3c3d84_30 e = .exercised ∨
      review check_0a9b6a3c3d84_30 e = .prohibited ↔ occurred check_0a9b6a3c3d84_30 e :=
  event_iff check_0a9b6a3c3d84_30 e
example : tests check_0a9b6a3c3d84_30 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第十三条（节选）　出租汽车计价器、水表、电能表、燃气表、热能表等用于贸易结算的计量器具，未经法定或者授权的计量检定机构检定合格，不得安装使用。
禁止行为与对象同案核对
-/
def check_67c8054eef66_13 : Rule :=
  ⟨"出租汽车计价器、水表、电能表、燃气表、热能表等用于贸易结算的计量器具，未经法定或者授权的计量检定机构检定合格，", .ban, none, "安装", "使用"⟩
theorem rule_67c8054eef66_13 (e : Evidence) :
    review check_67c8054eef66_13 e = .fulfilled ∨ review check_67c8054eef66_13 e = .exercised ∨
      review check_67c8054eef66_13 e = .prohibited ↔ occurred check_67c8054eef66_13 e :=
  event_iff check_67c8054eef66_13 e
example : tests check_67c8054eef66_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第二十条（节选）　收到书面报告的地震工作主管部门或者机构应当进行登记并出具接收凭证。
正向行为及其限定核对
-/
def check_92768b507d8b_20 : Rule :=
  ⟨"收到书面报告的地震工作主管部门或者机构", .duty, none, "进行", "登记并出具接收凭证"⟩
theorem rule_92768b507d8b_20 (e : Evidence) :
    review check_92768b507d8b_20 e = .fulfilled ∨ review check_92768b507d8b_20 e = .exercised ∨
      review check_92768b507d8b_20 e = .prohibited ↔ occurred check_92768b507d8b_20 e :=
  event_iff check_92768b507d8b_20 e
example : tests check_92768b507d8b_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第三十五条（节选）　进行非物质文化遗产调查，应当征得调查对象的同意，
正向行为及其限定核对
-/
def check_6aff1fe5dfaf_35 : Rule :=
  ⟨"进行非物质文化遗产调查，", .duty, none, "征得", "调查对象的同意"⟩
theorem rule_6aff1fe5dfaf_35 (e : Evidence) :
    review check_6aff1fe5dfaf_35 e = .fulfilled ∨ review check_6aff1fe5dfaf_35 e = .exercised ∨
      review check_6aff1fe5dfaf_35 e = .prohibited ↔ occurred check_6aff1fe5dfaf_35 e :=
  event_iff check_6aff1fe5dfaf_35 e
example : tests check_6aff1fe5dfaf_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第四十三条（节选）　广播、电视、报刊、互联网等媒体应当宣传非物质文化遗产保护工作，
正向行为及其限定核对
-/
def check_6aff1fe5dfaf_43 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体", .duty, none, "宣传", "非物质文化遗产保护工作"⟩
theorem rule_6aff1fe5dfaf_43 (e : Evidence) :
    review check_6aff1fe5dfaf_43 e = .fulfilled ∨ review check_6aff1fe5dfaf_43 e = .exercised ∨
      review check_6aff1fe5dfaf_43 e = .prohibited ↔ occurred check_6aff1fe5dfaf_43 e :=
  event_iff check_6aff1fe5dfaf_43 e
example : tests check_6aff1fe5dfaf_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第四十二条（节选）　国家机关、人民团体、企业事业单位、社会组织应当利用革命文物开展党史学习教育、革命传统教育、爱国主义教育和民族团结进步教育。
正向行为及其限定核对
-/
def check_2076cf565ee9_42 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位、社会组织", .duty, none, "利用", "革命文物开展党史学习教育、革命传统教育、爱国主义教育和民族团结进步教育"⟩
theorem rule_2076cf565ee9_42 (e : Evidence) :
    review check_2076cf565ee9_42 e = .fulfilled ∨ review check_2076cf565ee9_42 e = .exercised ∨
      review check_2076cf565ee9_42 e = .prohibited ↔ occurred check_2076cf565ee9_42 e :=
  event_iff check_2076cf565ee9_42 e
example : tests check_2076cf565ee9_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第二十五条（节选）　食品小作坊对新投产或者改变生产工艺后生产的食品，应当委托有资质的检验机构进行全项检验，
正向行为及其限定核对
-/
def check_0c1b0e5c5225_25 : Rule :=
  ⟨"食品小作坊对新投产或者改变生产工艺后生产的食品，", .duty, none, "委托", "有资质的检验机构进行全项检验"⟩
theorem rule_0c1b0e5c5225_25 (e : Evidence) :
    review check_0c1b0e5c5225_25 e = .fulfilled ∨ review check_0c1b0e5c5225_25 e = .exercised ∨
      review check_0c1b0e5c5225_25 e = .prohibited ↔ occurred check_0c1b0e5c5225_25 e :=
  event_iff check_0c1b0e5c5225_25 e
example : tests check_0c1b0e5c5225_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第十六条（节选）　受让经营权的期限届满或者经营期限届满时，应当保持高速公路处于良好的技术状态，
正向行为及其限定核对
-/
def check_3e52f676acb8_16 : Rule :=
  ⟨"受让经营权的期限届满或者经营期限届满时，", .duty, none, "保持", "高速公路处于良好的技术状态"⟩
theorem rule_3e52f676acb8_16 (e : Evidence) :
    review check_3e52f676acb8_16 e = .fulfilled ∨ review check_3e52f676acb8_16 e = .exercised ∨
      review check_3e52f676acb8_16 e = .prohibited ↔ occurred check_3e52f676acb8_16 e :=
  event_iff check_3e52f676acb8_16 e
example : tests check_3e52f676acb8_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第十二条（节选）　任何组织和个人都应当保护黑土地，
正向行为及其限定核对
-/
def check_25dcaf5699e7_12 : Rule :=
  ⟨"任何组织和个人都", .duty, none, "保护", "黑土地"⟩
theorem rule_25dcaf5699e7_12 (e : Evidence) :
    review check_25dcaf5699e7_12 e = .fulfilled ∨ review check_25dcaf5699e7_12 e = .exercised ∨
      review check_25dcaf5699e7_12 e = .prohibited ↔ occurred check_25dcaf5699e7_12 e :=
  event_iff check_25dcaf5699e7_12 e
example : tests check_25dcaf5699e7_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
