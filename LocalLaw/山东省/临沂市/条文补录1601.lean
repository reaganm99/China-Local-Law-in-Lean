import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第二十八条（节选）　承担公共服务职责的企业、事业单位应当建立完善公共服务保障和应急处置等工作机制，
建立与健全事项
-/
def check_40881c0ebe39_28 : Rule := ⟨.both, "承担公共服务职责的企业、事业单位", "公共服务保障和应急处置等工作机制"⟩
theorem rule_40881c0ebe39_28 (e : Evidence) :
    review check_40881c0ebe39_28 e = .missing ↔ gap check_40881c0ebe39_28 e :=
  gap_iff check_40881c0ebe39_28 e
example : tests check_40881c0ebe39_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第二十条（节选）　市、县（区）人民政府及其有关部门应当建立健全惠企政策兑现平台，
建立与健全事项
-/
def check_4042fff46363_20 : Rule := ⟨.both, "市、县（区）人民政府及其有关部门", "惠企政策兑现平台"⟩
theorem rule_4042fff46363_20 (e : Evidence) :
    review check_4042fff46363_20 e = .missing ↔ gap check_4042fff46363_20 e :=
  gap_iff check_4042fff46363_20 e
example : tests check_4042fff46363_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第二十六条（节选）　市、县（区）人民政府应当建立健全政府性融资担保体系，
建立与健全事项
-/
def check_4042fff46363_26 : Rule := ⟨.both, "市、县（区）人民政府", "政府性融资担保体系"⟩
theorem rule_4042fff46363_26 (e : Evidence) :
    review check_4042fff46363_26 e = .missing ↔ gap check_4042fff46363_26 e :=
  gap_iff check_4042fff46363_26 e
example : tests check_4042fff46363_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第五十一条（节选）　市、县（区）人民政府应当建立健全市场主体信用修复制度。
建立与健全事项
-/
def check_4042fff46363_51 : Rule := ⟨.both, "市、县（区）人民政府", "市场主体信用修复制度"⟩
theorem rule_4042fff46363_51 (e : Evidence) :
    review check_4042fff46363_51 e = .missing ↔ gap check_4042fff46363_51 e :=
  gap_iff check_4042fff46363_51 e
example : tests check_4042fff46363_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第六十九条（节选）　市、县（区）人民政府及其有关部门应当健全住房市场体系和住房保障体系，
健全或完善事项
-/
def check_4042fff46363_69 : Rule := ⟨.improve, "市、县（区）人民政府及其有关部门", "住房市场体系和住房保障体系"⟩
theorem rule_4042fff46363_69 (e : Evidence) :
    review check_4042fff46363_69 e = .missing ↔ gap check_4042fff46363_69 e :=
  gap_iff check_4042fff46363_69 e
example : tests check_4042fff46363_69 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第四条（节选）　市、县（区）人民政府应当将健康乡村工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a2182ab675fe_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "健康乡村工作"⟩
theorem rule_a2182ab675fe_4 (e : Evidence) :
    review check_a2182ab675fe_4 e = .missing ↔ gap check_a2182ab675fe_4 e :=
  gap_iff check_a2182ab675fe_4 e
example : tests check_a2182ab675fe_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第十二条（节选）　市、县（区）人民政府应当建立农村环境与健康的调查、监测和风险评估制度，
建立或设立事项
-/
def check_a2182ab675fe_12 : Rule := ⟨.establish, "市、县（区）人民政府", "农村环境与健康的调查、监测和风险评估制度"⟩
theorem rule_a2182ab675fe_12 (e : Evidence) :
    review check_a2182ab675fe_12 e = .missing ↔ gap check_a2182ab675fe_12 e :=
  gap_iff check_a2182ab675fe_12 e
example : tests check_a2182ab675fe_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第二十八条（节选）　市、县（区）人民政府应当完善医养结合政策体系，
健全或完善事项
-/
def check_a2182ab675fe_28 : Rule := ⟨.improve, "市、县（区）人民政府", "医养结合政策体系"⟩
theorem rule_a2182ab675fe_28 (e : Evidence) :
    review check_a2182ab675fe_28 e = .missing ↔ gap check_a2182ab675fe_28 e :=
  gap_iff check_a2182ab675fe_28 e
example : tests check_a2182ab675fe_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第三十二条（节选）　市、县（区）人民政府应当制定具体办法，
制定文件
-/
def check_a2182ab675fe_32 : Rule := ⟨.formulate, "市、县（区）人民政府", "具体办法"⟩
theorem rule_a2182ab675fe_32 (e : Evidence) :
    review check_a2182ab675fe_32 e = .missing ↔ gap check_a2182ab675fe_32 e :=
  gap_iff check_a2182ab675fe_32 e
example : tests check_a2182ab675fe_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第四条（节选）　市、县（区）人民政府应当将养老服务发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_dfa819ccc36d_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "养老服务发展"⟩
theorem rule_dfa819ccc36d_4 (e : Evidence) :
    review check_dfa819ccc36d_4 e = .missing ↔ gap check_dfa819ccc36d_4 e :=
  gap_iff check_dfa819ccc36d_4 e
example : tests check_dfa819ccc36d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第四十九条（节选）　市、县（区）人民政府卫生健康部门应当完善老年人医疗护理服务体系，
健全或完善事项
-/
def check_dfa819ccc36d_49 : Rule := ⟨.improve, "市、县（区）人民政府卫生健康部门", "老年人医疗护理服务体系"⟩
theorem rule_dfa819ccc36d_49 (e : Evidence) :
    review check_dfa819ccc36d_49 e = .missing ↔ gap check_dfa819ccc36d_49 e :=
  gap_iff check_dfa819ccc36d_49 e
example : tests check_dfa819ccc36d_49 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第五十五条（节选）　市、县（区）人民政府应当健全养老服务人才培养引进、岗位（职务）晋升、激励评价机制。
健全或完善事项
-/
def check_dfa819ccc36d_55 : Rule := ⟨.improve, "市、县（区）人民政府", "养老服务人才培养引进、岗位（职务）晋升、激励评价机制"⟩
theorem rule_dfa819ccc36d_55 (e : Evidence) :
    review check_dfa819ccc36d_55 e = .missing ↔ gap check_dfa819ccc36d_55 e :=
  gap_iff check_dfa819ccc36d_55 e
example : tests check_dfa819ccc36d_55 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第六十二条（节选）　市、县（区）人民政府应当建立健全养老服务综合监管制度，
建立与健全事项
-/
def check_dfa819ccc36d_62 : Rule := ⟨.both, "市、县（区）人民政府", "养老服务综合监管制度"⟩
theorem rule_dfa819ccc36d_62 (e : Evidence) :
    review check_dfa819ccc36d_62 e = .missing ↔ gap check_dfa819ccc36d_62 e :=
  gap_iff check_dfa819ccc36d_62 e
example : tests check_dfa819ccc36d_62 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第五条（节选）　市、县人民政府应当建立健全城乡规划管理体系，
建立与健全事项
-/
def check_d85671a16a8c_5 : Rule := ⟨.both, "市、县人民政府", "城乡规划管理体系"⟩
theorem rule_d85671a16a8c_5 (e : Evidence) :
    review check_d85671a16a8c_5 e = .missing ↔ gap check_d85671a16a8c_5 e :=
  gap_iff check_d85671a16a8c_5 e
example : tests check_d85671a16a8c_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第四条（节选）　市、县（区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e9af02c37e22_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "大气污染防治工作"⟩
theorem rule_e9af02c37e22_4 (e : Evidence) :
    review check_e9af02c37e22_4 e = .missing ↔ gap check_e9af02c37e22_4 e :=
  gap_iff check_e9af02c37e22_4 e
example : tests check_e9af02c37e22_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第十五条（节选）　市人民政府生态环境主管部门、气象主管机构应当建立重污染天气监测预警和会商机制，
建立或设立事项
-/
def check_e9af02c37e22_15 : Rule := ⟨.establish, "市人民政府生态环境主管部门、气象主管机构", "重污染天气监测预警和会商机制"⟩
theorem rule_e9af02c37e22_15 (e : Evidence) :
    review check_e9af02c37e22_15 e = .missing ↔ gap check_e9af02c37e22_15 e :=
  gap_iff check_e9af02c37e22_15 e
example : tests check_e9af02c37e22_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第十九条（节选）　市、县（区）人民政府应当建立健全大气污染防治常态长效机制，
建立与健全事项
-/
def check_e9af02c37e22_19 : Rule := ⟨.both, "市、县（区）人民政府", "大气污染防治常态长效机制"⟩
theorem rule_e9af02c37e22_19 (e : Evidence) :
    review check_e9af02c37e22_19 e = .missing ↔ gap check_e9af02c37e22_19 e :=
  gap_iff check_e9af02c37e22_19 e
example : tests check_e9af02c37e22_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第五条（节选）　市、县（区）人民政府应当将文明乡村工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5697bfb4a235_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "文明乡村工作"⟩
theorem rule_5697bfb4a235_5 (e : Evidence) :
    review check_5697bfb4a235_5 e = .missing ↔ gap check_5697bfb4a235_5 e :=
  gap_iff check_5697bfb4a235_5 e
example : tests check_5697bfb4a235_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第二十条（节选）　市、县（区）人民政府应当制定农村殡葬改革的惠民措施和优惠政策，
制定文件
-/
def check_5697bfb4a235_20 : Rule := ⟨.formulate, "市、县（区）人民政府", "农村殡葬改革的惠民措施和优惠政策"⟩
theorem rule_5697bfb4a235_20 (e : Evidence) :
    review check_5697bfb4a235_20 e = .missing ↔ gap check_5697bfb4a235_20 e :=
  gap_iff check_5697bfb4a235_20 e
example : tests check_5697bfb4a235_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第二十六条（节选）　市、县（区）人民政府应当制定家庭教育工作专项规划，
制定文件
-/
def check_5697bfb4a235_26 : Rule := ⟨.formulate, "市、县（区）人民政府", "家庭教育工作专项规划"⟩
theorem rule_5697bfb4a235_26 (e : Evidence) :
    review check_5697bfb4a235_26 e = .missing ↔ gap check_5697bfb4a235_26 e :=
  gap_iff check_5697bfb4a235_26 e
example : tests check_5697bfb4a235_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门、精神文明建设工作机构应当建立健全文明行为褒扬激励制度，
建立与健全事项
-/
def check_73eaa93fea6d_18 : Rule := ⟨.both, "市、县（区）人民政府及其有关部门、精神文明建设工作机构", "文明行为褒扬激励制度"⟩
theorem rule_73eaa93fea6d_18 (e : Evidence) :
    review check_73eaa93fea6d_18 e = .missing ↔ gap check_73eaa93fea6d_18 e :=
  gap_iff check_73eaa93fea6d_18 e
example : tests check_73eaa93fea6d_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第二十七条（节选）　市、县（区）人民政府及有关部门应当制定关爱扶持政策，
制定文件
-/
def check_73eaa93fea6d_27 : Rule := ⟨.formulate, "市、县（区）人民政府及有关部门", "关爱扶持政策"⟩
theorem rule_73eaa93fea6d_27 (e : Evidence) :
    review check_73eaa93fea6d_27 e = .missing ↔ gap check_73eaa93fea6d_27 e :=
  gap_iff check_73eaa93fea6d_27 e
example : tests check_73eaa93fea6d_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第三十八条（节选）　窗口单位和服务行业应当将文明行为规范纳入职业规范要求和岗位培训内容，
纳入或列入事项
-/
def check_73eaa93fea6d_38 : Rule := ⟨.includeIn "职业规范要求和岗位培训内容", "窗口单位和服务行业", "文明行为规范"⟩
theorem rule_73eaa93fea6d_38 (e : Evidence) :
    review check_73eaa93fea6d_38 e = .missing ↔ gap check_73eaa93fea6d_38 e :=
  gap_iff check_73eaa93fea6d_38 e
example : tests check_73eaa93fea6d_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第十四条（节选）　有条件的县（区）人民政府应当建立健全生态产品价值实现机制，
建立与健全事项
-/
def check_3fefb085defd_14 : Rule := ⟨.both, "有条件的县（区）人民政府", "生态产品价值实现机制"⟩
theorem rule_3fefb085defd_14 (e : Evidence) :
    review check_3fefb085defd_14 e = .missing ↔ gap check_3fefb085defd_14 e :=
  gap_iff check_3fefb085defd_14 e
example : tests check_3fefb085defd_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第二十条（节选）　市、县（区）人民政府应当建立健全政府性融资担保体系，
建立与健全事项
-/
def check_3fefb085defd_20 : Rule := ⟨.both, "市、县（区）人民政府", "政府性融资担保体系"⟩
theorem rule_3fefb085defd_20 (e : Evidence) :
    review check_3fefb085defd_20 e = .missing ↔ gap check_3fefb085defd_20 e :=
  gap_iff check_3fefb085defd_20 e
example : tests check_3fefb085defd_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第二十五条（节选）　市、县（区）人民政府应当建立健全金融风险防范和化解工作机制，
建立与健全事项
-/
def check_3fefb085defd_25 : Rule := ⟨.both, "市、县（区）人民政府", "金融风险防范和化解工作机制"⟩
theorem rule_3fefb085defd_25 (e : Evidence) :
    review check_3fefb085defd_25 e = .missing ↔ gap check_3fefb085defd_25 e :=
  gap_iff check_3fefb085defd_25 e
example : tests check_3fefb085defd_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第四条（节选）　市、县（区）人民政府应当将法治乡村建设纳入国民经济和社会发展规划以及法治建设总体规划，
纳入或列入事项
-/
def check_a625f311ba97_4 : Rule := ⟨.includeIn "国民经济和社会发展规划以及法治建设总体规划", "市、县（区）人民政府", "法治乡村建设"⟩
theorem rule_a625f311ba97_4 (e : Evidence) :
    review check_a625f311ba97_4 e = .missing ↔ gap check_a625f311ba97_4 e :=
  gap_iff check_a625f311ba97_4 e
example : tests check_a625f311ba97_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第十七条（节选）　市、县（区）人民政府住房城乡建设、城市管理、水利等部门应当将海绵城市设施工程质量纳入工程质量监督范围。
纳入或列入事项
-/
def check_8e079a8d6a6a_17 : Rule := ⟨.includeIn "工程质量监督范围", "市、县（区）人民政府住房城乡建设、城市管理、水利等部门", "海绵城市设施工程质量"⟩
theorem rule_8e079a8d6a6a_17 (e : Evidence) :
    review check_8e079a8d6a6a_17 e = .missing ↔ gap check_8e079a8d6a6a_17 e :=
  gap_iff check_8e079a8d6a6a_17 e
example : tests check_8e079a8d6a6a_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第五条（节选）　市、县（区）人民政府应当将红色文化保护与传承工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8f262eb76525_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "红色文化保护与传承工作"⟩
theorem rule_8f262eb76525_5 (e : Evidence) :
    review check_8f262eb76525_5 e = .missing ↔ gap check_8f262eb76525_5 e :=
  gap_iff check_8f262eb76525_5 e
example : tests check_8f262eb76525_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第三十二条（节选）　市、县（区）精神文明建设工作机构应当将传承与弘扬沂蒙精神纳入精神文明创建考核评价体系，
纳入或列入事项
-/
def check_8f262eb76525_32 : Rule := ⟨.includeIn "精神文明创建考核评价体系", "市、县（区）精神文明建设工作机构", "传承与弘扬沂蒙精神"⟩
theorem rule_8f262eb76525_32 (e : Evidence) :
    review check_8f262eb76525_32 e = .missing ↔ gap check_8f262eb76525_32 e :=
  gap_iff check_8f262eb76525_32 e
example : tests check_8f262eb76525_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第四十五条（节选）　市、县（区）人民政府应当将红色文化利用纳入本区域旅游发展规划，
纳入或列入事项
-/
def check_8f262eb76525_45 : Rule := ⟨.includeIn "本区域旅游发展规划", "市、县（区）人民政府", "红色文化利用"⟩
theorem rule_8f262eb76525_45 (e : Evidence) :
    review check_8f262eb76525_45 e = .missing ↔ gap check_8f262eb76525_45 e :=
  gap_iff check_8f262eb76525_45 e
example : tests check_8f262eb76525_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第四条（节选）　市、县（区）人民政府应当将美丽乡村建设工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_43f16a4da418_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "美丽乡村建设工作"⟩
theorem rule_43f16a4da418_4 (e : Evidence) :
    review check_43f16a4da418_4 e = .missing ↔ gap check_43f16a4da418_4 e :=
  gap_iff check_43f16a4da418_4 e
example : tests check_43f16a4da418_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第二十四条（节选）　生态环境、农业农村、自然资源和规划、住房城乡建设、城市管理、水利、卫生健康、林业等部门和乡镇人民政府、街道办事处应当建立联合巡查机制，
建立或设立事项
-/
def check_43f16a4da418_24 : Rule := ⟨.establish, "生态环境、农业农村、自然资源和规划、住房城乡建设、城市管理、水利、卫生健康、林业等部门和乡镇人民政府、街道办事处", "联合巡查机制"⟩
theorem rule_43f16a4da418_24 (e : Evidence) :
    review check_43f16a4da418_24 e = .missing ↔ gap check_43f16a4da418_24 e :=
  gap_iff check_43f16a4da418_24 e
example : tests check_43f16a4da418_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第四条（节选）　市、县（区）人民政府应当将饮用水水源地保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_24b216551924_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "饮用水水源地保护"⟩
theorem rule_24b216551924_4 (e : Evidence) :
    review check_24b216551924_4 e = .missing ↔ gap check_24b216551924_4 e :=
  gap_iff check_24b216551924_4 e
example : tests check_24b216551924_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
