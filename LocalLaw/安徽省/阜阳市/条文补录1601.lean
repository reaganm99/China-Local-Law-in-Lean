import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当建立投资项目落地保障制度，
建立或设立事项
-/
def check_3c6a2eefc720_24 : Rule := ⟨.establish, "市、县（市、区）人民政府", "投资项目落地保障制度"⟩
theorem rule_3c6a2eefc720_24 (e : Evidence) :
    review check_3c6a2eefc720_24 e = .missing ↔ gap check_3c6a2eefc720_24 e :=
  gap_iff check_3c6a2eefc720_24 e
example : tests check_3c6a2eefc720_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第二十八条（节选）　政务服务中心应当健全一次性告知、首问负责、限时办结等服务制度，
健全或完善事项
-/
def check_3c6a2eefc720_28 : Rule := ⟨.improve, "政务服务中心", "一次性告知、首问负责、限时办结等服务制度"⟩
theorem rule_3c6a2eefc720_28 (e : Evidence) :
    review check_3c6a2eefc720_28 e = .missing ↔ gap check_3c6a2eefc720_28 e :=
  gap_iff check_3c6a2eefc720_28 e
example : tests check_3c6a2eefc720_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第三十一条（节选）　市、县（市、区）人民政府和街道办事处、乡镇人民政府应当将业主委员会、物业服务企业纳入突发公共事件应急处置工作体系，
纳入或列入事项
-/
def check_abd2098a1b60_31 : Rule := ⟨.includeIn "突发公共事件应急处置工作体系", "市、县（市、区）人民政府和街道办事处、乡镇人民政府", "业主委员会、物业服务企业"⟩
theorem rule_abd2098a1b60_31 (e : Evidence) :
    review check_abd2098a1b60_31 e = .missing ↔ gap check_abd2098a1b60_31 e :=
  gap_iff check_abd2098a1b60_31 e
example : tests check_abd2098a1b60_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第四条（节选）　市、县（市、区）人民政府应当将地下水保护、开发、节约、利用的主要指标纳入经济社会发展综合评价体系，
纳入或列入事项
-/
def check_399ec06182be_4 : Rule := ⟨.includeIn "经济社会发展综合评价体系", "市、县（市、区）人民政府", "地下水保护、开发、节约、利用的主要指标"⟩
theorem rule_399ec06182be_4 (e : Evidence) :
    review check_399ec06182be_4 e = .missing ↔ gap check_399ec06182be_4 e :=
  gap_iff check_399ec06182be_4 e
example : tests check_399ec06182be_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第十九条（节选）　新建、改建、扩建建设项目，应当制定节约用水措施方案，
制定文件
-/
def check_399ec06182be_19 : Rule := ⟨.formulate, "新建、改建、扩建建设项目，", "节约用水措施方案"⟩
theorem rule_399ec06182be_19 (e : Evidence) :
    review check_399ec06182be_19 e = .missing ↔ gap check_399ec06182be_19 e :=
  gap_iff check_399ec06182be_19 e
example : tests check_399ec06182be_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第二十一条（节选）　农业等部门应当制定农业面源污染综合防治方案，
制定文件
-/
def check_399ec06182be_21 : Rule := ⟨.formulate, "农业等部门", "农业面源污染综合防治方案"⟩
theorem rule_399ec06182be_21 (e : Evidence) :
    review check_399ec06182be_21 e = .missing ↔ gap check_399ec06182be_21 e :=
  gap_iff check_399ec06182be_21 e
example : tests check_399ec06182be_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第七条（节选）　城管执法部门应当编制城市市容和环境卫生设施、城市照明设施和户外广告设施等专项规划，
编制文件
-/
def check_9747cfaed074_7 : Rule := ⟨.compile, "城管执法部门", "城市市容和环境卫生设施、城市照明设施和户外广告设施等专项规划"⟩
theorem rule_9747cfaed074_7 (e : Evidence) :
    review check_9747cfaed074_7 e = .missing ↔ gap check_9747cfaed074_7 e :=
  gap_iff check_9747cfaed074_7 e
example : tests check_9747cfaed074_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第四条（节选）　市、县（市、区）人民政府应当将公共排水与污水处理设施的建设、运行和维护等资金纳入本级财政预算。
纳入或列入事项
-/
def check_7cad9ed62e72_4 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "公共排水与污水处理设施的建设、运行和维护等资金"⟩
theorem rule_7cad9ed62e72_4 (e : Evidence) :
    review check_7cad9ed62e72_4 e = .missing ↔ gap check_7cad9ed62e72_4 e :=
  gap_iff check_7cad9ed62e72_4 e
example : tests check_7cad9ed62e72_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第六条（节选）　市、县（市、区）人民政府和有关部门应当建立违法排水行为举报奖励和举报人保护制度。
建立或设立事项
-/
def check_7cad9ed62e72_6 : Rule := ⟨.establish, "市、县（市、区）人民政府和有关部门", "违法排水行为举报奖励和举报人保护制度"⟩
theorem rule_7cad9ed62e72_6 (e : Evidence) :
    review check_7cad9ed62e72_6 e = .missing ↔ gap check_7cad9ed62e72_6 e :=
  gap_iff check_7cad9ed62e72_6 e
example : tests check_7cad9ed62e72_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第四条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a05c95beddff_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_a05c95beddff_4 (e : Evidence) :
    review check_a05c95beddff_4 e = .missing ↔ gap check_a05c95beddff_4 e :=
  gap_iff check_a05c95beddff_4 e
example : tests check_a05c95beddff_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第二十四条（节选）　市、县(市、区)人民政府及其相关部门应当建立健全综合整治工作机制和查处协调联动机制，
建立与健全事项
-/
def check_a05c95beddff_24 : Rule := ⟨.both, "市、县(市、区)人民政府及其相关部门", "综合整治工作机制和查处协调联动机制"⟩
theorem rule_a05c95beddff_24 (e : Evidence) :
    review check_a05c95beddff_24 e = .missing ↔ gap check_a05c95beddff_24 e :=
  gap_iff check_a05c95beddff_24 e
example : tests check_a05c95beddff_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第三十三条（节选）　教育行政部门和学校应当将文明行为培养纳入教育教学内容，
纳入或列入事项
-/
def check_a05c95beddff_33 : Rule := ⟨.includeIn "教育教学内容", "教育行政部门和学校", "文明行为培养"⟩
theorem rule_a05c95beddff_33 (e : Evidence) :
    review check_a05c95beddff_33 e = .missing ↔ gap check_a05c95beddff_33 e :=
  gap_iff check_a05c95beddff_33 e
example : tests check_a05c95beddff_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第四条（节选）　市和县（市、区）人民政府应当将生活垃圾管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3e9bab3be2d2_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和县（市、区）人民政府", "生活垃圾管理"⟩
theorem rule_3e9bab3be2d2_4 (e : Evidence) :
    review check_3e9bab3be2d2_4 e = .missing ↔ gap check_3e9bab3be2d2_4 e :=
  gap_iff check_3e9bab3be2d2_4 e
example : tests check_3e9bab3be2d2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第五条（节选）　市和县（市、区）人民政府，阜阳经济技术开发区、阜合现代产业园区管理委员会应当建立生活垃圾分类体系和管理制度，
建立或设立事项
-/
def check_3e9bab3be2d2_5 : Rule := ⟨.establish, "市和县（市、区）人民政府，阜阳经济技术开发区、阜合现代产业园区管理委员会", "生活垃圾分类体系和管理制度"⟩
theorem rule_3e9bab3be2d2_5 (e : Evidence) :
    review check_3e9bab3be2d2_5 e = .missing ↔ gap check_3e9bab3be2d2_5 e :=
  gap_iff check_3e9bab3be2d2_5 e
example : tests check_3e9bab3be2d2_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立非物质文化遗产保护协调机制，
建立或设立事项
-/
def check_32ac79206290_4 : Rule := ⟨.establish, "市、县（市、区）人民政府", "非物质文化遗产保护协调机制"⟩
theorem rule_32ac79206290_4 (e : Evidence) :
    review check_32ac79206290_4 e = .missing ↔ gap check_32ac79206290_4 e :=
  gap_iff check_32ac79206290_4 e
example : tests check_32ac79206290_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第四条（节选）　市、县（市、区）人民政府应当将饮用水水源保护纳入国民经济和社会发展规划、国土空间规划、生态环境保护规划、水资源综合规划，
纳入或列入事项
-/
def check_52420e97313a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划、生态环境保护规划、水资源综合规划", "市、县（市、区）人民政府", "饮用水水源保护"⟩
theorem rule_52420e97313a_4 (e : Evidence) :
    review check_52420e97313a_4 e = .missing ↔ gap check_52420e97313a_4 e :=
  gap_iff check_52420e97313a_4 e
example : tests check_52420e97313a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立健全饮用水水源生态保护补偿机制，
建立与健全事项
-/
def check_52420e97313a_5 : Rule := ⟨.both, "市、县（市、区）人民政府", "饮用水水源生态保护补偿机制"⟩
theorem rule_52420e97313a_5 (e : Evidence) :
    review check_52420e97313a_5 e = .missing ↔ gap check_52420e97313a_5 e :=
  gap_iff check_52420e97313a_5 e
example : tests check_52420e97313a_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
