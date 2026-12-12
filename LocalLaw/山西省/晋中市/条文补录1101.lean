import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文节选
第三条（节选）　县人民政府应当制定平遥推光漆器髹饰技艺保护专项规划，建立保护工作联席会议制度；
并列两项任务
-/
def check_bee3c3390662_3 : Rule := ⟨"县人民政府", "制定平遥推光漆器髹饰技艺保护专项规划", "建立保护工作联席会议制度", []⟩
theorem rule_bee3c3390662_3 (x : Record) :
    review check_bee3c3390662_3 x = .missing ↔ gap check_bee3c3390662_3 x :=
  missing_iff check_bee3c3390662_3 x
example : tests check_bee3c3390662_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文节选
第十六条（节选）　市、县人民政府应当设立中小学研学实践教育基地，建立平遥推光漆器髹饰技艺展示馆、传承体验中心、传承基地等公共文化设施。
并列两项任务
-/
def check_bee3c3390662_16 : Rule := ⟨"市、县人民政府", "设立中小学研学实践教育基地", "建立平遥推光漆器髹饰技艺展示馆、传承体验中心、传承基地等公共文化设施", []⟩
theorem rule_bee3c3390662_16 (x : Record) :
    review check_bee3c3390662_16 x = .missing ↔ gap check_bee3c3390662_16 x :=
  missing_iff check_bee3c3390662_16 x
example : tests check_bee3c3390662_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
原文节选
第六条（节选）　县（市、区）人民政府应当建立县、乡镇（街道）、村（社区）医疗废物分级收运体系，指导辖区内各医疗卫生机构到医疗废物暂时贮存点的医疗废物运送、贮存工作。
并列两项任务
-/
def check_d9b4fb1db304_6 : Rule := ⟨"县（市、区）人民政府", "建立县、乡镇（街道）、村（社区）医疗废物分级收运体系", "指导辖区内各医疗卫生机构到医疗废物暂时贮存点的医疗废物运送、贮存工作", []⟩
theorem rule_d9b4fb1db304_6 (x : Record) :
    review check_d9b4fb1db304_6 x = .missing ↔ gap check_d9b4fb1db304_6 x :=
  missing_iff check_d9b4fb1db304_6 x
example : tests check_d9b4fb1db304_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对国家湿地公园保护工作的领导，保障国家湿地公园管理机构的运行，建立联席会议制度，协调解决涉及国家湿地公园保护的重大事项。
并列四项任务
-/
def check_fab9b548bbe1_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对国家湿地公园保护工作的领导", "保障国家湿地公园管理机构的运行", ["建立联席会议制度", "协调解决涉及国家湿地公园保护的重大事项"]⟩
theorem rule_fab9b548bbe1_4 (x : Record) :
    review check_fab9b548bbe1_4 x = .missing ↔ gap check_fab9b548bbe1_4 x :=
  missing_iff check_fab9b548bbe1_4 x
example : tests check_fab9b548bbe1_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强国家湿地公园保护和修复的宣传教育，普及相关科学知识和法律法规。
并列两项任务
-/
def check_fab9b548bbe1_7 : Rule := ⟨"市、县（市、区）人民政府", "加强国家湿地公园保护和修复的宣传教育", "普及相关科学知识和法律法规", []⟩
theorem rule_fab9b548bbe1_7 (x : Record) :
    review check_fab9b548bbe1_7 x = .missing ↔ gap check_fab9b548bbe1_7 x :=
  missing_iff check_fab9b548bbe1_7 x
example : tests check_fab9b548bbe1_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第五条（节选）　市、县人民政府应当统筹规划和协调指导红色文化遗址保护利用工作，研究解决保护利用工作中的重大问题。
并列两项任务
-/
def check_833689853cc3_5 : Rule := ⟨"市、县人民政府", "统筹规划和协调指导红色文化遗址保护利用工作", "研究解决保护利用工作中的重大问题", []⟩
theorem rule_833689853cc3_5 (x : Record) :
    review check_833689853cc3_5 x = .missing ↔ gap check_833689853cc3_5 x :=
  missing_iff check_833689853cc3_5 x
example : tests check_833689853cc3_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第二十六条（节选）　市、县人民政府应当建立红色文化教育培训基地，组织和引导国家机关、企业事业单位、各级各类学校、社会组织利用红色文化遗址以及相关博物馆、纪念馆，开展爱国主义教育。
并列三项任务
-/
def check_833689853cc3_26 : Rule := ⟨"市、县人民政府", "建立红色文化教育培训基地", "组织和引导国家机关、企业事业单位、各级各类学校、社会组织利用红色文化遗址以及相关博物馆、纪念馆", ["开展爱国主义教育"]⟩
theorem rule_833689853cc3_26 (x : Record) :
    review check_833689853cc3_26 x = .missing ↔ gap check_833689853cc3_26 x :=
  missing_iff check_833689853cc3_26 x
example : tests check_833689853cc3_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第二十七条（节选）　市、县人民政府及其有关部门应当加强对太行精神内涵的深度挖掘，开展红色文化遗址及其相关史料文化内涵、历史价值的研究。
并列两项任务
-/
def check_833689853cc3_27 : Rule := ⟨"市、县人民政府及其有关部门", "加强对太行精神内涵的深度挖掘", "开展红色文化遗址及其相关史料文化内涵、历史价值的研究", []⟩
theorem rule_833689853cc3_27 (x : Record) :
    review check_833689853cc3_27 x = .missing ↔ gap check_833689853cc3_27 x :=
  missing_iff check_833689853cc3_27 x
example : tests check_833689853cc3_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第十五条（节选）　市、县人民政府应当支持建设融合传统加工技艺传承、文化旅游与研学体验等功能于一体的平遥牛肉产业集群，推动产业形成生产、文化、体验的联动模式，提升平遥牛肉文化影响力和产业竞争力。
并列三项任务
-/
def check_57375bba726f_15 : Rule := ⟨"市、县人民政府", "支持建设融合传统加工技艺传承、文化旅游与研学体验等功能于一体的平遥牛肉产业集群", "推动产业形成生产、文化、体验的联动模式", ["提升平遥牛肉文化影响力和产业竞争力"]⟩
theorem rule_57375bba726f_15 (x : Record) :
    review check_57375bba726f_15 x = .missing ↔ gap check_57375bba726f_15 x :=
  missing_iff check_57375bba726f_15 x
example : tests check_57375bba726f_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第二十条（节选）　市、县人民政府文化和旅游主管部门应当加强对平遥牛肉传统加工技艺传承工作的监督检查，建立项目保护单位动态管理制度，完善代表性传承人认定、评估和退出机制。
并列三项任务
-/
def check_57375bba726f_20 : Rule := ⟨"市、县人民政府文化和旅游主管部门", "加强对平遥牛肉传统加工技艺传承工作的监督检查", "建立项目保护单位动态管理制度", ["完善代表性传承人认定、评估和退出机制"]⟩
theorem rule_57375bba726f_20 (x : Record) :
    review check_57375bba726f_20 x = .missing ↔ gap check_57375bba726f_20 x :=
  missing_iff check_57375bba726f_20 x
example : tests check_57375bba726f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第六条（节选）　各级人民政府和有关部门、单位应当加强扬尘污染防治法律、法规的宣传教育，提高全社会自觉参与防治扬尘污染的意识。
并列两项任务
-/
def check_8ae9c336785c_6 : Rule := ⟨"各级人民政府和有关部门、单位", "加强扬尘污染防治法律、法规的宣传教育", "提高全社会自觉参与防治扬尘污染的意识", []⟩
theorem rule_8ae9c336785c_6 (x : Record) :
    review check_8ae9c336785c_6 x = .missing ↔ gap check_8ae9c336785c_6 x :=
  missing_iff check_8ae9c336785c_6 x
example : tests check_8ae9c336785c_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第二十五条（节选）　市、县（市、区）人民政府及有关部门、精神文明建设指导委员会工作机构应当定期组织开展文明创建活动，建立健全文明行为表彰、奖励、帮扶制度。
并列两项任务
-/
def check_57b87593fd10_25 : Rule := ⟨"市、县（市、区）人民政府及有关部门、精神文明建设指导委员会工作机构", "定期组织开展文明创建活动", "建立健全文明行为表彰、奖励、帮扶制度", []⟩
theorem rule_57b87593fd10_25 (x : Record) :
    review check_57b87593fd10_25 x = .missing ↔ gap check_57b87593fd10_25 x :=
  missing_iff check_57b87593fd10_25 x
example : tests check_57b87593fd10_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文节选
第十条（节选）　市、县（市、区）人民政府应当加强本行政区域内气象探测设施的建设，完善偏远山区、地质灾害隐患点、旅游景区、工矿企业、河道水库以及能源发电等重点区域的气象探测设施和极端天气预警信号接收、传播设施。
并列两项任务
-/
def check_1c19816269e7_10 : Rule := ⟨"市、县（市、区）人民政府", "加强本行政区域内气象探测设施的建设", "完善偏远山区、地质灾害隐患点、旅游景区、工矿企业、河道水库以及能源发电等重点区域的气象探测设施和极端天气预警信号接收、传播设施", []⟩
theorem rule_1c19816269e7_10 (x : Record) :
    review check_1c19816269e7_10 x = .missing ↔ gap check_1c19816269e7_10 x :=
  missing_iff check_1c19816269e7_10 x
example : tests check_1c19816269e7_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文节选
第十二条（节选）　市、县（市、区）人民政府应当组织气象、应急管理、城市管理、交通运输、水行政、农业农村、规划和自然资源、教育行政、住房城乡建设、能源、文化和旅游等部门建立健全极端天气预警叫应机制，实行分级叫应、实时响应。
并列两项任务
-/
def check_1c19816269e7_12 : Rule := ⟨"市、县（市、区）人民政府", "组织气象、应急管理、城市管理、交通运输、水行政、农业农村、规划和自然资源、教育行政、住房城乡建设、能源、文化和旅游等部门建立健全极端天气预警叫应机制", "实行分级叫应、实时响应", []⟩
theorem rule_1c19816269e7_12 (x : Record) :
    review check_1c19816269e7_12 x = .missing ↔ gap check_1c19816269e7_12 x :=
  missing_iff check_1c19816269e7_12 x
example : tests check_1c19816269e7_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第十九条（节选）　市、县（市、区）人民政府应当加强禁煤区以外区域的民用散煤管理，确定清洁煤炭供应企业，建立完善民用清洁燃料煤炭采购、储存、供应机制，保障清洁煤炭供应。
并列四项任务
-/
def check_dd849316cd96_19 : Rule := ⟨"市、县（市、区）人民政府", "加强禁煤区以外区域的民用散煤管理", "确定清洁煤炭供应企业", ["建立完善民用清洁燃料煤炭采购、储存、供应机制", "保障清洁煤炭供应"]⟩
theorem rule_dd849316cd96_19 (x : Record) :
    review check_dd849316cd96_19 x = .missing ↔ gap check_dd849316cd96_19 x :=
  missing_iff check_dd849316cd96_19 x
example : tests check_dd849316cd96_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第十三条（节选）　工业和信息化、市场监督管理等主管部门应当采取措施，推进已投入使用的电梯轿厢、井道移动通信信号的全覆盖。
并列两项任务
-/
def check_8d97717d95e4_13 : Rule := ⟨"工业和信息化、市场监督管理等主管部门", "采取措施", "推进已投入使用的电梯轿厢、井道移动通信信号的全覆盖", []⟩
theorem rule_8d97717d95e4_13 (x : Record) :
    review check_8d97717d95e4_13 x = .missing ↔ gap check_8d97717d95e4_13 x :=
  missing_iff check_8d97717d95e4_13 x
example : tests check_8d97717d95e4_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第六条（节选）　市、县（市、区）人民政府应当组织开展饮用水水源地保护宣传教育，普及饮用水水源地保护的法律法规和科学知识，提高公众保护饮用水水源地意识。
并列三项任务
-/
def check_a0f77e9bab36_6 : Rule := ⟨"市、县（市、区）人民政府", "组织开展饮用水水源地保护宣传教育", "普及饮用水水源地保护的法律法规和科学知识", ["提高公众保护饮用水水源地意识"]⟩
theorem rule_a0f77e9bab36_6 (x : Record) :
    review check_a0f77e9bab36_6 x = .missing ↔ gap check_a0f77e9bab36_6 x :=
  missing_iff check_a0f77e9bab36_6 x
example : tests check_a0f77e9bab36_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第十九条（节选）　市、县（市、区）人民政府林业和草原主管部门应当加强集中式饮用水水源保护区水土保持林、水源涵养林、湿地建设，维护水源涵养、自净能力。
并列两项任务
-/
def check_a0f77e9bab36_19 : Rule := ⟨"市、县（市、区）人民政府林业和草原主管部门", "加强集中式饮用水水源保护区水土保持林、水源涵养林、湿地建设", "维护水源涵养、自净能力", []⟩
theorem rule_a0f77e9bab36_19 (x : Record) :
    review check_a0f77e9bab36_19 x = .missing ↔ gap check_a0f77e9bab36_19 x :=
  missing_iff check_a0f77e9bab36_19 x
example : tests check_a0f77e9bab36_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
