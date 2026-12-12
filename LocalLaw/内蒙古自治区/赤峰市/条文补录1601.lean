import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第八条（节选）　市、旗县区人民政府及其有关部门应当完善公共资源交易管理制度，
健全或完善事项
-/
def check_f5e52353b555_8 : Rule := ⟨.improve, "市、旗县区人民政府及其有关部门", "公共资源交易管理制度"⟩
theorem rule_f5e52353b555_8 (e : Evidence) :
    review check_f5e52353b555_8 e = .missing ↔ gap check_f5e52353b555_8 e :=
  gap_iff check_f5e52353b555_8 e
example : tests check_f5e52353b555_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第九条（节选）　市、旗县区人民政府有关部门和司法机关应当建立知识产权协同保护与维权援助机制，
建立或设立事项
-/
def check_f5e52353b555_9 : Rule := ⟨.establish, "市、旗县区人民政府有关部门和司法机关", "知识产权协同保护与维权援助机制"⟩
theorem rule_f5e52353b555_9 (e : Evidence) :
    review check_f5e52353b555_9 e = .missing ↔ gap check_f5e52353b555_9 e :=
  gap_iff check_f5e52353b555_9 e
example : tests check_f5e52353b555_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第二十条（节选）　市、旗县区人民政府有关部门应当将资质挂靠和转包行为纳入企业、个人信用记录，
纳入或列入事项
-/
def check_f5e52353b555_20 : Rule := ⟨.includeIn "企业、个人信用记录", "市、旗县区人民政府有关部门", "资质挂靠和转包行为"⟩
theorem rule_f5e52353b555_20 (e : Evidence) :
    review check_f5e52353b555_20 e = .missing ↔ gap check_f5e52353b555_20 e :=
  gap_iff check_f5e52353b555_20 e
example : tests check_f5e52353b555_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第二十四条（节选）　市、旗县区人民政府应当建立畅通有效的政企沟通机制和常态化的市场主体意见征集机制，
建立或设立事项
-/
def check_f5e52353b555_24 : Rule := ⟨.establish, "市、旗县区人民政府", "畅通有效的政企沟通机制和常态化的市场主体意见征集机制"⟩
theorem rule_f5e52353b555_24 (e : Evidence) :
    review check_f5e52353b555_24 e = .missing ↔ gap check_f5e52353b555_24 e :=
  gap_iff check_f5e52353b555_24 e
example : tests check_f5e52353b555_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第三十条（节选）　市、旗县区人民政府应当完善政府性融资担保体系，
健全或完善事项
-/
def check_f5e52353b555_30 : Rule := ⟨.improve, "市、旗县区人民政府", "政府性融资担保体系"⟩
theorem rule_f5e52353b555_30 (e : Evidence) :
    review check_f5e52353b555_30 e = .missing ↔ gap check_f5e52353b555_30 e :=
  gap_iff check_f5e52353b555_30 e
example : tests check_f5e52353b555_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第六条（节选）　市、旗县区人民政府农牧主管部门应当建立种质资源保护制度，
建立或设立事项
-/
def check_d2e50ce4c58f_6 : Rule := ⟨.establish, "市、旗县区人民政府农牧主管部门", "种质资源保护制度"⟩
theorem rule_d2e50ce4c58f_6 (e : Evidence) :
    review check_d2e50ce4c58f_6 e = .missing ↔ gap check_d2e50ce4c58f_6 e :=
  gap_iff check_d2e50ce4c58f_6 e
example : tests check_d2e50ce4c58f_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第七条（节选）　市、旗县区人民政府农牧主管部门应当健全良种繁育体系，
健全或完善事项
-/
def check_d2e50ce4c58f_7 : Rule := ⟨.improve, "市、旗县区人民政府农牧主管部门", "良种繁育体系"⟩
theorem rule_d2e50ce4c58f_7 (e : Evidence) :
    review check_d2e50ce4c58f_7 e = .missing ↔ gap check_d2e50ce4c58f_7 e :=
  gap_iff check_d2e50ce4c58f_7 e
example : tests check_d2e50ce4c58f_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第二十条（节选）　市、旗县区人民政府应当健全完善小米良种、有机种植和种植物化成本政策性保险等补贴制度。
健全或完善事项
-/
def check_d2e50ce4c58f_20 : Rule := ⟨.improve, "市、旗县区人民政府", "完善小米良种、有机种植和种植物化成本政策性保险等补贴制度"⟩
theorem rule_d2e50ce4c58f_20 (e : Evidence) :
    review check_d2e50ce4c58f_20 e = .missing ↔ gap check_d2e50ce4c58f_20 e :=
  gap_iff check_d2e50ce4c58f_20 e
example : tests check_d2e50ce4c58f_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第二十七条（节选）　市、旗县区人民政府应当制定落实招商引资政策，
制定文件
-/
def check_d2e50ce4c58f_27 : Rule := ⟨.formulate, "市、旗县区人民政府", "落实招商引资政策"⟩
theorem rule_d2e50ce4c58f_27 (e : Evidence) :
    review check_d2e50ce4c58f_27 e = .missing ↔ gap check_d2e50ce4c58f_27 e :=
  gap_iff check_d2e50ce4c58f_27 e
example : tests check_d2e50ce4c58f_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第二十九条（节选）　市、旗县区人民政府应当建立健全小米品牌创建、运营管理和保护制度，
建立与健全事项
-/
def check_d2e50ce4c58f_29 : Rule := ⟨.both, "市、旗县区人民政府", "小米品牌创建、运营管理和保护制度"⟩
theorem rule_d2e50ce4c58f_29 (e : Evidence) :
    review check_d2e50ce4c58f_29 e = .missing ↔ gap check_d2e50ce4c58f_29 e :=
  gap_iff check_d2e50ce4c58f_29 e
example : tests check_d2e50ce4c58f_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第四条（节选）　市、旗县区人民政府应当将农村牧区人居环境治理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8447f03c27c9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、旗县区人民政府", "农村牧区人居环境治理"⟩
theorem rule_8447f03c27c9_4 (e : Evidence) :
    review check_8447f03c27c9_4 e = .missing ↔ gap check_8447f03c27c9_4 e :=
  gap_iff check_8447f03c27c9_4 e
example : tests check_8447f03c27c9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第三十一条（节选）　市、旗县区精神文明建设委员会工作机构、人民政府及其有关部门，应当完善文明行为促进相关工作制度和工作机制，
健全或完善事项
-/
def check_ca1911cce052_31 : Rule := ⟨.improve, "市、旗县区精神文明建设委员会工作机构、人民政府及其有关部门，", "文明行为促进相关工作制度和工作机制"⟩
theorem rule_ca1911cce052_31 (e : Evidence) :
    review check_ca1911cce052_31 e = .missing ↔ gap check_ca1911cce052_31 e :=
  gap_iff check_ca1911cce052_31 e
example : tests check_ca1911cce052_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第三十三条（节选）　国家机关、企事业单位和学校及其他教育机构，应当将文明行为规范纳入学习、教育和培训内容，
纳入或列入事项
-/
def check_ca1911cce052_33 : Rule := ⟨.includeIn "学习、教育和培训内容", "国家机关、企事业单位和学校及其他教育机构，", "文明行为规范"⟩
theorem rule_ca1911cce052_33 (e : Evidence) :
    review check_ca1911cce052_33 e = .missing ↔ gap check_ca1911cce052_33 e :=
  gap_iff check_ca1911cce052_33 e
example : tests check_ca1911cce052_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第三十六条（节选）　市、旗县区精神文明建设委员会工作机构、人民政府应当建立健全文明行为激励制度，
建立与健全事项
-/
def check_ca1911cce052_36 : Rule := ⟨.both, "市、旗县区精神文明建设委员会工作机构、人民政府", "文明行为激励制度"⟩
theorem rule_ca1911cce052_36 (e : Evidence) :
    review check_ca1911cce052_36 e = .missing ↔ gap check_ca1911cce052_36 e :=
  gap_iff check_ca1911cce052_36 e
example : tests check_ca1911cce052_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第三十七条（节选）　市、旗县区精神文明建设委员会工作机构、人民政府应当建立礼遇帮扶制度，
建立或设立事项
-/
def check_ca1911cce052_37 : Rule := ⟨.establish, "市、旗县区精神文明建设委员会工作机构、人民政府", "礼遇帮扶制度"⟩
theorem rule_ca1911cce052_37 (e : Evidence) :
    review check_ca1911cce052_37 e = .missing ↔ gap check_ca1911cce052_37 e :=
  gap_iff check_ca1911cce052_37 e
example : tests check_ca1911cce052_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第三十条（节选）　市、旗县区人民政府文化和旅游主管部门应当健全旅游市场信用体系和监督管理制度，
健全或完善事项
-/
def check_d778c271d5ab_30 : Rule := ⟨.improve, "市、旗县区人民政府文化和旅游主管部门", "旅游市场信用体系和监督管理制度"⟩
theorem rule_d778c271d5ab_30 (e : Evidence) :
    review check_d778c271d5ab_30 e = .missing ↔ gap check_d778c271d5ab_30 e :=
  gap_iff check_d778c271d5ab_30 e
example : tests check_d778c271d5ab_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第十二条（节选）　电动车维修经营者应当建立维修台账，
建立或设立事项
-/
def check_0519e3739ad1_12 : Rule := ⟨.establish, "电动车维修经营者", "维修台账"⟩
theorem rule_0519e3739ad1_12 (e : Evidence) :
    review check_0519e3739ad1_12 e = .missing ↔ gap check_0519e3739ad1_12 e :=
  gap_iff check_0519e3739ad1_12 e
example : tests check_0519e3739ad1_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第十五条（节选）　红山文化遗址群的保养维护工程、抢险加固工程、修缮工程、保护性设施建设工程、迁移工程等重大保护工程，景观绿化以及旅游服务设施建设，应当编制专项技术方案，
编制文件
-/
def check_5bf3dd6a2f04_15 : Rule := ⟨.compile, "红山文化遗址群的保养维护工程、抢险加固工程、修缮工程、保护性设施建设工程、迁移工程等重大保护工程，景观绿化以及旅游服务设施建设，", "专项技术方案"⟩
theorem rule_5bf3dd6a2f04_15 (e : Evidence) :
    review check_5bf3dd6a2f04_15 e = .missing ↔ gap check_5bf3dd6a2f04_15 e :=
  gap_iff check_5bf3dd6a2f04_15 e
example : tests check_5bf3dd6a2f04_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第六条（节选）　市、旗县区人民政府应当将辽代都城州城帝陵遗址保护经费分别纳入本级财政预算。
纳入或列入事项
-/
def check_f4b4f5e90d3d_6 : Rule := ⟨.includeIn "本级财政预算", "市、旗县区人民政府", "辽代都城州城帝陵遗址保护经费分别"⟩
theorem rule_f4b4f5e90d3d_6 (e : Evidence) :
    review check_f4b4f5e90d3d_6 e = .missing ↔ gap check_f4b4f5e90d3d_6 e :=
  gap_iff check_f4b4f5e90d3d_6 e
example : tests check_f4b4f5e90d3d_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第十七条（节选）　市、旗县区人民政府应当健全辽代都城州城帝陵遗址文物修缮制度，
健全或完善事项
-/
def check_f4b4f5e90d3d_17 : Rule := ⟨.improve, "市、旗县区人民政府", "辽代都城州城帝陵遗址文物修缮制度"⟩
theorem rule_f4b4f5e90d3d_17 (e : Evidence) :
    review check_f4b4f5e90d3d_17 e = .missing ↔ gap check_f4b4f5e90d3d_17 e :=
  gap_iff check_f4b4f5e90d3d_17 e
example : tests check_f4b4f5e90d3d_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第八条（节选）　市、旗县区人民政府应当将野外防火规划纳入国民经济与社会发展总体规划，
纳入或列入事项
-/
def check_467676a4929c_8 : Rule := ⟨.includeIn "国民经济与社会发展总体规划", "市、旗县区人民政府", "野外防火规划"⟩
theorem rule_467676a4929c_8 (e : Evidence) :
    review check_467676a4929c_8 e = .missing ↔ gap check_467676a4929c_8 e :=
  gap_iff check_467676a4929c_8 e
example : tests check_467676a4929c_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第十条（节选）　旗县区人民政府及其有关部门、苏木乡镇人民政府和街道办事处，应当建立健全祭祀防火机制，
建立与健全事项
-/
def check_467676a4929c_10 : Rule := ⟨.both, "旗县区人民政府及其有关部门、苏木乡镇人民政府和街道办事处，", "祭祀防火机制"⟩
theorem rule_467676a4929c_10 (e : Evidence) :
    review check_467676a4929c_10 e = .missing ↔ gap check_467676a4929c_10 e :=
  gap_iff check_467676a4929c_10 e
example : tests check_467676a4929c_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第六条（节选）　市、长城所在地旗县区人民政府应当将长城保护经费纳入本级财政预算，
纳入或列入事项
-/
def check_f87695877851_6 : Rule := ⟨.includeIn "本级财政预算", "市、长城所在地旗县区人民政府", "长城保护经费"⟩
theorem rule_f87695877851_6 (e : Evidence) :
    review check_f87695877851_6 e = .missing ↔ gap check_f87695877851_6 e :=
  gap_iff check_f87695877851_6 e
example : tests check_f87695877851_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第二十五条（节选）　市、长城所在地旗县区人民政府文物主管部门应当建立健全长城保护监督检查制度，
建立与健全事项
-/
def check_f87695877851_25 : Rule := ⟨.both, "市、长城所在地旗县区人民政府文物主管部门", "长城保护监督检查制度"⟩
theorem rule_f87695877851_25 (e : Evidence) :
    review check_f87695877851_25 e = .missing ↔ gap check_f87695877851_25 e :=
  gap_iff check_f87695877851_25 e
example : tests check_f87695877851_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第二十六条（节选）　市、长城所在地旗县区人民政府及其文物主管部门，应当建立长城资源与管理数字平台，
建立或设立事项
-/
def check_f87695877851_26 : Rule := ⟨.establish, "市、长城所在地旗县区人民政府及其文物主管部门，", "长城资源与管理数字平台"⟩
theorem rule_f87695877851_26 (e : Evidence) :
    review check_f87695877851_26 e = .missing ↔ gap check_f87695877851_26 e :=
  gap_iff check_f87695877851_26 e
example : tests check_f87695877851_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
