import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第六条（节选）　市、县（市、区）人民政府应当根据战略性新兴产业培育、高新技术产业发展和传统产业转型需求，组织实施高端装备、新能源、新材料、新一代信息技术、汽车及零部件、生命健康等主导产业重点领域的应用基础研究、关键核心技术研发、科技成果转化和重大技术改造活动，
根据实际情况办理
-/
def check_a3dfeb309317_6 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据战略性新兴产业培育、高新技术产业发展和传统产业转型需求", "组织实施高端装备、新能源、新材料、新一代信息技术、汽车及零部件、生命健康等主导产业重点领域的应用基础研究、关键核心技术研发、科技成果转化和重大技术改造活动"⟩
theorem rule_a3dfeb309317_6 (e : Evidence) :
    review check_a3dfeb309317_6 e = .missing ↔ gap check_a3dfeb309317_6 e :=
  gap_iff check_a3dfeb309317_6 e
example : tests check_a3dfeb309317_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第十三条（节选）　市、县（市、区）人民政府应当根据城市功能定位、发展规划、环境保护以及安全生产等有关规定，制定产业引导政策，
依明示要求办理
-/
def check_e58a39aaac9d_13 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据城市功能定位、发展规划、环境保护以及安全生产等有关规定", "制定产业引导政策"⟩
theorem rule_e58a39aaac9d_13 (e : Evidence) :
    review check_e58a39aaac9d_13 e = .missing ↔ gap check_e58a39aaac9d_13 e :=
  gap_iff check_e58a39aaac9d_13 e
example : tests check_e58a39aaac9d_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第十七条（节选）　市、县（市、区）人民政府以及有关部门应当按照政府指导、业主自愿、因地制宜、保障安全的原则，采取措施创造条件，
依明示要求办理
-/
def check_a3a0b2eb69ac_17 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", .instruction, "按照政府指导、业主自愿、因地制宜、保障安全的原则", "采取措施创造条件"⟩
theorem rule_a3a0b2eb69ac_17 (e : Evidence) :
    review check_a3a0b2eb69ac_17 e = .missing ↔ gap check_a3a0b2eb69ac_17 e :=
  gap_iff check_a3a0b2eb69ac_17 e
example : tests check_a3a0b2eb69ac_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第十三条（节选）　市、县（市、区）人民政府应当根据人口老龄化、经济社会发展水平和养老服务供给状况，逐步增加基本公共服务内容，
根据实际情况办理
-/
def check_4c8ef561e37f_13 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据人口老龄化、经济社会发展水平和养老服务供给状况", "逐步增加基本公共服务内容"⟩
theorem rule_4c8ef561e37f_13 (e : Evidence) :
    review check_4c8ef561e37f_13 e = .missing ↔ gap check_4c8ef561e37f_13 e :=
  gap_iff check_4c8ef561e37f_13 e
example : tests check_4c8ef561e37f_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第十三条（节选）　市人民政府、区人民政府、市功能区管理委员会应当根据停车场专项规划，明确有关职能部门编制公共停车场年度建设计划，
依明示要求办理
-/
def check_0512061ac914_13 : Rule := ⟨"市人民政府、区人民政府、市功能区管理委员会", .instruction, "根据停车场专项规划", "明确有关职能部门编制公共停车场年度建设计划"⟩
theorem rule_0512061ac914_13 (e : Evidence) :
    review check_0512061ac914_13 e = .missing ↔ gap check_0512061ac914_13 e :=
  gap_iff check_0512061ac914_13 e
example : tests check_0512061ac914_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第三十二条（节选）　旅游主管部门应当根据本地区旅游资源的特点，开展旅游品牌和旅游形象推广工作。
根据实际情况办理
-/
def check_b96a6069c042_32 : Rule := ⟨"旅游主管部门", .circumstance, "根据本地区旅游资源的特点", "开展旅游品牌和旅游形象推广工作"⟩
theorem rule_b96a6069c042_32 (e : Evidence) :
    review check_b96a6069c042_32 e = .missing ↔ gap check_b96a6069c042_32 e :=
  gap_iff check_b96a6069c042_32 e
example : tests check_b96a6069c042_32 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第二十二条（节选）　市、县（市、区）水行政主管部门、管理委员会应当根据区域防洪规划、治涝规划、城市片区水系规划，确定河道整治年度计划，
依明示要求办理
-/
def check_dbd6dfd775c8_22 : Rule := ⟨"市、县（市、区）水行政主管部门、管理委员会", .instruction, "根据区域防洪规划、治涝规划、城市片区水系规划", "确定河道整治年度计划"⟩
theorem rule_dbd6dfd775c8_22 (e : Evidence) :
    review check_dbd6dfd775c8_22 e = .missing ↔ gap check_dbd6dfd775c8_22 e :=
  gap_iff check_dbd6dfd775c8_22 e
example : tests check_dbd6dfd775c8_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第十四条（节选）　市、县（市、区）人民政府应当按照有关要求，组织城市管理部门等相关单位建设垃圾转运站、焚烧发电厂、填埋场、厨余垃圾处理厂等生活垃圾分类转运、处置设施，
依明示要求办理
-/
def check_de53272b50a8_14 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照有关要求", "组织城市管理部门等相关单位建设垃圾转运站、焚烧发电厂、填埋场、厨余垃圾处理厂等生活垃圾分类转运、处置设施"⟩
theorem rule_de53272b50a8_14 (e : Evidence) :
    review check_de53272b50a8_14 e = .missing ↔ gap check_de53272b50a8_14 e :=
  gap_iff check_de53272b50a8_14 e
example : tests check_de53272b50a8_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第二十二条（节选）　县（市、区）人民政府、功能区管委会应当根据畜禽养殖污染治理需要，规划建设畜禽粪便、污水处理中心，
根据实际情况办理
-/
def check_71acaa7a4db3_22 : Rule := ⟨"县（市、区）人民政府、功能区管委会", .circumstance, "根据畜禽养殖污染治理需要", "规划建设畜禽粪便、污水处理中心"⟩
theorem rule_71acaa7a4db3_22 (e : Evidence) :
    review check_71acaa7a4db3_22 e = .missing ↔ gap check_71acaa7a4db3_22 e :=
  gap_iff check_71acaa7a4db3_22 e
example : tests check_71acaa7a4db3_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第十五条（节选）　市、县（市、区）人民政府应当按照国家和省有关规定，组织推进长期护理保险工作，
依明示要求办理
-/
def check_cf29c02bb1a5_15 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照国家和省有关规定", "组织推进长期护理保险工作"⟩
theorem rule_cf29c02bb1a5_15 (e : Evidence) :
    review check_cf29c02bb1a5_15 e = .missing ↔ gap check_cf29c02bb1a5_15 e :=
  gap_iff check_cf29c02bb1a5_15 e
example : tests check_cf29c02bb1a5_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
