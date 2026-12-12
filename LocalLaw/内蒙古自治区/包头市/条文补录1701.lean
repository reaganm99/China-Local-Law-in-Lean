import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第六条（节选）　市各有关行政管理部门、企事业单位、新闻媒体、社会团体应当加强对专利知识的宣传，
加强工作
-/
def check_511dfeb2afa4_6 : Rule := ⟨"市各有关行政管理部门、企事业单位、新闻媒体、社会团体", .strengthen, "对专利知识的宣传"⟩
theorem rule_511dfeb2afa4_6 (e : Evidence) :
    review check_511dfeb2afa4_6 e = .missing ↔ gap check_511dfeb2afa4_6 e :=
  gap_iff check_511dfeb2afa4_6 e
example : tests check_511dfeb2afa4_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第十条（节选）　市管理专利工作的部门应当加强专利信息平台建设；
加强工作
-/
def check_511dfeb2afa4_10 : Rule := ⟨"市管理专利工作的部门", .strengthen, "专利信息平台建设"⟩
theorem rule_511dfeb2afa4_10 (e : Evidence) :
    review check_511dfeb2afa4_10 e = .missing ↔ gap check_511dfeb2afa4_10 e :=
  gap_iff check_511dfeb2afa4_10 e
example : tests check_511dfeb2afa4_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第十二条（节选）　常务委员会法制工作机构应当组织有关专门委员会和市人民政府法制工作机构以及有关部门、专家，
组织活动
-/
def check_3cb1c0258161_12 : Rule := ⟨"常务委员会法制工作机构", .organize, "有关专门委员会和市人民政府法制工作机构以及有关部门、专家"⟩
theorem rule_3cb1c0258161_12 (e : Evidence) :
    review check_3cb1c0258161_12 e = .missing ↔ gap check_3cb1c0258161_12 e :=
  gap_iff check_3cb1c0258161_12 e
example : tests check_3cb1c0258161_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第四条（节选）　市、旗县区人民政府应当加强对优化营商环境工作的组织领导，
加强工作
-/
def check_bdab6769688f_4 : Rule := ⟨"市、旗县区人民政府", .strengthen, "对优化营商环境工作的组织领导"⟩
theorem rule_bdab6769688f_4 (e : Evidence) :
    review check_bdab6769688f_4 e = .missing ↔ gap check_bdab6769688f_4 e :=
  gap_iff check_bdab6769688f_4 e
example : tests check_bdab6769688f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第十三条（节选）　市、旗县区人民政府及其有关部门应当加强通信网络基础设施、新技术基础设施等数字基础设施建设。
加强工作
-/
def check_bdab6769688f_13 : Rule := ⟨"市、旗县区人民政府及其有关部门", .strengthen, "通信网络基础设施、新技术基础设施等数字基础设施建设"⟩
theorem rule_bdab6769688f_13 (e : Evidence) :
    review check_bdab6769688f_13 e = .missing ↔ gap check_bdab6769688f_13 e :=
  gap_iff check_bdab6769688f_13 e
example : tests check_bdab6769688f_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第四十二条（节选）　市、旗县区人民政府应当加强教育、养老、医疗、托育、住房等民生领域保障，
加强工作
-/
def check_bdab6769688f_42 : Rule := ⟨"市、旗县区人民政府", .strengthen, "教育、养老、医疗、托育、住房等民生领域保障"⟩
theorem rule_bdab6769688f_42 (e : Evidence) :
    review check_bdab6769688f_42 e = .missing ↔ gap check_bdab6769688f_42 e :=
  gap_iff check_bdab6769688f_42 e
example : tests check_bdab6769688f_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第五条（节选）　市人民政府、湿地保护区所在地人民政府应当加强对湿地保护区工作的领导，
加强工作
-/
def check_f60b14a063bb_5 : Rule := ⟨"市人民政府、湿地保护区所在地人民政府", .strengthen, "对湿地保护区工作的领导"⟩
theorem rule_f60b14a063bb_5 (e : Evidence) :
    review check_f60b14a063bb_5 e = .missing ↔ gap check_f60b14a063bb_5 e :=
  gap_iff check_f60b14a063bb_5 e
example : tests check_f60b14a063bb_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第三十四条（节选）　市、旗县区人民政府有关部门应当加强重要道路、核心区域、关键节点的建筑立面、夜景照明、行道树木等风貌管控。
加强工作
-/
def check_ece0151f5db6_34 : Rule := ⟨"市、旗县区人民政府有关部门", .strengthen, "重要道路、核心区域、关键节点的建筑立面、夜景照明、行道树木等风貌管控"⟩
theorem rule_ece0151f5db6_34 (e : Evidence) :
    review check_ece0151f5db6_34 e = .missing ↔ gap check_ece0151f5db6_34 e :=
  gap_iff check_ece0151f5db6_34 e
example : tests check_ece0151f5db6_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第四十六条（节选）　市、旗县区人民政府应当加强城市更新资金的统筹利用，
加强工作
-/
def check_ece0151f5db6_46 : Rule := ⟨"市、旗县区人民政府", .strengthen, "城市更新资金的统筹利用"⟩
theorem rule_ece0151f5db6_46 (e : Evidence) :
    review check_ece0151f5db6_46 e = .missing ↔ gap check_ece0151f5db6_46 e :=
  gap_iff check_ece0151f5db6_46 e
example : tests check_ece0151f5db6_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第四十八条（节选）　市、旗县区人民政府城市更新主管部门应当加强对城市更新活动的监督管理，
加强工作
-/
def check_ece0151f5db6_48 : Rule := ⟨"市、旗县区人民政府城市更新主管部门", .strengthen, "对城市更新活动的监督管理"⟩
theorem rule_ece0151f5db6_48 (e : Evidence) :
    review check_ece0151f5db6_48 e = .missing ↔ gap check_ece0151f5db6_48 e :=
  gap_iff check_ece0151f5db6_48 e
example : tests check_ece0151f5db6_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第十一条（节选）　网信、公安、文化旅游广电等部门应当加强网络诚信建设，
加强工作
-/
def check_c2caa68dc84c_11 : Rule := ⟨"网信、公安、文化旅游广电等部门", .strengthen, "网络诚信建设"⟩
theorem rule_c2caa68dc84c_11 (e : Evidence) :
    review check_c2caa68dc84c_11 e = .missing ↔ gap check_c2caa68dc84c_11 e :=
  gap_iff check_c2caa68dc84c_11 e
example : tests check_c2caa68dc84c_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第十二条（节选）　市、旗县区人民政府城市管理、市场监督管理、发展改革、商务等部门应当加强对农贸市场、商场超市、便民市场等经营场所的经营秩序、环境卫生、不文明行为的日常监督管理。
加强工作
-/
def check_c2caa68dc84c_12 : Rule := ⟨"市、旗县区人民政府城市管理、市场监督管理、发展改革、商务等部门", .strengthen, "对农贸市场、商场超市、便民市场等经营场所的经营秩序、环境卫生、不文明行为的日常监督管理"⟩
theorem rule_c2caa68dc84c_12 (e : Evidence) :
    review check_c2caa68dc84c_12 e = .missing ↔ gap check_c2caa68dc84c_12 e :=
  gap_iff check_c2caa68dc84c_12 e
example : tests check_c2caa68dc84c_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第四条（节选）　市、旗县区人民政府应当加强对市政设施管理工作的领导，
加强工作
-/
def check_2adbdcce9b70_4 : Rule := ⟨"市、旗县区人民政府", .strengthen, "对市政设施管理工作的领导"⟩
theorem rule_2adbdcce9b70_4 (e : Evidence) :
    review check_2adbdcce9b70_4 e = .missing ↔ gap check_2adbdcce9b70_4 e :=
  gap_iff check_2adbdcce9b70_4 e
example : tests check_2adbdcce9b70_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第四十六条（节选）　市、旗县区人民政府市政设施主管部门应当加强对桥下空间的管理。
加强工作
-/
def check_2adbdcce9b70_46 : Rule := ⟨"市、旗县区人民政府市政设施主管部门", .strengthen, "对桥下空间的管理"⟩
theorem rule_2adbdcce9b70_46 (e : Evidence) :
    review check_2adbdcce9b70_46 e = .missing ↔ gap check_2adbdcce9b70_46 e :=
  gap_iff check_2adbdcce9b70_46 e
example : tests check_2adbdcce9b70_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第八条（节选）　市、旗县区人民政府应当加强未成年人保护宣传工作，
加强工作
-/
def check_99d6c6655cee_8 : Rule := ⟨"市、旗县区人民政府", .strengthen, "未成年人保护宣传工作"⟩
theorem rule_99d6c6655cee_8 (e : Evidence) :
    review check_99d6c6655cee_8 e = .missing ↔ gap check_99d6c6655cee_8 e :=
  gap_iff check_99d6c6655cee_8 e
example : tests check_99d6c6655cee_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第四条（节选）　市、旗县区人民政府应当加强气象灾害防御工作的组织领导，
加强工作
-/
def check_fbcaefad7311_4 : Rule := ⟨"市、旗县区人民政府", .strengthen, "气象灾害防御工作的组织领导"⟩
theorem rule_fbcaefad7311_4 (e : Evidence) :
    review check_fbcaefad7311_4 e = .missing ↔ gap check_fbcaefad7311_4 e :=
  gap_iff check_fbcaefad7311_4 e
example : tests check_fbcaefad7311_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第七条（节选）　市、旗县区人民政府应当组织气象主管机构及有关部门对本行政区域内发生的气象灾害的种类、次数、强度和造成的损失等情况开展气象灾害普查，
组织活动
-/
def check_fbcaefad7311_7 : Rule := ⟨"市、旗县区人民政府", .organize, "气象主管机构及有关部门对本行政区域内发生的气象灾害的种类、次数、强度和造成的损失等情况开展气象灾害普查"⟩
theorem rule_fbcaefad7311_7 (e : Evidence) :
    review check_fbcaefad7311_7 e = .missing ↔ gap check_fbcaefad7311_7 e :=
  gap_iff check_fbcaefad7311_7 e
example : tests check_fbcaefad7311_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第十四条（节选）　市、旗县区气象主管机构应当组织对国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证。
组织活动
-/
def check_fbcaefad7311_14 : Rule := ⟨"市、旗县区气象主管机构", .organize, "对国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证"⟩
theorem rule_fbcaefad7311_14 (e : Evidence) :
    review check_fbcaefad7311_14 e = .missing ↔ gap check_fbcaefad7311_14 e :=
  gap_iff check_fbcaefad7311_14 e
example : tests check_fbcaefad7311_14 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第十九条（节选）　市、旗县区人民政府应当加强排水防涝设施建设，
加强工作
-/
def check_fbcaefad7311_19 : Rule := ⟨"市、旗县区人民政府", .strengthen, "排水防涝设施建设"⟩
theorem rule_fbcaefad7311_19 (e : Evidence) :
    review check_fbcaefad7311_19 e = .missing ↔ gap check_fbcaefad7311_19 e :=
  gap_iff check_fbcaefad7311_19 e
example : tests check_fbcaefad7311_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第十一条（节选）　市和长城所在地旗县区人民政府文物主管部门应当组织开展长城研究工作，
组织开展活动
-/
def check_ba4ec63e8bdc_11 : Rule := ⟨"市和长城所在地旗县区人民政府文物主管部门", .organizeConduct, "长城研究工作"⟩
theorem rule_ba4ec63e8bdc_11 (e : Evidence) :
    review check_ba4ec63e8bdc_11 e = .missing ↔ gap check_ba4ec63e8bdc_11 e :=
  gap_iff check_ba4ec63e8bdc_11 e
example : tests check_ba4ec63e8bdc_11 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第十三条（节选）　长城所在地旗县区人民政府应当加强长城周边自然环境的保护，
加强工作
-/
def check_ba4ec63e8bdc_13 : Rule := ⟨"长城所在地旗县区人民政府", .strengthen, "长城周边自然环境的保护"⟩
theorem rule_ba4ec63e8bdc_13 (e : Evidence) :
    review check_ba4ec63e8bdc_13 e = .missing ↔ gap check_ba4ec63e8bdc_13 e :=
  gap_iff check_ba4ec63e8bdc_13 e
example : tests check_ba4ec63e8bdc_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
