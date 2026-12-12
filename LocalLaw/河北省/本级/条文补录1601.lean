import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第六条（节选）　本省应当建立自贸试验区改革发展评估机制，
建立或设立事项
-/
def check_655c23a0381a_6 : Rule := ⟨.establish, "本省", "自贸试验区改革发展评估机制"⟩
theorem rule_655c23a0381a_6 (e : Evidence) :
    review check_655c23a0381a_6 e = .missing ↔ gap check_655c23a0381a_6 e :=
  gap_iff check_655c23a0381a_6 e
example : tests check_655c23a0381a_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第十条（节选）　各片区所在地设区的市、雄安新区应当设立自贸试验区推进工作领导小组，
建立或设立事项
-/
def check_655c23a0381a_10 : Rule := ⟨.establish, "各片区所在地设区的市、雄安新区", "自贸试验区推进工作领导小组"⟩
theorem rule_655c23a0381a_10 (e : Evidence) :
    review check_655c23a0381a_10 e = .missing ↔ gap check_655c23a0381a_10 e :=
  gap_iff check_655c23a0381a_10 e
example : tests check_655c23a0381a_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第十一条（节选）　各片区所在地设区的市、雄安新区应当设立自贸试验区管理机构，
建立或设立事项
-/
def check_655c23a0381a_11 : Rule := ⟨.establish, "各片区所在地设区的市、雄安新区", "自贸试验区管理机构"⟩
theorem rule_655c23a0381a_11 (e : Evidence) :
    review check_655c23a0381a_11 e = .missing ↔ gap check_655c23a0381a_11 e :=
  gap_iff check_655c23a0381a_11 e
example : tests check_655c23a0381a_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第十七条（节选）　自贸试验区应当建立健全外商投资促进机制，
建立与健全事项
-/
def check_655c23a0381a_17 : Rule := ⟨.both, "自贸试验区", "外商投资促进机制"⟩
theorem rule_655c23a0381a_17 (e : Evidence) :
    review check_655c23a0381a_17 e = .missing ↔ gap check_655c23a0381a_17 e :=
  gap_iff check_655c23a0381a_17 e
example : tests check_655c23a0381a_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第二十条（节选）　自贸试验区应当完善境外投资综合服务和风险防控体系，
健全或完善事项
-/
def check_655c23a0381a_20 : Rule := ⟨.improve, "自贸试验区", "境外投资综合服务和风险防控体系"⟩
theorem rule_655c23a0381a_20 (e : Evidence) :
    review check_655c23a0381a_20 e = .missing ↔ gap check_655c23a0381a_20 e :=
  gap_iff check_655c23a0381a_20 e
example : tests check_655c23a0381a_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第三十八条（节选）　自贸试验区应当建立健全京津冀协作机制，
建立与健全事项
-/
def check_655c23a0381a_38 : Rule := ⟨.both, "自贸试验区", "京津冀协作机制"⟩
theorem rule_655c23a0381a_38 (e : Evidence) :
    review check_655c23a0381a_38 e = .missing ↔ gap check_655c23a0381a_38 e :=
  gap_iff check_655c23a0381a_38 e
example : tests check_655c23a0381a_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第四十九条（节选）　自贸试验区应当完善公众参与制度，
健全或完善事项
-/
def check_655c23a0381a_49 : Rule := ⟨.improve, "自贸试验区", "公众参与制度"⟩
theorem rule_655c23a0381a_49 (e : Evidence) :
    review check_655c23a0381a_49 e = .missing ↔ gap check_655c23a0381a_49 e :=
  gap_iff check_655c23a0381a_49 e
example : tests check_655c23a0381a_49 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第五十三条（节选）　自贸试验区应当建立健全政府信息公开机制，
建立与健全事项
-/
def check_655c23a0381a_53 : Rule := ⟨.both, "自贸试验区", "政府信息公开机制"⟩
theorem rule_655c23a0381a_53 (e : Evidence) :
    review check_655c23a0381a_53 e = .missing ↔ gap check_655c23a0381a_53 e :=
  gap_iff check_655c23a0381a_53 e
example : tests check_655c23a0381a_53 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第五十九条（节选）　自贸试验区应当建立高端创新人才和急需人才特殊保障制度，
建立或设立事项
-/
def check_655c23a0381a_59 : Rule := ⟨.establish, "自贸试验区", "高端创新人才和急需人才特殊保障制度"⟩
theorem rule_655c23a0381a_59 (e : Evidence) :
    review check_655c23a0381a_59 e = .missing ↔ gap check_655c23a0381a_59 e :=
  gap_iff check_655c23a0381a_59 e
example : tests check_655c23a0381a_59 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第六十一条（节选）　自贸试验区应当建立人才奖励制度，
建立或设立事项
-/
def check_655c23a0381a_61 : Rule := ⟨.establish, "自贸试验区", "人才奖励制度"⟩
theorem rule_655c23a0381a_61 (e : Evidence) :
    review check_655c23a0381a_61 e = .missing ↔ gap check_655c23a0381a_61 e :=
  gap_iff check_655c23a0381a_61 e
example : tests check_655c23a0381a_61 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第四条（节选）　省人民政府应当建立健全防火责任机制和依法监管机制，
建立与健全事项
-/
def check_53829ec33b70_4 : Rule := ⟨.both, "省人民政府", "防火责任机制和依法监管机制"⟩
theorem rule_53829ec33b70_4 (e : Evidence) :
    review check_53829ec33b70_4 e = .missing ↔ gap check_53829ec33b70_4 e :=
  gap_iff check_53829ec33b70_4 e
example : tests check_53829ec33b70_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第二十二条（节选）　对古树名木应当建立专门档案，
建立或设立事项
-/
def check_110a8015eabd_22 : Rule := ⟨.establish, "对古树名木", "专门档案"⟩
theorem rule_110a8015eabd_22 (e : Evidence) :
    review check_110a8015eabd_22 e = .missing ↔ gap check_110a8015eabd_22 e :=
  gap_iff check_110a8015eabd_22 e
example : tests check_110a8015eabd_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第二十一条（节选）　县级以上人民政府中小企业促进工作综合管理部门应当制定发布中小企业数字化发展评价标准及评价模型、中小企业数字化转型指南，
制定文件
-/
def check_8d41e432a84e_21 : Rule := ⟨.formulate, "县级以上人民政府中小企业促进工作综合管理部门", "发布中小企业数字化发展评价标准及评价模型、中小企业数字化转型指南"⟩
theorem rule_8d41e432a84e_21 (e : Evidence) :
    review check_8d41e432a84e_21 e = .missing ↔ gap check_8d41e432a84e_21 e :=
  gap_iff check_8d41e432a84e_21 e
example : tests check_8d41e432a84e_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第十四条（节选）　县（市、区）、乡镇人民政府应当建立监督举报制度，
建立或设立事项
-/
def check_7b6cd4d00a7e_14 : Rule := ⟨.establish, "县（市、区）、乡镇人民政府", "监督举报制度"⟩
theorem rule_7b6cd4d00a7e_14 (e : Evidence) :
    review check_7b6cd4d00a7e_14 e = .missing ↔ gap check_7b6cd4d00a7e_14 e :=
  gap_iff check_7b6cd4d00a7e_14 e
example : tests check_7b6cd4d00a7e_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第六条（节选）　政府投资工程应当完善建设管理模式，
健全或完善事项
-/
def check_3689c9359565_6 : Rule := ⟨.improve, "政府投资工程", "建设管理模式"⟩
theorem rule_3689c9359565_6 (e : Evidence) :
    review check_3689c9359565_6 e = .missing ↔ gap check_3689c9359565_6 e :=
  gap_iff check_3689c9359565_6 e
example : tests check_3689c9359565_6 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第十六条（节选）　住房城乡建设行政主管部门、人力资源社会保障部门应当建立完善本行政区域建筑工人实名制管理平台，
建立与健全事项
-/
def check_3689c9359565_16 : Rule := ⟨.both, "住房城乡建设行政主管部门、人力资源社会保障部门", "本行政区域建筑工人实名制管理平台"⟩
theorem rule_3689c9359565_16 (e : Evidence) :
    review check_3689c9359565_16 e = .missing ↔ gap check_3689c9359565_16 e :=
  gap_iff check_3689c9359565_16 e
example : tests check_3689c9359565_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第九条（节选）　建设单位应当建立扬尘污染防治责任制度，
建立或设立事项
-/
def check_0f9c5f9df0f8_9 : Rule := ⟨.establish, "建设单位", "扬尘污染防治责任制度"⟩
theorem rule_0f9c5f9df0f8_9 (e : Evidence) :
    review check_0f9c5f9df0f8_9 e = .missing ↔ gap check_0f9c5f9df0f8_9 e :=
  gap_iff check_0f9c5f9df0f8_9 e
example : tests check_0f9c5f9df0f8_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文节选
第十条（节选）　海事管理机构、渔业主管部门、市场监督管理部门应当建立船舶燃油油品质量信息通报和社会公开机制、投诉举报受理处置机制，
建立或设立事项
-/
def check_af2fb4a244c4_10 : Rule := ⟨.establish, "海事管理机构、渔业主管部门、市场监督管理部门", "船舶燃油油品质量信息通报和社会公开机制、投诉举报受理处置机制"⟩
theorem rule_af2fb4a244c4_10 (e : Evidence) :
    review check_af2fb4a244c4_10 e = .missing ↔ gap check_af2fb4a244c4_10 e :=
  gap_iff check_af2fb4a244c4_10 e
example : tests check_af2fb4a244c4_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第二十条（节选）　单位食堂应当健全节约用餐管理规范和监督检查制度，
健全或完善事项
-/
def check_18b160e79133_20 : Rule := ⟨.improve, "单位食堂", "节约用餐管理规范和监督检查制度"⟩
theorem rule_18b160e79133_20 (e : Evidence) :
    review check_18b160e79133_20 e = .missing ↔ gap check_18b160e79133_20 e :=
  gap_iff check_18b160e79133_20 e
example : tests check_18b160e79133_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第五条（节选）　省人大常委会应当完善地方立法体制、工作机制和立法程序。
健全或完善事项
-/
def check_1d20e7b2c661_5 : Rule := ⟨.improve, "省人大常委会", "地方立法体制、工作机制和立法程序"⟩
theorem rule_1d20e7b2c661_5 (e : Evidence) :
    review check_1d20e7b2c661_5 e = .missing ↔ gap check_1d20e7b2c661_5 e :=
  gap_iff check_1d20e7b2c661_5 e
example : tests check_1d20e7b2c661_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第十条（节选）　法制委员会应当建立和完善各方面意见反馈机制。
建立与健全事项
-/
def check_1d20e7b2c661_10 : Rule := ⟨.both, "法制委员会", "各方面意见反馈机制"⟩
theorem rule_1d20e7b2c661_10 (e : Evidence) :
    review check_1d20e7b2c661_10 e = .missing ↔ gap check_1d20e7b2c661_10 e :=
  gap_iff check_1d20e7b2c661_10 e
example : tests check_1d20e7b2c661_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门应当建立企业民主管理举报投诉制度，
建立或设立事项
-/
def check_0137303619b7_47 : Rule := ⟨.establish, "县级以上人民政府及其有关部门", "企业民主管理举报投诉制度"⟩
theorem rule_0137303619b7_47 (e : Evidence) :
    review check_0137303619b7_47 e = .missing ↔ gap check_0137303619b7_47 e :=
  gap_iff check_0137303619b7_47 e
example : tests check_0137303619b7_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第十三条（节选）　省科学技术主管部门应当将竞赛技术创新创造优秀成果纳入省科学技术进步奖和省技术发明奖评选范围。
纳入或列入事项
-/
def check_a2bb8f6914d8_13 : Rule := ⟨.includeIn "省科学技术进步奖和省技术发明奖评选范围", "省科学技术主管部门", "竞赛技术创新创造优秀成果"⟩
theorem rule_a2bb8f6914d8_13 (e : Evidence) :
    review check_a2bb8f6914d8_13 e = .missing ↔ gap check_a2bb8f6914d8_13 e :=
  gap_iff check_a2bb8f6914d8_13 e
example : tests check_a2bb8f6914d8_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第五十四条（节选）　县级以上人民政府应当建立拖欠账款定期披露、劝告指导、主动执法制度；
建立或设立事项
-/
def check_3fa898fd068d_54 : Rule := ⟨.establish, "县级以上人民政府", "拖欠账款定期披露、劝告指导、主动执法制度"⟩
theorem rule_3fa898fd068d_54 (e : Evidence) :
    review check_3fa898fd068d_54 e = .missing ↔ gap check_3fa898fd068d_54 e :=
  gap_iff check_3fa898fd068d_54 e
example : tests check_3fa898fd068d_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第五十八条（节选）　县级以上人民政府应当将优化营商环境工作纳入督导范围，
纳入或列入事项
-/
def check_3fa898fd068d_58 : Rule := ⟨.includeIn "督导范围", "县级以上人民政府", "优化营商环境工作"⟩
theorem rule_3fa898fd068d_58 (e : Evidence) :
    review check_3fa898fd068d_58 e = .missing ↔ gap check_3fa898fd068d_58 e :=
  gap_iff check_3fa898fd068d_58 e
example : tests check_3fa898fd068d_58 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第二十三条（节选）　行政审批部门、承担行政审批的行业主管部门应当建立健全行政审批现场踏勘、现场核查工作制度，
建立与健全事项
-/
def check_cf896130120c_23 : Rule := ⟨.both, "行政审批部门、承担行政审批的行业主管部门", "行政审批现场踏勘、现场核查工作制度"⟩
theorem rule_cf896130120c_23 (e : Evidence) :
    review check_cf896130120c_23 e = .missing ↔ gap check_cf896130120c_23 e :=
  gap_iff check_cf896130120c_23 e
example : tests check_cf896130120c_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第四十九条（节选）　省人民政府政务服务管理机构、行政审批部门应当建立健全评价、整改、反馈、监督相衔接的行政审批效能考核评价机制，
建立与健全事项
-/
def check_cf896130120c_49 : Rule := ⟨.both, "省人民政府政务服务管理机构、行政审批部门", "评价、整改、反馈、监督相衔接的行政审批效能考核评价机制"⟩
theorem rule_cf896130120c_49 (e : Evidence) :
    review check_cf896130120c_49 e = .missing ↔ gap check_cf896130120c_49 e :=
  gap_iff check_cf896130120c_49 e
example : tests check_cf896130120c_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第十二条（节选）　县级以上人民政府应当建立健全企业研发投入激励机制，
建立与健全事项
-/
def check_7f143edc13b5_12 : Rule := ⟨.both, "县级以上人民政府", "企业研发投入激励机制"⟩
theorem rule_7f143edc13b5_12 (e : Evidence) :
    review check_7f143edc13b5_12 e = .missing ↔ gap check_7f143edc13b5_12 e :=
  gap_iff check_7f143edc13b5_12 e
example : tests check_7f143edc13b5_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第四十条（节选）　本省应当建立河北省企业技术创新评价指标体系，
建立或设立事项
-/
def check_7f143edc13b5_40 : Rule := ⟨.establish, "本省", "河北省企业技术创新评价指标体系"⟩
theorem rule_7f143edc13b5_40 (e : Evidence) :
    review check_7f143edc13b5_40 e = .missing ↔ gap check_7f143edc13b5_40 e :=
  gap_iff check_7f143edc13b5_40 e
example : tests check_7f143edc13b5_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第二十三条（节选）　国家设立的研究开发机构、高等院校应当建立健全科技成果转化制度，
建立与健全事项
-/
def check_71bf86719977_23 : Rule := ⟨.both, "国家设立的研究开发机构、高等院校", "科技成果转化制度"⟩
theorem rule_71bf86719977_23 (e : Evidence) :
    review check_71bf86719977_23 e = .missing ↔ gap check_71bf86719977_23 e :=
  gap_iff check_71bf86719977_23 e
example : tests check_71bf86719977_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第四十条（节选）　有关部门和研究开发机构、高等院校在进行职称评聘时，应当将实施科技成果转化和技术合同成交额作为重要指标纳入考评体系，
纳入或列入事项
-/
def check_71bf86719977_40 : Rule := ⟨.includeIn "考评体系", "有关部门和研究开发机构、高等院校在进行职称评聘时，", "实施科技成果转化和技术合同成交额作为重要指标"⟩
theorem rule_71bf86719977_40 (e : Evidence) :
    review check_71bf86719977_40 e = .missing ↔ gap check_71bf86719977_40 e :=
  gap_iff check_71bf86719977_40 e
example : tests check_71bf86719977_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第十二条（节选）　设区的市、县级人民政府城乡规划主管部门应当将绿色建筑专项规划相关内容纳入控制性详细规划，
纳入或列入事项
-/
def check_a3771ea957b4_12 : Rule := ⟨.includeIn "控制性详细规划", "设区的市、县级人民政府城乡规划主管部门", "绿色建筑专项规划相关内容"⟩
theorem rule_a3771ea957b4_12 (e : Evidence) :
    review check_a3771ea957b4_12 e = .missing ↔ gap check_a3771ea957b4_12 e :=
  gap_iff check_a3771ea957b4_12 e
example : tests check_a3771ea957b4_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第十六条（节选）　监理单位应当将绿色建筑等级要求实施情况纳入监理范围。
纳入或列入事项
-/
def check_a3771ea957b4_16 : Rule := ⟨.includeIn "监理范围", "监理单位", "绿色建筑等级要求实施情况"⟩
theorem rule_a3771ea957b4_16 (e : Evidence) :
    review check_a3771ea957b4_16 e = .missing ↔ gap check_a3771ea957b4_16 e :=
  gap_iff check_a3771ea957b4_16 e
example : tests check_a3771ea957b4_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第十九条（节选）　县级以上人民政府教育、公安、民政、司法行政、卫生健康等有关部门和人民法院、人民检察院、人民团体等单位应当将预防和制止家庭暴力纳入业务培训。
纳入或列入事项
-/
def check_5afa12e380ba_19 : Rule := ⟨.includeIn "业务培训", "县级以上人民政府教育、公安、民政、司法行政、卫生健康等有关部门和人民法院、人民检察院、人民团体等单位", "预防和制止家庭暴力"⟩
theorem rule_5afa12e380ba_19 (e : Evidence) :
    review check_5afa12e380ba_19 e = .missing ↔ gap check_5afa12e380ba_19 e :=
  gap_iff check_5afa12e380ba_19 e
example : tests check_5afa12e380ba_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第十九条（节选）　矿山企业应当编制矿产资源开发利用方案，
编制文件
-/
def check_7403c2f65118_19 : Rule := ⟨.compile, "矿山企业", "矿产资源开发利用方案"⟩
theorem rule_7403c2f65118_19 (e : Evidence) :
    review check_7403c2f65118_19 e = .missing ↔ gap check_7403c2f65118_19 e :=
  gap_iff check_7403c2f65118_19 e
example : tests check_7403c2f65118_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第三十三条（节选）　设区的市、县（市、区）人民政府应当建立和完善生活垃圾分类收集系统，
建立与健全事项
-/
def check_7403c2f65118_33 : Rule := ⟨.both, "设区的市、县（市、区）人民政府", "生活垃圾分类收集系统"⟩
theorem rule_7403c2f65118_33 (e : Evidence) :
    review check_7403c2f65118_33 e = .missing ↔ gap check_7403c2f65118_33 e :=
  gap_iff check_7403c2f65118_33 e
example : tests check_7403c2f65118_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第四条（节选）　国土保护和治理应当建立政府主导、部门协同、社会联动、公众参与的机制。
建立或设立事项
-/
def check_205d0eab00a0_4 : Rule := ⟨.establish, "国土保护和治理", "政府主导、部门协同、社会联动、公众参与的机制"⟩
theorem rule_205d0eab00a0_4 (e : Evidence) :
    review check_205d0eab00a0_4 e = .missing ↔ gap check_205d0eab00a0_4 e :=
  gap_iff check_205d0eab00a0_4 e
example : tests check_205d0eab00a0_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第三十六条（节选）　实施土壤污染风险评估活动，应当编制土壤污染风险评估报告。
编制文件
-/
def check_81c1a6dd6b79_36 : Rule := ⟨.compile, "实施土壤污染风险评估活动，", "土壤污染风险评估报告"⟩
theorem rule_81c1a6dd6b79_36 (e : Evidence) :
    review check_81c1a6dd6b79_36 e = .missing ↔ gap check_81c1a6dd6b79_36 e :=
  gap_iff check_81c1a6dd6b79_36 e
example : tests check_81c1a6dd6b79_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第二十七条（节选）　县级以上人民政府应当完善地下水饮用水水源地核准及安全评估制度，
健全或完善事项
-/
def check_128de23a49b2_27 : Rule := ⟨.improve, "县级以上人民政府", "地下水饮用水水源地核准及安全评估制度"⟩
theorem rule_128de23a49b2_27 (e : Evidence) :
    review check_128de23a49b2_27 e = .missing ↔ gap check_128de23a49b2_27 e :=
  gap_iff check_128de23a49b2_27 e
example : tests check_128de23a49b2_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第二十条（节选）　在适合回灌的地热田内开采地热资源，采矿权人应当制定回灌方案。
制定文件
-/
def check_a3371e1abf57_20 : Rule := ⟨.formulate, "在适合回灌的地热田内开采地热资源，采矿权人", "回灌方案"⟩
theorem rule_a3371e1abf57_20 (e : Evidence) :
    review check_a3371e1abf57_20 e = .missing ↔ gap check_a3371e1abf57_20 e :=
  gap_iff check_a3371e1abf57_20 e
example : tests check_a3371e1abf57_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第二十六条（节选）　历史文化名城、名镇、名村应当编制保护规划，
编制文件
-/
def check_0713ee63705a_26 : Rule := ⟨.compile, "历史文化名城、名镇、名村", "保护规划"⟩
theorem rule_0713ee63705a_26 (e : Evidence) :
    review check_0713ee63705a_26 e = .missing ↔ gap check_0713ee63705a_26 e :=
  gap_iff check_0713ee63705a_26 e
example : tests check_0713ee63705a_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第七十一条（节选）　城市、县人民政府城乡规划主管部门、县人民政府所在地镇以外的镇、乡人民政府应当建立城乡规划执法巡查制度和巡查责任追究制度、城乡规划违法建设行政处罚工作信息共享平台，
建立或设立事项
-/
def check_0713ee63705a_71 : Rule := ⟨.establish, "城市、县人民政府城乡规划主管部门、县人民政府所在地镇以外的镇、乡人民政府", "城乡规划执法巡查制度和巡查责任追究制度、城乡规划违法建设行政处罚工作信息共享平台"⟩
theorem rule_0713ee63705a_71 (e : Evidence) :
    review check_0713ee63705a_71 e = .missing ↔ gap check_0713ee63705a_71 e :=
  gap_iff check_0713ee63705a_71 e
example : tests check_0713ee63705a_71 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第六条（节选）　承担化解纠纷职能的单位和组织，应当建立化解纠纷工作领导责任制，
建立或设立事项
-/
def check_e8c1c5396bf2_6 : Rule := ⟨.establish, "承担化解纠纷职能的单位和组织，", "化解纠纷工作领导责任制"⟩
theorem rule_e8c1c5396bf2_6 (e : Evidence) :
    review check_e8c1c5396bf2_6 e = .missing ↔ gap check_e8c1c5396bf2_6 e :=
  gap_iff check_e8c1c5396bf2_6 e
example : tests check_e8c1c5396bf2_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第十四条（节选）　县级以上人民政府应当将多元化解纠纷工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e8c1c5396bf2_14 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "多元化解纠纷工作"⟩
theorem rule_e8c1c5396bf2_14 (e : Evidence) :
    review check_e8c1c5396bf2_14 e = .missing ↔ gap check_e8c1c5396bf2_14 e :=
  gap_iff check_e8c1c5396bf2_14 e
example : tests check_e8c1c5396bf2_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第三十五条（节选）　石油、化工以及其他生产和使用有机溶剂的单位，应当建立泄漏检测与修复制度，
建立或设立事项
-/
def check_72943cdb3206_35 : Rule := ⟨.establish, "石油、化工以及其他生产和使用有机溶剂的单位，", "泄漏检测与修复制度"⟩
theorem rule_72943cdb3206_35 (e : Evidence) :
    review check_72943cdb3206_35 e = .missing ↔ gap check_72943cdb3206_35 e :=
  gap_iff check_72943cdb3206_35 e
example : tests check_72943cdb3206_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第三十二条（节选）　将食堂进行委托经营的，应当建立准入、退出机制，
建立或设立事项
-/
def check_e731cc5329d4_32 : Rule := ⟨.establish, "将食堂进行委托经营的，", "准入、退出机制"⟩
theorem rule_e731cc5329d4_32 (e : Evidence) :
    review check_e731cc5329d4_32 e = .missing ↔ gap check_e731cc5329d4_32 e :=
  gap_iff check_e731cc5329d4_32 e
example : tests check_e731cc5329d4_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第十八条（节选）　县级以上人民政府语言文字工作主管部门应当建立监测工作网络，
建立或设立事项
-/
def check_e8c2bda906c2_18 : Rule := ⟨.establish, "县级以上人民政府语言文字工作主管部门", "监测工作网络"⟩
theorem rule_e8c2bda906c2_18 (e : Evidence) :
    review check_e8c2bda906c2_18 e = .missing ↔ gap check_e8c2bda906c2_18 e :=
  gap_iff check_e8c2bda906c2_18 e
example : tests check_e8c2bda906c2_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第三十一条（节选）　国有企业、国有控股企业、实行企业化管理的事业单位应当建立健全职工代表大会制度。
建立与健全事项
-/
def check_a3679e52960b_31 : Rule := ⟨.both, "国有企业、国有控股企业、实行企业化管理的事业单位", "职工代表大会制度"⟩
theorem rule_a3679e52960b_31 (e : Evidence) :
    review check_a3679e52960b_31 e = .missing ↔ gap check_a3679e52960b_31 e :=
  gap_iff check_a3679e52960b_31 e
example : tests check_a3679e52960b_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第五十二条（节选）　新建、改建、扩建建设项目应当制订节水措施方案，
制定文件
-/
def check_68cbbe0d7045_52 : Rule := ⟨.formulate, "新建、改建、扩建建设项目", "节水措施方案"⟩
theorem rule_68cbbe0d7045_52 (e : Evidence) :
    review check_68cbbe0d7045_52 e = .missing ↔ gap check_68cbbe0d7045_52 e :=
  gap_iff check_68cbbe0d7045_52 e
example : tests check_68cbbe0d7045_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第六条（节选）　政府有关部门应当将履行赡养、扶养义务纳入个人诚信平台。
纳入或列入事项
-/
def check_4a5cec0e75f6_6 : Rule := ⟨.includeIn "个人诚信平台", "政府有关部门", "履行赡养、扶养义务"⟩
theorem rule_4a5cec0e75f6_6 (e : Evidence) :
    review check_4a5cec0e75f6_6 e = .missing ↔ gap check_4a5cec0e75f6_6 e :=
  gap_iff check_4a5cec0e75f6_6 e
example : tests check_4a5cec0e75f6_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第十九条（节选）　各级人民政府及有关部门应当建立健全重大决策社会风险评估机制，
建立与健全事项
-/
def check_64f30e7d3c81_19 : Rule := ⟨.both, "各级人民政府及有关部门", "重大决策社会风险评估机制"⟩
theorem rule_64f30e7d3c81_19 (e : Evidence) :
    review check_64f30e7d3c81_19 e = .missing ↔ gap check_64f30e7d3c81_19 e :=
  gap_iff check_64f30e7d3c81_19 e
example : tests check_64f30e7d3c81_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第十条（节选）　对从事建筑活动的建设、勘察、设计、施工单位和中介服务机构及其专业技术人员，建设行政主管部门应当建立信用档案，
建立或设立事项
-/
def check_71241f330ea1_10 : Rule := ⟨.establish, "对从事建筑活动的建设、勘察、设计、施工单位和中介服务机构及其专业技术人员，建设行政主管部门", "信用档案"⟩
theorem rule_71241f330ea1_10 (e : Evidence) :
    review check_71241f330ea1_10 e = .missing ↔ gap check_71241f330ea1_10 e :=
  gap_iff check_71241f330ea1_10 e
example : tests check_71241f330ea1_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第四十一条（节选）　人民法院、人民检察院、公安机关、国家安全机关、司法行政部门和律师协会应当建立健全律师执业权利救济机制。
建立与健全事项
-/
def check_bc4e25ffa328_41 : Rule := ⟨.both, "人民法院、人民检察院、公安机关、国家安全机关、司法行政部门和律师协会", "律师执业权利救济机制"⟩
theorem rule_bc4e25ffa328_41 (e : Evidence) :
    review check_bc4e25ffa328_41 e = .missing ↔ gap check_bc4e25ffa328_41 e :=
  gap_iff check_bc4e25ffa328_41 e
example : tests check_bc4e25ffa328_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第四十二条（节选）　人民法院、人民检察院、公安机关、国家安全机关、司法行政部门、律师协会应当建立维护律师执业权利快速联动处置机制，
建立或设立事项
-/
def check_bc4e25ffa328_42 : Rule := ⟨.establish, "人民法院、人民检察院、公安机关、国家安全机关、司法行政部门、律师协会", "维护律师执业权利快速联动处置机制"⟩
theorem rule_bc4e25ffa328_42 (e : Evidence) :
    review check_bc4e25ffa328_42 e = .missing ↔ gap check_bc4e25ffa328_42 e :=
  gap_iff check_bc4e25ffa328_42 e
example : tests check_bc4e25ffa328_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第四十九条（节选）　人民法院、人民检察院、公安机关、国家安全机关、司法行政部门和其他相关国家机关、律师协会应当建立联席会议制度，
建立或设立事项
-/
def check_bc4e25ffa328_49 : Rule := ⟨.establish, "人民法院、人民检察院、公安机关、国家安全机关、司法行政部门和其他相关国家机关、律师协会", "联席会议制度"⟩
theorem rule_bc4e25ffa328_49 (e : Evidence) :
    review check_bc4e25ffa328_49 e = .missing ↔ gap check_bc4e25ffa328_49 e :=
  gap_iff check_bc4e25ffa328_49 e
example : tests check_bc4e25ffa328_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第二十七条（节选）　为大型公益活动提供志愿服务的志愿服务组织，应当制定志愿服务应急预案，
制定文件
-/
def check_7e0768fe959d_27 : Rule := ⟨.formulate, "为大型公益活动提供志愿服务的志愿服务组织，", "志愿服务应急预案"⟩
theorem rule_7e0768fe959d_27 (e : Evidence) :
    review check_7e0768fe959d_27 e = .missing ↔ gap check_7e0768fe959d_27 e :=
  gap_iff check_7e0768fe959d_27 e
example : tests check_7e0768fe959d_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第三十七条（节选）　教育行政主管部门应当将学生参加志愿服务活动情况纳入综合素质评价体系。
纳入或列入事项
-/
def check_7e0768fe959d_37 : Rule := ⟨.includeIn "综合素质评价体系", "教育行政主管部门", "学生参加志愿服务活动情况"⟩
theorem rule_7e0768fe959d_37 (e : Evidence) :
    review check_7e0768fe959d_37 e = .missing ↔ gap check_7e0768fe959d_37 e :=
  gap_iff check_7e0768fe959d_37 e
example : tests check_7e0768fe959d_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第三十六条（节选）　有信仰伊斯兰教的少数民族的地方，民政部门应当将该少数民族的殡葬服务纳入业务范围，
纳入或列入事项
-/
def check_3a2385d78f22_36 : Rule := ⟨.includeIn "业务范围", "有信仰伊斯兰教的少数民族的地方，民政部门", "该少数民族的殡葬服务"⟩
theorem rule_3a2385d78f22_36 (e : Evidence) :
    review check_3a2385d78f22_36 e = .missing ↔ gap check_3a2385d78f22_36 e :=
  gap_iff check_3a2385d78f22_36 e
example : tests check_3a2385d78f22_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第十五条（节选）　省、设区的市人民政府科学技术、发展改革等部门应当将新能源科学技术研究和产业发展纳入科技发展规划和战略性新兴产业发展规划，
纳入或列入事项
-/
def check_d5f07b27a876_15 : Rule := ⟨.includeIn "科技发展规划和战略性新兴产业发展规划", "省、设区的市人民政府科学技术、发展改革等部门", "新能源科学技术研究和产业发展"⟩
theorem rule_d5f07b27a876_15 (e : Evidence) :
    review check_d5f07b27a876_15 e = .missing ↔ gap check_d5f07b27a876_15 e :=
  gap_iff check_d5f07b27a876_15 e
example : tests check_d5f07b27a876_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第三十三条（节选）　省人民政府交通运输主管部门和设区的市、县级人民政府民用机场管理部门应当建立交通运输公共服务信息共享和协同管理机制，
建立或设立事项
-/
def check_31b9e74b77e8_33 : Rule := ⟨.establish, "省人民政府交通运输主管部门和设区的市、县级人民政府民用机场管理部门", "交通运输公共服务信息共享和协同管理机制"⟩
theorem rule_31b9e74b77e8_33 (e : Evidence) :
    review check_31b9e74b77e8_33 e = .missing ↔ gap check_31b9e74b77e8_33 e :=
  gap_iff check_31b9e74b77e8_33 e
example : tests check_31b9e74b77e8_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第二十条（节选）　县级以上人民政府应当建立政府性融资担保体系，
建立或设立事项
-/
def check_f6a8a87281b7_20 : Rule := ⟨.establish, "县级以上人民政府", "政府性融资担保体系"⟩
theorem rule_f6a8a87281b7_20 (e : Evidence) :
    review check_f6a8a87281b7_20 e = .missing ↔ gap check_f6a8a87281b7_20 e :=
  gap_iff check_f6a8a87281b7_20 e
example : tests check_f6a8a87281b7_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第四十二条（节选）　流域上下游设区的市人民政府应当建立水污染事故应急联动机制，
建立或设立事项
-/
def check_2fc163dd2369_42 : Rule := ⟨.establish, "流域上下游设区的市人民政府", "水污染事故应急联动机制"⟩
theorem rule_2fc163dd2369_42 (e : Evidence) :
    review check_2fc163dd2369_42 e = .missing ↔ gap check_2fc163dd2369_42 e :=
  gap_iff check_2fc163dd2369_42 e
example : tests check_2fc163dd2369_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第十八条（节选）　设区的市、县级、乡镇人民政府应当建立健全河湖保洁责任制，
建立与健全事项
-/
def check_35e914854612_18 : Rule := ⟨.both, "设区的市、县级、乡镇人民政府", "河湖保洁责任制"⟩
theorem rule_35e914854612_18 (e : Evidence) :
    review check_35e914854612_18 e = .missing ↔ gap check_35e914854612_18 e :=
  gap_iff check_35e914854612_18 e
example : tests check_35e914854612_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第四十三条（节选）　县级以上人民政府应当建立健全水利、公安、自然资源、生态环境、交通运输等部门联合执法机制，
建立与健全事项
-/
def check_35e914854612_43 : Rule := ⟨.both, "县级以上人民政府", "水利、公安、自然资源、生态环境、交通运输等部门联合执法机制"⟩
theorem rule_35e914854612_43 (e : Evidence) :
    review check_35e914854612_43 e = .missing ↔ gap check_35e914854612_43 e :=
  gap_iff check_35e914854612_43 e
example : tests check_35e914854612_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第三十七条（节选）　司法行政部门应当建立法治文化场所名录，
建立或设立事项
-/
def check_413d8c4abd9b_37 : Rule := ⟨.establish, "司法行政部门", "法治文化场所名录"⟩
theorem rule_413d8c4abd9b_37 (e : Evidence) :
    review check_413d8c4abd9b_37 e = .missing ↔ gap check_413d8c4abd9b_37 e :=
  gap_iff check_413d8c4abd9b_37 e
example : tests check_413d8c4abd9b_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第六条（节选）　价格认定人员实行岗位管理，省人民政府价格主管部门应当健全价格认定人员的岗位管理、考核等制度，
健全或完善事项
-/
def check_a2ba1dbb9968_6 : Rule := ⟨.improve, "价格认定人员实行岗位管理，省人民政府价格主管部门", "价格认定人员的岗位管理、考核等制度"⟩
theorem rule_a2ba1dbb9968_6 (e : Evidence) :
    review check_a2ba1dbb9968_6 e = .missing ↔ gap check_a2ba1dbb9968_6 e :=
  gap_iff check_a2ba1dbb9968_6 e
example : tests check_a2ba1dbb9968_6 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第十五条（节选）　县级以上人民政府有关部门以及海关、海事管理等涉海机构在查处涉渔船舶案件时，应当将船舶修造情况纳入调查范围，
纳入或列入事项
-/
def check_aadfa7586b43_15 : Rule := ⟨.includeIn "调查范围", "县级以上人民政府有关部门以及海关、海事管理等涉海机构在查处涉渔船舶案件时，", "船舶修造情况"⟩
theorem rule_aadfa7586b43_15 (e : Evidence) :
    review check_aadfa7586b43_15 e = .missing ↔ gap check_aadfa7586b43_15 e :=
  gap_iff check_aadfa7586b43_15 e
example : tests check_aadfa7586b43_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第三十五条（节选）　船舶应当制定防治船舶及其有关作业活动污染环境的应急预案，
制定文件
-/
def check_abfd3a490c9c_35 : Rule := ⟨.formulate, "船舶", "防治船舶及其有关作业活动污染环境的应急预案"⟩
theorem rule_abfd3a490c9c_35 (e : Evidence) :
    review check_abfd3a490c9c_35 e = .missing ↔ gap check_abfd3a490c9c_35 e :=
  gap_iff check_abfd3a490c9c_35 e
example : tests check_abfd3a490c9c_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第四条（节选）　县级以上人民政府对本行政区域内的湿地保护负责，应当将湿地保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a1e3bca57542_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府对本行政区域内的湿地保护负责，", "湿地保护"⟩
theorem rule_a1e3bca57542_4 (e : Evidence) :
    review check_a1e3bca57542_4 e = .missing ↔ gap check_a1e3bca57542_4 e :=
  gap_iff check_a1e3bca57542_4 e
example : tests check_a1e3bca57542_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第三十二条（节选）　海河流域县级以上人民政府应当建立健全生态补水协调机制，
建立与健全事项
-/
def check_a1e3bca57542_32 : Rule := ⟨.both, "海河流域县级以上人民政府", "生态补水协调机制"⟩
theorem rule_a1e3bca57542_32 (e : Evidence) :
    review check_a1e3bca57542_32 e = .missing ↔ gap check_a1e3bca57542_32 e :=
  gap_iff check_a1e3bca57542_32 e
example : tests check_a1e3bca57542_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第三十三条（节选）　修复省级重要湿地应当编制湿地修复方案，
编制文件
-/
def check_a1e3bca57542_33 : Rule := ⟨.compile, "修复省级重要湿地", "湿地修复方案"⟩
theorem rule_a1e3bca57542_33 (e : Evidence) :
    review check_a1e3bca57542_33 e = .missing ↔ gap check_a1e3bca57542_33 e :=
  gap_iff check_a1e3bca57542_33 e
example : tests check_a1e3bca57542_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第三十七条（节选）　设区的市、县（市）人民政府应当建立联合执法机制，
建立或设立事项
-/
def check_5929cc01053f_37 : Rule := ⟨.establish, "设区的市、县（市）人民政府", "联合执法机制"⟩
theorem rule_5929cc01053f_37 (e : Evidence) :
    review check_5929cc01053f_37 e = .missing ↔ gap check_5929cc01053f_37 e :=
  gap_iff check_5929cc01053f_37 e
example : tests check_5929cc01053f_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第十六条（节选）　畜禽定点屠宰厂（点）应当建立畜禽屠宰质量安全管理制度，
建立或设立事项
-/
def check_66b50374a6d6_16 : Rule := ⟨.establish, "畜禽定点屠宰厂（点）", "畜禽屠宰质量安全管理制度"⟩
theorem rule_66b50374a6d6_16 (e : Evidence) :
    review check_66b50374a6d6_16 e = .missing ↔ gap check_66b50374a6d6_16 e :=
  gap_iff check_66b50374a6d6_16 e
example : tests check_66b50374a6d6_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第三十五条（节选）　畜禽定点屠宰厂（点）应当建立安全生产责任落实制度和应急管理制度，
建立或设立事项
-/
def check_66b50374a6d6_35 : Rule := ⟨.establish, "畜禽定点屠宰厂（点）", "安全生产责任落实制度和应急管理制度"⟩
theorem rule_66b50374a6d6_35 (e : Evidence) :
    review check_66b50374a6d6_35 e = .missing ↔ gap check_66b50374a6d6_35 e :=
  gap_iff check_66b50374a6d6_35 e
example : tests check_66b50374a6d6_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第四十三条（节选）　人民法院、人民检察院、知识产权主管部门、管理部门应当建立技术调查官制度。
建立或设立事项
-/
def check_e6bc2931737d_43 : Rule := ⟨.establish, "人民法院、人民检察院、知识产权主管部门、管理部门", "技术调查官制度"⟩
theorem rule_e6bc2931737d_43 (e : Evidence) :
    review check_e6bc2931737d_43 e = .missing ↔ gap check_e6bc2931737d_43 e :=
  gap_iff check_e6bc2931737d_43 e
example : tests check_e6bc2931737d_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第四十八条（节选）　专业市场主办方应当建立健全知识产权保护机制，
建立与健全事项
-/
def check_e6bc2931737d_48 : Rule := ⟨.both, "专业市场主办方", "知识产权保护机制"⟩
theorem rule_e6bc2931737d_48 (e : Evidence) :
    review check_e6bc2931737d_48 e = .missing ↔ gap check_e6bc2931737d_48 e :=
  gap_iff check_e6bc2931737d_48 e
example : tests check_e6bc2931737d_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第五十一条（节选）　水产原种场、良种场和苗种场应当建立亲本定期更换制度，
建立或设立事项
-/
def check_072129e34398_51 : Rule := ⟨.establish, "水产原种场、良种场和苗种场", "亲本定期更换制度"⟩
theorem rule_072129e34398_51 (e : Evidence) :
    review check_072129e34398_51 e = .missing ↔ gap check_072129e34398_51 e :=
  gap_iff check_072129e34398_51 e
example : tests check_072129e34398_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第六十一条（节选）　省人民政府有关部门应当将先进适用的制种采种机械纳入农业机械购置与应用补贴范围。
纳入或列入事项
-/
def check_072129e34398_61 : Rule := ⟨.includeIn "农业机械购置与应用补贴范围", "省人民政府有关部门", "先进适用的制种采种机械"⟩
theorem rule_072129e34398_61 (e : Evidence) :
    review check_072129e34398_61 e = .missing ↔ gap check_072129e34398_61 e :=
  gap_iff check_072129e34398_61 e
example : tests check_072129e34398_61 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第七十六条（节选）　县级以上人民政府农业农村、林业草原、渔业主管部门应当建立健全种业生产经营违法行为投诉和举报制度，
建立与健全事项
-/
def check_072129e34398_76 : Rule := ⟨.both, "县级以上人民政府农业农村、林业草原、渔业主管部门", "种业生产经营违法行为投诉和举报制度"⟩
theorem rule_072129e34398_76 (e : Evidence) :
    review check_072129e34398_76 e = .missing ↔ gap check_072129e34398_76 e :=
  gap_iff check_072129e34398_76 e
example : tests check_072129e34398_76 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第二十九条（节选）　省人民政府和高新技术产业开发区、经济技术开发区所在地的人民政府，应当制定政策措施，
制定文件
-/
def check_cbd3cffa2f55_29 : Rule := ⟨.formulate, "省人民政府和高新技术产业开发区、经济技术开发区所在地的人民政府，", "政策措施"⟩
theorem rule_cbd3cffa2f55_29 (e : Evidence) :
    review check_cbd3cffa2f55_29 e = .missing ↔ gap check_cbd3cffa2f55_29 e :=
  gap_iff check_cbd3cffa2f55_29 e
example : tests check_cbd3cffa2f55_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第二十六条（节选）　各级各类学校和幼儿园应当将应急知识教育纳入教学内容，
纳入或列入事项
-/
def check_1479882e7e1d_26 : Rule := ⟨.includeIn "教学内容", "各级各类学校和幼儿园", "应急知识教育"⟩
theorem rule_1479882e7e1d_26 (e : Evidence) :
    review check_1479882e7e1d_26 e = .missing ↔ gap check_1479882e7e1d_26 e :=
  gap_iff check_1479882e7e1d_26 e
example : tests check_1479882e7e1d_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第十一条（节选）　省、设区的市和县（市、区）人民政府应当建立水资源刚性约束指标体系，
建立或设立事项
-/
def check_353a25516855_11 : Rule := ⟨.establish, "省、设区的市和县（市、区）人民政府", "水资源刚性约束指标体系"⟩
theorem rule_353a25516855_11 (e : Evidence) :
    review check_353a25516855_11 e = .missing ↔ gap check_353a25516855_11 e :=
  gap_iff check_353a25516855_11 e
example : tests check_353a25516855_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第四十一条（节选）　国家机关、学校、医院、宾馆、文化场馆、高速公路服务区、车站、机场等公共机构和场所应当建立完善节约用水管理制度，
建立与健全事项
-/
def check_353a25516855_41 : Rule := ⟨.both, "国家机关、学校、医院、宾馆、文化场馆、高速公路服务区、车站、机场等公共机构和场所", "节约用水管理制度"⟩
theorem rule_353a25516855_41 (e : Evidence) :
    review check_353a25516855_41 e = .missing ↔ gap check_353a25516855_41 e :=
  gap_iff check_353a25516855_41 e
example : tests check_353a25516855_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第五十五条（节选）　城市和老旧小区改造应当将雨污分流纳入改造内容。
纳入或列入事项
-/
def check_353a25516855_55 : Rule := ⟨.includeIn "改造内容", "城市和老旧小区改造", "雨污分流"⟩
theorem rule_353a25516855_55 (e : Evidence) :
    review check_353a25516855_55 e = .missing ↔ gap check_353a25516855_55 e :=
  gap_iff check_353a25516855_55 e
example : tests check_353a25516855_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第五条（节选）　邮政企业、快递企业应当建立健全邮件、快件收寄和运递安全保障体系，
建立与健全事项
-/
def check_65ee4754b1f2_5 : Rule := ⟨.both, "邮政企业、快递企业", "邮件、快件收寄和运递安全保障体系"⟩
theorem rule_65ee4754b1f2_5 (e : Evidence) :
    review check_65ee4754b1f2_5 e = .missing ↔ gap check_65ee4754b1f2_5 e :=
  gap_iff check_65ee4754b1f2_5 e
example : tests check_65ee4754b1f2_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第二十八条（节选）　各级司法、行政执法机关应当建立内部评查制度，
建立或设立事项
-/
def check_cf68aa3299a4_28 : Rule := ⟨.establish, "各级司法、行政执法机关", "内部评查制度"⟩
theorem rule_cf68aa3299a4_28 (e : Evidence) :
    review check_cf68aa3299a4_28 e = .missing ↔ gap check_cf68aa3299a4_28 e :=
  gap_iff check_cf68aa3299a4_28 e
example : tests check_cf68aa3299a4_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第七条（节选）　长城点段为省内设区的市、县（市、区）行政区域边界的，毗邻的人民政府及其文物主管部门应当建立沟通协调机制，
建立或设立事项
-/
def check_ef59704e481b_7 : Rule := ⟨.establish, "长城点段为省内设区的市、县（市、区）行政区域边界的，毗邻的人民政府及其文物主管部门", "沟通协调机制"⟩
theorem rule_ef59704e481b_7 (e : Evidence) :
    review check_ef59704e481b_7 e = .missing ↔ gap check_ef59704e481b_7 e :=
  gap_iff check_ef59704e481b_7 e
example : tests check_ef59704e481b_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第四十七条（节选）　省、设区的市人民政府有关部门应当将防震减灾重大科研项目列入科技发展规划，
纳入或列入事项
-/
def check_61f683a2d737_47 : Rule := ⟨.includeIn "科技发展规划", "省、设区的市人民政府有关部门", "防震减灾重大科研项目"⟩
theorem rule_61f683a2d737_47 (e : Evidence) :
    review check_61f683a2d737_47 e = .missing ↔ gap check_61f683a2d737_47 e :=
  gap_iff check_61f683a2d737_47 e
example : tests check_61f683a2d737_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第三十二条（节选）　政策性强制关闭的非煤矿山，县级以上人民政府应当建立补偿机制。
建立或设立事项
-/
def check_7508e01623e8_32 : Rule := ⟨.establish, "政策性强制关闭的非煤矿山，县级以上人民政府", "补偿机制"⟩
theorem rule_7508e01623e8_32 (e : Evidence) :
    review check_7508e01623e8_32 e = .missing ↔ gap check_7508e01623e8_32 e :=
  gap_iff check_7508e01623e8_32 e
example : tests check_7508e01623e8_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第七条（节选）　县级以上人民代表大会常务委员会应当建立健全人大预算审查监督与纪检监察监督、审计监督、财会监督等各类监督的贯通协调机制，
建立与健全事项
-/
def check_7de628630cf4_7 : Rule := ⟨.both, "县级以上人民代表大会常务委员会", "人大预算审查监督与纪检监察监督、审计监督、财会监督等各类监督的贯通协调机制"⟩
theorem rule_7de628630cf4_7 (e : Evidence) :
    review check_7de628630cf4_7 e = .missing ↔ gap check_7de628630cf4_7 e :=
  gap_iff check_7de628630cf4_7 e
example : tests check_7de628630cf4_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第六条（节选）　省、设区的市、县（市、区）应当建立健全预防未成年人犯罪工作推进机制，
建立与健全事项
-/
def check_b7359f663cf3_6 : Rule := ⟨.both, "省、设区的市、县（市、区）", "预防未成年人犯罪工作推进机制"⟩
theorem rule_b7359f663cf3_6 (e : Evidence) :
    review check_b7359f663cf3_6 e = .missing ↔ gap check_b7359f663cf3_6 e :=
  gap_iff check_b7359f663cf3_6 e
example : tests check_b7359f663cf3_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第二十条（节选）　教育行政部门、学校应当将预防未成年人犯罪教育纳入学校教学计划，
纳入或列入事项
-/
def check_b7359f663cf3_20 : Rule := ⟨.includeIn "学校教学计划", "教育行政部门、学校", "预防未成年人犯罪教育"⟩
theorem rule_b7359f663cf3_20 (e : Evidence) :
    review check_b7359f663cf3_20 e = .missing ↔ gap check_b7359f663cf3_20 e :=
  gap_iff check_b7359f663cf3_20 e
example : tests check_b7359f663cf3_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第三十八条（节选）　乡镇人民政府、街道办事处应当建立专兼职食品安全协管员、信息员队伍，
建立或设立事项
-/
def check_aa22771d1c87_38 : Rule := ⟨.establish, "乡镇人民政府、街道办事处", "专兼职食品安全协管员、信息员队伍"⟩
theorem rule_aa22771d1c87_38 (e : Evidence) :
    review check_aa22771d1c87_38 e = .missing ↔ gap check_aa22771d1c87_38 e :=
  gap_iff check_aa22771d1c87_38 e
example : tests check_aa22771d1c87_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第三条（节选）　各级人民政府应当将食盐加碘消除碘缺乏危害工作纳入本地区国民经济和社会发展计划，
纳入或列入事项
-/
def check_47ccbc2a936c_3 : Rule := ⟨.includeIn "本地区国民经济和社会发展计划", "各级人民政府", "食盐加碘消除碘缺乏危害工作"⟩
theorem rule_47ccbc2a936c_3 (e : Evidence) :
    review check_47ccbc2a936c_3 e = .missing ↔ gap check_47ccbc2a936c_3 e :=
  gap_iff check_47ccbc2a936c_3 e
example : tests check_47ccbc2a936c_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第五条（节选）　雄安新区应当建立并完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，
建立与健全事项
-/
def check_c3cbbfd622d8_5 : Rule := ⟨.both, "雄安新区", "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系"⟩
theorem rule_c3cbbfd622d8_5 (e : Evidence) :
    review check_c3cbbfd622d8_5 e = .missing ↔ gap check_c3cbbfd622d8_5 e :=
  gap_iff check_c3cbbfd622d8_5 e
example : tests check_c3cbbfd622d8_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第二十条（节选）　雄安新区应当建立健全地下空间开发利用统筹协调机制，
建立与健全事项
-/
def check_c3cbbfd622d8_20 : Rule := ⟨.both, "雄安新区", "地下空间开发利用统筹协调机制"⟩
theorem rule_c3cbbfd622d8_20 (e : Evidence) :
    review check_c3cbbfd622d8_20 e = .missing ↔ gap check_c3cbbfd622d8_20 e :=
  gap_iff check_c3cbbfd622d8_20 e
example : tests check_c3cbbfd622d8_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第三十六条（节选）　雄安新区应当建立智慧、便捷的税费服务体系，
建立或设立事项
-/
def check_c3cbbfd622d8_36 : Rule := ⟨.establish, "雄安新区", "智慧、便捷的税费服务体系"⟩
theorem rule_c3cbbfd622d8_36 (e : Evidence) :
    review check_c3cbbfd622d8_36 e = .missing ↔ gap check_c3cbbfd622d8_36 e :=
  gap_iff check_c3cbbfd622d8_36 e
example : tests check_c3cbbfd622d8_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第五十一条（节选）　雄安新区应当建立全面节约和循环利用资源制度，
建立或设立事项
-/
def check_c3cbbfd622d8_51 : Rule := ⟨.establish, "雄安新区", "全面节约和循环利用资源制度"⟩
theorem rule_c3cbbfd622d8_51 (e : Evidence) :
    review check_c3cbbfd622d8_51 e = .missing ↔ gap check_c3cbbfd622d8_51 e :=
  gap_iff check_c3cbbfd622d8_51 e
example : tests check_c3cbbfd622d8_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第五十二条（节选）　雄安新区应当建立绿色生态城区指标体系，
建立或设立事项
-/
def check_c3cbbfd622d8_52 : Rule := ⟨.establish, "雄安新区", "绿色生态城区指标体系"⟩
theorem rule_c3cbbfd622d8_52 (e : Evidence) :
    review check_c3cbbfd622d8_52 e = .missing ↔ gap check_c3cbbfd622d8_52 e :=
  gap_iff check_c3cbbfd622d8_52 e
example : tests check_c3cbbfd622d8_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第五十三条（节选）　雄安新区应当建立资源环境承载能力监测预警长效机制，
建立或设立事项
-/
def check_c3cbbfd622d8_53 : Rule := ⟨.establish, "雄安新区", "资源环境承载能力监测预警长效机制"⟩
theorem rule_c3cbbfd622d8_53 (e : Evidence) :
    review check_c3cbbfd622d8_53 e = .missing ↔ gap check_c3cbbfd622d8_53 e :=
  gap_iff check_c3cbbfd622d8_53 e
example : tests check_c3cbbfd622d8_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第七十三条（节选）　雄安新区应当完善社会信用体系，
健全或完善事项
-/
def check_c3cbbfd622d8_73 : Rule := ⟨.improve, "雄安新区", "社会信用体系"⟩
theorem rule_c3cbbfd622d8_73 (e : Evidence) :
    review check_c3cbbfd622d8_73 e = .missing ↔ gap check_c3cbbfd622d8_73 e :=
  gap_iff check_c3cbbfd622d8_73 e
example : tests check_c3cbbfd622d8_73 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第七条（节选）　轨道快线沿线各级人民政府及其有关部门、运营单位应当建立健全协调联动机制，
建立与健全事项
-/
def check_0c61d0d66c1f_7 : Rule := ⟨.both, "轨道快线沿线各级人民政府及其有关部门、运营单位", "协调联动机制"⟩
theorem rule_0c61d0d66c1f_7 (e : Evidence) :
    review check_0c61d0d66c1f_7 e = .missing ↔ gap check_0c61d0d66c1f_7 e :=
  gap_iff check_0c61d0d66c1f_7 e
example : tests check_0c61d0d66c1f_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第八条（节选）　省人民政府、雄安新区管理委员会应当将白洋淀生态环境治理和保护纳入实施京津冀协同发展国家战略重要内容，
纳入或列入事项
-/
def check_907bf1a50a3d_8 : Rule := ⟨.includeIn "实施京津冀协同发展国家战略重要内容", "省人民政府、雄安新区管理委员会", "白洋淀生态环境治理和保护"⟩
theorem rule_907bf1a50a3d_8 (e : Evidence) :
    review check_907bf1a50a3d_8 e = .missing ↔ gap check_907bf1a50a3d_8 e :=
  gap_iff check_907bf1a50a3d_8 e
example : tests check_907bf1a50a3d_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第三十七条（节选）　白洋淀流域设区的市、县（市、区）、乡镇人民政府应当建立健全河淀保洁责任制和河淀保洁常态化巡查制度，
建立与健全事项
-/
def check_907bf1a50a3d_37 : Rule := ⟨.both, "白洋淀流域设区的市、县（市、区）、乡镇人民政府", "河淀保洁责任制和河淀保洁常态化巡查制度"⟩
theorem rule_907bf1a50a3d_37 (e : Evidence) :
    review check_907bf1a50a3d_37 e = .missing ↔ gap check_907bf1a50a3d_37 e :=
  gap_iff check_907bf1a50a3d_37 e
example : tests check_907bf1a50a3d_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第五十一条（节选）　白洋淀流域县级以上人民政府、雄安新区管理委员会应当将海绵城市、韧性城市等建设要求纳入相关规划建设管理，
纳入或列入事项
-/
def check_907bf1a50a3d_51 : Rule := ⟨.includeIn "相关规划建设管理", "白洋淀流域县级以上人民政府、雄安新区管理委员会", "海绵城市、韧性城市等建设要求"⟩
theorem rule_907bf1a50a3d_51 (e : Evidence) :
    review check_907bf1a50a3d_51 e = .missing ↔ gap check_907bf1a50a3d_51 e :=
  gap_iff check_907bf1a50a3d_51 e
example : tests check_907bf1a50a3d_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第五十一条（节选）　衡水市、自然保护区内县级人民政府信用信息管理部门和负有生态环境保护监督管理职责的部门应当将自然保护区内企业事业单位和其他生产经营者的生态环境信用信息纳入公共信用信息平台。
纳入或列入事项
-/
def check_98953e5f8e97_51 : Rule := ⟨.includeIn "公共信用信息平台", "衡水市、自然保护区内县级人民政府信用信息管理部门和负有生态环境保护监督管理职责的部门", "自然保护区内企业事业单位和其他生产经营者的生态环境信用信息"⟩
theorem rule_98953e5f8e97_51 (e : Evidence) :
    review check_98953e5f8e97_51 e = .missing ↔ gap check_98953e5f8e97_51 e :=
  gap_iff check_98953e5f8e97_51 e
example : tests check_98953e5f8e97_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
