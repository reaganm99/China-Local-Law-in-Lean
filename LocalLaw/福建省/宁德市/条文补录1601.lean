import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第二十七条（节选）　市、有关县（市、区）人民政府应当建立海陆联动、部门协作的三都澳海域环境保护协调机制，
建立或设立事项
-/
def check_a22f20a4fa58_27 : Rule := ⟨.establish, "市、有关县（市、区）人民政府", "海陆联动、部门协作的三都澳海域环境保护协调机制"⟩
theorem rule_a22f20a4fa58_27 (e : Evidence) :
    review check_a22f20a4fa58_27 e = .missing ↔ gap check_a22f20a4fa58_27 e :=
  gap_iff check_a22f20a4fa58_27 e
example : tests check_a22f20a4fa58_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第三条（节选）　市、县（市、区）人民政府应当将噪声污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b1ed619d3fc4_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "噪声污染防治工作"⟩
theorem rule_b1ed619d3fc4_3 (e : Evidence) :
    review check_b1ed619d3fc4_3 e = .missing ↔ gap check_b1ed619d3fc4_3 e :=
  gap_iff check_b1ed619d3fc4_3 e
example : tests check_b1ed619d3fc4_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第三十六条（节选）　集贸市场的开办者、经营管理者应当建立健全环境卫生制度，
建立与健全事项
-/
def check_1afae8ff2aa6_36 : Rule := ⟨.both, "集贸市场的开办者、经营管理者", "环境卫生制度"⟩
theorem rule_1afae8ff2aa6_36 (e : Evidence) :
    review check_1afae8ff2aa6_36 e = .missing ↔ gap check_1afae8ff2aa6_36 e :=
  gap_iff check_1afae8ff2aa6_36 e
example : tests check_1afae8ff2aa6_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第四条（节选）　市、县（区）人民政府应当将幼儿园布局专项规划纳入国民经济和社会发展规划、土地利用总体规划和城乡规划，
纳入或列入事项
-/
def check_aa29410bbfca_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、土地利用总体规划和城乡规划", "市、县（区）人民政府", "幼儿园布局专项规划"⟩
theorem rule_aa29410bbfca_4 (e : Evidence) :
    review check_aa29410bbfca_4 e = .missing ↔ gap check_aa29410bbfca_4 e :=
  gap_iff check_aa29410bbfca_4 e
example : tests check_aa29410bbfca_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第六条（节选）　教育行政部门、学校应当将电动自行车道路交通安全和消防安全教育纳入法治宣传教育的内容。
纳入或列入事项
-/
def check_1663955cf742_6 : Rule := ⟨.includeIn "法治宣传教育的内容", "教育行政部门、学校", "电动自行车道路交通安全和消防安全教育"⟩
theorem rule_1663955cf742_6 (e : Evidence) :
    review check_1663955cf742_6 e = .missing ↔ gap check_1663955cf742_6 e :=
  gap_iff check_1663955cf742_6 e
example : tests check_1663955cf742_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第十三条（节选）　本市实行电动自行车实名登记上牌制度，市、县（市、区）人民政府公安机关交通管理部门应当建立电动自行车登记管理信息平台，
建立或设立事项
-/
def check_1663955cf742_13 : Rule := ⟨.establish, "本市实行电动自行车实名登记上牌制度，市、县（市、区）人民政府公安机关交通管理部门", "电动自行车登记管理信息平台"⟩
theorem rule_1663955cf742_13 (e : Evidence) :
    review check_1663955cf742_13 e = .missing ↔ gap check_1663955cf742_13 e :=
  gap_iff check_1663955cf742_13 e
example : tests check_1663955cf742_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第二十五条（节选）　市、县（市、区）平安建设主管机构应当将矛盾纠纷化解工作纳入平安建设指标体系、法治建设重点任务清单，
纳入或列入事项
-/
def check_cc412dd96e5b_25 : Rule := ⟨.includeIn "平安建设指标体系、法治建设重点任务清单", "市、县（市、区）平安建设主管机构", "矛盾纠纷化解工作"⟩
theorem rule_cc412dd96e5b_25 (e : Evidence) :
    review check_cc412dd96e5b_25 e = .missing ↔ gap check_cc412dd96e5b_25 e :=
  gap_iff check_cc412dd96e5b_25 e
example : tests check_cc412dd96e5b_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第五条（节选）　市、县（市、区）人民政府应当将红色文化遗存保护事业纳入本级国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_1ba834c66766_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划、国土空间规划", "市、县（市、区）人民政府", "红色文化遗存保护事业"⟩
theorem rule_1ba834c66766_5 (e : Evidence) :
    review check_1ba834c66766_5 e = .missing ↔ gap check_1ba834c66766_5 e :=
  gap_iff check_1ba834c66766_5 e
example : tests check_1ba834c66766_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第四条（节选）　市、相关县（区）人民政府应当将流域保护工作纳入同级国民经济和社会发展规划，
纳入或列入事项
-/
def check_7d4f54d272e5_4 : Rule := ⟨.includeIn "同级国民经济和社会发展规划", "市、相关县（区）人民政府", "流域保护工作"⟩
theorem rule_7d4f54d272e5_4 (e : Evidence) :
    review check_7d4f54d272e5_4 e = .missing ↔ gap check_7d4f54d272e5_4 e :=
  gap_iff check_7d4f54d272e5_4 e
example : tests check_7d4f54d272e5_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
