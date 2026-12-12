import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第四条（节选）　企业实行民主管理，应当坚持有利于维护职工合法权益、有利于企业和谐和可持续发展的原则，
并列原则核对
-/
def check_441b8cf717e2_4 : Rule := ⟨.principles, "企业实行民主管理，", "坚持", "有利于维护职工合法权益", ["有利于企业和谐和可持续发展"]⟩
theorem rule_441b8cf717e2_4 (e : Evidence) :
    review check_441b8cf717e2_4 e = .unmet ↔ gap check_441b8cf717e2_4 e :=
  gap_iff check_441b8cf717e2_4 e
example : tests check_441b8cf717e2_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第三十八条（节选）　企业实行厂务公开应当遵守法律、法规以及国家和省其他有关规定，
规定要求核对
-/
def check_441b8cf717e2_38 : Rule := ⟨.provisions, "企业实行厂务公开", "遵守", "法律、法规以及国家和省其他有关规定", []⟩
theorem rule_441b8cf717e2_38 (e : Evidence) :
    review check_441b8cf717e2_38 e = .unmet ↔ gap check_441b8cf717e2_38 e :=
  gap_iff check_441b8cf717e2_38 e
example : tests check_441b8cf717e2_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第二十九条（节选）　新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、交通运输设施、城乡道路、残疾人集中就业场所等，应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_1f90cda263ef_29 : Rule := ⟨.technical, "新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、交通运输设施、城乡道路、残疾人集中就业场所等，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_1f90cda263ef_29 (e : Evidence) :
    review check_1f90cda263ef_29 e = .unmet ↔ gap check_1f90cda263ef_29 e :=
  gap_iff check_1f90cda263ef_29 e
example : tests check_1f90cda263ef_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第二十条（节选）　停车泊位设置应当符合国家标准和设计规范，
标准规范核对
-/
def check_097c51d32d21_20 : Rule := ⟨.technical, "停车泊位设置", "符合", "国家标准和设计规范", []⟩
theorem rule_097c51d32d21_20 (e : Evidence) :
    review check_097c51d32d21_20 e = .unmet ↔ gap check_097c51d32d21_20 e :=
  gap_iff check_097c51d32d21_20 e
example : tests check_097c51d32d21_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
原文节选
第六条（节选）　公民在公共场所活动，应当遵守国家法律、法规和各项规章制度，
规定要求核对
-/
def check_36bd767f9057_6 : Rule := ⟨.provisions, "公民在公共场所活动，", "遵守", "国家法律、法规和各项规章制度", []⟩
theorem rule_36bd767f9057_6 (e : Evidence) :
    review check_36bd767f9057_6 e = .unmet ↔ gap check_36bd767f9057_6 e :=
  gap_iff check_36bd767f9057_6 e
example : tests check_36bd767f9057_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第二条（节选）　凡在本市行政区域内举行集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》、《山东省实施〈中华人民共和国集会游行示威法〉办法》和本规定。
规定要求核对
-/
def check_e679374f2202_2 : Rule := ⟨.provisions, "凡在本市行政区域内举行集会、游行、示威，", "遵守", "《中华人民共和国集会游行示威法》、《山东省实施〈中华人民共和国集会游行示威法〉办法》和本规定", []⟩
theorem rule_e679374f2202_2 (e : Evidence) :
    review check_e679374f2202_2 e = .unmet ↔ gap check_e679374f2202_2 e :=
  gap_iff check_e679374f2202_2 e
example : tests check_e679374f2202_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第十二条（节选）　各级各类农村成人学校和培训机构教师与学生的比例和师资条件应当符合国家和省的规定。
规定要求核对
-/
def check_90ac9de26bfd_12 : Rule := ⟨.provisions, "各级各类农村成人学校和培训机构教师与学生的比例和师资条件", "符合", "国家和省的规定", []⟩
theorem rule_90ac9de26bfd_12 (e : Evidence) :
    review check_90ac9de26bfd_12 e = .unmet ↔ gap check_90ac9de26bfd_12 e :=
  gap_iff check_90ac9de26bfd_12 e
example : tests check_90ac9de26bfd_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第九条（节选）　经营者开展预付卡经营活动应当遵守相关法律、法规规定，
规定要求核对
-/
def check_d69e5555fb81_9 : Rule := ⟨.provisions, "经营者开展预付卡经营活动", "遵守", "相关法律、法规规定", []⟩
theorem rule_d69e5555fb81_9 (e : Evidence) :
    review check_d69e5555fb81_9 e = .unmet ↔ gap check_d69e5555fb81_9 e :=
  gap_iff check_d69e5555fb81_9 e
example : tests check_d69e5555fb81_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第三条（节选）　历史文化名城保护应当遵循保护优先、科学规划、依法管理、合理利用的原则，
并列原则核对
-/
def check_bf198918c95b_3 : Rule := ⟨.principles, "历史文化名城保护", "遵循", "保护优先", ["科学规划", "依法管理", "合理利用"]⟩
theorem rule_bf198918c95b_3 (e : Evidence) :
    review check_bf198918c95b_3 e = .unmet ↔ gap check_bf198918c95b_3 e :=
  gap_iff check_bf198918c95b_3 e
example : tests check_bf198918c95b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第四十六条（节选）　利用历史文化名镇、名村和历史文化街区、传统风貌区开发旅游资源，应当符合法律、法规和历史文化名城保护规划的相关要求，
规定要求核对
-/
def check_bf198918c95b_46 : Rule := ⟨.provisions, "利用历史文化名镇、名村和历史文化街区、传统风貌区开发旅游资源，", "符合", "法律、法规和历史文化名城保护规划的相关要求", []⟩
theorem rule_bf198918c95b_46 (e : Evidence) :
    review check_bf198918c95b_46 e = .unmet ↔ gap check_bf198918c95b_46 e :=
  gap_iff check_bf198918c95b_46 e
example : tests check_bf198918c95b_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第五条（节选）　名泉保护工作应当坚持依法保泉、科学保泉、生态保泉、精准保泉的原则，
并列原则核对
-/
def check_c423a8a4710f_5 : Rule := ⟨.principles, "名泉保护工作", "坚持", "依法保泉", ["科学保泉", "生态保泉", "精准保泉"]⟩
theorem rule_c423a8a4710f_5 (e : Evidence) :
    review check_c423a8a4710f_5 e = .unmet ↔ gap check_c423a8a4710f_5 e :=
  gap_iff check_c423a8a4710f_5 e
example : tests check_c423a8a4710f_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_e171b07aa5df_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_e171b07aa5df_3 (e : Evidence) :
    review check_e171b07aa5df_3 e = .unmet ↔ gap check_e171b07aa5df_3 e :=
  gap_iff check_e171b07aa5df_3 e
example : tests check_e171b07aa5df_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第二十八条（节选）　城市供水管道和设备应当符合保障水质安全的要求。
规定要求核对
-/
def check_9af1d8333214_28 : Rule := ⟨.provisions, "城市供水管道和设备", "符合", "保障水质安全的要求", []⟩
theorem rule_9af1d8333214_28 (e : Evidence) :
    review check_9af1d8333214_28 e = .unmet ↔ gap check_9af1d8333214_28 e :=
  gap_iff check_9af1d8333214_28 e
example : tests check_9af1d8333214_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第四条（节选）　城市公共交通发展应当遵循政府主导、统筹规划、优先发展、安全便捷、节能环保、服务群众的原则。
并列原则核对
-/
def check_480ef3e46de0_4 : Rule := ⟨.principles, "城市公共交通发展", "遵循", "政府主导", ["统筹规划", "优先发展", "安全便捷", "节能环保", "服务群众"]⟩
theorem rule_480ef3e46de0_4 (e : Evidence) :
    review check_480ef3e46de0_4 e = .unmet ↔ gap check_480ef3e46de0_4 e :=
  gap_iff check_480ef3e46de0_4 e
example : tests check_480ef3e46de0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第八条（节选）　向城建档案管理机构移交的城建档案应当符合国家档案案卷标准。
标准规范核对
-/
def check_5c7b1c73ca37_8 : Rule := ⟨.technical, "向城建档案管理机构移交的城建档案", "符合", "国家档案案卷标准", []⟩
theorem rule_5c7b1c73ca37_8 (e : Evidence) :
    review check_5c7b1c73ca37_8 e = .unmet ↔ gap check_5c7b1c73ca37_8 e :=
  gap_iff check_5c7b1c73ca37_8 e
example : tests check_5c7b1c73ca37_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第二十八条（节选）　城市更新项目应当符合现行的规划建设标准和规范。
规定要求核对
-/
def check_ee104240cedd_28 : Rule := ⟨.provisions, "城市更新项目", "符合", "现行的规划建设标准和规范", []⟩
theorem rule_ee104240cedd_28 (e : Evidence) :
    review check_ee104240cedd_28 e = .unmet ↔ gap check_ee104240cedd_28 e :=
  gap_iff check_ee104240cedd_28 e
example : tests check_ee104240cedd_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第三十七条（节选）　城市更新项目应当符合有关消防安全法律法规和消防技术标准要求。
规定要求核对
-/
def check_ee104240cedd_37 : Rule := ⟨.provisions, "城市更新项目", "符合", "有关消防安全法律法规和消防技术标准要求", []⟩
theorem rule_ee104240cedd_37 (e : Evidence) :
    review check_ee104240cedd_37 e = .unmet ↔ gap check_ee104240cedd_37 e :=
  gap_iff check_ee104240cedd_37 e
example : tests check_ee104240cedd_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第三条（节选）　城市轨道交通属于公益性公用事业，应当遵循政府主导、统筹规划、优先保泉、规范高效、安全便捷的原则。
并列原则核对
-/
def check_43b306a64e48_3 : Rule := ⟨.principles, "城市轨道交通属于公益性公用事业，", "遵循", "政府主导", ["统筹规划", "优先保泉", "规范高效", "安全便捷"]⟩
theorem rule_43b306a64e48_3 (e : Evidence) :
    review check_43b306a64e48_3 e = .unmet ↔ gap check_43b306a64e48_3 e :=
  gap_iff check_43b306a64e48_3 e
example : tests check_43b306a64e48_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第八条（节选）　公民、法人和其他组织应当遵守城市轨道交通管理规定，
规定要求核对
-/
def check_43b306a64e48_8 : Rule := ⟨.provisions, "公民、法人和其他组织", "遵守", "城市轨道交通管理规定", []⟩
theorem rule_43b306a64e48_8 (e : Evidence) :
    review check_43b306a64e48_8 e = .unmet ↔ gap check_43b306a64e48_8 e :=
  gap_iff check_43b306a64e48_8 e
example : tests check_43b306a64e48_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第九条（节选）　城市轨道交通规划应当符合名泉保护总体规划。
规划方案核对
-/
def check_43b306a64e48_9 : Rule := ⟨.planning, "城市轨道交通规划", "符合", "名泉保护总体规划", []⟩
theorem rule_43b306a64e48_9 (e : Evidence) :
    review check_43b306a64e48_9 e = .unmet ↔ gap check_43b306a64e48_9 e :=
  gap_iff check_43b306a64e48_9 e
example : tests check_43b306a64e48_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第十二条（节选）　新建、扩建、改建城市集中供热工程，必须符合城市集中供热规划。
规划方案核对
-/
def check_85792f03d51e_12 : Rule := ⟨.planning, "新建、扩建、改建城市集中供热工程，", "符合", "城市集中供热规划", []⟩
theorem rule_85792f03d51e_12 (e : Evidence) :
    review check_85792f03d51e_12 e = .unmet ↔ gap check_85792f03d51e_12 e :=
  gap_iff check_85792f03d51e_12 e
example : tests check_85792f03d51e_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第十四条（节选）　城市集中供用热工程的设计、施工、监理，应当符合国家有关技术标准和规范，
规定要求核对
-/
def check_85792f03d51e_14 : Rule := ⟨.provisions, "城市集中供用热工程的设计、施工、监理，", "符合", "国家有关技术标准和规范", []⟩
theorem rule_85792f03d51e_14 (e : Evidence) :
    review check_85792f03d51e_14 e = .unmet ↔ gap check_85792f03d51e_14 e :=
  gap_iff check_85792f03d51e_14 e
example : tests check_85792f03d51e_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第二十三条（节选）　供热单位供热运行中的供热参数、热用户室温合格率和运行事故率应当符合国家规定的标准。
标准规范核对
-/
def check_85792f03d51e_23 : Rule := ⟨.technical, "供热单位供热运行中的供热参数、热用户室温合格率和运行事故率", "符合", "国家规定的标准", []⟩
theorem rule_85792f03d51e_23 (e : Evidence) :
    review check_85792f03d51e_23 e = .unmet ↔ gap check_85792f03d51e_23 e :=
  gap_iff check_85792f03d51e_23 e
example : tests check_85792f03d51e_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第三条（节选）　大气污染防治应当坚持源头控制、防治结合、综合治理、损害担责的原则，
并列原则核对
-/
def check_c779bbecc27a_3 : Rule := ⟨.principles, "大气污染防治", "坚持", "源头控制", ["防治结合", "综合治理", "损害担责"]⟩
theorem rule_c779bbecc27a_3 (e : Evidence) :
    review check_c779bbecc27a_3 e = .unmet ↔ gap check_c779bbecc27a_3 e :=
  gap_iff check_c779bbecc27a_3 e
example : tests check_c779bbecc27a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第三十一条（节选）　建设工程施工现场的扬尘污染防治具体措施，应当执行市人民政府关于扬尘污染防治管理的规定。
规定要求核对
-/
def check_c779bbecc27a_31 : Rule := ⟨.provisions, "建设工程施工现场的扬尘污染防治具体措施，", "执行", "市人民政府关于扬尘污染防治管理的规定", []⟩
theorem rule_c779bbecc27a_31 (e : Evidence) :
    review check_c779bbecc27a_31 e = .unmet ↔ gap check_c779bbecc27a_31 e :=
  gap_iff check_c779bbecc27a_31 e
example : tests check_c779bbecc27a_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第三十六条（节选）　本市行政区域内经营、使用的煤炭以及煤制品应当符合本市规定的质量指标要求。
规定要求核对
-/
def check_c779bbecc27a_36 : Rule := ⟨.provisions, "本市行政区域内经营、使用的煤炭以及煤制品", "符合", "本市规定的质量指标要求", []⟩
theorem rule_c779bbecc27a_36 (e : Evidence) :
    review check_c779bbecc27a_36 e = .unmet ↔ gap check_c779bbecc27a_36 e :=
  gap_iff check_c779bbecc27a_36 e
example : tests check_c779bbecc27a_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第五条（节选）　宗教团体、宗教活动场所和信教公民应当遵守宪法、法律、法规和规章，
规定要求核对
-/
def check_4ffb1ac4cf33_5 : Rule := ⟨.provisions, "宗教团体、宗教活动场所和信教公民", "遵守", "宪法、法律、法规和规章", []⟩
theorem rule_4ffb1ac4cf33_5 (e : Evidence) :
    review check_4ffb1ac4cf33_5 e = .unmet ↔ gap check_4ffb1ac4cf33_5 e :=
  gap_iff check_4ffb1ac4cf33_5 e
example : tests check_4ffb1ac4cf33_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb
原文节选
第十九条（节选）　红十字标志的制作、使用应当符合国家的有关规定。
规定要求核对
-/
def check_f609506ae778_19 : Rule := ⟨.provisions, "红十字标志的制作、使用", "符合", "国家的有关规定", []⟩
theorem rule_f609506ae778_19 (e : Evidence) :
    review check_f609506ae778_19 e = .unmet ↔ gap check_f609506ae778_19 e :=
  gap_iff check_f609506ae778_19 e
example : tests check_f609506ae778_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第三条（节选）　山体保护应当遵循生态优先、永续利用、科学规划、分类管理、损害担责、生态补偿的原则。
并列原则核对
-/
def check_f1add642c296_3 : Rule := ⟨.principles, "山体保护", "遵循", "生态优先", ["永续利用", "科学规划", "分类管理", "损害担责", "生态补偿"]⟩
theorem rule_f1add642c296_3 (e : Evidence) :
    review check_f1add642c296_3 e = .unmet ↔ gap check_f1add642c296_3 e :=
  gap_iff check_f1add642c296_3 e
example : tests check_f1add642c296_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第五条（节选）　志愿服务应当遵循合法、自愿、无偿、诚信的原则。
并列原则核对
-/
def check_11dc18d790f9_5 : Rule := ⟨.principles, "志愿服务", "遵循", "合法", ["自愿", "无偿", "诚信"]⟩
theorem rule_11dc18d790f9_5 (e : Evidence) :
    review check_11dc18d790f9_5 e = .unmet ↔ gap check_11dc18d790f9_5 e :=
  gap_iff check_11dc18d790f9_5 e
example : tests check_11dc18d790f9_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第八条（节选）　编制专项规划应当符合国土空间规划和城市容貌标准，
标准规范核对
-/
def check_3dd15d4afca7_8 : Rule := ⟨.technical, "编制专项规划", "符合", "国土空间规划和城市容貌标准", []⟩
theorem rule_3dd15d4afca7_8 (e : Evidence) :
    review check_3dd15d4afca7_8 e = .unmet ↔ gap check_3dd15d4afca7_8 e :=
  gap_iff check_3dd15d4afca7_8 e
example : tests check_3dd15d4afca7_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第十九条（节选）　设置户外广告应当符合专项规划、设置方案、国家相关技术规范以及消防安全要求。
规定要求核对
-/
def check_3dd15d4afca7_19 : Rule := ⟨.provisions, "设置户外广告", "符合", "专项规划、设置方案、国家相关技术规范以及消防安全要求", []⟩
theorem rule_3dd15d4afca7_19 (e : Evidence) :
    review check_3dd15d4afca7_19 e = .unmet ↔ gap check_3dd15d4afca7_19 e :=
  gap_iff check_3dd15d4afca7_19 e
example : tests check_3dd15d4afca7_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第三十条（节选）　设置牌匾标识应当符合专项规划、国家相关技术规范以及消防安全要求。
规定要求核对
-/
def check_3dd15d4afca7_30 : Rule := ⟨.provisions, "设置牌匾标识", "符合", "专项规划、国家相关技术规范以及消防安全要求", []⟩
theorem rule_3dd15d4afca7_30 (e : Evidence) :
    review check_3dd15d4afca7_30 e = .unmet ↔ gap check_3dd15d4afca7_30 e :=
  gap_iff check_3dd15d4afca7_30 e
example : tests check_3dd15d4afca7_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第五条（节选）　市、县（市）房产行政主管部门（以下称房屋登记机构）应当遵循公开、便民、规范、高效的原则，
并列原则核对
-/
def check_94a182d77e32_5 : Rule := ⟨.principles, "市、县（市）房产行政主管部门（以下称房屋登记机构）", "遵循", "公开", ["便民", "规范", "高效"]⟩
theorem rule_94a182d77e32_5 (e : Evidence) :
    review check_94a182d77e32_5 e = .unmet ↔ gap check_94a182d77e32_5 e :=
  gap_iff check_94a182d77e32_5 e
example : tests check_94a182d77e32_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第三条（节选）　数字经济发展应当遵循创新驱动、融合发展、应用牵引、数据赋能、公平竞争、安全有序、系统推进、协同高效的原则。
并列原则核对
-/
def check_bc4d8377eac5_3 : Rule := ⟨.principles, "数字经济发展", "遵循", "创新驱动", ["融合发展", "应用牵引", "数据赋能", "公平竞争", "安全有序", "系统推进", "协同高效"]⟩
theorem rule_bc4d8377eac5_3 (e : Evidence) :
    review check_bc4d8377eac5_3 e = .unmet ↔ gap check_bc4d8377eac5_3 e :=
  gap_iff check_bc4d8377eac5_3 e
example : tests check_bc4d8377eac5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第四条（节选）　村集体财务管理应当坚持民主、公开、公正的原则。
并列原则核对
-/
def check_d3bbc6e4d1fc_4 : Rule := ⟨.principles, "村集体财务管理", "坚持", "民主", ["公开", "公正"]⟩
theorem rule_d3bbc6e4d1fc_4 (e : Evidence) :
    review check_d3bbc6e4d1fc_4 e = .unmet ↔ gap check_d3bbc6e4d1fc_4 e :=
  gap_iff check_d3bbc6e4d1fc_4 e
example : tests check_d3bbc6e4d1fc_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第十条（节选）　水系规划应当遵循本市国土空间总体规划，
规划方案核对
-/
def check_6699a2a37f4b_10 : Rule := ⟨.planning, "水系规划", "遵循", "本市国土空间总体规划", []⟩
theorem rule_6699a2a37f4b_10 (e : Evidence) :
    review check_6699a2a37f4b_10 e = .unmet ↔ gap check_6699a2a37f4b_10 e :=
  gap_iff check_6699a2a37f4b_10 e
example : tests check_6699a2a37f4b_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第十二条（节选）　河道治理应当遵循水系规划，
规划方案核对
-/
def check_6699a2a37f4b_12 : Rule := ⟨.planning, "河道治理", "遵循", "水系规划", []⟩
theorem rule_6699a2a37f4b_12 (e : Evidence) :
    review check_6699a2a37f4b_12 e = .unmet ↔ gap check_6699a2a37f4b_12 e :=
  gap_iff check_6699a2a37f4b_12 e
example : tests check_6699a2a37f4b_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第十条（节选）　新建、改建、扩建燃气工程项目，应当符合燃气发展规划，
规划方案核对
-/
def check_828f9557fba9_10 : Rule := ⟨.planning, "新建、改建、扩建燃气工程项目，", "符合", "燃气发展规划", []⟩
theorem rule_828f9557fba9_10 (e : Evidence) :
    review check_828f9557fba9_10 e = .unmet ↔ gap check_828f9557fba9_10 e :=
  gap_iff check_828f9557fba9_10 e
example : tests check_828f9557fba9_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第四十一条（节选）　项目建设应当符合国家、省、市有关标准、技术规范，
标准规范核对
-/
def check_5792722dfe78_41 : Rule := ⟨.technical, "项目建设", "符合", "国家、省、市有关标准、技术规范", []⟩
theorem rule_5792722dfe78_41 (e : Evidence) :
    review check_5792722dfe78_41 e = .unmet ↔ gap check_5792722dfe78_41 e :=
  gap_iff check_5792722dfe78_41 e
example : tests check_5792722dfe78_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第三条（节选）　电力规划、建设、生产、供应和使用应当遵循安全、有序、环保、节约的原则。
并列原则核对
-/
def check_65a54c721f6f_3 : Rule := ⟨.principles, "电力规划、建设、生产、供应和使用", "遵循", "安全", ["有序", "环保", "节约"]⟩
theorem rule_65a54c721f6f_3 (e : Evidence) :
    review check_65a54c721f6f_3 e = .unmet ↔ gap check_65a54c721f6f_3 e :=
  gap_iff check_65a54c721f6f_3 e
example : tests check_65a54c721f6f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第八条（节选）　电力企业和用户应当执行国家有关的技术规程和技术标准，
标准规范核对
-/
def check_65a54c721f6f_8 : Rule := ⟨.technical, "电力企业和用户", "执行", "国家有关的技术规程和技术标准", []⟩
theorem rule_65a54c721f6f_8 (e : Evidence) :
    review check_65a54c721f6f_8 e = .unmet ↔ gap check_65a54c721f6f_8 e :=
  gap_iff check_65a54c721f6f_8 e
example : tests check_65a54c721f6f_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文节选
第八条（节选）　电动自行车充换电设施以及场所设置应当符合国家、省、市有关规范和标准，
标准规范核对
-/
def check_34e99ad760b3_8 : Rule := ⟨.technical, "电动自行车充换电设施以及场所设置", "符合", "国家、省、市有关规范和标准", []⟩
theorem rule_34e99ad760b3_8 (e : Evidence) :
    review check_34e99ad760b3_8 e = .unmet ↔ gap check_34e99ad760b3_8 e :=
  gap_iff check_34e99ad760b3_8 e
example : tests check_34e99ad760b3_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第四十八条（节选）　调解咨询专家应当遵循独立、客观、公正的原则，
并列原则核对
-/
def check_dab875d950e5_48 : Rule := ⟨.principles, "调解咨询专家", "遵循", "独立", ["客观", "公正"]⟩
theorem rule_dab875d950e5_48 (e : Evidence) :
    review check_dab875d950e5_48 e = .unmet ↔ gap check_dab875d950e5_48 e :=
  gap_iff check_dab875d950e5_48 e
example : tests check_dab875d950e5_48 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第七条（节选）　在城市规划区内开采矿产资源,必须符合城市规划建设管理的有关规定。
规定要求核对
-/
def check_beff04350110_7 : Rule := ⟨.provisions, "在城市规划区内开采矿产资源,", "符合", "城市规划建设管理的有关规定", []⟩
theorem rule_beff04350110_7 (e : Evidence) :
    review check_beff04350110_7 e = .unmet ↔ gap check_beff04350110_7 e :=
  gap_iff check_beff04350110_7 e
example : tests check_beff04350110_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第十三条（节选）　申请职业技能鉴定的，应当符合国家有关规定，
规定要求核对
-/
def check_55e8a2cee520_13 : Rule := ⟨.provisions, "申请职业技能鉴定的，", "符合", "国家有关规定", []⟩
theorem rule_55e8a2cee520_13 (e : Evidence) :
    review check_55e8a2cee520_13 e = .unmet ↔ gap check_55e8a2cee520_13 e :=
  gap_iff check_55e8a2cee520_13 e
example : tests check_55e8a2cee520_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第九条（节选）　负压急救车的配备比例应当符合国家有关规定。
规定要求核对
-/
def check_cbf5d8cc7190_9 : Rule := ⟨.provisions, "负压急救车的配备比例", "符合", "国家有关规定", []⟩
theorem rule_cbf5d8cc7190_9 (e : Evidence) :
    review check_cbf5d8cc7190_9 e = .unmet ↔ gap check_cbf5d8cc7190_9 e :=
  gap_iff check_cbf5d8cc7190_9 e
example : tests check_cbf5d8cc7190_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第七条（节选）　水资源配置应当坚持先节水后调水、先地表水后地下水的原则，
并列原则核对
-/
def check_52433873a7c3_7 : Rule := ⟨.principles, "水资源配置", "坚持", "先节水后调水", ["先地表水后地下水"]⟩
theorem rule_52433873a7c3_7 (e : Evidence) :
    review check_52433873a7c3_7 e = .unmet ↔ gap check_52433873a7c3_7 e :=
  gap_iff check_52433873a7c3_7 e
example : tests check_52433873a7c3_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第四十八条（节选）　高新区的信息化建设应当符合本市信息化建设的总体规划，
规划方案核对
-/
def check_83f3af86cb9d_48 : Rule := ⟨.planning, "高新区的信息化建设", "符合", "本市信息化建设的总体规划", []⟩
theorem rule_83f3af86cb9d_48 (e : Evidence) :
    review check_83f3af86cb9d_48 e = .unmet ↔ gap check_83f3af86cb9d_48 e :=
  gap_iff check_83f3af86cb9d_48 e
example : tests check_83f3af86cb9d_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
