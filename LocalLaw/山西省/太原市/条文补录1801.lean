import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第十四条（节选）　县（市、区）人民政府应当根据本行政区域内教育资源的实际情况，合理确定农村地区中小学校、幼儿园布局。
根据实际情况办理
-/
def check_664e89766914_14 : Rule := ⟨"县（市、区）人民政府", .circumstance, "根据本行政区域内教育资源的实际情况", "合理确定农村地区中小学校、幼儿园布局"⟩
theorem rule_664e89766914_14 (e : Evidence) :
    review check_664e89766914_14 e = .missing ↔ gap check_664e89766914_14 e :=
  gap_iff check_664e89766914_14 e
example : tests check_664e89766914_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第十八条（节选）　市、县（市、区）人民政府应当按照有关规定，优先保障全民健身场地设施的建设和配置。
依明示要求办理
-/
def check_c7284fbcbe79_18 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照有关规定", "优先保障全民健身场地设施的建设和配置"⟩
theorem rule_c7284fbcbe79_18 (e : Evidence) :
    review check_c7284fbcbe79_18 e = .missing ↔ gap check_c7284fbcbe79_18 e :=
  gap_iff check_c7284fbcbe79_18 e
example : tests check_c7284fbcbe79_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其有关部门应当结合本地实际，发挥文化资源优势，
结合特定情况办理
-/
def check_d51a232df57c_23 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .consider, "结合本地实际", "发挥文化资源优势"⟩
theorem rule_d51a232df57c_23 (e : Evidence) :
    review check_d51a232df57c_23 e = .missing ↔ gap check_d51a232df57c_23 e :=
  gap_iff check_d51a232df57c_23 e
example : tests check_d51a232df57c_23 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第七条（节选）　市、县（市、区）发展和改革、教育、民政、财政、人事、劳动和社会保障、国土资源、农业、规划、物价、工商、税务等部门，应当按照各自职责，做好促进科技服务业发展的相关工作。
依明示要求办理
-/
def check_c37173d4ef99_7 : Rule := ⟨"市、县（市、区）发展和改革、教育、民政、财政、人事、劳动和社会保障、国土资源、农业、规划、物价、工商、税务等部门，", .instruction, "按照各自职责", "做好促进科技服务业发展的相关工作"⟩
theorem rule_c37173d4ef99_7 (e : Evidence) :
    review check_c37173d4ef99_7 e = .missing ↔ gap check_c37173d4ef99_7 e :=
  gap_iff check_c37173d4ef99_7 e
example : tests check_c37173d4ef99_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第十一条（节选）　农业资源开发利用规划应当根据农业资源变化情况、农业产业结构调整以及农业和农村经济发展需要，适时进行必要的修订。
根据实际情况办理
-/
def check_6b77e4da44fc_11 : Rule := ⟨"农业资源开发利用规划", .circumstance, "根据农业资源变化情况、农业产业结构调整以及农业和农村经济发展需要", "适时进行必要的修订"⟩
theorem rule_6b77e4da44fc_11 (e : Evidence) :
    review check_6b77e4da44fc_11 e = .missing ↔ gap check_6b77e4da44fc_11 e :=
  gap_iff check_6b77e4da44fc_11 e
example : tests check_6b77e4da44fc_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第二十一条（节选）　农民专业合作社应当按照县级农业主管部门的要求，报送相关情况资料。
依明示要求办理
-/
def check_e843eefbe43f_21 : Rule := ⟨"农民专业合作社", .instruction, "按照县级农业主管部门的要求", "报送相关情况资料"⟩
theorem rule_e843eefbe43f_21 (e : Evidence) :
    review check_e843eefbe43f_21 e = .missing ↔ gap check_e843eefbe43f_21 e :=
  gap_iff check_e843eefbe43f_21 e
example : tests check_e843eefbe43f_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当根据省人民政府动物、动物产品集中无害化处理场所建设规划，组织建设集中无害化处理场所。
依明示要求办理
-/
def check_6db6170ec30e_34 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据省人民政府动物、动物产品集中无害化处理场所建设规划", "组织建设集中无害化处理场所"⟩
theorem rule_6db6170ec30e_34 (e : Evidence) :
    review check_6db6170ec30e_34 e = .missing ↔ gap check_6db6170ec30e_34 e :=
  gap_iff check_6db6170ec30e_34 e
example : tests check_6db6170ec30e_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第二十条（节选）　急救中心（站）、急救网络医院应当按照医疗急救服务规范和质量控制标准，制定相应管理制度，
依明示要求办理
-/
def check_02613bc8e383_20 : Rule := ⟨"急救中心（站）、急救网络医院", .instruction, "按照医疗急救服务规范和质量控制标准", "制定相应管理制度"⟩
theorem rule_02613bc8e383_20 (e : Evidence) :
    review check_02613bc8e383_20 e = .missing ↔ gap check_02613bc8e383_20 e :=
  gap_iff check_02613bc8e383_20 e
example : tests check_02613bc8e383_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第二十一条（节选）　城市桥梁检测评估机构应当根据有关技术规范，提供真实、准确的检测数据和评估结论，
依明示要求办理
-/
def check_51625aff058f_21 : Rule := ⟨"城市桥梁检测评估机构", .instruction, "根据有关技术规范", "提供真实、准确的检测数据和评估结论"⟩
theorem rule_51625aff058f_21 (e : Evidence) :
    review check_51625aff058f_21 e = .missing ↔ gap check_51625aff058f_21 e :=
  gap_iff check_51625aff058f_21 e
example : tests check_51625aff058f_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第十四条（节选）　教育、公安、交通运输等部门应当按照相关规定，建立校车联合监管机制，
依明示要求办理
-/
def check_be0e44880a10_14 : Rule := ⟨"教育、公安、交通运输等部门", .instruction, "按照相关规定", "建立校车联合监管机制"⟩
theorem rule_be0e44880a10_14 (e : Evidence) :
    review check_be0e44880a10_14 e = .missing ↔ gap check_be0e44880a10_14 e :=
  gap_iff check_be0e44880a10_14 e
example : tests check_be0e44880a10_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第六条（节选）　户外广告设施设置应当根据城乡规划要求，统筹规划，
依明示要求办理
-/
def check_ade98f2ce3fb_6 : Rule := ⟨"户外广告设施设置", .instruction, "根据城乡规划要求", "统筹规划"⟩
theorem rule_ade98f2ce3fb_6 (e : Evidence) :
    review check_ade98f2ce3fb_6 e = .missing ↔ gap check_ade98f2ce3fb_6 e :=
  gap_iff check_ade98f2ce3fb_6 e
example : tests check_ade98f2ce3fb_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第二十条（节选）　市、区人民政府应当根据城镇排水与污水处理规划的要求，加大对晋阳湖保护区内的城镇排水与污水处理设施建设和维护的投入，
依明示要求办理
-/
def check_d7d3b02e592c_20 : Rule := ⟨"市、区人民政府", .instruction, "根据城镇排水与污水处理规划的要求", "加大对晋阳湖保护区内的城镇排水与污水处理设施建设和维护的投入"⟩
theorem rule_d7d3b02e592c_20 (e : Evidence) :
    review check_d7d3b02e592c_20 e = .missing ↔ gap check_d7d3b02e592c_20 e :=
  gap_iff check_d7d3b02e592c_20 e
example : tests check_d7d3b02e592c_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第四十九条（节选）　市、县（市、区）人民政府工业和信息化部门应当根据残疾人的特点和要求，鼓励推广残疾人无障碍信息交流需要的信息产品和服务。
依明示要求办理
-/
def check_5adcd3d18e69_49 : Rule := ⟨"市、县（市、区）人民政府工业和信息化部门", .instruction, "根据残疾人的特点和要求", "鼓励推广残疾人无障碍信息交流需要的信息产品和服务"⟩
theorem rule_5adcd3d18e69_49 (e : Evidence) :
    review check_5adcd3d18e69_49 e = .missing ↔ gap check_5adcd3d18e69_49 e :=
  gap_iff check_5adcd3d18e69_49 e
example : tests check_5adcd3d18e69_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第三十七条（节选）　县（市、区）人民政府应当按照献血点规划，制定建设方案，
依明示要求办理
-/
def check_0d1e46b165a9_37 : Rule := ⟨"县（市、区）人民政府", .instruction, "按照献血点规划", "制定建设方案"⟩
theorem rule_0d1e46b165a9_37 (e : Evidence) :
    review check_0d1e46b165a9_37 e = .missing ↔ gap check_0d1e46b165a9_37 e :=
  gap_iff check_0d1e46b165a9_37 e
example : tests check_0d1e46b165a9_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第十三条（节选）　市、县（市、区）人民政府应当根据生活垃圾分类专项规划，制定生活垃圾分类收集、转运、处置设施的年度建设计划，
依明示要求办理
-/
def check_785c70d9d9af_13 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据生活垃圾分类专项规划", "制定生活垃圾分类收集、转运、处置设施的年度建设计划"⟩
theorem rule_785c70d9d9af_13 (e : Evidence) :
    review check_785c70d9d9af_13 e = .missing ↔ gap check_785c70d9d9af_13 e :=
  gap_iff check_785c70d9d9af_13 e
example : tests check_785c70d9d9af_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第十七条（节选）　县（市、区）人民政府应当结合经济社会发展和自然条件，确定农村生活垃圾分类管理模式，
结合特定情况办理
-/
def check_785c70d9d9af_17 : Rule := ⟨"县（市、区）人民政府", .consider, "结合经济社会发展和自然条件", "确定农村生活垃圾分类管理模式"⟩
theorem rule_785c70d9d9af_17 (e : Evidence) :
    review check_785c70d9d9af_17 e = .missing ↔ gap check_785c70d9d9af_17 e :=
  gap_iff check_785c70d9d9af_17 e
example : tests check_785c70d9d9af_17 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当根据科学技术、经济、社会发展的需要，确定科技投入的重点，
根据实际情况办理
-/
def check_7aa0757f96b2_24 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据科学技术、经济、社会发展的需要", "确定科技投入的重点"⟩
theorem rule_7aa0757f96b2_24 (e : Evidence) :
    review check_7aa0757f96b2_24 e = .missing ↔ gap check_7aa0757f96b2_24 e :=
  gap_iff check_7aa0757f96b2_24 e
example : tests check_7aa0757f96b2_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第二十二条（节选）　新建、改建老年公共设施，应当根据老年人的特殊需要，配备轮椅、座椅、扶手等设施。
根据实际情况办理
-/
def check_8a3ff8ccc4bd_22 : Rule := ⟨"新建、改建老年公共设施，", .circumstance, "根据老年人的特殊需要", "配备轮椅、座椅、扶手等设施"⟩
theorem rule_8a3ff8ccc4bd_22 (e : Evidence) :
    review check_8a3ff8ccc4bd_22 e = .missing ↔ gap check_8a3ff8ccc4bd_22 e :=
  gap_iff check_8a3ff8ccc4bd_22 e
example : tests check_8a3ff8ccc4bd_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第十条（节选）　国道、省道、县乡道路应当按照相关标准，规范设置道路交通安全设施。
依明示要求办理
-/
def check_58a46af76686_10 : Rule := ⟨"国道、省道、县乡道路", .instruction, "按照相关标准", "规范设置道路交通安全设施"⟩
theorem rule_58a46af76686_10 (e : Evidence) :
    review check_58a46af76686_10 e = .missing ↔ gap check_58a46af76686_10 e :=
  gap_iff check_58a46af76686_10 e
example : tests check_58a46af76686_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
