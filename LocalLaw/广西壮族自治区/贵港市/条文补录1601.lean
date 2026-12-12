import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第十九条（节选）　实行错时共享停车的，应当制定错时共享停车规则，
制定文件
-/
def check_7701f799edc0_19 : Rule := ⟨.formulate, "实行错时共享停车的，", "错时共享停车规则"⟩
theorem rule_7701f799edc0_19 (e : Evidence) :
    review check_7701f799edc0_19 e = .missing ↔ gap check_7701f799edc0_19 e :=
  gap_iff check_7701f799edc0_19 e
example : tests check_7701f799edc0_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第十六条（节选）　市、县（市、区）文化旅游行政主管部门应当建立古码头名录、文献等档案数据库，
建立或设立事项
-/
def check_1956de628438_16 : Rule := ⟨.establish, "市、县（市、区）文化旅游行政主管部门", "古码头名录、文献等档案数据库"⟩
theorem rule_1956de628438_16 (e : Evidence) :
    review check_1956de628438_16 e = .missing ↔ gap check_1956de628438_16 e :=
  gap_iff check_1956de628438_16 e
example : tests check_1956de628438_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第四条（节选）　市、县(市、区)人民政府应当将城市市容和环境卫生工作纳入国民经济和社会发展规划和计划，
纳入或列入事项
-/
def check_cb7414ef6d48_4 : Rule := ⟨.includeIn "国民经济和社会发展规划和计划", "市、县(市、区)人民政府", "城市市容和环境卫生工作"⟩
theorem rule_cb7414ef6d48_4 (e : Evidence) :
    review check_cb7414ef6d48_4 e = .missing ↔ gap check_cb7414ef6d48_4 e :=
  gap_iff check_cb7414ef6d48_4 e
example : tests check_cb7414ef6d48_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第八条（节选）　县级文物行政部门应当建立意见征集制度和举报制度，
建立或设立事项
-/
def check_39860db91a69_8 : Rule := ⟨.establish, "县级文物行政部门", "意见征集制度和举报制度"⟩
theorem rule_39860db91a69_8 (e : Evidence) :
    review check_39860db91a69_8 e = .missing ↔ gap check_39860db91a69_8 e :=
  gap_iff check_39860db91a69_8 e
example : tests check_39860db91a69_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第二十一条（节选）　市、县级人民政府应当把金田起义遗址纳入旅游发展规划。
纳入或列入事项
-/
def check_39860db91a69_21 : Rule := ⟨.includeIn "旅游发展规划", "市、县级人民政府", "金田起义遗址"⟩
theorem rule_39860db91a69_21 (e : Evidence) :
    review check_39860db91a69_21 e = .missing ↔ gap check_39860db91a69_21 e :=
  gap_iff check_39860db91a69_21 e
example : tests check_39860db91a69_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第二十八条（节选）　城市市容和环境卫生行政主管部门、市场监督管理、公安、交通运输、自然资源、住房和城乡建设、文化旅游、生态环境、水利、应急管理等行政主管部门应当建立户外广告和招牌设置领域信用分类监管制度，
建立或设立事项
-/
def check_25818a237a10_28 : Rule := ⟨.establish, "城市市容和环境卫生行政主管部门、市场监督管理、公安、交通运输、自然资源、住房和城乡建设、文化旅游、生态环境、水利、应急管理等行政主管部门", "户外广告和招牌设置领域信用分类监管制度"⟩
theorem rule_25818a237a10_28 (e : Evidence) :
    review check_25818a237a10_28 e = .missing ↔ gap check_25818a237a10_28 e :=
  gap_iff check_25818a237a10_28 e
example : tests check_25818a237a10_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第十条（节选）　市、县（市、区）人民政府应当制定扬尘污染防治方案，
制定文件
-/
def check_796a87682c36_10 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "扬尘污染防治方案"⟩
theorem rule_796a87682c36_10 (e : Evidence) :
    review check_796a87682c36_10 e = .missing ↔ gap check_796a87682c36_10 e :=
  gap_iff check_796a87682c36_10 e
example : tests check_796a87682c36_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第十三条（节选）　生态环境主管部门应当建立畜禽养殖专业户污染防治台账，
建立或设立事项
-/
def check_f912e94e4d4f_13 : Rule := ⟨.establish, "生态环境主管部门", "畜禽养殖专业户污染防治台账"⟩
theorem rule_f912e94e4d4f_13 (e : Evidence) :
    review check_f912e94e4d4f_13 e = .missing ↔ gap check_f912e94e4d4f_13 e :=
  gap_iff check_f912e94e4d4f_13 e
example : tests check_f912e94e4d4f_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第十七条（节选）　起草人应当制定起草工作方案，
制定文件
-/
def check_220289818c48_17 : Rule := ⟨.formulate, "起草人", "起草工作方案"⟩
theorem rule_220289818c48_17 (e : Evidence) :
    review check_220289818c48_17 e = .missing ↔ gap check_220289818c48_17 e :=
  gap_iff check_220289818c48_17 e
example : tests check_220289818c48_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
