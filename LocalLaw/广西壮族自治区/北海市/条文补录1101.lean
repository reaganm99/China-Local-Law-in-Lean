import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文节选
第五条（节选）　市、县（区）人民政府应当加强对养犬管理工作的领导，建立养犬管理协调工作机制，建立健全信息共享、动态监督、联合执法等制度，加强养犬管理队伍和犬只收容救助场所建设。
并列四项任务
-/
def check_87a1d7fc743c_5 : Rule := ⟨"市、县（区）人民政府", "加强对养犬管理工作的领导", "建立养犬管理协调工作机制", ["建立健全信息共享、动态监督、联合执法等制度", "加强养犬管理队伍和犬只收容救助场所建设"]⟩
theorem rule_87a1d7fc743c_5 (x : Record) :
    review check_87a1d7fc743c_5 x = .missing ↔ gap check_87a1d7fc743c_5 x :=
  missing_iff check_87a1d7fc743c_5 x
example : tests check_87a1d7fc743c_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第三十四条（节选）　市容环境卫生行政主管部门应当制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范，公布生活垃圾分类指导目录，加强监督管理。
并列三项任务
-/
def check_1a2c3b94b74e_34 : Rule := ⟨"市容环境卫生行政主管部门", "制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范", "公布生活垃圾分类指导目录", ["加强监督管理"]⟩
theorem rule_1a2c3b94b74e_34 (x : Record) :
    review check_1a2c3b94b74e_34 x = .missing ↔ gap check_1a2c3b94b74e_34 x :=
  missing_iff check_1a2c3b94b74e_34 x
example : tests check_1a2c3b94b74e_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第五条（节选）　市、县（区）人民政府应当加强对民宿管理工作的领导，建立民宿发展统筹协调工作机制，加强对民宿经营活动的监督检查，保障民宿业持续健康发展。
并列四项任务
-/
def check_81b656b923e3_5 : Rule := ⟨"市、县（区）人民政府", "加强对民宿管理工作的领导", "建立民宿发展统筹协调工作机制", ["加强对民宿经营活动的监督检查", "保障民宿业持续健康发展"]⟩
theorem rule_81b656b923e3_5 (x : Record) :
    review check_81b656b923e3_5 x = .missing ↔ gap check_81b656b923e3_5 x :=
  missing_iff check_81b656b923e3_5 x
example : tests check_81b656b923e3_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第二十二条（节选）　市、县（区）人民政府旅游文化行政主管部门应当整合、开发海丝史迹旅游资源，鼓励社会力量开发海丝史迹旅游产品，发展特色旅游产业。
并列三项任务
-/
def check_cdb6d0aa831b_22 : Rule := ⟨"市、县（区）人民政府旅游文化行政主管部门", "整合、开发海丝史迹旅游资源", "鼓励社会力量开发海丝史迹旅游产品", ["发展特色旅游产业"]⟩
theorem rule_cdb6d0aa831b_22 (x : Record) :
    review check_cdb6d0aa831b_22 x = .missing ↔ gap check_cdb6d0aa831b_22 x :=
  missing_iff check_cdb6d0aa831b_22 x
example : tests check_cdb6d0aa831b_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第二十三条（节选）　市、县（区）人民政府应当组织文物、市场监督管理等有关部门加强对海丝史迹名称、标识的保护和品牌文化的建设、传播，推动海丝史迹知识产权保护工作。
并列两项任务
-/
def check_cdb6d0aa831b_23 : Rule := ⟨"市、县（区）人民政府", "组织文物、市场监督管理等有关部门加强对海丝史迹名称、标识的保护和品牌文化的建设、传播", "推动海丝史迹知识产权保护工作", []⟩
theorem rule_cdb6d0aa831b_23 (x : Record) :
    review check_cdb6d0aa831b_23 x = .missing ↔ gap check_cdb6d0aa831b_23 x :=
  missing_iff check_cdb6d0aa831b_23 x
example : tests check_cdb6d0aa831b_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第二十四条（节选）　市、县（区）人民政府及其文物行政部门应当组织高等院校、科研机构开展海上丝绸之路及其文化遗产保护的科学研究，提高海丝史迹保护和合理利用的科学水平。
并列两项任务
-/
def check_cdb6d0aa831b_24 : Rule := ⟨"市、县（区）人民政府及其文物行政部门", "组织高等院校、科研机构开展海上丝绸之路及其文化遗产保护的科学研究", "提高海丝史迹保护和合理利用的科学水平", []⟩
theorem rule_cdb6d0aa831b_24 (x : Record) :
    review check_cdb6d0aa831b_24 x = .missing ↔ gap check_cdb6d0aa831b_24 x :=
  missing_iff check_cdb6d0aa831b_24 x
example : tests check_cdb6d0aa831b_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第四条（节选）　市、县（区）、乡（镇）人民政府应当采取措施，加强本行政区域内矿产资源的保护，依法维护本行政区域内的矿业秩序，保护探矿权、采矿权不受侵犯，保障勘查作业区和矿区的正常生产秩序和工作秩序。
并列五项任务
-/
def check_acc68d3d4573_4 : Rule := ⟨"市、县（区）、乡（镇）人民政府", "采取措施", "加强本行政区域内矿产资源的保护", ["依法维护本行政区域内的矿业秩序", "保护探矿权、采矿权不受侵犯", "保障勘查作业区和矿区的正常生产秩序和工作秩序"]⟩
theorem rule_acc68d3d4573_4 (x : Record) :
    review check_acc68d3d4573_4 x = .missing ↔ gap check_acc68d3d4573_4 x :=
  missing_iff check_acc68d3d4573_4 x
example : tests check_acc68d3d4573_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第十一条（节选）　工会、共青团、妇联、残联等群团组织应当发挥自身优势，积极参与网格化服务管理工作。
并列两项任务
-/
def check_bd1c3c02e585_11 : Rule := ⟨"工会、共青团、妇联、残联等群团组织", "发挥自身优势", "积极参与网格化服务管理工作", []⟩
theorem rule_bd1c3c02e585_11 (x : Record) :
    review check_bd1c3c02e585_11 x = .missing ↔ gap check_bd1c3c02e585_11 x :=
  missing_iff check_bd1c3c02e585_11 x
example : tests check_bd1c3c02e585_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第十五条（节选）　市、县（区）人民政府应当推动大数据、云计算、人工智能等新技术的融合应用，拓展人工智能应用场景，加强基层智慧治理能力建设，提升社会治理智能化、现代化水平，提高网格化联动治理效能。
并列五项任务
-/
def check_bd1c3c02e585_15 : Rule := ⟨"市、县（区）人民政府", "推动大数据、云计算、人工智能等新技术的融合应用", "拓展人工智能应用场景", ["加强基层智慧治理能力建设", "提升社会治理智能化、现代化水平", "提高网格化联动治理效能"]⟩
theorem rule_bd1c3c02e585_15 (x : Record) :
    review check_bd1c3c02e585_15 x = .missing ↔ gap check_bd1c3c02e585_15 x :=
  missing_iff check_bd1c3c02e585_15 x
example : tests check_bd1c3c02e585_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
