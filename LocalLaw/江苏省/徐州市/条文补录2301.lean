import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文节选
第十六条（节选）　主办单位应当主动征求协办单位的意见，并负责答复代表。
并列行为核对
-/
def check_521b9a902060_16 : Rule := ⟨"主办单位", "主动征求协办单位的意见", .none, "负责答复代表"⟩
theorem rule_521b9a902060_16 (e : Evidence) :
    review check_521b9a902060_16 e = .met ↔ fulfilled check_521b9a902060_16 e :=
  met_iff check_521b9a902060_16 e
example : tests check_521b9a902060_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文节选
第十八条（节选）　代表对答复不满意的，承办单位在收到要求重新办理的意见后，应当在一个月内重新办理，并答复代表。
并列行为核对
-/
def check_521b9a902060_18 : Rule := ⟨"代表对答复不满意的，承办单位在收到要求重新办理的意见后，", "在一个月内重新办理", .none, "答复代表"⟩
theorem rule_521b9a902060_18 (e : Evidence) :
    review check_521b9a902060_18 e = .met ↔ fulfilled check_521b9a902060_18 e :=
  met_iff check_521b9a902060_18 e
example : tests check_521b9a902060_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第十二条（节选）　农业机械号牌应当按照规定悬挂，并保持清晰、完整，
并列行为核对
-/
def check_98023ace6ed6_12 : Rule := ⟨"农业机械号牌", "按照规定悬挂", .none, "保持清晰、完整"⟩
theorem rule_98023ace6ed6_12 (e : Evidence) :
    review check_98023ace6ed6_12 e = .met ↔ fulfilled check_98023ace6ed6_12 e :=
  met_iff check_98023ace6ed6_12 e
example : tests check_98023ace6ed6_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第十七条（节选）　农业农村部门进行安全监督检查时，发现农业机械存在严重安全隐患的，应当责令停止使用、排除隐患，并予以记录。
并列行为核对
-/
def check_98023ace6ed6_17 : Rule := ⟨"农业农村部门进行安全监督检查时，发现农业机械存在严重安全隐患的，", "责令停止使用、排除隐患", .none, "予以记录"⟩
theorem rule_98023ace6ed6_17 (e : Evidence) :
    review check_98023ace6ed6_17 e = .met ↔ fulfilled check_98023ace6ed6_17 e :=
  met_iff check_98023ace6ed6_17 e
example : tests check_98023ace6ed6_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第三十条（节选）　交通运输主管部门应当配合有关部门依法制定运价标准，适时进行调整，并向社会公开。
并列公开核对
-/
def check_c6581baf50d3_30 : Rule := ⟨"交通运输主管部门", "配合有关部门依法制定运价标准，适时进行调整", .audience "向社会", "公开"⟩
theorem rule_c6581baf50d3_30 (e : Evidence) :
    review check_c6581baf50d3_30 e = .met ↔ fulfilled check_c6581baf50d3_30 e :=
  met_iff check_c6581baf50d3_30 e
example : tests check_c6581baf50d3_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第十五条（节选）　法制工作委员会组织编制立法规划草案和立法计划草案，应当广泛征求意见，对市人民代表大会代表议案和建议、其他有关方面提出的立法项目建议，会同有关专门委员会、常务委员会有关工作机构、市人民政府法制机构进行研究论证，并征求省人民代表大会常务委员会法制工作委员会意见。
并列行为核对
-/
def check_c2deb917b3d7_15 : Rule := ⟨"法制工作委员会组织编制立法规划草案和立法计划草案，", "广泛征求意见，对市人民代表大会代表议案和建议、其他有关方面提出的立法项目建议，会同有关专门委员会、常务委员会有关工作机构、市人民政府法制机构进行研究论证", .none, "征求省人民代表大会常务委员会法制工作委员会意见"⟩
theorem rule_c2deb917b3d7_15 (e : Evidence) :
    review check_c2deb917b3d7_15 e = .met ↔ fulfilled check_c2deb917b3d7_15 e :=
  met_iff check_c2deb917b3d7_15 e
example : tests check_c2deb917b3d7_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第三十条（节选）　在旧城区改建、土地成片开发中，市、县（市、区）人民政府应当事先组织相关区域内不可移动文物调查，及时开展核定、登记、公布工作，并依法采取保护措施。
并列依据核对
-/
def check_ce53811ab09c_30 : Rule := ⟨"在旧城区改建、土地成片开发中，市、县（市、区）人民政府", "事先组织相关区域内不可移动文物调查，及时开展核定、登记、公布工作", .legalBasis "依法", "采取保护措施"⟩
theorem rule_ce53811ab09c_30 (e : Evidence) :
    review check_ce53811ab09c_30 e = .met ↔ fulfilled check_ce53811ab09c_30 e :=
  met_iff check_ce53811ab09c_30 e
example : tests check_ce53811ab09c_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第四十二条（节选）　价格部门制定和调整居民生活用水价格，应当依法组织听证，并向社会公布水价构成。
并列公开核对
-/
def check_150bbff7aa16_42 : Rule := ⟨"价格部门制定和调整居民生活用水价格，", "依法组织听证", .audience "向社会", "公布水价构成"⟩
theorem rule_150bbff7aa16_42 (e : Evidence) :
    review check_150bbff7aa16_42 e = .met ↔ fulfilled check_150bbff7aa16_42 e :=
  met_iff check_150bbff7aa16_42 e
example : tests check_150bbff7aa16_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第十四条（节选）　市、县（市）、区网格化机构应当根据评估审核的意见，对网格服务管理事项进行调整，报经批准并向社会公布后实施。
并列公开核对
-/
def check_82a0736ffbda_14 : Rule := ⟨"市、县（市）、区网格化机构", "根据评估审核的意见，对网格服务管理事项进行调整，报经批准", .audience "向社会", "公布后实施"⟩
theorem rule_82a0736ffbda_14 (e : Evidence) :
    review check_82a0736ffbda_14 e = .met ↔ fulfilled check_82a0736ffbda_14 e :=
  met_iff check_82a0736ffbda_14 e
example : tests check_82a0736ffbda_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第十六条（节选）　对委托网格承担的工作任务，应当将相应的人员、经费配置到网格，并对网格员进行业务指导、相关技能培训，
并列行为核对
-/
def check_82a0736ffbda_16 : Rule := ⟨"对委托网格承担的工作任务，", "将相应的人员、经费配置到网格", .none, "对网格员进行业务指导、相关技能培训"⟩
theorem rule_82a0736ffbda_16 (e : Evidence) :
    review check_82a0736ffbda_16 e = .met ↔ fulfilled check_82a0736ffbda_16 e :=
  met_iff check_82a0736ffbda_16 e
example : tests check_82a0736ffbda_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第二十条（节选）　申请时应当提供分期建设计划，并载明优先建设的配套基础设施和公共服务设施。
并列行为核对
-/
def check_759c76a728db_20 : Rule := ⟨"申请时", "提供分期建设计划", .none, "载明优先建设的配套基础设施和公共服务设施"⟩
theorem rule_759c76a728db_20 (e : Evidence) :
    review check_759c76a728db_20 e = .met ↔ fulfilled check_759c76a728db_20 e :=
  met_iff check_759c76a728db_20 e
example : tests check_759c76a728db_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第十七条（节选）　编制城市地下综合管廊规划时，应当划定综合管廊的地下空间控制范围，注重主线、支线协调布局，将电信电缆、电力电缆、给水管道、排水管道、燃气管道、热力管道、工业管道等管线一并纳入规划。
并列行为核对
-/
def check_54790fd5b64a_17 : Rule := ⟨"编制城市地下综合管廊规划时，", "划定综合管廊的地下空间控制范围，注重主线、支线协调布局，将电信电缆、电力电缆、给水管道、排水管道、燃气管道、热力管道、工业管道等管线一", .none, "纳入规划"⟩
theorem rule_54790fd5b64a_17 (e : Evidence) :
    review check_54790fd5b64a_17 e = .met ↔ fulfilled check_54790fd5b64a_17 e :=
  met_iff check_54790fd5b64a_17 e
example : tests check_54790fd5b64a_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第三十二条（节选）　确因特殊情形需要迁移的，应当由所在地的区人民政府提出申请，经市园林绿化主管部门审查同意，报市人民政府批准，并报省建设行政主管部门备案。
并列行为核对
-/
def check_8d4a2f4ec2d1_32 : Rule := ⟨"确因特殊情形需要迁移的，", "由所在地的区人民政府提出申请，经市园林绿化主管部门审查同意，报市人民政府批准", .none, "报省建设行政主管部门备案"⟩
theorem rule_8d4a2f4ec2d1_32 (e : Evidence) :
    review check_8d4a2f4ec2d1_32 e = .met ↔ fulfilled check_8d4a2f4ec2d1_32 e :=
  met_iff check_8d4a2f4ec2d1_32 e
example : tests check_8d4a2f4ec2d1_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文节选
第十一条（节选）　因建设项目施工、地质勘查等需要临时占用重点绿地的，应当经绿地主管部门同意，领取《临时占用城市绿地许可证》，并按照有关规定办理临时用地手续，
并列行为核对
-/
def check_5cc5a206a9e2_11 : Rule := ⟨"因建设项目施工、地质勘查等需要临时占用重点绿地的，", "经绿地主管部门同意，领取《临时占用城市绿地许可证》", .none, "按照有关规定办理临时用地手续"⟩
theorem rule_5cc5a206a9e2_11 (e : Evidence) :
    review check_5cc5a206a9e2_11 e = .met ↔ fulfilled check_5cc5a206a9e2_11 e :=
  met_iff check_5cc5a206a9e2_11 e
example : tests check_5cc5a206a9e2_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第二十六条（节选）　市、县（市）、区教育主管部门和中小学（幼儿园）应当充分利用当地和学校的课程资源，丰富完善课程内容，建设并优化地方课程、学校课程结构体系，
并列行为核对
-/
def check_66676db82969_26 : Rule := ⟨"市、县（市）、区教育主管部门和中小学（幼儿园）", "充分利用当地和学校的课程资源，丰富完善课程内容，建设", .none, "优化地方课程、学校课程结构体系"⟩
theorem rule_66676db82969_26 (e : Evidence) :
    review check_66676db82969_26 e = .met ↔ fulfilled check_66676db82969_26 e :=
  met_iff check_66676db82969_26 e
example : tests check_66676db82969_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第四十二条（节选）　市、县（市）、区人民政府应当构建教育评价体系，以立德树人、促进学生德智体美劳全面发展为导向，以政府及其相关部门、中小学（幼儿园）、教师、学生为评价对象，并将基础教育促进工作作为评价的重要内容。
并列行为核对
-/
def check_66676db82969_42 : Rule := ⟨"市、县（市）、区人民政府", "构建教育评价体系，以立德树人、促进学生德智体美劳全面发展为导向，以政府及其相关部门、中小学（幼儿园）、教师、学生为评价对象", .none, "将基础教育促进工作作为评价的重要内容"⟩
theorem rule_66676db82969_42 (e : Evidence) :
    review check_66676db82969_42 e = .met ↔ fulfilled check_66676db82969_42 e :=
  met_iff check_66676db82969_42 e
example : tests check_66676db82969_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第十四条（节选）　确需利用堤坝兼做公路的，应当经科学论证，报水行政主管部门批准，并采取相应的安全维护措施。
并列行为核对
-/
def check_84b1cc281337_14 : Rule := ⟨"确需利用堤坝兼做公路的，", "经科学论证，报水行政主管部门批准", .none, "采取相应的安全维护措施"⟩
theorem rule_84b1cc281337_14 (e : Evidence) :
    review check_84b1cc281337_14 e = .met ↔ fulfilled check_84b1cc281337_14 e :=
  met_iff check_84b1cc281337_14 e
example : tests check_84b1cc281337_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第二十二条（节选）　因国家建设需要拆迁专用学前教育设施的，应当征得教育行政部门认可，并按照学前教育机构规划布局要求，
并列行为核对
-/
def check_1c57a82d2139_22 : Rule := ⟨"因国家建设需要拆迁专用学前教育设施的，", "征得教育行政部门认可", .none, "按照学前教育机构规划布局要求"⟩
theorem rule_1c57a82d2139_22 (e : Evidence) :
    review check_1c57a82d2139_22 e = .met ↔ fulfilled check_1c57a82d2139_22 e :=
  met_iff check_1c57a82d2139_22 e
example : tests check_1c57a82d2139_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第三十二条（节选）　对发现的事故隐患，应当发出警示，并立即处理；
并列时效核对
-/
def check_5de143724a26_32 : Rule := ⟨"对发现的事故隐患，", "发出警示", .timing "立即", "处理"⟩
theorem rule_5de143724a26_32 (e : Evidence) :
    review check_5de143724a26_32 e = .met ↔ fulfilled check_5de143724a26_32 e :=
  met_iff check_5de143724a26_32 e
example : tests check_5de143724a26_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第十四条（节选）　铜山区、贾汪区范围内的农贸市场需要改变用途的，区市场监督管理部门应当会同区商务、自然资源和规划、住房和城乡建设、城市管理等部门和所在地镇人民政府（街道办事处）举行听证会，听取利害关系人的意见后，报区人民政府审批，并报市市场监督管理部门备案。
并列行为核对
-/
def check_43566d1db24d_14 : Rule := ⟨"铜山区、贾汪区范围内的农贸市场需要改变用途的，区市场监督管理部门", "会同区商务、自然资源和规划、住房和城乡建设、城市管理等部门和所在地镇人民政府（街道办事处）举行听证会，听取利害关系人的意见后，报区人民政府审批", .none, "报市市场监督管理部门备案"⟩
theorem rule_43566d1db24d_14 (e : Evidence) :
    review check_43566d1db24d_14 e = .met ↔ fulfilled check_43566d1db24d_14 e :=
  met_iff check_43566d1db24d_14 e
example : tests check_43566d1db24d_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第八条（节选）　设置建筑垃圾处置设施、场所，应当经环境卫生主管部门批准，并依法办理相关手续。
并列依据核对
-/
def check_9489090903e0_8 : Rule := ⟨"设置建筑垃圾处置设施、场所，", "经环境卫生主管部门批准", .legalBasis "依法", "办理相关手续"⟩
theorem rule_9489090903e0_8 (e : Evidence) :
    review check_9489090903e0_8 e = .met ↔ fulfilled check_9489090903e0_8 e :=
  met_iff check_9489090903e0_8 e
example : tests check_9489090903e0_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第十六条（节选）　在城市道路进行管线铺设、道路开挖、管道清污、绿化等施工作业的，施工单位应当按照市政工程施工要求设置围挡，隔离作业，采取防尘降尘保洁措施，并在施工完成后二十四小时内将施工作业产生的建筑垃圾清运完毕。
并列行为核对
-/
def check_9489090903e0_16 : Rule := ⟨"在城市道路进行管线铺设、道路开挖、管道清污、绿化等施工作业的，施工单位", "按照市政工程施工要求设置围挡，隔离作业，采取防尘降尘保洁措施", .none, "在施工完成后二十四小时内将施工作业产生的建筑垃圾清运完毕"⟩
theorem rule_9489090903e0_16 (e : Evidence) :
    review check_9489090903e0_16 e = .met ↔ fulfilled check_9489090903e0_16 e :=
  met_iff check_9489090903e0_16 e
example : tests check_9489090903e0_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第三十三条（节选）　堆放散装货物的港口、码头、场站、矿山，占地面积五千平方米以上的建筑施工工地以及工期超过六个月的道路施工工地，应当安装扬尘自动监测监控设备，并保证正常运行。
并列行为核对
-/
def check_daf7360b461e_33 : Rule := ⟨"堆放散装货物的港口、码头、场站、矿山，占地面积五千平方米以上的建筑施工工地以及工期超过六个月的道路施工工地，", "安装扬尘自动监测监控设备", .none, "保证正常运行"⟩
theorem rule_daf7360b461e_33 (e : Evidence) :
    review check_daf7360b461e_33 e = .met ↔ fulfilled check_daf7360b461e_33 e :=
  met_iff check_daf7360b461e_33 e
example : tests check_daf7360b461e_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第二十一条（节选）　污水处理设施维护运营单位（以下简称运营单位）应当通过招标等方式确定，并签订运营合同。
并列行为核对
-/
def check_a5a38bfea25f_21 : Rule := ⟨"污水处理设施维护运营单位（以下简称运营单位）", "通过招标等方式确定", .none, "签订运营合同"⟩
theorem rule_a5a38bfea25f_21 (e : Evidence) :
    review check_a5a38bfea25f_21 e = .met ↔ fulfilled check_a5a38bfea25f_21 e :=
  met_iff check_a5a38bfea25f_21 e
example : tests check_a5a38bfea25f_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第二十二条（节选）　市、县（市）、铜山区、贾汪区人民政府应当根据本地区旅游发展规划编制并组织实施乡村旅游发展规划，
并列行为核对
-/
def check_fd78f67ece92_22 : Rule := ⟨"市、县（市）、铜山区、贾汪区人民政府", "根据本地区旅游发展规划编制", .none, "组织实施乡村旅游发展规划"⟩
theorem rule_fd78f67ece92_22 (e : Evidence) :
    review check_fd78f67ece92_22 e = .met ↔ fulfilled check_fd78f67ece92_22 e :=
  met_iff check_fd78f67ece92_22 e
example : tests check_fd78f67ece92_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第十一条（节选）　一事一议筹资筹劳资金应当专款专用，并纳入村集体经济组织会计核算。
并列行为核对
-/
def check_430f518651dd_11 : Rule := ⟨"一事一议筹资筹劳资金", "专款专用", .none, "纳入村集体经济组织会计核算"⟩
theorem rule_430f518651dd_11 (e : Evidence) :
    review check_430f518651dd_11 e = .met ↔ fulfilled check_430f518651dd_11 e :=
  met_iff check_430f518651dd_11 e
example : tests check_430f518651dd_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文节选
第四条（节选）　镇人民政府、街道办事处应当指定人员管理本单位的档案，并监督和指导所属单位、基层群众性自治组织等的档案工作。
并列行为核对
-/
def check_e55ba3290d47_4 : Rule := ⟨"镇人民政府、街道办事处", "指定人员管理本单位的档案", .none, "监督和指导所属单位、基层群众性自治组织等的档案工作"⟩
theorem rule_e55ba3290d47_4 (e : Evidence) :
    review check_e55ba3290d47_4 e = .met ↔ fulfilled check_e55ba3290d47_4 e :=
  met_iff check_e55ba3290d47_4 e
example : tests check_e55ba3290d47_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第三十八条（节选）　加强河湖命名、更名管理，对无名、重名、多名的河湖，应当依照有关地名管理的法律、法规予以命名，并向社会公布，
并列公开核对
-/
def check_1e49854159e3_38 : Rule := ⟨"加强河湖命名、更名管理，对无名、重名、多名的河湖，", "依照有关地名管理的法律、法规予以命名", .audience "向社会", "公布"⟩
theorem rule_1e49854159e3_38 (e : Evidence) :
    review check_1e49854159e3_38 e = .met ↔ fulfilled check_1e49854159e3_38 e :=
  met_iff check_1e49854159e3_38 e
example : tests check_1e49854159e3_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第五条（节选）　河道采砂应当编制规划，并按照规划实施。
并列行为核对
-/
def check_0080b88d8c11_5 : Rule := ⟨"河道采砂", "编制规划", .none, "按照规划实施"⟩
theorem rule_0080b88d8c11_5 (e : Evidence) :
    review check_0080b88d8c11_5 e = .met ↔ fulfilled check_0080b88d8c11_5 e :=
  met_iff check_0080b88d8c11_5 e
example : tests check_0080b88d8c11_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第二十条（节选）　宾馆应当在客房内设置逃生路线示意图，配备必要的逃生救助工具和设施，并设置醒目标识和使用说明。
并列行为核对
-/
def check_87418de26d2b_20 : Rule := ⟨"宾馆", "在客房内设置逃生路线示意图，配备必要的逃生救助工具和设施", .none, "设置醒目标识和使用说明"⟩
theorem rule_87418de26d2b_20 (e : Evidence) :
    review check_87418de26d2b_20 e = .met ↔ fulfilled check_87418de26d2b_20 e :=
  met_iff check_87418de26d2b_20 e
example : tests check_87418de26d2b_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第十八条（节选）　市和相关县（市、区）人民政府应当根据保护需要，对淮海战役不可移动红色物质资源依法划定保护范围、建设控制地带，并向社会公布。
并列公开核对
-/
def check_735915ceab09_18 : Rule := ⟨"市和相关县（市、区）人民政府", "根据保护需要，对淮海战役不可移动红色物质资源依法划定保护范围、建设控制地带", .audience "向社会", "公布"⟩
theorem rule_735915ceab09_18 (e : Evidence) :
    review check_735915ceab09_18 e = .met ↔ fulfilled check_735915ceab09_18 e :=
  met_iff check_735915ceab09_18 e
example : tests check_735915ceab09_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第十九条（节选）　相关县（市、区）人民政府以及相关镇人民政府（街道办事处）应当加强本区域内淮海战役不可移动红色物质资源建设控制地带的秩序管理，并对周边道路、街区景观进行综合整治，
并列行为核对
-/
def check_735915ceab09_19 : Rule := ⟨"相关县（市、区）人民政府以及相关镇人民政府（街道办事处）", "加强本区域内淮海战役不可移动红色物质资源建设控制地带的秩序管理", .none, "对周边道路、街区景观进行综合整治"⟩
theorem rule_735915ceab09_19 (e : Evidence) :
    review check_735915ceab09_19 e = .met ↔ fulfilled check_735915ceab09_19 e :=
  met_iff check_735915ceab09_19 e
example : tests check_735915ceab09_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第二十八条（节选）　电梯检验、检测机构和检验、检测人员应当按照有关标准、规范开展检验、检测工作，客观、公正、及时地出具检验、检测报告，对检验、检测结果和鉴定结论负责，并接受所在地特种设备安全监督管理部门的监督。
并列行为核对
-/
def check_5df0436db855_28 : Rule := ⟨"电梯检验、检测机构和检验、检测人员", "按照有关标准、规范开展检验、检测工作，客观、公正、及时地出具检验、检测报告，对检验、检测结果和鉴定结论负责", .none, "接受所在地特种设备安全监督管理部门的监督"⟩
theorem rule_5df0436db855_28 (e : Evidence) :
    review check_5df0436db855_28 e = .met ↔ fulfilled check_5df0436db855_28 e :=
  met_iff check_5df0436db855_28 e
example : tests check_5df0436db855_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第十条（节选）　生态环境部门应当按照省级人民政府分解落实的重点水污染物排放总量控制指标，结合骆马湖区域水环境质量改善目标，制定并组织实施重点水污染物排放总量控制指标的分解方案和削减计划。
并列行为核对
-/
def check_1933e621584d_10 : Rule := ⟨"生态环境部门", "按照省级人民政府分解落实的重点水污染物排放总量控制指标，结合骆马湖区域水环境质量改善目标，制定", .none, "组织实施重点水污染物排放总量控制指标的分解方案和削减计划"⟩
theorem rule_1933e621584d_10 (e : Evidence) :
    review check_1933e621584d_10 e = .met ↔ fulfilled check_1933e621584d_10 e :=
  met_iff check_1933e621584d_10 e
example : tests check_1933e621584d_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
