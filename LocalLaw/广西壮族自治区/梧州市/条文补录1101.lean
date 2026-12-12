import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第七条（节选）　市、县（市、区）人民政府应当制定相关政策，增加财政投入，扶持、促进农贸市场的建设和提升改造。
并列三项任务
-/
def check_9ea75464c5aa_7 : Rule := ⟨"市、县（市、区）人民政府", "制定相关政策", "增加财政投入", ["扶持、促进农贸市场的建设和提升改造"]⟩
theorem rule_9ea75464c5aa_7 (x : Record) :
    review check_9ea75464c5aa_7 x = .missing ↔ gap check_9ea75464c5aa_7 x :=
  missing_iff check_9ea75464c5aa_7 x
example : tests check_9ea75464c5aa_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第十三条（节选）　市、县（市、区）人民政府应当依法制定并实施辖区范围内造成环境污染的宝石加工单位和个人搬迁计划，引导其进入宝石加工园区开展生产经营活动。
并列两项任务
-/
def check_eced47e0f1b6_13 : Rule := ⟨"市、县（市、区）人民政府", "依法制定并实施辖区范围内造成环境污染的宝石加工单位和个人搬迁计划", "引导其进入宝石加工园区开展生产经营活动", []⟩
theorem rule_eced47e0f1b6_13 (x : Record) :
    review check_eced47e0f1b6_13 x = .missing ↔ gap check_eced47e0f1b6_13 x :=
  missing_iff check_eced47e0f1b6_13 x
example : tests check_eced47e0f1b6_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第十条（节选）　市、县（市、区）人民政府交通运输部门应当加强对长途汽车、公共汽车、出租车、网约车等客运经营单位的监督管理，引导从业人员提高职业道德和文明素质，提升文明服务水平。
并列三项任务
-/
def check_1e87e22ea954_10 : Rule := ⟨"市、县（市、区）人民政府交通运输部门", "加强对长途汽车、公共汽车、出租车、网约车等客运经营单位的监督管理", "引导从业人员提高职业道德和文明素质", ["提升文明服务水平"]⟩
theorem rule_1e87e22ea954_10 (x : Record) :
    review check_1e87e22ea954_10 x = .missing ↔ gap check_1e87e22ea954_10 x :=
  missing_iff check_1e87e22ea954_10 x
example : tests check_1e87e22ea954_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第十一条（节选）　市、县（市、区）人民政府教育行政部门应当加强文明校园建设，督促学校加强师德师风建设，规范教育教学行为；
并列三项任务
-/
def check_1e87e22ea954_11 : Rule := ⟨"市、县（市、区）人民政府教育行政部门", "加强文明校园建设", "督促学校加强师德师风建设", ["规范教育教学行为"]⟩
theorem rule_1e87e22ea954_11 (x : Record) :
    review check_1e87e22ea954_11 x = .missing ↔ gap check_1e87e22ea954_11 x :=
  missing_iff check_1e87e22ea954_11 x
example : tests check_1e87e22ea954_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第十三条（节选）　市、县（市、区）人民政府卫生健康部门应当推进完善医疗卫生设施，普及卫生健康知识，建立健全医疗卫生行业文明行为规范，推动医德医风建设，维护良好的医疗环境。
并列五项任务
-/
def check_1e87e22ea954_13 : Rule := ⟨"市、县（市、区）人民政府卫生健康部门", "推进完善医疗卫生设施", "普及卫生健康知识", ["建立健全医疗卫生行业文明行为规范", "推动医德医风建设", "维护良好的医疗环境"]⟩
theorem rule_1e87e22ea954_13 (x : Record) :
    review check_1e87e22ea954_13 x = .missing ↔ gap check_1e87e22ea954_13 x :=
  missing_iff check_1e87e22ea954_13 x
example : tests check_1e87e22ea954_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第十七条（节选）　县（市、区）人民政府应当加强对老旧小区的指导和管理，推动老旧小区通过市场化管理、单位自管、业主自行管理等模式提升小区文明建设水平。
并列两项任务
-/
def check_1e87e22ea954_17 : Rule := ⟨"县（市、区）人民政府", "加强对老旧小区的指导和管理", "推动老旧小区通过市场化管理、单位自管、业主自行管理等模式提升小区文明建设水平", []⟩
theorem rule_1e87e22ea954_17 (x : Record) :
    review check_1e87e22ea954_17 x = .missing ↔ gap check_1e87e22ea954_17 x :=
  missing_iff check_1e87e22ea954_17 x
example : tests check_1e87e22ea954_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第十九条（节选）　市、县（市、区）人民政府政务服务机构和公共服务机构应当制定文明服务规范，公开服务承诺，提供便捷高效、文明礼貌服务。
并列三项任务
-/
def check_1e87e22ea954_19 : Rule := ⟨"市、县（市、区）人民政府政务服务机构和公共服务机构", "制定文明服务规范", "公开服务承诺", ["提供便捷高效、文明礼貌服务"]⟩
theorem rule_1e87e22ea954_19 (x : Record) :
    review check_1e87e22ea954_19 x = .missing ↔ gap check_1e87e22ea954_19 x :=
  missing_iff check_1e87e22ea954_19 x
example : tests check_1e87e22ea954_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第十一条（节选）　市、县（市、区）人民政府应当加大文化旅游项目招商引资力度，引进和培育旅游骨干企业和旅游集团，推动文化旅游业规模化、品牌化发展。
并列三项任务
-/
def check_45404e6a94eb_11 : Rule := ⟨"市、县（市、区）人民政府", "加大文化旅游项目招商引资力度", "引进和培育旅游骨干企业和旅游集团", ["推动文化旅游业规模化、品牌化发展"]⟩
theorem rule_45404e6a94eb_11 (x : Record) :
    review check_45404e6a94eb_11 x = .missing ↔ gap check_45404e6a94eb_11 x :=
  missing_iff check_45404e6a94eb_11 x
example : tests check_45404e6a94eb_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当引导发展集夜演、夜展、夜购、夜食、夜宿等为一体的夜间文化旅游消费集聚区，推动夜间文化旅游经济发展。
并列两项任务
-/
def check_45404e6a94eb_22 : Rule := ⟨"市、县（市、区）人民政府", "引导发展集夜演、夜展、夜购、夜食、夜宿等为一体的夜间文化旅游消费集聚区", "推动夜间文化旅游经济发展", []⟩
theorem rule_45404e6a94eb_22 (x : Record) :
    review check_45404e6a94eb_22 x = .missing ↔ gap check_45404e6a94eb_22 x :=
  missing_iff check_45404e6a94eb_22 x
example : tests check_45404e6a94eb_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第三十条（节选）　市、县（市、区）人民政府应当完善文化旅游公共服务体系，加强文化旅游服务中心、通信网络、供水、供电、旅游厕所、医疗、环境卫生、适老化设施、无障碍设施、母婴设施等建设，规范设置文化旅游指示标识。
并列三项任务
-/
def check_45404e6a94eb_30 : Rule := ⟨"市、县（市、区）人民政府", "完善文化旅游公共服务体系", "加强文化旅游服务中心、通信网络、供水、供电、旅游厕所、医疗、环境卫生、适老化设施、无障碍设施、母婴设施等建设", ["规范设置文化旅游指示标识"]⟩
theorem rule_45404e6a94eb_30 (x : Record) :
    review check_45404e6a94eb_30 x = .missing ↔ gap check_45404e6a94eb_30 x :=
  missing_iff check_45404e6a94eb_30 x
example : tests check_45404e6a94eb_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当优化旅游交通体系，加强机场、车站、码头等与景区之间以及景区与景区之间的衔接。
并列两项任务
-/
def check_45404e6a94eb_31 : Rule := ⟨"市、县（市、区）人民政府", "优化旅游交通体系", "加强机场、车站、码头等与景区之间以及景区与景区之间的衔接", []⟩
theorem rule_45404e6a94eb_31 (x : Record) :
    review check_45404e6a94eb_31 x = .missing ↔ gap check_45404e6a94eb_31 x :=
  missing_iff check_45404e6a94eb_31 x
example : tests check_45404e6a94eb_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第二十一条（节选）　梧州市、藤县人民政府及有关部门应当发挥区域优势，建设狮舞文化联盟，加强对外交流合作，鼓励和支持藤县狮舞的保护责任单位、代表性传承人以及狮舞团队开展国内外展演、比赛、传习、研讨活动。
并列四项任务
-/
def check_e83b47643908_21 : Rule := ⟨"梧州市、藤县人民政府及有关部门", "发挥区域优势", "建设狮舞文化联盟", ["加强对外交流合作", "鼓励和支持藤县狮舞的保护责任单位、代表性传承人以及狮舞团队开展国内外展演、比赛、传习、研讨活动"]⟩
theorem rule_e83b47643908_21 (x : Record) :
    review check_e83b47643908_21 x = .missing ↔ gap check_e83b47643908_21 x :=
  missing_iff check_e83b47643908_21 x
example : tests check_e83b47643908_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
