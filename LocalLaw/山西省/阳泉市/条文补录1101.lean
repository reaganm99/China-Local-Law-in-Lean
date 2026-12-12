import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第六条（节选）　市、县（区）人民政府住房和城乡建设行政主管部门应当采取多种形式，开展住宅专项维修资金管理的宣传普及工作。
并列两项任务
-/
def check_28d1f0f418bf_6 : Rule := ⟨"市、县（区）人民政府住房和城乡建设行政主管部门", "采取多种形式", "开展住宅专项维修资金管理的宣传普及工作", []⟩
theorem rule_28d1f0f418bf_6 (x : Record) :
    review check_28d1f0f418bf_6 x = .missing ↔ gap check_28d1f0f418bf_6 x :=
  missing_iff check_28d1f0f418bf_6 x
example : tests check_28d1f0f418bf_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第十七条（节选）　乡(镇)人民政府应当加强农村自建房屋质量安全建筑施工活动的监督管理，建立日常巡查制度。
并列两项任务
-/
def check_853157b2be41_17 : Rule := ⟨"乡(镇)人民政府", "加强农村自建房屋质量安全建筑施工活动的监督管理", "建立日常巡查制度", []⟩
theorem rule_853157b2be41_17 (x : Record) :
    review check_853157b2be41_17 x = .missing ↔ gap check_853157b2be41_17 x :=
  missing_iff check_853157b2be41_17 x
example : tests check_853157b2be41_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第三十条（节选）　国家机关、企事业单位、社会团体和其他社会组织应当建立和完善节约用水制度，强化节约用水管理。
并列两项任务
-/
def check_f00cbfab531b_30 : Rule := ⟨"国家机关、企事业单位、社会团体和其他社会组织", "建立和完善节约用水制度", "强化节约用水管理", []⟩
theorem rule_f00cbfab531b_30 (x : Record) :
    review check_f00cbfab531b_30 x = .missing ↔ gap check_f00cbfab531b_30 x :=
  missing_iff check_f00cbfab531b_30 x
example : tests check_f00cbfab531b_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第四条（节选）　市、县（区）人民政府应当保障并加大大气污染防治工作的财政投入，支持大气污染防治科学技术研究、开发和成果应用，鼓励、引导社会力量积极参与大气污染防治。
并列三项任务
-/
def check_e7df511470a1_4 : Rule := ⟨"市、县（区）人民政府", "保障并加大大气污染防治工作的财政投入", "支持大气污染防治科学技术研究、开发和成果应用", ["鼓励、引导社会力量积极参与大气污染防治"]⟩
theorem rule_e7df511470a1_4 (x : Record) :
    review check_e7df511470a1_4 x = .missing ↔ gap check_e7df511470a1_4 x :=
  missing_iff check_e7df511470a1_4 x
example : tests check_e7df511470a1_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第三十四条（节选）　市、县（区）人民政府应当推动转变农业生产方式，发展农业循环经济，加大对废弃物综合处理的支持力度，加强对农业生产经营活动排放大气污染物的控制。
并列四项任务
-/
def check_e7df511470a1_34 : Rule := ⟨"市、县（区）人民政府", "推动转变农业生产方式", "发展农业循环经济", ["加大对废弃物综合处理的支持力度", "加强对农业生产经营活动排放大气污染物的控制"]⟩
theorem rule_e7df511470a1_34 (x : Record) :
    review check_e7df511470a1_34 x = .missing ↔ gap check_e7df511470a1_34 x :=
  missing_iff check_e7df511470a1_34 x
example : tests check_e7df511470a1_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第八条（节选）　市、县（区）人民政府及其有关部门应当支持高等院校、科研机构及其他组织和个人开展硒资源保护和利用基础研究，加强现代生物和营养强化技术研究，促进科研成果在土壤、农作物、农产品等领域的转化应用和推广。
并列三项任务
-/
def check_ae9c86965c4f_8 : Rule := ⟨"市、县（区）人民政府及其有关部门", "支持高等院校、科研机构及其他组织和个人开展硒资源保护和利用基础研究", "加强现代生物和营养强化技术研究", ["促进科研成果在土壤、农作物、农产品等领域的转化应用和推广"]⟩
theorem rule_ae9c86965c4f_8 (x : Record) :
    review check_ae9c86965c4f_8 x = .missing ↔ gap check_ae9c86965c4f_8 x :=
  missing_iff check_ae9c86965c4f_8 x
example : tests check_ae9c86965c4f_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第十条（节选）　市、县（区）人民政府及其有关部门应当加强富硒农业产业示范基地建设，培育规模化龙头企业、创新型中小企业、标准化种养基地，支持富硒农业生产经营主体专业化、精细化、规模化、差异化发展，发挥示范带动作用。
并列四项任务
-/
def check_ae9c86965c4f_10 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强富硒农业产业示范基地建设", "培育规模化龙头企业、创新型中小企业、标准化种养基地", ["支持富硒农业生产经营主体专业化、精细化、规模化、差异化发展", "发挥示范带动作用"]⟩
theorem rule_ae9c86965c4f_10 (x : Record) :
    review check_ae9c86965c4f_10 x = .missing ↔ gap check_ae9c86965c4f_10 x :=
  missing_iff check_ae9c86965c4f_10 x
example : tests check_ae9c86965c4f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第十二条（节选）　市、县（区）人民政府及其有关部门应当加强富硒农业智慧管理系统建设，推动智能技术在农业生产中的应用，提高富硒农业智能化管理水平。
并列三项任务
-/
def check_ae9c86965c4f_12 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强富硒农业智慧管理系统建设", "推动智能技术在农业生产中的应用", ["提高富硒农业智能化管理水平"]⟩
theorem rule_ae9c86965c4f_12 (x : Record) :
    review check_ae9c86965c4f_12 x = .missing ↔ gap check_ae9c86965c4f_12 x :=
  missing_iff check_ae9c86965c4f_12 x
example : tests check_ae9c86965c4f_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第十三条（节选）　市、县（区）人民政府应当加强区域公用品牌建设，建立健全品牌培育、营销和保护机制，促进区域公用品牌、企业品牌、产品品牌协同发展。
并列三项任务
-/
def check_ae9c86965c4f_13 : Rule := ⟨"市、县（区）人民政府", "加强区域公用品牌建设", "建立健全品牌培育、营销和保护机制", ["促进区域公用品牌、企业品牌、产品品牌协同发展"]⟩
theorem rule_ae9c86965c4f_13 (x : Record) :
    review check_ae9c86965c4f_13 x = .missing ↔ gap check_ae9c86965c4f_13 x :=
  missing_iff check_ae9c86965c4f_13 x
example : tests check_ae9c86965c4f_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第十四条（节选）　市、县（区）人民政府及其有关部门应当组织开展富硒农产品博览会、招商推介会等品牌宣传活动，促进对外交流合作，提高品牌影响力。
并列三项任务
-/
def check_ae9c86965c4f_14 : Rule := ⟨"市、县（区）人民政府及其有关部门", "组织开展富硒农产品博览会、招商推介会等品牌宣传活动", "促进对外交流合作", ["提高品牌影响力"]⟩
theorem rule_ae9c86965c4f_14 (x : Record) :
    review check_ae9c86965c4f_14 x = .missing ↔ gap check_ae9c86965c4f_14 x :=
  missing_iff check_ae9c86965c4f_14 x
example : tests check_ae9c86965c4f_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第十七条（节选）　市、县（区）人民政府及其有关部门应当推动富硒农业与文化、旅游、康养等产业深度融合，构建产业融合、多元发展格局。
并列两项任务
-/
def check_ae9c86965c4f_17 : Rule := ⟨"市、县（区）人民政府及其有关部门", "推动富硒农业与文化、旅游、康养等产业深度融合", "构建产业融合、多元发展格局", []⟩
theorem rule_ae9c86965c4f_17 (x : Record) :
    review check_ae9c86965c4f_17 x = .missing ↔ gap check_ae9c86965c4f_17 x :=
  missing_iff check_ae9c86965c4f_17 x
example : tests check_ae9c86965c4f_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第十九条（节选）　有关行业协会、社会团体、商会等组织应当加强行业自律，规范行业行为，开展行业诚信建设，引导行业健康有序发展。
并列四项任务
-/
def check_ae9c86965c4f_19 : Rule := ⟨"有关行业协会、社会团体、商会等组织", "加强行业自律", "规范行业行为", ["开展行业诚信建设", "引导行业健康有序发展"]⟩
theorem rule_ae9c86965c4f_19 (x : Record) :
    review check_ae9c86965c4f_19 x = .missing ↔ gap check_ae9c86965c4f_19 x :=
  missing_iff check_ae9c86965c4f_19 x
example : tests check_ae9c86965c4f_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第二十条（节选）　市、县（区）人民政府及其有关部门应当加强富硒农业领域信用体系建设，加强对相关生产经营主体的信用分类管理。
并列两项任务
-/
def check_ae9c86965c4f_20 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强富硒农业领域信用体系建设", "加强对相关生产经营主体的信用分类管理", []⟩
theorem rule_ae9c86965c4f_20 (x : Record) :
    review check_ae9c86965c4f_20 x = .missing ↔ gap check_ae9c86965c4f_20 x :=
  missing_iff check_ae9c86965c4f_20 x
example : tests check_ae9c86965c4f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第四条（节选）　市、县（区）人民政府应当加强机动车和非道路移动机械排放污染防治领导工作，建立健全监督管理体系和协调工作机制。
并列两项任务
-/
def check_206f65518703_4 : Rule := ⟨"市、县（区）人民政府", "加强机动车和非道路移动机械排放污染防治领导工作", "建立健全监督管理体系和协调工作机制", []⟩
theorem rule_206f65518703_4 (x : Record) :
    review check_206f65518703_4 x = .missing ↔ gap check_206f65518703_4 x :=
  missing_iff check_206f65518703_4 x
example : tests check_206f65518703_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第十一条（节选）　市、县（区）人民政府应当制定和实施健康教育和健康促进规划，加强健康教育和健康促进的人才队伍建设，建立健全健康教育和健康促进的工作网络。
并列三项任务
-/
def check_3ae52e018cc5_11 : Rule := ⟨"市、县（区）人民政府", "制定和实施健康教育和健康促进规划", "加强健康教育和健康促进的人才队伍建设", ["建立健全健康教育和健康促进的工作网络"]⟩
theorem rule_3ae52e018cc5_11 (x : Record) :
    review check_3ae52e018cc5_11 x = .missing ↔ gap check_3ae52e018cc5_11 x :=
  missing_iff check_3ae52e018cc5_11 x
example : tests check_3ae52e018cc5_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第十四条（节选）　市、县（区）人民政府应当制定环境卫生治理规划，完善环境卫生基础设施，建立环境卫生管理长效机制，组织开展环境卫生治理活动。
并列四项任务
-/
def check_3ae52e018cc5_14 : Rule := ⟨"市、县（区）人民政府", "制定环境卫生治理规划", "完善环境卫生基础设施", ["建立环境卫生管理长效机制", "组织开展环境卫生治理活动"]⟩
theorem rule_3ae52e018cc5_14 (x : Record) :
    review check_3ae52e018cc5_14 x = .missing ↔ gap check_3ae52e018cc5_14 x :=
  missing_iff check_3ae52e018cc5_14 x
example : tests check_3ae52e018cc5_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第二十条（节选）　文化和旅游、教育等部门应当指导文艺表演团体、演出场所经营单位等相关单位加强合作，开展宣传与交流活动。
并列两项任务
-/
def check_c71f2b232db9_20 : Rule := ⟨"文化和旅游、教育等部门", "指导文艺表演团体、演出场所经营单位等相关单位加强合作", "开展宣传与交流活动", []⟩
theorem rule_c71f2b232db9_20 (x : Record) :
    review check_c71f2b232db9_20 x = .missing ↔ gap check_c71f2b232db9_20 x :=
  missing_iff check_c71f2b232db9_20 x
example : tests check_c71f2b232db9_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第三条（节选）　市、县（区）人民政府应当加强道路交通安全管理工作的领导，制定道路交通安全规划，落实道路交通安全领导责任制；
并列三项任务
-/
def check_aaa2613985c0_3 : Rule := ⟨"市、县（区）人民政府", "加强道路交通安全管理工作的领导", "制定道路交通安全规划", ["落实道路交通安全领导责任制"]⟩
theorem rule_aaa2613985c0_3 (x : Record) :
    review check_aaa2613985c0_3 x = .missing ↔ gap check_aaa2613985c0_3 x :=
  missing_iff check_aaa2613985c0_3 x
example : tests check_aaa2613985c0_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文节选
第十三条（节选）　市、县（区）人民政府应当推广应用科技手段，组织有关部门建立监测系统和数据平台，加强野外用火监测、预警与防控工作。
并列三项任务
-/
def check_f817f495db3f_13 : Rule := ⟨"市、县（区）人民政府", "推广应用科技手段", "组织有关部门建立监测系统和数据平台", ["加强野外用火监测、预警与防控工作"]⟩
theorem rule_f817f495db3f_13 (x : Record) :
    review check_f817f495db3f_13 x = .missing ↔ gap check_f817f495db3f_13 x :=
  missing_iff check_f817f495db3f_13 x
example : tests check_f817f495db3f_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文节选
第八条（节选）　市、县（区）人民政府应当采取多种形式，开展黑热病防治知识宣传教育工作。
并列两项任务
-/
def check_1ee0c16b754a_8 : Rule := ⟨"市、县（区）人民政府", "采取多种形式", "开展黑热病防治知识宣传教育工作", []⟩
theorem rule_1ee0c16b754a_8 (x : Record) :
    review check_1ee0c16b754a_8 x = .missing ↔ gap check_1ee0c16b754a_8 x :=
  missing_iff check_1ee0c16b754a_8 x
example : tests check_1ee0c16b754a_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
