import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对历史文化街区和历史建筑保护工作的组织领导，
加强工作
-/
def check_341b2698eb44_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对历史文化街区和历史建筑保护工作的组织领导"⟩
theorem rule_341b2698eb44_4 (e : Evidence) :
    review check_341b2698eb44_4 e = .missing ↔ gap check_341b2698eb44_4 e :=
  gap_iff check_341b2698eb44_4 e
example : tests check_341b2698eb44_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当加强历史文化街区和历史建筑保护的宣传教育，
加强工作
-/
def check_341b2698eb44_9 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "历史文化街区和历史建筑保护的宣传教育"⟩
theorem rule_341b2698eb44_9 (e : Evidence) :
    review check_341b2698eb44_9 e = .missing ↔ gap check_341b2698eb44_9 e :=
  gap_iff check_341b2698eb44_9 e
example : tests check_341b2698eb44_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第二十五条（节选）　管廊运营单位应当加强对管廊安全控制区内施工作业的安全巡检，
加强工作
-/
def check_a61a62e2ed06_25 : Rule := ⟨"管廊运营单位", .strengthen, "对管廊安全控制区内施工作业的安全巡检"⟩
theorem rule_a61a62e2ed06_25 (e : Evidence) :
    review check_a61a62e2ed06_25 e = .missing ↔ gap check_a61a62e2ed06_25 e :=
  gap_iff check_a61a62e2ed06_25 e
example : tests check_a61a62e2ed06_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第十二条（节选）　市人民代表大会常务委员会法制工作机构应当组织有关的专门委员会、常务委员会工作机构及政府有关部门、专家，
组织活动
-/
def check_1cf7b48db569_12 : Rule := ⟨"市人民代表大会常务委员会法制工作机构", .organize, "有关的专门委员会、常务委员会工作机构及政府有关部门、专家"⟩
theorem rule_1cf7b48db569_12 (e : Evidence) :
    review check_1cf7b48db569_12 e = .missing ↔ gap check_1cf7b48db569_12 e :=
  gap_iff check_1cf7b48db569_12 e
example : tests check_1cf7b48db569_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第三十七条（节选）　市住房和城乡建设、交通运输、公安、应急管理等行政主管部门应当加强对城市轨道交通安全的指导、监督和检查，
加强工作
-/
def check_809b243de5be_37 : Rule := ⟨"市住房和城乡建设、交通运输、公安、应急管理等行政主管部门", .strengthen, "对城市轨道交通安全的指导、监督和检查"⟩
theorem rule_809b243de5be_37 (e : Evidence) :
    review check_809b243de5be_37 e = .missing ↔ gap check_809b243de5be_37 e :=
  gap_iff check_809b243de5be_37 e
example : tests check_809b243de5be_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第十一条（节选）　市级各有关部门、大明山保护管理机构、大明山所在地的县（区）、乡（镇）人民政府以及中小学校应当开展丰富多样的大明山生态保护宣传活动。
开展活动
-/
def check_594d0714b7a3_11 : Rule := ⟨"市级各有关部门、大明山保护管理机构、大明山所在地的县（区）、乡（镇）人民政府以及中小学校", .conduct, "丰富多样的大明山生态保护宣传活动"⟩
theorem rule_594d0714b7a3_11 (e : Evidence) :
    review check_594d0714b7a3_11 e = .missing ↔ gap check_594d0714b7a3_11 e :=
  gap_iff check_594d0714b7a3_11 e
example : tests check_594d0714b7a3_11 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第二十七条（节选）　管理机构、湿地公园所在地的城区人民政府、经开区管委会及生态环境、住房和城乡建设等部门应当加强对湿地公园内污水排放的管理，
加强工作
-/
def check_73f5c7c48a90_27 : Rule := ⟨"管理机构、湿地公园所在地的城区人民政府、经开区管委会及生态环境、住房和城乡建设等部门", .strengthen, "对湿地公园内污水排放的管理"⟩
theorem rule_73f5c7c48a90_27 (e : Evidence) :
    review check_73f5c7c48a90_27 e = .missing ↔ gap check_73f5c7c48a90_27 e :=
  gap_iff check_73f5c7c48a90_27 e
example : tests check_73f5c7c48a90_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第七条（节选）　江南区人民政府及其有关部门、江西镇人民政府和古镇保护管理机构应当组织开展古镇历史文化遗产保护的宣传教育活动，
组织开展活动
-/
def check_7983f969d207_7 : Rule := ⟨"江南区人民政府及其有关部门、江西镇人民政府和古镇保护管理机构", .organizeConduct, "古镇历史文化遗产保护的宣传教育活动"⟩
theorem rule_7983f969d207_7 (e : Evidence) :
    review check_7983f969d207_7 e = .missing ↔ gap check_7983f969d207_7 e :=
  gap_iff check_7983f969d207_7 e
example : tests check_7983f969d207_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第六条（节选）　市、县(区)人民政府及其行政职能部门应当组织开展民族教育的科学研究工作，
组织开展活动
-/
def check_e5cc2164df2d_6 : Rule := ⟨"市、县(区)人民政府及其行政职能部门", .organizeConduct, "民族教育的科学研究工作"⟩
theorem rule_e5cc2164df2d_6 (e : Evidence) :
    review check_e5cc2164df2d_6 e = .missing ↔ gap check_e5cc2164df2d_6 e :=
  gap_iff check_e5cc2164df2d_6 e
example : tests check_e5cc2164df2d_6 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第八条（节选）　市、县（区）人民政府应当组织各级机关、社会团体、企事业单位和大、中专院校、城市中小学校对贫困、边远的民族地区中小学校的对口支援工作。
组织活动
-/
def check_e5cc2164df2d_8 : Rule := ⟨"市、县（区）人民政府", .organize, "各级机关、社会团体、企事业单位和大、中专院校、城市中小学校对贫困、边远的民族地区中小学校的对口支援工作"⟩
theorem rule_e5cc2164df2d_8 (e : Evidence) :
    review check_e5cc2164df2d_8 e = .missing ↔ gap check_e5cc2164df2d_8 e :=
  gap_iff check_e5cc2164df2d_8 e
example : tests check_e5cc2164df2d_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第二十三条（节选）　市、县（区）人民政府应当加强对贫困、边远的民族地区学校办学条件的建设。
加强工作
-/
def check_e5cc2164df2d_23 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对贫困、边远的民族地区学校办学条件的建设"⟩
theorem rule_e5cc2164df2d_23 (e : Evidence) :
    review check_e5cc2164df2d_23 e = .missing ↔ gap check_e5cc2164df2d_23 e :=
  gap_iff check_e5cc2164df2d_23 e
example : tests check_e5cc2164df2d_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第二十五条（节选）　市、县（区）人民政府应当加强市、县教师培训基地的建设。
加强工作
-/
def check_e5cc2164df2d_25 : Rule := ⟨"市、县（区）人民政府", .strengthen, "市、县教师培训基地的建设"⟩
theorem rule_e5cc2164df2d_25 (e : Evidence) :
    review check_e5cc2164df2d_25 e = .missing ↔ gap check_e5cc2164df2d_25 e :=
  gap_iff check_e5cc2164df2d_25 e
example : tests check_e5cc2164df2d_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第二十一条（节选）　市、县（区）水行政主管部门应当加强水库的水质监测，
加强工作
-/
def check_1577178cee66_21 : Rule := ⟨"市、县（区）水行政主管部门", .strengthen, "水库的水质监测"⟩
theorem rule_1577178cee66_21 (e : Evidence) :
    review check_1577178cee66_21 e = .missing ↔ gap check_1577178cee66_21 e :=
  gap_iff check_1577178cee66_21 e
example : tests check_1577178cee66_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当组织开展农村环境卫生综合整治，
组织开展活动
-/
def check_5c3f6b84805c_27 : Rule := ⟨"市、县（市、区）人民政府", .organizeConduct, "农村环境卫生综合整治"⟩
theorem rule_5c3f6b84805c_27 (e : Evidence) :
    review check_5c3f6b84805c_27 e = .missing ↔ gap check_5c3f6b84805c_27 e :=
  gap_iff check_5c3f6b84805c_27 e
example : tests check_5c3f6b84805c_27 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强对城中村、城乡结合部、老旧小区、旅游景区景点、车站、码头、校园周边、背街小巷等重点区域和场所的环境卫生整治，
加强工作
-/
def check_5c3f6b84805c_28 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城中村、城乡结合部、老旧小区、旅游景区景点、车站、码头、校园周边、背街小巷等重点区域和场所的环境卫生整治"⟩
theorem rule_5c3f6b84805c_28 (e : Evidence) :
    review check_5c3f6b84805c_28 e = .missing ↔ gap check_5c3f6b84805c_28 e :=
  gap_iff check_5c3f6b84805c_28 e
example : tests check_5c3f6b84805c_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当加强城镇污水处理设施建设，
加强工作
-/
def check_5c3f6b84805c_35 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城镇污水处理设施建设"⟩
theorem rule_5c3f6b84805c_35 (e : Evidence) :
    review check_5c3f6b84805c_35 e = .missing ↔ gap check_5c3f6b84805c_35 e :=
  gap_iff check_5c3f6b84805c_35 e
example : tests check_5c3f6b84805c_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第二十八条（节选）　居住区物业服务企业应当加强对地下车库的使用管理，
加强工作
-/
def check_19822b9404c3_28 : Rule := ⟨"居住区物业服务企业", .strengthen, "对地下车库的使用管理"⟩
theorem rule_19822b9404c3_28 (e : Evidence) :
    review check_19822b9404c3_28 e = .missing ↔ gap check_19822b9404c3_28 e :=
  gap_iff check_19822b9404c3_28 e
example : tests check_19822b9404c3_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第四条（节选）　市、县（区）人民政府应当加强对电动自行车管理工作的领导，
加强工作
-/
def check_35a80e532b79_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对电动自行车管理工作的领导"⟩
theorem rule_35a80e532b79_4 (e : Evidence) :
    review check_35a80e532b79_4 e = .missing ↔ gap check_35a80e532b79_4 e :=
  gap_iff check_35a80e532b79_4 e
example : tests check_35a80e532b79_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强创新资源一体化配置，
加强工作
-/
def check_2148dbf131d9_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "创新资源一体化配置"⟩
theorem rule_2148dbf131d9_5 (e : Evidence) :
    review check_2148dbf131d9_5 e = .missing ↔ gap check_2148dbf131d9_5 e :=
  gap_iff check_2148dbf131d9_5 e
example : tests check_2148dbf131d9_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第十二条（节选）　市、沿岸城区人民政府应当组织交通运输、公安机关交通管理等部门，
组织活动
-/
def check_720546f42490_12 : Rule := ⟨"市、沿岸城区人民政府", .organize, "交通运输、公安机关交通管理等部门"⟩
theorem rule_720546f42490_12 (e : Evidence) :
    review check_720546f42490_12 e = .missing ↔ gap check_720546f42490_12 e :=
  gap_iff check_720546f42490_12 e
example : tests check_720546f42490_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
