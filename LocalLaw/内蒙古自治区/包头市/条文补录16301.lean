import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第十一条（节选）　一般控制区内仅允许开展下列人为活动：（一）核心保护区允许开展的活动；（二）符合国土空间规划且无法避让的重要基础设施的建设、运行和维护；
按引导语核对前两项的归属
-/
def check_f60b14a063bb_11 : Rule :=
  ⟨"一般控制区内仅允许开展下列人为活动", .member, "核心保护区允许开展的活动", "符合国土空间规划且无法避让的重要基础设施的建设、运行和维护"⟩
theorem rule_f60b14a063bb_11 (e : Evidence) (i : Position) :
    review check_f60b14a063bb_11 e i = .listed ↔
    e.applies check_f60b14a063bb_11 i (words check_f60b14a063bb_11 i) = .yes ∧
    e.fact check_f60b14a063bb_11 i (words check_f60b14a063bb_11 i) = .yes :=
  positive_iff check_f60b14a063bb_11 e i
example : tests check_f60b14a063bb_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第七十六条（节选）　镇人民政府或者市、旗县区城乡规划主管部门以及城市管理部门有下列行为之一的，由本级人民政府、上级城乡规划主管部门或者监察机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未依法组织编制城市的控制性详细规划、旗县区人民政府所在地镇的控制性详细规划的；（二）未依法组织编制各类行业专项规划的；
按引导语核对前两项的归属
-/
def check_4bcc27febdad_76 : Rule :=
  ⟨"镇人民政府或者市、旗县区城乡规划主管部门以及城市管理部门有下列行为之一的，由本级人民政府、上级城乡规划主管部门或者监察机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未依法组织编制城市的控制性详细规划、旗县区人民政府所在地镇的控制性详细规划的", "未依法组织编制各类行业专项规划的"⟩
theorem rule_4bcc27febdad_76 (e : Evidence) (i : Position) :
    review check_4bcc27febdad_76 e i = .listed ↔
    e.applies check_4bcc27febdad_76 i (words check_4bcc27febdad_76 i) = .yes ∧
    e.fact check_4bcc27febdad_76 i (words check_4bcc27febdad_76 i) = .yes :=
  positive_iff check_4bcc27febdad_76 e i
example : tests check_4bcc27febdad_76 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第三十三条（节选）　乘坐城市公共汽车的乘客应当遵守社会公德，讲究文明礼貌，并遵守以下规定：（一）在规定站点依次登车，礼让老、幼、病、残、孕以及怀抱婴儿者优先上车；（二）主动购票、出示月票或者免费乘车证件；
按引导语核对前两项义务
-/
def check_843d252c2bb0_33 : Rule :=
  ⟨"乘坐城市公共汽车的乘客应当遵守社会公德，讲究文明礼貌，并遵守以下规定", .must, "在规定站点依次登车，礼让老、幼、病、残、孕以及怀抱婴儿者优先上车", "主动购票、出示月票或者免费乘车证件"⟩
theorem rule_843d252c2bb0_33 (e : Evidence) (i : Position) :
    review check_843d252c2bb0_33 e i = .fulfilled ↔
    e.applies check_843d252c2bb0_33 i (words check_843d252c2bb0_33 i) = .yes ∧
    e.fact check_843d252c2bb0_33 i (words check_843d252c2bb0_33 i) = .yes :=
  positive_iff check_843d252c2bb0_33 e i
example : tests check_843d252c2bb0_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第二十四条（节选）　禁止下列损坏绿地及绿化设施的行为：（一）损毁草坪树篱，以剪枝、折枝、剥皮、挖根等方式损坏花卉、树木，擅自采摘花果；（二）在绿地内非停车区域停车；
按引导语核对前两项禁止事项
-/
def check_fb6ea4ccd338_24 : Rule :=
  ⟨"禁止下列损坏绿地及绿化设施的行为", .ban, "损毁草坪树篱，以剪枝、折枝、剥皮、挖根等方式损坏花卉、树木，擅自采摘花果", "在绿地内非停车区域停车"⟩
theorem rule_fb6ea4ccd338_24 (e : Evidence) (i : Position) :
    review check_fb6ea4ccd338_24 e i = .prohibited ↔
    e.applies check_fb6ea4ccd338_24 i (words check_fb6ea4ccd338_24 i) = .yes ∧
    e.fact check_fb6ea4ccd338_24 i (words check_fb6ea4ccd338_24 i) = .yes :=
  positive_iff check_fb6ea4ccd338_24 e i
example : tests check_fb6ea4ccd338_24 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第三十六条（节选）　有下列性骚扰情形的，受害妇女可以向有关单位和国家机关投诉；接到投诉的有关单位和国家机关应当及时处理，并书面告知处理结果：（一）在生产劳动地点、办公场所、公共场所用肢体行为、肢体语言挑逗和戏弄女性；（二）故意撕脱女性的衣服，明显暴露女性身体隐秘部位；
按引导语核对前两项的归属
-/
def check_a0e9d924ed5c_36 : Rule :=
  ⟨"有下列性骚扰情形的，受害妇女可以向有关单位和国家机关投诉；接到投诉的有关单位和国家机关应当及时处理，并书面告知处理结果", .member, "在生产劳动地点、办公场所、公共场所用肢体行为、肢体语言挑逗和戏弄女性", "故意撕脱女性的衣服，明显暴露女性身体隐秘部位"⟩
theorem rule_a0e9d924ed5c_36 (e : Evidence) (i : Position) :
    review check_a0e9d924ed5c_36 e i = .listed ↔
    e.applies check_a0e9d924ed5c_36 i (words check_a0e9d924ed5c_36 i) = .yes ∧
    e.fact check_a0e9d924ed5c_36 i (words check_a0e9d924ed5c_36 i) = .yes :=
  positive_iff check_a0e9d924ed5c_36 e i
example : tests check_a0e9d924ed5c_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第十七条（节选）　建设文明校园，遵守下列行为规范：（一）坚持立德树人，培养优良校风、教风、学风，促进文明行为习惯养成；（二）教师恪守师德，爱岗敬业，关心爱护学生，不歧视、侮辱、体罚学生，不有偿补课；
按引导语核对前两项的归属
-/
def check_c2caa68dc84c_17 : Rule :=
  ⟨"建设文明校园，遵守下列行为规范", .member, "坚持立德树人，培养优良校风、教风、学风，促进文明行为习惯养成", "教师恪守师德，爱岗敬业，关心爱护学生，不歧视、侮辱、体罚学生，不有偿补课"⟩
theorem rule_c2caa68dc84c_17 (e : Evidence) (i : Position) :
    review check_c2caa68dc84c_17 e i = .listed ↔
    e.applies check_c2caa68dc84c_17 i (words check_c2caa68dc84c_17 i) = .yes ∧
    e.fact check_c2caa68dc84c_17 i (words check_c2caa68dc84c_17 i) = .yes :=
  positive_iff check_c2caa68dc84c_17 e i
example : tests check_c2caa68dc84c_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第四十九条（节选）　申请领取排水许可证，应当如实提交下列材料：（一）排水许可申请表；（二）排水户内部排水管网、专用检测井、雨污水排放口位置和口径的图纸及说明等材料；
按引导语核对前两项义务
-/
def check_2adbdcce9b70_49 : Rule :=
  ⟨"申请领取排水许可证，应当如实提交下列材料", .must, "排水许可申请表", "排水户内部排水管网、专用检测井、雨污水排放口位置和口径的图纸及说明等材料"⟩
theorem rule_2adbdcce9b70_49 (e : Evidence) (i : Position) :
    review check_2adbdcce9b70_49 e i = .fulfilled ↔
    e.applies check_2adbdcce9b70_49 i (words check_2adbdcce9b70_49 i) = .yes ∧
    e.fact check_2adbdcce9b70_49 i (words check_2adbdcce9b70_49 i) = .yes :=
  positive_iff check_2adbdcce9b70_49 e i
example : tests check_2adbdcce9b70_49 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第十二条（节选）　父母或者其他监护人应当预防和制止未成年人的下列行为：（一）吸烟、酗酒、购买彩票；（二）打架斗殴、辱骂他人、强行索要他人财物；
按引导语核对前两项的归属
-/
def check_99d6c6655cee_12 : Rule :=
  ⟨"父母或者其他监护人应当预防和制止未成年人的下列行为", .member, "吸烟、酗酒、购买彩票", "打架斗殴、辱骂他人、强行索要他人财物"⟩
theorem rule_99d6c6655cee_12 (e : Evidence) (i : Position) :
    review check_99d6c6655cee_12 e i = .listed ↔
    e.applies check_99d6c6655cee_12 i (words check_99d6c6655cee_12 i) = .yes ∧
    e.fact check_99d6c6655cee_12 i (words check_99d6c6655cee_12 i) = .yes :=
  positive_iff check_99d6c6655cee_12 e i
example : tests check_99d6c6655cee_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第十八条（节选）　在河道管理范围内，禁止下列行为：（一）非管理人员操作河道上的涵闸闸门的；（二）侵占或者毁坏堤防、险工、护岸、涵闸、泵站等水工程设施及其通讯、照明、监测等设施的；
按引导语核对前两项禁止事项
-/
def check_882f73f9d970_18 : Rule :=
  ⟨"在河道管理范围内，禁止下列行为", .ban, "非管理人员操作河道上的涵闸闸门的", "侵占或者毁坏堤防、险工、护岸、涵闸、泵站等水工程设施及其通讯、照明、监测等设施的"⟩
theorem rule_882f73f9d970_18 (e : Evidence) (i : Position) :
    review check_882f73f9d970_18 e i = .prohibited ↔
    e.applies check_882f73f9d970_18 i (words check_882f73f9d970_18 i) = .yes ∧
    e.fact check_882f73f9d970_18 i (words check_882f73f9d970_18 i) = .yes :=
  positive_iff check_882f73f9d970_18 e i
example : tests check_882f73f9d970_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第十三条（节选）　货物运输经营者应当落实安全生产主体责任，遵守下列规定：（一）对所属货物运输车辆驾驶人进行安全知识培训考核，提供检验合格的车辆开展运输经营活动；（二）按照国家标准或者行业标准规定的车辆允许限值装载、配载货物；
按引导语核对前两项义务
-/
def check_9192bddd54e8_13 : Rule :=
  ⟨"货物运输经营者应当落实安全生产主体责任，遵守下列规定", .must, "对所属货物运输车辆驾驶人进行安全知识培训考核，提供检验合格的车辆开展运输经营活动", "按照国家标准或者行业标准规定的车辆允许限值装载、配载货物"⟩
theorem rule_9192bddd54e8_13 (e : Evidence) (i : Position) :
    review check_9192bddd54e8_13 e i = .fulfilled ↔
    e.applies check_9192bddd54e8_13 i (words check_9192bddd54e8_13 i) = .yes ∧
    e.fact check_9192bddd54e8_13 i (words check_9192bddd54e8_13 i) = .yes :=
  positive_iff check_9192bddd54e8_13 e i
example : tests check_9192bddd54e8_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第二十七条（节选）　燃气用户及相关单位和个人不得有下列行为：（一）擅自操作公用燃气阀门；（二）将燃气管道作为负重支架或者接地引线；
按引导语核对前两项禁止事项
-/
def check_7ab5320e6888_27 : Rule :=
  ⟨"燃气用户及相关单位和个人不得有下列行为", .ban, "擅自操作公用燃气阀门", "将燃气管道作为负重支架或者接地引线"⟩
theorem rule_7ab5320e6888_27 (e : Evidence) (i : Position) :
    review check_7ab5320e6888_27 e i = .prohibited ↔
    e.applies check_7ab5320e6888_27 i (words check_7ab5320e6888_27 i) = .yes ∧
    e.fact check_7ab5320e6888_27 i (words check_7ab5320e6888_27 i) = .yes :=
  positive_iff check_7ab5320e6888_27 e i
example : tests check_7ab5320e6888_27 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第三十六条（节选）　在燃气设施的安全保护范围内，不得从事下列活动：（一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；（二）取土或者种植深根植物；
按引导语核对前两项禁止事项
-/
def check_7ab5320e6888_36 : Rule :=
  ⟨"在燃气设施的安全保护范围内，不得从事下列活动", .ban, "建设占压地下燃气管线的建筑物、构筑物或者其他设施", "取土或者种植深根植物"⟩
theorem rule_7ab5320e6888_36 (e : Evidence) (i : Position) :
    review check_7ab5320e6888_36 e i = .prohibited ↔
    e.applies check_7ab5320e6888_36 i (words check_7ab5320e6888_36 i) = .yes ∧
    e.fact check_7ab5320e6888_36 i (words check_7ab5320e6888_36 i) = .yes :=
  positive_iff check_7ab5320e6888_36 e i
example : tests check_7ab5320e6888_36 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第十九条（节选）　在核心保护区内禁止从事下列活动：（一）摆摊设点，张挂广告；（二）使用明火；
按引导语核对前两项禁止事项
-/
def check_36e36358ffd1_19 : Rule :=
  ⟨"在核心保护区内禁止从事下列活动", .ban, "摆摊设点，张挂广告", "使用明火"⟩
theorem rule_36e36358ffd1_19 (e : Evidence) (i : Position) :
    review check_36e36358ffd1_19 e i = .prohibited ↔
    e.applies check_36e36358ffd1_19 i (words check_36e36358ffd1_19 i) = .yes ∧
    e.fact check_36e36358ffd1_19 i (words check_36e36358ffd1_19 i) = .yes :=
  positive_iff check_36e36358ffd1_19 e i
example : tests check_36e36358ffd1_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
