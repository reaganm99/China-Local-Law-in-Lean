import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第十五条（节选）　市、区人民政府应当建立城区河道生态补水长效机制，合理配置过境水，鼓励使用再生水，保障河道基本生态流量。
并列四项任务
-/
def check_dc52aa856450_15 : Rule := ⟨"市、区人民政府", "建立城区河道生态补水长效机制", "合理配置过境水", ["鼓励使用再生水", "保障河道基本生态流量"]⟩
theorem rule_dc52aa856450_15 (x : Record) :
    review check_dc52aa856450_15 x = .missing ↔ gap check_dc52aa856450_15 x :=
  missing_iff check_dc52aa856450_15 x
example : tests check_dc52aa856450_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第十七条（节选）　市、县（市）、区人民政府应急管理、消防救援、公安、住房城乡建设等部门应当建立协作机制，加强居民住宅区消防监督检查、火灾隐患核查、违法行为处罚、信息共享等方面的协作。
并列两项任务
-/
def check_a8c97fc4fc55_17 : Rule := ⟨"市、县（市）、区人民政府应急管理、消防救援、公安、住房城乡建设等部门", "建立协作机制", "加强居民住宅区消防监督检查、火灾隐患核查、违法行为处罚、信息共享等方面的协作", []⟩
theorem rule_a8c97fc4fc55_17 (x : Record) :
    review check_a8c97fc4fc55_17 x = .missing ↔ gap check_a8c97fc4fc55_17 x :=
  missing_iff check_a8c97fc4fc55_17 x
example : tests check_a8c97fc4fc55_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第四条（节选）　市人民政府应当建立市区饮用水水源生态保护补偿机制，促进市区饮用水水源保护与改善居民生活条件相协调。
并列两项任务
-/
def check_da10778a139f_4 : Rule := ⟨"市人民政府", "建立市区饮用水水源生态保护补偿机制", "促进市区饮用水水源保护与改善居民生活条件相协调", []⟩
theorem rule_da10778a139f_4 (x : Record) :
    review check_da10778a139f_4 x = .missing ↔ gap check_da10778a139f_4 x :=
  missing_iff check_da10778a139f_4 x
example : tests check_da10778a139f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第五条（节选）　市、县（市）、区人民政府及其有关部门应当采取多种形式，宣传普及气象灾害防御法律、法规和科学知识，开展各行业气象灾害防御技能培训，加强气象科普场馆和设施建设，提高社会公众气象灾害防御意识和应对能力。
并列五项任务
-/
def check_ee5e55183f5b_5 : Rule := ⟨"市、县（市）、区人民政府及其有关部门", "采取多种形式", "宣传普及气象灾害防御法律、法规和科学知识", ["开展各行业气象灾害防御技能培训", "加强气象科普场馆和设施建设", "提高社会公众气象灾害防御意识和应对能力"]⟩
theorem rule_ee5e55183f5b_5 (x : Record) :
    review check_ee5e55183f5b_5 x = .missing ↔ gap check_ee5e55183f5b_5 x :=
  missing_iff check_ee5e55183f5b_5 x
example : tests check_ee5e55183f5b_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第九条（节选）　市、县（市）、区人民政府应当组织气象主管机构和有关部门制定、公布气象灾害防御重点单位名录，加强对气象灾害防御重点单位的指导和监督管理。
并列两项任务
-/
def check_ee5e55183f5b_9 : Rule := ⟨"市、县（市）、区人民政府", "组织气象主管机构和有关部门制定、公布气象灾害防御重点单位名录", "加强对气象灾害防御重点单位的指导和监督管理", []⟩
theorem rule_ee5e55183f5b_9 (x : Record) :
    review check_ee5e55183f5b_9 x = .missing ↔ gap check_ee5e55183f5b_9 x :=
  missing_iff check_ee5e55183f5b_9 x
example : tests check_ee5e55183f5b_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第十六条（节选）　市、县（市）、区人民政府应当加强突发事件预警信息发布系统建设，完善气象灾害预报预警信息发布机制，推动精准靶向发布。
并列三项任务
-/
def check_ee5e55183f5b_16 : Rule := ⟨"市、县（市）、区人民政府", "加强突发事件预警信息发布系统建设", "完善气象灾害预报预警信息发布机制", ["推动精准靶向发布"]⟩
theorem rule_ee5e55183f5b_16 (x : Record) :
    review check_ee5e55183f5b_16 x = .missing ↔ gap check_ee5e55183f5b_16 x :=
  missing_iff check_ee5e55183f5b_16 x
example : tests check_ee5e55183f5b_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第十三条（节选）　市、县（市、区）人民政府退役军人事务部门以及淮海战役红色资源相关管理单位应当建立淮海战役烈士英名录管理机制，做好淮海战役烈士信息查询、增补、修订等工作。
并列两项任务
-/
def check_797cf8e6ff6f_13 : Rule := ⟨"市、县（市、区）人民政府退役军人事务部门以及淮海战役红色资源相关管理单位", "建立淮海战役烈士英名录管理机制", "做好淮海战役烈士信息查询、增补、修订等工作", []⟩
theorem rule_797cf8e6ff6f_13 (x : Record) :
    review check_797cf8e6ff6f_13 x = .missing ↔ gap check_797cf8e6ff6f_13 x :=
  missing_iff check_797cf8e6ff6f_13 x
example : tests check_797cf8e6ff6f_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第三十三条（节选）　市、县（市、区）文化和旅游（文物）部门应当指导开发淮海战役红色旅游线路、景点景区，培育淮海战役红色旅游品牌，推动淮海战役红色旅游与乡村旅游、研学旅游、科技旅游等业态融合发展。
并列三项任务
-/
def check_797cf8e6ff6f_33 : Rule := ⟨"市、县（市、区）文化和旅游（文物）部门", "指导开发淮海战役红色旅游线路、景点景区", "培育淮海战役红色旅游品牌", ["推动淮海战役红色旅游与乡村旅游、研学旅游、科技旅游等业态融合发展"]⟩
theorem rule_797cf8e6ff6f_33 (x : Record) :
    review check_797cf8e6ff6f_33 x = .missing ↔ gap check_797cf8e6ff6f_33 x :=
  missing_iff check_797cf8e6ff6f_33 x
example : tests check_797cf8e6ff6f_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第四十条（节选）　市、县（市、区）人民政府及其有关部门、淮海战役红色资源相关管理单位应当加强红色资源保护传承领域人才培养和队伍建设，组织开展管理人员、保护修复人员、讲解人员业务能力培训，提高职业素养和服务能力。
并列三项任务
-/
def check_797cf8e6ff6f_40 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、淮海战役红色资源相关管理单位", "加强红色资源保护传承领域人才培养和队伍建设", "组织开展管理人员、保护修复人员、讲解人员业务能力培训", ["提高职业素养和服务能力"]⟩
theorem rule_797cf8e6ff6f_40 (x : Record) :
    review check_797cf8e6ff6f_40 x = .missing ↔ gap check_797cf8e6ff6f_40 x :=
  missing_iff check_797cf8e6ff6f_40 x
example : tests check_797cf8e6ff6f_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当建立健全淮海战役红色资源保护传承多元投入机制，鼓励社会资本通过捐款、依法设立基金等方式参与淮海战役红色资源保护。
并列两项任务
-/
def check_797cf8e6ff6f_42 : Rule := ⟨"市、县（市、区）人民政府", "建立健全淮海战役红色资源保护传承多元投入机制", "鼓励社会资本通过捐款、依法设立基金等方式参与淮海战役红色资源保护", []⟩
theorem rule_797cf8e6ff6f_42 (x : Record) :
    review check_797cf8e6ff6f_42 x = .missing ↔ gap check_797cf8e6ff6f_42 x :=
  missing_iff check_797cf8e6ff6f_42 x
example : tests check_797cf8e6ff6f_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第二十二条（节选）　市、县（区）人民政府应当统筹协调与黄河故道湿地保护相关的基础设施和公共服务设施建设，推动科学、节约利用湿地资源。
并列两项任务
-/
def check_7594c013bc0d_22 : Rule := ⟨"市、县（区）人民政府", "统筹协调与黄河故道湿地保护相关的基础设施和公共服务设施建设", "推动科学、节约利用湿地资源", []⟩
theorem rule_7594c013bc0d_22 (x : Record) :
    review check_7594c013bc0d_22 x = .missing ↔ gap check_7594c013bc0d_22 x :=
  missing_iff check_7594c013bc0d_22 x
example : tests check_7594c013bc0d_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第二十五条（节选）　市、县（区）人民政府应当建立黄河故道湿地保护行政执法协调联动机制，组织、协调公安、自然资源、生态环境、水利、农业农村、文化广电和旅游、乡村振兴等部门和黄河故道湿地所在地人民政府定期召开联席会议，开展联合执法行动。
并列三项任务
-/
def check_7594c013bc0d_25 : Rule := ⟨"市、县（区）人民政府", "建立黄河故道湿地保护行政执法协调联动机制", "组织、协调公安、自然资源、生态环境、水利、农业农村、文化广电和旅游、乡村振兴等部门和黄河故道湿地所在地人民政府定期召开联席会议", ["开展联合执法行动"]⟩
theorem rule_7594c013bc0d_25 (x : Record) :
    review check_7594c013bc0d_25 x = .missing ↔ gap check_7594c013bc0d_25 x :=
  missing_iff check_7594c013bc0d_25 x
example : tests check_7594c013bc0d_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商丘市黄河故道生态林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53
原文节选
第十一条（节选）　市、县、区人民政府应当落实黄河故道生态林防灭火责任制，组织领导林业、应急管理、气象等部门和消防救援机构按照职责分工密切配合做好森林火灾的科学预防、扑救和处置工作，加强防灭火设施建设和物资储备，开展防灭火演练和巡查。
并列四项任务
-/
def check_aba14773c211_11 : Rule := ⟨"市、县、区人民政府", "落实黄河故道生态林防灭火责任制", "组织领导林业、应急管理、气象等部门和消防救援机构按照职责分工密切配合做好森林火灾的科学预防、扑救和处置工作", ["加强防灭火设施建设和物资储备", "开展防灭火演练和巡查"]⟩
theorem rule_aba14773c211_11 (x : Record) :
    review check_aba14773c211_11 x = .missing ↔ gap check_aba14773c211_11 x :=
  missing_iff check_aba14773c211_11 x
example : tests check_aba14773c211_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
