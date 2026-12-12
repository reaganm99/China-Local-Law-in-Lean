import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第十五条（节选）　市、县级人民政府应当加快推进产业结构调整和技术改造，加强城市污水处理工作，加大节约用水方面的投入，推广节约用水新技术、新工艺，发展节水型工业、农业和服务业，建设节水型社会。
并列六项任务
-/
def check_f5e44d2c5062_15 : Rule := ⟨"市、县级人民政府", "加快推进产业结构调整和技术改造", "加强城市污水处理工作", ["加大节约用水方面的投入", "推广节约用水新技术、新工艺", "发展节水型工业、农业和服务业", "建设节水型社会"]⟩
theorem rule_f5e44d2c5062_15 (x : Record) :
    review check_f5e44d2c5062_15 x = .missing ↔ gap check_f5e44d2c5062_15 x :=
  missing_iff check_f5e44d2c5062_15 x
example : tests check_f5e44d2c5062_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第七条（节选）　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列两项任务
-/
def check_97292c2c5e99_7 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调", "发挥在地方立法工作中的主导作用", []⟩
theorem rule_97292c2c5e99_7 (x : Record) :
    review check_97292c2c5e99_7 x = .missing ↔ gap check_97292c2c5e99_7 x :=
  missing_iff check_97292c2c5e99_7 x
example : tests check_97292c2c5e99_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第二十条（节选）　市、县级人民政府应当加强城市公共交通应急能力建设，组织有关部门、城市公共汽车客运经营企业和其他有关单位联合开展城市公共交通应急处置演练，提高突发事件应急处置能力。
并列三项任务
-/
def check_d18274ccfc10_20 : Rule := ⟨"市、县级人民政府", "加强城市公共交通应急能力建设", "组织有关部门、城市公共汽车客运经营企业和其他有关单位联合开展城市公共交通应急处置演练", ["提高突发事件应急处置能力"]⟩
theorem rule_d18274ccfc10_20 (x : Record) :
    review check_d18274ccfc10_20 x = .missing ↔ gap check_d18274ccfc10_20 x :=
  missing_iff check_d18274ccfc10_20 x
example : tests check_d18274ccfc10_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第二十一条（节选）　公安、交通运输等部门以及城市公共汽车客运经营企业应当加强安全乘车和安全应急知识宣传工作，普及公共客运安全应急知识。
并列两项任务
-/
def check_d18274ccfc10_21 : Rule := ⟨"公安、交通运输等部门以及城市公共汽车客运经营企业", "加强安全乘车和安全应急知识宣传工作", "普及公共客运安全应急知识", []⟩
theorem rule_d18274ccfc10_21 (x : Record) :
    review check_d18274ccfc10_21 x = .missing ↔ gap check_d18274ccfc10_21 x :=
  missing_iff check_d18274ccfc10_21 x
example : tests check_d18274ccfc10_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第五条（节选）　市、县（市、区）城市绿化行政主管部门应当加强城市绿化科学研究和先进技术推广，发展本土适生植物，维护生物多样性，推进生态文明建设。
并列四项任务
-/
def check_aa8f62a46f6d_5 : Rule := ⟨"市、县（市、区）城市绿化行政主管部门", "加强城市绿化科学研究和先进技术推广", "发展本土适生植物", ["维护生物多样性", "推进生态文明建设"]⟩
theorem rule_aa8f62a46f6d_5 (x : Record) :
    review check_aa8f62a46f6d_5 x = .missing ↔ gap check_aa8f62a46f6d_5 x :=
  missing_iff check_aa8f62a46f6d_5 x
example : tests check_aa8f62a46f6d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第六条（节选）　城市绿化行政主管部门应当督促、指导开展星级公园和园林式单位、小区、街道等创建活动，鼓励采用适当方式发展垂直绿化、屋顶绿化等多种形式的立体绿化，提高城市绿化建设质量。
并列三项任务
-/
def check_aa8f62a46f6d_6 : Rule := ⟨"城市绿化行政主管部门", "督促、指导开展星级公园和园林式单位、小区、街道等创建活动", "鼓励采用适当方式发展垂直绿化、屋顶绿化等多种形式的立体绿化", ["提高城市绿化建设质量"]⟩
theorem rule_aa8f62a46f6d_6 (x : Record) :
    review check_aa8f62a46f6d_6 x = .missing ↔ gap check_aa8f62a46f6d_6 x :=
  missing_iff check_aa8f62a46f6d_6 x
example : tests check_aa8f62a46f6d_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第七条（节选）　市、县（市、区）人民政府应当组织开展义务植树和群众性绿化工作，鼓励公民、法人和其他组织以捐资、认种、认养等形式，参与城市绿化的建设和养护。
并列三项任务
-/
def check_aa8f62a46f6d_7 : Rule := ⟨"市、县（市、区）人民政府", "组织开展义务植树和群众性绿化工作", "鼓励公民、法人和其他组织以捐资、认种、认养等形式", ["参与城市绿化的建设和养护"]⟩
theorem rule_aa8f62a46f6d_7 (x : Record) :
    review check_aa8f62a46f6d_7 x = .missing ↔ gap check_aa8f62a46f6d_7 x :=
  missing_iff check_aa8f62a46f6d_7 x
example : tests check_aa8f62a46f6d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第三十条（节选）　市人民政府与大运河沿线县（市、区）人民政府应当组织对大运河沿线非物质文化遗产进行调查、发掘、整理和研究，建立非物质文化遗产档案，组织大运河传统民俗节庆活动，保护大运河传统文化。
并列四项任务
-/
def check_123e0dc55969_30 : Rule := ⟨"市人民政府与大运河沿线县（市、区）人民政府", "组织对大运河沿线非物质文化遗产进行调查、发掘、整理和研究", "建立非物质文化遗产档案", ["组织大运河传统民俗节庆活动", "保护大运河传统文化"]⟩
theorem rule_123e0dc55969_30 (x : Record) :
    review check_123e0dc55969_30 x = .missing ↔ gap check_123e0dc55969_30 x :=
  missing_iff check_123e0dc55969_30 x
example : tests check_123e0dc55969_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位和其他组织应当做好本单位的爱国卫生工作，完善卫生设施，落实爱国卫生责任制，开展经常性的爱国卫生工作。
并列四项任务
-/
def check_bb1eab8ac1fa_6 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", "做好本单位的爱国卫生工作", "完善卫生设施", ["落实爱国卫生责任制", "开展经常性的爱国卫生工作"]⟩
theorem rule_bb1eab8ac1fa_6 (x : Record) :
    review check_bb1eab8ac1fa_6 x = .missing ↔ gap check_bb1eab8ac1fa_6 x :=
  missing_iff check_bb1eab8ac1fa_6 x
example : tests check_bb1eab8ac1fa_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第十四条（节选）　国家机关、社会团体、企业事业单位和其他组织应当加强职工健康管理，完善健康服务设施设备，支持职工参加体育健身活动，倡导为职工定期开展健康检查。
并列四项任务
-/
def check_bb1eab8ac1fa_14 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", "加强职工健康管理", "完善健康服务设施设备", ["支持职工参加体育健身活动", "倡导为职工定期开展健康检查"]⟩
theorem rule_bb1eab8ac1fa_14 (x : Record) :
    review check_bb1eab8ac1fa_14 x = .missing ↔ gap check_bb1eab8ac1fa_14 x :=
  missing_iff check_bb1eab8ac1fa_14 x
example : tests check_bb1eab8ac1fa_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
