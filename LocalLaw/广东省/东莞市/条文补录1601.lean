import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第二十条（节选）　市场监督管理部门应当完善网上查询市场主体登记管理档案等便民制度。
健全或完善事项
-/
def check_1b25e04c884f_20 : Rule := ⟨.improve, "市场监督管理部门", "网上查询市场主体登记管理档案等便民制度"⟩
theorem rule_1b25e04c884f_20 (e : Evidence) :
    review check_1b25e04c884f_20 e = .missing ↔ gap check_1b25e04c884f_20 e :=
  gap_iff check_1b25e04c884f_20 e
example : tests check_1b25e04c884f_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文节选
第四条（节选）　市人民政府和镇人民政府（街道办事处）应当建立出租屋治安与消防安全管理联席会议工作机制，
建立或设立事项
-/
def check_571dfc43995f_4 : Rule := ⟨.establish, "市人民政府和镇人民政府（街道办事处）", "出租屋治安与消防安全管理联席会议工作机制"⟩
theorem rule_571dfc43995f_4 (e : Evidence) :
    review check_571dfc43995f_4 e = .missing ↔ gap check_571dfc43995f_4 e :=
  gap_iff check_571dfc43995f_4 e
example : tests check_571dfc43995f_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第十条（节选）　市人民政府、镇人民政府应当建立城中村改造利害关系人参与机制，
建立或设立事项
-/
def check_6f9e7ad19338_10 : Rule := ⟨.establish, "市人民政府、镇人民政府", "城中村改造利害关系人参与机制"⟩
theorem rule_6f9e7ad19338_10 (e : Evidence) :
    review check_6f9e7ad19338_10 e = .missing ↔ gap check_6f9e7ad19338_10 e :=
  gap_iff check_6f9e7ad19338_10 e
example : tests check_6f9e7ad19338_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第三十一条（节选）　整治提升类城中村改造应当建立政府与不动产权利人、社会力量等改造资金共担机制。
建立或设立事项
-/
def check_6f9e7ad19338_31 : Rule := ⟨.establish, "整治提升类城中村改造", "政府与不动产权利人、社会力量等改造资金共担机制"⟩
theorem rule_6f9e7ad19338_31 (e : Evidence) :
    review check_6f9e7ad19338_31 e = .missing ↔ gap check_6f9e7ad19338_31 e :=
  gap_iff check_6f9e7ad19338_31 e
example : tests check_6f9e7ad19338_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第六条（节选）　市、镇人民政府（街道办事处）应当将城市管理综合执法工作所需经费纳入同级财政预算。
纳入或列入事项
-/
def check_ddb2befdfc25_6 : Rule := ⟨.includeIn "同级财政预算", "市、镇人民政府（街道办事处）", "城市管理综合执法工作所需经费"⟩
theorem rule_ddb2befdfc25_6 (e : Evidence) :
    review check_ddb2befdfc25_6 e = .missing ↔ gap check_ddb2befdfc25_6 e :=
  gap_iff check_ddb2befdfc25_6 e
example : tests check_ddb2befdfc25_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第三十条（节选）　国家机关、政务服务单位和公共服务机构应当制定文明服务规范，
制定文件
-/
def check_c6ed0a405891_30 : Rule := ⟨.formulate, "国家机关、政务服务单位和公共服务机构", "文明服务规范"⟩
theorem rule_c6ed0a405891_30 (e : Evidence) :
    review check_c6ed0a405891_30 e = .missing ↔ gap check_c6ed0a405891_30 e :=
  gap_iff check_c6ed0a405891_30 e
example : tests check_c6ed0a405891_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
原文节选
第九条（节选）　在建工地、地铁、车站、港口、码头、医院、石油化工等易受气象灾害影响的单位和场所，应当制定气象灾害应急预案，
制定文件
-/
def check_5b537ffb3585_9 : Rule := ⟨.formulate, "在建工地、地铁、车站、港口、码头、医院、石油化工等易受气象灾害影响的单位和场所，", "气象灾害应急预案"⟩
theorem rule_5b537ffb3585_9 (e : Evidence) :
    review check_5b537ffb3585_9 e = .missing ↔ gap check_5b537ffb3585_9 e :=
  gap_iff check_5b537ffb3585_9 e
example : tests check_5b537ffb3585_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第五条（节选）　市人力资源社会保障主管部门应当将生态文明建设理念和知识纳入本市干部培训内容。
纳入或列入事项
-/
def check_01c1ef5b7e52_5 : Rule := ⟨.includeIn "本市干部培训内容", "市人力资源社会保障主管部门", "生态文明建设理念和知识"⟩
theorem rule_01c1ef5b7e52_5 (e : Evidence) :
    review check_01c1ef5b7e52_5 e = .missing ↔ gap check_01c1ef5b7e52_5 e :=
  gap_iff check_01c1ef5b7e52_5 e
example : tests check_01c1ef5b7e52_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第四十三条（节选）　市人民政府、镇人民政府（街道办事处、园区管理委员会）应当将生态文明建设所需经费纳入同级财政预算。
纳入或列入事项
-/
def check_01c1ef5b7e52_43 : Rule := ⟨.includeIn "同级财政预算", "市人民政府、镇人民政府（街道办事处、园区管理委员会）", "生态文明建设所需经费"⟩
theorem rule_01c1ef5b7e52_43 (e : Evidence) :
    review check_01c1ef5b7e52_43 e = .missing ↔ gap check_01c1ef5b7e52_43 e :=
  gap_iff check_01c1ef5b7e52_43 e
example : tests check_01c1ef5b7e52_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第三十二条（节选）　相关行业组织应当制定物流、快递、外卖等配送行业交通安全和消防安全自律公约，
制定文件
-/
def check_005da758baf8_32 : Rule := ⟨.formulate, "相关行业组织", "物流、快递、外卖等配送行业交通安全和消防安全自律公约"⟩
theorem rule_005da758baf8_32 (e : Evidence) :
    review check_005da758baf8_32 e = .missing ↔ gap check_005da758baf8_32 e :=
  gap_iff check_005da758baf8_32 e
example : tests check_005da758baf8_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第十八条（节选）　市文化主管部门、镇人民政府（街道办事处）应当建立本级非物质文化遗产代表性项目代表性传承人档案，
建立或设立事项
-/
def check_3dc571c50201_18 : Rule := ⟨.establish, "市文化主管部门、镇人民政府（街道办事处）", "本级非物质文化遗产代表性项目代表性传承人档案"⟩
theorem rule_3dc571c50201_18 (e : Evidence) :
    review check_3dc571c50201_18 e = .missing ↔ gap check_3dc571c50201_18 e :=
  gap_iff check_3dc571c50201_18 e
example : tests check_3dc571c50201_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第四条（节选）　市人民政府、饮用水源所在地镇人民政府（街道办事处）应当将饮用水源水质保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9e981f3d65a4_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府、饮用水源所在地镇人民政府（街道办事处）", "饮用水源水质保护"⟩
theorem rule_9e981f3d65a4_4 (e : Evidence) :
    review check_9e981f3d65a4_4 e = .missing ↔ gap check_9e981f3d65a4_4 e :=
  gap_iff check_9e981f3d65a4_4 e
example : tests check_9e981f3d65a4_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
