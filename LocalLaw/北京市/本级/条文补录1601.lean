import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第三十二条（节选）　市人民政府应当将历史文化名城保护的体检评估工作纳入本市国土空间规划体检工作，
纳入或列入事项
-/
def check_dfbd274d6aa0_32 : Rule := ⟨.includeIn "本市国土空间规划体检工作", "市人民政府", "历史文化名城保护的体检评估工作"⟩
theorem rule_dfbd274d6aa0_32 (e : Evidence) :
    review check_dfbd274d6aa0_32 e = .missing ↔ gap check_dfbd274d6aa0_32 e :=
  gap_iff check_dfbd274d6aa0_32 e
example : tests check_dfbd274d6aa0_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第十一条（节选）　在京仲裁机构应当建立仲裁秘书队伍分类分级管理和职级晋升、考核评价制度，
建立或设立事项
-/
def check_fa5052356a3c_11 : Rule := ⟨.establish, "在京仲裁机构", "仲裁秘书队伍分类分级管理和职级晋升、考核评价制度"⟩
theorem rule_fa5052356a3c_11 (e : Evidence) :
    review check_fa5052356a3c_11 e = .missing ↔ gap check_fa5052356a3c_11 e :=
  gap_iff check_fa5052356a3c_11 e
example : tests check_fa5052356a3c_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第十二条（节选）　在京仲裁机构应当制定符合国情、接轨国际的仲裁规则。
制定文件
-/
def check_fa5052356a3c_12 : Rule := ⟨.formulate, "在京仲裁机构", "符合国情、接轨国际的仲裁规则"⟩
theorem rule_fa5052356a3c_12 (e : Evidence) :
    review check_fa5052356a3c_12 e = .missing ↔ gap check_fa5052356a3c_12 e :=
  gap_iff check_fa5052356a3c_12 e
example : tests check_fa5052356a3c_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第七条（节选）　市人民政府应当将国际科技创新中心建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a06ed38236a5_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府", "国际科技创新中心建设"⟩
theorem rule_a06ed38236a5_7 (e : Evidence) :
    review check_a06ed38236a5_7 e = .missing ↔ gap check_a06ed38236a5_7 e :=
  gap_iff check_a06ed38236a5_7 e
example : tests check_a06ed38236a5_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第十六条（节选）　市人民政府应当健全中关村科学城、怀柔科学城、未来科学城、创新型产业集群示范区的统筹联动和融合发展机制。
健全或完善事项
-/
def check_a06ed38236a5_16 : Rule := ⟨.improve, "市人民政府", "中关村科学城、怀柔科学城、未来科学城、创新型产业集群示范区的统筹联动和融合发展机制"⟩
theorem rule_a06ed38236a5_16 (e : Evidence) :
    review check_a06ed38236a5_16 e = .missing ↔ gap check_a06ed38236a5_16 e :=
  gap_iff check_a06ed38236a5_16 e
example : tests check_a06ed38236a5_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第三十三条（节选）　市科学技术、市场监管等部门应当建立重大科技项目与标准化工作联动机制，
建立或设立事项
-/
def check_a06ed38236a5_33 : Rule := ⟨.establish, "市科学技术、市场监管等部门", "重大科技项目与标准化工作联动机制"⟩
theorem rule_a06ed38236a5_33 (e : Evidence) :
    review check_a06ed38236a5_33 e = .missing ↔ gap check_a06ed38236a5_33 e :=
  gap_iff check_a06ed38236a5_33 e
example : tests check_a06ed38236a5_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第三十八条（节选）　市人民政府和人才工作、教育、科学技术等部门应当制定北京国际科技创新中心建设人才支撑保障措施，
制定文件
-/
def check_a06ed38236a5_38 : Rule := ⟨.formulate, "市人民政府和人才工作、教育、科学技术等部门", "北京国际科技创新中心建设人才支撑保障措施"⟩
theorem rule_a06ed38236a5_38 (e : Evidence) :
    review check_a06ed38236a5_38 e = .missing ↔ gap check_a06ed38236a5_38 e :=
  gap_iff check_a06ed38236a5_38 e
example : tests check_a06ed38236a5_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第五十二条（节选）　创新国有资本参与创业投资的管理制度，市国有资产监督管理部门应当建立完善国有创业投资资本的进入和退出机制。
建立与健全事项
-/
def check_a06ed38236a5_52 : Rule := ⟨.both, "创新国有资本参与创业投资的管理制度，市国有资产监督管理部门", "国有创业投资资本的进入和退出机制"⟩
theorem rule_a06ed38236a5_52 (e : Evidence) :
    review check_a06ed38236a5_52 e = .missing ↔ gap check_a06ed38236a5_52 e :=
  gap_iff check_a06ed38236a5_52 e
example : tests check_a06ed38236a5_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第五十五条（节选）　相关管理单位应当完善管理制度，
健全或完善事项
-/
def check_a06ed38236a5_55 : Rule := ⟨.improve, "相关管理单位", "管理制度"⟩
theorem rule_a06ed38236a5_55 (e : Evidence) :
    review check_a06ed38236a5_55 e = .missing ↔ gap check_a06ed38236a5_55 e :=
  gap_iff check_a06ed38236a5_55 e
example : tests check_a06ed38236a5_55 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第二十六条（节选）　城市副中心应当制定城市更新专项规划，
制定文件
-/
def check_a6bfe7439702_26 : Rule := ⟨.formulate, "城市副中心", "城市更新专项规划"⟩
theorem rule_a6bfe7439702_26 (e : Evidence) :
    review check_a6bfe7439702_26 e = .missing ↔ gap check_a6bfe7439702_26 e :=
  gap_iff check_a6bfe7439702_26 e
example : tests check_a6bfe7439702_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第三十二条（节选）　城市副中心应当建立健全多元化股权投资体系，
建立与健全事项
-/
def check_a6bfe7439702_32 : Rule := ⟨.both, "城市副中心", "多元化股权投资体系"⟩
theorem rule_a6bfe7439702_32 (e : Evidence) :
    review check_a6bfe7439702_32 e = .missing ↔ gap check_a6bfe7439702_32 e :=
  gap_iff check_a6bfe7439702_32 e
example : tests check_a6bfe7439702_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第三十六条（节选）　城市副中心应当建立完善绿色投资促进机制，
建立与健全事项
-/
def check_a6bfe7439702_36 : Rule := ⟨.both, "城市副中心", "绿色投资促进机制"⟩
theorem rule_a6bfe7439702_36 (e : Evidence) :
    review check_a6bfe7439702_36 e = .missing ↔ gap check_a6bfe7439702_36 e :=
  gap_iff check_a6bfe7439702_36 e
example : tests check_a6bfe7439702_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第四十四条（节选）　城市副中心应当建立健全数字基础设施和市政基础设施同步规划、同步建设机制，
建立与健全事项
-/
def check_a6bfe7439702_44 : Rule := ⟨.both, "城市副中心", "数字基础设施和市政基础设施同步规划、同步建设机制"⟩
theorem rule_a6bfe7439702_44 (e : Evidence) :
    review check_a6bfe7439702_44 e = .missing ↔ gap check_a6bfe7439702_44 e :=
  gap_iff check_a6bfe7439702_44 e
example : tests check_a6bfe7439702_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第五十六条（节选）　城市副中心应当完善多主体供给、多渠道保障、租购并举的住房制度，
健全或完善事项
-/
def check_a6bfe7439702_56 : Rule := ⟨.improve, "城市副中心", "多主体供给、多渠道保障、租购并举的住房制度"⟩
theorem rule_a6bfe7439702_56 (e : Evidence) :
    review check_a6bfe7439702_56 e = .missing ↔ gap check_a6bfe7439702_56 e :=
  gap_iff check_a6bfe7439702_56 e
example : tests check_a6bfe7439702_56 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京市专业技术人员继续教育规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77
原文节选
第七条（节选）　本市各系统、各行业主管部门负责本系统、本行业继续教育的管理工作，应当制定继续教育规划，
制定文件
-/
def check_fb856ee4d24c_7 : Rule := ⟨.formulate, "本市各系统、各行业主管部门负责本系统、本行业继续教育的管理工作，", "继续教育规划"⟩
theorem rule_fb856ee4d24c_7 (e : Evidence) :
    review check_fb856ee4d24c_7 e = .missing ↔ gap check_fb856ee4d24c_7 e :=
  gap_iff check_fb856ee4d24c_7 e
example : tests check_fb856ee4d24c_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第九条（节选）　市专利管理、市场监督管理、商务等有关部门应当建立专利保护的预防、查处、处理工作机制，
建立或设立事项
-/
def check_a8bf81800eda_9 : Rule := ⟨.establish, "市专利管理、市场监督管理、商务等有关部门", "专利保护的预防、查处、处理工作机制"⟩
theorem rule_a8bf81800eda_9 (e : Evidence) :
    review check_a8bf81800eda_9 e = .missing ↔ gap check_a8bf81800eda_9 e :=
  gap_iff check_a8bf81800eda_9 e
example : tests check_a8bf81800eda_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第十五条（节选）　市、区人民政府应当将中医药服务纳入本市公共卫生服务体系，
纳入或列入事项
-/
def check_45fd5cbb52ca_15 : Rule := ⟨.includeIn "本市公共卫生服务体系", "市、区人民政府", "中医药服务"⟩
theorem rule_45fd5cbb52ca_15 (e : Evidence) :
    review check_45fd5cbb52ca_15 e = .missing ↔ gap check_45fd5cbb52ca_15 e :=
  gap_iff check_45fd5cbb52ca_15 e
example : tests check_45fd5cbb52ca_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第十九条（节选）　市、区中医药主管部门、财政部门应当建立健全政府举办的中医医疗机构绩效考核制度，
建立与健全事项
-/
def check_45fd5cbb52ca_19 : Rule := ⟨.both, "市、区中医药主管部门、财政部门", "政府举办的中医医疗机构绩效考核制度"⟩
theorem rule_45fd5cbb52ca_19 (e : Evidence) :
    review check_45fd5cbb52ca_19 e = .missing ↔ gap check_45fd5cbb52ca_19 e :=
  gap_iff check_45fd5cbb52ca_19 e
example : tests check_45fd5cbb52ca_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第五十条（节选）　市、区人民政府及其有关部门应当制定中医药产业发展规划和扶持政策，
制定文件
-/
def check_45fd5cbb52ca_50 : Rule := ⟨.formulate, "市、区人民政府及其有关部门", "中医药产业发展规划和扶持政策"⟩
theorem rule_45fd5cbb52ca_50 (e : Evidence) :
    review check_45fd5cbb52ca_50 e = .missing ↔ gap check_45fd5cbb52ca_50 e :=
  gap_iff check_45fd5cbb52ca_50 e
example : tests check_45fd5cbb52ca_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第十条（节选）　学校应当建立健全事故预防制度，
建立与健全事项
-/
def check_d83eea7a6cd1_10 : Rule := ⟨.both, "学校", "事故预防制度"⟩
theorem rule_d83eea7a6cd1_10 (e : Evidence) :
    review check_d83eea7a6cd1_10 e = .missing ↔ gap check_d83eea7a6cd1_10 e :=
  gap_iff check_d83eea7a6cd1_10 e
example : tests check_d83eea7a6cd1_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第十四条（节选）　市、涉农区人民政府应当健全城乡一体的公共就业创业服务体系，
健全或完善事项
-/
def check_9233738b5baf_14 : Rule := ⟨.improve, "市、涉农区人民政府", "城乡一体的公共就业创业服务体系"⟩
theorem rule_9233738b5baf_14 (e : Evidence) :
    review check_9233738b5baf_14 e = .missing ↔ gap check_9233738b5baf_14 e :=
  gap_iff check_9233738b5baf_14 e
example : tests check_9233738b5baf_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第五十二条（节选）　市、涉农区人民政府应当健全乡村振兴财政投入优先保障制度，
健全或完善事项
-/
def check_9233738b5baf_52 : Rule := ⟨.improve, "市、涉农区人民政府", "乡村振兴财政投入优先保障制度"⟩
theorem rule_9233738b5baf_52 (e : Evidence) :
    review check_9233738b5baf_52 e = .missing ↔ gap check_9233738b5baf_52 e :=
  gap_iff check_9233738b5baf_52 e
example : tests check_9233738b5baf_52 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第十条（节选）　市、区人民政府应当建立和完善人口与计划生育综合信息系统，
建立与健全事项
-/
def check_5640cfd8d364_10 : Rule := ⟨.both, "市、区人民政府", "人口与计划生育综合信息系统"⟩
theorem rule_5640cfd8d364_10 (e : Evidence) :
    review check_5640cfd8d364_10 e = .missing ↔ gap check_5640cfd8d364_10 e :=
  gap_iff check_5640cfd8d364_10 e
example : tests check_5640cfd8d364_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第四十四条（节选）　市人民代表大会进行选举，应当制定选举办法。
制定文件
-/
def check_0c0e9e376f6f_44 : Rule := ⟨.formulate, "市人民代表大会进行选举，", "选举办法"⟩
theorem rule_0c0e9e376f6f_44 (e : Evidence) :
    review check_0c0e9e376f6f_44 e = .missing ↔ gap check_0c0e9e376f6f_44 e :=
  gap_iff check_0c0e9e376f6f_44 e
example : tests check_0c0e9e376f6f_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第七十八条（节选）　商事仲裁机构应当建立信息公开机制，
建立或设立事项
-/
def check_00d0640f5c72_78 : Rule := ⟨.establish, "商事仲裁机构", "信息公开机制"⟩
theorem rule_00d0640f5c72_78 (e : Evidence) :
    review check_00d0640f5c72_78 e = .missing ↔ gap check_00d0640f5c72_78 e :=
  gap_iff check_00d0640f5c72_78 e
example : tests check_00d0640f5c72_78 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第十一条（节选）　从事住房租赁经营的企业、房地产经纪机构、互联网信息平台应当建立投诉处理机制，
建立或设立事项
-/
def check_22d355d9b812_11 : Rule := ⟨.establish, "从事住房租赁经营的企业、房地产经纪机构、互联网信息平台", "投诉处理机制"⟩
theorem rule_22d355d9b812_11 (e : Evidence) :
    review check_22d355d9b812_11 e = .missing ↔ gap check_22d355d9b812_11 e :=
  gap_iff check_22d355d9b812_11 e
example : tests check_22d355d9b812_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第五条（节选）　市、区人民政府应当将促进中小企业发展纳入国民经济和社会发展规划及计划，
纳入或列入事项
-/
def check_6c2c6488da41_5 : Rule := ⟨.includeIn "国民经济和社会发展规划及计划", "市、区人民政府", "促进中小企业发展"⟩
theorem rule_6c2c6488da41_5 (e : Evidence) :
    review check_6c2c6488da41_5 e = .missing ↔ gap check_6c2c6488da41_5 e :=
  gap_iff check_6c2c6488da41_5 e
example : tests check_6c2c6488da41_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第十五条（节选）　政府设立的研发机构、高等院校应当建立符合本单位特点的科技成果转化管理制度，
建立或设立事项
-/
def check_832c2986d018_15 : Rule := ⟨.establish, "政府设立的研发机构、高等院校", "符合本单位特点的科技成果转化管理制度"⟩
theorem rule_832c2986d018_15 (e : Evidence) :
    review check_832c2986d018_15 e = .missing ↔ gap check_832c2986d018_15 e :=
  gap_iff check_832c2986d018_15 e
example : tests check_832c2986d018_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第十八条（节选）　政府设立的研发机构、高等院校应当建立符合本单位科技成果转化工作特点的职称分类评审、岗位管理和考核评价制度，
建立或设立事项
-/
def check_832c2986d018_18 : Rule := ⟨.establish, "政府设立的研发机构、高等院校", "符合本单位科技成果转化工作特点的职称分类评审、岗位管理和考核评价制度"⟩
theorem rule_832c2986d018_18 (e : Evidence) :
    review check_832c2986d018_18 e = .missing ↔ gap check_832c2986d018_18 e :=
  gap_iff check_832c2986d018_18 e
example : tests check_832c2986d018_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第二十条（节选）　互联网以及其他公共信息网络运营商、服务商应当建立信息发布审查、网络信息安全保密投诉和举报制度；
建立或设立事项
-/
def check_b82d056c48b1_20 : Rule := ⟨.establish, "互联网以及其他公共信息网络运营商、服务商", "信息发布审查、网络信息安全保密投诉和举报制度"⟩
theorem rule_b82d056c48b1_20 (e : Evidence) :
    review check_b82d056c48b1_20 e = .missing ↔ gap check_b82d056c48b1_20 e :=
  gap_iff check_b82d056c48b1_20 e
example : tests check_b82d056c48b1_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第二十四条（节选）　机关、单位应当建立涉密人员管理档案，
建立或设立事项
-/
def check_b82d056c48b1_24 : Rule := ⟨.establish, "机关、单位", "涉密人员管理档案"⟩
theorem rule_b82d056c48b1_24 (e : Evidence) :
    review check_b82d056c48b1_24 e = .missing ↔ gap check_b82d056c48b1_24 e :=
  gap_iff check_b82d056c48b1_24 e
example : tests check_b82d056c48b1_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第四条（节选）　市、区人民政府是本行政区域公共文化服务保障的责任主体，应当将公共文化服务纳入本级国民经济和社会发展规划、年度计划，
纳入或列入事项
-/
def check_70b7445c1a91_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划、年度计划", "市、区人民政府是本行政区域公共文化服务保障的责任主体，", "公共文化服务"⟩
theorem rule_70b7445c1a91_4 (e : Evidence) :
    review check_70b7445c1a91_4 e = .missing ↔ gap check_70b7445c1a91_4 e :=
  gap_iff check_70b7445c1a91_4 e
example : tests check_70b7445c1a91_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第五十六条（节选）　各级人民政府应当将公共文化服务经费纳入本级预算，
纳入或列入事项
-/
def check_70b7445c1a91_56 : Rule := ⟨.includeIn "本级预算", "各级人民政府", "公共文化服务经费"⟩
theorem rule_70b7445c1a91_56 (e : Evidence) :
    review check_70b7445c1a91_56 e = .missing ↔ gap check_70b7445c1a91_56 e :=
  gap_iff check_70b7445c1a91_56 e
example : tests check_70b7445c1a91_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第四十七条（节选）　收费公路经营管理者应当建立、健全公路保护的巡查制度，
建立与健全事项
-/
def check_45c91a7b44e6_47 : Rule := ⟨.both, "收费公路经营管理者", "公路保护的巡查制度"⟩
theorem rule_45c91a7b44e6_47 (e : Evidence) :
    review check_45c91a7b44e6_47 e = .missing ↔ gap check_45c91a7b44e6_47 e :=
  gap_iff check_45c91a7b44e6_47 e
example : tests check_45c91a7b44e6_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第七条（节选）　市、区人民政府应当将养老服务纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_a5d1e412c3da_7 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、区人民政府", "养老服务"⟩
theorem rule_a5d1e412c3da_7 (e : Evidence) :
    review check_a5d1e412c3da_7 e = .missing ↔ gap check_a5d1e412c3da_7 e :=
  gap_iff check_a5d1e412c3da_7 e
example : tests check_a5d1e412c3da_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第二十条（节选）　市、区人民政府应当将社区养老服务设施建设纳入城市更新范围，
纳入或列入事项
-/
def check_a5d1e412c3da_20 : Rule := ⟨.includeIn "城市更新范围", "市、区人民政府", "社区养老服务设施建设"⟩
theorem rule_a5d1e412c3da_20 (e : Evidence) :
    review check_a5d1e412c3da_20 e = .missing ↔ gap check_a5d1e412c3da_20 e :=
  gap_iff check_a5d1e412c3da_20 e
example : tests check_a5d1e412c3da_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第二十一条（节选）　市民政、住房城乡建设、规划和自然资源、消防监管等部门应当制定存量设施改建养老服务设施相关操作办法。
制定文件
-/
def check_a5d1e412c3da_21 : Rule := ⟨.formulate, "市民政、住房城乡建设、规划和自然资源、消防监管等部门", "存量设施改建养老服务设施相关操作办法"⟩
theorem rule_a5d1e412c3da_21 (e : Evidence) :
    review check_a5d1e412c3da_21 e = .missing ↔ gap check_a5d1e412c3da_21 e :=
  gap_iff check_a5d1e412c3da_21 e
example : tests check_a5d1e412c3da_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第四十三条（节选）　卫生健康、民政等部门应当将符合条件的养老机构内设医疗机构和提供康复、护理、安宁疗护服务的医疗卫生机构纳入医疗联合体管理，
纳入或列入事项
-/
def check_a5d1e412c3da_43 : Rule := ⟨.includeIn "医疗联合体管理", "卫生健康、民政等部门", "符合条件的养老机构内设医疗机构和提供康复、护理、安宁疗护服务的医疗卫生机构"⟩
theorem rule_a5d1e412c3da_43 (e : Evidence) :
    review check_a5d1e412c3da_43 e = .missing ↔ gap check_a5d1e412c3da_43 e :=
  gap_iff check_a5d1e412c3da_43 e
example : tests check_a5d1e412c3da_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第四十七条（节选）　市卫生健康、医疗保障等部门应当完善基层用药制度，
健全或完善事项
-/
def check_a5d1e412c3da_47 : Rule := ⟨.improve, "市卫生健康、医疗保障等部门", "基层用药制度"⟩
theorem rule_a5d1e412c3da_47 (e : Evidence) :
    review check_a5d1e412c3da_47 e = .missing ↔ gap check_a5d1e412c3da_47 e :=
  gap_iff check_a5d1e412c3da_47 e
example : tests check_a5d1e412c3da_47 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第十条（节选）　市、区卫生健康部门与公安机关，医院与属地公安派出所应当建立联席会议制度，
建立或设立事项
-/
def check_407049c81aa3_10 : Rule := ⟨.establish, "市、区卫生健康部门与公安机关，医院与属地公安派出所", "联席会议制度"⟩
theorem rule_407049c81aa3_10 (e : Evidence) :
    review check_407049c81aa3_10 e = .missing ↔ gap check_407049c81aa3_10 e :=
  gap_iff check_407049c81aa3_10 e
example : tests check_407049c81aa3_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第十三条（节选）　对未设立警务室的医院，属地公安派出所和医院治安保卫部门应当建立日常工作机制，
建立或设立事项
-/
def check_407049c81aa3_13 : Rule := ⟨.establish, "对未设立警务室的医院，属地公安派出所和医院治安保卫部门", "日常工作机制"⟩
theorem rule_407049c81aa3_13 (e : Evidence) :
    review check_407049c81aa3_13 e = .missing ↔ gap check_407049c81aa3_13 e :=
  gap_iff check_407049c81aa3_13 e
example : tests check_407049c81aa3_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第二十五条（节选）　工业企业自行利用、处置本企业同一厂区内产生的危险废物的，应当建立内部转运管理制度，
建立或设立事项
-/
def check_e7a45bffd17e_25 : Rule := ⟨.establish, "工业企业自行利用、处置本企业同一厂区内产生的危险废物的，", "内部转运管理制度"⟩
theorem rule_e7a45bffd17e_25 (e : Evidence) :
    review check_e7a45bffd17e_25 e = .missing ↔ gap check_e7a45bffd17e_25 e :=
  gap_iff check_e7a45bffd17e_25 e
example : tests check_e7a45bffd17e_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第十一条（节选）　发展改革、城市管理等部门应当将可再生能源开发利用规划相关内容纳入能源发展、供热建设发展等规划。
纳入或列入事项
-/
def check_b70f2588d1a3_11 : Rule := ⟨.includeIn "能源发展、供热建设发展等规划", "发展改革、城市管理等部门", "可再生能源开发利用规划相关内容"⟩
theorem rule_b70f2588d1a3_11 (e : Evidence) :
    review check_b70f2588d1a3_11 e = .missing ↔ gap check_b70f2588d1a3_11 e :=
  gap_iff check_b70f2588d1a3_11 e
example : tests check_b70f2588d1a3_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第二十九条（节选）　市城市管理、发展改革等部门应当完善绿色电力交易服务管理机制，
健全或完善事项
-/
def check_b70f2588d1a3_29 : Rule := ⟨.improve, "市城市管理、发展改革等部门", "绿色电力交易服务管理机制"⟩
theorem rule_b70f2588d1a3_29 (e : Evidence) :
    review check_b70f2588d1a3_29 e = .missing ↔ gap check_b70f2588d1a3_29 e :=
  gap_iff check_b70f2588d1a3_29 e
example : tests check_b70f2588d1a3_29 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第二十条（节选）　地方金融组织应当建立健全投诉处理机制和争议处理机制，
建立与健全事项
-/
def check_29dd9e4fd8af_20 : Rule := ⟨.both, "地方金融组织", "投诉处理机制和争议处理机制"⟩
theorem rule_29dd9e4fd8af_20 (e : Evidence) :
    review check_29dd9e4fd8af_20 e = .missing ↔ gap check_29dd9e4fd8af_20 e :=
  gap_iff check_29dd9e4fd8af_20 e
example : tests check_29dd9e4fd8af_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第十三条（节选）　本市应当完善规划公众参与机制，
健全或完善事项
-/
def check_6265f046b122_13 : Rule := ⟨.improve, "本市", "规划公众参与机制"⟩
theorem rule_6265f046b122_13 (e : Evidence) :
    review check_6265f046b122_13 e = .missing ↔ gap check_6265f046b122_13 e :=
  gap_iff check_6265f046b122_13 e
example : tests check_6265f046b122_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第四十九条（节选）　本市应当建立常态化的城乡规划体检评估机制，
建立或设立事项
-/
def check_6265f046b122_49 : Rule := ⟨.establish, "本市", "常态化的城乡规划体检评估机制"⟩
theorem rule_6265f046b122_49 (e : Evidence) :
    review check_6265f046b122_49 e = .missing ↔ gap check_6265f046b122_49 e :=
  gap_iff check_6265f046b122_49 e
example : tests check_6265f046b122_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第五十七条（节选）　规划自然资源主管部门应当建立健全建设项目实施规划情况全过程的服务和监督机制，
建立与健全事项
-/
def check_6265f046b122_57 : Rule := ⟨.both, "规划自然资源主管部门", "建设项目实施规划情况全过程的服务和监督机制"⟩
theorem rule_6265f046b122_57 (e : Evidence) :
    review check_6265f046b122_57 e = .missing ↔ gap check_6265f046b122_57 e :=
  gap_iff check_6265f046b122_57 e
example : tests check_6265f046b122_57 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第三十四条（节选）　区人民政府应当建立产业园区分级分类认定标准，
建立或设立事项
-/
def check_491eeed24ef3_34 : Rule := ⟨.establish, "区人民政府", "产业园区分级分类认定标准"⟩
theorem rule_491eeed24ef3_34 (e : Evidence) :
    review check_491eeed24ef3_34 e = .missing ↔ gap check_491eeed24ef3_34 e :=
  gap_iff check_491eeed24ef3_34 e
example : tests check_491eeed24ef3_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第三十三条（节选）　市、区发展改革、商务、投资促进服务等部门和机构应当建立健全重点外商投资项目服务机制，
建立与健全事项
-/
def check_2139762f0f55_33 : Rule := ⟨.both, "市、区发展改革、商务、投资促进服务等部门和机构", "重点外商投资项目服务机制"⟩
theorem rule_2139762f0f55_33 (e : Evidence) :
    review check_2139762f0f55_33 e = .missing ↔ gap check_2139762f0f55_33 e :=
  gap_iff check_2139762f0f55_33 e
example : tests check_2139762f0f55_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第六条（节选）　防治大气污染应当建立健全政府主导、区域联动、单位施治、全民参与、社会监督的工作机制。
建立与健全事项
-/
def check_070b03337fb1_6 : Rule := ⟨.both, "防治大气污染", "政府主导、区域联动、单位施治、全民参与、社会监督的工作机制"⟩
theorem rule_070b03337fb1_6 (e : Evidence) :
    review check_070b03337fb1_6 e = .missing ↔ gap check_070b03337fb1_6 e :=
  gap_iff check_070b03337fb1_6 e
example : tests check_070b03337fb1_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第九条（节选）　市、区人民政府应当将大气环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_070b03337fb1_9 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "大气环境保护工作"⟩
theorem rule_070b03337fb1_9 (e : Evidence) :
    review check_070b03337fb1_9 e = .missing ↔ gap check_070b03337fb1_9 e :=
  gap_iff check_070b03337fb1_9 e
example : tests check_070b03337fb1_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第二十八条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当建立大气环境保护责任制度，
建立或设立事项
-/
def check_070b03337fb1_28 : Rule := ⟨.establish, "向大气排放污染物的企业事业单位和其他生产经营者，", "大气环境保护责任制度"⟩
theorem rule_070b03337fb1_28 (e : Evidence) :
    review check_070b03337fb1_28 e = .missing ↔ gap check_070b03337fb1_28 e :=
  gap_iff check_070b03337fb1_28 e
example : tests check_070b03337fb1_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第五十一条（节选）　负有安全生产监督管理职责的部门应当建立健全安全生产信息沟通制度，
建立与健全事项
-/
def check_714a6aeecc12_51 : Rule := ⟨.both, "负有安全生产监督管理职责的部门", "安全生产信息沟通制度"⟩
theorem rule_714a6aeecc12_51 (e : Evidence) :
    review check_714a6aeecc12_51 e = .missing ↔ gap check_714a6aeecc12_51 e :=
  gap_iff check_714a6aeecc12_51 e
example : tests check_714a6aeecc12_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第四十四条（节选）　学校应当将精神健康教育纳入教学计划，
纳入或列入事项
-/
def check_92bcc0147d61_44 : Rule := ⟨.includeIn "教学计划", "学校", "精神健康教育"⟩
theorem rule_92bcc0147d61_44 (e : Evidence) :
    review check_92bcc0147d61_44 e = .missing ↔ gap check_92bcc0147d61_44 e :=
  gap_iff check_92bcc0147d61_44 e
example : tests check_92bcc0147d61_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第四十六条（节选）　市和区、县人民政府应当将义务教育全面纳入财政保障范围，
纳入或列入事项
-/
def check_92bcc0147d61_46 : Rule := ⟨.includeIn "财政保障范围", "市和区、县人民政府", "义务教育全面"⟩
theorem rule_92bcc0147d61_46 (e : Evidence) :
    review check_92bcc0147d61_46 e = .missing ↔ gap check_92bcc0147d61_46 e :=
  gap_iff check_92bcc0147d61_46 e
example : tests check_92bcc0147d61_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第六条（节选）　市和郊区区县应当设立农业、林业、畜牧业、渔业、水利、农机、经营管理等农业技术推广机构。
建立或设立事项
-/
def check_d0c79d6bb059_6 : Rule := ⟨.establish, "市和郊区区县", "农业、林业、畜牧业、渔业、水利、农机、经营管理等农业技术推广机构"⟩
theorem rule_d0c79d6bb059_6 (e : Evidence) :
    review check_d0c79d6bb059_6 e = .missing ↔ gap check_d0c79d6bb059_6 e :=
  gap_iff check_d0c79d6bb059_6 e
example : tests check_d0c79d6bb059_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第十七条（节选）　农民专业合作社应当建立财会人员的岗位责任制，
建立或设立事项
-/
def check_964a54902e2e_17 : Rule := ⟨.establish, "农民专业合作社", "财会人员的岗位责任制"⟩
theorem rule_964a54902e2e_17 (e : Evidence) :
    review check_964a54902e2e_17 e = .missing ↔ gap check_964a54902e2e_17 e :=
  gap_iff check_964a54902e2e_17 e
example : tests check_964a54902e2e_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第三十六条（节选）　本市应当完善农产品市场流通体系，
健全或完善事项
-/
def check_964a54902e2e_36 : Rule := ⟨.improve, "本市", "农产品市场流通体系"⟩
theorem rule_964a54902e2e_36 (e : Evidence) :
    review check_964a54902e2e_36 e = .missing ↔ gap check_964a54902e2e_36 e :=
  gap_iff check_964a54902e2e_36 e
example : tests check_964a54902e2e_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
原文节选
第七条（节选）　本市教育行政部门、劳动和社会保障行政部门以及有关的主管部门，应当将用语用字规范化列入对学校及其他教育机构进行检查和评估的内容。
纳入或列入事项
-/
def check_99d9be40e227_7 : Rule := ⟨.includeIn "对学校及其他教育机构进行检查和评估的内容", "本市教育行政部门、劳动和社会保障行政部门以及有关的主管部门，", "用语用字规范化"⟩
theorem rule_99d9be40e227_7 (e : Evidence) :
    review check_99d9be40e227_7 e = .missing ↔ gap check_99d9be40e227_7 e :=
  gap_iff check_99d9be40e227_7 e
example : tests check_99d9be40e227_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
原文节选
第十条（节选）　本市新闻出版行政部门应当将国家通用语言文字的使用纳入出版物编校质量考评和年度检查的内容，
纳入或列入事项
-/
def check_99d9be40e227_10 : Rule := ⟨.includeIn "出版物编校质量考评和年度检查的内容", "本市新闻出版行政部门", "国家通用语言文字的使用"⟩
theorem rule_99d9be40e227_10 (e : Evidence) :
    review check_99d9be40e227_10 e = .missing ↔ gap check_99d9be40e227_10 e :=
  gap_iff check_99d9be40e227_10 e
example : tests check_99d9be40e227_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169
原文节选
第十三条（节选）　学校开展国防教育应当建立安全制度，
建立或设立事项
-/
def check_18b6bf551313_13 : Rule := ⟨.establish, "学校开展国防教育", "安全制度"⟩
theorem rule_18b6bf551313_13 (e : Evidence) :
    review check_18b6bf551313_13 e = .missing ↔ gap check_18b6bf551313_13 e :=
  gap_iff check_18b6bf551313_13 e
example : tests check_18b6bf551313_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第九条（节选）　不可移动文物的管理人、使用人，应当制定文物的保养、修缮计划以及自然灾害和突发事件的预防、处置方案。
制定文件
-/
def check_d7fd767c9e16_9 : Rule := ⟨.formulate, "不可移动文物的管理人、使用人，", "文物的保养、修缮计划以及自然灾害和突发事件的预防、处置方案"⟩
theorem rule_d7fd767c9e16_9 (e : Evidence) :
    review check_d7fd767c9e16_9 e = .missing ↔ gap check_d7fd767c9e16_9 e :=
  gap_iff check_d7fd767c9e16_9 e
example : tests check_d7fd767c9e16_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第二十二条（节选）　博物馆、图书馆和其他文物收藏单位应当建立馆藏文物核查制度，
建立或设立事项
-/
def check_d7fd767c9e16_22 : Rule := ⟨.establish, "博物馆、图书馆和其他文物收藏单位", "馆藏文物核查制度"⟩
theorem rule_d7fd767c9e16_22 (e : Evidence) :
    review check_d7fd767c9e16_22 e = .missing ↔ gap check_d7fd767c9e16_22 e :=
  gap_iff check_d7fd767c9e16_22 e
example : tests check_d7fd767c9e16_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第十八条（节选）　综合档案馆、专门档案馆和单位档案机构应当建立健全档案管理制度，
建立与健全事项
-/
def check_0a6927abf77a_18 : Rule := ⟨.both, "综合档案馆、专门档案馆和单位档案机构", "档案管理制度"⟩
theorem rule_0a6927abf77a_18 (e : Evidence) :
    review check_0a6927abf77a_18 e = .missing ↔ gap check_0a6927abf77a_18 e :=
  gap_iff check_0a6927abf77a_18 e
example : tests check_0a6927abf77a_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第三十一条（节选）　市综合档案馆应当建立全市性的档案资料目录中心，
建立或设立事项
-/
def check_0a6927abf77a_31 : Rule := ⟨.establish, "市综合档案馆", "全市性的档案资料目录中心"⟩
theorem rule_0a6927abf77a_31 (e : Evidence) :
    review check_0a6927abf77a_31 e = .missing ↔ gap check_0a6927abf77a_31 e :=
  gap_iff check_0a6927abf77a_31 e
example : tests check_0a6927abf77a_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第二十五条（节选）　对义务教育年龄段内不能到学校就读的重度和多重残疾儿童、少年，教育部门应当建立统一的学籍管理制度，
建立或设立事项
-/
def check_d4c0b22ca88a_25 : Rule := ⟨.establish, "对义务教育年龄段内不能到学校就读的重度和多重残疾儿童、少年，教育部门", "统一的学籍管理制度"⟩
theorem rule_d4c0b22ca88a_25 (e : Evidence) :
    review check_d4c0b22ca88a_25 e = .missing ↔ gap check_d4c0b22ca88a_25 e :=
  gap_iff check_d4c0b22ca88a_25 e
example : tests check_d4c0b22ca88a_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第七条（节选）　市和区、县人民政府应当设立民办教育发展专项资金。
建立或设立事项
-/
def check_637859406bb9_7 : Rule := ⟨.establish, "市和区、县人民政府", "民办教育发展专项资金"⟩
theorem rule_637859406bb9_7 (e : Evidence) :
    review check_637859406bb9_7 e = .missing ↔ gap check_637859406bb9_7 e :=
  gap_iff check_637859406bb9_7 e
example : tests check_637859406bb9_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第十八条（节选）　民办学校应当建立健全内部管理、教职工民主参与、争议调解等制度。
建立与健全事项
-/
def check_637859406bb9_18 : Rule := ⟨.both, "民办学校", "内部管理、教职工民主参与、争议调解等制度"⟩
theorem rule_637859406bb9_18 (e : Evidence) :
    review check_637859406bb9_18 e = .missing ↔ gap check_637859406bb9_18 e :=
  gap_iff check_637859406bb9_18 e
example : tests check_637859406bb9_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第二十六条（节选）　教育、劳动和社会保障、人事等行政部门应当将民办学校教师和其他专业技术人员的专业技术职务评审工作纳入其组织的专业技术职务评审范围。
纳入或列入事项
-/
def check_637859406bb9_26 : Rule := ⟨.includeIn "其组织的专业技术职务评审范围", "教育、劳动和社会保障、人事等行政部门", "民办学校教师和其他专业技术人员的专业技术职务评审工作"⟩
theorem rule_637859406bb9_26 (e : Evidence) :
    review check_637859406bb9_26 e = .missing ↔ gap check_637859406bb9_26 e :=
  gap_iff check_637859406bb9_26 e
example : tests check_637859406bb9_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第二十七条（节选）　教育、劳动和社会保障等行政部门应当将民办学校的教师培训纳入教师培训规划。
纳入或列入事项
-/
def check_637859406bb9_27 : Rule := ⟨.includeIn "教师培训规划", "教育、劳动和社会保障等行政部门", "民办学校的教师培训"⟩
theorem rule_637859406bb9_27 (e : Evidence) :
    review check_637859406bb9_27 e = .missing ↔ gap check_637859406bb9_27 e :=
  gap_iff check_637859406bb9_27 e
example : tests check_637859406bb9_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第十六条（节选）　对机电设备及其防护装置、安全检测仪器必须建立维修、检测制度，
建立或设立事项
-/
def check_290ebfbcc630_16 : Rule := ⟨.establish, "对机电设备及其防护装置、安全检测仪器", "维修、检测制度"⟩
theorem rule_290ebfbcc630_16 (e : Evidence) :
    review check_290ebfbcc630_16 e = .missing ↔ gap check_290ebfbcc630_16 e :=
  gap_iff check_290ebfbcc630_16 e
example : tests check_290ebfbcc630_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第二十三条（节选）　市和区、县人民政府应当建立公共安全形势分析会议制度，
建立或设立事项
-/
def check_c747a087ce4a_23 : Rule := ⟨.establish, "市和区、县人民政府", "公共安全形势分析会议制度"⟩
theorem rule_c747a087ce4a_23 (e : Evidence) :
    review check_c747a087ce4a_23 e = .missing ↔ gap check_c747a087ce4a_23 e :=
  gap_iff check_c747a087ce4a_23 e
example : tests check_c747a087ce4a_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第五十九条（节选）　市和区、县人民政府应当制定居民住房和基本配套设施修建计划，
制定文件
-/
def check_c747a087ce4a_59 : Rule := ⟨.formulate, "市和区、县人民政府", "居民住房和基本配套设施修建计划"⟩
theorem rule_c747a087ce4a_59 (e : Evidence) :
    review check_c747a087ce4a_59 e = .missing ↔ gap check_c747a087ce4a_59 e :=
  gap_iff check_c747a087ce4a_59 e
example : tests check_c747a087ce4a_59 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第八条（节选）　学校应当将道路交通安全教育纳入法制教育的内容，
纳入或列入事项
-/
def check_b63be49b9f98_8 : Rule := ⟨.includeIn "法制教育的内容", "学校", "道路交通安全教育"⟩
theorem rule_b63be49b9f98_8 (e : Evidence) :
    review check_b63be49b9f98_8 e = .missing ↔ gap check_b63be49b9f98_8 e :=
  gap_iff check_b63be49b9f98_8 e
example : tests check_b63be49b9f98_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第三十一条（节选）　永定河、潮白河、北运河和大中型水库应当设立防汛机构，
建立或设立事项
-/
def check_48a8b1488034_31 : Rule := ⟨.establish, "永定河、潮白河、北运河和大中型水库", "防汛机构"⟩
theorem rule_48a8b1488034_31 (e : Evidence) :
    review check_48a8b1488034_31 e = .missing ↔ gap check_48a8b1488034_31 e :=
  gap_iff check_48a8b1488034_31 e
example : tests check_48a8b1488034_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第十九条（节选）　市和区、县人民政府应当完善地震应急决策、指挥、预警、处置、响应、善后等各项工作机制。
健全或完善事项
-/
def check_a031177a6e8e_19 : Rule := ⟨.improve, "市和区、县人民政府", "地震应急决策、指挥、预警、处置、响应、善后等各项工作机制"⟩
theorem rule_a031177a6e8e_19 (e : Evidence) :
    review check_a031177a6e8e_19 e = .missing ↔ gap check_a031177a6e8e_19 e :=
  gap_iff check_a031177a6e8e_19 e
example : tests check_a031177a6e8e_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第二十六条（节选）　区、县人民政府应当建立地震灾情信息速报网络和灾情速报平台。
建立或设立事项
-/
def check_a031177a6e8e_26 : Rule := ⟨.establish, "区、县人民政府", "地震灾情信息速报网络和灾情速报平台"⟩
theorem rule_a031177a6e8e_26 (e : Evidence) :
    review check_a031177a6e8e_26 e = .missing ↔ gap check_a031177a6e8e_26 e :=
  gap_iff check_a031177a6e8e_26 e
example : tests check_a031177a6e8e_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第六条（节选）　市场监督管理部门和城管执法部门应当建立健全小规模食品生产经营活动的监督检查制度，
建立与健全事项
-/
def check_02061cc0a627_6 : Rule := ⟨.both, "市场监督管理部门和城管执法部门", "小规模食品生产经营活动的监督检查制度"⟩
theorem rule_02061cc0a627_6 (e : Evidence) :
    review check_02061cc0a627_6 e = .missing ↔ gap check_02061cc0a627_6 e :=
  gap_iff check_02061cc0a627_6 e
example : tests check_02061cc0a627_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第四十三条（节选）　城市管理部门应当建立户外广告设施、固定式牌匾标识设置的安全隐患排查治理制度，
建立或设立事项
-/
def check_a7be32fafc73_43 : Rule := ⟨.establish, "城市管理部门", "户外广告设施、固定式牌匾标识设置的安全隐患排查治理制度"⟩
theorem rule_a7be32fafc73_43 (e : Evidence) :
    review check_a7be32fafc73_43 e = .missing ↔ gap check_a7be32fafc73_43 e :=
  gap_iff check_a7be32fafc73_43 e
example : tests check_a7be32fafc73_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第四十四条（节选）　街道办事处、乡镇人民政府应当建立安全隐患排查工作制度，
建立或设立事项
-/
def check_a7be32fafc73_44 : Rule := ⟨.establish, "街道办事处、乡镇人民政府", "安全隐患排查工作制度"⟩
theorem rule_a7be32fafc73_44 (e : Evidence) :
    review check_a7be32fafc73_44 e = .missing ↔ gap check_a7be32fafc73_44 e :=
  gap_iff check_a7be32fafc73_44 e
example : tests check_a7be32fafc73_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第四十六条（节选）　城市管理部门、街道办事处、乡镇人民政府应当建立户外广告设施、牌匾标识和标语宣传品设置巡查制度，
建立或设立事项
-/
def check_a7be32fafc73_46 : Rule := ⟨.establish, "城市管理部门、街道办事处、乡镇人民政府", "户外广告设施、牌匾标识和标语宣传品设置巡查制度"⟩
theorem rule_a7be32fafc73_46 (e : Evidence) :
    review check_a7be32fafc73_46 e = .missing ↔ gap check_a7be32fafc73_46 e :=
  gap_iff check_a7be32fafc73_46 e
example : tests check_a7be32fafc73_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第十七条（节选）　自行管理的单位、受托管理的单位应当建立健全房屋建筑使用安全管理制度，
建立与健全事项
-/
def check_0358d2cfdd3e_17 : Rule := ⟨.both, "自行管理的单位、受托管理的单位", "房屋建筑使用安全管理制度"⟩
theorem rule_0358d2cfdd3e_17 (e : Evidence) :
    review check_0358d2cfdd3e_17 e = .missing ↔ gap check_0358d2cfdd3e_17 e :=
  gap_iff check_0358d2cfdd3e_17 e
example : tests check_0358d2cfdd3e_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第十九条（节选）　承担公共服务职能的企事业单位应当建立完善公共服务保障和应急处置等工作机制，
建立与健全事项
-/
def check_d0b8878945dc_19 : Rule := ⟨.both, "承担公共服务职能的企事业单位", "公共服务保障和应急处置等工作机制"⟩
theorem rule_d0b8878945dc_19 (e : Evidence) :
    review check_d0b8878945dc_19 e = .missing ↔ gap check_d0b8878945dc_19 e :=
  gap_iff check_d0b8878945dc_19 e
example : tests check_d0b8878945dc_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第三十四条（节选）　市政务服务部门、市民热线服务工作机构、承办单位应当建立接诉即办工作公开制度，
建立或设立事项
-/
def check_d0b8878945dc_34 : Rule := ⟨.establish, "市政务服务部门、市民热线服务工作机构、承办单位", "接诉即办工作公开制度"⟩
theorem rule_d0b8878945dc_34 (e : Evidence) :
    review check_d0b8878945dc_34 e = .missing ↔ gap check_d0b8878945dc_34 e :=
  gap_iff check_d0b8878945dc_34 e
example : tests check_d0b8878945dc_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第四十六条（节选）　市、区人民政府及其有关部门应当建立健全数据安全工作协调机制，
建立与健全事项
-/
def check_38d40b066a52_46 : Rule := ⟨.both, "市、区人民政府及其有关部门", "数据安全工作协调机制"⟩
theorem rule_38d40b066a52_46 (e : Evidence) :
    review check_38d40b066a52_46 e = .missing ↔ gap check_38d40b066a52_46 e :=
  gap_iff check_38d40b066a52_46 e
example : tests check_38d40b066a52_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第三十六条（节选）　首都精神文明建设委员会和各区精神文明建设委员会办事机构，市、区人民政府及其有关部门应当完善文明行为促进的相关工作制度和机制，
健全或完善事项
-/
def check_f169fc7964b5_36 : Rule := ⟨.improve, "首都精神文明建设委员会和各区精神文明建设委员会办事机构，市、区人民政府及其有关部门", "文明行为促进的相关工作制度和机制"⟩
theorem rule_f169fc7964b5_36 (e : Evidence) :
    review check_f169fc7964b5_36 e = .missing ↔ gap check_f169fc7964b5_36 e :=
  gap_iff check_f169fc7964b5_36 e
example : tests check_f169fc7964b5_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第五条（节选）　市、区人民政府应当将旅游业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4c578a87a59e_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "旅游业"⟩
theorem rule_4c578a87a59e_5 (e : Evidence) :
    review check_4c578a87a59e_5 e = .missing ↔ gap check_4c578a87a59e_5 e :=
  gap_iff check_4c578a87a59e_5 e
example : tests check_4c578a87a59e_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第三十四条（节选）　对具有危险性的区域和项目，应当设立明显的安全警示标识，
建立或设立事项
-/
def check_4c578a87a59e_34 : Rule := ⟨.establish, "对具有危险性的区域和项目，", "明显的安全警示标识"⟩
theorem rule_4c578a87a59e_34 (e : Evidence) :
    review check_4c578a87a59e_34 e = .missing ↔ gap check_4c578a87a59e_34 e :=
  gap_iff check_4c578a87a59e_34 e
example : tests check_4c578a87a59e_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第三十五条（节选）　景区应当制定旅游者流量控制方案，
制定文件
-/
def check_4c578a87a59e_35 : Rule := ⟨.formulate, "景区", "旅游者流量控制方案"⟩
theorem rule_4c578a87a59e_35 (e : Evidence) :
    review check_4c578a87a59e_35 e = .missing ↔ gap check_4c578a87a59e_35 e :=
  gap_iff check_4c578a87a59e_35 e
example : tests check_4c578a87a59e_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第五条（节选）　规划自然资源、住房和城乡建设、城市管理、交通、市场监督管理、文化和旅游、通信、经济和信息化、教育、体育、卫生健康、民政、农业农村、园林绿化等部门应当将无障碍环境建设内容纳入相关专项规划，
纳入或列入事项
-/
def check_79c697495497_5 : Rule := ⟨.includeIn "相关专项规划", "规划自然资源、住房和城乡建设、城市管理、交通、市场监督管理、文化和旅游、通信、经济和信息化、教育、体育、卫生健康、民政、农业农村、园林绿化等部门", "无障碍环境建设内容"⟩
theorem rule_79c697495497_5 (e : Evidence) :
    review check_79c697495497_5 e = .missing ↔ gap check_79c697495497_5 e :=
  gap_iff check_79c697495497_5 e
example : tests check_79c697495497_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第十六条（节选）　学校、幼儿园应当建立健全校园安全管理制度，
建立与健全事项
-/
def check_1885527c062b_16 : Rule := ⟨.both, "学校、幼儿园", "校园安全管理制度"⟩
theorem rule_1885527c062b_16 (e : Evidence) :
    review check_1885527c062b_16 e = .missing ↔ gap check_1885527c062b_16 e :=
  gap_iff check_1885527c062b_16 e
example : tests check_1885527c062b_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第二十三条（节选）　学校、幼儿园应当建立预防性侵害、性骚扰未成年人工作制度，
建立或设立事项
-/
def check_1885527c062b_23 : Rule := ⟨.establish, "学校、幼儿园", "预防性侵害、性骚扰未成年人工作制度"⟩
theorem rule_1885527c062b_23 (e : Evidence) :
    review check_1885527c062b_23 e = .missing ↔ gap check_1885527c062b_23 e :=
  gap_iff check_1885527c062b_23 e
example : tests check_1885527c062b_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第四十二条（节选）　市、区人民政府应当将家庭教育指导服务纳入城乡公共服务体系和政府购买服务目录。
纳入或列入事项
-/
def check_1885527c062b_42 : Rule := ⟨.includeIn "城乡公共服务体系和政府购买服务目录", "市、区人民政府", "家庭教育指导服务"⟩
theorem rule_1885527c062b_42 (e : Evidence) :
    review check_1885527c062b_42 e = .missing ↔ gap check_1885527c062b_42 e :=
  gap_iff check_1885527c062b_42 e
example : tests check_1885527c062b_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第四十四条（节选）　市、区人民政府及其有关部门应当建立健全残疾未成年人康复服务保障机制，
建立与健全事项
-/
def check_1885527c062b_44 : Rule := ⟨.both, "市、区人民政府及其有关部门", "残疾未成年人康复服务保障机制"⟩
theorem rule_1885527c062b_44 (e : Evidence) :
    review check_1885527c062b_44 e = .missing ↔ gap check_1885527c062b_44 e :=
  gap_iff check_1885527c062b_44 e
example : tests check_1885527c062b_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第三十四条（节选）　公安机关交通管理部门应当制定活动举办场所及其周边区域的机动车疏导方案，
制定文件
-/
def check_68a446d89fc1_34 : Rule := ⟨.formulate, "公安机关交通管理部门", "活动举办场所及其周边区域的机动车疏导方案"⟩
theorem rule_68a446d89fc1_34 (e : Evidence) :
    review check_68a446d89fc1_34 e = .missing ↔ gap check_68a446d89fc1_34 e :=
  gap_iff check_68a446d89fc1_34 e
example : tests check_68a446d89fc1_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第四条（节选）　市、区人民政府应当将机动车和非道路移动机械排放污染防治工作纳入大气污染防治规划，
纳入或列入事项
-/
def check_bb673a918136_4 : Rule := ⟨.includeIn "大气污染防治规划", "市、区人民政府", "机动车和非道路移动机械排放污染防治工作"⟩
theorem rule_bb673a918136_4 (e : Evidence) :
    review check_bb673a918136_4 e = .missing ↔ gap check_bb673a918136_4 e :=
  gap_iff check_bb673a918136_4 e
example : tests check_bb673a918136_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第十七条（节选）　城市公交、道路运输、环卫、邮政、快递、出租车等企业事业单位和其他生产经营者，应当建立机动车排放污染防治责任制度，
建立或设立事项
-/
def check_bb673a918136_17 : Rule := ⟨.establish, "城市公交、道路运输、环卫、邮政、快递、出租车等企业事业单位和其他生产经营者，", "机动车排放污染防治责任制度"⟩
theorem rule_bb673a918136_17 (e : Evidence) :
    review check_bb673a918136_17 e = .missing ↔ gap check_bb673a918136_17 e :=
  gap_iff check_bb673a918136_17 e
example : tests check_bb673a918136_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第二十二条（节选）　机动车排放检验机构应当建立检验质量管理制度，
建立或设立事项
-/
def check_bb673a918136_22 : Rule := ⟨.establish, "机动车排放检验机构", "检验质量管理制度"⟩
theorem rule_bb673a918136_22 (e : Evidence) :
    review check_bb673a918136_22 e = .missing ↔ gap check_bb673a918136_22 e :=
  gap_iff check_bb673a918136_22 e
example : tests check_bb673a918136_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
原文节选
第八条（节选）　乡、镇人民政府和街道办事处，企业、事业单位应当把民兵、预备役人员的政治教育纳入全民国防教育计划，
纳入或列入事项
-/
def check_c5e5fcb31220_8 : Rule := ⟨.includeIn "全民国防教育计划", "乡、镇人民政府和街道办事处，企业、事业单位", "民兵、预备役人员的政治教育"⟩
theorem rule_c5e5fcb31220_8 (e : Evidence) :
    review check_c5e5fcb31220_8 e = .missing ↔ gap check_c5e5fcb31220_8 e :=
  gap_iff check_c5e5fcb31220_8 e
example : tests check_c5e5fcb31220_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第十二条（节选）　本市鼓励和引导公民、法人和其他组织提供气象灾害防御信息、技术等市场服务，气象主管机构及有关部门应当建立相应的监督管理制度。
建立或设立事项
-/
def check_3672cad15814_12 : Rule := ⟨.establish, "本市鼓励和引导公民、法人和其他组织提供气象灾害防御信息、技术等市场服务，气象主管机构及有关部门", "相应的监督管理制度"⟩
theorem rule_3672cad15814_12 (e : Evidence) :
    review check_3672cad15814_12 e = .missing ↔ gap check_3672cad15814_12 e :=
  gap_iff check_3672cad15814_12 e
example : tests check_3672cad15814_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第二十四条（节选）　市和区人民政府应当将气象灾害应对纳入突发事件应急指挥体系，
纳入或列入事项
-/
def check_3672cad15814_24 : Rule := ⟨.includeIn "突发事件应急指挥体系", "市和区人民政府", "气象灾害应对"⟩
theorem rule_3672cad15814_24 (e : Evidence) :
    review check_3672cad15814_24 e = .missing ↔ gap check_3672cad15814_24 e :=
  gap_iff check_3672cad15814_24 e
example : tests check_3672cad15814_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第二十四条（节选）　市人民政府及其有关部门应当将排污单位违反水污染防治法律法规的行为纳入本市企业信用信息系统，
纳入或列入事项
-/
def check_c07088b7d566_24 : Rule := ⟨.includeIn "本市企业信用信息系统", "市人民政府及其有关部门", "排污单位违反水污染防治法律法规的行为"⟩
theorem rule_c07088b7d566_24 (e : Evidence) :
    review check_c07088b7d566_24 e = .missing ↔ gap check_c07088b7d566_24 e :=
  gap_iff check_c07088b7d566_24 e
example : tests check_c07088b7d566_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第四十三条（节选）　有关区、乡镇人民政府应当完善城乡生活污水收集处理和管控机制，
健全或完善事项
-/
def check_a1d28a3cc3d7_43 : Rule := ⟨.improve, "有关区、乡镇人民政府", "城乡生活污水收集处理和管控机制"⟩
theorem rule_a1d28a3cc3d7_43 (e : Evidence) :
    review check_a1d28a3cc3d7_43 e = .missing ↔ gap check_a1d28a3cc3d7_43 e :=
  gap_iff check_a1d28a3cc3d7_43 e
example : tests check_a1d28a3cc3d7_43 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第十四条（节选）　市和区、县人民政府应当将基础测绘纳入本级国民经济和社会发展年度计划及财政预算。
纳入或列入事项
-/
def check_c48ba73bd3a9_14 : Rule := ⟨.includeIn "本级国民经济和社会发展年度计划及财政预算", "市和区、县人民政府", "基础测绘"⟩
theorem rule_c48ba73bd3a9_14 (e : Evidence) :
    review check_c48ba73bd3a9_14 e = .missing ↔ gap check_c48ba73bd3a9_14 e :=
  gap_iff check_c48ba73bd3a9_14 e
example : tests check_c48ba73bd3a9_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第十五条（节选）　区、县人民政府应当将本区、县测绘计划纳入本级国民经济和社会发展年度计划及财政预算。
纳入或列入事项
-/
def check_c48ba73bd3a9_15 : Rule := ⟨.includeIn "本级国民经济和社会发展年度计划及财政预算", "区、县人民政府", "本区、县测绘计划"⟩
theorem rule_c48ba73bd3a9_15 (e : Evidence) :
    review check_c48ba73bd3a9_15 e = .missing ↔ gap check_c48ba73bd3a9_15 e :=
  gap_iff check_c48ba73bd3a9_15 e
example : tests check_c48ba73bd3a9_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第四十二条（节选）　农村集市的主办者应当制定消防安全管理制度，
制定文件
-/
def check_e9ae54ac125c_42 : Rule := ⟨.formulate, "农村集市的主办者", "消防安全管理制度"⟩
theorem rule_e9ae54ac125c_42 (e : Evidence) :
    review check_e9ae54ac125c_42 e = .missing ↔ gap check_e9ae54ac125c_42 e :=
  gap_iff check_e9ae54ac125c_42 e
example : tests check_e9ae54ac125c_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第五十七条（节选）　教育、人力资源社会保障等部门应当将消防知识纳入中小学和职业培训机构的教育内容，
纳入或列入事项
-/
def check_e9ae54ac125c_57 : Rule := ⟨.includeIn "中小学和职业培训机构的教育内容", "教育、人力资源社会保障等部门", "消防知识"⟩
theorem rule_e9ae54ac125c_57 (e : Evidence) :
    review check_e9ae54ac125c_57 e = .missing ↔ gap check_e9ae54ac125c_57 e :=
  gap_iff check_e9ae54ac125c_57 e
example : tests check_e9ae54ac125c_57 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第十九条（节选）　城市管理部门应当建立健全燃气监督管理制度和燃气行业信息化管理系统，
建立与健全事项
-/
def check_5f15951357a5_19 : Rule := ⟨.both, "城市管理部门", "燃气监督管理制度和燃气行业信息化管理系统"⟩
theorem rule_5f15951357a5_19 (e : Evidence) :
    review check_5f15951357a5_19 e = .missing ↔ gap check_5f15951357a5_19 e :=
  gap_iff check_5f15951357a5_19 e
example : tests check_5f15951357a5_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第四十四条（节选）　售后服务站点应当建立健全管理制度和规范化服务标准，
建立与健全事项
-/
def check_5f15951357a5_44 : Rule := ⟨.both, "售后服务站点", "管理制度和规范化服务标准"⟩
theorem rule_5f15951357a5_44 (e : Evidence) :
    review check_5f15951357a5_44 e = .missing ↔ gap check_5f15951357a5_44 e :=
  gap_iff check_5f15951357a5_44 e
example : tests check_5f15951357a5_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第三十六条（节选）　市和有关区卫生健康、发展改革、财政等部门应当完善生态涵养区医疗卫生服务体系，
健全或完善事项
-/
def check_3c0366df0d92_36 : Rule := ⟨.improve, "市和有关区卫生健康、发展改革、财政等部门", "生态涵养区医疗卫生服务体系"⟩
theorem rule_3c0366df0d92_36 (e : Evidence) :
    review check_3c0366df0d92_36 e = .missing ↔ gap check_3c0366df0d92_36 e :=
  gap_iff check_3c0366df0d92_36 e
example : tests check_3c0366df0d92_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第十二条（节选）　知识产权、市场监督管理、版权、文化和旅游、农业农村、园林绿化等负有知识产权保护管理职责的部门（以下统称知识产权保护管理部门）应当完善执法协作工作平台，
健全或完善事项
-/
def check_37cf4ece56e5_12 : Rule := ⟨.improve, "知识产权、市场监督管理、版权、文化和旅游、农业农村、园林绿化等负有知识产权保护管理职责的部门（以下统称知识产权保护管理部门）", "执法协作工作平台"⟩
theorem rule_37cf4ece56e5_12 (e : Evidence) :
    review check_37cf4ece56e5_12 e = .missing ↔ gap check_37cf4ece56e5_12 e :=
  gap_iff check_37cf4ece56e5_12 e
example : tests check_37cf4ece56e5_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第二十三条（节选）　人民法院应当完善知识产权审判机制，
健全或完善事项
-/
def check_37cf4ece56e5_23 : Rule := ⟨.improve, "人民法院", "知识产权审判机制"⟩
theorem rule_37cf4ece56e5_23 (e : Evidence) :
    review check_37cf4ece56e5_23 e = .missing ↔ gap check_37cf4ece56e5_23 e :=
  gap_iff check_37cf4ece56e5_23 e
example : tests check_37cf4ece56e5_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第三十二条（节选）　行业协会、商会、产业知识产权联盟等组织应当制定知识产权自律公约，
制定文件
-/
def check_37cf4ece56e5_32 : Rule := ⟨.formulate, "行业协会、商会、产业知识产权联盟等组织", "知识产权自律公约"⟩
theorem rule_37cf4ece56e5_32 (e : Evidence) :
    review check_37cf4ece56e5_32 e = .missing ↔ gap check_37cf4ece56e5_32 e :=
  gap_iff check_37cf4ece56e5_32 e
example : tests check_37cf4ece56e5_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第四十四条（节选）　市、区知识产权保护管理部门应当建立健全知识产权公共服务体系，
建立与健全事项
-/
def check_37cf4ece56e5_44 : Rule := ⟨.both, "市、区知识产权保护管理部门", "知识产权公共服务体系"⟩
theorem rule_37cf4ece56e5_44 (e : Evidence) :
    review check_37cf4ece56e5_44 e = .missing ↔ gap check_37cf4ece56e5_44 e :=
  gap_iff check_37cf4ece56e5_44 e
example : tests check_37cf4ece56e5_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第四条（节选）　市、区人民政府应当将禁毒工作纳入国民经济和社会发展规划和计划，
纳入或列入事项
-/
def check_ea0d759128f0_4 : Rule := ⟨.includeIn "国民经济和社会发展规划和计划", "市、区人民政府", "禁毒工作"⟩
theorem rule_ea0d759128f0_4 (e : Evidence) :
    review check_ea0d759128f0_4 e = .missing ↔ gap check_ea0d759128f0_4 e :=
  gap_iff check_ea0d759128f0_4 e
example : tests check_ea0d759128f0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第十四条（节选）　公共交通工具、公共场所以及其他人员密集场所的经营管理单位应当制定本单位的具体应急预案。
制定文件
-/
def check_d0d3c410d074_14 : Rule := ⟨.formulate, "公共交通工具、公共场所以及其他人员密集场所的经营管理单位", "本单位的具体应急预案"⟩
theorem rule_d0d3c410d074_14 (e : Evidence) :
    review check_d0d3c410d074_14 e = .missing ↔ gap check_d0d3c410d074_14 e :=
  gap_iff check_d0d3c410d074_14 e
example : tests check_d0d3c410d074_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第五十一条（节选）　市、区人民政府及其有关部门应当建立公共卫生事业投入保障机制，
建立或设立事项
-/
def check_d0d3c410d074_51 : Rule := ⟨.establish, "市、区人民政府及其有关部门", "公共卫生事业投入保障机制"⟩
theorem rule_d0d3c410d074_51 (e : Evidence) :
    review check_d0d3c410d074_51 e = .missing ↔ gap check_d0d3c410d074_51 e :=
  gap_iff check_d0d3c410d074_51 e
example : tests check_d0d3c410d074_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第十四条（节选）　学校应当将精神健康教育纳入教学计划，
纳入或列入事项
-/
def check_20a816d10e6c_14 : Rule := ⟨.includeIn "教学计划", "学校", "精神健康教育"⟩
theorem rule_20a816d10e6c_14 (e : Evidence) :
    review check_20a816d10e6c_14 e = .missing ↔ gap check_20a816d10e6c_14 e :=
  gap_iff check_20a816d10e6c_14 e
example : tests check_20a816d10e6c_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第四十八条（节选）　市和区、县人民政府应当制定相关政策，
制定文件
-/
def check_20a816d10e6c_48 : Rule := ⟨.formulate, "市和区、县人民政府", "相关政策"⟩
theorem rule_20a816d10e6c_48 (e : Evidence) :
    review check_20a816d10e6c_48 e = .missing ↔ gap check_20a816d10e6c_48 e :=
  gap_iff check_20a816d10e6c_48 e
example : tests check_20a816d10e6c_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第五条（节选）　区人民政府应当建立健全工作机制，
建立与健全事项
-/
def check_bb64a57ec8c1_5 : Rule := ⟨.both, "区人民政府", "工作机制"⟩
theorem rule_bb64a57ec8c1_5 (e : Evidence) :
    review check_bb64a57ec8c1_5 e = .missing ↔ gap check_bb64a57ec8c1_5 e :=
  gap_iff check_bb64a57ec8c1_5 e
example : tests check_bb64a57ec8c1_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第三十九条（节选）　市、区人民政府应当建立健全街道办事处考核评价和激励制度，
建立与健全事项
-/
def check_bb64a57ec8c1_39 : Rule := ⟨.both, "市、区人民政府", "街道办事处考核评价和激励制度"⟩
theorem rule_bb64a57ec8c1_39 (e : Evidence) :
    review check_bb64a57ec8c1_39 e = .missing ↔ gap check_bb64a57ec8c1_39 e :=
  gap_iff check_bb64a57ec8c1_39 e
example : tests check_bb64a57ec8c1_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第四十四条（节选）　轨道交通网络管理机构、运营单位应当建立健全轨道交通运营安全监测体系，
建立与健全事项
-/
def check_74c873796ae2_44 : Rule := ⟨.both, "轨道交通网络管理机构、运营单位", "轨道交通运营安全监测体系"⟩
theorem rule_74c873796ae2_44 (e : Evidence) :
    review check_74c873796ae2_44 e = .missing ↔ gap check_74c873796ae2_44 e :=
  gap_iff check_74c873796ae2_44 e
example : tests check_74c873796ae2_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第二十三条（节选）　市、有关区人民政府应当将涉及长城的防灾减灾工作纳入本级政府防灾减灾规划及应急管理体系。
纳入或列入事项
-/
def check_d89de885c8e2_23 : Rule := ⟨.includeIn "本级政府防灾减灾规划及应急管理体系", "市、有关区人民政府", "涉及长城的防灾减灾工作"⟩
theorem rule_d89de885c8e2_23 (e : Evidence) :
    review check_d89de885c8e2_23 e = .missing ↔ gap check_d89de885c8e2_23 e :=
  gap_iff check_d89de885c8e2_23 e
example : tests check_d89de885c8e2_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第五条（节选）　市、区人民政府应当将院前医疗急救服务事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_07bdbb0617bb_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "院前医疗急救服务事业"⟩
theorem rule_07bdbb0617bb_5 (e : Evidence) :
    review check_07bdbb0617bb_5 e = .missing ↔ gap check_07bdbb0617bb_5 e :=
  gap_iff check_07bdbb0617bb_5 e
example : tests check_07bdbb0617bb_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第四十一条（节选）　集体合同双方应当建立集体合同履行情况的监督检查制度。
建立或设立事项
-/
def check_6c4a53bd9021_41 : Rule := ⟨.establish, "集体合同双方", "集体合同履行情况的监督检查制度"⟩
theorem rule_6c4a53bd9021_41 (e : Evidence) :
    review check_6c4a53bd9021_41 e = .missing ↔ gap check_6c4a53bd9021_41 e :=
  gap_iff check_6c4a53bd9021_41 e
example : tests check_6c4a53bd9021_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第三十七条（节选）　利用非机动车从事生产经营活动的经营者，应当建立健全驾驶人和车辆管理制度及信息档案，
建立与健全事项
-/
def check_3b6d4c5db074_37 : Rule := ⟨.both, "利用非机动车从事生产经营活动的经营者，", "驾驶人和车辆管理制度及信息档案"⟩
theorem rule_3b6d4c5db074_37 (e : Evidence) :
    review check_3b6d4c5db074_37 e = .missing ↔ gap check_3b6d4c5db074_37 e :=
  gap_iff check_3b6d4c5db074_37 e
example : tests check_3b6d4c5db074_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第六条（节选）　市、区人民政府应当建立健全非物质文化遗产工作联席会议制度。
建立与健全事项
-/
def check_b5d83e6244aa_6 : Rule := ⟨.both, "市、区人民政府", "非物质文化遗产工作联席会议制度"⟩
theorem rule_b5d83e6244aa_6 (e : Evidence) :
    review check_b5d83e6244aa_6 e = .missing ↔ gap check_b5d83e6244aa_6 e :=
  gap_iff check_b5d83e6244aa_6 e
example : tests check_b5d83e6244aa_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第三十八条（节选）　市、区人民政府应当将具有地方特色、适宜普及推广的传统音乐、舞蹈、戏剧、曲艺、体育、杂技等代表性项目纳入基本公共文化服务目录。
纳入或列入事项
-/
def check_b5d83e6244aa_38 : Rule := ⟨.includeIn "基本公共文化服务目录", "市、区人民政府", "具有地方特色、适宜普及推广的传统音乐、舞蹈、戏剧、曲艺、体育、杂技等代表性项目"⟩
theorem rule_b5d83e6244aa_38 (e : Evidence) :
    review check_b5d83e6244aa_38 e = .missing ↔ gap check_b5d83e6244aa_38 e :=
  gap_iff check_b5d83e6244aa_38 e
example : tests check_b5d83e6244aa_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第四十八条（节选）　市、区人民政府及其有关部门应当建立非物质文化遗产相关文化产品和文化服务的消费促进机制，
建立或设立事项
-/
def check_b5d83e6244aa_48 : Rule := ⟨.establish, "市、区人民政府及其有关部门", "非物质文化遗产相关文化产品和文化服务的消费促进机制"⟩
theorem rule_b5d83e6244aa_48 (e : Evidence) :
    review check_b5d83e6244aa_48 e = .missing ↔ gap check_b5d83e6244aa_48 e :=
  gap_iff check_b5d83e6244aa_48 e
example : tests check_b5d83e6244aa_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
