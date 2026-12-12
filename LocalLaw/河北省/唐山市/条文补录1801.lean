import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第十九条（节选）　市、县级人民政府应当结合本地资源特点、生态环境优势和市场需求实际，制定扶持政策，
结合特定情况办理
-/
def check_7d91180beef9_19 : Rule := ⟨"市、县级人民政府", .consider, "结合本地资源特点、生态环境优势和市场需求实际", "制定扶持政策"⟩
theorem rule_7d91180beef9_19 (e : Evidence) :
    review check_7d91180beef9_19 e = .missing ↔ gap check_7d91180beef9_19 e :=
  gap_iff check_7d91180beef9_19 e
example : tests check_7d91180beef9_19 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第三十四条（节选）　市、县级人民政府旅游主管部门应当按照国家有关规定，组织专门机构实施旅游饭店星级评定、景区等级评定、其他旅游服务设施的资质等级评定、行业旅游示范点的创建等工作。
依明示要求办理
-/
def check_7d91180beef9_34 : Rule := ⟨"市、县级人民政府旅游主管部门", .instruction, "按照国家有关规定", "组织专门机构实施旅游饭店星级评定、景区等级评定、其他旅游服务设施的资质等级评定、行业旅游示范点的创建等工作"⟩
theorem rule_7d91180beef9_34 (e : Evidence) :
    review check_7d91180beef9_34 e = .missing ↔ gap check_7d91180beef9_34 e :=
  gap_iff check_7d91180beef9_34 e
example : tests check_7d91180beef9_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第十二条（节选）　政府有关部门和工会、妇联、共青团、残联等社会团体，应当根据自身的特点，组织开展相应人群的体育健身活动。
根据实际情况办理
-/
def check_3a09da08384f_12 : Rule := ⟨"政府有关部门和工会、妇联、共青团、残联等社会团体，", .circumstance, "根据自身的特点", "组织开展相应人群的体育健身活动"⟩
theorem rule_3a09da08384f_12 (e : Evidence) :
    review check_3a09da08384f_12 e = .missing ↔ gap check_3a09da08384f_12 e :=
  gap_iff check_3a09da08384f_12 e
example : tests check_3a09da08384f_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第十五条（节选）　国家机关、企业、事业单位和社会团体等各类用人单位应当结合本单位实际，制定体育健身计划，
结合特定情况办理
-/
def check_3a09da08384f_15 : Rule := ⟨"国家机关、企业、事业单位和社会团体等各类用人单位", .consider, "结合本单位实际", "制定体育健身计划"⟩
theorem rule_3a09da08384f_15 (e : Evidence) :
    review check_3a09da08384f_15 e = .missing ↔ gap check_3a09da08384f_15 e :=
  gap_iff check_3a09da08384f_15 e
example : tests check_3a09da08384f_15 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第二十条（节选）　新建、改建农村公路应当按照相关技术标准，统筹规划建设公路附属设施，
依明示要求办理
-/
def check_ac3e881e7463_20 : Rule := ⟨"新建、改建农村公路", .instruction, "按照相关技术标准", "统筹规划建设公路附属设施"⟩
theorem rule_ac3e881e7463_20 (e : Evidence) :
    review check_ac3e881e7463_20 e = .missing ↔ gap check_ac3e881e7463_20 e :=
  gap_iff check_ac3e881e7463_20 e
example : tests check_ac3e881e7463_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第三十一条（节选）　市、县（市）、镇人民政府应当根据城市总体规划、县域村镇体系规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_67ab0d795a1d_31 : Rule := ⟨"市、县（市）、镇人民政府", .instruction, "根据城市总体规划、县域村镇体系规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_67ab0d795a1d_31 (e : Evidence) :
    review check_67ab0d795a1d_31 e = .missing ↔ gap check_67ab0d795a1d_31 e :=
  gap_iff check_67ab0d795a1d_31 e
example : tests check_67ab0d795a1d_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第三十八条（节选）　居住区建设工程，应当按照法律、法规和国家标准、有关技术规定，配套建设基础设施、公共服务设施，
依明示要求办理
-/
def check_67ab0d795a1d_38 : Rule := ⟨"居住区建设工程，", .instruction, "按照法律、法规和国家标准、有关技术规定", "配套建设基础设施、公共服务设施"⟩
theorem rule_67ab0d795a1d_38 (e : Evidence) :
    review check_67ab0d795a1d_38 e = .missing ↔ gap check_67ab0d795a1d_38 e :=
  gap_iff check_67ab0d795a1d_38 e
example : tests check_67ab0d795a1d_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第三十六条（节选）　城市新区开发、旧城改造、道路新建、改建，应当依照国家有关规定和城市市容和环境卫生专业规划，配套建设公共厕所及生活废弃物的清扫、收集、运输和处理等城市环境卫生设施，
依明示要求办理
-/
def check_2c9bd2872cb0_36 : Rule := ⟨"城市新区开发、旧城改造、道路新建、改建，", .instruction, "依照国家有关规定和城市市容和环境卫生专业规划", "配套建设公共厕所及生活废弃物的清扫、收集、运输和处理等城市环境卫生设施"⟩
theorem rule_2c9bd2872cb0_36 (e : Evidence) :
    review check_2c9bd2872cb0_36 e = .missing ↔ gap check_2c9bd2872cb0_36 e :=
  gap_iff check_2c9bd2872cb0_36 e
example : tests check_2c9bd2872cb0_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第十二条（节选）　水利工程应当根据工程安全需要，划定水利工程管理范围和安全保护范围。
根据实际情况办理
-/
def check_1e9999bb8be1_12 : Rule := ⟨"水利工程", .circumstance, "根据工程安全需要", "划定水利工程管理范围和安全保护范围"⟩
theorem rule_1e9999bb8be1_12 (e : Evidence) :
    review check_1e9999bb8be1_12 e = .missing ↔ gap check_1e9999bb8be1_12 e :=
  gap_iff check_1e9999bb8be1_12 e
example : tests check_1e9999bb8be1_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第二十一条（节选）　市、县级人民政府应当根据大气环境质量改善要求，依法划定并公布高污染燃料禁燃区。
依明示要求办理
-/
def check_f9474c35c808_21 : Rule := ⟨"市、县级人民政府", .instruction, "根据大气环境质量改善要求", "依法划定并公布高污染燃料禁燃区"⟩
theorem rule_f9474c35c808_21 (e : Evidence) :
    review check_f9474c35c808_21 e = .missing ↔ gap check_f9474c35c808_21 e :=
  gap_iff check_f9474c35c808_21 e
example : tests check_f9474c35c808_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第三十二条（节选）　预警信息发布部门应当根据有关法律、法规规定的权限和程序，发布相应级别的预警信息。
依明示要求办理
-/
def check_bd806be771ec_32 : Rule := ⟨"预警信息发布部门", .instruction, "根据有关法律、法规规定的权限和程序", "发布相应级别的预警信息"⟩
theorem rule_bd806be771ec_32 (e : Evidence) :
    review check_bd806be771ec_32 e = .missing ↔ gap check_bd806be771ec_32 e :=
  gap_iff check_bd806be771ec_32 e
example : tests check_bd806be771ec_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第二十五条（节选）　城乡规划应当根据地震应急避难需要，合理确定应急疏散通道和应急避难场所。
根据实际情况办理
-/
def check_514c960d3cd1_25 : Rule := ⟨"城乡规划", .circumstance, "根据地震应急避难需要", "合理确定应急疏散通道和应急避难场所"⟩
theorem rule_514c960d3cd1_25 (e : Evidence) :
    review check_514c960d3cd1_25 e = .missing ↔ gap check_514c960d3cd1_25 e :=
  gap_iff check_514c960d3cd1_25 e
example : tests check_514c960d3cd1_25 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第十八条（节选）　各级人民政府及其有关部门、人民检察院、人民法院、共产主义青年团、少年先锋队、妇女联合会、残疾人联合会、关心下一代工作委员会等应当结合实际，组织、举办多种形式的预防未成年人犯罪宣传教育活动。
结合特定情况办理
-/
def check_81ba530044de_18 : Rule := ⟨"各级人民政府及其有关部门、人民检察院、人民法院、共产主义青年团、少年先锋队、妇女联合会、残疾人联合会、关心下一代工作委员会等", .consider, "结合实际", "组织、举办多种形式的预防未成年人犯罪宣传教育活动"⟩
theorem rule_81ba530044de_18 (e : Evidence) :
    review check_81ba530044de_18 e = .missing ↔ gap check_81ba530044de_18 e :=
  gap_iff check_81ba530044de_18 e
example : tests check_81ba530044de_18 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
