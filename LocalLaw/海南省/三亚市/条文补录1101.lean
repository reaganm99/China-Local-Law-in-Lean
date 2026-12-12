import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第七条（节选）　乡村民宿行业协会应当加强行业自律，促进诚信经营，提高服务质量，维护乡村民宿经营者的合法权益，并配合有关部门制定行业服务规范、标准以及开展行业服务质量检查、等级评定、诚信评价、宣传推介等工作。
并列五项任务
-/
def check_c97512fdbe0e_7 : Rule := ⟨"乡村民宿行业协会", "加强行业自律", "促进诚信经营", ["提高服务质量", "维护乡村民宿经营者的合法权益", "并配合有关部门制定行业服务规范、标准以及开展行业服务质量检查、等级评定、诚信评价、宣传推介等工作"]⟩
theorem rule_c97512fdbe0e_7 (x : Record) :
    review check_c97512fdbe0e_7 x = .missing ↔ gap check_c97512fdbe0e_7 x :=
  missing_iff check_c97512fdbe0e_7 x
example : tests check_c97512fdbe0e_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第九条（节选）　市、区人民政府应当制定并组织实施与海南自由贸易港建设相适应、有利于乡村民宿产业持续健康发展的政策措施，优化投资经营环境，培育区域特色品牌，促进乡村民宿产业与相关产业融合发展。
并列四项任务
-/
def check_c97512fdbe0e_9 : Rule := ⟨"市、区人民政府", "制定并组织实施与海南自由贸易港建设相适应、有利于乡村民宿产业持续健康发展的政策措施", "优化投资经营环境", ["培育区域特色品牌", "促进乡村民宿产业与相关产业融合发展"]⟩
theorem rule_c97512fdbe0e_9 (x : Record) :
    review check_c97512fdbe0e_9 x = .missing ↔ gap check_c97512fdbe0e_9 x :=
  missing_iff check_c97512fdbe0e_9 x
example : tests check_c97512fdbe0e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第十四条（节选）　市、区有关主管部门应当加强对乡村民宿从业人员的业务培训，提升其服务技能、安全防范意识和应急处置能力，培育专业化乡村民宿人才队伍。
并列三项任务
-/
def check_c97512fdbe0e_14 : Rule := ⟨"市、区有关主管部门", "加强对乡村民宿从业人员的业务培训", "提升其服务技能、安全防范意识和应急处置能力", ["培育专业化乡村民宿人才队伍"]⟩
theorem rule_c97512fdbe0e_14 (x : Record) :
    review check_c97512fdbe0e_14 x = .missing ↔ gap check_c97512fdbe0e_14 x :=
  missing_iff check_c97512fdbe0e_14 x
example : tests check_c97512fdbe0e_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第六十八条（节选）　市人民政府及其有关部门应当加强对地方性法规的宣传、培训，提高地方性法规的实施效果。
并列两项任务
-/
def check_f499fe853f4c_68 : Rule := ⟨"市人民政府及其有关部门", "加强对地方性法规的宣传、培训", "提高地方性法规的实施效果", []⟩
theorem rule_f499fe853f4c_68 (x : Record) :
    review check_f499fe853f4c_68 x = .missing ↔ gap check_f499fe853f4c_68 x :=
  missing_iff check_f499fe853f4c_68 x
example : tests check_f499fe853f4c_68 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文节选
第三条（节选）　大社区综合服务机构、村（居）民委员会应当加强对文明行为的宣传、教育和引导，推动将文明行为基本要求纳入村规民约、居民公约，协助做好文明行为促进工作。
并列三项任务
-/
def check_0dba877a5a9f_3 : Rule := ⟨"大社区综合服务机构、村（居）民委员会", "加强对文明行为的宣传、教育和引导", "推动将文明行为基本要求纳入村规民约、居民公约", ["协助做好文明行为促进工作"]⟩
theorem rule_0dba877a5a9f_3 (x : Record) :
    review check_0dba877a5a9f_3 x = .missing ↔ gap check_0dba877a5a9f_3 x :=
  missing_iff check_0dba877a5a9f_3 x
example : tests check_0dba877a5a9f_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文节选
第七条（节选）　市、区人民政府及有关部门应当组织开展社会主义核心价值观、中华民族传统美德等宣传教育活动，普及文明行为规范和国际交往礼仪。
并列两项任务
-/
def check_0dba877a5a9f_7 : Rule := ⟨"市、区人民政府及有关部门", "组织开展社会主义核心价值观、中华民族传统美德等宣传教育活动", "普及文明行为规范和国际交往礼仪", []⟩
theorem rule_0dba877a5a9f_7 (x : Record) :
    review check_0dba877a5a9f_7 x = .missing ↔ gap check_0dba877a5a9f_7 x :=
  missing_iff check_0dba877a5a9f_7 x
example : tests check_0dba877a5a9f_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文节选
第十条（节选）　市、区人民政府及有关部门应当建立多元化的资金保障和激励回馈机制，培育发展环境保护、养老照护、维权服务、技术推广等领域的公益慈善和志愿服务组织，发挥其在文明行为促进工作中的示范作用。
并列三项任务
-/
def check_0dba877a5a9f_10 : Rule := ⟨"市、区人民政府及有关部门", "建立多元化的资金保障和激励回馈机制", "培育发展环境保护、养老照护、维权服务、技术推广等领域的公益慈善和志愿服务组织", ["发挥其在文明行为促进工作中的示范作用"]⟩
theorem rule_0dba877a5a9f_10 (x : Record) :
    review check_0dba877a5a9f_10 x = .missing ↔ gap check_0dba877a5a9f_10 x :=
  missing_iff check_0dba877a5a9f_10 x
example : tests check_0dba877a5a9f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第十五条（节选）　市、区生态环境、水务等主管部门应当开展河道水质监测、入河排污口排查，实行河道生态环境管理信息共享，加强河道水污染防治监督管理。
并列三项任务
-/
def check_6dc159cc91c3_15 : Rule := ⟨"市、区生态环境、水务等主管部门", "开展河道水质监测、入河排污口排查", "实行河道生态环境管理信息共享", ["加强河道水污染防治监督管理"]⟩
theorem rule_6dc159cc91c3_15 (x : Record) :
    review check_6dc159cc91c3_15 x = .missing ↔ gap check_6dc159cc91c3_15 x :=
  missing_iff check_6dc159cc91c3_15 x
example : tests check_6dc159cc91c3_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第二十五条（节选）　市、区水务主管部门应当加强河道水系、水域状况的调查工作，建立和完善河道数字化档案。
并列两项任务
-/
def check_6dc159cc91c3_25 : Rule := ⟨"市、区水务主管部门", "加强河道水系、水域状况的调查工作", "建立和完善河道数字化档案", []⟩
theorem rule_6dc159cc91c3_25 (x : Record) :
    review check_6dc159cc91c3_25 x = .missing ↔ gap check_6dc159cc91c3_25 x :=
  missing_iff check_6dc159cc91c3_25 x
example : tests check_6dc159cc91c3_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第十五条（节选）　市、区人民政府应当制定和实施健康教育与健康促进的政策规划，加强健康教育与健康促进的人才队伍建设，建立和健全健康教育与健康促进工作网络。
并列三项任务
-/
def check_d457c7ee24ad_15 : Rule := ⟨"市、区人民政府", "制定和实施健康教育与健康促进的政策规划", "加强健康教育与健康促进的人才队伍建设", ["建立和健全健康教育与健康促进工作网络"]⟩
theorem rule_d457c7ee24ad_15 (x : Record) :
    review check_d457c7ee24ad_15 x = .missing ↔ gap check_d457c7ee24ad_15 x :=
  missing_iff check_d457c7ee24ad_15 x
example : tests check_d457c7ee24ad_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第十六条（节选）　卫生健康主管部门应当组织开展全民健康教育与健康促进工作，普及卫生健康知识，提高全民健康素养。
并列三项任务
-/
def check_d457c7ee24ad_16 : Rule := ⟨"卫生健康主管部门", "组织开展全民健康教育与健康促进工作", "普及卫生健康知识", ["提高全民健康素养"]⟩
theorem rule_d457c7ee24ad_16 (x : Record) :
    review check_d457c7ee24ad_16 x = .missing ↔ gap check_d457c7ee24ad_16 x :=
  missing_iff check_d457c7ee24ad_16 x
example : tests check_d457c7ee24ad_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第二十条（节选）　市、区人民政府应当统筹规划建设固体废物收集、贮存、利用、处置设施，督促有关部门依法履行固体废物污染环境防治监督管理职责。
并列两项任务
-/
def check_d457c7ee24ad_20 : Rule := ⟨"市、区人民政府", "统筹规划建设固体废物收集、贮存、利用、处置设施", "督促有关部门依法履行固体废物污染环境防治监督管理职责", []⟩
theorem rule_d457c7ee24ad_20 (x : Record) :
    review check_d457c7ee24ad_20 x = .missing ↔ gap check_d457c7ee24ad_20 x :=
  missing_iff check_d457c7ee24ad_20 x
example : tests check_d457c7ee24ad_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第二十三条（节选）　市、区人民政府应当组织制定和实施城乡饮用水安全保障规划，健全水质卫生监管体系，加强城市供水管网的建设、更新和管理，改善农村饮用水的卫生条件，保障城乡饮用水安全。
并列五项任务
-/
def check_d457c7ee24ad_23 : Rule := ⟨"市、区人民政府", "组织制定和实施城乡饮用水安全保障规划", "健全水质卫生监管体系", ["加强城市供水管网的建设、更新和管理", "改善农村饮用水的卫生条件", "保障城乡饮用水安全"]⟩
theorem rule_d457c7ee24ad_23 (x : Record) :
    review check_d457c7ee24ad_23 x = .missing ↔ gap check_d457c7ee24ad_23 x :=
  missing_iff check_d457c7ee24ad_23 x
example : tests check_d457c7ee24ad_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第三十五条（节选）　市、区人民政府应当建立健全爱国卫生督查督办机制，实行市、区分级管理，全面落实督查工作。
并列三项任务
-/
def check_d457c7ee24ad_35 : Rule := ⟨"市、区人民政府", "建立健全爱国卫生督查督办机制", "实行市、区分级管理", ["全面落实督查工作"]⟩
theorem rule_d457c7ee24ad_35 (x : Record) :
    review check_d457c7ee24ad_35 x = .missing ↔ gap check_d457c7ee24ad_35 x :=
  missing_iff check_d457c7ee24ad_35 x
example : tests check_d457c7ee24ad_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第六条（节选）　市场监督管理部门应当建立和完善电梯安全公共信息服务平台，推动电梯安全监督管理的智能化、信息化。
并列两项任务
-/
def check_c81e1785719e_6 : Rule := ⟨"市场监督管理部门", "建立和完善电梯安全公共信息服务平台", "推动电梯安全监督管理的智能化、信息化", []⟩
theorem rule_c81e1785719e_6 (x : Record) :
    review check_c81e1785719e_6 x = .missing ↔ gap check_c81e1785719e_6 x :=
  missing_iff check_c81e1785719e_6 x
example : tests check_c81e1785719e_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第十一条（节选）　科技工业信息化等部门应当采取措施，推进电梯轿厢移动通信信号覆盖工作。
并列两项任务
-/
def check_c81e1785719e_11 : Rule := ⟨"科技工业信息化等部门", "采取措施", "推进电梯轿厢移动通信信号覆盖工作", []⟩
theorem rule_c81e1785719e_11 (x : Record) :
    review check_c81e1785719e_11 x = .missing ↔ gap check_c81e1785719e_11 x :=
  missing_iff check_c81e1785719e_11 x
example : tests check_c81e1785719e_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第十四条（节选）　市、区人民政府应当加强对老旧住宅小区电梯更新、改造、修理工作的统筹协调，建立健全电梯更新、改造、修理费用筹措机制。
并列两项任务
-/
def check_c81e1785719e_14 : Rule := ⟨"市、区人民政府", "加强对老旧住宅小区电梯更新、改造、修理工作的统筹协调", "建立健全电梯更新、改造、修理费用筹措机制", []⟩
theorem rule_c81e1785719e_14 (x : Record) :
    review check_c81e1785719e_14 x = .missing ↔ gap check_c81e1785719e_14 x :=
  missing_iff check_c81e1785719e_14 x
example : tests check_c81e1785719e_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第二十一条（节选）　市、区人民政府及有关部门应当支持餐饮业行业协会制定油烟污染防治自律规范，鼓励、支持单位和个人开展减少餐饮业油烟排放相关技术的研发应用。
并列两项任务
-/
def check_314e030b4cd6_21 : Rule := ⟨"市、区人民政府及有关部门", "支持餐饮业行业协会制定油烟污染防治自律规范", "鼓励、支持单位和个人开展减少餐饮业油烟排放相关技术的研发应用", []⟩
theorem rule_314e030b4cd6_21 (x : Record) :
    review check_314e030b4cd6_21 x = .missing ↔ gap check_314e030b4cd6_21 x :=
  missing_iff check_314e030b4cd6_21 x
example : tests check_314e030b4cd6_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
