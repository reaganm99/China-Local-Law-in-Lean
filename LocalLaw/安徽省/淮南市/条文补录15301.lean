import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第三条（节选）　学生人身伤害事故的预防应当遵循积极预防、依法管理、社会参与、各负其责的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_328fb01f80c8_3 : Rule :=
  ⟨"学生人身伤害事故的预防", "本分句依上下文确定的适用主体", "", "遵循积极预防、依法管理、社会参与、各负其责的方针", .duty⟩
theorem rule_328fb01f80c8_3 (e : Evidence) :
    review check_328fb01f80c8_3 e = outcome check_328fb01f80c8_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_328fb01f80c8_3.context = .yes ∧ e.party check_328fb01f80c8_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_328fb01f80c8_3.action = .yes ∧ qualification check_328fb01f80c8_3 e = .yes :=
  review_iff check_328fb01f80c8_3 e
example : tests check_328fb01f80c8_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第十条（节选）　卫生行政部门和质量监督、食品药品监督管理部门应当对学校的食品、药品、饮用水的安全卫生状况以及疾病预防控制工作依法进行监督检查，指导监督学校改进卫生工作，加强对为学校及学生提供服务的生产经营者的卫生监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_328fb01f80c8_10 : Rule :=
  ⟨"卫生行政部门和质量监督、食品药品监督管理部门", "卫生行政部门和质量监督、食品药品监督管理部门", "", "对学校的食品、药品、饮用水的安全卫生状况以及疾病预防控制工作依法进行监督检查，指导监督学校改进卫生工作，加强对为学校及学生提供服务的生产经营者的卫生监督管理", .duty⟩
theorem rule_328fb01f80c8_10 (e : Evidence) :
    review check_328fb01f80c8_10 e = outcome check_328fb01f80c8_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_328fb01f80c8_10.context = .yes ∧ e.party check_328fb01f80c8_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_328fb01f80c8_10.action = .yes ∧ qualification check_328fb01f80c8_10 e = .yes :=
  review_iff check_328fb01f80c8_10 e
example : tests check_328fb01f80c8_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第十三条（节选）　对存在安全隐患的房屋、设施设备，应当停止使用，采取防护、警示措施，及时予以维修或者更换；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_328fb01f80c8_13 : Rule :=
  ⟨"对存在安全隐患的房屋、设施设备，", "本分句依上下文确定的适用主体", "", "停止使用，采取防护、警示措施，及时予以维修或者更换", .duty⟩
theorem rule_328fb01f80c8_13 (e : Evidence) :
    review check_328fb01f80c8_13 e = outcome check_328fb01f80c8_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_328fb01f80c8_13.context = .yes ∧ e.party check_328fb01f80c8_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_328fb01f80c8_13.action = .yes ∧ qualification check_328fb01f80c8_13 e = .yes :=
  review_iff check_328fb01f80c8_13 e
example : tests check_328fb01f80c8_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第十四条（节选）　教职员工在组织学生参加教育教学活动时，应当根据活动的危险性以及学生的认知能力和身心特点，进行必要的安全教育；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_328fb01f80c8_14 : Rule :=
  ⟨"教职员工在组织学生参加教育教学活动时，", "本分句依上下文确定的适用主体", "", "根据活动的危险性以及学生的认知能力和身心特点，进行必要的安全教育", .duty⟩
theorem rule_328fb01f80c8_14 (e : Evidence) :
    review check_328fb01f80c8_14 e = outcome check_328fb01f80c8_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_328fb01f80c8_14.context = .yes ∧ e.party check_328fb01f80c8_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_328fb01f80c8_14.action = .yes ∧ qualification check_328fb01f80c8_14 e = .yes :=
  review_iff check_328fb01f80c8_14 e
example : tests check_328fb01f80c8_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第十条（节选）　市和县、区人民政府应当建设质量基础设施“一站式”服务站，为企业产品质量提升提供计量、标准、认证认可、检验检测、知识产权、品牌培育、人才培养、质量管理等服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59c390957df4_10 : Rule :=
  ⟨"市和县、区人民政府", "市和县、区人民政府", "", "建设质量基础设施“一站式”服务站，为企业产品质量提升提供计量、标准、认证认可、检验检测、知识产权、品牌培育、人才培养、质量管理等服务", .duty⟩
theorem rule_59c390957df4_10 (e : Evidence) :
    review check_59c390957df4_10 e = outcome check_59c390957df4_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_59c390957df4_10.context = .yes ∧ e.party check_59c390957df4_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59c390957df4_10.action = .yes ∧ qualification check_59c390957df4_10 e = .yes :=
  review_iff check_59c390957df4_10 e
example : tests check_59c390957df4_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第十一条（节选）　公安、司法机关对需要保护的见义勇为人员及其亲属，应当采取有效措施予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9043f43d9c55_11 : Rule :=
  ⟨"公安、司法机关对需要保护的见义勇为人员及其亲属，", "本分句依上下文确定的适用主体", "", "采取有效措施予以保护", .duty⟩
theorem rule_9043f43d9c55_11 (e : Evidence) :
    review check_9043f43d9c55_11 e = outcome check_9043f43d9c55_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9043f43d9c55_11.context = .yes ∧ e.party check_9043f43d9c55_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9043f43d9c55_11.action = .yes ∧ qualification check_9043f43d9c55_11 e = .yes :=
  review_iff check_9043f43d9c55_11 e
example : tests check_9043f43d9c55_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第十九条（节选）　停车位不足的居民住宅区，其周边道路具备夜间时段性停车条件的，公安机关交通管理部门应当会同城市管理部门设置时段性道路停车泊位，并公示停车时间和停车规范等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c355f97f29f_19 : Rule :=
  ⟨"停车位不足的居民住宅区，其周边道路具备夜间时段性停车条件的", "公安机关交通管理部门", "", "会同城市管理部门设置时段性道路停车泊位，并公示停车时间和停车规范等内容", .duty⟩
theorem rule_6c355f97f29f_19 (e : Evidence) :
    review check_6c355f97f29f_19 e = outcome check_6c355f97f29f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c355f97f29f_19.context = .yes ∧ e.party check_6c355f97f29f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c355f97f29f_19.action = .yes ∧ qualification check_6c355f97f29f_19 e = .yes :=
  review_iff check_6c355f97f29f_19 e
example : tests check_6c355f97f29f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第二十一条（节选）　因紧急情况或者举行大型活动，公安机关交通管理部门可以在道路范围内确定临时停车区域或者对原设置的道路停车泊位进行临时调整，并以显著标志提前予以公告。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c355f97f29f_21 : Rule :=
  ⟨"因紧急情况或者举行大型活动", "公安机关交通管理部门", "", "在道路范围内确定临时停车区域或者对原设置的道路停车泊位进行临时调整，并以显著标志提前予以公告", .choice⟩
theorem rule_6c355f97f29f_21 (e : Evidence) :
    review check_6c355f97f29f_21 e = outcome check_6c355f97f29f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c355f97f29f_21.context = .yes ∧ e.party check_6c355f97f29f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c355f97f29f_21.action = .yes ∧ qualification check_6c355f97f29f_21 e = .yes :=
  review_iff check_6c355f97f29f_21 e
example : tests check_6c355f97f29f_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第五条（节选）　县人民政府可以根据本行政区域情况，依法调整养犬管理的主管部门和相关部门职责。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78121957ff9c_5 : Rule :=
  ⟨"县人民政府", "县人民政府", "", "根据本行政区域情况，依法调整养犬管理的主管部门和相关部门职责", .choice⟩
theorem rule_78121957ff9c_5 (e : Evidence) :
    review check_78121957ff9c_5 e = outcome check_78121957ff9c_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_78121957ff9c_5.context = .yes ∧ e.party check_78121957ff9c_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78121957ff9c_5.action = .yes ∧ qualification check_78121957ff9c_5 e = .yes :=
  review_iff check_78121957ff9c_5 e
example : tests check_78121957ff9c_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第十条（节选）　自建设施的供水管网或者内部用水系统不得擅自与城市公共供水管网连接；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_62594e7cd1ca_10 : Rule :=
  ⟨"自建设施的供水管网或者内部用水系统", "本分句依上下文确定的适用主体", "", "擅自与城市公共供水管网连接", .ban⟩
theorem rule_62594e7cd1ca_10 (e : Evidence) :
    review check_62594e7cd1ca_10 e = outcome check_62594e7cd1ca_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_62594e7cd1ca_10.context = .yes ∧ e.party check_62594e7cd1ca_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62594e7cd1ca_10.action = .yes ∧ qualification check_62594e7cd1ca_10 e = .yes :=
  review_iff check_62594e7cd1ca_10 e
example : tests check_62594e7cd1ca_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第二十二条（节选）　城市中的树木，任何单位和个人不得擅自砍伐。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_108a9d5d5014_22 : Rule :=
  ⟨"城市中的树木", "任何单位和个人", "", "擅自砍伐", .ban⟩
theorem rule_108a9d5d5014_22 (e : Evidence) :
    review check_108a9d5d5014_22 e = outcome check_108a9d5d5014_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_108a9d5d5014_22.context = .yes ∧ e.party check_108a9d5d5014_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_108a9d5d5014_22.action = .yes ∧ qualification check_108a9d5d5014_22 e = .yes :=
  review_iff check_108a9d5d5014_22 e
example : tests check_108a9d5d5014_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第十一条（节选）　承担市政设施规划、设计、施工、监理的单位，应当具有相应资质。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_060a05c4725d_11 : Rule :=
  ⟨"承担市政设施规划、设计、施工、监理的单位，", "本分句依上下文确定的适用主体", "", "具有相应资质", .duty⟩
theorem rule_060a05c4725d_11 (e : Evidence) :
    review check_060a05c4725d_11 e = outcome check_060a05c4725d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_060a05c4725d_11.context = .yes ∧ e.party check_060a05c4725d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_060a05c4725d_11.action = .yes ∧ qualification check_060a05c4725d_11 e = .yes :=
  review_iff check_060a05c4725d_11 e
example : tests check_060a05c4725d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第三十一条（节选）　履带车、铁轮车或者超重、超高、超长车辆确需在城市道路、桥涵上通行的，应当事先征得市政设施管理机构同意，采取必要的保护措施，按照公安机关交通管理部门指定的时间、路线、时速行驶，并悬挂明显标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_060a05c4725d_31 : Rule :=
  ⟨"履带车、铁轮车或者超重、超高、超长车辆确需在城市道路、桥涵上通行的，", "本分句依上下文确定的适用主体", "事先", "征得市政设施管理机构同意，采取必要的保护措施，按照公安机关交通管理部门指定的时间、路线、时速行驶，并悬挂明显标志", .duty⟩
theorem rule_060a05c4725d_31 (e : Evidence) :
    review check_060a05c4725d_31 e = outcome check_060a05c4725d_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_060a05c4725d_31.context = .yes ∧ e.party check_060a05c4725d_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_060a05c4725d_31.action = .yes ∧ qualification check_060a05c4725d_31 e = .yes :=
  review_iff check_060a05c4725d_31 e
example : tests check_060a05c4725d_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第十二条（节选）　用于销售蔬菜、水果等农产品的拖拉机应当按照公安机关交通管理部门指定的路线进入城区，并在城市管理部门指定的地点停放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7d4b1485ddf_12 : Rule :=
  ⟨"用于销售蔬菜、水果等农产品的拖拉机", "本分句依上下文确定的适用主体", "", "按照公安机关交通管理部门指定的路线进入城区，并在城市管理部门指定的地点停放", .duty⟩
theorem rule_f7d4b1485ddf_12 (e : Evidence) :
    review check_f7d4b1485ddf_12 e = outcome check_f7d4b1485ddf_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7d4b1485ddf_12.context = .yes ∧ e.party check_f7d4b1485ddf_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7d4b1485ddf_12.action = .yes ∧ qualification check_f7d4b1485ddf_12 e = .yes :=
  review_iff check_f7d4b1485ddf_12 e
example : tests check_f7d4b1485ddf_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第二十八条（节选）　法治宣传教育工作应当纳入政府目标管理绩效考核和精神文明建设、社会治安综合治理考评。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab71613475ed_28 : Rule :=
  ⟨"法治宣传教育工作", "法治宣传教育工作", "", "纳入政府目标管理绩效考核和精神文明建设、社会治安综合治理考评", .duty⟩
theorem rule_ab71613475ed_28 (e : Evidence) :
    review check_ab71613475ed_28 e = outcome check_ab71613475ed_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab71613475ed_28.context = .yes ∧ e.party check_ab71613475ed_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab71613475ed_28.action = .yes ∧ qualification check_ab71613475ed_28 e = .yes :=
  review_iff check_ab71613475ed_28 e
example : tests check_ab71613475ed_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文节选
第十三条（节选）　业主委员会在选聘物业服务企业时，应当在合同中明确物业服务企业的消防安全责任和防范服务内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27fbc8545fb0_13 : Rule :=
  ⟨"业主委员会在选聘物业服务企业时，", "本分句依上下文确定的适用主体", "", "在合同中明确物业服务企业的消防安全责任和防范服务内容", .duty⟩
theorem rule_27fbc8545fb0_13 (e : Evidence) :
    review check_27fbc8545fb0_13 e = outcome check_27fbc8545fb0_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_27fbc8545fb0_13.context = .yes ∧ e.party check_27fbc8545fb0_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27fbc8545fb0_13.action = .yes ∧ qualification check_27fbc8545fb0_13 e = .yes :=
  review_iff check_27fbc8545fb0_13 e
example : tests check_27fbc8545fb0_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第三十条（节选）　车辆因特殊情况确需进入限制通行道路的，应当经公安机关交通管理部门同意，并按照指定的时间、路线、速度行驶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1310f342a142_30 : Rule :=
  ⟨"车辆因特殊情况确需进入限制通行道路的，", "本分句依上下文确定的适用主体", "", "经公安机关交通管理部门同意，并按照指定的时间、路线、速度行驶", .duty⟩
theorem rule_1310f342a142_30 (e : Evidence) :
    review check_1310f342a142_30 e = outcome check_1310f342a142_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1310f342a142_30.context = .yes ∧ e.party check_1310f342a142_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1310f342a142_30.action = .yes ∧ qualification check_1310f342a142_30 e = .yes :=
  review_iff check_1310f342a142_30 e
example : tests check_1310f342a142_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
