import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第四条（节选）　市、县（市、区）人民政府（含黄石经济技术开发区管委会、黄石新港（物流）工业园区管委会，下同）是发展公共交通的责任主体，应当将公共交通发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_80299e21f8eb_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府（含黄石经济技术开发区管委会、黄石新港（物流）工业园区管委会，下同）是发展公共交通的责任主体，", "公共交通发展"⟩
theorem rule_80299e21f8eb_4 (e : Evidence) :
    review check_80299e21f8eb_4 e = .missing ↔ gap check_80299e21f8eb_4 e :=
  gap_iff check_80299e21f8eb_4 e
example : tests check_80299e21f8eb_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第二十八条（节选）　犬只收容留检场所应当建立犬只领养制度，
建立或设立事项
-/
def check_10b47653f684_28 : Rule := ⟨.establish, "犬只收容留检场所", "犬只领养制度"⟩
theorem rule_10b47653f684_28 (e : Evidence) :
    review check_10b47653f684_28 e = .missing ↔ gap check_10b47653f684_28 e :=
  gap_iff check_10b47653f684_28 e
example : tests check_10b47653f684_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第四条（节选）　市、县（市、区）人民政府应当将商业网点规划、建设和管理工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_0b16ab7dc0c1_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市、区）人民政府", "商业网点规划、建设和管理工作"⟩
theorem rule_0b16ab7dc0c1_4 (e : Evidence) :
    review check_0b16ab7dc0c1_4 e = .missing ↔ gap check_0b16ab7dc0c1_4 e :=
  gap_iff check_0b16ab7dc0c1_4 e
example : tests check_0b16ab7dc0c1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第四十三条（节选）　城市管理部门应当建立市容和环境卫生管理信用制度，
建立或设立事项
-/
def check_87aa5a181f3a_43 : Rule := ⟨.establish, "城市管理部门", "市容和环境卫生管理信用制度"⟩
theorem rule_87aa5a181f3a_43 (e : Evidence) :
    review check_87aa5a181f3a_43 e = .missing ↔ gap check_87aa5a181f3a_43 e :=
  gap_iff check_87aa5a181f3a_43 e
example : tests check_87aa5a181f3a_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第三十七条（节选）　市、县（市）房地产行政主管部门应当建立房屋安全管理信用档案，
建立或设立事项
-/
def check_706422380809_37 : Rule := ⟨.establish, "市、县（市）房地产行政主管部门", "房屋安全管理信用档案"⟩
theorem rule_706422380809_37 (e : Evidence) :
    review check_706422380809_37 e = .missing ↔ gap check_706422380809_37 e :=
  gap_iff check_706422380809_37 e
example : tests check_706422380809_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第五条（节选）　市、县（市、区）人民政府（含黄石经济技术开发区管委会、新港（物流）工业园区管委会，下同）应当将文明行为促进工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_c5c7a528b6c9_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市、区）人民政府（含黄石经济技术开发区管委会、新港（物流）工业园区管委会，下同）", "文明行为促进工作"⟩
theorem rule_c5c7a528b6c9_5 (e : Evidence) :
    review check_c5c7a528b6c9_5 e = .missing ↔ gap check_c5c7a528b6c9_5 e :=
  gap_iff check_c5c7a528b6c9_5 e
example : tests check_c5c7a528b6c9_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第三十五条（节选）　国家机关、企业事业单位、人民团体以及其他组织应当将文明行为规范纳入本单位职业要求和入职培训、岗位培训内容。
纳入或列入事项
-/
def check_c5c7a528b6c9_35 : Rule := ⟨.includeIn "本单位职业要求和入职培训、岗位培训内容", "国家机关、企业事业单位、人民团体以及其他组织", "文明行为规范"⟩
theorem rule_c5c7a528b6c9_35 (e : Evidence) :
    review check_c5c7a528b6c9_35 e = .missing ↔ gap check_c5c7a528b6c9_35 e :=
  gap_iff check_c5c7a528b6c9_35 e
example : tests check_c5c7a528b6c9_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第四条（节选）　市、县（市、区）人民政府（含黄石经济技术开发区管委会、新港（物流）工业园区管委会，下同）应当建立既有住宅加装电梯工作统筹推进机制，
建立或设立事项
-/
def check_5f2d3d3fe0f5_4 : Rule := ⟨.establish, "市、县（市、区）人民政府（含黄石经济技术开发区管委会、新港（物流）工业园区管委会，下同）", "既有住宅加装电梯工作统筹推进机制"⟩
theorem rule_5f2d3d3fe0f5_4 (e : Evidence) :
    review check_5f2d3d3fe0f5_4 e = .missing ↔ gap check_5f2d3d3fe0f5_4 e :=
  gap_iff check_5f2d3d3fe0f5_4 e
example : tests check_5f2d3d3fe0f5_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第十七条（节选）　市住房和城乡建设部门应当建立工作协同信息系统，
建立或设立事项
-/
def check_5f2d3d3fe0f5_17 : Rule := ⟨.establish, "市住房和城乡建设部门", "工作协同信息系统"⟩
theorem rule_5f2d3d3fe0f5_17 (e : Evidence) :
    review check_5f2d3d3fe0f5_17 e = .missing ↔ gap check_5f2d3d3fe0f5_17 e :=
  gap_iff check_5f2d3d3fe0f5_17 e
example : tests check_5f2d3d3fe0f5_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第二十四条（节选）　既有住宅加装电梯应当建立基层党组织领导下居民委员会、基层调解组织、物业服务企业等多方参与的治理模式，
建立或设立事项
-/
def check_5f2d3d3fe0f5_24 : Rule := ⟨.establish, "既有住宅加装电梯", "基层党组织领导下居民委员会、基层调解组织、物业服务企业等多方参与的治理模式"⟩
theorem rule_5f2d3d3fe0f5_24 (e : Evidence) :
    review check_5f2d3d3fe0f5_24 e = .missing ↔ gap check_5f2d3d3fe0f5_24 e :=
  gap_iff check_5f2d3d3fe0f5_24 e
example : tests check_5f2d3d3fe0f5_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第六条（节选）　教育行政部门、学校应当将电动自行车安全教育纳入法治教育内容。
纳入或列入事项
-/
def check_0f57e5f208ac_6 : Rule := ⟨.includeIn "法治教育内容", "教育行政部门、学校", "电动自行车安全教育"⟩
theorem rule_0f57e5f208ac_6 (e : Evidence) :
    review check_0f57e5f208ac_6 e = .missing ↔ gap check_0f57e5f208ac_6 e :=
  gap_iff check_0f57e5f208ac_6 e
example : tests check_0f57e5f208ac_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当将饮用水水源地保护纳入生态文明建设目标评价考核体系。
纳入或列入事项
-/
def check_915e26d67ffc_29 : Rule := ⟨.includeIn "生态文明建设目标评价考核体系", "市、县（市、区）人民政府", "饮用水水源地保护"⟩
theorem rule_915e26d67ffc_29 (e : Evidence) :
    review check_915e26d67ffc_29 e = .missing ↔ gap check_915e26d67ffc_29 e :=
  gap_iff check_915e26d67ffc_29 e
example : tests check_915e26d67ffc_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第三十条（节选）　市、县（市、区）人民政府应当制定饮用水水源地生态保护补偿办法，
制定文件
-/
def check_915e26d67ffc_30 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "饮用水水源地生态保护补偿办法"⟩
theorem rule_915e26d67ffc_30 (e : Evidence) :
    review check_915e26d67ffc_30 e = .missing ↔ gap check_915e26d67ffc_30 e :=
  gap_iff check_915e26d67ffc_30 e
example : tests check_915e26d67ffc_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
