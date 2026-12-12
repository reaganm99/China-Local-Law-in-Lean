import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第三条（节选）　保税区发展规划应当与保税区邻近岸线规划相衔接，
衔接关系核对
-/
def check_c92b2b524862_3 : Rule := ⟨"保税区发展规划", .relation, "与", "保税区邻近岸线规划", "相衔接"⟩
theorem rule_c92b2b524862_3 (e : Evidence) :
    review check_c92b2b524862_3 e = .met ↔ fulfilled check_c92b2b524862_3 e :=
  met_iff check_c92b2b524862_3 e
example : tests check_c92b2b524862_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第八条（节选）　市人民政府有关部门、高新区管理委员会及高新区所在地有关区人民政府应当按照公开、公正、公平的原则，为在高新区从事创新、创业活动的组织和个人提供优质、高效、便捷的服务。
遵照依据核对
-/
def check_97021d2cfcef_8 : Rule := ⟨"市人民政府有关部门、高新区管理委员会及高新区所在地有关区人民政府", .source, "按照", "公开、公正、公平的原则", "为在高新区从事创新、创业活动的组织和个人提供优质、高效、便捷的服务"⟩
theorem rule_97021d2cfcef_8 (e : Evidence) :
    review check_97021d2cfcef_8 e = .met ↔ fulfilled check_97021d2cfcef_8 e :=
  met_iff check_97021d2cfcef_8 e
example : tests check_97021d2cfcef_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第七条（节选）　联名提出的，领衔代表应当采取适当方式，使参加联名的代表了解建议、批评和意见的内容。
明示途径核对
-/
def check_254a9fbecb2d_7 : Rule := ⟨"联名提出的，领衔代表", .means, "采取", "适当方式", "使参加联名的代表了解建议、批评和意见的内容"⟩
theorem rule_254a9fbecb2d_7 (e : Evidence) :
    review check_254a9fbecb2d_7 e = .met ↔ fulfilled check_254a9fbecb2d_7 e :=
  met_iff check_254a9fbecb2d_7 e
example : tests check_254a9fbecb2d_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第十八条（节选）　市和县（市）、区人民政府应当根据规划加强信息产业基地和信息产业园区建设。
遵照依据核对
-/
def check_ee8ab006d478_18 : Rule := ⟨"市和县（市）、区人民政府", .source, "根据", "规划", "加强信息产业基地和信息产业园区建设"⟩
theorem rule_ee8ab006d478_18 (e : Evidence) :
    review check_ee8ab006d478_18 e = .met ↔ fulfilled check_ee8ab006d478_18 e :=
  met_iff check_ee8ab006d478_18 e
example : tests check_ee8ab006d478_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第三十条（节选）　教育科研、医疗卫生、就业和社会保障、金融保险等社会公共服务组织，应当根据本单位实际情况，充分应用信息技术，
遵照依据核对
-/
def check_ee8ab006d478_30 : Rule := ⟨"教育科研、医疗卫生、就业和社会保障、金融保险等社会公共服务组织，", .source, "根据", "本单位实际情况", "充分应用信息技术"⟩
theorem rule_ee8ab006d478_30 (e : Evidence) :
    review check_ee8ab006d478_30 e = .met ↔ fulfilled check_ee8ab006d478_30 e :=
  met_iff check_ee8ab006d478_30 e
example : tests check_ee8ab006d478_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第二十八条（节选）　报刊、广播电视等新闻媒体和互联网信息服务平台应当通过宣传报道全民阅读活动、开设全民阅读专题栏目（节目）、推荐介绍优秀读物、普及阅读知识等途径，提供全民阅读信息服务，
明示途径核对
-/
def check_5d7c07634606_28 : Rule := ⟨"报刊、广播电视等新闻媒体和互联网信息服务平台", .means, "通过", "宣传报道全民阅读活动、开设全民阅读专题栏目（节目）、推荐介绍优秀读物、普及阅读知识等途径", "提供全民阅读信息服务"⟩
theorem rule_5d7c07634606_28 (e : Evidence) :
    review check_5d7c07634606_28 e = .met ↔ fulfilled check_5d7c07634606_28 e :=
  met_iff check_5d7c07634606_28 e
example : tests check_5d7c07634606_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第四条（节选）　公共汽车客运行业的发展，应当与经济发展、城乡建设、环境保护和人民生活水平相适应，
适应关系核对
-/
def check_0c395085d9ab_4 : Rule := ⟨"公共汽车客运行业的发展，", .relation, "与", "经济发展、城乡建设、环境保护和人民生活水平", "相适应"⟩
theorem rule_0c395085d9ab_4 (e : Evidence) :
    review check_0c395085d9ab_4 e = .met ↔ fulfilled check_0c395085d9ab_4 e :=
  met_iff check_0c395085d9ab_4 e
example : tests check_0c395085d9ab_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第十八条（节选）　回收、运输再生资源应当通过捆扎、覆盖、围挡等方式，保持车辆整洁，
明示途径核对
-/
def check_d560f8826a40_18 : Rule := ⟨"回收、运输再生资源", .means, "通过", "捆扎、覆盖、围挡等方式", "保持车辆整洁"⟩
theorem rule_d560f8826a40_18 (e : Evidence) :
    review check_d560f8826a40_18 e = .met ↔ fulfilled check_d560f8826a40_18 e :=
  met_iff check_d560f8826a40_18 e
example : tests check_d560f8826a40_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第九条（节选）　市和县（市）、区林业行政主管部门应当根据农村绿化规划制定分期实施计划，具体落实农村绿化规划。
遵照依据核对
-/
def check_c6b6ef9adba5_9 : Rule := ⟨"市和县（市）、区林业行政主管部门", .source, "根据", "农村绿化规划制定分期实施计划", "具体落实农村绿化规划"⟩
theorem rule_c6b6ef9adba5_9 (e : Evidence) :
    review check_c6b6ef9adba5_9 e = .met ↔ fulfilled check_c6b6ef9adba5_9 e :=
  met_iff check_c6b6ef9adba5_9 e
example : tests check_c6b6ef9adba5_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第六条（节选）　出租汽车行业协会应当根据协会章程，加强行业自律和沟通协调，
遵照依据核对
-/
def check_3235b669d0ec_6 : Rule := ⟨"出租汽车行业协会", .source, "根据", "协会章程", "加强行业自律和沟通协调"⟩
theorem rule_3235b669d0ec_6 (e : Evidence) :
    review check_3235b669d0ec_6 e = .met ↔ fulfilled check_3235b669d0ec_6 e :=
  met_iff check_3235b669d0ec_6 e
example : tests check_3235b669d0ec_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第九条（节选）　出租汽车管理机构应当根据出租汽车经营者取得的出租汽车营运权数量，每车核发出租汽车营运权证，
遵照依据核对
-/
def check_3235b669d0ec_9 : Rule := ⟨"出租汽车管理机构", .source, "根据", "出租汽车经营者取得的出租汽车营运权数量", "每车核发出租汽车营运权证"⟩
theorem rule_3235b669d0ec_9 (e : Evidence) :
    review check_3235b669d0ec_9 e = .met ↔ fulfilled check_3235b669d0ec_9 e :=
  met_iff check_3235b669d0ec_9 e
example : tests check_3235b669d0ec_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第三十二条（节选）　价格主管部门应当采取听证会等形式，公开征求意见，
明示途径核对
-/
def check_3235b669d0ec_32 : Rule := ⟨"价格主管部门", .means, "采取", "听证会等形式", "公开征求意见"⟩
theorem rule_3235b669d0ec_32 (e : Evidence) :
    review check_3235b669d0ec_32 e = .met ↔ fulfilled check_3235b669d0ec_32 e :=
  met_iff check_3235b669d0ec_32 e
example : tests check_3235b669d0ec_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第十条（节选）　市人民政府年度规章制定工作计划中的项目，应当与常务委员会的立法规划项目库和年度立法计划相衔接。
衔接关系核对
-/
def check_ff1c158752a9_10 : Rule := ⟨"市人民政府年度规章制定工作计划中的项目，", .relation, "与", "常务委员会的立法规划项目库和年度立法计划", "相衔接"⟩
theorem rule_ff1c158752a9_10 (e : Evidence) :
    review check_ff1c158752a9_10 e = .met ↔ fulfilled check_ff1c158752a9_10 e :=
  met_iff check_ff1c158752a9_10 e
example : tests check_ff1c158752a9_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第三十一条（节选）　市和区（县、市）人民政府应当按照历史文化街区保护规划，统筹运用城市更新等措施，
遵照依据核对
-/
def check_584f3ba643b1_31 : Rule := ⟨"市和区（县、市）人民政府", .source, "按照", "历史文化街区保护规划", "统筹运用城市更新等措施"⟩
theorem rule_584f3ba643b1_31 (e : Evidence) :
    review check_584f3ba643b1_31 e = .met ↔ fulfilled check_584f3ba643b1_31 e :=
  met_iff check_584f3ba643b1_31 e
example : tests check_584f3ba643b1_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文节选
第七条（节选）　古树名木主管部门应当按照相关规定，对保护古树名木有突出贡献的单位和个人给予褒扬激励。
遵照依据核对
-/
def check_e3bf2e6c2ac3_7 : Rule := ⟨"古树名木主管部门", .source, "按照", "相关规定", "对保护古树名木有突出贡献的单位和个人给予褒扬激励"⟩
theorem rule_e3bf2e6c2ac3_7 (e : Evidence) :
    review check_e3bf2e6c2ac3_7 e = .met ↔ fulfilled check_e3bf2e6c2ac3_7 e :=
  met_iff check_e3bf2e6c2ac3_7 e
example : tests check_e3bf2e6c2ac3_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第二十二条（节选）　市、县（市）、镇（乡）人民政府应当根据国土空间总体规划编制近期保护和建设规划，
遵照依据核对
-/
def check_b3a1bd18e58b_22 : Rule := ⟨"市、县（市）、镇（乡）人民政府", .source, "根据", "国土空间总体规划", "编制近期保护和建设规划"⟩
theorem rule_b3a1bd18e58b_22 (e : Evidence) :
    review check_b3a1bd18e58b_22 e = .met ↔ fulfilled check_b3a1bd18e58b_22 e :=
  met_iff check_b3a1bd18e58b_22 e
example : tests check_b3a1bd18e58b_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第三十七条（节选）　市、县（市）自然资源和规划主管部门应当依据详细规划进行规划许可管理；
遵照依据核对
-/
def check_b3a1bd18e58b_37 : Rule := ⟨"市、县（市）自然资源和规划主管部门", .source, "依据", "详细规划", "进行规划许可管理"⟩
theorem rule_b3a1bd18e58b_37 (e : Evidence) :
    review check_b3a1bd18e58b_37 e = .met ↔ fulfilled check_b3a1bd18e58b_37 e :=
  met_iff check_b3a1bd18e58b_37 e
example : tests check_b3a1bd18e58b_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第十四条（节选）　镇（乡）人民政府、街道办事处应当通过互联网政务媒体、设立公示牌、发放联系卡等方式，公布网格名称、区域范围、监督电话和网格长、专职网格员、网格指导员姓名、联系方式、工作职责等信息。
明示途径核对
-/
def check_17b46ae77474_14 : Rule := ⟨"镇（乡）人民政府、街道办事处", .means, "通过", "互联网政务媒体、设立公示牌、发放联系卡等方式", "公布网格名称、区域范围、监督电话和网格长、专职网格员、网格指导员姓名、联系方式、工作职责等信息"⟩
theorem rule_17b46ae77474_14 (e : Evidence) :
    review check_17b46ae77474_14 e = .met ↔ fulfilled check_17b46ae77474_14 e :=
  met_iff check_17b46ae77474_14 e
example : tests check_17b46ae77474_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第十四条（节选）　工业园区等易污染重点区域和其他有条件的区域应当按照污水防治要求，实施初期雨水收集和处理，
遵照依据核对
-/
def check_6ce645655e0c_14 : Rule := ⟨"工业园区等易污染重点区域和其他有条件的区域", .source, "按照", "污水防治要求", "实施初期雨水收集和处理"⟩
theorem rule_6ce645655e0c_14 (e : Evidence) :
    review check_6ce645655e0c_14 e = .met ↔ fulfilled check_6ce645655e0c_14 e :=
  met_iff check_6ce645655e0c_14 e
example : tests check_6ce645655e0c_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第二十三条（节选）　公共空间类更新项目应当按照应急避难场所建设要求，对相关公共设施、场地等进行改造、调整，
遵照依据核对
-/
def check_f29068d5e79f_23 : Rule := ⟨"公共空间类更新项目", .source, "按照", "应急避难场所建设要求", "对相关公共设施、场地等进行改造、调整"⟩
theorem rule_f29068d5e79f_23 (e : Evidence) :
    review check_f29068d5e79f_23 e = .met ↔ fulfilled check_f29068d5e79f_23 e :=
  met_iff check_f29068d5e79f_23 e
example : tests check_f29068d5e79f_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第十六条（节选）　基层医疗卫生机构和相关专业公共卫生机构应当根据本地实际，围绕重点人群、重点疾病，
遵照依据核对
-/
def check_13ec7d6d111d_16 : Rule := ⟨"基层医疗卫生机构和相关专业公共卫生机构", .source, "根据", "本地实际", "围绕重点人群、重点疾病"⟩
theorem rule_13ec7d6d111d_16 (e : Evidence) :
    review check_13ec7d6d111d_16 e = .met ↔ fulfilled check_13ec7d6d111d_16 e :=
  met_iff check_13ec7d6d111d_16 e
example : tests check_13ec7d6d111d_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第三十条（节选）　石油化工以及生产、使用和储存挥发性有机溶剂的企业在计划维修、检修过程中，应当按照环境保护主管部门的规定，对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制。
遵照依据核对
-/
def check_32273f68a95a_30 : Rule := ⟨"石油化工以及生产、使用和储存挥发性有机溶剂的企业在计划维修、检修过程中，", .source, "按照", "环境保护主管部门的规定", "对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制"⟩
theorem rule_32273f68a95a_30 (e : Evidence) :
    review check_32273f68a95a_30 e = .met ↔ fulfilled check_32273f68a95a_30 e :=
  met_iff check_32273f68a95a_30 e
example : tests check_32273f68a95a_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第六条（节选）　市和县（市）区人民政府应当根据学前教育布局专项规划，合理布局并适时调整学前教育机构的规模和标准，
遵照依据核对
-/
def check_7fec29b3729d_6 : Rule := ⟨"市和县（市）区人民政府", .source, "根据", "学前教育布局专项规划", "合理布局并适时调整学前教育机构的规模和标准"⟩
theorem rule_7fec29b3729d_6 (e : Evidence) :
    review check_7fec29b3729d_6 e = .met ↔ fulfilled check_7fec29b3729d_6 e :=
  met_iff check_7fec29b3729d_6 e
example : tests check_7fec29b3729d_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第五条（节选）　学校对学生负有安全教育、管理和保护的责任，应当按照学生不同年龄的生理、心理以及教育特点，建立和完善学校安全管理制度。
遵照依据核对
-/
def check_d0bbd11e06a9_5 : Rule := ⟨"学校对学生负有安全教育、管理和保护的责任，", .source, "按照", "学生不同年龄的生理、心理以及教育特点", "建立和完善学校安全管理制度"⟩
theorem rule_d0bbd11e06a9_5 (e : Evidence) :
    review check_d0bbd11e06a9_5 e = .met ↔ fulfilled check_d0bbd11e06a9_5 e :=
  met_iff check_d0bbd11e06a9_5 e
example : tests check_d0bbd11e06a9_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第十九条（节选）　体育教师和学生应当按照体育运动规律和有关项目规则开展体育活动。
遵照依据核对
-/
def check_d0bbd11e06a9_19 : Rule := ⟨"体育教师和学生", .source, "按照", "体育运动规律和有关项目规则", "开展体育活动"⟩
theorem rule_d0bbd11e06a9_19 (e : Evidence) :
    review check_d0bbd11e06a9_19 e = .met ↔ fulfilled check_d0bbd11e06a9_19 e :=
  met_iff check_d0bbd11e06a9_19 e
example : tests check_d0bbd11e06a9_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第三十条（节选）　发生学生伤害事故，造成学生人身损害的，应当依照法律法规关于侵权责任认定的相关规定，
遵照依据核对
-/
def check_d0bbd11e06a9_30 : Rule := ⟨"发生学生伤害事故，造成学生人身损害的，", .source, "依照", "法律法规关于侵权责任", "认定的相关规定"⟩
theorem rule_d0bbd11e06a9_30 (e : Evidence) :
    review check_d0bbd11e06a9_30 e = .met ↔ fulfilled check_d0bbd11e06a9_30 e :=
  met_iff check_d0bbd11e06a9_30 e
example : tests check_d0bbd11e06a9_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第六条（节选）　宗教活动场所的筹备设立和登记，应当依照《宗教事务条例》《浙江省宗教事务条例》的规定办理。
遵照依据核对
-/
def check_674c77bc9eb8_6 : Rule := ⟨"宗教活动场所的筹备设立和登记，", .source, "依照", "《宗教事务条例》《浙江省宗教事务条例》的规定", "办理"⟩
theorem rule_674c77bc9eb8_6 (e : Evidence) :
    review check_674c77bc9eb8_6 e = .met ↔ fulfilled check_674c77bc9eb8_6 e :=
  met_iff check_674c77bc9eb8_6 e
example : tests check_674c77bc9eb8_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第四十七条（节选）　从事生活垃圾经营性清扫、收集、运输、处置的环境卫生专业服务单位，应当按照国家有关规定，取得生活垃圾经营性清扫、收集、运输、处置服务许可证。
遵照依据核对
-/
def check_df9634484fae_47 : Rule := ⟨"从事生活垃圾经营性清扫、收集、运输、处置的环境卫生专业服务单位，", .source, "按照", "国家有关规定", "取得生活垃圾经营性清扫、收集、运输、处置服务许可证"⟩
theorem rule_df9634484fae_47 (e : Evidence) :
    review check_df9634484fae_47 e = .met ↔ fulfilled check_df9634484fae_47 e :=
  met_iff check_df9634484fae_47 e
example : tests check_df9634484fae_47 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第二十六条（节选）　城市道路挖掘施工年度计划应当按照城市道路挖掘申报情况以及城市道路设施养护和维修需要，制定并公布。
遵照依据核对
-/
def check_d9814042bbfa_26 : Rule := ⟨"城市道路挖掘施工年度计划", .source, "按照", "城市道路挖掘申报情况以及城市道路设施养护和维修需要", "制定并公布"⟩
theorem rule_d9814042bbfa_26 (e : Evidence) :
    review check_d9814042bbfa_26 e = .met ↔ fulfilled check_d9814042bbfa_26 e :=
  met_iff check_d9814042bbfa_26 e
example : tests check_d9814042bbfa_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第十三条（节选）　建设单位应当按照国家和省、市有关规定，推行装配式建筑、全装修房建造方式，
遵照依据核对
-/
def check_4308aac2db1e_13 : Rule := ⟨"建设单位", .source, "按照", "国家和省、市有关规定", "推行装配式建筑、全装修房建造方式"⟩
theorem rule_4308aac2db1e_13 (e : Evidence) :
    review check_4308aac2db1e_13 e = .met ↔ fulfilled check_4308aac2db1e_13 e :=
  met_iff check_4308aac2db1e_13 e
example : tests check_4308aac2db1e_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第十四条（节选）　市民政部门应当通过制定异地公开募捐合作协议示范文本等方式，为慈善组织提供指导和服务。
明示途径核对
-/
def check_f432637d663b_14 : Rule := ⟨"市民政部门", .means, "通过", "制定异地公开募捐合作协议示范文本等方式", "为慈善组织提供指导和服务"⟩
theorem rule_f432637d663b_14 (e : Evidence) :
    review check_f432637d663b_14 e = .met ↔ fulfilled check_f432637d663b_14 e :=
  met_iff check_f432637d663b_14 e
example : tests check_f432637d663b_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第二十六条（节选）　慈城古县城内的沿街广告、标识、标志及店铺的招牌、门面装修、照明灯具和光色应当与古县城风貌相协调，
协调关系核对
-/
def check_8d7238f19493_26 : Rule := ⟨"慈城古县城内的沿街广告、标识、标志及店铺的招牌、门面装修、照明灯具和光色", .relation, "与", "古县城风貌", "相协调"⟩
theorem rule_8d7238f19493_26 (e : Evidence) :
    review check_8d7238f19493_26 e = .met ↔ fulfilled check_8d7238f19493_26 e :=
  met_iff check_8d7238f19493_26 e
example : tests check_8d7238f19493_26 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第三十二条（节选）　市和区（县、市）各行业主管部门应当通过政策支持、供需对接、案例推广等多种方式，支持企业开展人工智能与产业融合等创新场景应用，
明示途径核对
-/
def check_17a0f069791d_32 : Rule := ⟨"市和区（县、市）各行业主管部门", .means, "通过", "政策支持、供需对接、案例推广等多种方式", "支持企业开展人工智能与产业融合等创新场景应用"⟩
theorem rule_17a0f069791d_32 (e : Evidence) :
    review check_17a0f069791d_32 e = .met ↔ fulfilled check_17a0f069791d_32 e :=
  met_iff check_17a0f069791d_32 e
example : tests check_17a0f069791d_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第二十三条（节选）　报刊杂志、广播电视、网络等新闻媒体和户外广告公共设施经营管理单位应当通过开办文明行为宣传栏目、专题节目和刊登、播出文明行为公益广告等形式，开展文明行为宣传教育活动。
明示途径核对
-/
def check_c76c2ac3b521_23 : Rule := ⟨"报刊杂志、广播电视、网络等新闻媒体和户外广告公共设施经营管理单位", .means, "通过", "开办文明行为宣传栏目、专题节目和刊登、播出文明行为公益广告等形式", "开展文明行为宣传教育活动"⟩
theorem rule_c76c2ac3b521_23 (e : Evidence) :
    review check_c76c2ac3b521_23 e = .met ↔ fulfilled check_c76c2ac3b521_23 e :=
  met_iff check_c76c2ac3b521_23 e
example : tests check_c76c2ac3b521_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第三十一条（节选）　市和区（县、市）人民代表大会常务委员会应当通过听取专项工作报告、开展执法检查等方式，加强对本行政区域内文明行为促进工作的监督。
明示途径核对
-/
def check_c76c2ac3b521_31 : Rule := ⟨"市和区（县、市）人民代表大会常务委员会", .means, "通过", "听取专项工作报告、开展执法检查等方式", "加强对本行政区域内文明行为促进工作的监督"⟩
theorem rule_c76c2ac3b521_31 (e : Evidence) :
    review check_c76c2ac3b521_31 e = .met ↔ fulfilled check_c76c2ac3b521_31 e :=
  met_iff check_c76c2ac3b521_31 e
example : tests check_c76c2ac3b521_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第十八条（节选）　文物保护点的利用应当与其文物价值、原有的使用功能、内部布局结构相适应，
适应关系核对
-/
def check_d78dbc6c625a_18 : Rule := ⟨"文物保护点的利用", .relation, "与", "其文物价值、原有的使用功能、内部布局结构", "相适应"⟩
theorem rule_d78dbc6c625a_18 (e : Evidence) :
    review check_d78dbc6c625a_18 e = .met ↔ fulfilled check_d78dbc6c625a_18 e :=
  met_iff check_d78dbc6c625a_18 e
example : tests check_d78dbc6c625a_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第七条（节选）　各级人民政府、市和县（市）区文物行政及其他有关部门应当采取多种形式加强对文物保护的宣传教育工作，
明示途径核对
-/
def check_0620c51a80d2_7 : Rule := ⟨"各级人民政府、市和县（市）区文物行政及其他有关部门", .means, "采取", "多种形式", "加强对文物保护的宣传教育工作"⟩
theorem rule_0620c51a80d2_7 (e : Evidence) :
    review check_0620c51a80d2_7 e = .met ↔ fulfilled check_0620c51a80d2_7 e :=
  met_iff check_0620c51a80d2_7 e
example : tests check_0620c51a80d2_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市施工噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999
原文节选
第七条（节选）　对已竣工交付使用的住宅楼、商铺、办公楼等建筑物进行室内装修活动，应当采取有效措施，防止、减轻噪声污染。
明示途径核对
-/
def check_ded307e0fa1f_7 : Rule := ⟨"对已竣工交付使用的住宅楼、商铺、办公楼等建筑物进行室内装修活动，", .means, "采取", "有效措施", "防止、减轻噪声污染"⟩
theorem rule_ded307e0fa1f_7 (e : Evidence) :
    review check_ded307e0fa1f_7 e = .met ↔ fulfilled check_ded307e0fa1f_7 e :=
  met_iff check_ded307e0fa1f_7 e
example : tests check_ded307e0fa1f_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第三十条（节选）　档案馆应当按照国家规定，分期分批向社会开放档案，
遵照依据核对
-/
def check_3cae32e0732e_30 : Rule := ⟨"档案馆", .source, "按照", "国家规定", "分期分批向社会开放档案"⟩
theorem rule_3cae32e0732e_30 (e : Evidence) :
    review check_3cae32e0732e_30 e = .met ↔ fulfilled check_3cae32e0732e_30 e :=
  met_iff check_3cae32e0732e_30 e
example : tests check_3cae32e0732e_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第二十三条（节选）　民办学校每年应当根据《中华人民共和国民办教育促进法实施条例》规定的比例，提取发展基金。
遵照依据核对
-/
def check_3ee3c60b51c1_23 : Rule := ⟨"民办学校每年", .source, "根据", "《中华人民共和国民办教育促进法实施条例》规定的比例", "提取发展基金"⟩
theorem rule_3ee3c60b51c1_23 (e : Evidence) :
    review check_3ee3c60b51c1_23 e = .met ↔ fulfilled check_3ee3c60b51c1_23 e :=
  met_iff check_3ee3c60b51c1_23 e
example : tests check_3ee3c60b51c1_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第二十八条（节选）　河长应当按照《浙江省河长制规定》履行职责，巡查、监督责任水域的治理、保护情况，
遵照依据核对
-/
def check_4b613b7f200e_28 : Rule := ⟨"河长", .source, "按照", "《浙江省河长制规定》履行职责", "巡查、监督责任水域的治理、保护情况"⟩
theorem rule_4b613b7f200e_28 (e : Evidence) :
    review check_4b613b7f200e_28 e = .met ↔ fulfilled check_4b613b7f200e_28 e :=
  met_iff check_4b613b7f200e_28 e
example : tests check_4b613b7f200e_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第二十二条（节选）　国家机关、社会团体、企事业单位和其他组织应当结合实际，针对社会热点问题，
结合情形核对
-/
def check_ad434c1bc0a2_22 : Rule := ⟨"国家机关、社会团体、企事业单位和其他组织", .circumstance, "结合", "实际", "针对社会热点问题"⟩
theorem rule_ad434c1bc0a2_22 (e : Evidence) :
    review check_ad434c1bc0a2_22 e = .met ↔ fulfilled check_ad434c1bc0a2_22 e :=
  met_iff check_ad434c1bc0a2_22 e
example : tests check_ad434c1bc0a2_22 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第十一条（节选）　纳入固定污染源排污许可分类管理名录的企业事业单位和其他生产经营者应当按照规定的时限申请并取得排污许可证。
遵照依据核对
-/
def check_2acdb610d04e_11 : Rule := ⟨"纳入固定污染源排污许可分类管理名录的企业事业单位和其他生产经营者", .source, "按照", "规定的时限", "申请并取得排污许可证"⟩
theorem rule_2acdb610d04e_11 (e : Evidence) :
    review check_2acdb610d04e_11 e = .met ↔ fulfilled check_2acdb610d04e_11 e :=
  met_iff check_2acdb610d04e_11 e
example : tests check_2acdb610d04e_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第三十四条（节选）　社会信用主管部门、信用工作机构、公共管理机构、信用服务机构、行业协会（商会）和其他企业事业单位，应当采取有效措施确保信用信息平台数据以及信用信息记录、归集、共享、应用等各环节安全。
明示途径核对
-/
def check_ad1ef6f1b9bd_34 : Rule := ⟨"社会信用主管部门、信用工作机构、公共管理机构、信用服务机构、行业协会（商会）和其他企业事业单位，", .means, "采取", "有效措施", "确保信用信息平台数据以及信用信息记录、归集、共享、应用等各环节安全"⟩
theorem rule_ad1ef6f1b9bd_34 (e : Evidence) :
    review check_ad1ef6f1b9bd_34 e = .met ↔ fulfilled check_ad1ef6f1b9bd_34 e :=
  met_iff check_ad1ef6f1b9bd_34 e
example : tests check_ad1ef6f1b9bd_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第二十七条（节选）　市和区（县、市）人民政府及其相关部门、行业协会等应当通过定期开展成果推介会、项目对接会、成果竞拍会等途径，促进科技成果转化供给与需求的有效对接。
明示途径核对
-/
def check_934c12544aa9_27 : Rule := ⟨"市和区（县、市）人民政府及其相关部门、行业协会等", .means, "通过", "定期开展成果推介会、项目对接会、成果竞拍会等途径", "促进科技成果转化供给与需求的有效对接"⟩
theorem rule_934c12544aa9_27 (e : Evidence) :
    review check_934c12544aa9_27 e = .met ↔ fulfilled check_934c12544aa9_27 e :=
  met_iff check_934c12544aa9_27 e
example : tests check_934c12544aa9_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第七条（节选）　市和区（县、市）人民政府及其有关部门应当采取有效措施，提高技能人才的社会地位和待遇，
明示途径核对
-/
def check_f6abd23a9fe9_7 : Rule := ⟨"市和区（县、市）人民政府及其有关部门", .means, "采取", "有效措施", "提高技能人才的社会地位和待遇"⟩
theorem rule_f6abd23a9fe9_7 (e : Evidence) :
    review check_f6abd23a9fe9_7 e = .met ↔ fulfilled check_f6abd23a9fe9_7 e :=
  met_iff check_f6abd23a9fe9_7 e
example : tests check_f6abd23a9fe9_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第十五条（节选）　象山港沿岸存放煤炭、煤矸石、煤渣、煤灰、砂石、灰土等物料的堆场，应当采取防燃、防尘、防渗措施，防止对象山港造成污染。
明示途径核对
-/
def check_28c97f0a803d_15 : Rule := ⟨"象山港沿岸存放煤炭、煤矸石、煤渣、煤灰、砂石、灰土等物料的堆场，", .means, "采取", "防燃、防尘、防渗措施", "防止对象山港造成污染"⟩
theorem rule_28c97f0a803d_15 (e : Evidence) :
    review check_28c97f0a803d_15 e = .met ↔ fulfilled check_28c97f0a803d_15 e :=
  met_iff check_28c97f0a803d_15 e
example : tests check_28c97f0a803d_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第二十一条（节选）　向象山港排放含热废水，应当采取有效措施，保证邻近水域的水温和水质符合国家海洋环境质量标准。
明示途径核对
-/
def check_28c97f0a803d_21 : Rule := ⟨"向象山港排放含热废水，", .means, "采取", "有效措施", "保证邻近水域的水温和水质符合国家海洋环境质量标准"⟩
theorem rule_28c97f0a803d_21 (e : Evidence) :
    review check_28c97f0a803d_21 e = .met ↔ fulfilled check_28c97f0a803d_21 e :=
  met_iff check_28c97f0a803d_21 e
example : tests check_28c97f0a803d_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第十条（节选）　自然人生前未表示不同意捐献，该自然人死亡后,其配偶、成年子女、父母共同决定捐献遗体的，应当通过书面形式办理遗体捐献登记手续。
明示途径核对
-/
def check_9b3b24247644_10 : Rule := ⟨"自然人生前未表示不同意捐献，该自然人死亡后,其配偶、成年子女、父母共同决定捐献遗体的，", .means, "通过", "书面形式", "办理遗体捐献登记手续"⟩
theorem rule_9b3b24247644_10 (e : Evidence) :
    review check_9b3b24247644_10 e = .met ↔ fulfilled check_9b3b24247644_10 e :=
  met_iff check_9b3b24247644_10 e
example : tests check_9b3b24247644_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第五条（节选）　编制防洪规划，应当与城市总体规划、土地利用总体规划相协调。
协调关系核对
-/
def check_80df588a594a_5 : Rule := ⟨"编制防洪规划，", .relation, "与", "城市总体规划、土地利用总体规划", "相协调"⟩
theorem rule_80df588a594a_5 (e : Evidence) :
    review check_80df588a594a_5 e = .met ↔ fulfilled check_80df588a594a_5 e :=
  met_iff check_80df588a594a_5 e
example : tests check_80df588a594a_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第八条（节选）　城市防洪工程应当按照国家规定的防洪标准进行建设，
遵照依据核对
-/
def check_80df588a594a_8 : Rule := ⟨"城市防洪工程", .source, "按照", "国家规定的防洪标准", "进行建设"⟩
theorem rule_80df588a594a_8 (e : Evidence) :
    review check_80df588a594a_8 e = .met ↔ fulfilled check_80df588a594a_8 e :=
  met_iff check_80df588a594a_8 e
example : tests check_80df588a594a_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第三十二条（节选）　市卫生健康主管部门应当按照医疗卫生服务体系规划制定交通场站、会展场所、文化体育场馆、旅游场所、医疗卫生机构、学校、养老机构、大型商场等人员密集场所自动体外除颤器、急救箱等急救设备的配置规划，明确配置数量、密度、点位、安装规范等要求，
遵照依据核对
-/
def check_459dbc8a5f25_32 : Rule := ⟨"市卫生健康主管部门", .source, "按照", "医疗卫生服务体系规划制定交通场站、会展场所、文化体育场馆、旅游场所、医疗卫生机构、学校、养老机构、大型商场等人员密集场所自动体外除颤器、急救箱等急救设备的配置规划", "明确配置数量、密度、点位、安装规范等要求"⟩
theorem rule_459dbc8a5f25_32 (e : Evidence) :
    review check_459dbc8a5f25_32 e = .met ↔ fulfilled check_459dbc8a5f25_32 e :=
  met_iff check_459dbc8a5f25_32 e
example : tests check_459dbc8a5f25_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
