import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第二十五条（节选）　学生应当遵守学生行为规范和学校管理制度，
规定要求核对
-/
def check_ff0a24b463c4_25 : Rule := ⟨.provisions, "学生", "遵守", "学生行为规范和学校管理制度", []⟩
theorem rule_ff0a24b463c4_25 (e : Evidence) :
    review check_ff0a24b463c4_25 e = .unmet ↔ gap check_ff0a24b463c4_25 e :=
  gap_iff check_ff0a24b463c4_25 e
example : tests check_ff0a24b463c4_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第三十条（节选）　学校建设应当符合国家规定的办学标准、选址要求和建设标准，
标准规范核对
-/
def check_ff0a24b463c4_30 : Rule := ⟨.technical, "学校建设", "符合", "国家规定的办学标准、选址要求和建设标准", []⟩
theorem rule_ff0a24b463c4_30 (e : Evidence) :
    review check_ff0a24b463c4_30 e = .unmet ↔ gap check_ff0a24b463c4_30 e :=
  gap_iff check_ff0a24b463c4_30 e
example : tests check_ff0a24b463c4_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第十条（节选）　交通建设必须坚持先勘察、后设计、再施工的原则，
并列原则核对
-/
def check_23f9fa0dddb8_10 : Rule := ⟨.principles, "交通建设", "坚持", "先勘察", ["后设计", "再施工"]⟩
theorem rule_23f9fa0dddb8_10 (e : Evidence) :
    review check_23f9fa0dddb8_10 e = .unmet ↔ gap check_23f9fa0dddb8_10 e :=
  gap_iff check_23f9fa0dddb8_10 e
example : tests check_23f9fa0dddb8_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第三条（节选）　企业工会是中华全国总工会的基层组织，应当遵守宪法和法律法规，
规定要求核对
-/
def check_a5e0560f81e7_3 : Rule := ⟨.provisions, "企业工会是中华全国总工会的基层组织，", "遵守", "宪法和法律法规", []⟩
theorem rule_a5e0560f81e7_3 (e : Evidence) :
    review check_a5e0560f81e7_3 e = .unmet ↔ gap check_a5e0560f81e7_3 e :=
  gap_iff check_a5e0560f81e7_3 e
example : tests check_a5e0560f81e7_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第十六条（节选）　茶叶衍生品的加工应当符合法律法规和相关技术标准的规定。
规定要求核对
-/
def check_77bfe32ea24e_16 : Rule := ⟨.provisions, "茶叶衍生品的加工", "符合", "法律法规和相关技术标准的规定", []⟩
theorem rule_77bfe32ea24e_16 (e : Evidence) :
    review check_77bfe32ea24e_16 e = .unmet ↔ gap check_77bfe32ea24e_16 e :=
  gap_iff check_77bfe32ea24e_16 e
example : tests check_77bfe32ea24e_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第三条（节选）　信息化工作应当遵循统筹规划、资源共享、务求实效、安全可靠的原则。
并列原则核对
-/
def check_fc111b2819ed_3 : Rule := ⟨.principles, "信息化工作", "遵循", "统筹规划", ["资源共享", "务求实效", "安全可靠"]⟩
theorem rule_fc111b2819ed_3 (e : Evidence) :
    review check_fc111b2819ed_3 e = .unmet ↔ gap check_fc111b2819ed_3 e :=
  gap_iff check_fc111b2819ed_3 e
example : tests check_fc111b2819ed_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第七条（节选）　单位和个人从事信息化工程建设、信息技术推广应用、信息资源开发利用和信息安全保障等活动，应当执行国家和省有关信息化的标准和规范。
规定要求核对
-/
def check_fc111b2819ed_7 : Rule := ⟨.provisions, "单位和个人从事信息化工程建设、信息技术推广应用、信息资源开发利用和信息安全保障等活动，", "执行", "国家和省有关信息化的标准和规范", []⟩
theorem rule_fc111b2819ed_7 (e : Evidence) :
    review check_fc111b2819ed_7 e = .unmet ↔ gap check_fc111b2819ed_7 e :=
  gap_iff check_fc111b2819ed_7 e
example : tests check_fc111b2819ed_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第三十四条（节选）　信息系统建设、使用、管理，应当遵守国家有关安全、保密规定。
规定要求核对
-/
def check_fc111b2819ed_34 : Rule := ⟨.provisions, "信息系统建设、使用、管理，", "遵守", "国家有关安全、保密规定", []⟩
theorem rule_fc111b2819ed_34 (e : Evidence) :
    review check_fc111b2819ed_34 e = .unmet ↔ gap check_fc111b2819ed_34 e :=
  gap_iff check_fc111b2819ed_34 e
example : tests check_fc111b2819ed_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第二十八条（节选）　公共图书馆应当遵守有关知识产权保护的法律、法规规定，
规定要求核对
-/
def check_50741d75a530_28 : Rule := ⟨.provisions, "公共图书馆", "遵守", "有关知识产权保护的法律、法规规定", []⟩
theorem rule_50741d75a530_28 (e : Evidence) :
    review check_50741d75a530_28 e = .unmet ↔ gap check_50741d75a530_28 e :=
  gap_iff check_50741d75a530_28 e
example : tests check_50741d75a530_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第二十条（节选）　规划和新建村镇、开发区、学校和货物集散地、大型商业网点、农贸市场等公共场所，与公路建筑控制区边界外缘的距离应当符合法律法规的规定，
规定要求核对
-/
def check_90ef4a6a5fc5_20 : Rule := ⟨.provisions, "规划和新建村镇、开发区、学校和货物集散地、大型商业网点、农贸市场等公共场所，与公路建筑控制区边界外缘的距离", "符合", "法律法规的规定", []⟩
theorem rule_90ef4a6a5fc5_20 (e : Evidence) :
    review check_90ef4a6a5fc5_20 e = .unmet ↔ gap check_90ef4a6a5fc5_20 e :=
  gap_iff check_90ef4a6a5fc5_20 e
example : tests check_90ef4a6a5fc5_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第四十一条（节选）　接受服务的老年人及其代理人、监护人应当遵守养老机构的管理制度，
规定要求核对
-/
def check_1fe3565e0c3c_41 : Rule := ⟨.provisions, "接受服务的老年人及其代理人、监护人", "遵守", "养老机构的管理制度", []⟩
theorem rule_1fe3565e0c3c_41 (e : Evidence) :
    review check_1fe3565e0c3c_41 e = .unmet ↔ gap check_1fe3565e0c3c_41 e :=
  gap_iff check_1fe3565e0c3c_41 e
example : tests check_1fe3565e0c3c_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第三条（节选）　农村五保供养工作应当遵循应保尽保、公开公平公正的原则，
并列原则核对
-/
def check_d1ef06c1e5ea_3 : Rule := ⟨.principles, "农村五保供养工作", "遵循", "应保尽保", ["公开公平公正"]⟩
theorem rule_d1ef06c1e5ea_3 (e : Evidence) :
    review check_d1ef06c1e5ea_3 e = .unmet ↔ gap check_d1ef06c1e5ea_3 e :=
  gap_iff check_d1ef06c1e5ea_3 e
example : tests check_d1ef06c1e5ea_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第二十五条（节选）　供养服务机构的设施建设应当符合抗震、消防、环保等建筑设计规范和建设标准，
标准规范核对
-/
def check_d1ef06c1e5ea_25 : Rule := ⟨.technical, "供养服务机构的设施建设", "符合", "抗震、消防、环保等建筑设计规范和建设标准", []⟩
theorem rule_d1ef06c1e5ea_25 (e : Evidence) :
    review check_d1ef06c1e5ea_25 e = .unmet ↔ gap check_d1ef06c1e5ea_25 e :=
  gap_iff check_d1ef06c1e5ea_25 e
example : tests check_d1ef06c1e5ea_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第三十二条（节选）　扶贫项目和资金管理应当遵循县为单位、整合资源、集中使用、规范审批、提高效益的原则。
并列原则核对
-/
def check_26c40f5c1c83_32 : Rule := ⟨.principles, "扶贫项目和资金管理", "遵循", "县为单位", ["整合资源", "集中使用", "规范审批", "提高效益"]⟩
theorem rule_26c40f5c1c83_32 (e : Evidence) :
    review check_26c40f5c1c83_32 e = .unmet ↔ gap check_26c40f5c1c83_32 e :=
  gap_iff check_26c40f5c1c83_32 e
example : tests check_26c40f5c1c83_32 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第二十一条（节选）　向农民收取电费，必须执行国家和省人民政府的规定，
规定要求核对
-/
def check_b9f8042eab38_21 : Rule := ⟨.provisions, "向农民收取电费，", "执行", "国家和省人民政府的规定", []⟩
theorem rule_b9f8042eab38_21 (e : Evidence) :
    review check_b9f8042eab38_21 e = .unmet ↔ gap check_b9f8042eab38_21 e :=
  gap_iff check_b9f8042eab38_21 e
example : tests check_b9f8042eab38_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第七条（节选）　分洪区内的基本建设，必须符合分洪区防洪规划。
规划方案核对
-/
def check_65e679f0a48d_7 : Rule := ⟨.planning, "分洪区内的基本建设，", "符合", "分洪区防洪规划", []⟩
theorem rule_65e679f0a48d_7 (e : Evidence) :
    review check_65e679f0a48d_7 e = .unmet ↔ gap check_65e679f0a48d_7 e :=
  gap_iff check_65e679f0a48d_7 e
example : tests check_65e679f0a48d_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第十六条（节选）　在分洪区内新建、扩建、改建房屋及其他建筑物，必须符合国家和省制定的防洪标准及建筑设计标准。
标准规范核对
-/
def check_65e679f0a48d_16 : Rule := ⟨.technical, "在分洪区内新建、扩建、改建房屋及其他建筑物，", "符合", "国家和省制定的防洪标准及建筑设计标准", []⟩
theorem rule_65e679f0a48d_16 (e : Evidence) :
    review check_65e679f0a48d_16 e = .unmet ↔ gap check_65e679f0a48d_16 e :=
  gap_iff check_65e679f0a48d_16 e
example : tests check_65e679f0a48d_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第二十二条（节选）　在地质遗迹自然保护区核心保护区和一般控制区内开展活动，应当符合法律、法规的规定。
规定要求核对
-/
def check_0c3a3bae48f9_22 : Rule := ⟨.provisions, "在地质遗迹自然保护区核心保护区和一般控制区内开展活动，", "符合", "法律、法规的规定", []⟩
theorem rule_0c3a3bae48f9_22 (e : Evidence) :
    review check_0c3a3bae48f9_22 e = .unmet ↔ gap check_0c3a3bae48f9_22 e :=
  gap_iff check_0c3a3bae48f9_22 e
example : tests check_0c3a3bae48f9_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第十六条（节选）　修建性详细规划应当符合控制性详细规划。
规划方案核对
-/
def check_8182a9dcd187_16 : Rule := ⟨.planning, "修建性详细规划", "符合", "控制性详细规划", []⟩
theorem rule_8182a9dcd187_16 (e : Evidence) :
    review check_8182a9dcd187_16 e = .unmet ↔ gap check_8182a9dcd187_16 e :=
  gap_iff check_8182a9dcd187_16 e
example : tests check_8182a9dcd187_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第九条（节选）　城市的建筑物、构筑物及其他设施应当符合国家规定的城市容貌标准，
标准规范核对
-/
def check_9cd7a1ce2d4c_9 : Rule := ⟨.technical, "城市的建筑物、构筑物及其他设施", "符合", "国家规定的城市容貌标准", []⟩
theorem rule_9cd7a1ce2d4c_9 (e : Evidence) :
    review check_9cd7a1ce2d4c_9 e = .unmet ↔ gap check_9cd7a1ce2d4c_9 e :=
  gap_iff check_9cd7a1ce2d4c_9 e
example : tests check_9cd7a1ce2d4c_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第十八条（节选）　城镇供水水质应当符合国家生活饮用水卫生标准。
标准规范核对
-/
def check_8d89cff50cae_18 : Rule := ⟨.technical, "城镇供水水质", "符合", "国家生活饮用水卫生标准", []⟩
theorem rule_8d89cff50cae_18 (e : Evidence) :
    review check_8d89cff50cae_18 e = .unmet ↔ gap check_8d89cff50cae_18 e :=
  gap_iff check_8d89cff50cae_18 e
example : tests check_8d89cff50cae_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第二十条（节选）　供水单位使用的净水剂、消毒剂等产品应当符合国家、省标准。
标准规范核对
-/
def check_8d89cff50cae_20 : Rule := ⟨.technical, "供水单位使用的净水剂、消毒剂等产品", "符合", "国家、省标准", []⟩
theorem rule_8d89cff50cae_20 (e : Evidence) :
    review check_8d89cff50cae_20 e = .unmet ↔ gap check_8d89cff50cae_20 e :=
  gap_iff check_8d89cff50cae_20 e
example : tests check_8d89cff50cae_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第四条（节选）　生产经营单位必须遵守安全生产法律、法规和标准，
标准规范核对
-/
def check_aada10e7d458_4 : Rule := ⟨.technical, "生产经营单位", "遵守", "安全生产法律、法规和标准", []⟩
theorem rule_aada10e7d458_4 (e : Evidence) :
    review check_aada10e7d458_4 e = .unmet ↔ gap check_aada10e7d458_4 e :=
  gap_iff check_aada10e7d458_4 e
example : tests check_aada10e7d458_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第三十一条（节选）　建设工程的建设、勘察、设计、施工、监理等单位应当遵守建设工程安全生产法律、法规和标准规定，
规定要求核对
-/
def check_aada10e7d458_31 : Rule := ⟨.provisions, "建设工程的建设、勘察、设计、施工、监理等单位", "遵守", "建设工程安全生产法律、法规和标准规定", []⟩
theorem rule_aada10e7d458_31 (e : Evidence) :
    review check_aada10e7d458_31 e = .unmet ↔ gap check_aada10e7d458_31 e :=
  gap_iff check_aada10e7d458_31 e
example : tests check_aada10e7d458_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第三十五条（节选）　外省宗教教职人员到本省担任主要教职的，应当符合国家有关规定，
规定要求核对
-/
def check_eb60720ae008_35 : Rule := ⟨.provisions, "外省宗教教职人员到本省担任主要教职的，", "符合", "国家有关规定", []⟩
theorem rule_eb60720ae008_35 (e : Evidence) :
    review check_eb60720ae008_35 e = .unmet ↔ gap check_eb60720ae008_35 e :=
  gap_iff check_eb60720ae008_35 e
example : tests check_eb60720ae008_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第十九条（节选）　生产、销售产品的质量、标识及包装，应当符合《产品质量法》的规定。
规定要求核对
-/
def check_eb8144c73feb_19 : Rule := ⟨.provisions, "生产、销售产品的质量、标识及包装，", "符合", "《产品质量法》的规定", []⟩
theorem rule_eb8144c73feb_19 (e : Evidence) :
    review check_eb8144c73feb_19 e = .unmet ↔ gap check_eb8144c73feb_19 e :=
  gap_iff check_eb8144c73feb_19 e
example : tests check_eb8144c73feb_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第十条（节选）　信息处理和信息技术产品中使用的汉语、汉字应当符合国家通用语言文字的规范和标准。
标准规范核对
-/
def check_bedfb3cb109e_10 : Rule := ⟨.technical, "信息处理和信息技术产品中使用的汉语、汉字", "符合", "国家通用语言文字的规范和标准", []⟩
theorem rule_bedfb3cb109e_10 (e : Evidence) :
    review check_bedfb3cb109e_10 e = .unmet ↔ gap check_bedfb3cb109e_10 e :=
  gap_iff check_bedfb3cb109e_10 e
example : tests check_bedfb3cb109e_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第十三条（节选）　房地产开发项目的设计、施工，必须符合国家和省的有关标准和规范，
规定要求核对
-/
def check_fda55aeaff0f_13 : Rule := ⟨.provisions, "房地产开发项目的设计、施工，", "符合", "国家和省的有关标准和规范", []⟩
theorem rule_fda55aeaff0f_13 (e : Evidence) :
    review check_fda55aeaff0f_13 e = .unmet ↔ gap check_fda55aeaff0f_13 e :=
  gap_iff check_fda55aeaff0f_13 e
example : tests check_fda55aeaff0f_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第二十一条（节选）　房地产开发企业预售商品房，必须符合《房地产管理法》的规定，
规定要求核对
-/
def check_fda55aeaff0f_21 : Rule := ⟨.provisions, "房地产开发企业预售商品房，", "符合", "《房地产管理法》的规定", []⟩
theorem rule_fda55aeaff0f_21 (e : Evidence) :
    review check_fda55aeaff0f_21 e = .unmet ↔ gap check_fda55aeaff0f_21 e :=
  gap_iff check_fda55aeaff0f_21 e
example : tests check_fda55aeaff0f_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第三十二条（节选）　劳动模范、先进生产（工作）者和五一劳动奖状（章）等先进集体、个人的评选，应当坚持公开、公平、公正的原则，
并列原则核对
-/
def check_6d2ca807370c_32 : Rule := ⟨.principles, "劳动模范、先进生产（工作）者和五一劳动奖状（章）等先进集体、个人的评选，", "坚持", "公开", ["公平", "公正"]⟩
theorem rule_6d2ca807370c_32 (e : Evidence) :
    review check_6d2ca807370c_32 e = .unmet ↔ gap check_6d2ca807370c_32 e :=
  gap_iff check_6d2ca807370c_32 e
example : tests check_6d2ca807370c_32 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第三十七条（节选）　工会经费的使用和管理必须遵守法律法规以及上级工会的有关规定，
规定要求核对
-/
def check_6d2ca807370c_37 : Rule := ⟨.provisions, "工会经费的使用和管理", "遵守", "法律法规以及上级工会的有关规定", []⟩
theorem rule_6d2ca807370c_37 (e : Evidence) :
    review check_6d2ca807370c_37 e = .unmet ↔ gap check_6d2ca807370c_37 e :=
  gap_iff check_6d2ca807370c_37 e
example : tests check_6d2ca807370c_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第七条（节选）　广告使用的图像、语言文字、汉语拼音、计量单位等应当符合国家有关规定。
规定要求核对
-/
def check_926344260f0c_7 : Rule := ⟨.provisions, "广告使用的图像、语言文字、汉语拼音、计量单位等", "符合", "国家有关规定", []⟩
theorem rule_926344260f0c_7 (e : Evidence) :
    review check_926344260f0c_7 e = .unmet ↔ gap check_926344260f0c_7 e :=
  gap_iff check_926344260f0c_7 e
example : tests check_926344260f0c_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第二十一条（节选）　学校、幼儿园、托儿所校舍和其他设施建设应当符合国家抗震设防、消防、环境保护等规定，
规定要求核对
-/
def check_e363feb4d1f9_21 : Rule := ⟨.provisions, "学校、幼儿园、托儿所校舍和其他设施建设", "符合", "国家抗震设防、消防、环境保护等规定", []⟩
theorem rule_e363feb4d1f9_21 (e : Evidence) :
    review check_e363feb4d1f9_21 e = .unmet ↔ gap check_e363feb4d1f9_21 e :=
  gap_iff check_e363feb4d1f9_21 e
example : tests check_e363feb4d1f9_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第二十条（节选）　大气环境影响评价、建设规划、设计以及建设工程等使用的气象资料，必须符合国家气象技术标准。
标准规范核对
-/
def check_cb57d4479c58_20 : Rule := ⟨.technical, "大气环境影响评价、建设规划、设计以及建设工程等使用的气象资料，", "符合", "国家气象技术标准", []⟩
theorem rule_cb57d4479c58_20 (e : Evidence) :
    review check_cb57d4479c58_20 e = .unmet ↔ gap check_cb57d4479c58_20 e :=
  gap_iff check_cb57d4479c58_20 e
example : tests check_cb57d4479c58_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第二十一条（节选）　升放无人驾驶自由气球、系留气球活动，应当符合气象主管机构制定的技术规范。
标准规范核对
-/
def check_cb57d4479c58_21 : Rule := ⟨.technical, "升放无人驾驶自由气球、系留气球活动，", "符合", "气象主管机构制定的技术规范", []⟩
theorem rule_cb57d4479c58_21 (e : Evidence) :
    review check_cb57d4479c58_21 e = .unmet ↔ gap check_cb57d4479c58_21 e :=
  gap_iff check_cb57d4479c58_21 e
example : tests check_cb57d4479c58_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第二十二条（节选）　从事水土保持的方案编制、工程监理、监测和技术评估等技术服务机构，应当执行国家有关技术标准、规范和规程，
标准规范核对
-/
def check_278d154d3bcf_22 : Rule := ⟨.technical, "从事水土保持的方案编制、工程监理、监测和技术评估等技术服务机构，", "执行", "国家有关技术标准、规范和规程", []⟩
theorem rule_278d154d3bcf_22 (e : Evidence) :
    review check_278d154d3bcf_22 e = .unmet ↔ gap check_278d154d3bcf_22 e :=
  gap_iff check_278d154d3bcf_22 e
example : tests check_278d154d3bcf_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第十二条（节选）　开采地下水应当遵循总量控制、优化配置的原则，
并列原则核对
-/
def check_516d8b90dda1_12 : Rule := ⟨.principles, "开采地下水", "遵循", "总量控制", ["优化配置"]⟩
theorem rule_516d8b90dda1_12 (e : Evidence) :
    review check_516d8b90dda1_12 e = .unmet ↔ gap check_516d8b90dda1_12 e :=
  gap_iff check_516d8b90dda1_12 e
example : tests check_516d8b90dda1_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第十四条（节选）　开发利用水能资源应当符合水资源规划和国家水能资源开发利用的管理要求。
规定要求核对
-/
def check_516d8b90dda1_14 : Rule := ⟨.provisions, "开发利用水能资源", "符合", "水资源规划和国家水能资源开发利用的管理要求", []⟩
theorem rule_516d8b90dda1_14 (e : Evidence) :
    review check_516d8b90dda1_14 e = .unmet ↔ gap check_516d8b90dda1_14 e :=
  gap_iff check_516d8b90dda1_14 e
example : tests check_516d8b90dda1_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第八条（节选）　矿山开采必须执行不同矿种的矿山安全规程和行业技术规范。
标准规范核对
-/
def check_1b9e4bea41df_8 : Rule := ⟨.technical, "矿山开采", "执行", "不同矿种的矿山安全规程和行业技术规范", []⟩
theorem rule_1b9e4bea41df_8 (e : Evidence) :
    review check_1b9e4bea41df_8 e = .unmet ↔ gap check_1b9e4bea41df_8 e :=
  gap_iff check_1b9e4bea41df_8 e
example : tests check_1b9e4bea41df_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第十四条（节选）　准予登记的电动自行车、残疾人机动轮椅车必须符合国家非机动车安全技术标准。
标准规范核对
-/
def check_c95c89e21102_14 : Rule := ⟨.technical, "准予登记的电动自行车、残疾人机动轮椅车", "符合", "国家非机动车安全技术标准", []⟩
theorem rule_c95c89e21102_14 (e : Evidence) :
    review check_c95c89e21102_14 e = .unmet ↔ gap check_c95c89e21102_14 e :=
  gap_iff check_c95c89e21102_14 e
example : tests check_c95c89e21102_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第三十一条（节选）　驾驶非机动车在道路上行驶应当遵守有关交通安全的规定，
规定要求核对
-/
def check_c95c89e21102_31 : Rule := ⟨.provisions, "驾驶非机动车在道路上行驶", "遵守", "有关交通安全的规定", []⟩
theorem rule_c95c89e21102_31 (e : Evidence) :
    review check_c95c89e21102_31 e = .unmet ↔ gap check_c95c89e21102_31 e :=
  gap_iff check_c95c89e21102_31 e
example : tests check_c95c89e21102_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第三十四条（节选）　高速公路限速标志标明的时速，应当符合国家有关技术标准，
标准规范核对
-/
def check_c95c89e21102_34 : Rule := ⟨.technical, "高速公路限速标志标明的时速，", "符合", "国家有关技术标准", []⟩
theorem rule_c95c89e21102_34 (e : Evidence) :
    review check_c95c89e21102_34 e = .unmet ↔ gap check_c95c89e21102_34 e :=
  gap_iff check_c95c89e21102_34 e
example : tests check_c95c89e21102_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第九条（节选）　本省境内长江的防洪规划，必须符合国务院批准的长江流域防洪规划。
规划方案核对
-/
def check_b04108c9d107_9 : Rule := ⟨.planning, "本省境内长江的防洪规划，", "符合", "国务院批准的长江流域防洪规划", []⟩
theorem rule_b04108c9d107_9 (e : Evidence) :
    review check_b04108c9d107_9 e = .unmet ↔ gap check_b04108c9d107_9 e :=
  gap_iff check_b04108c9d107_9 e
example : tests check_b04108c9d107_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第十六条（节选）　分洪区内的基本建设，必须符合分洪区防洪规划，
规划方案核对
-/
def check_b04108c9d107_16 : Rule := ⟨.planning, "分洪区内的基本建设，", "符合", "分洪区防洪规划", []⟩
theorem rule_b04108c9d107_16 (e : Evidence) :
    review check_b04108c9d107_16 e = .unmet ↔ gap check_b04108c9d107_16 e :=
  gap_iff check_b04108c9d107_16 e
example : tests check_b04108c9d107_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第十六条（节选）　动物实验环境设施及饲料、笼具、垫料、饮水应当符合国家标准和相关要求。
规定要求核对
-/
def check_2128ffcf33db_16 : Rule := ⟨.provisions, "动物实验环境设施及饲料、笼具、垫料、饮水", "符合", "国家标准和相关要求", []⟩
theorem rule_2128ffcf33db_16 (e : Evidence) :
    review check_2128ffcf33db_16 e = .unmet ↔ gap check_2128ffcf33db_16 e :=
  gap_iff check_2128ffcf33db_16 e
example : tests check_2128ffcf33db_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第四十六条（节选）　职业中介机构开展业务活动，应当遵循合法、诚实信用、公平、公开的原则。
并列原则核对
-/
def check_436973e351c5_46 : Rule := ⟨.principles, "职业中介机构开展业务活动，", "遵循", "合法", ["诚实信用", "公平", "公开"]⟩
theorem rule_436973e351c5_46 (e : Evidence) :
    review check_436973e351c5_46 e = .unmet ↔ gap check_436973e351c5_46 e :=
  gap_iff check_436973e351c5_46 e
example : tests check_436973e351c5_46 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第十条（节选）　设立广播电视播出机构，应当符合国家有关规定，
规定要求核对
-/
def check_361ff688f952_10 : Rule := ⟨.provisions, "设立广播电视播出机构，", "符合", "国家有关规定", []⟩
theorem rule_361ff688f952_10 (e : Evidence) :
    review check_361ff688f952_10 e = .unmet ↔ gap check_361ff688f952_10 e :=
  gap_iff check_361ff688f952_10 e
example : tests check_361ff688f952_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第十四条（节选）　城市有线广播电视传输覆盖网地下管线工程应当符合城市地下管线综合规划，
规划方案核对
-/
def check_361ff688f952_14 : Rule := ⟨.planning, "城市有线广播电视传输覆盖网地下管线工程", "符合", "城市地下管线综合规划", []⟩
theorem rule_361ff688f952_14 (e : Evidence) :
    review check_361ff688f952_14 e = .unmet ↔ gap check_361ff688f952_14 e :=
  gap_iff check_361ff688f952_14 e
example : tests check_361ff688f952_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第二十七条（节选）　广播电视节目、信息网络视听节目和公共视听载体视听节目应当符合法律法规有关规定，
规定要求核对
-/
def check_361ff688f952_27 : Rule := ⟨.provisions, "广播电视节目、信息网络视听节目和公共视听载体视听节目", "符合", "法律法规有关规定", []⟩
theorem rule_361ff688f952_27 (e : Evidence) :
    review check_361ff688f952_27 e = .unmet ↔ gap check_361ff688f952_27 e :=
  gap_iff check_361ff688f952_27 e
example : tests check_361ff688f952_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第四条（节选）　数据发展应当坚持统筹规划、创新引领、共享开放、深化应用、保障安全的原则。
并列原则核对
-/
def check_20f8718c0a5b_4 : Rule := ⟨.principles, "数据发展", "坚持", "统筹规划", ["创新引领", "共享开放", "深化应用", "保障安全"]⟩
theorem rule_20f8718c0a5b_4 (e : Evidence) :
    review check_20f8718c0a5b_4 e = .unmet ↔ gap check_20f8718c0a5b_4 e :=
  gap_iff check_20f8718c0a5b_4 e
example : tests check_20f8718c0a5b_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第二十四条（节选）　国有旅游资源经营权依法出让的，应当遵循公开、公平和公正的原则，
并列原则核对
-/
def check_f1ee77ccddae_24 : Rule := ⟨.principles, "国有旅游资源经营权依法出让的，", "遵循", "公开", ["公平和公正"]⟩
theorem rule_f1ee77ccddae_24 (e : Evidence) :
    review check_f1ee77ccddae_24 e = .unmet ↔ gap check_f1ee77ccddae_24 e :=
  gap_iff check_f1ee77ccddae_24 e
example : tests check_f1ee77ccddae_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第三十一条（节选）　旅游经营者提供的旅游产品、服务和设施，应当符合国家标准、行业标准和地方标准。
标准规范核对
-/
def check_f1ee77ccddae_31 : Rule := ⟨.technical, "旅游经营者提供的旅游产品、服务和设施，", "符合", "国家标准、行业标准和地方标准", []⟩
theorem rule_f1ee77ccddae_31 (e : Evidence) :
    review check_f1ee77ccddae_31 e = .unmet ↔ gap check_f1ee77ccddae_31 e :=
  gap_iff check_f1ee77ccddae_31 e
example : tests check_f1ee77ccddae_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第十六条（节选）　建设固定台址的无线电台（站）的选址，应当符合国土空间规划的要求，
规划方案核对
-/
def check_f4f7a9a06d81_16 : Rule := ⟨.planning, "建设固定台址的无线电台（站）的选址，", "符合", "国土空间规划的要求", []⟩
theorem rule_f4f7a9a06d81_16 (e : Evidence) :
    review check_f4f7a9a06d81_16 e = .unmet ↔ gap check_f4f7a9a06d81_16 e :=
  gap_iff check_f4f7a9a06d81_16 e
example : tests check_f4f7a9a06d81_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第二十七条（节选）　生产、维修、使用民用无人驾驶航空器系统，应当遵守无线电管理法律法规以及国家有关规定。
规定要求核对
-/
def check_f4f7a9a06d81_27 : Rule := ⟨.provisions, "生产、维修、使用民用无人驾驶航空器系统，", "遵守", "无线电管理法律法规以及国家有关规定", []⟩
theorem rule_f4f7a9a06d81_27 (e : Evidence) :
    review check_f4f7a9a06d81_27 e = .unmet ↔ gap check_f4f7a9a06d81_27 e :=
  gap_iff check_f4f7a9a06d81_27 e
example : tests check_f4f7a9a06d81_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第三十三条（节选）　公布档案应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_068a878dedaa_33 : Rule := ⟨.provisions, "公布档案", "遵守", "有关法律、法规的规定", []⟩
theorem rule_068a878dedaa_33 (e : Evidence) :
    review check_068a878dedaa_33 e = .unmet ↔ gap check_068a878dedaa_33 e :=
  gap_iff check_068a878dedaa_33 e
example : tests check_068a878dedaa_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第十三条（节选）　气候资源探测及其资料的收集、处理、存储、传输、发布等，应当符合国家有关标准、技术规范和保密规定。
规定要求核对
-/
def check_abc73e5515db_13 : Rule := ⟨.provisions, "气候资源探测及其资料的收集、处理、存储、传输、发布等，", "符合", "国家有关标准、技术规范和保密规定", []⟩
theorem rule_abc73e5515db_13 (e : Evidence) :
    review check_abc73e5515db_13 e = .unmet ↔ gap check_abc73e5515db_13 e :=
  gap_iff check_abc73e5515db_13 e
example : tests check_abc73e5515db_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第三十三条（节选）　气候资源利用活动应当遵守国家和省制定的标准、规范和规程，
标准规范核对
-/
def check_abc73e5515db_33 : Rule := ⟨.technical, "气候资源利用活动", "遵守", "国家和省制定的标准、规范和规程", []⟩
theorem rule_abc73e5515db_33 (e : Evidence) :
    review check_abc73e5515db_33 e = .unmet ↔ gap check_abc73e5515db_33 e :=
  gap_iff check_abc73e5515db_33 e
example : tests check_abc73e5515db_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第二十四条（节选）　畜禽规模养殖排放的水污染物应当符合国家和地方排放标准。
标准规范核对
-/
def check_11584eabb1f8_24 : Rule := ⟨.technical, "畜禽规模养殖排放的水污染物", "符合", "国家和地方排放标准", []⟩
theorem rule_11584eabb1f8_24 (e : Evidence) :
    review check_11584eabb1f8_24 e = .unmet ↔ gap check_11584eabb1f8_24 e :=
  gap_iff check_11584eabb1f8_24 e
example : tests check_11584eabb1f8_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第三条（节选）　水路交通发展应当遵循科学规划、综合利用、生态优先、绿色发展、安全畅通、便民利民的原则。
并列原则核对
-/
def check_9e49b8e8a7f1_3 : Rule := ⟨.principles, "水路交通发展", "遵循", "科学规划", ["综合利用", "生态优先", "绿色发展", "安全畅通", "便民利民"]⟩
theorem rule_9e49b8e8a7f1_3 (e : Evidence) :
    review check_9e49b8e8a7f1_3 e = .unmet ↔ gap check_9e49b8e8a7f1_3 e :=
  gap_iff check_9e49b8e8a7f1_3 e
example : tests check_9e49b8e8a7f1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第三十四条（节选）　港口工程建设项目应当遵守相关法律法规和标准规范，
规定要求核对
-/
def check_9e49b8e8a7f1_34 : Rule := ⟨.provisions, "港口工程建设项目", "遵守", "相关法律法规和标准规范", []⟩
theorem rule_9e49b8e8a7f1_34 (e : Evidence) :
    review check_9e49b8e8a7f1_34 e = .unmet ↔ gap check_9e49b8e8a7f1_34 e :=
  gap_iff check_9e49b8e8a7f1_34 e
example : tests check_9e49b8e8a7f1_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第三条（节选）　河道采砂管理应当遵循生态优先、科学规划、严格控制、规范开采、依法监管的原则。
并列原则核对
-/
def check_4eae8bf072a2_3 : Rule := ⟨.principles, "河道采砂管理", "遵循", "生态优先", ["科学规划", "严格控制", "规范开采", "依法监管"]⟩
theorem rule_4eae8bf072a2_3 (e : Evidence) :
    review check_4eae8bf072a2_3 e = .unmet ↔ gap check_4eae8bf072a2_3 e :=
  gap_iff check_4eae8bf072a2_3 e
example : tests check_4eae8bf072a2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文节选
第五条（节选）　涉案财物价格认定应当遵循依法、公正、科学、合理、效率的原则。
并列原则核对
-/
def check_b5ad06b48b6d_5 : Rule := ⟨.principles, "涉案财物价格认定", "遵循", "依法", ["公正", "科学", "合理", "效率"]⟩
theorem rule_b5ad06b48b6d_5 (e : Evidence) :
    review check_b5ad06b48b6d_5 e = .unmet ↔ gap check_b5ad06b48b6d_5 e :=
  gap_iff check_b5ad06b48b6d_5 e
example : tests check_b5ad06b48b6d_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第九条（节选）　社会公众应当遵守环境保护法律法规，
规定要求核对
-/
def check_c29499afb362_9 : Rule := ⟨.provisions, "社会公众", "遵守", "环境保护法律法规", []⟩
theorem rule_c29499afb362_9 (e : Evidence) :
    review check_c29499afb362_9 e = .unmet ↔ gap check_c29499afb362_9 e :=
  gap_iff check_c29499afb362_9 e
example : tests check_c29499afb362_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第三条（节选）　湖泊保护工作应当遵循保护优先、科学规划、综合治理、永续利用的原则，
并列原则核对
-/
def check_a6386d3bf255_3 : Rule := ⟨.principles, "湖泊保护工作", "遵循", "保护优先", ["科学规划", "综合治理", "永续利用"]⟩
theorem rule_a6386d3bf255_3 (e : Evidence) :
    review check_a6386d3bf255_3 e = .unmet ↔ gap check_a6386d3bf255_3 e :=
  gap_iff check_a6386d3bf255_3 e
example : tests check_a6386d3bf255_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第十五条（节选）　新建住宅物业区域内的供水、供电、供气、供热等专业经营设施设备，应当符合国家技术标准和技术规范，
标准规范核对
-/
def check_298c3d502484_15 : Rule := ⟨.technical, "新建住宅物业区域内的供水、供电、供气、供热等专业经营设施设备，", "符合", "国家技术标准和技术规范", []⟩
theorem rule_298c3d502484_15 (e : Evidence) :
    review check_298c3d502484_15 e = .unmet ↔ gap check_298c3d502484_15 e :=
  gap_iff check_298c3d502484_15 e
example : tests check_298c3d502484_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第三条（节选）　电力设施建设与保护应当遵循安全、科学、效能、环保的原则。
并列原则核对
-/
def check_1bdfdbe77caf_3 : Rule := ⟨.principles, "电力设施建设与保护", "遵循", "安全", ["科学", "效能", "环保"]⟩
theorem rule_1bdfdbe77caf_3 (e : Evidence) :
    review check_1bdfdbe77caf_3 e = .unmet ↔ gap check_1bdfdbe77caf_3 e :=
  gap_iff check_1bdfdbe77caf_3 e
example : tests check_1bdfdbe77caf_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第十六条（节选）　电力设施建设应当遵守环境保护法律、法规的规定，
规定要求核对
-/
def check_1bdfdbe77caf_16 : Rule := ⟨.provisions, "电力设施建设", "遵守", "环境保护法律、法规的规定", []⟩
theorem rule_1bdfdbe77caf_16 (e : Evidence) :
    review check_1bdfdbe77caf_16 e = .unmet ↔ gap check_1bdfdbe77caf_16 e :=
  gap_iff check_1bdfdbe77caf_16 e
example : tests check_1bdfdbe77caf_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第三十六条（节选）　既有住宅加装电梯应当符合建筑结构安全、消防安全、应急安全等要求，
规定要求核对
-/
def check_12ea15f0c5c4_36 : Rule := ⟨.provisions, "既有住宅加装电梯", "符合", "建筑结构安全、消防安全、应急安全等要求", []⟩
theorem rule_12ea15f0c5c4_36 (e : Evidence) :
    review check_12ea15f0c5c4_36 e = .unmet ↔ gap check_12ea15f0c5c4_36 e :=
  gap_iff check_12ea15f0c5c4_36 e
example : tests check_12ea15f0c5c4_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第二十三条（节选）　新建、改建、扩建畜禽养殖场，应当符合畜禽养殖污染防治规划，
规划方案核对
-/
def check_84aaa05e14de_23 : Rule := ⟨.planning, "新建、改建、扩建畜禽养殖场，", "符合", "畜禽养殖污染防治规划", []⟩
theorem rule_84aaa05e14de_23 (e : Evidence) :
    review check_84aaa05e14de_23 e = .unmet ↔ gap check_84aaa05e14de_23 e :=
  gap_iff check_84aaa05e14de_23 e
example : tests check_84aaa05e14de_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第三十八条（节选）　通过农业生产订单形式向农民供种的，提供的种子应当符合有关法律、法规的规定。
规定要求核对
-/
def check_359a14a5b043_38 : Rule := ⟨.provisions, "通过农业生产订单形式向农民供种的，提供的种子", "符合", "有关法律、法规的规定", []⟩
theorem rule_359a14a5b043_38 (e : Evidence) :
    review check_359a14a5b043_38 e = .unmet ↔ gap check_359a14a5b043_38 e :=
  gap_iff check_359a14a5b043_38 e
example : tests check_359a14a5b043_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第二十条（节选）　老年教育机构以及其他组织和个人提供老年教育服务，应当遵守法律法规规定，
规定要求核对
-/
def check_f8543bf344ec_20 : Rule := ⟨.provisions, "老年教育机构以及其他组织和个人提供老年教育服务，", "遵守", "法律法规规定", []⟩
theorem rule_f8543bf344ec_20 (e : Evidence) :
    review check_f8543bf344ec_20 e = .unmet ↔ gap check_f8543bf344ec_20 e :=
  gap_iff check_f8543bf344ec_20 e
example : tests check_f8543bf344ec_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第二十二条（节选）　耕地灌溉用水应当符合国家农田灌溉水质标准。
标准规范核对
-/
def check_bfd734c6c040_22 : Rule := ⟨.technical, "耕地灌溉用水", "符合", "国家农田灌溉水质标准", []⟩
theorem rule_bfd734c6c040_22 (e : Evidence) :
    review check_bfd734c6c040_22 e = .unmet ↔ gap check_bfd734c6c040_22 e :=
  gap_iff check_bfd734c6c040_22 e
example : tests check_bfd734c6c040_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第二十三条（节选）　利用非常规水源应当符合相应用途的水质标准。
标准规范核对
-/
def check_bc94d2a8ca32_23 : Rule := ⟨.technical, "利用非常规水源", "符合", "相应用途的水质标准", []⟩
theorem rule_bc94d2a8ca32_23 (e : Evidence) :
    review check_bc94d2a8ca32_23 e = .unmet ↔ gap check_bc94d2a8ca32_23 e :=
  gap_iff check_bc94d2a8ca32_23 e
example : tests check_bc94d2a8ca32_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第十条（节选）　从事药品生产活动，应当遵守药品生产质量管理规范，
标准规范核对
-/
def check_85d358200c7f_10 : Rule := ⟨.technical, "从事药品生产活动，", "遵守", "药品生产质量管理规范", []⟩
theorem rule_85d358200c7f_10 (e : Evidence) :
    review check_85d358200c7f_10 e = .unmet ↔ gap check_85d358200c7f_10 e :=
  gap_iff check_85d358200c7f_10 e
example : tests check_85d358200c7f_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第四条（节选）　行政事业性国有资产管理应当遵循安全规范、节约高效、公开透明、权责一致的原则，
并列原则核对
-/
def check_c95021a4b8fc_4 : Rule := ⟨.principles, "行政事业性国有资产管理", "遵循", "安全规范", ["节约高效", "公开透明", "权责一致"]⟩
theorem rule_c95021a4b8fc_4 (e : Evidence) :
    review check_c95021a4b8fc_4 e = .unmet ↔ gap check_c95021a4b8fc_4 e :=
  gap_iff check_c95021a4b8fc_4 e
example : tests check_c95021a4b8fc_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第二十一条（节选）　道路运输站场的建设应当符合交通运输和城乡建设总体规划，
规划方案核对
-/
def check_6c94a8a8a5c2_21 : Rule := ⟨.planning, "道路运输站场的建设", "符合", "交通运输和城乡建设总体规划", []⟩
theorem rule_6c94a8a8a5c2_21 (e : Evidence) :
    review check_6c94a8a8a5c2_21 e = .unmet ↔ gap check_6c94a8a8a5c2_21 e :=
  gap_iff check_6c94a8a8a5c2_21 e
example : tests check_6c94a8a8a5c2_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第五条（节选）　邮政企业、快递企业应当遵守国家有关安全管理规定，
规定要求核对
-/
def check_2c9507505cfe_5 : Rule := ⟨.provisions, "邮政企业、快递企业", "遵守", "国家有关安全管理规定", []⟩
theorem rule_2c9507505cfe_5 (e : Evidence) :
    review check_2c9507505cfe_5 e = .unmet ↔ gap check_2c9507505cfe_5 e :=
  gap_iff check_2c9507505cfe_5 e
example : tests check_2c9507505cfe_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第二十七条（节选）　快递企业提供的快递服务应当符合快递服务国家标准，
标准规范核对
-/
def check_2c9507505cfe_27 : Rule := ⟨.technical, "快递企业提供的快递服务", "符合", "快递服务国家标准", []⟩
theorem rule_2c9507505cfe_27 (e : Evidence) :
    review check_2c9507505cfe_27 e = .unmet ↔ gap check_2c9507505cfe_27 e :=
  gap_iff check_2c9507505cfe_27 e
example : tests check_2c9507505cfe_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第三十四条（节选）　快递企业提供快递服务的专用车辆应当符合国家和本省的规定，
规定要求核对
-/
def check_2c9507505cfe_34 : Rule := ⟨.provisions, "快递企业提供快递服务的专用车辆", "符合", "国家和本省的规定", []⟩
theorem rule_2c9507505cfe_34 (e : Evidence) :
    review check_2c9507505cfe_34 e = .unmet ↔ gap check_2c9507505cfe_34 e :=
  gap_iff check_2c9507505cfe_34 e
example : tests check_2c9507505cfe_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第二十九条（节选）　在铁路线路两侧新建建筑物、构筑物等，应当符合退让铁路距离、铁路安全防护等要求。
规定要求核对
-/
def check_de1fa597a792_29 : Rule := ⟨.provisions, "在铁路线路两侧新建建筑物、构筑物等，", "符合", "退让铁路距离、铁路安全防护等要求", []⟩
theorem rule_de1fa597a792_29 (e : Evidence) :
    review check_de1fa597a792_29 e = .unmet ↔ gap check_de1fa597a792_29 e :=
  gap_iff check_de1fa597a792_29 e
example : tests check_de1fa597a792_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第二十九条（节选）　船舶动力和尾气排放应当符合国家和本省有关规定，
规定要求核对
-/
def check_5dcb054b2bcb_29 : Rule := ⟨.provisions, "船舶动力和尾气排放", "符合", "国家和本省有关规定", []⟩
theorem rule_5dcb054b2bcb_29 (e : Evidence) :
    review check_5dcb054b2bcb_29 e = .unmet ↔ gap check_5dcb054b2bcb_29 e :=
  gap_iff check_5dcb054b2bcb_29 e
example : tests check_5dcb054b2bcb_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第三十条（节选）　船舶使用的燃油应当符合有关法律、法规和标准。
标准规范核对
-/
def check_5dcb054b2bcb_30 : Rule := ⟨.technical, "船舶使用的燃油", "符合", "有关法律、法规和标准", []⟩
theorem rule_5dcb054b2bcb_30 (e : Evidence) :
    review check_5dcb054b2bcb_30 e = .unmet ↔ gap check_5dcb054b2bcb_30 e :=
  gap_iff check_5dcb054b2bcb_30 e
example : tests check_5dcb054b2bcb_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第三十五条（节选）　船舶航行、停泊以及从事船舶有关作业活动，排放噪声应当符合国家和本省有关规定。
规定要求核对
-/
def check_5dcb054b2bcb_35 : Rule := ⟨.provisions, "船舶航行、停泊以及从事船舶有关作业活动，排放噪声", "符合", "国家和本省有关规定", []⟩
theorem rule_5dcb054b2bcb_35 (e : Evidence) :
    review check_5dcb054b2bcb_35 e = .unmet ↔ gap check_5dcb054b2bcb_35 e :=
  gap_iff check_5dcb054b2bcb_35 e
example : tests check_5dcb054b2bcb_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第十八条（节选）　评审工作应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_2bdfbe7f95fd_18 : Rule := ⟨.principles, "评审工作", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_2bdfbe7f95fd_18 (e : Evidence) :
    review check_2bdfbe7f95fd_18 e = .unmet ↔ gap check_2bdfbe7f95fd_18 e :=
  gap_iff check_2bdfbe7f95fd_18 e
example : tests check_2bdfbe7f95fd_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第三条（节选）　风景名胜区应当遵循科学规划、统一管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_bb41621a16cb_3 : Rule := ⟨.principles, "风景名胜区", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_bb41621a16cb_3 (e : Evidence) :
    review check_bb41621a16cb_3 e = .unmet ↔ gap check_bb41621a16cb_3 e :=
  gap_iff check_bb41621a16cb_3 e
example : tests check_bb41621a16cb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第十四条（节选）　编制镇规划、乡规划、村庄规划时，涉及风景名胜区的，应当符合风景名胜区总体规划的要求，
规划方案核对
-/
def check_bb41621a16cb_14 : Rule := ⟨.planning, "编制镇规划、乡规划、村庄规划时，涉及风景名胜区的，", "符合", "风景名胜区总体规划的要求", []⟩
theorem rule_bb41621a16cb_14 (e : Evidence) :
    review check_bb41621a16cb_14 e = .unmet ↔ gap check_bb41621a16cb_14 e :=
  gap_iff check_bb41621a16cb_14 e
example : tests check_bb41621a16cb_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
