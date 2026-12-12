import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第十八条（节选）　市、有关县（市、区）人民政府应当采取措施保护滨海湿地、红树林、淤泥质海岸、入海河口、重要渔业水域等典型性海洋生态系统，保护海洋生物多样性。
并列两项任务
-/
def check_a22f20a4fa58_18 : Rule := ⟨"市、有关县（市、区）人民政府", "采取措施保护滨海湿地、红树林、淤泥质海岸、入海河口、重要渔业水域等典型性海洋生态系统", "保护海洋生物多样性", []⟩
theorem rule_a22f20a4fa58_18 (x : Record) :
    review check_a22f20a4fa58_18 x = .missing ↔ gap check_a22f20a4fa58_18 x :=
  missing_iff check_a22f20a4fa58_18 x
example : tests check_a22f20a4fa58_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第十二条（节选）　市、县（市、区）人民政府文化行政主管部门应当组织开展记忆性项目调查，收集相关资料和实物，建立文字、图片、音像等资料档案库。
并列三项任务
-/
def check_d8a11a7b0d59_12 : Rule := ⟨"市、县（市、区）人民政府文化行政主管部门", "组织开展记忆性项目调查", "收集相关资料和实物", ["建立文字、图片、音像等资料档案库"]⟩
theorem rule_d8a11a7b0d59_12 (x : Record) :
    review check_d8a11a7b0d59_12 x = .missing ↔ gap check_d8a11a7b0d59_12 x :=
  missing_iff check_d8a11a7b0d59_12 x
example : tests check_d8a11a7b0d59_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第十七条（节选）　收藏、研究等文化机构应当建立健全收藏、保管制度，完善收藏、保管条件。
并列两项任务
-/
def check_1ba834c66766_17 : Rule := ⟨"收藏、研究等文化机构", "建立健全收藏、保管制度", "完善收藏、保管条件", []⟩
theorem rule_1ba834c66766_17 (x : Record) :
    review check_1ba834c66766_17 x = .missing ↔ gap check_1ba834c66766_17 x :=
  missing_iff check_1ba834c66766_17 x
example : tests check_1ba834c66766_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第九条（节选）　市、相关县（区）人民政府应当组织制定流域突发生态环境事件应急预案，配备应急处置物资，加强环境应急演练。
并列三项任务
-/
def check_7d4f54d272e5_9 : Rule := ⟨"市、相关县（区）人民政府", "组织制定流域突发生态环境事件应急预案", "配备应急处置物资", ["加强环境应急演练"]⟩
theorem rule_7d4f54d272e5_9 (x : Record) :
    review check_7d4f54d272e5_9 x = .missing ↔ gap check_7d4f54d272e5_9 x :=
  missing_iff check_7d4f54d272e5_9 x
example : tests check_7d4f54d272e5_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第七条（节选）　市、县、乡三级人民政府和有关部门应当组织开展饮用水水源地保护的宣传教育，鼓励和支持社会组织、志愿者开展饮用水水源地保护的相关活动，提高公众参与饮用水水源地保护的意识和能力。
并列三项任务
-/
def check_d7fa16089cf9_7 : Rule := ⟨"市、县、乡三级人民政府和有关部门", "组织开展饮用水水源地保护的宣传教育", "鼓励和支持社会组织、志愿者开展饮用水水源地保护的相关活动", ["提高公众参与饮用水水源地保护的意识和能力"]⟩
theorem rule_d7fa16089cf9_7 (x : Record) :
    review check_d7fa16089cf9_7 x = .missing ↔ gap check_d7fa16089cf9_7 x :=
  missing_iff check_d7fa16089cf9_7 x
example : tests check_d7fa16089cf9_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第十条（节选）　市、县（市、区）人民政府应当开展饮用水水源保护区划定工作，划定一定范围的水域、陆域作为饮用水水源保护区。
并列两项任务
-/
def check_d7fa16089cf9_10 : Rule := ⟨"市、县（市、区）人民政府", "开展饮用水水源保护区划定工作", "划定一定范围的水域、陆域作为饮用水水源保护区", []⟩
theorem rule_d7fa16089cf9_10 (x : Record) :
    review check_d7fa16089cf9_10 x = .missing ↔ gap check_d7fa16089cf9_10 x :=
  missing_iff check_d7fa16089cf9_10 x
example : tests check_d7fa16089cf9_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当组织编制饮用水水源地突发环境事件应急预案，配备应急救援设施设备和应急物资，建立应急救援队伍，做好突发水污染事故的应急处置和事后恢复等工作。
并列四项任务
-/
def check_d7fa16089cf9_24 : Rule := ⟨"市、县（市、区）人民政府", "组织编制饮用水水源地突发环境事件应急预案", "配备应急救援设施设备和应急物资", ["建立应急救援队伍", "做好突发水污染事故的应急处置和事后恢复等工作"]⟩
theorem rule_d7fa16089cf9_24 (x : Record) :
    review check_d7fa16089cf9_24 x = .missing ↔ gap check_d7fa16089cf9_24 x :=
  missing_iff check_d7fa16089cf9_24 x
example : tests check_d7fa16089cf9_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
