import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第四条（节选）　市、区（市）人民政府应当将促进中小企业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a7b60cb15b17_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（市）人民政府", "促进中小企业发展"⟩
theorem rule_a7b60cb15b17_4 (e : Evidence) :
    review check_a7b60cb15b17_4 e = .missing ↔ gap check_a7b60cb15b17_4 e :=
  gap_iff check_a7b60cb15b17_4 e
example : tests check_a7b60cb15b17_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第九条（节选）　市、区（市）人民政府应当建立健全中小企业发展激励制度和企业家荣誉制度，
建立与健全事项
-/
def check_a7b60cb15b17_9 : Rule := ⟨.both, "市、区（市）人民政府", "中小企业发展激励制度和企业家荣誉制度"⟩
theorem rule_a7b60cb15b17_9 (e : Evidence) :
    review check_a7b60cb15b17_9 e = .missing ↔ gap check_a7b60cb15b17_9 e :=
  gap_iff check_a7b60cb15b17_9 e
example : tests check_a7b60cb15b17_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第二十七条（节选）　市、区（市）人民政府及其有关部门应当建立中小企业信贷激励机制，
建立或设立事项
-/
def check_a7b60cb15b17_27 : Rule := ⟨.establish, "市、区（市）人民政府及其有关部门", "中小企业信贷激励机制"⟩
theorem rule_a7b60cb15b17_27 (e : Evidence) :
    review check_a7b60cb15b17_27 e = .missing ↔ gap check_a7b60cb15b17_27 e :=
  gap_iff check_a7b60cb15b17_27 e
example : tests check_a7b60cb15b17_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第二十八条（节选）　市、区（市）人民政府及其有关部门应当建立中小企业应急转贷支持机制，
建立或设立事项
-/
def check_a7b60cb15b17_28 : Rule := ⟨.establish, "市、区（市）人民政府及其有关部门", "中小企业应急转贷支持机制"⟩
theorem rule_a7b60cb15b17_28 (e : Evidence) :
    review check_a7b60cb15b17_28 e = .missing ↔ gap check_a7b60cb15b17_28 e :=
  gap_iff check_a7b60cb15b17_28 e
example : tests check_a7b60cb15b17_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第四条（节选）　市、区（市）人民政府应当将中小学校的建设纳入国民经济和社会发展规划、年度计划以及城乡建设规划，
纳入或列入事项
-/
def check_ac34d7313b31_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、年度计划以及城乡建设规划", "市、区（市）人民政府", "中小学校的建设"⟩
theorem rule_ac34d7313b31_4 (e : Evidence) :
    review check_ac34d7313b31_4 e = .missing ↔ gap check_ac34d7313b31_4 e :=
  gap_iff check_ac34d7313b31_4 e
example : tests check_ac34d7313b31_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第二十七条（节选）　市、区（市）人民政府应当将符合条件的高技能人才列入高层次人才分类目录，
纳入或列入事项
-/
def check_e801fdbc44eb_27 : Rule := ⟨.includeIn "高层次人才分类目录", "市、区（市）人民政府", "符合条件的高技能人才"⟩
theorem rule_e801fdbc44eb_27 (e : Evidence) :
    review check_e801fdbc44eb_27 e = .missing ↔ gap check_e801fdbc44eb_27 e :=
  gap_iff check_e801fdbc44eb_27 e
example : tests check_e801fdbc44eb_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第三十六条（节选）　企业应当建立正常的工资增长机制，
建立或设立事项
-/
def check_e801fdbc44eb_36 : Rule := ⟨.establish, "企业", "正常的工资增长机制"⟩
theorem rule_e801fdbc44eb_36 (e : Evidence) :
    review check_e801fdbc44eb_36 e = .missing ↔ gap check_e801fdbc44eb_36 e :=
  gap_iff check_e801fdbc44eb_36 e
example : tests check_e801fdbc44eb_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第三条（节选）　市、区（市）人民政府应当将价格调控工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_236e3f1c5b66_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区（市）人民政府", "价格调控工作"⟩
theorem rule_236e3f1c5b66_3 (e : Evidence) :
    review check_236e3f1c5b66_3 e = .missing ↔ gap check_236e3f1c5b66_3 e :=
  gap_iff check_236e3f1c5b66_3 e
example : tests check_236e3f1c5b66_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第十八条（节选）　市、区（市）人民政府应当建立农副产品、农业生产资料等重要商品储备制度，
建立或设立事项
-/
def check_236e3f1c5b66_18 : Rule := ⟨.establish, "市、区（市）人民政府", "农副产品、农业生产资料等重要商品储备制度"⟩
theorem rule_236e3f1c5b66_18 (e : Evidence) :
    review check_236e3f1c5b66_18 e = .missing ↔ gap check_236e3f1c5b66_18 e :=
  gap_iff check_236e3f1c5b66_18 e
example : tests check_236e3f1c5b66_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第二十六条（节选）　价格主管部门实施专项调查，应当制定专项调查工作方案，
制定文件
-/
def check_daec50664faf_26 : Rule := ⟨.formulate, "价格主管部门实施专项调查，", "专项调查工作方案"⟩
theorem rule_daec50664faf_26 (e : Evidence) :
    review check_daec50664faf_26 e = .missing ↔ gap check_daec50664faf_26 e :=
  gap_iff check_daec50664faf_26 e
example : tests check_daec50664faf_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第四条（节选）　市、区（市）人民政府应当建立先行先试保障机制，
建立或设立事项
-/
def check_b9ee649dd88f_4 : Rule := ⟨.establish, "市、区（市）人民政府", "先行先试保障机制"⟩
theorem rule_b9ee649dd88f_4 (e : Evidence) :
    review check_b9ee649dd88f_4 e = .missing ↔ gap check_b9ee649dd88f_4 e :=
  gap_iff check_b9ee649dd88f_4 e
example : tests check_b9ee649dd88f_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第九条（节选）　财政、民营经济、地方金融监管等部门应当完善融资风险补偿机制，
健全或完善事项
-/
def check_b9ee649dd88f_9 : Rule := ⟨.improve, "财政、民营经济、地方金融监管等部门", "融资风险补偿机制"⟩
theorem rule_b9ee649dd88f_9 (e : Evidence) :
    review check_b9ee649dd88f_9 e = .missing ↔ gap check_b9ee649dd88f_9 e :=
  gap_iff check_b9ee649dd88f_9 e
example : tests check_b9ee649dd88f_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第五条（节选）　市、区（市）人民政府应当制定既有建筑节能改造年度计划，
制定文件
-/
def check_9ebeece0cf03_5 : Rule := ⟨.formulate, "市、区（市）人民政府", "既有建筑节能改造年度计划"⟩
theorem rule_9ebeece0cf03_5 (e : Evidence) :
    review check_9ebeece0cf03_5 e = .missing ↔ gap check_9ebeece0cf03_5 e :=
  gap_iff check_9ebeece0cf03_5 e
example : tests check_9ebeece0cf03_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第三十七条（节选）　体育、财政等部门应当健全购买全民健身公共服务机制，
健全或完善事项
-/
def check_ee8c890a4a03_37 : Rule := ⟨.improve, "体育、财政等部门", "购买全民健身公共服务机制"⟩
theorem rule_ee8c890a4a03_37 (e : Evidence) :
    review check_ee8c890a4a03_37 e = .missing ↔ gap check_ee8c890a4a03_37 e :=
  gap_iff check_ee8c890a4a03_37 e
example : tests check_ee8c890a4a03_37 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第四条（节选）　市、区（市）人民政府应当将发展养老服务纳入国民经济和社会发展规划、年度计划，
纳入或列入事项
-/
def check_ad080f2d3d6f_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、年度计划", "市、区（市）人民政府", "发展养老服务"⟩
theorem rule_ad080f2d3d6f_4 (e : Evidence) :
    review check_ad080f2d3d6f_4 e = .missing ↔ gap check_ad080f2d3d6f_4 e :=
  gap_iff check_ad080f2d3d6f_4 e
example : tests check_ad080f2d3d6f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第八条（节选）　市、区（市）人民政府应当将养老服务设施建设用地纳入土地利用总体规划和年度用地计划。
纳入或列入事项
-/
def check_ad080f2d3d6f_8 : Rule := ⟨.includeIn "土地利用总体规划和年度用地计划", "市、区（市）人民政府", "养老服务设施建设用地"⟩
theorem rule_ad080f2d3d6f_8 (e : Evidence) :
    review check_ad080f2d3d6f_8 e = .missing ↔ gap check_ad080f2d3d6f_8 e :=
  gap_iff check_ad080f2d3d6f_8 e
example : tests check_ad080f2d3d6f_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第十条（节选）　镇人民政府应当将农村养老服务设施纳入农村公共服务设施统一规划，
纳入或列入事项
-/
def check_ad080f2d3d6f_10 : Rule := ⟨.includeIn "农村公共服务设施统一规划", "镇人民政府", "农村养老服务设施"⟩
theorem rule_ad080f2d3d6f_10 (e : Evidence) :
    review check_ad080f2d3d6f_10 e = .missing ↔ gap check_ad080f2d3d6f_10 e :=
  gap_iff check_ad080f2d3d6f_10 e
example : tests check_ad080f2d3d6f_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第三十八条（节选）　市、区（市）人民政府应当设立养老服务发展专项资金。
建立或设立事项
-/
def check_ad080f2d3d6f_38 : Rule := ⟨.establish, "市、区（市）人民政府", "养老服务发展专项资金"⟩
theorem rule_ad080f2d3d6f_38 (e : Evidence) :
    review check_ad080f2d3d6f_38 e = .missing ↔ gap check_ad080f2d3d6f_38 e :=
  gap_iff check_ad080f2d3d6f_38 e
example : tests check_ad080f2d3d6f_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第四十四条（节选）　市、区（市）人民政府应当建立养老服务专业人才培养、激励机制。
建立或设立事项
-/
def check_ad080f2d3d6f_44 : Rule := ⟨.establish, "市、区（市）人民政府", "养老服务专业人才培养、激励机制"⟩
theorem rule_ad080f2d3d6f_44 (e : Evidence) :
    review check_ad080f2d3d6f_44 e = .missing ↔ gap check_ad080f2d3d6f_44 e :=
  gap_iff check_ad080f2d3d6f_44 e
example : tests check_ad080f2d3d6f_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第二十条（节选）　人力资源和社会保障行政部门实施日常巡视检查应当制定检查计划，
制定文件
-/
def check_fd76a97fb452_20 : Rule := ⟨.formulate, "人力资源和社会保障行政部门实施日常巡视检查", "检查计划"⟩
theorem rule_fd76a97fb452_20 (e : Evidence) :
    review check_fd76a97fb452_20 e = .missing ↔ gap check_fd76a97fb452_20 e :=
  gap_iff check_fd76a97fb452_20 e
example : tests check_fd76a97fb452_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第二十七条（节选）　历史建筑和传统风貌建筑保护利用时，确因保护需要无法满足现行国家工程建设消防技术标准要求的，应当制定科学合理的防火安全保障方案，
制定文件
-/
def check_be1e75f810e4_27 : Rule := ⟨.formulate, "历史建筑和传统风貌建筑保护利用时，确因保护需要无法满足现行国家工程建设消防技术标准要求的，", "科学合理的防火安全保障方案"⟩
theorem rule_be1e75f810e4_27 (e : Evidence) :
    review check_be1e75f810e4_27 e = .missing ↔ gap check_be1e75f810e4_27 e :=
  gap_iff check_be1e75f810e4_27 e
example : tests check_be1e75f810e4_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第八条（节选）　市、区（市）人民政府及其有关部门应当建立品牌梯次培育工作机制，
建立或设立事项
-/
def check_c76aa3e69189_8 : Rule := ⟨.establish, "市、区（市）人民政府及其有关部门", "品牌梯次培育工作机制"⟩
theorem rule_c76aa3e69189_8 (e : Evidence) :
    review check_c76aa3e69189_8 e = .missing ↔ gap check_c76aa3e69189_8 e :=
  gap_iff check_c76aa3e69189_8 e
example : tests check_c76aa3e69189_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第十条（节选）　镇人民政府应当将农村商业服务设施纳入农村公共服务设施统一规划。
纳入或列入事项
-/
def check_6334d38d8d0a_10 : Rule := ⟨.includeIn "农村公共服务设施统一规划", "镇人民政府", "农村商业服务设施"⟩
theorem rule_6334d38d8d0a_10 (e : Evidence) :
    review check_6334d38d8d0a_10 e = .missing ↔ gap check_6334d38d8d0a_10 e :=
  gap_iff check_6334d38d8d0a_10 e
example : tests check_6334d38d8d0a_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第二十七条（节选）　市、区（市）人民政府应当建立重要商品储备制度，
建立或设立事项
-/
def check_6334d38d8d0a_27 : Rule := ⟨.establish, "市、区（市）人民政府", "重要商品储备制度"⟩
theorem rule_6334d38d8d0a_27 (e : Evidence) :
    review check_6334d38d8d0a_27 e = .missing ↔ gap check_6334d38d8d0a_27 e :=
  gap_iff check_6334d38d8d0a_27 e
example : tests check_6334d38d8d0a_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第九条（节选）　市、区（市）人民政府应当将地下空间普查、地质调查、规划编制、综合管理信息平台建设运行维护等资金纳入本级财政预算。
纳入或列入事项
-/
def check_6ec6308781b3_9 : Rule := ⟨.includeIn "本级财政预算", "市、区（市）人民政府", "地下空间普查、地质调查、规划编制、综合管理信息平台建设运行维护等资金"⟩
theorem rule_6ec6308781b3_9 (e : Evidence) :
    review check_6ec6308781b3_9 e = .missing ↔ gap check_6ec6308781b3_9 e :=
  gap_iff check_6ec6308781b3_9 e
example : tests check_6ec6308781b3_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第二十四条（节选）　市和区、县级市民政部门应当建立地名档案，
建立或设立事项
-/
def check_757790bf5f3e_24 : Rule := ⟨.establish, "市和区、县级市民政部门", "地名档案"⟩
theorem rule_757790bf5f3e_24 (e : Evidence) :
    review check_757790bf5f3e_24 e = .missing ↔ gap check_757790bf5f3e_24 e :=
  gap_iff check_757790bf5f3e_24 e
example : tests check_757790bf5f3e_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第四十九条（节选）　市、县级市人民政府应当将特色风貌保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_01de1bcc0d36_49 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级市人民政府", "特色风貌保护工作"⟩
theorem rule_01de1bcc0d36_49 (e : Evidence) :
    review check_01de1bcc0d36_49 e = .missing ↔ gap check_01de1bcc0d36_49 e :=
  gap_iff check_01de1bcc0d36_49 e
example : tests check_01de1bcc0d36_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第六十三条（节选）　城乡规划主管部门、城管执法部门以及其他有关部门、镇人民政府，应当建立健全城乡规划管理信息共享和工作配合机制，
建立与健全事项
-/
def check_01de1bcc0d36_63 : Rule := ⟨.both, "城乡规划主管部门、城管执法部门以及其他有关部门、镇人民政府，", "城乡规划管理信息共享和工作配合机制"⟩
theorem rule_01de1bcc0d36_63 (e : Evidence) :
    review check_01de1bcc0d36_63 e = .missing ↔ gap check_01de1bcc0d36_63 e :=
  gap_iff check_01de1bcc0d36_63 e
example : tests check_01de1bcc0d36_63 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第十二条（节选）　各相关部门应当建立联动响应和约束惩戒机制，
建立或设立事项
-/
def check_3758a3a7b6e2_12 : Rule := ⟨.establish, "各相关部门", "联动响应和约束惩戒机制"⟩
theorem rule_3758a3a7b6e2_12 (e : Evidence) :
    review check_3758a3a7b6e2_12 e = .missing ↔ gap check_3758a3a7b6e2_12 e :=
  gap_iff check_3758a3a7b6e2_12 e
example : tests check_3758a3a7b6e2_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第六条（节选）　市、区（市）人民政府应当将综合行政执法部门依法履行职责所需工作经费列入本级财政预算。
纳入或列入事项
-/
def check_606dcbaa7d03_6 : Rule := ⟨.includeIn "本级财政预算", "市、区（市）人民政府", "综合行政执法部门依法履行职责所需工作经费"⟩
theorem rule_606dcbaa7d03_6 (e : Evidence) :
    review check_606dcbaa7d03_6 e = .missing ↔ gap check_606dcbaa7d03_6 e :=
  gap_iff check_606dcbaa7d03_6 e
example : tests check_606dcbaa7d03_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第四条（节选）　市、区（市）人民政府应当将城市绿化的建设和维护纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_12abdb80a507_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区（市）人民政府", "城市绿化的建设和维护"⟩
theorem rule_12abdb80a507_4 (e : Evidence) :
    review check_12abdb80a507_4 e = .missing ↔ gap check_12abdb80a507_4 e :=
  gap_iff check_12abdb80a507_4 e
example : tests check_12abdb80a507_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第三十九条（节选）　城市园林绿化行政主管部门、城管执法部门和相关部门应当建立健全信息共享的协作机制，
建立与健全事项
-/
def check_12abdb80a507_39 : Rule := ⟨.both, "城市园林绿化行政主管部门、城管执法部门和相关部门", "信息共享的协作机制"⟩
theorem rule_12abdb80a507_39 (e : Evidence) :
    review check_12abdb80a507_39 e = .missing ↔ gap check_12abdb80a507_39 e :=
  gap_iff check_12abdb80a507_39 e
example : tests check_12abdb80a507_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第二十一条（节选）　市人民政府应当建立对海岸带自然风貌保护实施统一领导和组织、协调的工作机制。
建立或设立事项
-/
def check_f8e0212388ad_21 : Rule := ⟨.establish, "市人民政府", "对海岸带自然风貌保护实施统一领导和组织、协调的工作机制"⟩
theorem rule_f8e0212388ad_21 (e : Evidence) :
    review check_f8e0212388ad_21 e = .missing ↔ gap check_f8e0212388ad_21 e :=
  gap_iff check_f8e0212388ad_21 e
example : tests check_f8e0212388ad_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第二十三条（节选）　幼儿园应当制定工作人员岗位职责和考核评价制度、绩效管理制度。
制定文件
-/
def check_a2ace94286c2_23 : Rule := ⟨.formulate, "幼儿园", "工作人员岗位职责和考核评价制度、绩效管理制度"⟩
theorem rule_a2ace94286c2_23 (e : Evidence) :
    review check_a2ace94286c2_23 e = .missing ↔ gap check_a2ace94286c2_23 e :=
  gap_iff check_a2ace94286c2_23 e
example : tests check_a2ace94286c2_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第二十七条（节选）　幼儿园应当建立健康检查制度，
建立或设立事项
-/
def check_a2ace94286c2_27 : Rule := ⟨.establish, "幼儿园", "健康检查制度"⟩
theorem rule_a2ace94286c2_27 (e : Evidence) :
    review check_a2ace94286c2_27 e = .missing ↔ gap check_a2ace94286c2_27 e :=
  gap_iff check_a2ace94286c2_27 e
example : tests check_a2ace94286c2_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第四十一条（节选）　市、区（市）人民政府应当制定公办幼儿园生均公用经费标准和享受政府补助的民办幼儿园的生均补助标准，
制定文件
-/
def check_a2ace94286c2_41 : Rule := ⟨.formulate, "市、区（市）人民政府", "公办幼儿园生均公用经费标准和享受政府补助的民办幼儿园的生均补助标准"⟩
theorem rule_a2ace94286c2_41 (e : Evidence) :
    review check_a2ace94286c2_41 e = .missing ↔ gap check_a2ace94286c2_41 e :=
  gap_iff check_a2ace94286c2_41 e
example : tests check_a2ace94286c2_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第四十二条（节选）　市、区（市）人民政府应当设立学前教育专项资金，
建立或设立事项
-/
def check_a2ace94286c2_42 : Rule := ⟨.establish, "市、区（市）人民政府", "学前教育专项资金"⟩
theorem rule_a2ace94286c2_42 (e : Evidence) :
    review check_a2ace94286c2_42 e = .missing ↔ gap check_a2ace94286c2_42 e :=
  gap_iff check_a2ace94286c2_42 e
example : tests check_a2ace94286c2_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第四十一条（节选）　市、区（市）人民政府应当健全安全生产巡查制度，
健全或完善事项
-/
def check_95956739203e_41 : Rule := ⟨.improve, "市、区（市）人民政府", "安全生产巡查制度"⟩
theorem rule_95956739203e_41 (e : Evidence) :
    review check_95956739203e_41 e = .missing ↔ gap check_95956739203e_41 e :=
  gap_iff check_95956739203e_41 e
example : tests check_95956739203e_41 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第四十五条（节选）　公安机关应当将家庭暴力、性骚扰等案件纳入接警受理范围，
纳入或列入事项
-/
def check_aecad8dee743_45 : Rule := ⟨.includeIn "接警受理范围", "公安机关", "家庭暴力、性骚扰等案件"⟩
theorem rule_aecad8dee743_45 (e : Evidence) :
    review check_aecad8dee743_45 e = .missing ↔ gap check_aecad8dee743_45 e :=
  gap_iff check_aecad8dee743_45 e
example : tests check_aecad8dee743_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第四条（节选）　市、区（市）人民政府应当将民办教育事业列入教育事业发展规划，
纳入或列入事项
-/
def check_05729b110018_4 : Rule := ⟨.includeIn "教育事业发展规划", "市、区（市）人民政府", "民办教育事业"⟩
theorem rule_05729b110018_4 (e : Evidence) :
    review check_05729b110018_4 e = .missing ↔ gap check_05729b110018_4 e :=
  gap_iff check_05729b110018_4 e
example : tests check_05729b110018_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第五条（节选）　市人民政府应当设立民办教育发展专项资金，
建立或设立事项
-/
def check_05729b110018_5 : Rule := ⟨.establish, "市人民政府", "民办教育发展专项资金"⟩
theorem rule_05729b110018_5 (e : Evidence) :
    review check_05729b110018_5 e = .missing ↔ gap check_05729b110018_5 e :=
  gap_iff check_05729b110018_5 e
example : tests check_05729b110018_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第十三条（节选）　审批机关、登记机关应当建立信息查询制度，
建立或设立事项
-/
def check_05729b110018_13 : Rule := ⟨.establish, "审批机关、登记机关", "信息查询制度"⟩
theorem rule_05729b110018_13 (e : Evidence) :
    review check_05729b110018_13 e = .missing ↔ gap check_05729b110018_13 e :=
  gap_iff check_05729b110018_13 e
example : tests check_05729b110018_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第七条（节选）　市、区（市）人民政府应当制定本辖区的医疗急救用血预案。
制定文件
-/
def check_64e46ae96f62_7 : Rule := ⟨.formulate, "市、区（市）人民政府", "本辖区的医疗急救用血预案"⟩
theorem rule_64e46ae96f62_7 (e : Evidence) :
    review check_64e46ae96f62_7 e = .missing ↔ gap check_64e46ae96f62_7 e :=
  gap_iff check_64e46ae96f62_7 e
example : tests check_64e46ae96f62_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第四条（节选）　区（市）人民政府应当设立房屋使用安全补助专项资金，
建立或设立事项
-/
def check_967f3f687f43_4 : Rule := ⟨.establish, "区（市）人民政府", "房屋使用安全补助专项资金"⟩
theorem rule_967f3f687f43_4 (e : Evidence) :
    review check_967f3f687f43_4 e = .missing ↔ gap check_967f3f687f43_4 e :=
  gap_iff check_967f3f687f43_4 e
example : tests check_967f3f687f43_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文节选
第四条（节选）　教育行政部门应当将控制吸烟的宣传教育纳入学校的健康教育计划。
纳入或列入事项
-/
def check_21266bedeb7d_4 : Rule := ⟨.includeIn "学校的健康教育计划", "教育行政部门", "控制吸烟的宣传教育"⟩
theorem rule_21266bedeb7d_4 (e : Evidence) :
    review check_21266bedeb7d_4 e = .missing ↔ gap check_21266bedeb7d_4 e :=
  gap_iff check_21266bedeb7d_4 e
example : tests check_21266bedeb7d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文节选
第十二条（节选）　控制吸烟监督管理部门应当建立投诉举报制度，
建立或设立事项
-/
def check_21266bedeb7d_12 : Rule := ⟨.establish, "控制吸烟监督管理部门", "投诉举报制度"⟩
theorem rule_21266bedeb7d_12 (e : Evidence) :
    review check_21266bedeb7d_12 e = .missing ↔ gap check_21266bedeb7d_12 e :=
  gap_iff check_21266bedeb7d_12 e
example : tests check_21266bedeb7d_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第四条（节选）　市、区（市）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4d9f38e8a458_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（市）人民政府", "文明行为促进工作"⟩
theorem rule_4d9f38e8a458_4 (e : Evidence) :
    review check_4d9f38e8a458_4 e = .missing ↔ gap check_4d9f38e8a458_4 e :=
  gap_iff check_4d9f38e8a458_4 e
example : tests check_4d9f38e8a458_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第十四条（节选）　银行、邮政、通信、医院、公共交通等窗口服务行业应当制定优质服务标准。
制定文件
-/
def check_4d9f38e8a458_14 : Rule := ⟨.formulate, "银行、邮政、通信、医院、公共交通等窗口服务行业", "优质服务标准"⟩
theorem rule_4d9f38e8a458_14 (e : Evidence) :
    review check_4d9f38e8a458_14 e = .missing ↔ gap check_4d9f38e8a458_14 e :=
  gap_iff check_4d9f38e8a458_14 e
example : tests check_4d9f38e8a458_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第二十五条（节选）　市、区（市）精神文明建设工作机构应当把文明行为促进工作纳入城市文明指数测评体系，
纳入或列入事项
-/
def check_4d9f38e8a458_25 : Rule := ⟨.includeIn "城市文明指数测评体系", "市、区（市）精神文明建设工作机构", "文明行为促进工作"⟩
theorem rule_4d9f38e8a458_25 (e : Evidence) :
    review check_4d9f38e8a458_25 e = .missing ↔ gap check_4d9f38e8a458_25 e :=
  gap_iff check_4d9f38e8a458_25 e
example : tests check_4d9f38e8a458_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第六十四条（节选）　市、区（市）人民政府应当健全旅游安全工作责任制，
健全或完善事项
-/
def check_bf7935d78eee_64 : Rule := ⟨.improve, "市、区（市）人民政府", "旅游安全工作责任制"⟩
theorem rule_bf7935d78eee_64 (e : Evidence) :
    review check_bf7935d78eee_64 e = .missing ↔ gap check_bf7935d78eee_64 e :=
  gap_iff check_bf7935d78eee_64 e
example : tests check_bf7935d78eee_64 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第三条（节选）　市、区（市）人民政府应当将残疾人事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_99d386e0fb91_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（市）人民政府", "残疾人事业"⟩
theorem rule_99d386e0fb91_3 (e : Evidence) :
    review check_99d386e0fb91_3 e = .missing ↔ gap check_99d386e0fb91_3 e :=
  gap_iff check_99d386e0fb91_3 e
example : tests check_99d386e0fb91_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第七条（节选）　市、区（市）人民政府应当建立残疾人口状况统计分析制度，
建立或设立事项
-/
def check_99d386e0fb91_7 : Rule := ⟨.establish, "市、区（市）人民政府", "残疾人口状况统计分析制度"⟩
theorem rule_99d386e0fb91_7 (e : Evidence) :
    review check_99d386e0fb91_7 e = .missing ↔ gap check_99d386e0fb91_7 e :=
  gap_iff check_99d386e0fb91_7 e
example : tests check_99d386e0fb91_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第十三条（节选）　市、区（市）人民政府应当建立和完善以社区康复为基础、康复机构为骨干、残疾人家庭为依托的残疾人康复服务体系。
建立与健全事项
-/
def check_99d386e0fb91_13 : Rule := ⟨.both, "市、区（市）人民政府", "以社区康复为基础、康复机构为骨干、残疾人家庭为依托的残疾人康复服务体系"⟩
theorem rule_99d386e0fb91_13 (e : Evidence) :
    review check_99d386e0fb91_13 e = .missing ↔ gap check_99d386e0fb91_13 e :=
  gap_iff check_99d386e0fb91_13 e
example : tests check_99d386e0fb91_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第十四条（节选）　市、区（市）人民政府应当将残疾人医疗康复项目按照规定纳入社会医疗保险范围，
纳入或列入事项
-/
def check_99d386e0fb91_14 : Rule := ⟨.includeIn "社会医疗保险范围", "市、区（市）人民政府", "残疾人医疗康复项目按照规定"⟩
theorem rule_99d386e0fb91_14 (e : Evidence) :
    review check_99d386e0fb91_14 e = .missing ↔ gap check_99d386e0fb91_14 e :=
  gap_iff check_99d386e0fb91_14 e
example : tests check_99d386e0fb91_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第十七条（节选）　市、区（市）人民政府应当将残疾人教育纳入教育事业发展规划和评价考核体系，
纳入或列入事项
-/
def check_99d386e0fb91_17 : Rule := ⟨.includeIn "教育事业发展规划和评价考核体系", "市、区（市）人民政府", "残疾人教育"⟩
theorem rule_99d386e0fb91_17 (e : Evidence) :
    review check_99d386e0fb91_17 e = .missing ↔ gap check_99d386e0fb91_17 e :=
  gap_iff check_99d386e0fb91_17 e
example : tests check_99d386e0fb91_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第二十五条（节选）　市、区（市）人民政府应当制定促进和保护残疾人劳动就业的政策措施，
制定文件
-/
def check_99d386e0fb91_25 : Rule := ⟨.formulate, "市、区（市）人民政府", "促进和保护残疾人劳动就业的政策措施"⟩
theorem rule_99d386e0fb91_25 (e : Evidence) :
    review check_99d386e0fb91_25 e = .missing ↔ gap check_99d386e0fb91_25 e :=
  gap_iff check_99d386e0fb91_25 e
example : tests check_99d386e0fb91_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第三十六条（节选）　市、区（市）人民政府应当将残疾人基本生活保障纳入当地社会保障体系。
纳入或列入事项
-/
def check_99d386e0fb91_36 : Rule := ⟨.includeIn "当地社会保障体系", "市、区（市）人民政府", "残疾人基本生活保障"⟩
theorem rule_99d386e0fb91_36 (e : Evidence) :
    review check_99d386e0fb91_36 e = .missing ↔ gap check_99d386e0fb91_36 e :=
  gap_iff check_99d386e0fb91_36 e
example : tests check_99d386e0fb91_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第四十条（节选）　民政部门、残疾人联合会应当将符合条件的残疾人纳入供养、托养范围。
纳入或列入事项
-/
def check_99d386e0fb91_40 : Rule := ⟨.includeIn "供养、托养范围", "民政部门、残疾人联合会", "符合条件的残疾人"⟩
theorem rule_99d386e0fb91_40 (e : Evidence) :
    review check_99d386e0fb91_40 e = .missing ↔ gap check_99d386e0fb91_40 e :=
  gap_iff check_99d386e0fb91_40 e
example : tests check_99d386e0fb91_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第七条（节选）　市、区（市）人民政府应当设立民用建筑节能专项资金，
建立或设立事项
-/
def check_f571ba7bf12b_7 : Rule := ⟨.establish, "市、区（市）人民政府", "民用建筑节能专项资金"⟩
theorem rule_f571ba7bf12b_7 (e : Evidence) :
    review check_f571ba7bf12b_7 e = .missing ↔ gap check_f571ba7bf12b_7 e :=
  gap_iff check_f571ba7bf12b_7 e
example : tests check_f571ba7bf12b_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第三十六条（节选）　河道主管机关应当建立河道检查巡查制度，
建立或设立事项
-/
def check_a4849ce809c9_36 : Rule := ⟨.establish, "河道主管机关", "河道检查巡查制度"⟩
theorem rule_a4849ce809c9_36 (e : Evidence) :
    review check_a4849ce809c9_36 e = .missing ↔ gap check_a4849ce809c9_36 e :=
  gap_iff check_a4849ce809c9_36 e
example : tests check_a4849ce809c9_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第二十八条（节选）　浮山和太平山公园管理机构应当建立常态化社会沟通机制，
建立或设立事项
-/
def check_a10912f5ae98_28 : Rule := ⟨.establish, "浮山和太平山公园管理机构", "常态化社会沟通机制"⟩
theorem rule_a10912f5ae98_28 (e : Evidence) :
    review check_a10912f5ae98_28 e = .missing ↔ gap check_a10912f5ae98_28 e :=
  gap_iff check_a10912f5ae98_28 e
example : tests check_a10912f5ae98_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第五条（节选）　市、沿海区（市）人民政府应当建立完善海岸带综合管理工作协调机制，
建立与健全事项
-/
def check_c4af96de9cfd_5 : Rule := ⟨.both, "市、沿海区（市）人民政府", "海岸带综合管理工作协调机制"⟩
theorem rule_c4af96de9cfd_5 (e : Evidence) :
    review check_c4af96de9cfd_5 e = .missing ↔ gap check_c4af96de9cfd_5 e :=
  gap_iff check_c4af96de9cfd_5 e
example : tests check_c4af96de9cfd_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第三十三条（节选）　市、沿海区（市）人民政府应当制定海岸带整治修复计划，
制定文件
-/
def check_c4af96de9cfd_33 : Rule := ⟨.formulate, "市、沿海区（市）人民政府", "海岸带整治修复计划"⟩
theorem rule_c4af96de9cfd_33 (e : Evidence) :
    review check_c4af96de9cfd_33 e = .missing ↔ gap check_c4af96de9cfd_33 e :=
  gap_iff check_c4af96de9cfd_33 e
example : tests check_c4af96de9cfd_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第四十五条（节选）　市、沿海区（市）渔业行政主管部门应当编制养殖水域滩涂规划，
编制文件
-/
def check_c4af96de9cfd_45 : Rule := ⟨.compile, "市、沿海区（市）渔业行政主管部门", "养殖水域滩涂规划"⟩
theorem rule_c4af96de9cfd_45 (e : Evidence) :
    review check_c4af96de9cfd_45 e = .missing ↔ gap check_c4af96de9cfd_45 e :=
  gap_iff check_c4af96de9cfd_45 e
example : tests check_c4af96de9cfd_45 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第四十九条（节选）　沿海区（市）人民政府、经济功能区管理机构以及行使海岸带管理职权的部门，应当建立健全海岸带规划管理信息共享和工作配合机制，
建立与健全事项
-/
def check_c4af96de9cfd_49 : Rule := ⟨.both, "沿海区（市）人民政府、经济功能区管理机构以及行使海岸带管理职权的部门，", "海岸带规划管理信息共享和工作配合机制"⟩
theorem rule_c4af96de9cfd_49 (e : Evidence) :
    review check_c4af96de9cfd_49 e = .missing ↔ gap check_c4af96de9cfd_49 e :=
  gap_iff check_c4af96de9cfd_49 e
example : tests check_c4af96de9cfd_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第三十一条（节选）　市、相关区（市）应当建立海洋牧场管理联合执法机制，
建立或设立事项
-/
def check_639bd327ba7c_31 : Rule := ⟨.establish, "市、相关区（市）", "海洋牧场管理联合执法机制"⟩
theorem rule_639bd327ba7c_31 (e : Evidence) :
    review check_639bd327ba7c_31 e = .missing ↔ gap check_639bd327ba7c_31 e :=
  gap_iff check_639bd327ba7c_31 e
example : tests check_639bd327ba7c_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第三十二条（节选）　渔业、自然资源和规划、生态环境、交通运输、文化和旅游、应急管理、公安、气象、海事、海警等部门和单位，应当建立海洋牧场管理信息沟通和重大事件通报制度，
建立或设立事项
-/
def check_639bd327ba7c_32 : Rule := ⟨.establish, "渔业、自然资源和规划、生态环境、交通运输、文化和旅游、应急管理、公安、气象、海事、海警等部门和单位，", "海洋牧场管理信息沟通和重大事件通报制度"⟩
theorem rule_639bd327ba7c_32 (e : Evidence) :
    review check_639bd327ba7c_32 e = .missing ↔ gap check_639bd327ba7c_32 e :=
  gap_iff check_639bd327ba7c_32 e
example : tests check_639bd327ba7c_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第二十五条（节选）　科技、海洋发展等部门应当将海洋科技创新纳入科技创新规划、计划，
纳入或列入事项
-/
def check_911482436ee2_25 : Rule := ⟨.includeIn "科技创新规划、计划", "科技、海洋发展等部门", "海洋科技创新"⟩
theorem rule_911482436ee2_25 (e : Evidence) :
    review check_911482436ee2_25 e = .missing ↔ gap check_911482436ee2_25 e :=
  gap_iff check_911482436ee2_25 e
example : tests check_911482436ee2_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第三十条（节选）　市、区（市）人民政府及其有关部门应当健全海洋资源开发利用和保护管理制度，
健全或完善事项
-/
def check_911482436ee2_30 : Rule := ⟨.improve, "市、区（市）人民政府及其有关部门", "海洋资源开发利用和保护管理制度"⟩
theorem rule_911482436ee2_30 (e : Evidence) :
    review check_911482436ee2_30 e = .missing ↔ gap check_911482436ee2_30 e :=
  gap_iff check_911482436ee2_30 e
example : tests check_911482436ee2_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第五十一条（节选）　市、区（市）人民政府应当完善海洋发展专家咨询机制，
健全或完善事项
-/
def check_911482436ee2_51 : Rule := ⟨.improve, "市、区（市）人民政府", "海洋发展专家咨询机制"⟩
theorem rule_911482436ee2_51 (e : Evidence) :
    review check_911482436ee2_51 e = .missing ↔ gap check_911482436ee2_51 e :=
  gap_iff check_911482436ee2_51 e
example : tests check_911482436ee2_51 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第五十四条（节选）　市、区（市）人民政府及其有关部门应当建立健全鼓励创新、宽容失败的制度机制，
建立与健全事项
-/
def check_911482436ee2_54 : Rule := ⟨.both, "市、区（市）人民政府及其有关部门", "鼓励创新、宽容失败的制度机制"⟩
theorem rule_911482436ee2_54 (e : Evidence) :
    review check_911482436ee2_54 e = .missing ↔ gap check_911482436ee2_54 e :=
  gap_iff check_911482436ee2_54 e
example : tests check_911482436ee2_54 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第三条（节选）　市、区（市）人民政府应当将燃气事业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_802428894222_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（市）人民政府", "燃气事业发展"⟩
theorem rule_802428894222_3 (e : Evidence) :
    review check_802428894222_3 e = .missing ↔ gap check_802428894222_3 e :=
  gap_iff check_802428894222_3 e
example : tests check_802428894222_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第三十九条（节选）　燃气经营者改动市政燃气设施，应当制定改动方案，
制定文件
-/
def check_802428894222_39 : Rule := ⟨.formulate, "燃气经营者改动市政燃气设施，", "改动方案"⟩
theorem rule_802428894222_39 (e : Evidence) :
    review check_802428894222_39 e = .missing ↔ gap check_802428894222_39 e :=
  gap_iff check_802428894222_39 e
example : tests check_802428894222_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第四条（节选）　市、区（市）人民政府应当将物业管理纳入社区建设和社会治理体系，
纳入或列入事项
-/
def check_8eaa158c8689_4 : Rule := ⟨.includeIn "社区建设和社会治理体系", "市、区（市）人民政府", "物业管理"⟩
theorem rule_8eaa158c8689_4 (e : Evidence) :
    review check_8eaa158c8689_4 e = .missing ↔ gap check_8eaa158c8689_4 e :=
  gap_iff check_8eaa158c8689_4 e
example : tests check_8eaa158c8689_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第二十六条（节选）　市物业主管部门应当建立电子投票系统，
建立或设立事项
-/
def check_8eaa158c8689_26 : Rule := ⟨.establish, "市物业主管部门", "电子投票系统"⟩
theorem rule_8eaa158c8689_26 (e : Evidence) :
    review check_8eaa158c8689_26 e = .missing ↔ gap check_8eaa158c8689_26 e :=
  gap_iff check_8eaa158c8689_26 e
example : tests check_8eaa158c8689_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第十五条（节选）　畜禽屠宰厂应当建立健全肉品品质检验管理制度，
建立与健全事项
-/
def check_9e90c60df0fb_15 : Rule := ⟨.both, "畜禽屠宰厂", "肉品品质检验管理制度"⟩
theorem rule_9e90c60df0fb_15 (e : Evidence) :
    review check_9e90c60df0fb_15 e = .missing ↔ gap check_9e90c60df0fb_15 e :=
  gap_iff check_9e90c60df0fb_15 e
example : tests check_9e90c60df0fb_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第六条（节选）　市、区（市）人民政府应当将科技创新工作所需经费纳入本级财政预算，
纳入或列入事项
-/
def check_ab0717cf7995_6 : Rule := ⟨.includeIn "本级财政预算", "市、区（市）人民政府", "科技创新工作所需经费"⟩
theorem rule_ab0717cf7995_6 (e : Evidence) :
    review check_ab0717cf7995_6 e = .missing ↔ gap check_ab0717cf7995_6 e :=
  gap_iff check_ab0717cf7995_6 e
example : tests check_ab0717cf7995_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第四十九条（节选）　市、区（市）人民政府应当建立科技信贷风险补偿机制和知识产权质押融资风险补偿机制，
建立或设立事项
-/
def check_ab0717cf7995_49 : Rule := ⟨.establish, "市、区（市）人民政府", "科技信贷风险补偿机制和知识产权质押融资风险补偿机制"⟩
theorem rule_ab0717cf7995_49 (e : Evidence) :
    review check_ab0717cf7995_49 e = .missing ↔ gap check_ab0717cf7995_49 e :=
  gap_iff check_ab0717cf7995_49 e
example : tests check_ab0717cf7995_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第六十条（节选）　市、区（市）人民政府应当建立完善科技创新决策咨询机制，
建立与健全事项
-/
def check_ab0717cf7995_60 : Rule := ⟨.both, "市、区（市）人民政府", "科技创新决策咨询机制"⟩
theorem rule_ab0717cf7995_60 (e : Evidence) :
    review check_ab0717cf7995_60 e = .missing ↔ gap check_ab0717cf7995_60 e :=
  gap_iff check_ab0717cf7995_60 e
example : tests check_ab0717cf7995_60 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第六十五条（节选）　市、区（市）人民政府应当完善知识产权纠纷多元化解决机制，
健全或完善事项
-/
def check_ab0717cf7995_65 : Rule := ⟨.improve, "市、区（市）人民政府", "知识产权纠纷多元化解决机制"⟩
theorem rule_ab0717cf7995_65 (e : Evidence) :
    review check_ab0717cf7995_65 e = .missing ↔ gap check_ab0717cf7995_65 e :=
  gap_iff check_ab0717cf7995_65 e
example : tests check_ab0717cf7995_65 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第九条（节选）　所有单位应当健全安全管理制度，
健全或完善事项
-/
def check_4cd48f082797_9 : Rule := ⟨.improve, "所有单位", "安全管理制度"⟩
theorem rule_4cd48f082797_9 (e : Evidence) :
    review check_4cd48f082797_9 e = .missing ↔ gap check_4cd48f082797_9 e :=
  gap_iff check_4cd48f082797_9 e
example : tests check_4cd48f082797_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第十条（节选）　市、区(市)人民政府及其有关部门、镇人民政府、街道办事处、居(村)民委员会，应当建立社会稳定风险评估和隐患排查制度，
建立或设立事项
-/
def check_4cd48f082797_10 : Rule := ⟨.establish, "市、区(市)人民政府及其有关部门、镇人民政府、街道办事处、居(村)民委员会，", "社会稳定风险评估和隐患排查制度"⟩
theorem rule_4cd48f082797_10 (e : Evidence) :
    review check_4cd48f082797_10 e = .missing ↔ gap check_4cd48f082797_10 e :=
  gap_iff check_4cd48f082797_10 e
example : tests check_4cd48f082797_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第十九条（节选）　学校(幼儿园)应当把应急知识教育纳入教学内容，
纳入或列入事项
-/
def check_4cd48f082797_19 : Rule := ⟨.includeIn "教学内容", "学校(幼儿园)", "应急知识教育"⟩
theorem rule_4cd48f082797_19 (e : Evidence) :
    review check_4cd48f082797_19 e = .missing ↔ gap check_4cd48f082797_19 e :=
  gap_iff check_4cd48f082797_19 e
example : tests check_4cd48f082797_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第四条（节选）　市、区（市）人民政府应当将红十字事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f178e0000861_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（市）人民政府", "红十字事业"⟩
theorem rule_f178e0000861_4 (e : Evidence) :
    review check_f178e0000861_4 e = .missing ↔ gap check_f178e0000861_4 e :=
  gap_iff check_f178e0000861_4 e
example : tests check_f178e0000861_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第十六条（节选）　市、区（市）人民政府应当将红十字应急救援工作纳入政府一体化应急救援体系，
纳入或列入事项
-/
def check_f178e0000861_16 : Rule := ⟨.includeIn "政府一体化应急救援体系", "市、区（市）人民政府", "红十字应急救援工作"⟩
theorem rule_f178e0000861_16 (e : Evidence) :
    review check_f178e0000861_16 e = .missing ↔ gap check_f178e0000861_16 e :=
  gap_iff check_f178e0000861_16 e
example : tests check_f178e0000861_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第二十一条（节选）　市教育、人力资源社会保障、发展改革部门应当制定年度招生计划。
制定文件
-/
def check_7b4a8b7eb0a5_21 : Rule := ⟨.formulate, "市教育、人力资源社会保障、发展改革部门", "年度招生计划"⟩
theorem rule_7b4a8b7eb0a5_21 (e : Evidence) :
    review check_7b4a8b7eb0a5_21 e = .missing ↔ gap check_7b4a8b7eb0a5_21 e :=
  gap_iff check_7b4a8b7eb0a5_21 e
example : tests check_7b4a8b7eb0a5_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第四十四条（节选）　市、区（市）人民政府应当将职业教育纳入公共财政保障范围，
纳入或列入事项
-/
def check_7b4a8b7eb0a5_44 : Rule := ⟨.includeIn "公共财政保障范围", "市、区（市）人民政府", "职业教育"⟩
theorem rule_7b4a8b7eb0a5_44 (e : Evidence) :
    review check_7b4a8b7eb0a5_44 e = .missing ↔ gap check_7b4a8b7eb0a5_44 e :=
  gap_iff check_7b4a8b7eb0a5_44 e
example : tests check_7b4a8b7eb0a5_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第四十六条（节选）　市、区（市）人民政府应当建立分专业类别的生均公用经费保障制度。
建立或设立事项
-/
def check_7b4a8b7eb0a5_46 : Rule := ⟨.establish, "市、区（市）人民政府", "分专业类别的生均公用经费保障制度"⟩
theorem rule_7b4a8b7eb0a5_46 (e : Evidence) :
    review check_7b4a8b7eb0a5_46 e = .missing ↔ gap check_7b4a8b7eb0a5_46 e :=
  gap_iff check_7b4a8b7eb0a5_46 e
example : tests check_7b4a8b7eb0a5_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第五条（节选）　市和区（市）人民政府、经济功能区管理机构应当将胶州湾保护和入胶州湾河流污染防治、河道治理所需经费纳入本级财政预算。
纳入或列入事项
-/
def check_d42550b1628a_5 : Rule := ⟨.includeIn "本级财政预算", "市和区（市）人民政府、经济功能区管理机构", "胶州湾保护和入胶州湾河流污染防治、河道治理所需经费"⟩
theorem rule_d42550b1628a_5 (e : Evidence) :
    review check_d42550b1628a_5 e = .missing ↔ gap check_d42550b1628a_5 e :=
  gap_iff check_d42550b1628a_5 e
example : tests check_d42550b1628a_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第二十七条（节选）　胶州湾岸线整理工程项目和入胶州湾河流治理工程项目应当制定水土保持方案，
制定文件
-/
def check_d42550b1628a_27 : Rule := ⟨.formulate, "胶州湾岸线整理工程项目和入胶州湾河流治理工程项目", "水土保持方案"⟩
theorem rule_d42550b1628a_27 (e : Evidence) :
    review check_d42550b1628a_27 e = .missing ↔ gap check_d42550b1628a_27 e :=
  gap_iff check_d42550b1628a_27 e
example : tests check_d42550b1628a_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第五十五条（节选）　自然资源和规划、生态环境、海洋与渔业、园林和林业、住房城乡建设、综合执法、海事等部门，应当建立日常巡查与专项检查相结合的工作制度。
建立或设立事项
-/
def check_d42550b1628a_55 : Rule := ⟨.establish, "自然资源和规划、生态环境、海洋与渔业、园林和林业、住房城乡建设、综合执法、海事等部门，", "日常巡查与专项检查相结合的工作制度"⟩
theorem rule_d42550b1628a_55 (e : Evidence) :
    review check_d42550b1628a_55 e = .missing ↔ gap check_d42550b1628a_55 e :=
  gap_iff check_d42550b1628a_55 e
example : tests check_d42550b1628a_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第十一条（节选）　区（市）人民政府、镇人民政府、街道办事处应当将违法建设巡查工作纳入网格化管理。
纳入或列入事项
-/
def check_c24146af72c0_11 : Rule := ⟨.includeIn "网格化管理", "区（市）人民政府、镇人民政府、街道办事处", "违法建设巡查工作"⟩
theorem rule_c24146af72c0_11 (e : Evidence) :
    review check_c24146af72c0_11 e = .missing ↔ gap check_c24146af72c0_11 e :=
  gap_iff check_c24146af72c0_11 e
example : tests check_c24146af72c0_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第十三条（节选）　查处机关应当建立日常巡查制度，
建立或设立事项
-/
def check_c24146af72c0_13 : Rule := ⟨.establish, "查处机关", "日常巡查制度"⟩
theorem rule_c24146af72c0_13 (e : Evidence) :
    review check_c24146af72c0_13 e = .missing ↔ gap check_c24146af72c0_13 e :=
  gap_iff check_c24146af72c0_13 e
example : tests check_c24146af72c0_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第四条（节选）　市、区（市）人民政府应当将饮用水水源保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_018cd44129b4_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（市）人民政府", "饮用水水源保护工作"⟩
theorem rule_018cd44129b4_4 (e : Evidence) :
    review check_018cd44129b4_4 e = .missing ↔ gap check_018cd44129b4_4 e :=
  gap_iff check_018cd44129b4_4 e
example : tests check_018cd44129b4_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第五条（节选）　市、区（市）人民政府应当建立健全饮用水水源生态保护补偿机制，
建立与健全事项
-/
def check_018cd44129b4_5 : Rule := ⟨.both, "市、区（市）人民政府", "饮用水水源生态保护补偿机制"⟩
theorem rule_018cd44129b4_5 (e : Evidence) :
    review check_018cd44129b4_5 e = .missing ↔ gap check_018cd44129b4_5 e :=
  gap_iff check_018cd44129b4_5 e
example : tests check_018cd44129b4_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
