import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第五十一条（节选）　自贸试验区应当遵循简政放权、放管结合、优化服务的原则，
并列原则核对
-/
def check_4568229a5cfb_51 : Rule := ⟨.principles, "自贸试验区", "遵循", "简政放权", ["放管结合", "优化服务"]⟩
theorem rule_4568229a5cfb_51 (e : Evidence) :
    review check_4568229a5cfb_51 e = .unmet ↔ gap check_4568229a5cfb_51 e :=
  gap_iff check_4568229a5cfb_51 e
example : tests check_4568229a5cfb_51 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第二十六条（节选）　重建的学校应当符合国家标准，
标准规范核对
-/
def check_98ff8c4e68c3_26 : Rule := ⟨.technical, "重建的学校", "符合", "国家标准", []⟩
theorem rule_98ff8c4e68c3_26 (e : Evidence) :
    review check_98ff8c4e68c3_26 e = .unmet ↔ gap check_98ff8c4e68c3_26 e :=
  gap_iff check_98ff8c4e68c3_26 e
example : tests check_98ff8c4e68c3_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第二十条（节选）　人力资源互联网信息服务提供者在业务活动中收集劳动者和用人单位个人电子信息，应当遵循合法、正当、必要的原则。
并列原则核对
-/
def check_f5bceec54f28_20 : Rule := ⟨.principles, "人力资源互联网信息服务提供者在业务活动中收集劳动者和用人单位个人电子信息，", "遵循", "合法", ["正当", "必要"]⟩
theorem rule_f5bceec54f28_20 (e : Evidence) :
    review check_f5bceec54f28_20 e = .unmet ↔ gap check_f5bceec54f28_20 e :=
  gap_iff check_f5bceec54f28_20 e
example : tests check_f5bceec54f28_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第三条（节选）　促进人才发展应当遵循党管人才、服务大局、市场导向、分类施策、创新驱动、扩大开放的原则，
并列原则核对
-/
def check_1322f8e03c76_3 : Rule := ⟨.principles, "促进人才发展", "遵循", "党管人才", ["服务大局", "市场导向", "分类施策", "创新驱动", "扩大开放"]⟩
theorem rule_1322f8e03c76_3 (e : Evidence) :
    review check_1322f8e03c76_3 e = .unmet ↔ gap check_1322f8e03c76_3 e :=
  gap_iff check_1322f8e03c76_3 e
example : tests check_1322f8e03c76_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第十六条（节选）　企业技术改造应当符合国家和省有关规定，
规定要求核对
-/
def check_c5d6378a7c8d_16 : Rule := ⟨.provisions, "企业技术改造", "符合", "国家和省有关规定", []⟩
theorem rule_c5d6378a7c8d_16 (e : Evidence) :
    review check_c5d6378a7c8d_16 e = .unmet ↔ gap check_c5d6378a7c8d_16 e :=
  gap_iff check_c5d6378a7c8d_16 e
example : tests check_c5d6378a7c8d_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第五十八条（节选）　投诉、举报应当遵守法律、法规和有关规定，
规定要求核对
-/
def check_6c39065599ce_58 : Rule := ⟨.provisions, "投诉、举报", "遵守", "法律、法规和有关规定", []⟩
theorem rule_6c39065599ce_58 (e : Evidence) :
    review check_6c39065599ce_58 e = .unmet ↔ gap check_6c39065599ce_58 e :=
  gap_iff check_6c39065599ce_58 e
example : tests check_6c39065599ce_58 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第四十条（节选）　在本省行政区域内生产、销售的体育器材和用品，必须符合国家规定的质量标准。
标准规范核对
-/
def check_3c17d88d1e05_40 : Rule := ⟨.technical, "在本省行政区域内生产、销售的体育器材和用品，", "符合", "国家规定的质量标准", []⟩
theorem rule_3c17d88d1e05_40 (e : Evidence) :
    review check_3c17d88d1e05_40 e = .unmet ↔ gap check_3c17d88d1e05_40 e :=
  gap_iff check_3c17d88d1e05_40 e
example : tests check_3c17d88d1e05_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第三条（节选）　发展供热事业应当遵循政府主导、企业经营、保障安全、节能环保的原则。
并列原则核对
-/
def check_a01acc47c94e_3 : Rule := ⟨.principles, "发展供热事业", "遵循", "政府主导", ["企业经营", "保障安全", "节能环保"]⟩
theorem rule_a01acc47c94e_3 (e : Evidence) :
    review check_a01acc47c94e_3 e = .unmet ↔ gap check_a01acc47c94e_3 e :=
  gap_iff check_a01acc47c94e_3 e
example : tests check_a01acc47c94e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第十三条（节选）　新建民用建筑应当符合建筑节能强制性标准。
标准规范核对
-/
def check_a01acc47c94e_13 : Rule := ⟨.technical, "新建民用建筑", "符合", "建筑节能强制性标准", []⟩
theorem rule_a01acc47c94e_13 (e : Evidence) :
    review check_a01acc47c94e_13 e = .unmet ↔ gap check_a01acc47c94e_13 e :=
  gap_iff check_a01acc47c94e_13 e
example : tests check_a01acc47c94e_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第三条（节选）　信息化促进工作，应当遵循统筹规划、统一标准、技术创新、资源共享、安全可靠的原则。
并列原则核对
-/
def check_e32593167a61_3 : Rule := ⟨.principles, "信息化促进工作，", "遵循", "统筹规划", ["统一标准", "技术创新", "资源共享", "安全可靠"]⟩
theorem rule_e32593167a61_3 (e : Evidence) :
    review check_e32593167a61_3 e = .unmet ↔ gap check_e32593167a61_3 e :=
  gap_iff check_e32593167a61_3 e
example : tests check_e32593167a61_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第三十五条（节选）　信息系统建设，应当遵守国家有关安全、保密规定。
规定要求核对
-/
def check_e32593167a61_35 : Rule := ⟨.provisions, "信息系统建设，", "遵守", "国家有关安全、保密规定", []⟩
theorem rule_e32593167a61_35 (e : Evidence) :
    review check_e32593167a61_35 e = .unmet ↔ gap check_e32593167a61_35 e :=
  gap_iff check_e32593167a61_35 e
example : tests check_e32593167a61_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc5d94812728
原文节选
第二条（节选）　促进先进制造业发展，应当遵循市场主导、政府引导、创新引领、开放融合、区域协调、陆海统筹、绿色低碳、安全高效的原则。
并列原则核对
-/
def check_a2d56ebfc1c5_2 : Rule := ⟨.principles, "促进先进制造业发展，", "遵循", "市场主导", ["政府引导", "创新引领", "开放融合", "区域协调", "陆海统筹", "绿色低碳", "安全高效"]⟩
theorem rule_a2d56ebfc1c5_2 (e : Evidence) :
    review check_a2d56ebfc1c5_2 e = .unmet ↔ gap check_a2d56ebfc1c5_2 e :=
  gap_iff check_a2d56ebfc1c5_2 e
example : tests check_a2d56ebfc1c5_2 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第三十六条（节选）　公共体育设施的规划和建设应当遵循统筹规划、合理布局、规范实用和方便群众的原则，
并列原则核对
-/
def check_e295a5e49ce0_36 : Rule := ⟨.principles, "公共体育设施的规划和建设", "遵循", "统筹规划", ["合理布局", "规范实用和方便群众"]⟩
theorem rule_e295a5e49ce0_36 (e : Evidence) :
    review check_e295a5e49ce0_36 e = .unmet ↔ gap check_e295a5e49ce0_36 e :=
  gap_iff check_e295a5e49ce0_36 e
example : tests check_e295a5e49ce0_36 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第九条（节选）　公共法律服务设施建设应当符合城乡规划，
规划方案核对
-/
def check_ff516fa19743_9 : Rule := ⟨.planning, "公共法律服务设施建设", "符合", "城乡规划", []⟩
theorem rule_ff516fa19743_9 (e : Evidence) :
    review check_ff516fa19743_9 e = .unmet ↔ gap check_ff516fa19743_9 e :=
  gap_iff check_ff516fa19743_9 e
example : tests check_ff516fa19743_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第十条（节选）　警务辅助人员招录应当坚持公开公正、竞争择优的原则，
并列原则核对
-/
def check_0ee12b4ac75d_10 : Rule := ⟨.principles, "警务辅助人员招录", "坚持", "公开公正", ["竞争择优"]⟩
theorem rule_0ee12b4ac75d_10 (e : Evidence) :
    review check_0ee12b4ac75d_10 e = .unmet ↔ gap check_0ee12b4ac75d_10 e :=
  gap_iff check_0ee12b4ac75d_10 e
example : tests check_0ee12b4ac75d_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第十九条（节选）　在公路上行驶的车辆的外廓尺寸、轴荷和总质量，应当符合国家有关车辆外廓尺寸、轴荷、质量限值等机动车安全技术标准。
标准规范核对
-/
def check_2dc39b38b2df_19 : Rule := ⟨.technical, "在公路上行驶的车辆的外廓尺寸、轴荷和总质量，", "符合", "国家有关车辆外廓尺寸、轴荷、质量限值等机动车安全技术标准", []⟩
theorem rule_2dc39b38b2df_19 (e : Evidence) :
    review check_2dc39b38b2df_19 e = .unmet ↔ gap check_2dc39b38b2df_19 e :=
  gap_iff check_2dc39b38b2df_19 e
example : tests check_2dc39b38b2df_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第二十九条（节选）　农业机械所有者为他人提供农业机械作业服务，其作业质量必须符合农业机械化主管部门制定的作业标准；
标准规范核对
-/
def check_cac238dd912a_29 : Rule := ⟨.technical, "农业机械所有者为他人提供农业机械作业服务，其作业质量", "符合", "农业机械化主管部门制定的作业标准", []⟩
theorem rule_cac238dd912a_29 (e : Evidence) :
    review check_cac238dd912a_29 e = .unmet ↔ gap check_cac238dd912a_29 e :=
  gap_iff check_cac238dd912a_29 e
example : tests check_cac238dd912a_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第四十条（节选）　销售的农产品应当符合农产品质量安全标准。
标准规范核对
-/
def check_f1aa2e44d4e4_40 : Rule := ⟨.technical, "销售的农产品", "符合", "农产品质量安全标准", []⟩
theorem rule_f1aa2e44d4e4_40 (e : Evidence) :
    review check_f1aa2e44d4e4_40 e = .unmet ↔ gap check_f1aa2e44d4e4_40 e :=
  gap_iff check_f1aa2e44d4e4_40 e
example : tests check_f1aa2e44d4e4_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第四十五条（节选）　使用的保鲜剂、防腐剂、添加剂、包装材料等，应当符合国家有关强制性标准以及其他农产品质量安全规定。
规定要求核对
-/
def check_f1aa2e44d4e4_45 : Rule := ⟨.provisions, "使用的保鲜剂、防腐剂、添加剂、包装材料等，", "符合", "国家有关强制性标准以及其他农产品质量安全规定", []⟩
theorem rule_f1aa2e44d4e4_45 (e : Evidence) :
    review check_f1aa2e44d4e4_45 e = .unmet ↔ gap check_f1aa2e44d4e4_45 e :=
  gap_iff check_f1aa2e44d4e4_45 e
example : tests check_f1aa2e44d4e4_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第十一条（节选）　农村供水工程建设应当符合国家和省相关技术标准和规范，
规定要求核对
-/
def check_dc4831d2befc_11 : Rule := ⟨.provisions, "农村供水工程建设", "符合", "国家和省相关技术标准和规范", []⟩
theorem rule_dc4831d2befc_11 (e : Evidence) :
    review check_dc4831d2befc_11 e = .unmet ↔ gap check_dc4831d2befc_11 e :=
  gap_iff check_dc4831d2befc_11 e
example : tests check_dc4831d2befc_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第七条（节选）　农村公路规划应当符合国民经济和社会发展规划、国土空间规划，
规划方案核对
-/
def check_c8ff79c0c7bf_7 : Rule := ⟨.planning, "农村公路规划", "符合", "国民经济和社会发展规划、国土空间规划", []⟩
theorem rule_c8ff79c0c7bf_7 (e : Evidence) :
    review check_c8ff79c0c7bf_7 e = .unmet ↔ gap check_c8ff79c0c7bf_7 e :=
  gap_iff check_c8ff79c0c7bf_7 e
example : tests check_c8ff79c0c7bf_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第三条（节选）　解决劳动人事争议，应当遵循合法、公正的原则，
并列原则核对
-/
def check_ad20becafe1b_3 : Rule := ⟨.principles, "解决劳动人事争议，", "遵循", "合法", ["公正"]⟩
theorem rule_ad20becafe1b_3 (e : Evidence) :
    review check_ad20becafe1b_3 e = .unmet ↔ gap check_ad20becafe1b_3 e :=
  gap_iff check_ad20becafe1b_3 e
example : tests check_ad20becafe1b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第三条（节选）　订立劳动合同，应当遵循合法、公平、平等自愿、协商一致、诚实信用的原则。
并列原则核对
-/
def check_7912c8cb29ce_3 : Rule := ⟨.principles, "订立劳动合同，", "遵循", "合法", ["公平", "平等自愿", "协商一致", "诚实信用"]⟩
theorem rule_7912c8cb29ce_3 (e : Evidence) :
    review check_7912c8cb29ce_3 e = .unmet ↔ gap check_7912c8cb29ce_3 e :=
  gap_iff check_7912c8cb29ce_3 e
example : tests check_7912c8cb29ce_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第四条（节选）　南水北调工作应当遵循先节水后调水、先治污后通水、先环保后用水的原则，
并列原则核对
-/
def check_fc34e37477a7_4 : Rule := ⟨.principles, "南水北调工作", "遵循", "先节水后调水", ["先治污后通水", "先环保后用水"]⟩
theorem rule_fc34e37477a7_4 (e : Evidence) :
    review check_fc34e37477a7_4 e = .unmet ↔ gap check_fc34e37477a7_4 e :=
  gap_iff check_fc34e37477a7_4 e
example : tests check_fc34e37477a7_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第三条（节选）　历史文化名城、名镇、名村的保护应当遵循科学规划、严格保护的原则，
并列原则核对
-/
def check_0e7762a63ea7_3 : Rule := ⟨.principles, "历史文化名城、名镇、名村的保护", "遵循", "科学规划", ["严格保护"]⟩
theorem rule_0e7762a63ea7_3 (e : Evidence) :
    review check_0e7762a63ea7_3 e = .unmet ↔ gap check_0e7762a63ea7_3 e :=
  gap_iff check_0e7762a63ea7_3 e
example : tests check_0e7762a63ea7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第三十一条（节选）　传统风貌区内的建设活动，应当符合保护规划确定的建设控制要求，
规定要求核对
-/
def check_0e7762a63ea7_31 : Rule := ⟨.provisions, "传统风貌区内的建设活动，", "符合", "保护规划确定的建设控制要求", []⟩
theorem rule_0e7762a63ea7_31 (e : Evidence) :
    review check_0e7762a63ea7_31 e = .unmet ↔ gap check_0e7762a63ea7_31 e :=
  gap_iff check_0e7762a63ea7_31 e
example : tests check_0e7762a63ea7_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第四条（节选）　台儿庄古城的保护管理，应当遵循科学规划、有效保护、合理利用、严格管理的原则。
并列原则核对
-/
def check_8da92f8a6530_4 : Rule := ⟨.principles, "台儿庄古城的保护管理，", "遵循", "科学规划", ["有效保护", "合理利用", "严格管理"]⟩
theorem rule_8da92f8a6530_4 (e : Evidence) :
    review check_8da92f8a6530_4 e = .unmet ↔ gap check_8da92f8a6530_4 e :=
  gap_iff check_8da92f8a6530_4 e
example : tests check_8da92f8a6530_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第十八条（节选）　在台儿庄古城从事经营的单位和个人，其店铺招牌、门面装修、店内设施、照明灯具和光色应当符合台儿庄古城店铺装修管理要求，
规定要求核对
-/
def check_8da92f8a6530_18 : Rule := ⟨.provisions, "在台儿庄古城从事经营的单位和个人，其店铺招牌、门面装修、店内设施、照明灯具和光色", "符合", "台儿庄古城店铺装修管理要求", []⟩
theorem rule_8da92f8a6530_18 (e : Evidence) :
    review check_8da92f8a6530_18 e = .unmet ↔ gap check_8da92f8a6530_18 e :=
  gap_iff check_8da92f8a6530_18 e
example : tests check_8da92f8a6530_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第三条（节选）　土地整治应当坚持生态优先、统筹规划、因地制宜、综合治理的原则，
并列原则核对
-/
def check_e93f5c3223c4_3 : Rule := ⟨.principles, "土地整治", "坚持", "生态优先", ["统筹规划", "因地制宜", "综合治理"]⟩
theorem rule_e93f5c3223c4_3 (e : Evidence) :
    review check_e93f5c3223c4_3 e = .unmet ↔ gap check_e93f5c3223c4_3 e :=
  gap_iff check_e93f5c3223c4_3 e
example : tests check_e93f5c3223c4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第十条（节选）　土地整治规划应当符合国民经济和社会发展规划、土地利用总体规划、城乡规划，
规划方案核对
-/
def check_e93f5c3223c4_10 : Rule := ⟨.planning, "土地整治规划", "符合", "国民经济和社会发展规划、土地利用总体规划、城乡规划", []⟩
theorem rule_e93f5c3223c4_10 (e : Evidence) :
    review check_e93f5c3223c4_10 e = .unmet ↔ gap check_e93f5c3223c4_10 e :=
  gap_iff check_e93f5c3223c4_10 e
example : tests check_e93f5c3223c4_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第四条（节选）　地震监测设施与地震观测环境保护工作，应当遵循统一规划、统筹兼顾、分级管理的原则，
并列原则核对
-/
def check_ea48909bb21a_4 : Rule := ⟨.principles, "地震监测设施与地震观测环境保护工作，", "遵循", "统一规划", ["统筹兼顾", "分级管理"]⟩
theorem rule_ea48909bb21a_4 (e : Evidence) :
    review check_ea48909bb21a_4 e = .unmet ↔ gap check_ea48909bb21a_4 e :=
  gap_iff check_ea48909bb21a_4 e
example : tests check_ea48909bb21a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第十七条（节选）　经同意在地震观测环境保护范围内新建、改建、扩建的建设工程项目，应当遵循国家有关测震、电磁、形变、流体等地震观测环境保护标准。
标准规范核对
-/
def check_ea48909bb21a_17 : Rule := ⟨.technical, "经同意在地震观测环境保护范围内新建、改建、扩建的建设工程项目，", "遵循", "国家有关测震、电磁、形变、流体等地震观测环境保护标准", []⟩
theorem rule_ea48909bb21a_17 (e : Evidence) :
    review check_ea48909bb21a_17 e = .unmet ↔ gap check_ea48909bb21a_17 e :=
  gap_iff check_ea48909bb21a_17 e
example : tests check_ea48909bb21a_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、节约集约利用土地和先规划后建设的原则，
并列原则核对
-/
def check_7633544400d9_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "节约集约利用土地和先规划后建设"]⟩
theorem rule_7633544400d9_3 (e : Evidence) :
    review check_7633544400d9_3 e = .unmet ↔ gap check_7633544400d9_3 e :=
  gap_iff check_7633544400d9_3 e
example : tests check_7633544400d9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第四条（节选）　各类建设活动应当符合经依法批准的城乡规划。
规划方案核对
-/
def check_7633544400d9_4 : Rule := ⟨.planning, "各类建设活动", "符合", "经依法批准的城乡规划", []⟩
theorem rule_7633544400d9_4 (e : Evidence) :
    review check_7633544400d9_4 e = .unmet ↔ gap check_7633544400d9_4 e :=
  gap_iff check_7633544400d9_4 e
example : tests check_7633544400d9_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第十一条（节选）　城市总体规划、县城总体规划、镇总体规划、乡规划和村庄规划的编制原则和内容，应当符合有关法律、法规和规章的要求。
规定要求核对
-/
def check_7633544400d9_11 : Rule := ⟨.provisions, "城市总体规划、县城总体规划、镇总体规划、乡规划和村庄规划的编制原则和内容，", "符合", "有关法律、法规和规章的要求", []⟩
theorem rule_7633544400d9_11 (e : Evidence) :
    review check_7633544400d9_11 e = .unmet ↔ gap check_7633544400d9_11 e :=
  gap_iff check_7633544400d9_11 e
example : tests check_7633544400d9_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第十四条（节选）　编制修建性详细规划，应当符合控制性详细规划，
规划方案核对
-/
def check_7633544400d9_14 : Rule := ⟨.planning, "编制修建性详细规划，", "符合", "控制性详细规划", []⟩
theorem rule_7633544400d9_14 (e : Evidence) :
    review check_7633544400d9_14 e = .unmet ↔ gap check_7633544400d9_14 e :=
  gap_iff check_7633544400d9_14 e
example : tests check_7633544400d9_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第十六条（节选）　单独编制的省域和重大的区域性各类专项规划，应当符合省域和区域性城镇体系规划。
规划方案核对
-/
def check_7633544400d9_16 : Rule := ⟨.planning, "单独编制的省域和重大的区域性各类专项规划，", "符合", "省域和区域性城镇体系规划", []⟩
theorem rule_7633544400d9_16 (e : Evidence) :
    review check_7633544400d9_16 e = .unmet ↔ gap check_7633544400d9_16 e :=
  gap_iff check_7633544400d9_16 e
example : tests check_7633544400d9_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第十八条（节选）　编制城乡规划，应当符合经依法批准的上位城乡规划，
规划方案核对
-/
def check_7633544400d9_18 : Rule := ⟨.planning, "编制城乡规划，", "符合", "经依法批准的上位城乡规划", []⟩
theorem rule_7633544400d9_18 (e : Evidence) :
    review check_7633544400d9_18 e = .unmet ↔ gap check_7633544400d9_18 e :=
  gap_iff check_7633544400d9_18 e
example : tests check_7633544400d9_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第四条（节选）　城市建设应当遵循统一规划、合理布局、综合开发、配套建设的原则，
并列原则核对
-/
def check_64e2ab4459f9_4 : Rule := ⟨.principles, "城市建设", "遵循", "统一规划", ["合理布局", "综合开发", "配套建设"]⟩
theorem rule_64e2ab4459f9_4 (e : Evidence) :
    review check_64e2ab4459f9_4 e = .unmet ↔ gap check_64e2ab4459f9_4 e :=
  gap_iff check_64e2ab4459f9_4 e
example : tests check_64e2ab4459f9_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第十条（节选）　任何单位和个人都应当遵守国土空间规划，
规划方案核对
-/
def check_64e2ab4459f9_10 : Rule := ⟨.planning, "任何单位和个人都", "遵守", "国土空间规划", []⟩
theorem rule_64e2ab4459f9_10 (e : Evidence) :
    review check_64e2ab4459f9_10 e = .unmet ↔ gap check_64e2ab4459f9_10 e :=
  gap_iff check_64e2ab4459f9_10 e
example : tests check_64e2ab4459f9_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第二十九条（节选）　城市公共设施、园林绿化、环境卫生、公共场所等应当符合国家规定的城市容貌标准。
标准规范核对
-/
def check_64e2ab4459f9_29 : Rule := ⟨.technical, "城市公共设施、园林绿化、环境卫生、公共场所等", "符合", "国家规定的城市容貌标准", []⟩
theorem rule_64e2ab4459f9_29 (e : Evidence) :
    review check_64e2ab4459f9_29 e = .unmet ↔ gap check_64e2ab4459f9_29 e :=
  gap_iff check_64e2ab4459f9_29 e
example : tests check_64e2ab4459f9_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第三十条（节选）　设置户外广告、标语牌、画廊、橱窗等，应当符合城市容貌标准。
标准规范核对
-/
def check_64e2ab4459f9_30 : Rule := ⟨.technical, "设置户外广告、标语牌、画廊、橱窗等，", "符合", "城市容貌标准", []⟩
theorem rule_64e2ab4459f9_30 (e : Evidence) :
    review check_64e2ab4459f9_30 e = .unmet ↔ gap check_64e2ab4459f9_30 e :=
  gap_iff check_64e2ab4459f9_30 e
example : tests check_64e2ab4459f9_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第三条（节选）　促进大数据发展应当遵循政府引导、市场主导、开放包容、创新应用、保障安全的原则。
并列原则核对
-/
def check_039a7bf182e0_3 : Rule := ⟨.principles, "促进大数据发展", "遵循", "政府引导", ["市场主导", "开放包容", "创新应用", "保障安全"]⟩
theorem rule_039a7bf182e0_3 (e : Evidence) :
    review check_039a7bf182e0_3 e = .unmet ↔ gap check_039a7bf182e0_3 e :=
  gap_iff check_039a7bf182e0_3 e
example : tests check_039a7bf182e0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第三条（节选）　大气污染防治应当遵循生态优先、源头控制、防治结合、综合治理的原则。
并列原则核对
-/
def check_3a96df763123_3 : Rule := ⟨.principles, "大气污染防治", "遵循", "生态优先", ["源头控制", "防治结合", "综合治理"]⟩
theorem rule_3a96df763123_3 (e : Evidence) :
    review check_3a96df763123_3 e = .unmet ↔ gap check_3a96df763123_3 e :=
  gap_iff check_3a96df763123_3 e
example : tests check_3a96df763123_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第二十二条（节选）　学生应当遵守法律、法规、规章和学校的管理制度，
规定要求核对
-/
def check_a9a199b748f7_22 : Rule := ⟨.provisions, "学生", "遵守", "法律、法规、规章和学校的管理制度", []⟩
theorem rule_a9a199b748f7_22 (e : Evidence) :
    review check_a9a199b748f7_22 e = .unmet ↔ gap check_a9a199b748f7_22 e :=
  gap_iff check_a9a199b748f7_22 e
example : tests check_a9a199b748f7_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第三十九条（节选）　互联网宗教信息服务的内容应当符合有关法律、法规、规章和宗教事务管理的相关规定。
规定要求核对
-/
def check_7c497a7af6eb_39 : Rule := ⟨.provisions, "互联网宗教信息服务的内容", "符合", "有关法律、法规、规章和宗教事务管理的相关规定", []⟩
theorem rule_7c497a7af6eb_39 (e : Evidence) :
    review check_7c497a7af6eb_39 e = .unmet ↔ gap check_7c497a7af6eb_39 e :=
  gap_iff check_7c497a7af6eb_39 e
example : tests check_7c497a7af6eb_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第十九条（节选）　生产、销售产品的质量、标识及包装，应当符合《中华人民共和国产品质量法》的有关规定。
规定要求核对
-/
def check_cc2341f87d88_19 : Rule := ⟨.provisions, "生产、销售产品的质量、标识及包装，", "符合", "《中华人民共和国产品质量法》的有关规定", []⟩
theorem rule_cc2341f87d88_19 (e : Evidence) :
    review check_cc2341f87d88_19 e = .unmet ↔ gap check_cc2341f87d88_19 e :=
  gap_iff check_cc2341f87d88_19 e
example : tests check_cc2341f87d88_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第六条（节选）　使用国家通用语言文字应当执行国家颁布的规范和标准。
标准规范核对
-/
def check_2bb3173de388_6 : Rule := ⟨.technical, "使用国家通用语言文字", "执行", "国家颁布的规范和标准", []⟩
theorem rule_2bb3173de388_6 (e : Evidence) :
    review check_2bb3173de388_6 e = .unmet ↔ gap check_2bb3173de388_6 e :=
  gap_iff check_2bb3173de388_6 e
example : tests check_2bb3173de388_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第九条（节选）　使用汉字、标点符号、汉语拼音等，应当执行国家现行有效的《现代汉语通用字表》、《简化字总表》、《标点符号用法》、《汉语拼音方案》和《汉语拼音正词法基本规则》等标准。
标准规范核对
-/
def check_2bb3173de388_9 : Rule := ⟨.technical, "使用汉字、标点符号、汉语拼音等，", "执行", "国家现行有效的《现代汉语通用字表》、《简化字总表》、《标点符号用法》、《汉语拼音方案》和《汉语拼音正词法基本规则》等标准", []⟩
theorem rule_2bb3173de388_9 (e : Evidence) :
    review check_2bb3173de388_9 e = .unmet ↔ gap check_2bb3173de388_9 e :=
  gap_iff check_2bb3173de388_9 e
example : tests check_2bb3173de388_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第十条（节选）　在城市规划区、村庄和集镇规划区内，城市和村庄、集镇建设用地应当符合城市规划、村庄和集镇规划。
规划方案核对
-/
def check_feb9c044a4c4_10 : Rule := ⟨.planning, "在城市规划区、村庄和集镇规划区内，城市和村庄、集镇建设用地", "符合", "城市规划、村庄和集镇规划", []⟩
theorem rule_feb9c044a4c4_10 (e : Evidence) :
    review check_feb9c044a4c4_10 e = .unmet ↔ gap check_feb9c044a4c4_10 e :=
  gap_iff check_feb9c044a4c4_10 e
example : tests check_feb9c044a4c4_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第四十三条（节选）　农村村民建住宅，必须符合乡（镇）土地利用总体规划，
规划方案核对
-/
def check_feb9c044a4c4_43 : Rule := ⟨.planning, "农村村民建住宅，", "符合", "乡（镇）土地利用总体规划", []⟩
theorem rule_feb9c044a4c4_43 (e : Evidence) :
    review check_feb9c044a4c4_43 e = .unmet ↔ gap check_feb9c044a4c4_43 e :=
  gap_iff check_feb9c044a4c4_43 e
example : tests check_feb9c044a4c4_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第三条（节选）　招标投标活动应当遵循公开、公平、公正和诚实信用的原则。
并列原则核对
-/
def check_6abcebca8cd5_3 : Rule := ⟨.principles, "招标投标活动", "遵循", "公开", ["公平", "公正和诚实信用"]⟩
theorem rule_6abcebca8cd5_3 (e : Evidence) :
    review check_6abcebca8cd5_3 e = .unmet ↔ gap check_6abcebca8cd5_3 e :=
  gap_iff check_6abcebca8cd5_3 e
example : tests check_6abcebca8cd5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第五十五条（节选）　新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、交通运输设施、城乡道路等，应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_e6aa27b1e2a6_55 : Rule := ⟨.technical, "新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、交通运输设施、城乡道路等，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_e6aa27b1e2a6_55 (e : Evidence) :
    review check_e6aa27b1e2a6_55 e = .unmet ↔ gap check_e6aa27b1e2a6_55 e :=
  gap_iff check_e6aa27b1e2a6_55 e
example : tests check_e6aa27b1e2a6_55 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第八条（节选）　煤矿建设项目应当符合国家产业政策和全省煤炭生产开发规划。
规划方案核对
-/
def check_f44f060c38a5_8 : Rule := ⟨.planning, "煤矿建设项目", "符合", "国家产业政策和全省煤炭生产开发规划", []⟩
theorem rule_f44f060c38a5_8 (e : Evidence) :
    review check_f44f060c38a5_8 e = .unmet ↔ gap check_f44f060c38a5_8 e :=
  gap_iff check_f44f060c38a5_8 e
example : tests check_f44f060c38a5_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第十一条（节选）　煤矿建设工程的设计、施工，必须符合土地利用总体规划、环境保护和安全生产的要求。
规定要求核对
-/
def check_f44f060c38a5_11 : Rule := ⟨.provisions, "煤矿建设工程的设计、施工，", "符合", "土地利用总体规划、环境保护和安全生产的要求", []⟩
theorem rule_f44f060c38a5_11 (e : Evidence) :
    review check_f44f060c38a5_11 e = .unmet ↔ gap check_f44f060c38a5_11 e :=
  gap_iff check_f44f060c38a5_11 e
example : tests check_f44f060c38a5_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第六条（节选）　矿山建设项目（包括新建、改建、扩建及技术改造工程，下同）的设计，必须符合矿山安全规程和行业技术规范，
标准规范核对
-/
def check_79f283f17670_6 : Rule := ⟨.technical, "矿山建设项目（包括新建、改建、扩建及技术改造工程，下同）的设计，", "符合", "矿山安全规程和行业技术规范", []⟩
theorem rule_79f283f17670_6 (e : Evidence) :
    review check_79f283f17670_6 e = .unmet ↔ gap check_79f283f17670_6 e :=
  gap_iff check_79f283f17670_6 e
example : tests check_79f283f17670_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第十四条（节选）　矿山开采必须执行国家安全技术标准和安全规程，
标准规范核对
-/
def check_79f283f17670_14 : Rule := ⟨.technical, "矿山开采", "执行", "国家安全技术标准和安全规程", []⟩
theorem rule_79f283f17670_14 (e : Evidence) :
    review check_79f283f17670_14 e = .unmet ↔ gap check_79f283f17670_14 e :=
  gap_iff check_79f283f17670_14 e
example : tests check_79f283f17670_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第十二条（节选）　教练车应当符合国家标准和相应技术要求，
标准规范核对
-/
def check_f8d99323e4e3_12 : Rule := ⟨.technical, "教练车", "符合", "国家标准和相应技术要求", []⟩
theorem rule_f8d99323e4e3_12 (e : Evidence) :
    review check_f8d99323e4e3_12 e = .unmet ↔ gap check_f8d99323e4e3_12 e :=
  gap_iff check_f8d99323e4e3_12 e
example : tests check_f8d99323e4e3_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第三十条（节选）　编制建设工程勘察、设计文件应当遵守土地管理、水土保持、文物保护、消防安全、防洪等法律、法规的规定，
规定要求核对
-/
def check_a1f0a083c243_30 : Rule := ⟨.provisions, "编制建设工程勘察、设计文件", "遵守", "土地管理、水土保持、文物保护、消防安全、防洪等法律、法规的规定", []⟩
theorem rule_a1f0a083c243_30 (e : Evidence) :
    review check_a1f0a083c243_30 e = .unmet ↔ gap check_a1f0a083c243_30 e :=
  gap_iff check_a1f0a083c243_30 e
example : tests check_a1f0a083c243_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第二十二条（节选）　建设单位和勘察、设计、施工、监理、施工图审查、工程检测、抗震性能鉴定等单位，应当遵守建设工程抗震设防法律、法规和工程建设强制性标准，
标准规范核对
-/
def check_6d8e39b17234_22 : Rule := ⟨.technical, "建设单位和勘察、设计、施工、监理、施工图审查、工程检测、抗震性能鉴定等单位，", "遵守", "建设工程抗震设防法律、法规和工程建设强制性标准", []⟩
theorem rule_6d8e39b17234_22 (e : Evidence) :
    review check_6d8e39b17234_22 e = .unmet ↔ gap check_6d8e39b17234_22 e :=
  gap_iff check_6d8e39b17234_22 e
example : tests check_6d8e39b17234_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第二十八条（节选）　快递经营企业安全生产设备配置和安全生产操作应当符合国家强制标准。
标准规范核对
-/
def check_95a1acd2776b_28 : Rule := ⟨.technical, "快递经营企业安全生产设备配置和安全生产操作", "符合", "国家强制标准", []⟩
theorem rule_95a1acd2776b_28 (e : Evidence) :
    review check_95a1acd2776b_28 e = .unmet ↔ gap check_95a1acd2776b_28 e :=
  gap_iff check_95a1acd2776b_28 e
example : tests check_95a1acd2776b_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第十五条（节选）　从事技术广告活动应当遵守《中华人民共和国广告法》和国家其他有关规定。
规定要求核对
-/
def check_65ecae6791f3_15 : Rule := ⟨.provisions, "从事技术广告活动", "遵守", "《中华人民共和国广告法》和国家其他有关规定", []⟩
theorem rule_65ecae6791f3_15 (e : Evidence) :
    review check_65ecae6791f3_15 e = .unmet ↔ gap check_65ecae6791f3_15 e :=
  gap_iff check_65ecae6791f3_15 e
example : tests check_65ecae6791f3_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第十六条（节选）　经批准依法出让国有旅游资源经营权的，应当遵循公开、公平、公正的原则，
并列原则核对
-/
def check_09bd5585ebde_16 : Rule := ⟨.principles, "经批准依法出让国有旅游资源经营权的，", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_09bd5585ebde_16 (e : Evidence) :
    review check_09bd5585ebde_16 e = .unmet ↔ gap check_09bd5585ebde_16 e :=
  gap_iff check_09bd5585ebde_16 e
example : tests check_09bd5585ebde_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第九条（节选）　无线电频率使用规划应当遵循科学配置、充分发挥资源效能的原则，
并列原则核对
-/
def check_64bbfdf49564_9 : Rule := ⟨.principles, "无线电频率使用规划", "遵循", "科学配置", ["充分发挥资源效能"]⟩
theorem rule_64bbfdf49564_9 (e : Evidence) :
    review check_64bbfdf49564_9 e = .unmet ↔ gap check_64bbfdf49564_9 e :=
  gap_iff check_64bbfdf49564_9 e
example : tests check_64bbfdf49564_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第十七条（节选）　大型无线电台（站）、地面公众移动通信基站布局选址，应当符合国土空间规划和电磁辐射污染防治要求，
规定要求核对
-/
def check_64bbfdf49564_17 : Rule := ⟨.provisions, "大型无线电台（站）、地面公众移动通信基站布局选址，", "符合", "国土空间规划和电磁辐射污染防治要求", []⟩
theorem rule_64bbfdf49564_17 (e : Evidence) :
    review check_64bbfdf49564_17 e = .unmet ↔ gap check_64bbfdf49564_17 e :=
  gap_iff check_64bbfdf49564_17 e
example : tests check_64bbfdf49564_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第八条（节选）　专门档案馆和部门档案馆的设置，应当符合全国档案馆设置原则和布局方案，
规划方案核对
-/
def check_053f8eff7652_8 : Rule := ⟨.planning, "专门档案馆和部门档案馆的设置，", "符合", "全国档案馆设置原则和布局方案", []⟩
theorem rule_053f8eff7652_8 (e : Evidence) :
    review check_053f8eff7652_8 e = .unmet ↔ gap check_053f8eff7652_8 e :=
  gap_iff check_053f8eff7652_8 e
example : tests check_053f8eff7652_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文节选
第九条（节选）　气候资源探测应当执行国家规定的技术标准、规范和规程，
标准规范核对
-/
def check_a4432ed75afa_9 : Rule := ⟨.technical, "气候资源探测", "执行", "国家规定的技术标准、规范和规程", []⟩
theorem rule_a4432ed75afa_9 (e : Evidence) :
    review check_a4432ed75afa_9 e = .unmet ↔ gap check_a4432ed75afa_9 e :=
  gap_iff check_a4432ed75afa_9 e
example : tests check_a4432ed75afa_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第二十五条（节选）　雷电灾害防护装置应当符合国务院气象主管机构规定的技术要求。
标准规范核对
-/
def check_be091daf549b_25 : Rule := ⟨.technical, "雷电灾害防护装置", "符合", "国务院气象主管机构规定的技术要求", []⟩
theorem rule_be091daf549b_25 (e : Evidence) :
    review check_be091daf549b_25 e = .unmet ↔ gap check_be091daf549b_25 e :=
  gap_iff check_be091daf549b_25 e
example : tests check_be091daf549b_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第四十七条（节选）　从事水土保持方案编制、水土保持监测、水土保持工程施工监理、水土保持设施验收报告编制的技术服务单位（以下统称水土保持技术服务单位），应当遵守国家有关技术标准、规范和规程，
标准规范核对
-/
def check_30cb59a90895_47 : Rule := ⟨.technical, "从事水土保持方案编制、水土保持监测、水土保持工程施工监理、水土保持设施验收报告编制的技术服务单位（以下统称水土保持技术服务单位），", "遵守", "国家有关技术标准、规范和规程", []⟩
theorem rule_30cb59a90895_47 (e : Evidence) :
    review check_30cb59a90895_47 e = .unmet ↔ gap check_30cb59a90895_47 e :=
  gap_iff check_30cb59a90895_47 e
example : tests check_30cb59a90895_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第三条（节选）　水路交通事业应当遵循科学规划、安全畅通、生态环保、高效便民的原则。
并列原则核对
-/
def check_be691cf34257_3 : Rule := ⟨.principles, "水路交通事业", "遵循", "科学规划", ["安全畅通", "生态环保", "高效便民"]⟩
theorem rule_be691cf34257_3 (e : Evidence) :
    review check_be691cf34257_3 e = .unmet ↔ gap check_be691cf34257_3 e :=
  gap_iff check_be691cf34257_3 e
example : tests check_be691cf34257_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第二条（节选）　发展海上牧场应当坚持生态优先、科学规划、产业创新、陆海统筹、融合发展的原则。
并列原则核对
-/
def check_76ff1c197754_2 : Rule := ⟨.principles, "发展海上牧场", "坚持", "生态优先", ["科学规划", "产业创新", "陆海统筹", "融合发展"]⟩
theorem rule_76ff1c197754_2 (e : Evidence) :
    review check_76ff1c197754_2 e = .unmet ↔ gap check_76ff1c197754_2 e :=
  gap_iff check_76ff1c197754_2 e
example : tests check_76ff1c197754_2 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第十三条（节选）　海上牧场平台、桁架类网箱、养殖工船等装备设施，应当符合有关法律、法规、规章以及强制性标准和技术规范的要求，
规定要求核对
-/
def check_76ff1c197754_13 : Rule := ⟨.provisions, "海上牧场平台、桁架类网箱、养殖工船等装备设施，", "符合", "有关法律、法规、规章以及强制性标准和技术规范的要求", []⟩
theorem rule_76ff1c197754_13 (e : Evidence) :
    review check_76ff1c197754_13 e = .unmet ↔ gap check_76ff1c197754_13 e :=
  gap_iff check_76ff1c197754_13 e
example : tests check_76ff1c197754_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第二十条（节选）　经营者提供的商品，其包装标识应当符合有关法律、法规规定的要求。
规定要求核对
-/
def check_4ff885f9e29d_20 : Rule := ⟨.provisions, "经营者提供的商品，其包装标识", "符合", "有关法律、法规规定的要求", []⟩
theorem rule_4ff885f9e29d_20 (e : Evidence) :
    review check_4ff885f9e29d_20 e = .unmet ↔ gap check_4ff885f9e29d_20 e :=
  gap_iff check_4ff885f9e29d_20 e
example : tests check_4ff885f9e29d_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第二十条（节选）　在建筑物外立面进行装修、装饰、节能改造和设置广告，应当符合消防安全要求，
规定要求核对
-/
def check_ca9dd422bfcd_20 : Rule := ⟨.provisions, "在建筑物外立面进行装修、装饰、节能改造和设置广告，", "符合", "消防安全要求", []⟩
theorem rule_ca9dd422bfcd_20 (e : Evidence) :
    review check_ca9dd422bfcd_20 e = .unmet ↔ gap check_ca9dd422bfcd_20 e :=
  gap_iff check_ca9dd422bfcd_20 e
example : tests check_ca9dd422bfcd_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第二十七条（节选）　既有公共场所、公共建筑、住宅小区加装电动汽车充电设施，应当符合国家和省有关标准以及消防安全要求。
规定要求核对
-/
def check_ca9dd422bfcd_27 : Rule := ⟨.provisions, "既有公共场所、公共建筑、住宅小区加装电动汽车充电设施，", "符合", "国家和省有关标准以及消防安全要求", []⟩
theorem rule_ca9dd422bfcd_27 (e : Evidence) :
    review check_ca9dd422bfcd_27 e = .unmet ↔ gap check_ca9dd422bfcd_27 e :=
  gap_iff check_ca9dd422bfcd_27 e
example : tests check_ca9dd422bfcd_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文节选
第五条（节选）　涉案财物价格认定工作应当遵循依法、公正、科学、效率的原则。
并列原则核对
-/
def check_34e1f9b0d3fe_5 : Rule := ⟨.principles, "涉案财物价格认定工作", "遵循", "依法", ["公正", "科学", "效率"]⟩
theorem rule_34e1f9b0d3fe_5 (e : Evidence) :
    review check_34e1f9b0d3fe_5 e = .unmet ↔ gap check_34e1f9b0d3fe_5 e :=
  gap_iff check_34e1f9b0d3fe_5 e
example : tests check_34e1f9b0d3fe_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第十二条（节选）　在港口规划区内建设建筑物、构筑物及其他设施，必须符合港口总体规划和港区控制性详细规划。
规划方案核对
-/
def check_4d5da570eeed_12 : Rule := ⟨.planning, "在港口规划区内建设建筑物、构筑物及其他设施，", "符合", "港口总体规划和港区控制性详细规划", []⟩
theorem rule_4d5da570eeed_12 (e : Evidence) :
    review check_4d5da570eeed_12 e = .unmet ↔ gap check_4d5da570eeed_12 e :=
  gap_iff check_4d5da570eeed_12 e
example : tests check_4d5da570eeed_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第四条（节选）　湖泊保护应当遵循科学规划、保护优先、统筹兼顾、合理利用的原则，
并列原则核对
-/
def check_b88a6d440bb4_4 : Rule := ⟨.principles, "湖泊保护", "遵循", "科学规划", ["保护优先", "统筹兼顾", "合理利用"]⟩
theorem rule_b88a6d440bb4_4 (e : Evidence) :
    review check_b88a6d440bb4_4 e = .unmet ↔ gap check_b88a6d440bb4_4 e :=
  gap_iff check_b88a6d440bb4_4 e
example : tests check_b88a6d440bb4_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第四条（节选）　湿地保护工作应当遵循保护优先、严格管理、系统治理、科学修复、合理利用的原则，
并列原则核对
-/
def check_e416b85a7b66_4 : Rule := ⟨.principles, "湿地保护工作", "遵循", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_e416b85a7b66_4 (e : Evidence) :
    review check_e416b85a7b66_4 e = .unmet ↔ gap check_e416b85a7b66_4 e :=
  gap_iff check_e416b85a7b66_4 e
example : tests check_e416b85a7b66_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第十六条（节选）　燃气经营企业在规定的经营场所范围外设立燃气供应站点、车船用燃气加气站的，应当符合燃气专项规划，
规划方案核对
-/
def check_ed4cfe40233d_16 : Rule := ⟨.planning, "燃气经营企业在规定的经营场所范围外设立燃气供应站点、车船用燃气加气站的，", "符合", "燃气专项规划", []⟩
theorem rule_ed4cfe40233d_16 (e : Evidence) :
    review check_ed4cfe40233d_16 e = .unmet ↔ gap check_ed4cfe40233d_16 e :=
  gap_iff check_ed4cfe40233d_16 e
example : tests check_ed4cfe40233d_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第三十五条（节选）　燃气燃烧器具连接软管应当符合国家标准关于材质和使用年限的要求，
规定要求核对
-/
def check_ed4cfe40233d_35 : Rule := ⟨.provisions, "燃气燃烧器具连接软管", "符合", "国家标准关于材质和使用年限的要求", []⟩
theorem rule_ed4cfe40233d_35 (e : Evidence) :
    review check_ed4cfe40233d_35 e = .unmet ↔ gap check_ed4cfe40233d_35 e :=
  gap_iff check_ed4cfe40233d_35 e
example : tests check_ed4cfe40233d_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第三十六条（节选）　燃气燃烧器具的安装、维修，应当符合国家有关标准。
标准规范核对
-/
def check_ed4cfe40233d_36 : Rule := ⟨.technical, "燃气燃烧器具的安装、维修，", "符合", "国家有关标准", []⟩
theorem rule_ed4cfe40233d_36 (e : Evidence) :
    review check_ed4cfe40233d_36 e = .unmet ↔ gap check_ed4cfe40233d_36 e :=
  gap_iff check_ed4cfe40233d_36 e
example : tests check_ed4cfe40233d_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第八条（节选）　预算支出的编制应当坚持量入为出、收支平衡的原则。
并列原则核对
-/
def check_effea198ecce_8 : Rule := ⟨.principles, "预算支出的编制", "坚持", "量入为出", ["收支平衡"]⟩
theorem rule_effea198ecce_8 (e : Evidence) :
    review check_effea198ecce_8 e = .unmet ↔ gap check_effea198ecce_8 e :=
  gap_iff check_effea198ecce_8 e
example : tests check_effea198ecce_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第三条（节选）　知识产权保护和促进工作应当遵循鼓励创造、推动运用、依法保护、科学管理和优化服务的原则。
并列原则核对
-/
def check_b7e696fad17c_3 : Rule := ⟨.principles, "知识产权保护和促进工作", "遵循", "鼓励创造", ["推动运用", "依法保护", "科学管理和优化服务"]⟩
theorem rule_b7e696fad17c_3 (e : Evidence) :
    review check_b7e696fad17c_3 e = .unmet ↔ gap check_b7e696fad17c_3 e :=
  gap_iff check_b7e696fad17c_3 e
example : tests check_b7e696fad17c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第十五条（节选）　管道建设使用的管道产品及其附件的质量，应当符合国家相关技术规范的强制性要求。
规定要求核对
-/
def check_f8adb0b432aa_15 : Rule := ⟨.provisions, "管道建设使用的管道产品及其附件的质量，", "符合", "国家相关技术规范的强制性要求", []⟩
theorem rule_f8adb0b432aa_15 (e : Evidence) :
    review check_f8adb0b432aa_15 e = .unmet ↔ gap check_f8adb0b432aa_15 e :=
  gap_iff check_f8adb0b432aa_15 e
example : tests check_f8adb0b432aa_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第三条（节选）　社会信用工作应当坚持政府主导、社会共建、信息共享、奖惩结合的原则。
并列原则核对
-/
def check_f9a29fdd18d4_3 : Rule := ⟨.principles, "社会信用工作", "坚持", "政府主导", ["社会共建", "信息共享", "奖惩结合"]⟩
theorem rule_f9a29fdd18d4_3 (e : Evidence) :
    review check_f9a29fdd18d4_3 e = .unmet ↔ gap check_f9a29fdd18d4_3 e :=
  gap_iff check_f9a29fdd18d4_3 e
example : tests check_f9a29fdd18d4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第六条（节选）　社会信用信息采集归集和披露、信用激励和惩戒等活动，应当遵循合法、客观、关联、适当的原则，
并列原则核对
-/
def check_f9a29fdd18d4_6 : Rule := ⟨.principles, "社会信用信息采集归集和披露、信用激励和惩戒等活动，", "遵循", "合法", ["客观", "关联", "适当"]⟩
theorem rule_f9a29fdd18d4_6 (e : Evidence) :
    review check_f9a29fdd18d4_6 e = .unmet ↔ gap check_f9a29fdd18d4_6 e :=
  gap_iff check_f9a29fdd18d4_6 e
example : tests check_f9a29fdd18d4_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第四十七条（节选）　科学技术中介服务机构及其从业人员应当遵守相关法律、法规等规定，
规定要求核对
-/
def check_4b91f803c4ce_47 : Rule := ⟨.provisions, "科学技术中介服务机构及其从业人员", "遵守", "相关法律、法规等规定", []⟩
theorem rule_4b91f803c4ce_47 (e : Evidence) :
    review check_4b91f803c4ce_47 e = .unmet ↔ gap check_4b91f803c4ce_47 e :=
  gap_iff check_4b91f803c4ce_47 e
example : tests check_4b91f803c4ce_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第二十四条（节选）　红色文化遗存的修缮、修复，应当遵循尊重原貌、最小干预的原则。
并列原则核对
-/
def check_da4d6a09815e_24 : Rule := ⟨.principles, "红色文化遗存的修缮、修复，", "遵循", "尊重原貌", ["最小干预"]⟩
theorem rule_da4d6a09815e_24 (e : Evidence) :
    review check_da4d6a09815e_24 e = .unmet ↔ gap check_da4d6a09815e_24 e :=
  gap_iff check_da4d6a09815e_24 e
example : tests check_da4d6a09815e_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第三条（节选）　促进绿色低碳高质量发展，应当坚持生态优先、节约集约、创新驱动、开放融合、统筹协调、社会联动的原则。
并列原则核对
-/
def check_74e2876335f4_3 : Rule := ⟨.principles, "促进绿色低碳高质量发展，", "坚持", "生态优先", ["节约集约", "创新驱动", "开放融合", "统筹协调", "社会联动"]⟩
theorem rule_74e2876335f4_3 (e : Evidence) :
    review check_74e2876335f4_3 e = .unmet ↔ gap check_74e2876335f4_3 e :=
  gap_iff check_74e2876335f4_3 e
example : tests check_74e2876335f4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第四条（节选）　胶东调水工作应当坚持统筹规划、科学调度、保障重点、兼顾沿线和安全高效的原则。
并列原则核对
-/
def check_9575b7730ced_4 : Rule := ⟨.principles, "胶东调水工作", "坚持", "统筹规划", ["科学调度", "保障重点", "兼顾沿线和安全高效"]⟩
theorem rule_9575b7730ced_4 (e : Evidence) :
    review check_9575b7730ced_4 e = .unmet ↔ gap check_9575b7730ced_4 e :=
  gap_iff check_9575b7730ced_4 e
example : tests check_9575b7730ced_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第三条（节选）　节约用水工作应当遵循科学规划、统筹兼顾、总量控制、高效利用、因地制宜、分类指导的原则，
并列原则核对
-/
def check_227739402b9a_3 : Rule := ⟨.principles, "节约用水工作", "遵循", "科学规划", ["统筹兼顾", "总量控制", "高效利用", "因地制宜", "分类指导"]⟩
theorem rule_227739402b9a_3 (e : Evidence) :
    review check_227739402b9a_3 e = .unmet ↔ gap check_227739402b9a_3 e :=
  gap_iff check_227739402b9a_3 e
example : tests check_227739402b9a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第四条（节选）　规划的生态环境影响评价工作应当坚持客观、公正、公开的原则，
并列原则核对
-/
def check_93c4d81f64b3_4 : Rule := ⟨.principles, "规划的生态环境影响评价工作", "坚持", "客观", ["公正", "公开"]⟩
theorem rule_93c4d81f64b3_4 (e : Evidence) :
    review check_93c4d81f64b3_4 e = .unmet ↔ gap check_93c4d81f64b3_4 e :=
  gap_iff check_93c4d81f64b3_4 e
example : tests check_93c4d81f64b3_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第三条（节选）　实施财政监督，应当遵循合法、客观、公开、公正的原则，
并列原则核对
-/
def check_cd437c1825a7_3 : Rule := ⟨.principles, "实施财政监督，", "遵循", "合法", ["客观", "公开", "公正"]⟩
theorem rule_cd437c1825a7_3 (e : Evidence) :
    review check_cd437c1825a7_3 e = .unmet ↔ gap check_cd437c1825a7_3 e :=
  gap_iff check_cd437c1825a7_3 e
example : tests check_cd437c1825a7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第十八条（节选）　县级以上人民政府财政部门及其财政监督人员实施监督检查时，应当遵守国家有关保密规定，
规定要求核对
-/
def check_cd437c1825a7_18 : Rule := ⟨.provisions, "县级以上人民政府财政部门及其财政监督人员实施监督检查时，", "遵守", "国家有关保密规定", []⟩
theorem rule_cd437c1825a7_18 (e : Evidence) :
    review check_cd437c1825a7_18 e = .unmet ↔ gap check_cd437c1825a7_18 e :=
  gap_iff check_cd437c1825a7_18 e
example : tests check_cd437c1825a7_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第二十九条（节选）　退役军人在接受学历教育时，按照国家有关规定享受学费减免和助学金资助等国家教育资助政策，并应当遵守学生行为规范和所在学校的管理制度。
规定要求核对
-/
def check_264d51e8f2ad_29 : Rule := ⟨.provisions, "退役军人在接受学历教育时，按照国家有关规定享受学费减免和助学金资助等国家教育资助政策，并", "遵守", "学生行为规范和所在学校的管理制度", []⟩
theorem rule_264d51e8f2ad_29 (e : Evidence) :
    review check_264d51e8f2ad_29 e = .unmet ↔ gap check_264d51e8f2ad_29 e :=
  gap_iff check_264d51e8f2ad_29 e
example : tests check_264d51e8f2ad_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第八条（节选）　通信基础设施的规划和建设应当遵循统筹规划、合理布局、共建共享、保障安全的原则，
并列原则核对
-/
def check_4df7a8190f50_8 : Rule := ⟨.principles, "通信基础设施的规划和建设", "遵循", "统筹规划", ["合理布局", "共建共享", "保障安全"]⟩
theorem rule_4df7a8190f50_8 (e : Evidence) :
    review check_4df7a8190f50_8 e = .unmet ↔ gap check_4df7a8190f50_8 e :=
  gap_iff check_4df7a8190f50_8 e
example : tests check_4df7a8190f50_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第二十二条（节选）　通信基础设施建设应当符合电磁辐射安全标准。
标准规范核对
-/
def check_4df7a8190f50_22 : Rule := ⟨.technical, "通信基础设施建设", "符合", "电磁辐射安全标准", []⟩
theorem rule_4df7a8190f50_22 (e : Evidence) :
    review check_4df7a8190f50_22 e = .unmet ↔ gap check_4df7a8190f50_22 e :=
  gap_iff check_4df7a8190f50_22 e
example : tests check_4df7a8190f50_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第三条（节选）　道路运输工作应当遵循科学发展、统筹规划、节能环保、安全便捷的原则。
并列原则核对
-/
def check_9086c9792e3b_3 : Rule := ⟨.principles, "道路运输工作", "遵循", "科学发展", ["统筹规划", "节能环保", "安全便捷"]⟩
theorem rule_9086c9792e3b_3 (e : Evidence) :
    review check_9086c9792e3b_3 e = .unmet ↔ gap check_9086c9792e3b_3 e :=
  gap_iff check_9086c9792e3b_3 e
example : tests check_9086c9792e3b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第二十二条（节选）　从事渔业生产、载人游览、海上垂钓等活动使用的船舶和渔具，应当符合安全和生态保护的要求。
规定要求核对
-/
def check_14f0b1457cd0_22 : Rule := ⟨.provisions, "从事渔业生产、载人游览、海上垂钓等活动使用的船舶和渔具，", "符合", "安全和生态保护的要求", []⟩
theorem rule_14f0b1457cd0_22 (e : Evidence) :
    review check_14f0b1457cd0_22 e = .unmet ↔ gap check_14f0b1457cd0_22 e :=
  gap_iff check_14f0b1457cd0_22 e
example : tests check_14f0b1457cd0_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第十二条（节选）　编制防震减灾规划，应当遵循突出重点、全面防御、统筹安排、合理布局的原则。
并列原则核对
-/
def check_b9015641e74c_12 : Rule := ⟨.principles, "编制防震减灾规划，", "遵循", "突出重点", ["全面防御", "统筹安排", "合理布局"]⟩
theorem rule_b9015641e74c_12 (e : Evidence) :
    review check_b9015641e74c_12 e = .unmet ↔ gap check_b9015641e74c_12 e :=
  gap_iff check_b9015641e74c_12 e
example : tests check_b9015641e74c_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第四条（节选）　保税港区的建设和发展，应当坚持先行先试、体制创新、统一协调、精简高效的原则。
并列原则核对
-/
def check_39e54b726faf_4 : Rule := ⟨.principles, "保税港区的建设和发展，", "坚持", "先行先试", ["体制创新", "统一协调", "精简高效"]⟩
theorem rule_39e54b726faf_4 (e : Evidence) :
    review check_39e54b726faf_4 e = .unmet ↔ gap check_39e54b726faf_4 e :=
  gap_iff check_39e54b726faf_4 e
example : tests check_39e54b726faf_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第七条（节选）　未成年人应当遵守法律法规及社会公共道德规范，
规定要求核对
-/
def check_0384efc776c0_7 : Rule := ⟨.provisions, "未成年人", "遵守", "法律法规及社会公共道德规范", []⟩
theorem rule_0384efc776c0_7 (e : Evidence) :
    review check_0384efc776c0_7 e = .unmet ↔ gap check_0384efc776c0_7 e :=
  gap_iff check_0384efc776c0_7 e
example : tests check_0384efc776c0_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第三条（节选）　风景名胜区工作应当遵循科学规划、统一管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_9e65b85b63f3_3 : Rule := ⟨.principles, "风景名胜区工作", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_9e65b85b63f3_3 (e : Evidence) :
    review check_9e65b85b63f3_3 e = .unmet ↔ gap check_9e65b85b63f3_3 e :=
  gap_iff check_9e65b85b63f3_3 e
example : tests check_9e65b85b63f3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第十三条（节选）　编制风景名胜区规划，应当坚持保护优先、利用服从保护的原则，
并列原则核对
-/
def check_9e65b85b63f3_13 : Rule := ⟨.principles, "编制风景名胜区规划，", "坚持", "保护优先", ["利用服从保护"]⟩
theorem rule_9e65b85b63f3_13 (e : Evidence) :
    review check_9e65b85b63f3_13 e = .unmet ↔ gap check_9e65b85b63f3_13 e :=
  gap_iff check_9e65b85b63f3_13 e
example : tests check_9e65b85b63f3_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第二十八条（节选）　风景名胜区内的建设项目应当符合风景名胜区规划。
规划方案核对
-/
def check_9e65b85b63f3_28 : Rule := ⟨.planning, "风景名胜区内的建设项目", "符合", "风景名胜区规划", []⟩
theorem rule_9e65b85b63f3_28 (e : Evidence) :
    review check_9e65b85b63f3_28 e = .unmet ↔ gap check_9e65b85b63f3_28 e :=
  gap_iff check_9e65b85b63f3_28 e
example : tests check_9e65b85b63f3_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第三十七条（节选）　风景名胜区内的单位、居民和游客，应当遵守风景名胜区的各项管理制度。
规定要求核对
-/
def check_9e65b85b63f3_37 : Rule := ⟨.provisions, "风景名胜区内的单位、居民和游客，", "遵守", "风景名胜区的各项管理制度", []⟩
theorem rule_9e65b85b63f3_37 (e : Evidence) :
    review check_9e65b85b63f3_37 e = .unmet ↔ gap check_9e65b85b63f3_37 e :=
  gap_iff check_9e65b85b63f3_37 e
example : tests check_9e65b85b63f3_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第九条（节选）　黄河三角洲生态保护规划应当符合黄河流域生态保护和高质量发展规划纲要、黄河流域综合规划、黄河入海河口整治规划等国家有关规划的要求，
规划方案核对
-/
def check_f5922f2417db_9 : Rule := ⟨.planning, "黄河三角洲生态保护规划", "符合", "黄河流域生态保护和高质量发展规划纲要、黄河流域综合规划、黄河入海河口整治规划等国家有关规划的要求", []⟩
theorem rule_f5922f2417db_9 (e : Evidence) :
    review check_f5922f2417db_9 e = .unmet ↔ gap check_f5922f2417db_9 e :=
  gap_iff check_f5922f2417db_9 e
example : tests check_f5922f2417db_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第十条（节选）　黄河三角洲所在地设区的市、县（市、区）人民政府及其有关部门编制区域规划、专项规划，应当符合黄河三角洲生态保护规划的要求。
规划方案核对
-/
def check_f5922f2417db_10 : Rule := ⟨.planning, "黄河三角洲所在地设区的市、县（市、区）人民政府及其有关部门编制区域规划、专项规划，", "符合", "黄河三角洲生态保护规划的要求", []⟩
theorem rule_f5922f2417db_10 (e : Evidence) :
    review check_f5922f2417db_10 e = .unmet ↔ gap check_f5922f2417db_10 e :=
  gap_iff check_f5922f2417db_10 e
example : tests check_f5922f2417db_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第十一条（节选）　在黄河三角洲进行城乡建设、交通、水利、工业、农业、渔业、旅游、油气勘探开发以及气候资源开发利用等活动，应当符合黄河三角洲生态保护规划，
规划方案核对
-/
def check_f5922f2417db_11 : Rule := ⟨.planning, "在黄河三角洲进行城乡建设、交通、水利、工业、农业、渔业、旅游、油气勘探开发以及气候资源开发利用等活动，", "符合", "黄河三角洲生态保护规划", []⟩
theorem rule_f5922f2417db_11 (e : Evidence) :
    review check_f5922f2417db_11 e = .unmet ↔ gap check_f5922f2417db_11 e :=
  gap_iff check_f5922f2417db_11 e
example : tests check_f5922f2417db_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第十条（节选）　河道整治与建设应当符合黄河流域综合规划、黄河流域防洪规划以及国家规定的防洪标准和其他有关技术要求，
标准规范核对
-/
def check_538932b88f87_10 : Rule := ⟨.technical, "河道整治与建设", "符合", "黄河流域综合规划、黄河流域防洪规划以及国家规定的防洪标准和其他有关技术要求", []⟩
theorem rule_538932b88f87_10 (e : Evidence) :
    review check_538932b88f87_10 e = .unmet ↔ gap check_538932b88f87_10 e :=
  gap_iff check_538932b88f87_10 e
example : tests check_538932b88f87_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第十八条（节选）　县级以上人民政府制定的滩区、蓄滞洪区利用规划，应当符合黄河流域综合规划，
规划方案核对
-/
def check_538932b88f87_18 : Rule := ⟨.planning, "县级以上人民政府制定的滩区、蓄滞洪区利用规划，", "符合", "黄河流域综合规划", []⟩
theorem rule_538932b88f87_18 (e : Evidence) :
    review check_538932b88f87_18 e = .unmet ↔ gap check_538932b88f87_18 e :=
  gap_iff check_538932b88f87_18 e
example : tests check_538932b88f87_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第三十九条（节选）　在河口进行城市、工业、交通、农业、渔业、牧业、旅游等建设，应当符合黄河入海河口整治规划，
规划方案核对
-/
def check_538932b88f87_39 : Rule := ⟨.planning, "在河口进行城市、工业、交通、农业、渔业、牧业、旅游等建设，", "符合", "黄河入海河口整治规划", []⟩
theorem rule_538932b88f87_39 (e : Evidence) :
    review check_538932b88f87_39 e = .unmet ↔ gap check_538932b88f87_39 e :=
  gap_iff check_538932b88f87_39 e
example : tests check_538932b88f87_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第十九条（节选）　在黄河河道管理范围内修建的防洪自保工程以及在黄河滩区内修建的村台、撤退道路等避洪设施，应当符合国家规定的防洪标准和有关技术要求。
标准规范核对
-/
def check_cf0311615987_19 : Rule := ⟨.technical, "在黄河河道管理范围内修建的防洪自保工程以及在黄河滩区内修建的村台、撤退道路等避洪设施，", "符合", "国家规定的防洪标准和有关技术要求", []⟩
theorem rule_cf0311615987_19 (e : Evidence) :
    review check_cf0311615987_19 e = .unmet ↔ gap check_cf0311615987_19 e :=
  gap_iff check_cf0311615987_19 e
example : tests check_cf0311615987_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第三条（节选）　齐长城保护应当遵循科学规划、原状保护、合理利用、属地管理的原则，
并列原则核对
-/
def check_9b110b0239be_3 : Rule := ⟨.principles, "齐长城保护", "遵循", "科学规划", ["原状保护", "合理利用", "属地管理"]⟩
theorem rule_9b110b0239be_3 (e : Evidence) :
    review check_9b110b0239be_3 e = .unmet ↔ gap check_9b110b0239be_3 e :=
  gap_iff check_9b110b0239be_3 e
example : tests check_9b110b0239be_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第十八条（节选）　泰山风景名胜区详细规划，应当符合风景名胜区总体规划，
规划方案核对
-/
def check_d05e811d8f05_18 : Rule := ⟨.planning, "泰山风景名胜区详细规划，", "符合", "风景名胜区总体规划", []⟩
theorem rule_d05e811d8f05_18 (e : Evidence) :
    review check_d05e811d8f05_18 e = .unmet ↔ gap check_d05e811d8f05_18 e :=
  gap_iff check_d05e811d8f05_18 e
example : tests check_d05e811d8f05_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
