import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第三十条（节选）　南沙国际仲裁中心应当建立符合国际通行规则的临时仲裁服务体系，
建立或设立事项
-/
def check_30f6a0731878_30 : Rule := ⟨.establish, "南沙国际仲裁中心", "符合国际通行规则的临时仲裁服务体系"⟩
theorem rule_30f6a0731878_30 (e : Evidence) :
    review check_30f6a0731878_30 e = .missing ↔ gap check_30f6a0731878_30 e :=
  gap_iff check_30f6a0731878_30 e
example : tests check_30f6a0731878_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第二十六条（节选）　中小学校主管部门应当完善教职工心理健康教育培训制度，
健全或完善事项
-/
def check_bdab1d75184a_26 : Rule := ⟨.improve, "中小学校主管部门", "教职工心理健康教育培训制度"⟩
theorem rule_bdab1d75184a_26 (e : Evidence) :
    review check_bdab1d75184a_26 e = .missing ↔ gap check_bdab1d75184a_26 e :=
  gap_iff check_bdab1d75184a_26 e
example : tests check_bdab1d75184a_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第二十八条（节选）　广州市教育基金会等慈善组织应当设立中小学生心理健康关爱基金，
建立或设立事项
-/
def check_bdab1d75184a_28 : Rule := ⟨.establish, "广州市教育基金会等慈善组织", "中小学生心理健康关爱基金"⟩
theorem rule_bdab1d75184a_28 (e : Evidence) :
    review check_bdab1d75184a_28 e = .missing ↔ gap check_bdab1d75184a_28 e :=
  gap_iff check_bdab1d75184a_28 e
example : tests check_bdab1d75184a_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第二十三条（节选）　知识城管委会应当建立产业用地评估制度，
建立或设立事项
-/
def check_49c462488d24_23 : Rule := ⟨.establish, "知识城管委会", "产业用地评估制度"⟩
theorem rule_49c462488d24_23 (e : Evidence) :
    review check_49c462488d24_23 e = .missing ↔ gap check_49c462488d24_23 e :=
  gap_iff check_49c462488d24_23 e
example : tests check_49c462488d24_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第三十七条（节选）　知识城管委会应当制定促进政策，
制定文件
-/
def check_49c462488d24_37 : Rule := ⟨.formulate, "知识城管委会", "促进政策"⟩
theorem rule_49c462488d24_37 (e : Evidence) :
    review check_49c462488d24_37 e = .missing ↔ gap check_49c462488d24_37 e :=
  gap_iff check_49c462488d24_37 e
example : tests check_49c462488d24_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第三十九条（节选）　知识城管委会应当制定知识城的创新创业型人才发展规划，
制定文件
-/
def check_49c462488d24_39 : Rule := ⟨.formulate, "知识城管委会", "知识城的创新创业型人才发展规划"⟩
theorem rule_49c462488d24_39 (e : Evidence) :
    review check_49c462488d24_39 e = .missing ↔ gap check_49c462488d24_39 e :=
  gap_iff check_49c462488d24_39 e
example : tests check_49c462488d24_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第五十三条（节选）　知识城管委会应当建立企业知识产权海外应急援助机制，
建立或设立事项
-/
def check_49c462488d24_53 : Rule := ⟨.establish, "知识城管委会", "企业知识产权海外应急援助机制"⟩
theorem rule_49c462488d24_53 (e : Evidence) :
    review check_49c462488d24_53 e = .missing ↔ gap check_49c462488d24_53 e :=
  gap_iff check_49c462488d24_53 e
example : tests check_49c462488d24_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第五十四条（节选）　知识城管委会应当设立知识产权专项资金，
建立或设立事项
-/
def check_49c462488d24_54 : Rule := ⟨.establish, "知识城管委会", "知识产权专项资金"⟩
theorem rule_49c462488d24_54 (e : Evidence) :
    review check_49c462488d24_54 e = .missing ↔ gap check_49c462488d24_54 e :=
  gap_iff check_49c462488d24_54 e
example : tests check_49c462488d24_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第十条（节选）　临空经济区应当建立改革创新的激励机制和容错纠错机制，
建立或设立事项
-/
def check_4c678874e1e1_10 : Rule := ⟨.establish, "临空经济区", "改革创新的激励机制和容错纠错机制"⟩
theorem rule_4c678874e1e1_10 (e : Evidence) :
    review check_4c678874e1e1_10 e = .missing ↔ gap check_4c678874e1e1_10 e :=
  gap_iff check_4c678874e1e1_10 e
example : tests check_4c678874e1e1_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第十五条（节选）　管委会应当建立产业用地评估制度，
建立或设立事项
-/
def check_4c678874e1e1_15 : Rule := ⟨.establish, "管委会", "产业用地评估制度"⟩
theorem rule_4c678874e1e1_15 (e : Evidence) :
    review check_4c678874e1e1_15 e = .missing ↔ gap check_4c678874e1e1_15 e :=
  gap_iff check_4c678874e1e1_15 e
example : tests check_4c678874e1e1_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第二十条（节选）　管委会应当建立产业项目评价机制，
建立或设立事项
-/
def check_4c678874e1e1_20 : Rule := ⟨.establish, "管委会", "产业项目评价机制"⟩
theorem rule_4c678874e1e1_20 (e : Evidence) :
    review check_4c678874e1e1_20 e = .missing ↔ gap check_4c678874e1e1_20 e :=
  gap_iff check_4c678874e1e1_20 e
example : tests check_4c678874e1e1_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第二十三条（节选）　管委会应当将政务服务事项纳入政务服务大厅管理，
纳入或列入事项
-/
def check_4c678874e1e1_23 : Rule := ⟨.includeIn "政务服务大厅管理", "管委会", "政务服务事项"⟩
theorem rule_4c678874e1e1_23 (e : Evidence) :
    review check_4c678874e1e1_23 e = .missing ↔ gap check_4c678874e1e1_23 e :=
  gap_iff check_4c678874e1e1_23 e
example : tests check_4c678874e1e1_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第二十八条（节选）　市人民政府应当建立覆盖全面、稳定、统一且唯一的公共信用代码一码制度，
建立或设立事项
-/
def check_0b518ae15e59_28 : Rule := ⟨.establish, "市人民政府", "覆盖全面、稳定、统一且唯一的公共信用代码一码制度"⟩
theorem rule_0b518ae15e59_28 (e : Evidence) :
    review check_0b518ae15e59_28 e = .missing ↔ gap check_0b518ae15e59_28 e :=
  gap_iff check_0b518ae15e59_28 e
example : tests check_0b518ae15e59_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第三十条（节选）　相关部门应当建立健全本管理领域信用修复制度，
建立与健全事项
-/
def check_0b518ae15e59_30 : Rule := ⟨.both, "相关部门", "本管理领域信用修复制度"⟩
theorem rule_0b518ae15e59_30 (e : Evidence) :
    review check_0b518ae15e59_30 e = .missing ↔ gap check_0b518ae15e59_30 e :=
  gap_iff check_0b518ae15e59_30 e
example : tests check_0b518ae15e59_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第五十五条（节选）　市、区人民政府及其有关部门应当建立常态化的政企沟通机制，
建立或设立事项
-/
def check_0b518ae15e59_55 : Rule := ⟨.establish, "市、区人民政府及其有关部门", "常态化的政企沟通机制"⟩
theorem rule_0b518ae15e59_55 (e : Evidence) :
    review check_0b518ae15e59_55 e = .missing ↔ gap check_0b518ae15e59_55 e :=
  gap_iff check_0b518ae15e59_55 e
example : tests check_0b518ae15e59_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第六十六条（节选）　市人民政府应当建立适应总部机构和研发中心运营的差异化营商管理服务体系。
建立或设立事项
-/
def check_0b518ae15e59_66 : Rule := ⟨.establish, "市人民政府", "适应总部机构和研发中心运营的差异化营商管理服务体系"⟩
theorem rule_0b518ae15e59_66 (e : Evidence) :
    review check_0b518ae15e59_66 e = .missing ↔ gap check_0b518ae15e59_66 e :=
  gap_iff check_0b518ae15e59_66 e
example : tests check_0b518ae15e59_66 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市传统风貌建筑保护规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a
原文节选
第四条（节选）　市、区人民政府应当建立健全传统风貌建筑保护工作机制，
建立与健全事项
-/
def check_c6754fa86e76_4 : Rule := ⟨.both, "市、区人民政府", "传统风貌建筑保护工作机制"⟩
theorem rule_c6754fa86e76_4 (e : Evidence) :
    review check_c6754fa86e76_4 e = .missing ↔ gap check_c6754fa86e76_4 e :=
  gap_iff check_c6754fa86e76_4 e
example : tests check_c6754fa86e76_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第四条（节选）　市、区人民政府应当把供水、用水工作纳入同级国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_4e2181b9fd90_4 : Rule := ⟨.includeIn "同级国民经济和社会发展规划、国土空间规划", "市、区人民政府", "供水、用水工作"⟩
theorem rule_4e2181b9fd90_4 (e : Evidence) :
    review check_4e2181b9fd90_4 e = .missing ↔ gap check_4e2181b9fd90_4 e :=
  gap_iff check_4e2181b9fd90_4 e
example : tests check_4e2181b9fd90_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第十八条（节选）　市、区人民政府应当编制年度重大行政决策目录，
编制文件
-/
def check_d6ee9170b8fc_18 : Rule := ⟨.compile, "市、区人民政府", "年度重大行政决策目录"⟩
theorem rule_d6ee9170b8fc_18 (e : Evidence) :
    review check_d6ee9170b8fc_18 e = .missing ↔ gap check_d6ee9170b8fc_18 e :=
  gap_iff check_d6ee9170b8fc_18 e
example : tests check_d6ee9170b8fc_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第五十七条（节选）　市、区人民政府应当完善工作人员定期学法制度，
健全或完善事项
-/
def check_d6ee9170b8fc_57 : Rule := ⟨.improve, "市、区人民政府", "工作人员定期学法制度"⟩
theorem rule_d6ee9170b8fc_57 (e : Evidence) :
    review check_d6ee9170b8fc_57 e = .missing ↔ gap check_d6ee9170b8fc_57 e :=
  gap_iff check_d6ee9170b8fc_57 e
example : tests check_d6ee9170b8fc_57 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第三十五条（节选）　市、区体育主管部门应当建立全民健身信息服务平台，
建立或设立事项
-/
def check_f8e710213dd4_35 : Rule := ⟨.establish, "市、区体育主管部门", "全民健身信息服务平台"⟩
theorem rule_f8e710213dd4_35 (e : Evidence) :
    review check_f8e710213dd4_35 e = .missing ↔ gap check_f8e710213dd4_35 e :=
  gap_iff check_f8e710213dd4_35 e
example : tests check_f8e710213dd4_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第三十六条（节选）　市、区体育主管部门应当建立健全国民体质监测网络，
建立与健全事项
-/
def check_f8e710213dd4_36 : Rule := ⟨.both, "市、区体育主管部门", "国民体质监测网络"⟩
theorem rule_f8e710213dd4_36 (e : Evidence) :
    review check_f8e710213dd4_36 e = .missing ↔ gap check_f8e710213dd4_36 e :=
  gap_iff check_f8e710213dd4_36 e
example : tests check_f8e710213dd4_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第十九条（节选）　中心馆应当建立全市统一的通用数字信息资源库，
建立或设立事项
-/
def check_c0555304d246_19 : Rule := ⟨.establish, "中心馆", "全市统一的通用数字信息资源库"⟩
theorem rule_c0555304d246_19 (e : Evidence) :
    review check_c0555304d246_19 e = .missing ↔ gap check_c0555304d246_19 e :=
  gap_iff check_c0555304d246_19 e
example : tests check_c0555304d246_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第三十一条（节选）　公共图书馆应当建立文献信息资源采购咨询制度，
建立或设立事项
-/
def check_c0555304d246_31 : Rule := ⟨.establish, "公共图书馆", "文献信息资源采购咨询制度"⟩
theorem rule_c0555304d246_31 (e : Evidence) :
    review check_c0555304d246_31 e = .missing ↔ gap check_c0555304d246_31 e :=
  gap_iff check_c0555304d246_31 e
example : tests check_c0555304d246_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第五十条（节选）　公共图书馆应当建立常态化志愿服务机制，
建立或设立事项
-/
def check_c0555304d246_50 : Rule := ⟨.establish, "公共图书馆", "常态化志愿服务机制"⟩
theorem rule_c0555304d246_50 (e : Evidence) :
    review check_c0555304d246_50 e = .missing ↔ gap check_c0555304d246_50 e :=
  gap_iff check_c0555304d246_50 e
example : tests check_c0555304d246_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市公共场所外语标识管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e65df1c0e84
原文节选
第三条（节选）　市、区人民政府应当将公共场所外语标识管理工作纳入国际交往中心城市、国际消费中心城市建设和城市管理工作。
纳入或列入事项
-/
def check_6b5e15663763_3 : Rule := ⟨.includeIn "国际交往中心城市、国际消费中心城市建设和城市管理工作", "市、区人民政府", "公共场所外语标识管理工作"⟩
theorem rule_6b5e15663763_3 (e : Evidence) :
    review check_6b5e15663763_3 e = .missing ↔ gap check_6b5e15663763_3 e :=
  gap_iff check_6b5e15663763_3 e
example : tests check_6b5e15663763_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第四条（节选）　市、区人民政府应当将养老服务工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9082bdd79955_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "养老服务工作"⟩
theorem rule_9082bdd79955_4 (e : Evidence) :
    review check_9082bdd79955_4 e = .missing ↔ gap check_9082bdd79955_4 e :=
  gap_iff check_9082bdd79955_4 e
example : tests check_9082bdd79955_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第十三条（节选）　市、区人民政府应当将农村养老服务纳入乡村振兴规划，
纳入或列入事项
-/
def check_9082bdd79955_13 : Rule := ⟨.includeIn "乡村振兴规划", "市、区人民政府", "农村养老服务"⟩
theorem rule_9082bdd79955_13 (e : Evidence) :
    review check_9082bdd79955_13 e = .missing ↔ gap check_9082bdd79955_13 e :=
  gap_iff check_9082bdd79955_13 e
example : tests check_9082bdd79955_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第二十二条（节选）　市民政部门应当制定家庭养老床位的有关管理规定。
制定文件
-/
def check_9082bdd79955_22 : Rule := ⟨.formulate, "市民政部门", "家庭养老床位的有关管理规定"⟩
theorem rule_9082bdd79955_22 (e : Evidence) :
    review check_9082bdd79955_22 e = .missing ↔ gap check_9082bdd79955_22 e :=
  gap_iff check_9082bdd79955_22 e
example : tests check_9082bdd79955_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第二十四条（节选）　区民政部门、区居家养老服务指导中心应当建立巡访制度，
建立或设立事项
-/
def check_9082bdd79955_24 : Rule := ⟨.establish, "区民政部门、区居家养老服务指导中心", "巡访制度"⟩
theorem rule_9082bdd79955_24 (e : Evidence) :
    review check_9082bdd79955_24 e = .missing ↔ gap check_9082bdd79955_24 e :=
  gap_iff check_9082bdd79955_24 e
example : tests check_9082bdd79955_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第六十七条（节选）　市、区民政部门应当建立养老服务组织监管信息公开制度，
建立或设立事项
-/
def check_9082bdd79955_67 : Rule := ⟨.establish, "市、区民政部门", "养老服务组织监管信息公开制度"⟩
theorem rule_9082bdd79955_67 (e : Evidence) :
    review check_9082bdd79955_67 e = .missing ↔ gap check_9082bdd79955_67 e :=
  gap_iff check_9082bdd79955_67 e
example : tests check_9082bdd79955_67 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第三条（节选）　市、区应当建立劳动关系三方协商会议制度。
建立或设立事项
-/
def check_a711f98c7327_3 : Rule := ⟨.establish, "市、区", "劳动关系三方协商会议制度"⟩
theorem rule_a711f98c7327_3 (e : Evidence) :
    review check_a711f98c7327_3 e = .missing ↔ gap check_a711f98c7327_3 e :=
  gap_iff check_a711f98c7327_3 e
example : tests check_a711f98c7327_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第二十一条（节选）　市三方协商会议应当制定调停员工作规范和管理办法。
制定文件
-/
def check_a711f98c7327_21 : Rule := ⟨.formulate, "市三方协商会议", "调停员工作规范和管理办法"⟩
theorem rule_a711f98c7327_21 (e : Evidence) :
    review check_a711f98c7327_21 e = .missing ↔ gap check_a711f98c7327_21 e :=
  gap_iff check_a711f98c7327_21 e
example : tests check_a711f98c7327_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第二十条（节选）　南沙新区应当建立和完善集体建设用地使用权的流转机制。
建立与健全事项
-/
def check_2779f59e98d6_20 : Rule := ⟨.both, "南沙新区", "集体建设用地使用权的流转机制"⟩
theorem rule_2779f59e98d6_20 (e : Evidence) :
    review check_2779f59e98d6_20 e = .missing ↔ gap check_2779f59e98d6_20 e :=
  gap_iff check_2779f59e98d6_20 e
example : tests check_2779f59e98d6_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第四十四条（节选）　南沙新区管理机构应当制定南沙新区产业发展规划，
制定文件
-/
def check_2779f59e98d6_44 : Rule := ⟨.formulate, "南沙新区管理机构", "南沙新区产业发展规划"⟩
theorem rule_2779f59e98d6_44 (e : Evidence) :
    review check_2779f59e98d6_44 e = .missing ↔ gap check_2779f59e98d6_44 e :=
  gap_iff check_2779f59e98d6_44 e
example : tests check_2779f59e98d6_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第五十一条（节选）　南沙新区应当设立产学研专项资金，
建立或设立事项
-/
def check_2779f59e98d6_51 : Rule := ⟨.establish, "南沙新区", "产学研专项资金"⟩
theorem rule_2779f59e98d6_51 (e : Evidence) :
    review check_2779f59e98d6_51 e = .missing ↔ gap check_2779f59e98d6_51 e :=
  gap_iff check_2779f59e98d6_51 e
example : tests check_2779f59e98d6_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第五十三条（节选）　南沙新区应当设立知识产权专项资金，
建立或设立事项
-/
def check_2779f59e98d6_53 : Rule := ⟨.establish, "南沙新区", "知识产权专项资金"⟩
theorem rule_2779f59e98d6_53 (e : Evidence) :
    review check_2779f59e98d6_53 e = .missing ↔ gap check_2779f59e98d6_53 e :=
  gap_iff check_2779f59e98d6_53 e
example : tests check_2779f59e98d6_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第五十六条（节选）　南沙新区应当建立高层次人才居住证制度，
建立或设立事项
-/
def check_2779f59e98d6_56 : Rule := ⟨.establish, "南沙新区", "高层次人才居住证制度"⟩
theorem rule_2779f59e98d6_56 (e : Evidence) :
    review check_2779f59e98d6_56 e = .missing ↔ gap check_2779f59e98d6_56 e :=
  gap_iff check_2779f59e98d6_56 e
example : tests check_2779f59e98d6_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第六十八条（节选）　南沙新区应当建立社工职业水平评价制度、人才登记服务和保护制度以及考核评估制度，
建立或设立事项
-/
def check_2779f59e98d6_68 : Rule := ⟨.establish, "南沙新区", "社工职业水平评价制度、人才登记服务和保护制度以及考核评估制度"⟩
theorem rule_2779f59e98d6_68 (e : Evidence) :
    review check_2779f59e98d6_68 e = .missing ↔ gap check_2779f59e98d6_68 e :=
  gap_iff check_2779f59e98d6_68 e
example : tests check_2779f59e98d6_68 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第二十三条（节选）　博物馆应当制定人才发展方案，
制定文件
-/
def check_a7d4bffbd845_23 : Rule := ⟨.formulate, "博物馆", "人才发展方案"⟩
theorem rule_a7d4bffbd845_23 (e : Evidence) :
    review check_a7d4bffbd845_23 e = .missing ↔ gap check_a7d4bffbd845_23 e :=
  gap_iff check_a7d4bffbd845_23 e
example : tests check_a7d4bffbd845_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第二十七条（节选）　市文物行政主管部门应当制定有关藏品征集的管理办法。
制定文件
-/
def check_a7d4bffbd845_27 : Rule := ⟨.formulate, "市文物行政主管部门", "有关藏品征集的管理办法"⟩
theorem rule_a7d4bffbd845_27 (e : Evidence) :
    review check_a7d4bffbd845_27 e = .missing ↔ gap check_a7d4bffbd845_27 e :=
  gap_iff check_a7d4bffbd845_27 e
example : tests check_a7d4bffbd845_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第四十一条（节选）　博物馆应当建立健全相关制度，
建立与健全事项
-/
def check_a7d4bffbd845_41 : Rule := ⟨.both, "博物馆", "相关制度"⟩
theorem rule_a7d4bffbd845_41 (e : Evidence) :
    review check_a7d4bffbd845_41 e = .missing ↔ gap check_a7d4bffbd845_41 e :=
  gap_iff check_a7d4bffbd845_41 e
example : tests check_a7d4bffbd845_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第四十二条（节选）　博物馆应当建立常态化志愿服务机制，
建立或设立事项
-/
def check_a7d4bffbd845_42 : Rule := ⟨.establish, "博物馆", "常态化志愿服务机制"⟩
theorem rule_a7d4bffbd845_42 (e : Evidence) :
    review check_a7d4bffbd845_42 e = .missing ↔ gap check_a7d4bffbd845_42 e :=
  gap_iff check_a7d4bffbd845_42 e
example : tests check_a7d4bffbd845_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第四十七条（节选）　市文物行政主管部门应当建立有公众参与的博物馆评估机制，
建立或设立事项
-/
def check_a7d4bffbd845_47 : Rule := ⟨.establish, "市文物行政主管部门", "有公众参与的博物馆评估机制"⟩
theorem rule_a7d4bffbd845_47 (e : Evidence) :
    review check_a7d4bffbd845_47 e = .missing ↔ gap check_a7d4bffbd845_47 e :=
  gap_iff check_a7d4bffbd845_47 e
example : tests check_a7d4bffbd845_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第二十二条（节选）　商务、市场监督管理、文化广电旅游、教育、互联网信息、城市管理和综合执法等部门应当建立健全反餐饮浪费监管协作和联动机制，
建立与健全事项
-/
def check_dda2d2695802_22 : Rule := ⟨.both, "商务、市场监督管理、文化广电旅游、教育、互联网信息、城市管理和综合执法等部门", "反餐饮浪费监管协作和联动机制"⟩
theorem rule_dda2d2695802_22 (e : Evidence) :
    review check_dda2d2695802_22 e = .missing ↔ gap check_dda2d2695802_22 e :=
  gap_iff check_dda2d2695802_22 e
example : tests check_dda2d2695802_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第六十一条（节选）　各级人民政府应当建立国土空间规划制定、实施、监督、治理全周期、各环节责任倒查和追究机制，
建立或设立事项
-/
def check_394abda6a156_61 : Rule := ⟨.establish, "各级人民政府", "国土空间规划制定、实施、监督、治理全周期、各环节责任倒查和追究机制"⟩
theorem rule_394abda6a156_61 (e : Evidence) :
    review check_394abda6a156_61 e = .missing ↔ gap check_394abda6a156_61 e :=
  gap_iff check_394abda6a156_61 e
example : tests check_394abda6a156_61 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第十六条（节选）　市、区人民政府应当建立城中村改造公众参与机制，
建立或设立事项
-/
def check_b0f3d1000090_16 : Rule := ⟨.establish, "市、区人民政府", "城中村改造公众参与机制"⟩
theorem rule_b0f3d1000090_16 (e : Evidence) :
    review check_b0f3d1000090_16 e = .missing ↔ gap check_b0f3d1000090_16 e :=
  gap_iff check_b0f3d1000090_16 e
example : tests check_b0f3d1000090_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第三十条（节选）　整治提升类城中村改造应当建立政府与村民、社会力量改造资金共担机制。
建立或设立事项
-/
def check_b0f3d1000090_30 : Rule := ⟨.establish, "整治提升类城中村改造", "政府与村民、社会力量改造资金共担机制"⟩
theorem rule_b0f3d1000090_30 (e : Evidence) :
    review check_b0f3d1000090_30 e = .missing ↔ gap check_b0f3d1000090_30 e :=
  gap_iff check_b0f3d1000090_30 e
example : tests check_b0f3d1000090_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第三十五条（节选）　市、区人民政府应当将被征地村民纳入相应的养老等社会保障体系。
纳入或列入事项
-/
def check_b0f3d1000090_35 : Rule := ⟨.includeIn "相应的养老等社会保障体系", "市、区人民政府", "被征地村民"⟩
theorem rule_b0f3d1000090_35 (e : Evidence) :
    review check_b0f3d1000090_35 e = .missing ↔ gap check_b0f3d1000090_35 e :=
  gap_iff check_b0f3d1000090_35 e
example : tests check_b0f3d1000090_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第十一条（节选）　市、区人民政府应当建立城市管理综合执法安全保障机制，
建立或设立事项
-/
def check_cc21165aaf13_11 : Rule := ⟨.establish, "市、区人民政府", "城市管理综合执法安全保障机制"⟩
theorem rule_cc21165aaf13_11 (e : Evidence) :
    review check_cc21165aaf13_11 e = .missing ↔ gap check_cc21165aaf13_11 e :=
  gap_iff check_cc21165aaf13_11 e
example : tests check_cc21165aaf13_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第二十一条（节选）　治安基金的管理和使用，应当建立健全规章制度，
建立与健全事项
-/
def check_c3c0c3cf606d_21 : Rule := ⟨.both, "治安基金的管理和使用，", "规章制度"⟩
theorem rule_c3c0c3cf606d_21 (e : Evidence) :
    review check_c3c0c3cf606d_21 e = .missing ↔ gap check_c3c0c3cf606d_21 e :=
  gap_iff check_c3c0c3cf606d_21 e
example : tests check_c3c0c3cf606d_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第四十五条（节选）　市、区人民政府应当建立应急救援体系，
建立或设立事项
-/
def check_bf01e52da037_45 : Rule := ⟨.establish, "市、区人民政府", "应急救援体系"⟩
theorem rule_bf01e52da037_45 (e : Evidence) :
    review check_bf01e52da037_45 e = .missing ↔ gap check_bf01e52da037_45 e :=
  gap_iff check_bf01e52da037_45 e
example : tests check_bf01e52da037_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第四十九条（节选）　应急管理部门与其他负有安全生产监督管理职责的部门之间应当建立安全生产信息通报制度，
建立或设立事项
-/
def check_bf01e52da037_49 : Rule := ⟨.establish, "应急管理部门与其他负有安全生产监督管理职责的部门之间", "安全生产信息通报制度"⟩
theorem rule_bf01e52da037_49 (e : Evidence) :
    review check_bf01e52da037_49 e = .missing ↔ gap check_bf01e52da037_49 e :=
  gap_iff check_bf01e52da037_49 e
example : tests check_bf01e52da037_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第八条（节选）　价格行政管理部门应当建立合理的巡游出租汽车运价形成机制和动态调整机制，
建立或设立事项
-/
def check_78c65d315673_8 : Rule := ⟨.establish, "价格行政管理部门", "合理的巡游出租汽车运价形成机制和动态调整机制"⟩
theorem rule_78c65d315673_8 (e : Evidence) :
    review check_78c65d315673_8 e = .missing ↔ gap check_78c65d315673_8 e :=
  gap_iff check_78c65d315673_8 e
example : tests check_78c65d315673_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第六条（节选）　市、区人民政府应当将市容环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_96bfb17d468d_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "市容环境卫生事业"⟩
theorem rule_96bfb17d468d_6 (e : Evidence) :
    review check_96bfb17d468d_6 e = .missing ↔ gap check_96bfb17d468d_6 e :=
  gap_iff check_96bfb17d468d_6 e
example : tests check_96bfb17d468d_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第十九条（节选）　市、区城市管理行政主管部门以及街道办事处、镇人民政府应当建立和完善市容环境卫生责任区的监督检查制度，
建立与健全事项
-/
def check_96bfb17d468d_19 : Rule := ⟨.both, "市、区城市管理行政主管部门以及街道办事处、镇人民政府", "市容环境卫生责任区的监督检查制度"⟩
theorem rule_96bfb17d468d_19 (e : Evidence) :
    review check_96bfb17d468d_19 e = .missing ↔ gap check_96bfb17d468d_19 e :=
  gap_iff check_96bfb17d468d_19 e
example : tests check_96bfb17d468d_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第七条（节选）　区、镇、街道社会治安综合治理中心作为平安建设工作平台，应当建立调度、分办、协同等工作机制，
建立或设立事项
-/
def check_139a36455d9b_7 : Rule := ⟨.establish, "区、镇、街道社会治安综合治理中心作为平安建设工作平台，", "调度、分办、协同等工作机制"⟩
theorem rule_139a36455d9b_7 (e : Evidence) :
    review check_139a36455d9b_7 e = .missing ↔ gap check_139a36455d9b_7 e :=
  gap_iff check_139a36455d9b_7 e
example : tests check_139a36455d9b_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第二十三条（节选）　市、区人民政府应当建立健全金融风险防范和处置工作机制，
建立与健全事项
-/
def check_139a36455d9b_23 : Rule := ⟨.both, "市、区人民政府", "金融风险防范和处置工作机制"⟩
theorem rule_139a36455d9b_23 (e : Evidence) :
    review check_139a36455d9b_23 e = .missing ↔ gap check_139a36455d9b_23 e :=
  gap_iff check_139a36455d9b_23 e
example : tests check_139a36455d9b_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第二十八条（节选）　公安机关和网信、通信等相关部门应当完善相关配套制度和标准体系，
健全或完善事项
-/
def check_139a36455d9b_28 : Rule := ⟨.improve, "公安机关和网信、通信等相关部门", "相关配套制度和标准体系"⟩
theorem rule_139a36455d9b_28 (e : Evidence) :
    review check_139a36455d9b_28 e = .missing ↔ gap check_139a36455d9b_28 e :=
  gap_iff check_139a36455d9b_28 e
example : tests check_139a36455d9b_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第三十五条（节选）　镇人民政府、街道办事处应当建立日常巡查制度，
建立或设立事项
-/
def check_139a36455d9b_35 : Rule := ⟨.establish, "镇人民政府、街道办事处", "日常巡查制度"⟩
theorem rule_139a36455d9b_35 (e : Evidence) :
    review check_139a36455d9b_35 e = .missing ↔ gap check_139a36455d9b_35 e :=
  gap_iff check_139a36455d9b_35 e
example : tests check_139a36455d9b_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第三十六条（节选）　公安机关、人民检察院、人民法院、司法行政部门应当建立办理涉及未成年人案件的专业化队伍，
建立或设立事项
-/
def check_139a36455d9b_36 : Rule := ⟨.establish, "公安机关、人民检察院、人民法院、司法行政部门", "办理涉及未成年人案件的专业化队伍"⟩
theorem rule_139a36455d9b_36 (e : Evidence) :
    review check_139a36455d9b_36 e = .missing ↔ gap check_139a36455d9b_36 e :=
  gap_iff check_139a36455d9b_36 e
example : tests check_139a36455d9b_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第四十条（节选）　仲裁机构应当健全仲裁程序，
健全或完善事项
-/
def check_139a36455d9b_40 : Rule := ⟨.improve, "仲裁机构", "仲裁程序"⟩
theorem rule_139a36455d9b_40 (e : Evidence) :
    review check_139a36455d9b_40 e = .missing ↔ gap check_139a36455d9b_40 e :=
  gap_iff check_139a36455d9b_40 e
example : tests check_139a36455d9b_40 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第四十七条（节选）　市平安建设组织协调机构应当建立健全平安建设考核机制，
建立与健全事项
-/
def check_139a36455d9b_47 : Rule := ⟨.both, "市平安建设组织协调机构", "平安建设考核机制"⟩
theorem rule_139a36455d9b_47 (e : Evidence) :
    review check_139a36455d9b_47 e = .missing ↔ gap check_139a36455d9b_47 e :=
  gap_iff check_139a36455d9b_47 e
example : tests check_139a36455d9b_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第二十一条（节选）　市、区人民政府和幼儿园举办者应当健全工资和福利待遇制度，
健全或完善事项
-/
def check_9d783a2744d0_21 : Rule := ⟨.improve, "市、区人民政府和幼儿园举办者", "工资和福利待遇制度"⟩
theorem rule_9d783a2744d0_21 (e : Evidence) :
    review check_9d783a2744d0_21 e = .missing ↔ gap check_9d783a2744d0_21 e :=
  gap_iff check_9d783a2744d0_21 e
example : tests check_9d783a2744d0_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第四十三条（节选）　幼儿园应当建立园长陪餐制度，
建立或设立事项
-/
def check_9d783a2744d0_43 : Rule := ⟨.establish, "幼儿园", "园长陪餐制度"⟩
theorem rule_9d783a2744d0_43 (e : Evidence) :
    review check_9d783a2744d0_43 e = .missing ↔ gap check_9d783a2744d0_43 e :=
  gap_iff check_9d783a2744d0_43 e
example : tests check_9d783a2744d0_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第三条（节选）　市、区人民政府应当将建筑废弃物消纳场、综合利用项目的用地纳入国土空间规划，
纳入或列入事项
-/
def check_a50098e4f01b_3 : Rule := ⟨.includeIn "国土空间规划", "市、区人民政府", "建筑废弃物消纳场、综合利用项目的用地"⟩
theorem rule_a50098e4f01b_3 (e : Evidence) :
    review check_a50098e4f01b_3 e = .missing ↔ gap check_a50098e4f01b_3 e :=
  gap_iff check_a50098e4f01b_3 e
example : tests check_a50098e4f01b_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第八条（节选）　市、区人民政府应当将快递业的发展纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_66dcc5a3f5d9_8 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、区人民政府", "快递业的发展"⟩
theorem rule_66dcc5a3f5d9_8 (e : Evidence) :
    review check_66dcc5a3f5d9_8 e = .missing ↔ gap check_66dcc5a3f5d9_8 e :=
  gap_iff check_66dcc5a3f5d9_8 e
example : tests check_66dcc5a3f5d9_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第十三条（节选）　公安、交通运输等部门和邮政管理部门应当建立健全快递运输保障机制，
建立与健全事项
-/
def check_66dcc5a3f5d9_13 : Rule := ⟨.both, "公安、交通运输等部门和邮政管理部门", "快递运输保障机制"⟩
theorem rule_66dcc5a3f5d9_13 (e : Evidence) :
    review check_66dcc5a3f5d9_13 e = .missing ↔ gap check_66dcc5a3f5d9_13 e :=
  gap_iff check_66dcc5a3f5d9_13 e
example : tests check_66dcc5a3f5d9_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文节选
第四条（节选）　市、区人民政府应当将房屋租赁服务和管理工作所需经费列入本级财政预算，
纳入或列入事项
-/
def check_10f9a8bd0f4f_4 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "房屋租赁服务和管理工作所需经费"⟩
theorem rule_10f9a8bd0f4f_4 (e : Evidence) :
    review check_10f9a8bd0f4f_4 e = .missing ↔ gap check_10f9a8bd0f4f_4 e :=
  gap_iff check_10f9a8bd0f4f_4 e
example : tests check_10f9a8bd0f4f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第四十七条（节选）　水务行政主管部门、生态环境行政管理部门应当建立污水处理监督检查协作机制，
建立或设立事项
-/
def check_a15888d3b283_47 : Rule := ⟨.establish, "水务行政主管部门、生态环境行政管理部门", "污水处理监督检查协作机制"⟩
theorem rule_a15888d3b283_47 (e : Evidence) :
    review check_a15888d3b283_47 e = .missing ↔ gap check_a15888d3b283_47 e :=
  gap_iff check_a15888d3b283_47 e
example : tests check_a15888d3b283_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第六条（节选）　市、区人民政府应当完善土地供应机制，
健全或完善事项
-/
def check_74a02a9f1691_6 : Rule := ⟨.improve, "市、区人民政府", "土地供应机制"⟩
theorem rule_74a02a9f1691_6 (e : Evidence) :
    review check_74a02a9f1691_6 e = .missing ↔ gap check_74a02a9f1691_6 e :=
  gap_iff check_74a02a9f1691_6 e
example : tests check_74a02a9f1691_6 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第十一条（节选）　地方金融管理、科技、知识产权等部门应当健全普惠贷款、科技型中小企业信用贷款、知识产权质押融资贷款的风险补偿机制，
健全或完善事项
-/
def check_74a02a9f1691_11 : Rule := ⟨.improve, "地方金融管理、科技、知识产权等部门", "普惠贷款、科技型中小企业信用贷款、知识产权质押融资贷款的风险补偿机制"⟩
theorem rule_74a02a9f1691_11 (e : Evidence) :
    review check_74a02a9f1691_11 e = .missing ↔ gap check_74a02a9f1691_11 e :=
  gap_iff check_74a02a9f1691_11 e
example : tests check_74a02a9f1691_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第三十条（节选）　工商业联合会应当健全民营经济代表人士综合评价工作机制，
健全或完善事项
-/
def check_74a02a9f1691_30 : Rule := ⟨.improve, "工商业联合会", "民营经济代表人士综合评价工作机制"⟩
theorem rule_74a02a9f1691_30 (e : Evidence) :
    review check_74a02a9f1691_30 e = .missing ↔ gap check_74a02a9f1691_30 e :=
  gap_iff check_74a02a9f1691_30 e
example : tests check_74a02a9f1691_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第三十四条（节选）　市人民政府有关部门应当建立清理和防止拖欠账款长效机制，
建立或设立事项
-/
def check_74a02a9f1691_34 : Rule := ⟨.establish, "市人民政府有关部门", "清理和防止拖欠账款长效机制"⟩
theorem rule_74a02a9f1691_34 (e : Evidence) :
    review check_74a02a9f1691_34 e = .missing ↔ gap check_74a02a9f1691_34 e :=
  gap_iff check_74a02a9f1691_34 e
example : tests check_74a02a9f1691_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70
原文节选
第六条（节选）　镇人民政府、街道办事处应当设立便民服务中心，
建立或设立事项
-/
def check_8965c6c24b5d_6 : Rule := ⟨.establish, "镇人民政府、街道办事处", "便民服务中心"⟩
theorem rule_8965c6c24b5d_6 (e : Evidence) :
    review check_8965c6c24b5d_6 e = .missing ↔ gap check_8965c6c24b5d_6 e :=
  gap_iff check_8965c6c24b5d_6 e
example : tests check_8965c6c24b5d_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第六十八条（节选）　市、区人民政府应当建立数字政府与智慧城市协调工作机制，
建立或设立事项
-/
def check_7fd2a85a6232_68 : Rule := ⟨.establish, "市、区人民政府", "数字政府与智慧城市协调工作机制"⟩
theorem rule_7fd2a85a6232_68 (e : Evidence) :
    review check_7fd2a85a6232_68 e = .missing ↔ gap check_7fd2a85a6232_68 e :=
  gap_iff check_7fd2a85a6232_68 e
example : tests check_7fd2a85a6232_68 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第五条（节选）　市、区人民政府及其部门应当建立首席数据官制度。
建立或设立事项
-/
def check_97846c2bffa8_5 : Rule := ⟨.establish, "市、区人民政府及其部门", "首席数据官制度"⟩
theorem rule_97846c2bffa8_5 (e : Evidence) :
    review check_97846c2bffa8_5 e = .missing ↔ gap check_97846c2bffa8_5 e :=
  gap_iff check_97846c2bffa8_5 e
example : tests check_97846c2bffa8_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第二十二条（节选）　市、区人民政府应当建立健全公共数据管理和发展工作评估机制，
建立与健全事项
-/
def check_97846c2bffa8_22 : Rule := ⟨.both, "市、区人民政府", "公共数据管理和发展工作评估机制"⟩
theorem rule_97846c2bffa8_22 (e : Evidence) :
    review check_97846c2bffa8_22 e = .missing ↔ gap check_97846c2bffa8_22 e :=
  gap_iff check_97846c2bffa8_22 e
example : tests check_97846c2bffa8_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第三十八条（节选）　市、区人民政府及其有关部门应当建立应急预警、响应、支援处理和事后恢复等数据安全应急处置机制。
建立或设立事项
-/
def check_97846c2bffa8_38 : Rule := ⟨.establish, "市、区人民政府及其有关部门", "应急预警、响应、支援处理和事后恢复等数据安全应急处置机制"⟩
theorem rule_97846c2bffa8_38 (e : Evidence) :
    review check_97846c2bffa8_38 e = .missing ↔ gap check_97846c2bffa8_38 e :=
  gap_iff check_97846c2bffa8_38 e
example : tests check_97846c2bffa8_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第七条（节选）　市、区人民政府应当将文物保护工作纳入本级国民经济和社会发展计划，
纳入或列入事项
-/
def check_e055e87aa3da_7 : Rule := ⟨.includeIn "本级国民经济和社会发展计划", "市、区人民政府", "文物保护工作"⟩
theorem rule_e055e87aa3da_7 (e : Evidence) :
    review check_e055e87aa3da_7 e = .missing ↔ gap check_e055e87aa3da_7 e :=
  gap_iff check_e055e87aa3da_7 e
example : tests check_e055e87aa3da_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第五条（节选）　市、区人民政府应当把旅游业的发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f7b9a5611aae_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "旅游业的发展"⟩
theorem rule_f7b9a5611aae_5 (e : Evidence) :
    review check_f7b9a5611aae_5 e = .missing ↔ gap check_f7b9a5611aae_5 e :=
  gap_iff check_f7b9a5611aae_5 e
example : tests check_f7b9a5611aae_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第十四条（节选）　市、区人民政府应当制定学前教育发展规划，
制定文件
-/
def check_d166b0c88325_14 : Rule := ⟨.formulate, "市、区人民政府", "学前教育发展规划"⟩
theorem rule_d166b0c88325_14 (e : Evidence) :
    review check_d166b0c88325_14 e = .missing ↔ gap check_d166b0c88325_14 e :=
  gap_iff check_d166b0c88325_14 e
example : tests check_d166b0c88325_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第十六条（节选）　市人民政府应当制定特殊教育和专门教育发展规划，
制定文件
-/
def check_d166b0c88325_16 : Rule := ⟨.formulate, "市人民政府", "特殊教育和专门教育发展规划"⟩
theorem rule_d166b0c88325_16 (e : Evidence) :
    review check_d166b0c88325_16 e = .missing ↔ gap check_d166b0c88325_16 e :=
  gap_iff check_d166b0c88325_16 e
example : tests check_d166b0c88325_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第十八条（节选）　教育行政管理部门应当建立校服等学生生活用品的安全与采购管理制度，
建立或设立事项
-/
def check_d166b0c88325_18 : Rule := ⟨.establish, "教育行政管理部门", "校服等学生生活用品的安全与采购管理制度"⟩
theorem rule_d166b0c88325_18 (e : Evidence) :
    review check_d166b0c88325_18 e = .missing ↔ gap check_d166b0c88325_18 e :=
  gap_iff check_d166b0c88325_18 e
example : tests check_d166b0c88325_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第五条（节选）　市、区人民政府应当将森林公园建设纳入社会和生态环境建设发展规划，
纳入或列入事项
-/
def check_0b64f3448075_5 : Rule := ⟨.includeIn "社会和生态环境建设发展规划", "市、区人民政府", "森林公园建设"⟩
theorem rule_0b64f3448075_5 (e : Evidence) :
    review check_0b64f3448075_5 e = .missing ↔ gap check_0b64f3448075_5 e :=
  gap_iff check_0b64f3448075_5 e
example : tests check_0b64f3448075_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第五条（节选）　市、区水务行政主管部门应当建立水务日常巡查制度，
建立或设立事项
-/
def check_ec3525720597_5 : Rule := ⟨.establish, "市、区水务行政主管部门", "水务日常巡查制度"⟩
theorem rule_ec3525720597_5 (e : Evidence) :
    review check_ec3525720597_5 e = .missing ↔ gap check_ec3525720597_5 e :=
  gap_iff check_ec3525720597_5 e
example : tests check_ec3525720597_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第三十一条（节选）　城市管理行政主管部门以及街道办事处、镇人民政府应当建立水域市容环境卫生监督检查制度，
建立或设立事项
-/
def check_d3b001ac09d2_31 : Rule := ⟨.establish, "城市管理行政主管部门以及街道办事处、镇人民政府", "水域市容环境卫生监督检查制度"⟩
theorem rule_d3b001ac09d2_31 (e : Evidence) :
    review check_d3b001ac09d2_31 e = .missing ↔ gap check_d3b001ac09d2_31 e :=
  gap_iff check_d3b001ac09d2_31 e
example : tests check_d3b001ac09d2_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第三十三条（节选）　市城市管理行政主管部门应当建立执法协作长效机制，
建立或设立事项
-/
def check_d3b001ac09d2_33 : Rule := ⟨.establish, "市城市管理行政主管部门", "执法协作长效机制"⟩
theorem rule_d3b001ac09d2_33 (e : Evidence) :
    review check_d3b001ac09d2_33 e = .missing ↔ gap check_d3b001ac09d2_33 e :=
  gap_iff check_d3b001ac09d2_33 e
example : tests check_d3b001ac09d2_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第三十条（节选）　市、区人民政府应当健全消防救援队伍职业保障机制，
健全或完善事项
-/
def check_6ed59a425910_30 : Rule := ⟨.improve, "市、区人民政府", "消防救援队伍职业保障机制"⟩
theorem rule_6ed59a425910_30 (e : Evidence) :
    review check_6ed59a425910_30 e = .missing ↔ gap check_6ed59a425910_30 e :=
  gap_iff check_6ed59a425910_30 e
example : tests check_6ed59a425910_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第三十五条（节选）　消防救援、住房城乡建设、市场监督管理等有关部门和机构，应当建立消防技术服务机构联合监管机制，
建立或设立事项
-/
def check_6ed59a425910_35 : Rule := ⟨.establish, "消防救援、住房城乡建设、市场监督管理等有关部门和机构，", "消防技术服务机构联合监管机制"⟩
theorem rule_6ed59a425910_35 (e : Evidence) :
    review check_6ed59a425910_35 e = .missing ↔ gap check_6ed59a425910_35 e :=
  gap_iff check_6ed59a425910_35 e
example : tests check_6ed59a425910_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第三十二条（节选）　市、区人民政府应当建立湿地保护目标责任制，
建立或设立事项
-/
def check_67d15eb20b3b_32 : Rule := ⟨.establish, "市、区人民政府", "湿地保护目标责任制"⟩
theorem rule_67d15eb20b3b_32 (e : Evidence) :
    review check_67d15eb20b3b_32 e = .missing ↔ gap check_67d15eb20b3b_32 e :=
  gap_iff check_67d15eb20b3b_32 e
example : tests check_67d15eb20b3b_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第四十八条（节选）　市、区人民政府应当建立健全生活垃圾源头减量和分类的综合考核制度，
建立与健全事项
-/
def check_b0306e9adc9d_48 : Rule := ⟨.both, "市、区人民政府", "生活垃圾源头减量和分类的综合考核制度"⟩
theorem rule_b0306e9adc9d_48 (e : Evidence) :
    review check_b0306e9adc9d_48 e = .missing ↔ gap check_b0306e9adc9d_48 e :=
  gap_iff check_b0306e9adc9d_48 e
example : tests check_b0306e9adc9d_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第五条（节选）　市人民政府应当建立协调机制，
建立或设立事项
-/
def check_3eb914793bf4_5 : Rule := ⟨.establish, "市人民政府", "协调机制"⟩
theorem rule_3eb914793bf4_5 (e : Evidence) :
    review check_3eb914793bf4_5 e = .missing ↔ gap check_3eb914793bf4_5 e :=
  gap_iff check_3eb914793bf4_5 e
example : tests check_3eb914793bf4_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第四条（节选）　市、区人民政府应当将矛盾纠纷化解工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ebb6bed89426_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "矛盾纠纷化解工作"⟩
theorem rule_ebb6bed89426_4 (e : Evidence) :
    review check_ebb6bed89426_4 e = .missing ↔ gap check_ebb6bed89426_4 e :=
  gap_iff check_ebb6bed89426_4 e
example : tests check_ebb6bed89426_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第八条（节选）　各级机关、人民团体、企业事业单位和其他社会组织应当建立健全本单位内部矛盾纠纷预防化解工作责任制，
建立与健全事项
-/
def check_ebb6bed89426_8 : Rule := ⟨.both, "各级机关、人民团体、企业事业单位和其他社会组织", "本单位内部矛盾纠纷预防化解工作责任制"⟩
theorem rule_ebb6bed89426_8 (e : Evidence) :
    review check_ebb6bed89426_8 e = .missing ↔ gap check_ebb6bed89426_8 e :=
  gap_iff check_ebb6bed89426_8 e
example : tests check_ebb6bed89426_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第二十二条（节选）　交易会、展销会、博览会等会展活动举办方应当建立现场调解机制，
建立或设立事项
-/
def check_ebb6bed89426_22 : Rule := ⟨.establish, "交易会、展销会、博览会等会展活动举办方", "现场调解机制"⟩
theorem rule_ebb6bed89426_22 (e : Evidence) :
    review check_ebb6bed89426_22 e = .missing ↔ gap check_ebb6bed89426_22 e :=
  gap_iff check_ebb6bed89426_22 e
example : tests check_ebb6bed89426_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第五条（节选）　市、区人民政府应当将社会工作服务发展纳入本级国民经济与社会发展规划，
纳入或列入事项
-/
def check_6b7cfa451e48_5 : Rule := ⟨.includeIn "本级国民经济与社会发展规划", "市、区人民政府", "社会工作服务发展"⟩
theorem rule_6b7cfa451e48_5 (e : Evidence) :
    review check_6b7cfa451e48_5 e = .missing ↔ gap check_6b7cfa451e48_5 e :=
  gap_iff check_6b7cfa451e48_5 e
example : tests check_6b7cfa451e48_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第十一条（节选）　幼儿园应当把科学启蒙教育纳入幼儿教育的内容。
纳入或列入事项
-/
def check_4b067e99f7ea_11 : Rule := ⟨.includeIn "幼儿教育的内容", "幼儿园", "科学启蒙教育"⟩
theorem rule_4b067e99f7ea_11 (e : Evidence) :
    review check_4b067e99f7ea_11 e = .missing ↔ gap check_4b067e99f7ea_11 e :=
  gap_iff check_4b067e99f7ea_11 e
example : tests check_4b067e99f7ea_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第十九条（节选）　市、区人民政府应当将科普场馆、设施的建设纳入本级城市发展规划和基本建设计划，
纳入或列入事项
-/
def check_4b067e99f7ea_19 : Rule := ⟨.includeIn "本级城市发展规划和基本建设计划", "市、区人民政府", "科普场馆、设施的建设"⟩
theorem rule_4b067e99f7ea_19 (e : Evidence) :
    review check_4b067e99f7ea_19 e = .missing ↔ gap check_4b067e99f7ea_19 e :=
  gap_iff check_4b067e99f7ea_19 e
example : tests check_4b067e99f7ea_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第二十一条（节选）　市、区人民政府应当制定政策措施，
制定文件
-/
def check_ff3556877d73_21 : Rule := ⟨.formulate, "市、区人民政府", "政策措施"⟩
theorem rule_ff3556877d73_21 (e : Evidence) :
    review check_ff3556877d73_21 e = .missing ↔ gap check_ff3556877d73_21 e :=
  gap_iff check_ff3556877d73_21 e
example : tests check_ff3556877d73_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第三十四条（节选）　市、区人民政府应当将财政性科技经费纳入本级财政预算，
纳入或列入事项
-/
def check_ff3556877d73_34 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "财政性科技经费"⟩
theorem rule_ff3556877d73_34 (e : Evidence) :
    review check_ff3556877d73_34 e = .missing ↔ gap check_ff3556877d73_34 e :=
  gap_iff check_ff3556877d73_34 e
example : tests check_ff3556877d73_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第四十条（节选）　市、区人民政府应当建立健全科技企业多层次资本市场扶持制度，
建立与健全事项
-/
def check_ff3556877d73_40 : Rule := ⟨.both, "市、区人民政府", "科技企业多层次资本市场扶持制度"⟩
theorem rule_ff3556877d73_40 (e : Evidence) :
    review check_ff3556877d73_40 e = .missing ↔ gap check_ff3556877d73_40 e :=
  gap_iff check_ff3556877d73_40 e
example : tests check_ff3556877d73_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第六十九条（节选）　市、区人民政府应当建立科技创新决策专家、企业咨询机制，
建立或设立事项
-/
def check_ff3556877d73_69 : Rule := ⟨.establish, "市、区人民政府", "科技创新决策专家、企业咨询机制"⟩
theorem rule_ff3556877d73_69 (e : Evidence) :
    review check_ff3556877d73_69 e = .missing ↔ gap check_ff3556877d73_69 e :=
  gap_iff check_ff3556877d73_69 e
example : tests check_ff3556877d73_69 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第十条（节选）　教育行政主管部门、人力资源和社会保障行政管理部门应当建立健全职业学校毕业生就业创业服务体系，
建立与健全事项
-/
def check_3b41dc34f9c9_10 : Rule := ⟨.both, "教育行政主管部门、人力资源和社会保障行政管理部门", "职业学校毕业生就业创业服务体系"⟩
theorem rule_3b41dc34f9c9_10 (e : Evidence) :
    review check_3b41dc34f9c9_10 e = .missing ↔ gap check_3b41dc34f9c9_10 e :=
  gap_iff check_3b41dc34f9c9_10 e
example : tests check_3b41dc34f9c9_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第十二条（节选）　市教育行政主管部门、人力资源和社会保障行政管理部门应当建立健全职业教育质量评价体系，
建立与健全事项
-/
def check_3b41dc34f9c9_12 : Rule := ⟨.both, "市教育行政主管部门、人力资源和社会保障行政管理部门", "职业教育质量评价体系"⟩
theorem rule_3b41dc34f9c9_12 (e : Evidence) :
    review check_3b41dc34f9c9_12 e = .missing ↔ gap check_3b41dc34f9c9_12 e :=
  gap_iff check_3b41dc34f9c9_12 e
example : tests check_3b41dc34f9c9_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第十七条（节选）　市规划和自然资源行政管理部门应当将职业学校基本建设纳入国土空间规划，
纳入或列入事项
-/
def check_3b41dc34f9c9_17 : Rule := ⟨.includeIn "国土空间规划", "市规划和自然资源行政管理部门", "职业学校基本建设"⟩
theorem rule_3b41dc34f9c9_17 (e : Evidence) :
    review check_3b41dc34f9c9_17 e = .missing ↔ gap check_3b41dc34f9c9_17 e :=
  gap_iff check_3b41dc34f9c9_17 e
example : tests check_3b41dc34f9c9_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第八条（节选）　市、区人民政府应当建立违法建设长效防控机制，
建立或设立事项
-/
def check_a4f4e0273283_8 : Rule := ⟨.establish, "市、区人民政府", "违法建设长效防控机制"⟩
theorem rule_a4f4e0273283_8 (e : Evidence) :
    review check_a4f4e0273283_8 e = .missing ↔ gap check_a4f4e0273283_8 e :=
  gap_iff check_a4f4e0273283_8 e
example : tests check_a4f4e0273283_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市野生动物放生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72537fd1ab8
原文节选
第五条（节选）　市林业部门、市农业农村部门应当制定公布并适时更新适合放生地野外生存的野生动物当地物种名录。
制定文件
-/
def check_6e6f504ab947_5 : Rule := ⟨.formulate, "市林业部门、市农业农村部门", "公布并适时更新适合放生地野外生存的野生动物当地物种名录"⟩
theorem rule_6e6f504ab947_5 (e : Evidence) :
    review check_6e6f504ab947_5 e = .missing ↔ gap check_6e6f504ab947_5 e :=
  gap_iff check_6e6f504ab947_5 e
example : tests check_6e6f504ab947_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第七条（节选）　司法行政部门应当将本规定纳入法治宣传教育活动的内容。
纳入或列入事项
-/
def check_670724c0a563_7 : Rule := ⟨.includeIn "法治宣传教育活动的内容", "司法行政部门", "本规定"⟩
theorem rule_670724c0a563_7 (e : Evidence) :
    review check_670724c0a563_7 e = .missing ↔ gap check_670724c0a563_7 e :=
  gap_iff check_670724c0a563_7 e
example : tests check_670724c0a563_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第十条（节选）　管委会应当建立城市发展战略规划和国土空间规划定期评估制度，
建立或设立事项
-/
def check_fcb849798720_10 : Rule := ⟨.establish, "管委会", "城市发展战略规划和国土空间规划定期评估制度"⟩
theorem rule_fcb849798720_10 (e : Evidence) :
    review check_fcb849798720_10 e = .missing ↔ gap check_fcb849798720_10 e :=
  gap_iff check_fcb849798720_10 e
example : tests check_fcb849798720_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第十三条（节选）　管委会应当完善产业用地土地使用权流转机制，
健全或完善事项
-/
def check_fcb849798720_13 : Rule := ⟨.improve, "管委会", "产业用地土地使用权流转机制"⟩
theorem rule_fcb849798720_13 (e : Evidence) :
    review check_fcb849798720_13 e = .missing ↔ gap check_fcb849798720_13 e :=
  gap_iff check_fcb849798720_13 e
example : tests check_fcb849798720_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第十九条（节选）　管委会应当制定支持传统产业改造提升和先进制造业、战略性新兴产业促进政策，
制定文件
-/
def check_fcb849798720_19 : Rule := ⟨.formulate, "管委会", "支持传统产业改造提升和先进制造业、战略性新兴产业促进政策"⟩
theorem rule_fcb849798720_19 (e : Evidence) :
    review check_fcb849798720_19 e = .missing ↔ gap check_fcb849798720_19 e :=
  gap_iff check_fcb849798720_19 e
example : tests check_fcb849798720_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第二十二条（节选）　市地方金融管理部门、管委会应当制定政策措施，
制定文件
-/
def check_fcb849798720_22 : Rule := ⟨.formulate, "市地方金融管理部门、管委会", "政策措施"⟩
theorem rule_fcb849798720_22 (e : Evidence) :
    review check_fcb849798720_22 e = .missing ↔ gap check_fcb849798720_22 e :=
  gap_iff check_fcb849798720_22 e
example : tests check_fcb849798720_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第二十三条（节选）　管委会应当建立健全外商投资服务体系，
建立与健全事项
-/
def check_fcb849798720_23 : Rule := ⟨.both, "管委会", "外商投资服务体系"⟩
theorem rule_fcb849798720_23 (e : Evidence) :
    review check_fcb849798720_23 e = .missing ↔ gap check_fcb849798720_23 e :=
  gap_iff check_fcb849798720_23 e
example : tests check_fcb849798720_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第二十七条（节选）　管委会应当建立新技术、新产业、新业态、新模式等新型经济形态包容审慎监管工作机制，
建立或设立事项
-/
def check_fcb849798720_27 : Rule := ⟨.establish, "管委会", "新技术、新产业、新业态、新模式等新型经济形态包容审慎监管工作机制"⟩
theorem rule_fcb849798720_27 (e : Evidence) :
    review check_fcb849798720_27 e = .missing ↔ gap check_fcb849798720_27 e :=
  gap_iff check_fcb849798720_27 e
example : tests check_fcb849798720_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第三十条（节选）　管委会应当完善人才政策和服务保障体系，
健全或完善事项
-/
def check_fcb849798720_30 : Rule := ⟨.improve, "管委会", "人才政策和服务保障体系"⟩
theorem rule_fcb849798720_30 (e : Evidence) :
    review check_fcb849798720_30 e = .missing ↔ gap check_fcb849798720_30 e :=
  gap_iff check_fcb849798720_30 e
example : tests check_fcb849798720_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
