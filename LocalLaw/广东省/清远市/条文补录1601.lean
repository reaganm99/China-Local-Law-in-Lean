import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第六条（节选）　市人民政府应当建立清远市传统村落名录，
建立或设立事项
-/
def check_67f62a34b363_6 : Rule := ⟨.establish, "市人民政府", "清远市传统村落名录"⟩
theorem rule_67f62a34b363_6 (e : Evidence) :
    review check_67f62a34b363_6 e = .missing ↔ gap check_67f62a34b363_6 e :=
  gap_iff check_67f62a34b363_6 e
example : tests check_67f62a34b363_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第十二条（节选）　市、县级城乡基层网格化服务管理工作主管部门应当将住宅小区物业管理纳入城乡基层网格化服务管理工作体系，
纳入或列入事项
-/
def check_5f4a28452e50_12 : Rule := ⟨.includeIn "城乡基层网格化服务管理工作体系", "市、县级城乡基层网格化服务管理工作主管部门", "住宅小区物业管理"⟩
theorem rule_5f4a28452e50_12 (e : Evidence) :
    review check_5f4a28452e50_12 e = .missing ↔ gap check_5f4a28452e50_12 e :=
  gap_iff check_5f4a28452e50_12 e
example : tests check_5f4a28452e50_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第二十二条（节选）　县（市、区）城乡基层网格化服务管理工作主管部门（机构）应当制定网格服务管理事项闭环管理工作规定，
制定文件
-/
def check_8b3dcc4daedd_22 : Rule := ⟨.formulate, "县（市、区）城乡基层网格化服务管理工作主管部门（机构）", "网格服务管理事项闭环管理工作规定"⟩
theorem rule_8b3dcc4daedd_22 (e : Evidence) :
    review check_8b3dcc4daedd_22 e = .missing ↔ gap check_8b3dcc4daedd_22 e :=
  gap_iff check_8b3dcc4daedd_22 e
example : tests check_8b3dcc4daedd_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第三十四条（节选）　市、县（市、区）应当建立健全网格员、信息员管理制度。
建立与健全事项
-/
def check_8b3dcc4daedd_34 : Rule := ⟨.both, "市、县（市、区）", "网格员、信息员管理制度"⟩
theorem rule_8b3dcc4daedd_34 (e : Evidence) :
    review check_8b3dcc4daedd_34 e = .missing ↔ gap check_8b3dcc4daedd_34 e :=
  gap_iff check_8b3dcc4daedd_34 e
example : tests check_8b3dcc4daedd_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当建立网格化服务管理激励机制，
建立或设立事项
-/
def check_8b3dcc4daedd_35 : Rule := ⟨.establish, "市、县（市、区）人民政府", "网格化服务管理激励机制"⟩
theorem rule_8b3dcc4daedd_35 (e : Evidence) :
    review check_8b3dcc4daedd_35 e = .missing ↔ gap check_8b3dcc4daedd_35 e :=
  gap_iff check_8b3dcc4daedd_35 e
example : tests check_8b3dcc4daedd_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第三十八条（节选）　市应当制定网格化服务管理考核办法，
制定文件
-/
def check_8b3dcc4daedd_38 : Rule := ⟨.formulate, "市", "网格化服务管理考核办法"⟩
theorem rule_8b3dcc4daedd_38 (e : Evidence) :
    review check_8b3dcc4daedd_38 e = .missing ↔ gap check_8b3dcc4daedd_38 e :=
  gap_iff check_8b3dcc4daedd_38 e
example : tests check_8b3dcc4daedd_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文节选
第六条（节选）　市、县（市、区）人民政府建筑垃圾主管部门应当建立城乡建筑垃圾管理信息公开制度，
建立或设立事项
-/
def check_2fe13f818a82_6 : Rule := ⟨.establish, "市、县（市、区）人民政府建筑垃圾主管部门", "城乡建筑垃圾管理信息公开制度"⟩
theorem rule_2fe13f818a82_6 (e : Evidence) :
    review check_2fe13f818a82_6 e = .missing ↔ gap check_2fe13f818a82_6 e :=
  gap_iff check_2fe13f818a82_6 e
example : tests check_2fe13f818a82_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第八条（节选）　生活垃圾收集、运输和处理单位应当制定生活垃圾分类管理应急预案，
制定文件
-/
def check_6192db53dcf2_8 : Rule := ⟨.formulate, "生活垃圾收集、运输和处理单位", "生活垃圾分类管理应急预案"⟩
theorem rule_6192db53dcf2_8 (e : Evidence) :
    review check_6192db53dcf2_8 e = .missing ↔ gap check_6192db53dcf2_8 e :=
  gap_iff check_6192db53dcf2_8 e
example : tests check_6192db53dcf2_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第九条（节选）　市、县（市、区）人民政府城市生活垃圾管理主管部门应当建立生活垃圾分类管理信息公开制度，
建立或设立事项
-/
def check_6192db53dcf2_9 : Rule := ⟨.establish, "市、县（市、区）人民政府城市生活垃圾管理主管部门", "生活垃圾分类管理信息公开制度"⟩
theorem rule_6192db53dcf2_9 (e : Evidence) :
    review check_6192db53dcf2_9 e = .missing ↔ gap check_6192db53dcf2_9 e :=
  gap_iff check_6192db53dcf2_9 e
example : tests check_6192db53dcf2_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第二十六条（节选）　环境卫生、物业管理、旅游旅馆、餐饮烹饪、家政服务、再生资源、商业零售、物流等领域的相关行业协会应当制定行业自律规范，
制定文件
-/
def check_6192db53dcf2_26 : Rule := ⟨.formulate, "环境卫生、物业管理、旅游旅馆、餐饮烹饪、家政服务、再生资源、商业零售、物流等领域的相关行业协会", "行业自律规范"⟩
theorem rule_6192db53dcf2_26 (e : Evidence) :
    review check_6192db53dcf2_26 e = .missing ↔ gap check_6192db53dcf2_26 e :=
  gap_iff check_6192db53dcf2_26 e
example : tests check_6192db53dcf2_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第二十条（节选）　市、县（市、区）人民政府及有关部门应当建立新时代文明实践活动体系，
建立或设立事项
-/
def check_d5f9d5512713_20 : Rule := ⟨.establish, "市、县（市、区）人民政府及有关部门", "新时代文明实践活动体系"⟩
theorem rule_d5f9d5512713_20 (e : Evidence) :
    review check_d5f9d5512713_20 e = .missing ↔ gap check_d5f9d5512713_20 e :=
  gap_iff check_d5f9d5512713_20 e
example : tests check_d5f9d5512713_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当建立暴雨灾害联合复盘机制。
建立或设立事项
-/
def check_c983fd148268_28 : Rule := ⟨.establish, "市、县（市、区）人民政府", "暴雨灾害联合复盘机制"⟩
theorem rule_c983fd148268_28 (e : Evidence) :
    review check_c983fd148268_28 e = .missing ↔ gap check_c983fd148268_28 e :=
  gap_iff check_c983fd148268_28 e
example : tests check_c983fd148268_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第七条（节选）　市、县（市、区）人民政府应当将非物质文化遗产保护经费列入本级财政预算，
纳入或列入事项
-/
def check_c8746c05a9b6_7 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "非物质文化遗产保护经费"⟩
theorem rule_c8746c05a9b6_7 (e : Evidence) :
    review check_c8746c05a9b6_7 e = .missing ↔ gap check_c8746c05a9b6_7 e :=
  gap_iff check_c8746c05a9b6_7 e
example : tests check_c8746c05a9b6_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
