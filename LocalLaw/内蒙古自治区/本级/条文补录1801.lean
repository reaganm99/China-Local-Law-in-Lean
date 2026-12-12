import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第二十四条（节选）　供销合作社联合社应当按照法律、法规和章程有关规定，建立财务管理、资产管理和内部审计等制度，
依明示要求办理
-/
def check_a4a016223cd9_24 : Rule := ⟨"供销合作社联合社", .instruction, "按照法律、法规和章程有关规定", "建立财务管理、资产管理和内部审计等制度"⟩
theorem rule_a4a016223cd9_24 (e : Evidence) :
    review check_a4a016223cd9_24 e = .missing ↔ gap check_a4a016223cd9_24 e :=
  gap_iff check_a4a016223cd9_24 e
example : tests check_a4a016223cd9_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第七条（节选）　旗县级以上人民政府发展改革部门负责本行政区域内促进边境地区高质量发展的组织协调工作，其他有关部门应当按照各自职责，做好促进边境地区高质量发展相关工作。
依明示要求办理
-/
def check_03e33d7493e5_7 : Rule := ⟨"旗县级以上人民政府发展改革部门负责本行政区域内促进边境地区高质量发展的组织协调工作，其他有关部门", .instruction, "按照各自职责", "做好促进边境地区高质量发展相关工作"⟩
theorem rule_03e33d7493e5_7 (e : Evidence) :
    review check_03e33d7493e5_7 e = .missing ↔ gap check_03e33d7493e5_7 e :=
  gap_iff check_03e33d7493e5_7 e
example : tests check_03e33d7493e5_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第八条（节选）　国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织应当按照各自职责，发挥自身优势，
依明示要求办理
-/
def check_930d1af38599_8 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织", .instruction, "按照各自职责", "发挥自身优势"⟩
theorem rule_930d1af38599_8 (e : Evidence) :
    review check_930d1af38599_8 e = .missing ↔ gap check_930d1af38599_8 e :=
  gap_iff check_930d1af38599_8 e
example : tests check_930d1af38599_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文节选
第五条（节选）　各级工会组织应当按照《中华人民共和国工会法》等法律法规的规定督促公司建立职工董事、职工监事制度，支持和帮助公司职工董事、职工监事依法履行职责。
依明示要求办理
-/
def check_71d722be9832_5 : Rule := ⟨"各级工会组织", .instruction, "按照《中华人民共和国工会法》等法律法规的规定督促公司建立职工董事、职工监事制度", "支持和帮助公司职工董事、职工监事依法履行职责"⟩
theorem rule_71d722be9832_5 (e : Evidence) :
    review check_71d722be9832_5 e = .missing ↔ gap check_71d722be9832_5 e :=
  gap_iff check_71d722be9832_5 e
example : tests check_71d722be9832_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第二十二条（节选）　交通运输主管部门应当按照国家和自治区有关标准规范，建立公路养护巡查制度，
依明示要求办理
-/
def check_4efbf2d4673e_22 : Rule := ⟨"交通运输主管部门", .instruction, "按照国家和自治区有关标准规范", "建立公路养护巡查制度"⟩
theorem rule_4efbf2d4673e_22 (e : Evidence) :
    review check_4efbf2d4673e_22 e = .missing ↔ gap check_4efbf2d4673e_22 e :=
  gap_iff check_4efbf2d4673e_22 e
example : tests check_4efbf2d4673e_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第三十九条（节选）　旗县级以上人民政府卫生健康、医疗保障等部门应当按照各自职责，完善基层用药管理制度和基本医疗保险用药报销政策，
依明示要求办理
-/
def check_91f81fe3da07_39 : Rule := ⟨"旗县级以上人民政府卫生健康、医疗保障等部门", .instruction, "按照各自职责", "完善基层用药管理制度和基本医疗保险用药报销政策"⟩
theorem rule_91f81fe3da07_39 (e : Evidence) :
    review check_91f81fe3da07_39 e = .missing ↔ gap check_91f81fe3da07_39 e :=
  gap_iff check_91f81fe3da07_39 e
example : tests check_91f81fe3da07_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第十五条（节选）　农村牧区公路建设应当根据经济社会发展、自然地理条件、草原湿地保护和公路功能需求等实际情况，合理确定技术等级。
根据实际情况办理
-/
def check_96b796410faf_15 : Rule := ⟨"农村牧区公路建设", .circumstance, "根据经济社会发展、自然地理条件、草原湿地保护和公路功能需求等实际情况", "合理确定技术等级"⟩
theorem rule_96b796410faf_15 (e : Evidence) :
    review check_96b796410faf_15 e = .missing ↔ gap check_96b796410faf_15 e :=
  gap_iff check_96b796410faf_15 e
example : tests check_96b796410faf_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第十七条（节选）　国防动员潜力统计调查应当按照国家的统计标准，使用统一的指标体系和软件系统。
依明示要求办理
-/
def check_12c85ed2d521_17 : Rule := ⟨"国防动员潜力统计调查", .instruction, "按照国家的统计标准", "使用统一的指标体系和软件系统"⟩
theorem rule_12c85ed2d521_17 (e : Evidence) :
    review check_12c85ed2d521_17 e = .missing ↔ gap check_12c85ed2d521_17 e :=
  gap_iff check_12c85ed2d521_17 e
example : tests check_12c85ed2d521_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第三十二条（节选）　自治区人民政府水行政、自然资源、生态环境等部门应当按照各自职责，统筹建设地下水监测网络，
依明示要求办理
-/
def check_68fb8c479f28_32 : Rule := ⟨"自治区人民政府水行政、自然资源、生态环境等部门", .instruction, "按照各自职责", "统筹建设地下水监测网络"⟩
theorem rule_68fb8c479f28_32 (e : Evidence) :
    review check_68fb8c479f28_32 e = .missing ↔ gap check_68fb8c479f28_32 e :=
  gap_iff check_68fb8c479f28_32 e
example : tests check_68fb8c479f28_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第三十六条（节选）　农村牧区生活垃圾分类应当根据当地特点，合理确定分类方法，
根据实际情况办理
-/
def check_e14b1fca1121_36 : Rule := ⟨"农村牧区生活垃圾分类", .circumstance, "根据当地特点", "合理确定分类方法"⟩
theorem rule_e14b1fca1121_36 (e : Evidence) :
    review check_e14b1fca1121_36 e = .missing ↔ gap check_e14b1fca1121_36 e :=
  gap_iff check_e14b1fca1121_36 e
example : tests check_e14b1fca1121_36 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第二十九条（节选）　城市、旗县、镇人民政府应当根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划、主体功能区规划，制定近期建设规划，
依明示要求办理
-/
def check_cb61adabdd67_29 : Rule := ⟨"城市、旗县、镇人民政府", .instruction, "根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划、主体功能区规划", "制定近期建设规划"⟩
theorem rule_cb61adabdd67_29 (e : Evidence) :
    review check_cb61adabdd67_29 e = .missing ↔ gap check_cb61adabdd67_29 e :=
  gap_iff check_cb61adabdd67_29 e
example : tests check_cb61adabdd67_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第三十二条（节选）　供热单位应当根据热用户的分布状况，设立方便热用户交费的收费点。
根据实际情况办理
-/
def check_bf8296c44935_32 : Rule := ⟨"供热单位", .circumstance, "根据热用户的分布状况", "设立方便热用户交费的收费点"⟩
theorem rule_bf8296c44935_32 (e : Evidence) :
    review check_bf8296c44935_32 e = .missing ↔ gap check_bf8296c44935_32 e :=
  gap_iff check_bf8296c44935_32 e
example : tests check_bf8296c44935_32 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区基层综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3
原文节选
第七条（节选）　苏木乡镇人民政府和街道办事处应当根据辖区的区域面积、人口数量、执法需求等状况，合理配备执法人员，
根据实际情况办理
-/
def check_498c1b783817_7 : Rule := ⟨"苏木乡镇人民政府和街道办事处", .circumstance, "根据辖区的区域面积、人口数量、执法需求等状况", "合理配备执法人员"⟩
theorem rule_498c1b783817_7 (e : Evidence) :
    review check_498c1b783817_7 e = .missing ↔ gap check_498c1b783817_7 e :=
  gap_iff check_498c1b783817_7 e
example : tests check_498c1b783817_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第十七条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当按照国家规定，设置大气污染物排放口及其标志。
依明示要求办理
-/
def check_d4b55fb3a4a9_17 : Rule := ⟨"向大气排放污染物的企业事业单位和其他生产经营者，", .instruction, "按照国家规定", "设置大气污染物排放口及其标志"⟩
theorem rule_d4b55fb3a4a9_17 (e : Evidence) :
    review check_d4b55fb3a4a9_17 e = .missing ↔ gap check_d4b55fb3a4a9_17 e :=
  gap_iff check_d4b55fb3a4a9_17 e
example : tests check_d4b55fb3a4a9_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第五十八条（节选）　对开采过的露天矿山，应当根据矿山的实际情况，及时采取边坡修复、土壤改良、植物配植等措施，
根据实际情况办理
-/
def check_d4b55fb3a4a9_58 : Rule := ⟨"对开采过的露天矿山，", .circumstance, "根据矿山的实际情况", "及时采取边坡修复、土壤改良、植物配植等措施"⟩
theorem rule_d4b55fb3a4a9_58 (e : Evidence) :
    review check_d4b55fb3a4a9_58 e = .missing ↔ gap check_d4b55fb3a4a9_58 e :=
  gap_iff check_d4b55fb3a4a9_58 e
example : tests check_d4b55fb3a4a9_58 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第九条（节选）　编制国土空间规划应当按照国民经济和社会发展规划提出的国土空间开发保护要求，科学有序统筹布局农牧、生态、城镇等功能空间，
依明示要求办理
-/
def check_6e04ed47fe64_9 : Rule := ⟨"编制国土空间规划", .instruction, "按照国民经济和社会发展规划提出的国土空间开发保护要求", "科学有序统筹布局农牧、生态、城镇等功能空间"⟩
theorem rule_6e04ed47fe64_9 (e : Evidence) :
    review check_6e04ed47fe64_9 e = .missing ↔ gap check_6e04ed47fe64_9 e :=
  gap_iff check_6e04ed47fe64_9 e
example : tests check_6e04ed47fe64_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第二十一条（节选）　开发荒山、荒地、荒滩应当依照国家和自治区有关规定，进行科学论证和评估，
依明示要求办理
-/
def check_6e04ed47fe64_21 : Rule := ⟨"开发荒山、荒地、荒滩", .instruction, "依照国家和自治区有关规定", "进行科学论证和评估"⟩
theorem rule_6e04ed47fe64_21 (e : Evidence) :
    review check_6e04ed47fe64_21 e = .missing ↔ gap check_6e04ed47fe64_21 e :=
  gap_iff check_6e04ed47fe64_21 e
example : tests check_6e04ed47fe64_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第四十八条（节选）　停车场应当按照无障碍设施工程建设标准，设置无障碍停车位，
依明示要求办理
-/
def check_19b0aed66228_48 : Rule := ⟨"停车场", .instruction, "按照无障碍设施工程建设标准", "设置无障碍停车位"⟩
theorem rule_19b0aed66228_48 (e : Evidence) :
    review check_19b0aed66228_48 e = .missing ↔ gap check_19b0aed66228_48 e :=
  gap_iff check_19b0aed66228_48 e
example : tests check_19b0aed66228_48 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第三十条（节选）　新建、改建、扩建的城市道路，应当根据公共交通发展规划，设置公交专用车道和港湾式停靠站。
依明示要求办理
-/
def check_01492ff1935c_30 : Rule := ⟨"新建、改建、扩建的城市道路，", .instruction, "根据公共交通发展规划", "设置公交专用车道和港湾式停靠站"⟩
theorem rule_01492ff1935c_30 (e : Evidence) :
    review check_01492ff1935c_30 e = .missing ↔ gap check_01492ff1935c_30 e :=
  gap_iff check_01492ff1935c_30 e
example : tests check_01492ff1935c_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第二十条（节选）　盟市、旗县应当结合本地区实际，确定重点防洪地区和对象。
结合特定情况办理
-/
def check_0f110ce352aa_20 : Rule := ⟨"盟市、旗县", .consider, "结合本地区实际", "确定重点防洪地区和对象"⟩
theorem rule_0f110ce352aa_20 (e : Evidence) :
    review check_0f110ce352aa_20 e = .missing ↔ gap check_0f110ce352aa_20 e :=
  gap_iff check_0f110ce352aa_20 e
example : tests check_0f110ce352aa_20 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第九条（节选）　采矿权人应当按照国家和自治区有关规定，履行绿色矿山建设义务。
依明示要求办理
-/
def check_ef5c8663406c_9 : Rule := ⟨"采矿权人", .instruction, "按照国家和自治区有关规定", "履行绿色矿山建设义务"⟩
theorem rule_ef5c8663406c_9 (e : Evidence) :
    review check_ef5c8663406c_9 e = .missing ↔ gap check_ef5c8663406c_9 e :=
  gap_iff check_ef5c8663406c_9 e
example : tests check_ef5c8663406c_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第七条（节选）　国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织应当按照各自职责，发挥自身优势，
依明示要求办理
-/
def check_32c322bcd58d_7 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织", .instruction, "按照各自职责", "发挥自身优势"⟩
theorem rule_32c322bcd58d_7 (e : Evidence) :
    review check_32c322bcd58d_7 e = .missing ↔ gap check_32c322bcd58d_7 e :=
  gap_iff check_32c322bcd58d_7 e
example : tests check_32c322bcd58d_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第四十六条（节选）　旗县级以上人民政府应当根据水污染防治规划和上级人民政府批准的水污染物排放总量控制计划，制定实施本行政区域内的水污染物排放总量控制实施方案。
依明示要求办理
-/
def check_32c322bcd58d_46 : Rule := ⟨"旗县级以上人民政府", .instruction, "根据水污染防治规划和上级人民政府批准的水污染物排放总量控制计划", "制定实施本行政区域内的水污染物排放总量控制实施方案"⟩
theorem rule_32c322bcd58d_46 (e : Evidence) :
    review check_32c322bcd58d_46 e = .missing ↔ gap check_32c322bcd58d_46 e :=
  gap_iff check_32c322bcd58d_46 e
example : tests check_32c322bcd58d_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第二十六条（节选）　需回地方接续治疗的退回人员，原征集地人民政府应当按照国家有关规定，安排有关医疗机构予以优先收治；
依明示要求办理
-/
def check_d6f02c8458f9_26 : Rule := ⟨"需回地方接续治疗的退回人员，原征集地人民政府", .instruction, "按照国家有关规定", "安排有关医疗机构予以优先收治"⟩
theorem rule_d6f02c8458f9_26 (e : Evidence) :
    review check_d6f02c8458f9_26 e = .missing ↔ gap check_d6f02c8458f9_26 e :=
  gap_iff check_d6f02c8458f9_26 e
example : tests check_d6f02c8458f9_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第五十二条（节选）　自治区普通高等教育应当根据建设社会主义现代化强国的需要，科学制定发展规划，
根据实际情况办理
-/
def check_b3f9693070ff_52 : Rule := ⟨"自治区普通高等教育", .circumstance, "根据建设社会主义现代化强国的需要", "科学制定发展规划"⟩
theorem rule_b3f9693070ff_52 (e : Evidence) :
    review check_b3f9693070ff_52 e = .missing ↔ gap check_b3f9693070ff_52 e :=
  gap_iff check_b3f9693070ff_52 e
example : tests check_b3f9693070ff_52 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第三十五条（节选）　旗县级以上人民政府及其有关部门，应当按照重点治理工作方案要求，建立健全综合整治工作机制和查处协调联动机制，
依明示要求办理
-/
def check_65c2a0754ffb_35 : Rule := ⟨"旗县级以上人民政府及其有关部门，", .instruction, "按照重点治理工作方案要求", "建立健全综合整治工作机制和查处协调联动机制"⟩
theorem rule_65c2a0754ffb_35 (e : Evidence) :
    review check_65c2a0754ffb_35 e = .missing ↔ gap check_65c2a0754ffb_35 e :=
  gap_iff check_65c2a0754ffb_35 e
example : tests check_65c2a0754ffb_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第三十八条（节选）　档案馆应当根据经济社会发展和工作需要，加强对档案的研究整理，
根据实际情况办理
-/
def check_83290b3f8b79_38 : Rule := ⟨"档案馆", .circumstance, "根据经济社会发展和工作需要", "加强对档案的研究整理"⟩
theorem rule_83290b3f8b79_38 (e : Evidence) :
    review check_83290b3f8b79_38 e = .missing ↔ gap check_83290b3f8b79_38 e :=
  gap_iff check_83290b3f8b79_38 e
example : tests check_83290b3f8b79_38 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第十七条（节选）　有关部门应当按照职责分工，配合气象主管机构做好人工影响天气的有关工作。
依明示要求办理
-/
def check_eb56db333575_17 : Rule := ⟨"有关部门", .instruction, "按照职责分工", "配合气象主管机构做好人工影响天气的有关工作"⟩
theorem rule_eb56db333575_17 (e : Evidence) :
    review check_eb56db333575_17 e = .missing ↔ gap check_eb56db333575_17 e :=
  gap_iff check_eb56db333575_17 e
example : tests check_eb56db333575_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第二十一条（节选）　自治区人民政府水行政、生态环境等部门应当按照各自职责，统筹建设河湖监测站网，
依明示要求办理
-/
def check_9e9a8bd937d9_21 : Rule := ⟨"自治区人民政府水行政、生态环境等部门", .instruction, "按照各自职责", "统筹建设河湖监测站网"⟩
theorem rule_9e9a8bd937d9_21 (e : Evidence) :
    review check_9e9a8bd937d9_21 e = .missing ↔ gap check_9e9a8bd937d9_21 e :=
  gap_iff check_9e9a8bd937d9_21 e
example : tests check_9e9a8bd937d9_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第十六条（节选）　公安、民政、人力资源和社会保障、信访等部门应当按照各自职责，加强对流动人员、灵活就业人员、失业人员、农村牧区留守人员和信访人的法治宣传教育，
依明示要求办理
-/
def check_b811b8fb2bad_16 : Rule := ⟨"公安、民政、人力资源和社会保障、信访等部门", .instruction, "按照各自职责", "加强对流动人员、灵活就业人员、失业人员、农村牧区留守人员和信访人的法治宣传教育"⟩
theorem rule_b811b8fb2bad_16 (e : Evidence) :
    review check_b811b8fb2bad_16 e = .missing ↔ gap check_b811b8fb2bad_16 e :=
  gap_iff check_b811b8fb2bad_16 e
example : tests check_b811b8fb2bad_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第三十五条（节选）　利用自建房屋、住宅从事家庭生产加工、农家乐、牧家乐、民宿等经营活动的，应当按照国家相关技术标准，配置消防设施、器材，
依明示要求办理
-/
def check_f1006d1b24f5_35 : Rule := ⟨"利用自建房屋、住宅从事家庭生产加工、农家乐、牧家乐、民宿等经营活动的，", .instruction, "按照国家相关技术标准", "配置消防设施、器材"⟩
theorem rule_f1006d1b24f5_35 (e : Evidence) :
    review check_f1006d1b24f5_35 e = .missing ↔ gap check_f1006d1b24f5_35 e :=
  gap_iff check_f1006d1b24f5_35 e
example : tests check_f1006d1b24f5_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第四十条（节选）　人员密集场所室内外装修、装饰，应当按照消防技术标准的要求，使用不燃、难燃材料。
依明示要求办理
-/
def check_f1006d1b24f5_40 : Rule := ⟨"人员密集场所室内外装修、装饰，", .instruction, "按照消防技术标准的要求", "使用不燃、难燃材料"⟩
theorem rule_f1006d1b24f5_40 (e : Evidence) :
    review check_f1006d1b24f5_40 e = .missing ↔ gap check_f1006d1b24f5_40 e :=
  gap_iff check_f1006d1b24f5_40 e
example : tests check_f1006d1b24f5_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第十三条（节选）　湿地保护规划应当根据湿地类型、分布状况、生态功能和水资源、生物多样性状况，明确湿地保护的目标任务、总体布局、保护修复重点和保障措施等内容。
根据实际情况办理
-/
def check_a1bf5b9fc344_13 : Rule := ⟨"湿地保护规划", .circumstance, "根据湿地类型、分布状况、生态功能和水资源、生物多样性状况", "明确湿地保护的目标任务、总体布局、保护修复重点和保障措施等内容"⟩
theorem rule_a1bf5b9fc344_13 (e : Evidence) :
    review check_a1bf5b9fc344_13 e = .missing ↔ gap check_a1bf5b9fc344_13 e :=
  gap_iff check_a1bf5b9fc344_13 e
example : tests check_a1bf5b9fc344_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第二十七条（节选）　客运索道、大型游乐设施的运营使用单位，应当结合本单位的实际情况，配备相应数量的营救装备和急救物品。
结合特定情况办理
-/
def check_9e1afc177b30_27 : Rule := ⟨"客运索道、大型游乐设施的运营使用单位，", .consider, "结合本单位的实际情况", "配备相应数量的营救装备和急救物品"⟩
theorem rule_9e1afc177b30_27 (e : Evidence) :
    review check_9e1afc177b30_27 e = .missing ↔ gap check_9e1afc177b30_27 e :=
  gap_iff check_9e1afc177b30_27 e
example : tests check_9e1afc177b30_27 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第五条（节选）　国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织应当按照属地管理、分级负责、谁主管谁负责的原则，落实矛盾纠纷化解工作责任，
依明示要求办理
-/
def check_e2f459ca545e_5 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织", .instruction, "按照属地管理、分级负责、谁主管谁负责的原则", "落实矛盾纠纷化解工作责任"⟩
theorem rule_e2f459ca545e_5 (e : Evidence) :
    review check_e2f459ca545e_5 e = .missing ↔ gap check_e2f459ca545e_5 e :=
  gap_iff check_e2f459ca545e_5 e
example : tests check_e2f459ca545e_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第六条（节选）　国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织应当按照各自职责，加强法治宣传教育，
依明示要求办理
-/
def check_e2f459ca545e_6 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织", .instruction, "按照各自职责", "加强法治宣传教育"⟩
theorem rule_e2f459ca545e_6 (e : Evidence) :
    review check_e2f459ca545e_6 e = .missing ↔ gap check_e2f459ca545e_6 e :=
  gap_iff check_e2f459ca545e_6 e
example : tests check_e2f459ca545e_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第十六条（节选）　工会、共青团、妇联、工商联、残联、法学会、消费者协会和行业协会等应当根据职能职责，发挥各自优势，
依明示要求办理
-/
def check_e2f459ca545e_16 : Rule := ⟨"工会、共青团、妇联、工商联、残联、法学会、消费者协会和行业协会等", .instruction, "根据职能职责", "发挥各自优势"⟩
theorem rule_e2f459ca545e_16 (e : Evidence) :
    review check_e2f459ca545e_16 e = .missing ↔ gap check_e2f459ca545e_16 e :=
  gap_iff check_e2f459ca545e_16 e
example : tests check_e2f459ca545e_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第十条（节选）　自治区人民政府和盟行政公署、设区的市人民政府应当根据国家战略和地方发展需求统筹科学技术计划布局，完善科学技术计划统筹协调机制，
根据实际情况办理
-/
def check_455e1f8db19a_10 : Rule := ⟨"自治区人民政府和盟行政公署、设区的市人民政府", .circumstance, "根据国家战略和地方发展需求统筹科学技术计划布局", "完善科学技术计划统筹协调机制"⟩
theorem rule_455e1f8db19a_10 (e : Evidence) :
    review check_455e1f8db19a_10 e = .missing ↔ gap check_455e1f8db19a_10 e :=
  gap_iff check_455e1f8db19a_10 e
example : tests check_455e1f8db19a_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第二十一条（节选）　安全生产领域应当按照分级负责、属地管理的原则，严格落实领导干部安全生产责任制；
依明示要求办理
-/
def check_18b607b76238_21 : Rule := ⟨"安全生产领域", .instruction, "按照分级负责、属地管理的原则", "严格落实领导干部安全生产责任制"⟩
theorem rule_18b607b76238_21 (e : Evidence) :
    review check_18b607b76238_21 e = .missing ↔ gap check_18b607b76238_21 e :=
  gap_iff check_18b607b76238_21 e
example : tests check_18b607b76238_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第十八条（节选）　旗县级以上人民政府应当根据草原监测预警结果，及时采取有效应对措施，
根据实际情况办理
-/
def check_0a9b6a3c3d84_18 : Rule := ⟨"旗县级以上人民政府", .circumstance, "根据草原监测预警结果", "及时采取有效应对措施"⟩
theorem rule_0a9b6a3c3d84_18 (e : Evidence) :
    review check_0a9b6a3c3d84_18 e = .missing ↔ gap check_0a9b6a3c3d84_18 e :=
  gap_iff check_0a9b6a3c3d84_18 e
example : tests check_0a9b6a3c3d84_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第五十八条（节选）　旗县级以上人民政府公安、自然资源、生态环境、住房城乡建设、水行政、农牧、文化和旅游、应急管理、市场监督管理等部门应当按照各自职责，配合草原行政主管部门加强对草原保护、修复、利用等工作的监督检查，
依明示要求办理
-/
def check_0a9b6a3c3d84_58 : Rule := ⟨"旗县级以上人民政府公安、自然资源、生态环境、住房城乡建设、水行政、农牧、文化和旅游、应急管理、市场监督管理等部门", .instruction, "按照各自职责", "配合草原行政主管部门加强对草原保护、修复、利用等工作的监督检查"⟩
theorem rule_0a9b6a3c3d84_58 (e : Evidence) :
    review check_0a9b6a3c3d84_58 e = .missing ↔ gap check_0a9b6a3c3d84_58 e :=
  gap_iff check_0a9b6a3c3d84_58 e
example : tests check_0a9b6a3c3d84_58 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第四十一条（节选）　自治区人民政府、盟行政公署、设区的市人民政府应当按照一队多用、专职与兼职相结合的原则，建立地震灾害紧急救援队伍，
依明示要求办理
-/
def check_92768b507d8b_41 : Rule := ⟨"自治区人民政府、盟行政公署、设区的市人民政府", .instruction, "按照一队多用、专职与兼职相结合的原则", "建立地震灾害紧急救援队伍"⟩
theorem rule_92768b507d8b_41 (e : Evidence) :
    review check_92768b507d8b_41 e = .missing ↔ gap check_92768b507d8b_41 e :=
  gap_iff check_92768b507d8b_41 e
example : tests check_92768b507d8b_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第五十条（节选）　旗县级以上人民政府住房和城乡建设、交通、铁路、水利、电力、地震等有关部门应当按照职责分工，加强对工程建设强制性标准、抗震设防要求执行情况和地震安全性评价工作的监督检查。
依明示要求办理
-/
def check_92768b507d8b_50 : Rule := ⟨"旗县级以上人民政府住房和城乡建设、交通、铁路、水利、电力、地震等有关部门", .instruction, "按照职责分工", "加强对工程建设强制性标准、抗震设防要求执行情况和地震安全性评价工作的监督检查"⟩
theorem rule_92768b507d8b_50 (e : Evidence) :
    review check_92768b507d8b_50 e = .missing ↔ gap check_92768b507d8b_50 e :=
  gap_iff check_92768b507d8b_50 e
example : tests check_92768b507d8b_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第六条（节选）　胡杨林所在地旗县级以上人民政府财政、生态环境、自然资源、农牧、水行政、公安、应急管理、交通运输、文化和旅游等部门应当按照各自职责，做好胡杨林保护和管理的相关工作。
依明示要求办理
-/
def check_8a02c131fe2b_6 : Rule := ⟨"胡杨林所在地旗县级以上人民政府财政、生态环境、自然资源、农牧、水行政、公安、应急管理、交通运输、文化和旅游等部门", .instruction, "按照各自职责", "做好胡杨林保护和管理的相关工作"⟩
theorem rule_8a02c131fe2b_6 (e : Evidence) :
    review check_8a02c131fe2b_6 e = .missing ↔ gap check_8a02c131fe2b_6 e :=
  gap_iff check_8a02c131fe2b_6 e
example : tests check_8a02c131fe2b_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
