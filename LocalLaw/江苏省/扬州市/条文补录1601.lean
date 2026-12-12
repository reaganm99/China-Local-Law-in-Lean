import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第七条（节选）　市人民政府应当制定扬州古城保护专项资金管理使用办法。
制定文件
-/
def check_234192e19514_7 : Rule := ⟨.formulate, "市人民政府", "扬州古城保护专项资金管理使用办法"⟩
theorem rule_234192e19514_7 (e : Evidence) :
    review check_234192e19514_7 e = .missing ↔ gap check_234192e19514_7 e :=
  gap_iff check_234192e19514_7 e
example : tests check_234192e19514_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第十六条（节选）　市、县（市、区）人民政府应当制定科技人才发展规划，
制定文件
-/
def check_a3dfeb309317_16 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "科技人才发展规划"⟩
theorem rule_a3dfeb309317_16 (e : Evidence) :
    review check_a3dfeb309317_16 e = .missing ↔ gap check_a3dfeb309317_16 e :=
  gap_iff check_a3dfeb309317_16 e
example : tests check_a3dfeb309317_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当健全跨行政区划统筹协调和联动推进机制，
健全或完善事项
-/
def check_a3dfeb309317_21 : Rule := ⟨.improve, "市、县（市、区）人民政府", "跨行政区划统筹协调和联动推进机制"⟩
theorem rule_a3dfeb309317_21 (e : Evidence) :
    review check_a3dfeb309317_21 e = .missing ↔ gap check_a3dfeb309317_21 e :=
  gap_iff check_a3dfeb309317_21 e
example : tests check_a3dfeb309317_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当建立稳定支持与竞争性经费相结合的财政科技投入机制，
建立或设立事项
-/
def check_a3dfeb309317_27 : Rule := ⟨.establish, "市、县（市、区）人民政府", "稳定支持与竞争性经费相结合的财政科技投入机制"⟩
theorem rule_a3dfeb309317_27 (e : Evidence) :
    review check_a3dfeb309317_27 e = .missing ↔ gap check_a3dfeb309317_27 e :=
  gap_iff check_a3dfeb309317_27 e
example : tests check_a3dfeb309317_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第四条（节选）　市、县（市、区）人民政府应当将产教融合工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ff80da77009e_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "产教融合工作"⟩
theorem rule_ff80da77009e_4 (e : Evidence) :
    review check_ff80da77009e_4 e = .missing ↔ gap check_ff80da77009e_4 e :=
  gap_iff check_ff80da77009e_4 e
example : tests check_ff80da77009e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当健全市、县（市、区）、乡镇（街道）、村（社区）四级政务服务体系。
健全或完善事项
-/
def check_e58a39aaac9d_28 : Rule := ⟨.improve, "市、县（市、区）人民政府", "市、县（市、区）、乡镇（街道）、村（社区）四级政务服务体系"⟩
theorem rule_e58a39aaac9d_28 (e : Evidence) :
    review check_e58a39aaac9d_28 e = .missing ↔ gap check_e58a39aaac9d_28 e :=
  gap_iff check_e58a39aaac9d_28 e
example : tests check_e58a39aaac9d_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当将电梯应急救援纳入本级突发事件应急救援体系，
纳入或列入事项
-/
def check_a3a0b2eb69ac_34 : Rule := ⟨.includeIn "本级突发事件应急救援体系", "市、县（市、区）人民政府", "电梯应急救援"⟩
theorem rule_a3a0b2eb69ac_34 (e : Evidence) :
    review check_a3a0b2eb69ac_34 e = .missing ↔ gap check_a3a0b2eb69ac_34 e :=
  gap_iff check_a3a0b2eb69ac_34 e
example : tests check_a3a0b2eb69ac_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第三十九条（节选）　市场监督管理部门应当制定电梯安全监督年度检查计划，
制定文件
-/
def check_a3a0b2eb69ac_39 : Rule := ⟨.formulate, "市场监督管理部门", "电梯安全监督年度检查计划"⟩
theorem rule_a3a0b2eb69ac_39 (e : Evidence) :
    review check_a3a0b2eb69ac_39 e = .missing ↔ gap check_a3a0b2eb69ac_39 e :=
  gap_iff check_a3a0b2eb69ac_39 e
example : tests check_a3a0b2eb69ac_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立儿童友好城市建设评价指标体系，
建立或设立事项
-/
def check_f52c6c48e12c_10 : Rule := ⟨.establish, "市、县（市、区）人民政府", "儿童友好城市建设评价指标体系"⟩
theorem rule_f52c6c48e12c_10 (e : Evidence) :
    review check_f52c6c48e12c_10 e = .missing ↔ gap check_f52c6c48e12c_10 e :=
  gap_iff check_f52c6c48e12c_10 e
example : tests check_f52c6c48e12c_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建立农贸市场监督管理工作目标考核和督查通报制度，
建立或设立事项
-/
def check_033bdbfc7ceb_29 : Rule := ⟨.establish, "市、县（市、区）人民政府", "农贸市场监督管理工作目标考核和督查通报制度"⟩
theorem rule_033bdbfc7ceb_29 (e : Evidence) :
    review check_033bdbfc7ceb_29 e = .missing ↔ gap check_033bdbfc7ceb_29 e :=
  gap_iff check_033bdbfc7ceb_29 e
example : tests check_033bdbfc7ceb_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第十四条（节选）　卫生健康部门应当将老年医疗卫生服务纳入城乡医疗卫生服务规划，
纳入或列入事项
-/
def check_4c8ef561e37f_14 : Rule := ⟨.includeIn "城乡医疗卫生服务规划", "卫生健康部门", "老年医疗卫生服务"⟩
theorem rule_4c8ef561e37f_14 (e : Evidence) :
    review check_4c8ef561e37f_14 e = .missing ↔ gap check_4c8ef561e37f_14 e :=
  gap_iff check_4c8ef561e37f_14 e
example : tests check_4c8ef561e37f_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当建立联合执法机制，
建立或设立事项
-/
def check_4c8ef561e37f_35 : Rule := ⟨.establish, "市、县（市、区）人民政府", "联合执法机制"⟩
theorem rule_4c8ef561e37f_35 (e : Evidence) :
    review check_4c8ef561e37f_35 e = .missing ↔ gap check_4c8ef561e37f_35 e :=
  gap_iff check_4c8ef561e37f_35 e
example : tests check_4c8ef561e37f_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第四条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_8833c3937c2f_4 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_8833c3937c2f_4 (e : Evidence) :
    review check_8833c3937c2f_4 e = .missing ↔ gap check_8833c3937c2f_4 e :=
  gap_iff check_8833c3937c2f_4 e
example : tests check_8833c3937c2f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第二十一条（节选）　市、县（市、区）人民政府及有关部门应当建立健全文明行为表彰奖励制度，
建立与健全事项
-/
def check_8833c3937c2f_21 : Rule := ⟨.both, "市、县（市、区）人民政府及有关部门", "文明行为表彰奖励制度"⟩
theorem rule_8833c3937c2f_21 (e : Evidence) :
    review check_8833c3937c2f_21 e = .missing ↔ gap check_8833c3937c2f_21 e :=
  gap_iff check_8833c3937c2f_21 e
example : tests check_8833c3937c2f_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第二十二条（节选）　精神文明建设工作机构应当将文明行为促进工作纳入文明城市动态管理考核和文明单位评选内容，
纳入或列入事项
-/
def check_8833c3937c2f_22 : Rule := ⟨.includeIn "文明城市动态管理考核和文明单位评选内容", "精神文明建设工作机构", "文明行为促进工作"⟩
theorem rule_8833c3937c2f_22 (e : Evidence) :
    review check_8833c3937c2f_22 e = .missing ↔ gap check_8833c3937c2f_22 e :=
  gap_iff check_8833c3937c2f_22 e
example : tests check_8833c3937c2f_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第三十二条（节选）　国家机关、企业事业单位和社会组织应当将文明行为规范纳入职业道德规范教育，
纳入或列入事项
-/
def check_8833c3937c2f_32 : Rule := ⟨.includeIn "职业道德规范教育", "国家机关、企业事业单位和社会组织", "文明行为规范"⟩
theorem rule_8833c3937c2f_32 (e : Evidence) :
    review check_8833c3937c2f_32 e = .missing ↔ gap check_8833c3937c2f_32 e :=
  gap_iff check_8833c3937c2f_32 e
example : tests check_8833c3937c2f_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第三十条（节选）　市、县（市、区）人民政府应当制定旅游专业人才引进、培养政策措施和旅游人才中长期发展规划。
制定文件
-/
def check_b96a6069c042_30 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "旅游专业人才引进、培养政策措施和旅游人才中长期发展规划"⟩
theorem rule_b96a6069c042_30 (e : Evidence) :
    review check_b96a6069c042_30 e = .missing ↔ gap check_b96a6069c042_30 e :=
  gap_iff check_b96a6069c042_30 e
example : tests check_b96a6069c042_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第三十九条（节选）　旅行社、导游行业协会应当建立健全导游人员信息档案，
建立与健全事项
-/
def check_b96a6069c042_39 : Rule := ⟨.both, "旅行社、导游行业协会", "导游人员信息档案"⟩
theorem rule_b96a6069c042_39 (e : Evidence) :
    review check_b96a6069c042_39 e = .missing ↔ gap check_b96a6069c042_39 e :=
  gap_iff check_b96a6069c042_39 e
example : tests check_b96a6069c042_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第四条（节选）　市、县（市、区）人民政府应当将海绵城市建设管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1085ac98ba93_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "海绵城市建设管理工作"⟩
theorem rule_1085ac98ba93_4 (e : Evidence) :
    review check_1085ac98ba93_4 e = .missing ↔ gap check_1085ac98ba93_4 e :=
  gap_iff check_1085ac98ba93_4 e
example : tests check_1085ac98ba93_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第十四条（节选）　施工图审查机构应当将建设项目海绵城市相关内容纳入审查范围。
纳入或列入事项
-/
def check_1085ac98ba93_14 : Rule := ⟨.includeIn "审查范围", "施工图审查机构", "建设项目海绵城市相关内容"⟩
theorem rule_1085ac98ba93_14 (e : Evidence) :
    review check_1085ac98ba93_14 e = .missing ↔ gap check_1085ac98ba93_14 e :=
  gap_iff check_1085ac98ba93_14 e
example : tests check_1085ac98ba93_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内的消防工作，应当将消防工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7479e7864e22_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府负责本行政区域内的消防工作，", "消防工作"⟩
theorem rule_7479e7864e22_4 (e : Evidence) :
    review check_7479e7864e22_4 e = .missing ↔ gap check_7479e7864e22_4 e :=
  gap_iff check_7479e7864e22_4 e
example : tests check_7479e7864e22_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第六条（节选）　村（居）民委员会应当建立健全消防安全制度，
建立与健全事项
-/
def check_7479e7864e22_6 : Rule := ⟨.both, "村（居）民委员会", "消防安全制度"⟩
theorem rule_7479e7864e22_6 (e : Evidence) :
    review check_7479e7864e22_6 e = .missing ↔ gap check_7479e7864e22_6 e :=
  gap_iff check_7479e7864e22_6 e
example : tests check_7479e7864e22_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当将符合条件的消防基础设施建设项目纳入本级重点项目，
纳入或列入事项
-/
def check_7479e7864e22_9 : Rule := ⟨.includeIn "本级重点项目", "市、县（市、区）人民政府及其有关部门", "符合条件的消防基础设施建设项目"⟩
theorem rule_7479e7864e22_9 (e : Evidence) :
    review check_7479e7864e22_9 e = .missing ↔ gap check_7479e7864e22_9 e :=
  gap_iff check_7479e7864e22_9 e
example : tests check_7479e7864e22_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第二十二条（节选）　广陵区人民政府、邗江区人民政府和蜀冈-瘦西湖风景名胜区管理委员会应当建立防消联勤网格化管理机制，
建立或设立事项
-/
def check_7479e7864e22_22 : Rule := ⟨.establish, "广陵区人民政府、邗江区人民政府和蜀冈-瘦西湖风景名胜区管理委员会", "防消联勤网格化管理机制"⟩
theorem rule_7479e7864e22_22 (e : Evidence) :
    review check_7479e7864e22_22 e = .missing ↔ gap check_7479e7864e22_22 e :=
  gap_iff check_7479e7864e22_22 e
example : tests check_7479e7864e22_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第四十三条（节选）　城市管理部门应当建立生活垃圾分类管理监督检查制度，
建立或设立事项
-/
def check_de53272b50a8_43 : Rule := ⟨.establish, "城市管理部门", "生活垃圾分类管理监督检查制度"⟩
theorem rule_de53272b50a8_43 (e : Evidence) :
    review check_de53272b50a8_43 e = .missing ↔ gap check_de53272b50a8_43 e :=
  gap_iff check_de53272b50a8_43 e
example : tests check_de53272b50a8_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第四条（节选）　乡镇人民政府（街道办事处）应当建立畜禽养殖污染防治网络，
建立或设立事项
-/
def check_71acaa7a4db3_4 : Rule := ⟨.establish, "乡镇人民政府（街道办事处）", "畜禽养殖污染防治网络"⟩
theorem rule_71acaa7a4db3_4 (e : Evidence) :
    review check_71acaa7a4db3_4 e = .missing ↔ gap check_71acaa7a4db3_4 e :=
  gap_iff check_71acaa7a4db3_4 e
example : tests check_71acaa7a4db3_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第十六条（节选）　畜禽养殖场（小区）应当建立畜禽养殖污染防治台账，
建立或设立事项
-/
def check_71acaa7a4db3_16 : Rule := ⟨.establish, "畜禽养殖场（小区）", "畜禽养殖污染防治台账"⟩
theorem rule_71acaa7a4db3_16 (e : Evidence) :
    review check_71acaa7a4db3_16 e = .missing ↔ gap check_71acaa7a4db3_16 e :=
  gap_iff check_71acaa7a4db3_16 e
example : tests check_71acaa7a4db3_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第四十一条（节选）　县（市、区）人民政府应当建立常态长效机制，
建立或设立事项
-/
def check_cf29c02bb1a5_41 : Rule := ⟨.establish, "县（市、区）人民政府", "常态长效机制"⟩
theorem rule_cf29c02bb1a5_41 (e : Evidence) :
    review check_cf29c02bb1a5_41 e = .missing ↔ gap check_cf29c02bb1a5_41 e :=
  gap_iff check_cf29c02bb1a5_41 e
example : tests check_cf29c02bb1a5_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立本级非物质文化遗产代表性项目名录，
建立或设立事项
-/
def check_c75f1b44cabf_6 : Rule := ⟨.establish, "市、县（市、区）人民政府", "本级非物质文化遗产代表性项目名录"⟩
theorem rule_c75f1b44cabf_6 (e : Evidence) :
    review check_c75f1b44cabf_6 e = .missing ↔ gap check_c75f1b44cabf_6 e :=
  gap_iff check_c75f1b44cabf_6 e
example : tests check_c75f1b44cabf_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第四条（节选）　市、县（市、区）人民政府应当将高技能人才发展工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e68fea1272ce_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "高技能人才发展工作"⟩
theorem rule_e68fea1272ce_4 (e : Evidence) :
    review check_e68fea1272ce_4 e = .missing ↔ gap check_e68fea1272ce_4 e :=
  gap_iff check_e68fea1272ce_4 e
example : tests check_e68fea1272ce_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
