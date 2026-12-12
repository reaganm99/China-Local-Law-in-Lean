import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第二十二条（节选）　市、卫河流域县级生态环境主管部门应当明确入河排污口设置、检查、监测、关闭等管理要求，规范入河排污口管理。
并列两项任务
-/
def check_856b8d6d6417_22 : Rule := ⟨"市、卫河流域县级生态环境主管部门", "明确入河排污口设置、检查、监测、关闭等管理要求", "规范入河排污口管理", []⟩
theorem rule_856b8d6d6417_22 (x : Record) :
    review check_856b8d6d6417_22 x = .missing ↔ gap check_856b8d6d6417_22 x :=
  missing_iff check_856b8d6d6417_22 x
example : tests check_856b8d6d6417_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第十四条（节选）　市、县（区）人民政府及其发展改革、工业和信息化、财政、水行政、生态环境、住房和城乡建设、农业农村等主管部门应当加快推进产业结构调整和技术改造，加强城市污水处理工作，加大节约用水方面的投入，推广节约用水新技术、新工艺，发展节水型工业、农业和服务业，建设节水型社会。
并列六项任务
-/
def check_dbaa281283b3_14 : Rule := ⟨"市、县（区）人民政府及其发展改革、工业和信息化、财政、水行政、生态环境、住房和城乡建设、农业农村等主管部门", "加快推进产业结构调整和技术改造", "加强城市污水处理工作", ["加大节约用水方面的投入", "推广节约用水新技术、新工艺", "发展节水型工业、农业和服务业", "建设节水型社会"]⟩
theorem rule_dbaa281283b3_14 (x : Record) :
    review check_dbaa281283b3_14 x = .missing ↔ gap check_dbaa281283b3_14 x :=
  missing_iff check_dbaa281283b3_14 x
example : tests check_dbaa281283b3_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第十六条（节选）　市、县（区）人民政府应当加强湿地保护和管理，发挥湿地净化水质、修复水生态、补给涵养地下水的功能和作用。
并列两项任务
-/
def check_dbaa281283b3_16 : Rule := ⟨"市、县（区）人民政府", "加强湿地保护和管理", "发挥湿地净化水质、修复水生态、补给涵养地下水的功能和作用", []⟩
theorem rule_dbaa281283b3_16 (x : Record) :
    review check_dbaa281283b3_16 x = .missing ↔ gap check_dbaa281283b3_16 x :=
  missing_iff check_dbaa281283b3_16 x
example : tests check_dbaa281283b3_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第九条（节选）　市人民代表大会常务委员会应当加强立法智库建设，发挥专家在立法论证咨询、立法理论研究和立法人才培养等方面的作用。
并列两项任务
-/
def check_5839faa4836e_9 : Rule := ⟨"市人民代表大会常务委员会", "加强立法智库建设", "发挥专家在立法论证咨询、立法理论研究和立法人才培养等方面的作用", []⟩
theorem rule_5839faa4836e_9 (x : Record) :
    review check_5839faa4836e_9 x = .missing ↔ gap check_5839faa4836e_9 x :=
  missing_iff check_5839faa4836e_9 x
example : tests check_5839faa4836e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第六条（节选）　社会团体、企业事业单位和其他组织应当发挥各自优势，宣传城市生活垃圾分类知识，推动全社会参与生活垃圾分类、源头减量活动。
并列三项任务
-/
def check_2c08dbbbb647_6 : Rule := ⟨"社会团体、企业事业单位和其他组织", "发挥各自优势", "宣传城市生活垃圾分类知识", ["推动全社会参与生活垃圾分类、源头减量活动"]⟩
theorem rule_2c08dbbbb647_6 (x : Record) :
    review check_2c08dbbbb647_6 x = .missing ↔ gap check_2c08dbbbb647_6 x :=
  missing_iff check_2c08dbbbb647_6 x
example : tests check_2c08dbbbb647_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第二十条（节选）　市、县、区环境卫生主管部门应当制定本区域城市生活垃圾收集、运输、处理应急预案，建立应急管理机制。
并列两项任务
-/
def check_2c08dbbbb647_20 : Rule := ⟨"市、县、区环境卫生主管部门", "制定本区域城市生活垃圾收集、运输、处理应急预案", "建立应急管理机制", []⟩
theorem rule_2c08dbbbb647_20 (x : Record) :
    review check_2c08dbbbb647_20 x = .missing ↔ gap check_2c08dbbbb647_20 x :=
  missing_iff check_2c08dbbbb647_20 x
example : tests check_2c08dbbbb647_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第十八条（节选）　市、县、区人民政府应当建立健全相关政策，支持养老服务与健康、养生、旅游、文化、健身、休闲等产业融合发展。
并列两项任务
-/
def check_cf4b205d10d3_18 : Rule := ⟨"市、县、区人民政府", "建立健全相关政策", "支持养老服务与健康、养生、旅游、文化、健身、休闲等产业融合发展", []⟩
theorem rule_cf4b205d10d3_18 (x : Record) :
    review check_cf4b205d10d3_18 x = .missing ↔ gap check_cf4b205d10d3_18 x :=
  missing_iff check_cf4b205d10d3_18 x
example : tests check_cf4b205d10d3_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第四条（节选）　市、县（区）人民政府应当建立和完善循环经济生态城市建设的目标责任制，建立领导干部离任循环经济和生态环保工作评估审计机制，并建立相应的行政责任追究制度。
并列三项任务
-/
def check_815670e9a2aa_4 : Rule := ⟨"市、县（区）人民政府", "建立和完善循环经济生态城市建设的目标责任制", "建立领导干部离任循环经济和生态环保工作评估审计机制", ["并建立相应的行政责任追究制度"]⟩
theorem rule_815670e9a2aa_4 (x : Record) :
    review check_815670e9a2aa_4 x = .missing ↔ gap check_815670e9a2aa_4 x :=
  missing_iff check_815670e9a2aa_4 x
example : tests check_815670e9a2aa_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第五条（节选）　市、县（区）人民政府及其发展改革、住房和城乡建设、生态环境等行政主管部门应当建立完善宣传教育网络，开展多层次的循环经济生态城市建设宣传教育。
并列两项任务
-/
def check_815670e9a2aa_5 : Rule := ⟨"市、县（区）人民政府及其发展改革、住房和城乡建设、生态环境等行政主管部门", "建立完善宣传教育网络", "开展多层次的循环经济生态城市建设宣传教育", []⟩
theorem rule_815670e9a2aa_5 (x : Record) :
    review check_815670e9a2aa_5 x = .missing ↔ gap check_815670e9a2aa_5 x :=
  missing_iff check_815670e9a2aa_5 x
example : tests check_815670e9a2aa_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第十二条（节选）　市、县（区）人民政府及其农业农村行政主管部门应当推进农业资源生态循环利用和农村清洁能源开发利用工作，支持农作物秸秆和农副产品加工废弃物、养殖废弃物的资源化综合利用。
并列两项任务
-/
def check_815670e9a2aa_12 : Rule := ⟨"市、县（区）人民政府及其农业农村行政主管部门", "推进农业资源生态循环利用和农村清洁能源开发利用工作", "支持农作物秸秆和农副产品加工废弃物、养殖废弃物的资源化综合利用", []⟩
theorem rule_815670e9a2aa_12 (x : Record) :
    review check_815670e9a2aa_12 x = .missing ↔ gap check_815670e9a2aa_12 x :=
  missing_iff check_815670e9a2aa_12 x
example : tests check_815670e9a2aa_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第十五条（节选）　市、县（区）人民政府应当统筹规划建立生活垃圾分类收集、运输和处理设施，推进生活垃圾资源化利用和无害化处理，推动生活垃圾源头减量。
并列三项任务
-/
def check_815670e9a2aa_15 : Rule := ⟨"市、县（区）人民政府", "统筹规划建立生活垃圾分类收集、运输和处理设施", "推进生活垃圾资源化利用和无害化处理", ["推动生活垃圾源头减量"]⟩
theorem rule_815670e9a2aa_15 (x : Record) :
    review check_815670e9a2aa_15 x = .missing ↔ gap check_815670e9a2aa_15 x :=
  missing_iff check_815670e9a2aa_15 x
example : tests check_815670e9a2aa_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第二十八条（节选）　市、县（区）人民政府及其发展改革、住房和城乡建设、生态环境等行政主管部门应当制定重点行业、重点产品的资源消耗和废物排放限额及用水定额，建立对煤炭、电力、化工、建材等行业的能耗、水耗、碳排放监督管理制度。
并列两项任务
-/
def check_815670e9a2aa_28 : Rule := ⟨"市、县（区）人民政府及其发展改革、住房和城乡建设、生态环境等行政主管部门", "制定重点行业、重点产品的资源消耗和废物排放限额及用水定额", "建立对煤炭、电力、化工、建材等行业的能耗、水耗、碳排放监督管理制度", []⟩
theorem rule_815670e9a2aa_28 (x : Record) :
    review check_815670e9a2aa_28 x = .missing ↔ gap check_815670e9a2aa_28 x :=
  missing_iff check_815670e9a2aa_28 x
example : tests check_815670e9a2aa_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第四十二条（节选）　市各级人民政府应当倡导环保消费，鼓励、引导消费者购买和使用节能、节水、再生产品，倡导简约适度、绿色低碳、文明健康的消费方式。
并列三项任务
-/
def check_815670e9a2aa_42 : Rule := ⟨"市各级人民政府", "倡导环保消费", "鼓励、引导消费者购买和使用节能、节水、再生产品", ["倡导简约适度、绿色低碳、文明健康的消费方式"]⟩
theorem rule_815670e9a2aa_42 (x : Record) :
    review check_815670e9a2aa_42 x = .missing ↔ gap check_815670e9a2aa_42 x :=
  missing_iff check_815670e9a2aa_42 x
example : tests check_815670e9a2aa_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第二十七条（节选）　市、县（区）精神文明建设工作机构应当倡导和树立文明规范，鼓励、支持、指导和协调开展文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明创建活动。
并列两项任务
-/
def check_7ba15b4c85b7_27 : Rule := ⟨"市、县（区）精神文明建设工作机构", "倡导和树立文明规范", "鼓励、支持、指导和协调开展文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明创建活动", []⟩
theorem rule_7ba15b4c85b7_27 (x : Record) :
    review check_7ba15b4c85b7_27 x = .missing ↔ gap check_7ba15b4c85b7_27 x :=
  missing_iff check_7ba15b4c85b7_27 x
example : tests check_7ba15b4c85b7_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第十一条（节选）　市、县、区人民政府及其有关部门应当加强银企融资对接、银担合作、银税信息共享，完善融资担保机构风险补偿机制。
并列两项任务
-/
def check_ca5b4197d59e_11 : Rule := ⟨"市、县、区人民政府及其有关部门", "加强银企融资对接、银担合作、银税信息共享", "完善融资担保机构风险补偿机制", []⟩
theorem rule_ca5b4197d59e_11 (x : Record) :
    review check_ca5b4197d59e_11 x = .missing ↔ gap check_ca5b4197d59e_11 x :=
  missing_iff check_ca5b4197d59e_11 x
example : tests check_ca5b4197d59e_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第十三条（节选）　市场监管、文化广电和旅游部门以及司法机关应当加强知识产权领域跨区域和部门协作，完善线索通报、联合执法、检验鉴定结果互认、行政保护与司法保护衔接等机制，依法查处侵犯民营企业知识产权的行为。
并列三项任务
-/
def check_ca5b4197d59e_13 : Rule := ⟨"市场监管、文化广电和旅游部门以及司法机关", "加强知识产权领域跨区域和部门协作", "完善线索通报、联合执法、检验鉴定结果互认、行政保护与司法保护衔接等机制", ["依法查处侵犯民营企业知识产权的行为"]⟩
theorem rule_ca5b4197d59e_13 (x : Record) :
    review check_ca5b4197d59e_13 x = .missing ↔ gap check_ca5b4197d59e_13 x :=
  missing_iff check_ca5b4197d59e_13 x
example : tests check_ca5b4197d59e_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第二十二条（节选）　人民检察院应当加大对涉及民营企业案件的法律监督力度，加强对涉及民营企业案件的立案、长期未办结案件和行政非诉执行案件等工作的监督。
并列两项任务
-/
def check_ca5b4197d59e_22 : Rule := ⟨"人民检察院", "加大对涉及民营企业案件的法律监督力度", "加强对涉及民营企业案件的立案、长期未办结案件和行政非诉执行案件等工作的监督", []⟩
theorem rule_ca5b4197d59e_22 (x : Record) :
    review check_ca5b4197d59e_22 x = .missing ↔ gap check_ca5b4197d59e_22 x :=
  missing_iff check_ca5b4197d59e_22 x
example : tests check_ca5b4197d59e_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第二十六条（节选）　浚县人民政府应当发展公共交通，倡导绿色出行；
并列两项任务
-/
def check_a41118621cb2_26 : Rule := ⟨"浚县人民政府", "发展公共交通", "倡导绿色出行", []⟩
theorem rule_a41118621cb2_26 (x : Record) :
    review check_a41118621cb2_26 x = .missing ↔ gap check_a41118621cb2_26 x :=
  missing_iff check_a41118621cb2_26 x
example : tests check_a41118621cb2_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第二十条（节选）　市、县（区）人民政府及其有关部门、专业机构及其他社会组织应当开展学术研讨、举办文化沙龙、开设专题博物馆等，做好以诗经文化为代表的淇河文化的挖掘、整理、研究和开发利用，传承淇河特色文化。
并列三项任务
-/
def check_b57c8a14ed80_20 : Rule := ⟨"市、县（区）人民政府及其有关部门、专业机构及其他社会组织", "开展学术研讨、举办文化沙龙、开设专题博物馆等", "做好以诗经文化为代表的淇河文化的挖掘、整理、研究和开发利用", ["传承淇河特色文化"]⟩
theorem rule_b57c8a14ed80_20 (x : Record) :
    review check_b57c8a14ed80_20 x = .missing ↔ gap check_b57c8a14ed80_20 x :=
  missing_iff check_b57c8a14ed80_20 x
example : tests check_b57c8a14ed80_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤壁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d508af1500b2f
原文节选
第十条（节选）　市社会治安综合治理机构应当强化同有关部门信息资源的互联共享，构建覆盖全域、统筹利用、统一接入、灵活服务、安全可靠的市级社会治安综合治理数据共享体系。
并列两项任务
-/
def check_5b8ddd52f0e3_10 : Rule := ⟨"市社会治安综合治理机构", "强化同有关部门信息资源的互联共享", "构建覆盖全域、统筹利用、统一接入、灵活服务、安全可靠的市级社会治安综合治理数据共享体系", []⟩
theorem rule_5b8ddd52f0e3_10 (x : Record) :
    review check_5b8ddd52f0e3_10 x = .missing ↔ gap check_5b8ddd52f0e3_10 x :=
  missing_iff check_5b8ddd52f0e3_10 x
example : tests check_5b8ddd52f0e3_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
