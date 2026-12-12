import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第十二条（节选）　市、县级人民政府及其有关部门应当制定鼓励措施，
制定文件
-/
def check_3940ffaaecd4_12 : Rule := ⟨.formulate, "市、县级人民政府及其有关部门", "鼓励措施"⟩
theorem rule_3940ffaaecd4_12 (e : Evidence) :
    review check_3940ffaaecd4_12 e = .missing ↔ gap check_3940ffaaecd4_12 e :=
  gap_iff check_3940ffaaecd4_12 e
example : tests check_3940ffaaecd4_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第十四条（节选）　市、县级人民政府应当建立企业困难问题解决协调联动机制，
建立或设立事项
-/
def check_3940ffaaecd4_14 : Rule := ⟨.establish, "市、县级人民政府", "企业困难问题解决协调联动机制"⟩
theorem rule_3940ffaaecd4_14 (e : Evidence) :
    review check_3940ffaaecd4_14 e = .missing ↔ gap check_3940ffaaecd4_14 e :=
  gap_iff check_3940ffaaecd4_14 e
example : tests check_3940ffaaecd4_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第二十一条（节选）　政务数据主管部门应当建立健全全市统一的政务数据管理平台，
建立与健全事项
-/
def check_3940ffaaecd4_21 : Rule := ⟨.both, "政务数据主管部门", "全市统一的政务数据管理平台"⟩
theorem rule_3940ffaaecd4_21 (e : Evidence) :
    review check_3940ffaaecd4_21 e = .missing ↔ gap check_3940ffaaecd4_21 e :=
  gap_iff check_3940ffaaecd4_21 e
example : tests check_3940ffaaecd4_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第二十四条（节选）　市、县级人民政府应当制定农民自产自销交易区优惠政策，
制定文件
-/
def check_f239a5ad7142_24 : Rule := ⟨.formulate, "市、县级人民政府", "农民自产自销交易区优惠政策"⟩
theorem rule_f239a5ad7142_24 (e : Evidence) :
    review check_f239a5ad7142_24 e = .missing ↔ gap check_f239a5ad7142_24 e :=
  gap_iff check_f239a5ad7142_24 e
example : tests check_f239a5ad7142_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第四条（节选）　市、县级人民政府应当将城市公共汽车客运专项资金纳入本级财政预算。
纳入或列入事项
-/
def check_a1349aab887a_4 : Rule := ⟨.includeIn "本级财政预算", "市、县级人民政府", "城市公共汽车客运专项资金"⟩
theorem rule_a1349aab887a_4 (e : Evidence) :
    review check_a1349aab887a_4 e = .missing ↔ gap check_a1349aab887a_4 e :=
  gap_iff check_a1349aab887a_4 e
example : tests check_a1349aab887a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第二十三条（节选）　市、县级人民政府应当建立健全城市公共汽车客运成本规制办法，
建立与健全事项
-/
def check_a1349aab887a_23 : Rule := ⟨.both, "市、县级人民政府", "城市公共汽车客运成本规制办法"⟩
theorem rule_a1349aab887a_23 (e : Evidence) :
    review check_a1349aab887a_23 e = .missing ↔ gap check_a1349aab887a_23 e :=
  gap_iff check_a1349aab887a_23 e
example : tests check_a1349aab887a_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第二十四条（节选）　市、县级人民政府应当建立健全监督检查制度和运营企业服务质量、安全生产等考核评议办法，
建立与健全事项
-/
def check_a1349aab887a_24 : Rule := ⟨.both, "市、县级人民政府", "监督检查制度和运营企业服务质量、安全生产等考核评议办法"⟩
theorem rule_a1349aab887a_24 (e : Evidence) :
    review check_a1349aab887a_24 e = .missing ↔ gap check_a1349aab887a_24 e :=
  gap_iff check_a1349aab887a_24 e
example : tests check_a1349aab887a_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第十九条（节选）　市、县级人民政府应当将巴遗址遗迹纳入文化旅游发展规划。
纳入或列入事项
-/
def check_0938bb995836_19 : Rule := ⟨.includeIn "文化旅游发展规划", "市、县级人民政府", "巴遗址遗迹"⟩
theorem rule_0938bb995836_19 (e : Evidence) :
    review check_0938bb995836_19 e = .missing ↔ gap check_0938bb995836_19 e :=
  gap_iff check_0938bb995836_19 e
example : tests check_0938bb995836_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第五条（节选）　市、县级人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_18b744163704_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "文明行为促进工作"⟩
theorem rule_18b744163704_5 (e : Evidence) :
    review check_18b744163704_5 e = .missing ↔ gap check_18b744163704_5 e :=
  gap_iff check_18b744163704_5 e
example : tests check_18b744163704_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第十四条（节选）　国家机关、企事业单位、社会团体、基层群众性自治组织和其他组织应当建立健全文明行为和文明行为促进工作宣传教育机制，
建立与健全事项
-/
def check_18b744163704_14 : Rule := ⟨.both, "国家机关、企事业单位、社会团体、基层群众性自治组织和其他组织", "文明行为和文明行为促进工作宣传教育机制"⟩
theorem rule_18b744163704_14 (e : Evidence) :
    review check_18b744163704_14 e = .missing ↔ gap check_18b744163704_14 e :=
  gap_iff check_18b744163704_14 e
example : tests check_18b744163704_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第十五条（节选）　国家机关、公用事业单位以及其他服务行业应当制定职业道德规范和优质服务标准，
制定文件
-/
def check_18b744163704_15 : Rule := ⟨.formulate, "国家机关、公用事业单位以及其他服务行业", "职业道德规范和优质服务标准"⟩
theorem rule_18b744163704_15 (e : Evidence) :
    review check_18b744163704_15 e = .missing ↔ gap check_18b744163704_15 e :=
  gap_iff check_18b744163704_15 e
example : tests check_18b744163704_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第三十二条（节选）　报刊、广播、电视、网络等公共媒体和广告发布者应当建立媒体监督机制，
建立或设立事项
-/
def check_18b744163704_32 : Rule := ⟨.establish, "报刊、广播、电视、网络等公共媒体和广告发布者", "媒体监督机制"⟩
theorem rule_18b744163704_32 (e : Evidence) :
    review check_18b744163704_32 e = .missing ↔ gap check_18b744163704_32 e :=
  gap_iff check_18b744163704_32 e
example : tests check_18b744163704_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第五条（节选）　市、县级承担红色文化遗存保护利用指导工作的机构，应当建立工作协调机制，
建立或设立事项
-/
def check_79bd50ab3973_5 : Rule := ⟨.establish, "市、县级承担红色文化遗存保护利用指导工作的机构，", "工作协调机制"⟩
theorem rule_79bd50ab3973_5 (e : Evidence) :
    review check_79bd50ab3973_5 e = .missing ↔ gap check_79bd50ab3973_5 e :=
  gap_iff check_79bd50ab3973_5 e
example : tests check_79bd50ab3973_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第二十二条（节选）　市、县级人民政府文化体育和旅游部门应当建立红色文化遗存保护登记报告、安全管理等工作制度。
建立或设立事项
-/
def check_79bd50ab3973_22 : Rule := ⟨.establish, "市、县级人民政府文化体育和旅游部门", "红色文化遗存保护登记报告、安全管理等工作制度"⟩
theorem rule_79bd50ab3973_22 (e : Evidence) :
    review check_79bd50ab3973_22 e = .missing ↔ gap check_79bd50ab3973_22 e :=
  gap_iff check_79bd50ab3973_22 e
example : tests check_79bd50ab3973_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第二十八条（节选）　市、县级人民政府文化体育和旅游部门应当建立国有可移动红色文化遗存共享机制，
建立或设立事项
-/
def check_79bd50ab3973_28 : Rule := ⟨.establish, "市、县级人民政府文化体育和旅游部门", "国有可移动红色文化遗存共享机制"⟩
theorem rule_79bd50ab3973_28 (e : Evidence) :
    review check_79bd50ab3973_28 e = .missing ↔ gap check_79bd50ab3973_28 e :=
  gap_iff check_79bd50ab3973_28 e
example : tests check_79bd50ab3973_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第七条（节选）　查处机关应当建立违法建设查处制度和快速反应机制，
建立或设立事项
-/
def check_6ac9d1651f08_7 : Rule := ⟨.establish, "查处机关", "违法建设查处制度和快速反应机制"⟩
theorem rule_6ac9d1651f08_7 (e : Evidence) :
    review check_6ac9d1651f08_7 e = .missing ↔ gap check_6ac9d1651f08_7 e :=
  gap_iff check_6ac9d1651f08_7 e
example : tests check_6ac9d1651f08_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第二十一条（节选）　市人民政府应当设立中医药发展专项资金，
建立或设立事项
-/
def check_545de03d9714_21 : Rule := ⟨.establish, "市人民政府", "中医药发展专项资金"⟩
theorem rule_545de03d9714_21 (e : Evidence) :
    review check_545de03d9714_21 e = .missing ↔ gap check_545de03d9714_21 e :=
  gap_iff check_545de03d9714_21 e
example : tests check_545de03d9714_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第二十五条（节选）　市人民政府应当建立野生药用植物保护举报制度，
建立或设立事项
-/
def check_545de03d9714_25 : Rule := ⟨.establish, "市人民政府", "野生药用植物保护举报制度"⟩
theorem rule_545de03d9714_25 (e : Evidence) :
    review check_545de03d9714_25 e = .missing ↔ gap check_545de03d9714_25 e :=
  gap_iff check_545de03d9714_25 e
example : tests check_545de03d9714_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第七条（节选）　市、县级人民政府应当将集中式饮用水水源保护管理经费纳入本级预算。
纳入或列入事项
-/
def check_2e4ec1da35e5_7 : Rule := ⟨.includeIn "本级预算", "市、县级人民政府", "集中式饮用水水源保护管理经费"⟩
theorem rule_2e4ec1da35e5_7 (e : Evidence) :
    review check_2e4ec1da35e5_7 e = .missing ↔ gap check_2e4ec1da35e5_7 e :=
  gap_iff check_2e4ec1da35e5_7 e
example : tests check_2e4ec1da35e5_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
