import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第三十一条（节选）　住房租赁企业、住房租赁经纪机构、物业服务人及其工作人员应当配合监督检查，协助做好住房租赁管理工作。
并列两项任务
-/
def check_ced654bb83db_31 : Rule := ⟨"住房租赁企业、住房租赁经纪机构、物业服务人及其工作人员", "配合监督检查", "协助做好住房租赁管理工作", []⟩
theorem rule_ced654bb83db_31 (x : Record) :
    review check_ced654bb83db_31 x = .missing ↔ gap check_ced654bb83db_31 x :=
  missing_iff check_ced654bb83db_31 x
example : tests check_ced654bb83db_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第四条（节选）　县级人民政府应当加强本辖区农村村民住宅建设管理工作的指导、督促和检查，建立农村村民住宅建设管理协调机制，研究解决重大问题，保障农村村民住宅建设用地。
并列四项任务
-/
def check_bb6772669a0f_4 : Rule := ⟨"县级人民政府", "加强本辖区农村村民住宅建设管理工作的指导、督促和检查", "建立农村村民住宅建设管理协调机制", ["研究解决重大问题", "保障农村村民住宅建设用地"]⟩
theorem rule_bb6772669a0f_4 (x : Record) :
    review check_bb6772669a0f_4 x = .missing ↔ gap check_bb6772669a0f_4 x :=
  missing_iff check_bb6772669a0f_4 x
example : tests check_bb6772669a0f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第六条（节选）　乡镇人民政府应当公开农村村民住宅建设的申请条件、提交的材料目录、审批流程等内容，建立农村村民住宅建设档案。
并列两项任务
-/
def check_bb6772669a0f_6 : Rule := ⟨"乡镇人民政府", "公开农村村民住宅建设的申请条件、提交的材料目录、审批流程等内容", "建立农村村民住宅建设档案", []⟩
theorem rule_bb6772669a0f_6 (x : Record) :
    review check_bb6772669a0f_6 x = .missing ↔ gap check_bb6772669a0f_6 x :=
  missing_iff check_bb6772669a0f_6 x
example : tests check_bb6772669a0f_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第三十四条（节选）　市、县（市）人民政府及其城乡规划主管部门应当采取定期报告、规划督察、行政监察、社会监督、信息公开、部门联动、完善批后管理等措施，加强对城乡规划编制、审批、实施、修改以及相关建设活动的监督检查。
并列两项任务
-/
def check_134f0ac6503e_34 : Rule := ⟨"市、县（市）人民政府及其城乡规划主管部门", "采取定期报告、规划督察、行政监察、社会监督、信息公开、部门联动、完善批后管理等措施", "加强对城乡规划编制、审批、实施、修改以及相关建设活动的监督检查", []⟩
theorem rule_134f0ac6503e_34 (x : Record) :
    review check_134f0ac6503e_34 x = .missing ↔ gap check_134f0ac6503e_34 x :=
  missing_iff check_134f0ac6503e_34 x
example : tests check_134f0ac6503e_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第九条（节选）　县级以上人民政府有关部门、城市轨道交通运营单位应当开展城市轨道交通运营安全教育和宣传，提高社会公众的安全意识。
并列两项任务
-/
def check_eb030e4753ed_9 : Rule := ⟨"县级以上人民政府有关部门、城市轨道交通运营单位", "开展城市轨道交通运营安全教育和宣传", "提高社会公众的安全意识", []⟩
theorem rule_eb030e4753ed_9 (x : Record) :
    review check_eb030e4753ed_9 x = .missing ↔ gap check_eb030e4753ed_9 x :=
  missing_iff check_eb030e4753ed_9 x
example : tests check_eb030e4753ed_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第十六条（节选）　物业服务企业应当建立服务区域内的养犬信息台账，协助村（居）民委员会做好物业服务区域内养犬管理相关工作。
并列两项任务
-/
def check_36189ff49cb2_16 : Rule := ⟨"物业服务企业", "建立服务区域内的养犬信息台账", "协助村（居）民委员会做好物业服务区域内养犬管理相关工作", []⟩
theorem rule_36189ff49cb2_16 (x : Record) :
    review check_36189ff49cb2_16 x = .missing ↔ gap check_36189ff49cb2_16 x :=
  missing_iff check_36189ff49cb2_16 x
example : tests check_36189ff49cb2_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第三十九条（节选）　市容环境卫生主管部门应当加强对现场引导员、社会监督员的培训，提高其业务能力和规范化服务水平。
并列两项任务
-/
def check_2e9920133357_39 : Rule := ⟨"市容环境卫生主管部门", "加强对现场引导员、社会监督员的培训", "提高其业务能力和规范化服务水平", []⟩
theorem rule_2e9920133357_39 (x : Record) :
    review check_2e9920133357_39 x = .missing ↔ gap check_2e9920133357_39 x :=
  missing_iff check_2e9920133357_39 x
example : tests check_2e9920133357_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第二十二条（节选）　网信、公安、大数据、标准化、工业和信息化等主管部门应当加强大数据安全的国家标准、行业标准和地方标准的宣传、培训，引导、鼓励安全责任单位采用大数据安全国家推荐标准、行业标准和地方标准。
并列两项任务
-/
def check_ff4c707c008f_22 : Rule := ⟨"网信、公安、大数据、标准化、工业和信息化等主管部门", "加强大数据安全的国家标准、行业标准和地方标准的宣传、培训", "引导、鼓励安全责任单位采用大数据安全国家推荐标准、行业标准和地方标准", []⟩
theorem rule_ff4c707c008f_22 (x : Record) :
    review check_ff4c707c008f_22 x = .missing ↔ gap check_ff4c707c008f_22 x :=
  missing_iff check_ff4c707c008f_22 x
example : tests check_ff4c707c008f_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b
原文节选
第十条（节选）　市人民政府语言文字工作部门应当制定培训计划，公布达到普通话等级标准的期限，加强培训业务指导。
并列三项任务
-/
def check_85adbc4b9672_10 : Rule := ⟨"市人民政府语言文字工作部门", "制定培训计划", "公布达到普通话等级标准的期限", ["加强培训业务指导"]⟩
theorem rule_85adbc4b9672_10 (x : Record) :
    review check_85adbc4b9672_10 x = .missing ↔ gap check_85adbc4b9672_10 x :=
  missing_iff check_85adbc4b9672_10 x
example : tests check_85adbc4b9672_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第七条（节选）　有关主管部门应当实行首问责任制，及时处理污染环境、破坏生态等方面的检举和投诉。
并列两项任务
-/
def check_870b444ca203_7 : Rule := ⟨"有关主管部门", "实行首问责任制", "及时处理污染环境、破坏生态等方面的检举和投诉", []⟩
theorem rule_870b444ca203_7 (x : Record) :
    review check_870b444ca203_7 x = .missing ↔ gap check_870b444ca203_7 x :=
  missing_iff check_870b444ca203_7 x
example : tests check_870b444ca203_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第三十五条（节选）　市人民政府应当制定、修改生态文明建设配套规定，建立和完善生态文明建设制度体系。
并列两项任务
-/
def check_870b444ca203_35 : Rule := ⟨"市人民政府", "制定、修改生态文明建设配套规定", "建立和完善生态文明建设制度体系", []⟩
theorem rule_870b444ca203_35 (x : Record) :
    review check_870b444ca203_35 x = .missing ↔ gap check_870b444ca203_35 x :=
  missing_iff check_870b444ca203_35 x
example : tests check_870b444ca203_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e
原文节选
第十九条（节选）　市人民政府及财政、数据、市场监管、国资等部门应当落实国有数据资产协同管理职责，建立国有数据资产生产、登记、授权、流通、收益分配的闭环管理体系。
并列两项任务
-/
def check_db32acbd181b_19 : Rule := ⟨"市人民政府及财政、数据、市场监管、国资等部门", "落实国有数据资产协同管理职责", "建立国有数据资产生产、登记、授权、流通、收益分配的闭环管理体系", []⟩
theorem rule_db32acbd181b_19 (x : Record) :
    review check_db32acbd181b_19 x = .missing ↔ gap check_db32acbd181b_19 x :=
  missing_iff check_db32acbd181b_19 x
example : tests check_db32acbd181b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第十九条（节选）　水行政主管部门应当加强检查，督促水库产权单位在规定期限内完成。
并列两项任务
-/
def check_b13b2f2ff1ec_19 : Rule := ⟨"水行政主管部门", "加强检查", "督促水库产权单位在规定期限内完成", []⟩
theorem rule_b13b2f2ff1ec_19 (x : Record) :
    review check_b13b2f2ff1ec_19 x = .missing ↔ gap check_b13b2f2ff1ec_19 x :=
  missing_iff check_b13b2f2ff1ec_19 x
example : tests check_b13b2f2ff1ec_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第十四条（节选）　教育主管部门应当统筹教育资源有针对性地编制学习教材，配合做好对社区戒毒康复人员的文化教育工作；
并列两项任务
-/
def check_454554ce01c4_14 : Rule := ⟨"教育主管部门", "统筹教育资源有针对性地编制学习教材", "配合做好对社区戒毒康复人员的文化教育工作", []⟩
theorem rule_454554ce01c4_14 (x : Record) :
    review check_454554ce01c4_14 x = .missing ↔ gap check_454554ce01c4_14 x :=
  missing_iff check_454554ce01c4_14 x
example : tests check_454554ce01c4_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第三十条（节选）　林业、园林绿化主管部门应当制定绿化建设、保护和管理的标准、规范，建立保护、管理、巡查、督察等机制，加强对绿化工作的技术指导和监督检查。
并列三项任务
-/
def check_43158a6b936e_30 : Rule := ⟨"林业、园林绿化主管部门", "制定绿化建设、保护和管理的标准、规范", "建立保护、管理、巡查、督察等机制", ["加强对绿化工作的技术指导和监督检查"]⟩
theorem rule_43158a6b936e_30 (x : Record) :
    review check_43158a6b936e_30 x = .missing ↔ gap check_43158a6b936e_30 x :=
  missing_iff check_43158a6b936e_30 x
example : tests check_43158a6b936e_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第七条（节选）　公安交通主管部门和其他有关主管部门、单位应当制定计划，加强道路交通安全法律、法规和有关知识的宣传教育，引导社会公众增强道路交通安全意识、知法尊法守法和文明出行。
并列三项任务
-/
def check_ff29260a9f8b_7 : Rule := ⟨"公安交通主管部门和其他有关主管部门、单位", "制定计划", "加强道路交通安全法律、法规和有关知识的宣传教育", ["引导社会公众增强道路交通安全意识、知法尊法守法和文明出行"]⟩
theorem rule_ff29260a9f8b_7 (x : Record) :
    review check_ff29260a9f8b_7 x = .missing ↔ gap check_ff29260a9f8b_7 x :=
  missing_iff check_ff29260a9f8b_7 x
example : tests check_ff29260a9f8b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
