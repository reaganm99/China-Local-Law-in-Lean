import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第四条（节选）　市、区人民政府应当加强对养老服务工作的领导，完善养老服务工作的绩效考核指标体系，推动养老服务体系建设，保障基本养老服务，发展普惠型和互助型养老；
并列五项任务
-/
def check_cb2e96c044b7_4 : Rule := ⟨"市、区人民政府", "加强对养老服务工作的领导", "完善养老服务工作的绩效考核指标体系", ["推动养老服务体系建设", "保障基本养老服务", "发展普惠型和互助型养老"]⟩
theorem rule_cb2e96c044b7_4 (x : Record) :
    review check_cb2e96c044b7_4 x = .missing ↔ gap check_cb2e96c044b7_4 x :=
  missing_iff check_cb2e96c044b7_4 x
example : tests check_cb2e96c044b7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第四十六条（节选）　市、区人民政府应当支持开展中药新药研发创新，培育符合老年人治疗、康复、保健需求的本地中成药品牌。
并列两项任务
-/
def check_cb2e96c044b7_46 : Rule := ⟨"市、区人民政府", "支持开展中药新药研发创新", "培育符合老年人治疗、康复、保健需求的本地中成药品牌", []⟩
theorem rule_cb2e96c044b7_46 (x : Record) :
    review check_cb2e96c044b7_46 x = .missing ↔ gap check_cb2e96c044b7_46 x :=
  missing_iff check_cb2e96c044b7_46 x
example : tests check_cb2e96c044b7_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第四条（节选）　市、区人民政府应当加强对工业固体废物污染环境防治工作的领导，组织、协调、督促有关部门依法履行工业固体废物污染环境防治监督管理职责；
并列两项任务
-/
def check_db5909ecc6ec_4 : Rule := ⟨"市、区人民政府", "加强对工业固体废物污染环境防治工作的领导", "组织、协调、督促有关部门依法履行工业固体废物污染环境防治监督管理职责", []⟩
theorem rule_db5909ecc6ec_4 (x : Record) :
    review check_db5909ecc6ec_4 x = .missing ↔ gap check_db5909ecc6ec_4 x :=
  missing_iff check_db5909ecc6ec_4 x
example : tests check_db5909ecc6ec_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文节选
第六条（节选）　市、区人民政府文化广电旅游体育部门应当培育广府菜相关非物质文化遗产代表性项目，并建立档案及有关数据库；
并列两项任务
-/
def check_f4ce1ba99966_6 : Rule := ⟨"市、区人民政府文化广电旅游体育部门", "培育广府菜相关非物质文化遗产代表性项目", "并建立档案及有关数据库", []⟩
theorem rule_f4ce1ba99966_6 (x : Record) :
    review check_f4ce1ba99966_6 x = .missing ↔ gap check_f4ce1ba99966_6 x :=
  missing_iff check_f4ce1ba99966_6 x
example : tests check_f4ce1ba99966_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文节选
第十八条（节选）　市、区人民政府及其人力资源社会保障部门应当定期组织开展广府菜名厨评选活动，支持本市行业协会、餐饮企业组织或参与各类厨艺技能比赛，促进广府菜文化和产业的融合与发展。
并列三项任务
-/
def check_f4ce1ba99966_18 : Rule := ⟨"市、区人民政府及其人力资源社会保障部门", "定期组织开展广府菜名厨评选活动", "支持本市行业协会、餐饮企业组织或参与各类厨艺技能比赛", ["促进广府菜文化和产业的融合与发展"]⟩
theorem rule_f4ce1ba99966_18 (x : Record) :
    review check_f4ce1ba99966_18 x = .missing ↔ gap check_f4ce1ba99966_18 x :=
  missing_iff check_f4ce1ba99966_18 x
example : tests check_f4ce1ba99966_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第十条（节选）　施工单位、运输单位应当制定具体的扬尘污染防治实施方案，落实扬尘污染防治措施。
并列两项任务
-/
def check_c1a3000fc9b2_10 : Rule := ⟨"施工单位、运输单位", "制定具体的扬尘污染防治实施方案", "落实扬尘污染防治措施", []⟩
theorem rule_c1a3000fc9b2_10 (x : Record) :
    review check_c1a3000fc9b2_10 x = .missing ↔ gap check_c1a3000fc9b2_10 x :=
  missing_iff check_c1a3000fc9b2_10 x
example : tests check_c1a3000fc9b2_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第十九条（节选）　市、区人民政府应当建立完善以随班就读为主体、特殊教育学校为骨干、送教上门为补充的特殊教育体系，发展融合教育，保障残疾人接受教育的权利；
并列三项任务
-/
def check_ad368ed28607_19 : Rule := ⟨"市、区人民政府", "建立完善以随班就读为主体、特殊教育学校为骨干、送教上门为补充的特殊教育体系", "发展融合教育", ["保障残疾人接受教育的权利"]⟩
theorem rule_ad368ed28607_19 (x : Record) :
    review check_ad368ed28607_19 x = .missing ↔ gap check_ad368ed28607_19 x :=
  missing_iff check_ad368ed28607_19 x
example : tests check_ad368ed28607_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第五条（节选）　财政主管部门应当配合相关部门制定支持海绵城市建设的财政政策，统筹保障海绵城市政府投资项目的规划、设计、建设、运行维护和管理的有关资金需求。
并列两项任务
-/
def check_8bd2d2edc5cc_5 : Rule := ⟨"财政主管部门", "配合相关部门制定支持海绵城市建设的财政政策", "统筹保障海绵城市政府投资项目的规划、设计、建设、运行维护和管理的有关资金需求", []⟩
theorem rule_8bd2d2edc5cc_5 (x : Record) :
    review check_8bd2d2edc5cc_5 x = .missing ↔ gap check_8bd2d2edc5cc_5 x :=
  missing_iff check_8bd2d2edc5cc_5 x
example : tests check_8bd2d2edc5cc_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第十六条（节选）　人民法院应当加强与调解组织、行政机关、仲裁机构、公证机构等组织的协调配合，推动司法确认、生效法律文书执行、公证债权文书执行等方面的有机衔接。
并列两项任务
-/
def check_2c8d2bc94a76_16 : Rule := ⟨"人民法院", "加强与调解组织、行政机关、仲裁机构、公证机构等组织的协调配合", "推动司法确认、生效法律文书执行、公证债权文书执行等方面的有机衔接", []⟩
theorem rule_2c8d2bc94a76_16 (x : Record) :
    review check_2c8d2bc94a76_16 x = .missing ↔ gap check_2c8d2bc94a76_16 x :=
  missing_iff check_2c8d2bc94a76_16 x
example : tests check_2c8d2bc94a76_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第十八条（节选）　司法行政部门、有关行业主管部门应当建立健全调解组织和调解员名册管理制度，加强对调解组织和调解员的监督管理。
并列两项任务
-/
def check_2c8d2bc94a76_18 : Rule := ⟨"司法行政部门、有关行业主管部门", "建立健全调解组织和调解员名册管理制度", "加强对调解组织和调解员的监督管理", []⟩
theorem rule_2c8d2bc94a76_18 (x : Record) :
    review check_2c8d2bc94a76_18 x = .missing ↔ gap check_2c8d2bc94a76_18 x :=
  missing_iff check_2c8d2bc94a76_18 x
example : tests check_2c8d2bc94a76_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
