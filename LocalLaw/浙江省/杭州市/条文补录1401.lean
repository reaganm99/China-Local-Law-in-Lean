import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第五条（节选）　所有开发建设项目必须符合度假区的总体规划，
规划方案核对
-/
def check_c878bac02b72_5 : Rule := ⟨.planning, "所有开发建设项目", "符合", "度假区的总体规划", []⟩
theorem rule_c878bac02b72_5 (e : Evidence) :
    review check_c878bac02b72_5 e = .unmet ↔ gap check_c878bac02b72_5 e :=
  gap_iff check_c878bac02b72_5 e
example : tests check_c878bac02b72_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第四条（节选）　城市大脑赋能城市治理工作应当遵循统筹规划、集约建设、便民惠企、创新推动、整体智治、安全可控的原则。
并列原则核对
-/
def check_83e7f351f0e9_4 : Rule := ⟨.principles, "城市大脑赋能城市治理工作", "遵循", "统筹规划", ["集约建设", "便民惠企", "创新推动", "整体智治", "安全可控"]⟩
theorem rule_83e7f351f0e9_4 (e : Evidence) :
    review check_83e7f351f0e9_4 e = .unmet ↔ gap check_83e7f351f0e9_4 e :=
  gap_iff check_83e7f351f0e9_4 e
example : tests check_83e7f351f0e9_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第十条（节选）　设计咨询单位应当坚持节能减排、合理控制造价的原则，
并列原则核对
-/
def check_80fadcb6927e_10 : Rule := ⟨.principles, "设计咨询单位", "坚持", "节能减排", ["合理控制造价"]⟩
theorem rule_80fadcb6927e_10 (e : Evidence) :
    review check_80fadcb6927e_10 e = .unmet ↔ gap check_80fadcb6927e_10 e :=
  gap_iff check_80fadcb6927e_10 e
example : tests check_80fadcb6927e_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第二十三条（节选）　交通建设工程造价活动应当遵守造价管理有关规定。
规定要求核对
-/
def check_80fadcb6927e_23 : Rule := ⟨.provisions, "交通建设工程造价活动", "遵守", "造价管理有关规定", []⟩
theorem rule_80fadcb6927e_23 (e : Evidence) :
    review check_80fadcb6927e_23 e = .unmet ↔ gap check_80fadcb6927e_23 e :=
  gap_iff check_80fadcb6927e_23 e
example : tests check_80fadcb6927e_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第二十九条（节选）　交通建设工程造价文件应当符合行业标准和技术规范，
标准规范核对
-/
def check_80fadcb6927e_29 : Rule := ⟨.technical, "交通建设工程造价文件", "符合", "行业标准和技术规范", []⟩
theorem rule_80fadcb6927e_29 (e : Evidence) :
    review check_80fadcb6927e_29 e = .unmet ↔ gap check_80fadcb6927e_29 e :=
  gap_iff check_80fadcb6927e_29 e
example : tests check_80fadcb6927e_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第二十三条（节选）　举办单位、参展单位需要搭设舞台、看台、灯光架、背景板等临时设施的，其设计、施工、监理应当符合有关法律法规和标准、技术规范，
标准规范核对
-/
def check_4334ea68a10f_23 : Rule := ⟨.technical, "举办单位、参展单位需要搭设舞台、看台、灯光架、背景板等临时设施的，其设计、施工、监理", "符合", "有关法律法规和标准、技术规范", []⟩
theorem rule_4334ea68a10f_23 (e : Evidence) :
    review check_4334ea68a10f_23 e = .unmet ↔ gap check_4334ea68a10f_23 e :=
  gap_iff check_4334ea68a10f_23 e
example : tests check_4334ea68a10f_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第五条（节选）　公共汽车客运事业应当坚持统筹规划、优先发展、统一管理、乘客至上、服务第一的原则。
并列原则核对
-/
def check_817154cf3755_5 : Rule := ⟨.principles, "公共汽车客运事业", "坚持", "统筹规划", ["优先发展", "统一管理", "乘客至上", "服务第一"]⟩
theorem rule_817154cf3755_5 (e : Evidence) :
    review check_817154cf3755_5 e = .unmet ↔ gap check_817154cf3755_5 e :=
  gap_iff check_817154cf3755_5 e
example : tests check_817154cf3755_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第九条（节选）　新建、扩建的公园，绿化用地比例应当符合国家和省的有关规定。
规定要求核对
-/
def check_f8c0ebd8656b_9 : Rule := ⟨.provisions, "新建、扩建的公园，绿化用地比例", "符合", "国家和省的有关规定", []⟩
theorem rule_f8c0ebd8656b_9 (e : Evidence) :
    review check_f8c0ebd8656b_9 e = .unmet ↔ gap check_f8c0ebd8656b_9 e :=
  gap_iff check_f8c0ebd8656b_9 e
example : tests check_f8c0ebd8656b_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第十三条（节选）　公园建设项目设计方案，应当符合公园控制性详细规划和有关设计规范。
标准规范核对
-/
def check_f8c0ebd8656b_13 : Rule := ⟨.technical, "公园建设项目设计方案，", "符合", "公园控制性详细规划和有关设计规范", []⟩
theorem rule_f8c0ebd8656b_13 (e : Evidence) :
    review check_f8c0ebd8656b_13 e = .unmet ↔ gap check_f8c0ebd8656b_13 e :=
  gap_iff check_f8c0ebd8656b_13 e
example : tests check_f8c0ebd8656b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第十一条（节选）　农村公路规划应当符合国土空间总体规划，
规划方案核对
-/
def check_70255d153d62_11 : Rule := ⟨.planning, "农村公路规划", "符合", "国土空间总体规划", []⟩
theorem rule_70255d153d62_11 (e : Evidence) :
    review check_70255d153d62_11 e = .unmet ↔ gap check_70255d153d62_11 e :=
  gap_iff check_70255d153d62_11 e
example : tests check_70255d153d62_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第十五条（节选）　农村公路建设应当符合农村公路规划要求和公路工程技术标准，
标准规范核对
-/
def check_70255d153d62_15 : Rule := ⟨.technical, "农村公路建设", "符合", "农村公路规划要求和公路工程技术标准", []⟩
theorem rule_70255d153d62_15 (e : Evidence) :
    review check_70255d153d62_15 e = .unmet ↔ gap check_70255d153d62_15 e :=
  gap_iff check_70255d153d62_15 e
example : tests check_70255d153d62_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文节选
第五条（节选）　农村集体经济组织财务管理活动的数字化建设应当坚持整体协同、系统集成、集约建设、数据融合的原则。
并列原则核对
-/
def check_e52333f8db5c_5 : Rule := ⟨.principles, "农村集体经济组织财务管理活动的数字化建设", "坚持", "整体协同", ["系统集成", "集约建设", "数据融合"]⟩
theorem rule_e52333f8db5c_5 (e : Evidence) :
    review check_e52333f8db5c_5 e = .unmet ↔ gap check_e52333f8db5c_5 e :=
  gap_iff check_e52333f8db5c_5 e
example : tests check_e52333f8db5c_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第三条（节选）　历史文化名城保护工作应当遵循科学规划、严格保护、传承发展、合理利用的原则。
并列原则核对
-/
def check_f480ea87c881_3 : Rule := ⟨.principles, "历史文化名城保护工作", "遵循", "科学规划", ["严格保护", "传承发展", "合理利用"]⟩
theorem rule_f480ea87c881_3 (e : Evidence) :
    review check_f480ea87c881_3 e = .unmet ↔ gap check_f480ea87c881_3 e :=
  gap_iff check_f480ea87c881_3 e
example : tests check_f480ea87c881_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第四十一条（节选）　历史文化街区、名镇、名村以及历史风貌区保护范围内，新建、扩建的基础设施以及绿化配置，应当符合国家和省有关标准、规范。
规定要求核对
-/
def check_f480ea87c881_41 : Rule := ⟨.provisions, "历史文化街区、名镇、名村以及历史风貌区保护范围内，新建、扩建的基础设施以及绿化配置，", "符合", "国家和省有关标准、规范", []⟩
theorem rule_f480ea87c881_41 (e : Evidence) :
    review check_f480ea87c881_41 e = .unmet ↔ gap check_f480ea87c881_41 e :=
  gap_iff check_f480ea87c881_41 e
example : tests check_f480ea87c881_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第三条（节选）　编制风景名胜区有关规划和在风景名胜区内进行各项建设活动应当遵守有关风景名胜区保护法律、法规的规定。
规定要求核对
-/
def check_6e1d1f706004_3 : Rule := ⟨.provisions, "编制风景名胜区有关规划和在风景名胜区内进行各项建设活动", "遵守", "有关风景名胜区保护法律、法规的规定", []⟩
theorem rule_6e1d1f706004_3 (e : Evidence) :
    review check_6e1d1f706004_3 e = .unmet ↔ gap check_6e1d1f706004_3 e :=
  gap_iff check_6e1d1f706004_3 e
example : tests check_6e1d1f706004_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第十一条（节选）　编制城乡规划，应当符合法律、法规、规章和有关技术规范的要求，
规定要求核对
-/
def check_6e1d1f706004_11 : Rule := ⟨.provisions, "编制城乡规划，", "符合", "法律、法规、规章和有关技术规范的要求", []⟩
theorem rule_6e1d1f706004_11 (e : Evidence) :
    review check_6e1d1f706004_11 e = .unmet ↔ gap check_6e1d1f706004_11 e :=
  gap_iff check_6e1d1f706004_11 e
example : tests check_6e1d1f706004_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第四条（节选）　促进城市国际化，应当遵守法律、法规规定，
规定要求核对
-/
def check_b7fbb9fe4361_4 : Rule := ⟨.provisions, "促进城市国际化，", "遵守", "法律、法规规定", []⟩
theorem rule_b7fbb9fe4361_4 (e : Evidence) :
    review check_b7fbb9fe4361_4 e = .unmet ↔ gap check_b7fbb9fe4361_4 e :=
  gap_iff check_b7fbb9fe4361_4 e
example : tests check_b7fbb9fe4361_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第三条（节选）　城市地下管线建设管理工作应当遵循科学规划、统筹建设、协调管理、数智赋能、安全保障的原则。
并列原则核对
-/
def check_1173fc86e5ae_3 : Rule := ⟨.principles, "城市地下管线建设管理工作", "遵循", "科学规划", ["统筹建设", "协调管理", "数智赋能", "安全保障"]⟩
theorem rule_1173fc86e5ae_3 (e : Evidence) :
    review check_1173fc86e5ae_3 e = .unmet ↔ gap check_1173fc86e5ae_3 e :=
  gap_iff check_1173fc86e5ae_3 e
example : tests check_1173fc86e5ae_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第三十八条（节选）　城市地下管线数据的共享和开发应用，应当符合国家和省、市有关数据安全、保密等管理规定。
规定要求核对
-/
def check_1173fc86e5ae_38 : Rule := ⟨.provisions, "城市地下管线数据的共享和开发应用，", "符合", "国家和省、市有关数据安全、保密等管理规定", []⟩
theorem rule_1173fc86e5ae_38 (e : Evidence) :
    review check_1173fc86e5ae_38 e = .unmet ↔ gap check_1173fc86e5ae_38 e :=
  gap_iff check_1173fc86e5ae_38 e
example : tests check_1173fc86e5ae_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第三条（节选）　大运河遗产保护应当遵循统一规划、统一管理、分级负责、统筹协调、有效保护、合理利用的原则，
并列原则核对
-/
def check_51c721a75d5f_3 : Rule := ⟨.principles, "大运河遗产保护", "遵循", "统一规划", ["统一管理", "分级负责", "统筹协调", "有效保护", "合理利用"]⟩
theorem rule_51c721a75d5f_3 (e : Evidence) :
    review check_51c721a75d5f_3 e = .unmet ↔ gap check_51c721a75d5f_3 e :=
  gap_iff check_51c721a75d5f_3 e
example : tests check_51c721a75d5f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第十二条（节选）　市大运河遗产保护规划应当符合杭州市国土空间总体规划，
规划方案核对
-/
def check_51c721a75d5f_12 : Rule := ⟨.planning, "市大运河遗产保护规划", "符合", "杭州市国土空间总体规划", []⟩
theorem rule_51c721a75d5f_12 (e : Evidence) :
    review check_51c721a75d5f_12 e = .unmet ↔ gap check_51c721a75d5f_12 e :=
  gap_iff check_51c721a75d5f_12 e
example : tests check_51c721a75d5f_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第三十一条（节选）　大运河遗产的利用应当遵循科学、合理、持续、效用的原则，
并列原则核对
-/
def check_51c721a75d5f_31 : Rule := ⟨.principles, "大运河遗产的利用", "遵循", "科学", ["合理", "持续", "效用"]⟩
theorem rule_51c721a75d5f_31 (e : Evidence) :
    review check_51c721a75d5f_31 e = .unmet ↔ gap check_51c721a75d5f_31 e :=
  gap_iff check_51c721a75d5f_31 e
example : tests check_51c721a75d5f_31 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第三十二条（节选）　大运河遗产所在地开辟为参观游览区的，应当符合市大运河遗产保护规划的要求，
规划方案核对
-/
def check_51c721a75d5f_32 : Rule := ⟨.planning, "大运河遗产所在地开辟为参观游览区的，", "符合", "市大运河遗产保护规划的要求", []⟩
theorem rule_51c721a75d5f_32 (e : Evidence) :
    review check_51c721a75d5f_32 e = .unmet ↔ gap check_51c721a75d5f_32 e :=
  gap_iff check_51c721a75d5f_32 e
example : tests check_51c721a75d5f_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第三十六条（节选）　车辆上路行驶应当遵守道路交通安全法律法规，
规定要求核对
-/
def check_818fff0eb814_36 : Rule := ⟨.provisions, "车辆上路行驶", "遵守", "道路交通安全法律法规", []⟩
theorem rule_818fff0eb814_36 (e : Evidence) :
    review check_818fff0eb814_36 e = .unmet ↔ gap check_818fff0eb814_36 e :=
  gap_iff check_818fff0eb814_36 e
example : tests check_818fff0eb814_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第五条（节选）　实施特许经营，应当遵循公共利益优先和公开、公平、公正的原则。
并列原则核对
-/
def check_e7856c8760e3_5 : Rule := ⟨.principles, "实施特许经营，", "遵循", "公共利益优先和公开", ["公平", "公正"]⟩
theorem rule_e7856c8760e3_5 (e : Evidence) :
    review check_e7856c8760e3_5 e = .unmet ↔ gap check_e7856c8760e3_5 e :=
  gap_iff check_e7856c8760e3_5 e
example : tests check_e7856c8760e3_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第十条（节选）　市政设施及其附属设施的建设和设置应当符合有关技术规范、标准和管理规定。
规定要求核对
-/
def check_8afb9d0ad596_10 : Rule := ⟨.provisions, "市政设施及其附属设施的建设和设置", "符合", "有关技术规范、标准和管理规定", []⟩
theorem rule_8afb9d0ad596_10 (e : Evidence) :
    review check_8afb9d0ad596_10 e = .unmet ↔ gap check_8afb9d0ad596_10 e :=
  gap_iff check_8afb9d0ad596_10 e
example : tests check_8afb9d0ad596_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第五条（节选）　建设单位、勘察单位、设计单位、施工单位、监理单位、检测单位及其他与建设工程安全生产有关的单位，应当遵守安全生产相关规定，
规定要求核对
-/
def check_9068ab1e158f_5 : Rule := ⟨.provisions, "建设单位、勘察单位、设计单位、施工单位、监理单位、检测单位及其他与建设工程安全生产有关的单位，", "遵守", "安全生产相关规定", []⟩
theorem rule_9068ab1e158f_5 (e : Evidence) :
    review check_9068ab1e158f_5 e = .unmet ↔ gap check_9068ab1e158f_5 e :=
  gap_iff check_9068ab1e158f_5 e
example : tests check_9068ab1e158f_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文节选
第四条（节选）　本市行政区域内从事建设工程建设、设计、施工、工程监理和消防设施检测、维护保养等消防技术服务的单位和个人，应当遵守消防法律法规、建设工程质量管理法规、本规定和国家消防技术标准。
标准规范核对
-/
def check_6c3ca6275f7b_4 : Rule := ⟨.technical, "本市行政区域内从事建设工程建设、设计、施工、工程监理和消防设施检测、维护保养等消防技术服务的单位和个人，", "遵守", "消防法律法规、建设工程质量管理法规、本规定和国家消防技术标准", []⟩
theorem rule_6c3ca6275f7b_4 (e : Evidence) :
    review check_6c3ca6275f7b_4 e = .unmet ↔ gap check_6c3ca6275f7b_4 e :=
  gap_iff check_6c3ca6275f7b_4 e
example : tests check_6c3ca6275f7b_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文节选
第五条（节选）　建设工程的消防设计、施工应当符合国家工程建设消防技术标准。
标准规范核对
-/
def check_6c3ca6275f7b_5 : Rule := ⟨.technical, "建设工程的消防设计、施工", "符合", "国家工程建设消防技术标准", []⟩
theorem rule_6c3ca6275f7b_5 (e : Evidence) :
    review check_6c3ca6275f7b_5 e = .unmet ↔ gap check_6c3ca6275f7b_5 e :=
  gap_iff check_6c3ca6275f7b_5 e
example : tests check_6c3ca6275f7b_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第十条（节选）　安置被补偿人的住宅用房应当符合国家规定的建筑设计规范和工程质量标准，
标准规范核对
-/
def check_ba0a3112b7a6_10 : Rule := ⟨.technical, "安置被补偿人的住宅用房", "符合", "国家规定的建筑设计规范和工程质量标准", []⟩
theorem rule_ba0a3112b7a6_10 (e : Evidence) :
    review check_ba0a3112b7a6_10 e = .unmet ↔ gap check_ba0a3112b7a6_10 e :=
  gap_iff check_ba0a3112b7a6_10 e
example : tests check_ba0a3112b7a6_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第六条（节选）　户外广告设施和招牌、指示牌的设置，应当符合规划要求，
规划方案核对
-/
def check_614877fca674_6 : Rule := ⟨.planning, "户外广告设施和招牌、指示牌的设置，", "符合", "规划要求", []⟩
theorem rule_614877fca674_6 (e : Evidence) :
    review check_614877fca674_6 e = .unmet ↔ gap check_614877fca674_6 e :=
  gap_iff check_614877fca674_6 e
example : tests check_614877fca674_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第三条（节选）　房屋使用安全管理应当遵循防范在先、权责一致、强化监管、各方协同的原则。
并列原则核对
-/
def check_f55caa1537d5_3 : Rule := ⟨.principles, "房屋使用安全管理", "遵循", "防范在先", ["权责一致", "强化监管", "各方协同"]⟩
theorem rule_f55caa1537d5_3 (e : Evidence) :
    review check_f55caa1537d5_3 e = .unmet ↔ gap check_f55caa1537d5_3 e :=
  gap_iff check_f55caa1537d5_3 e
example : tests check_f55caa1537d5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第四十一条（节选）　政府投资项目的绩效管理、建设工程质量管理、安全生产管理等应当符合国家和省、市有关规定。
规定要求核对
-/
def check_97a4c46834ed_41 : Rule := ⟨.provisions, "政府投资项目的绩效管理、建设工程质量管理、安全生产管理等", "符合", "国家和省、市有关规定", []⟩
theorem rule_97a4c46834ed_41 (e : Evidence) :
    review check_97a4c46834ed_41 e = .unmet ↔ gap check_97a4c46834ed_41 e :=
  gap_iff check_97a4c46834ed_41 e
example : tests check_97a4c46834ed_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第三条（节选）　发展数字贸易应当遵循扩大开放、深化改革、创新引领、包容审慎的原则。
并列原则核对
-/
def check_eb661f87f076_3 : Rule := ⟨.principles, "发展数字贸易", "遵循", "扩大开放", ["深化改革", "创新引领", "包容审慎"]⟩
theorem rule_eb661f87f076_3 (e : Evidence) :
    review check_eb661f87f076_3 e = .unmet ↔ gap check_eb661f87f076_3 e :=
  gap_iff check_eb661f87f076_3 e
example : tests check_eb661f87f076_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第九条（节选）　公民交通出行应当遵守道路交通安全管理法律法规。
规定要求核对
-/
def check_6f77528500ac_9 : Rule := ⟨.provisions, "公民交通出行", "遵守", "道路交通安全管理法律法规", []⟩
theorem rule_6f77528500ac_9 (e : Evidence) :
    review check_6f77528500ac_9 e = .unmet ↔ gap check_6f77528500ac_9 e :=
  gap_iff check_6f77528500ac_9 e
example : tests check_6f77528500ac_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第三十五条（节选）　国有旅游资源经营权经批准有偿出让的，应当遵循公平、公正、公开的原则，
并列原则核对
-/
def check_03816d55ea45_35 : Rule := ⟨.principles, "国有旅游资源经营权经批准有偿出让的，", "遵循", "公平", ["公正", "公开"]⟩
theorem rule_03816d55ea45_35 (e : Evidence) :
    review check_03816d55ea45_35 e = .unmet ↔ gap check_03816d55ea45_35 e :=
  gap_iff check_03816d55ea45_35 e
example : tests check_03816d55ea45_35 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第三十六条（节选）　利用特色街区、历史文化街区等开发特色旅游项目时，应当遵守法律、法规和规章的规定，
规定要求核对
-/
def check_03816d55ea45_36 : Rule := ⟨.provisions, "利用特色街区、历史文化街区等开发特色旅游项目时，", "遵守", "法律、法规和规章的规定", []⟩
theorem rule_03816d55ea45_36 (e : Evidence) :
    review check_03816d55ea45_36 e = .unmet ↔ gap check_03816d55ea45_36 e :=
  gap_iff check_03816d55ea45_36 e
example : tests check_03816d55ea45_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第四条（节选）　促进智慧经济发展，应当遵循统筹规划、资源共享、分步推进、鼓励创新、保障安全的原则，
并列原则核对
-/
def check_f7d7a0ce10e0_4 : Rule := ⟨.principles, "促进智慧经济发展，", "遵循", "统筹规划", ["资源共享", "分步推进", "鼓励创新", "保障安全"]⟩
theorem rule_f7d7a0ce10e0_4 (e : Evidence) :
    review check_f7d7a0ce10e0_4 e = .unmet ↔ gap check_f7d7a0ce10e0_4 e :=
  gap_iff check_f7d7a0ce10e0_4 e
example : tests check_f7d7a0ce10e0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第九条（节选）　编制智慧经济发展规划应当遵循城乡统筹、均衡发展、集约建设、资源共享的原则，
并列原则核对
-/
def check_f7d7a0ce10e0_9 : Rule := ⟨.principles, "编制智慧经济发展规划", "遵循", "城乡统筹", ["均衡发展", "集约建设", "资源共享"]⟩
theorem rule_f7d7a0ce10e0_9 (e : Evidence) :
    review check_f7d7a0ce10e0_9 e = .unmet ↔ gap check_f7d7a0ce10e0_9 e :=
  gap_iff check_f7d7a0ce10e0_9 e
example : tests check_f7d7a0ce10e0_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第三条（节选）　智能网联车辆道路测试、创新应用活动以及相关监督管理工作应当坚持安全有序、创新驱动、审慎包容、开放合作的原则。
并列原则核对
-/
def check_c16ee67cd9bd_3 : Rule := ⟨.principles, "智能网联车辆道路测试、创新应用活动以及相关监督管理工作", "坚持", "安全有序", ["创新驱动", "审慎包容", "开放合作"]⟩
theorem rule_c16ee67cd9bd_3 (e : Evidence) :
    review check_c16ee67cd9bd_3 e = .unmet ↔ gap check_c16ee67cd9bd_3 e :=
  gap_iff check_c16ee67cd9bd_3 e
example : tests check_c16ee67cd9bd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第十三条（节选）　具体指标应当符合行业发展趋势和国家相关规定，
规定要求核对
-/
def check_c16ee67cd9bd_13 : Rule := ⟨.provisions, "具体指标", "符合", "行业发展趋势和国家相关规定", []⟩
theorem rule_c16ee67cd9bd_13 (e : Evidence) :
    review check_c16ee67cd9bd_13 e = .unmet ↔ gap check_c16ee67cd9bd_13 e :=
  gap_iff check_c16ee67cd9bd_13 e
example : tests check_c16ee67cd9bd_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第三条（节选）　机关运行资产管理工作应当遵循安全规范、集约高效、绿色低碳、数智赋能、公开透明的原则。
并列原则核对
-/
def check_12d462e179fe_3 : Rule := ⟨.principles, "机关运行资产管理工作", "遵循", "安全规范", ["集约高效", "绿色低碳", "数智赋能", "公开透明"]⟩
theorem rule_12d462e179fe_3 (e : Evidence) :
    review check_12d462e179fe_3 e = .unmet ↔ gap check_12d462e179fe_3 e :=
  gap_iff check_12d462e179fe_3 e
example : tests check_12d462e179fe_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第四条（节选）　机动车驾驶员培训管理应当遵循公平、公正、公开和便民的原则。
并列原则核对
-/
def check_fd259e612740_4 : Rule := ⟨.principles, "机动车驾驶员培训管理", "遵循", "公平", ["公正", "公开和便民"]⟩
theorem rule_fd259e612740_4 (e : Evidence) :
    review check_fd259e612740_4 e = .unmet ↔ gap check_fd259e612740_4 e :=
  gap_iff check_fd259e612740_4 e
example : tests check_fd259e612740_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第五条（节选）　培训机构开展机动车驾驶员培训业务应当遵循依法经营、诚实信用、公平竞争的原则。
并列原则核对
-/
def check_fd259e612740_5 : Rule := ⟨.principles, "培训机构开展机动车驾驶员培训业务", "遵循", "依法经营", ["诚实信用", "公平竞争"]⟩
theorem rule_fd259e612740_5 (e : Evidence) :
    review check_fd259e612740_5 e = .unmet ↔ gap check_fd259e612740_5 e :=
  gap_iff check_fd259e612740_5 e
example : tests check_fd259e612740_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第十四条（节选）　学员的年龄、身体等条件应当符合国家有关规定。
规定要求核对
-/
def check_fd259e612740_14 : Rule := ⟨.provisions, "学员的年龄、身体等条件", "符合", "国家有关规定", []⟩
theorem rule_fd259e612740_14 (e : Evidence) :
    review check_fd259e612740_14 e = .unmet ↔ gap check_fd259e612740_14 e :=
  gap_iff check_fd259e612740_14 e
example : tests check_fd259e612740_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第十六条（节选）　学员应当遵守培训机构的管理制度，
规定要求核对
-/
def check_fd259e612740_16 : Rule := ⟨.provisions, "学员", "遵守", "培训机构的管理制度", []⟩
theorem rule_fd259e612740_16 (e : Evidence) :
    review check_fd259e612740_16 e = .unmet ↔ gap check_fd259e612740_16 e :=
  gap_iff check_fd259e612740_16 e
example : tests check_fd259e612740_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第三条（节选）　水上交通发展与管理应当遵循统筹规划、绿色低碳、安全畅通、智慧高效的原则，
并列原则核对
-/
def check_c5fc6d525c75_3 : Rule := ⟨.principles, "水上交通发展与管理", "遵循", "统筹规划", ["绿色低碳", "安全畅通", "智慧高效"]⟩
theorem rule_c5fc6d525c75_3 (e : Evidence) :
    review check_c5fc6d525c75_3 e = .unmet ↔ gap check_c5fc6d525c75_3 e :=
  gap_iff check_c5fc6d525c75_3 e
example : tests check_c5fc6d525c75_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第九条（节选）　港口建设、新建航道以及为改善航道通航条件而进行的航道工程建设，应当遵守法律、法规关于建设工程质量管理、安全生产管理和生态环境保护的规定，
规定要求核对
-/
def check_c5fc6d525c75_9 : Rule := ⟨.provisions, "港口建设、新建航道以及为改善航道通航条件而进行的航道工程建设，", "遵守", "法律、法规关于建设工程质量管理、安全生产管理和生态环境保护的规定", []⟩
theorem rule_c5fc6d525c75_9 (e : Evidence) :
    review check_c5fc6d525c75_9 e = .unmet ↔ gap check_c5fc6d525c75_9 e :=
  gap_iff check_c5fc6d525c75_9 e
example : tests check_c5fc6d525c75_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第四条（节选）　河湖保护治理应当坚持生态优先、绿色发展、强化保护、合理利用、统筹规划、系统治理的原则。
并列原则核对
-/
def check_71edcb100373_4 : Rule := ⟨.principles, "河湖保护治理", "坚持", "生态优先", ["绿色发展", "强化保护", "合理利用", "统筹规划", "系统治理"]⟩
theorem rule_71edcb100373_4 (e : Evidence) :
    review check_71edcb100373_4 e = .unmet ↔ gap check_71edcb100373_4 e :=
  gap_iff check_71edcb100373_4 e
example : tests check_71edcb100373_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第二十五条（节选）　河湖的整治与建设，应当符合防洪标准、通航标准和其他有关技术要求，
标准规范核对
-/
def check_71edcb100373_25 : Rule := ⟨.technical, "河湖的整治与建设，", "符合", "防洪标准、通航标准和其他有关技术要求", []⟩
theorem rule_71edcb100373_25 (e : Evidence) :
    review check_71edcb100373_25 e = .unmet ↔ gap check_71edcb100373_25 e :=
  gap_iff check_71edcb100373_25 e
example : tests check_71edcb100373_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第三条（节选）　流动人口应当遵守法律、法规和规章，
规定要求核对
-/
def check_d2bfdacd0b66_3 : Rule := ⟨.provisions, "流动人口", "遵守", "法律、法规和规章", []⟩
theorem rule_d2bfdacd0b66_3 (e : Evidence) :
    review check_d2bfdacd0b66_3 e = .unmet ↔ gap check_d2bfdacd0b66_3 e :=
  gap_iff check_d2bfdacd0b66_3 e
example : tests check_d2bfdacd0b66_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第二十六条（节选）　储存、输配燃气的储罐、槽车、车用储气罐、燃气气瓶等压力容器设备，应当符合国家有关规范和标准，
标准规范核对
-/
def check_3538b5e4481e_26 : Rule := ⟨.technical, "储存、输配燃气的储罐、槽车、车用储气罐、燃气气瓶等压力容器设备，", "符合", "国家有关规范和标准", []⟩
theorem rule_3538b5e4481e_26 (e : Evidence) :
    review check_3538b5e4481e_26 e = .unmet ↔ gap check_3538b5e4481e_26 e :=
  gap_iff check_3538b5e4481e_26 e
example : tests check_3538b5e4481e_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第二十一条（节选）　杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的药品、器械，应当符合国家规定的标准和要求。
规定要求核对
-/
def check_e7f66d2f8b24_21 : Rule := ⟨.provisions, "杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的药品、器械，", "符合", "国家规定的标准和要求", []⟩
theorem rule_e7f66d2f8b24_21 (e : Evidence) :
    review check_e7f66d2f8b24_21 e = .unmet ↔ gap check_e7f66d2f8b24_21 e :=
  gap_iff check_e7f66d2f8b24_21 e
example : tests check_e7f66d2f8b24_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第十三条（节选）　加装电梯建设工程和加装完成后的电梯使用管理应当符合安全管理要求。
规定要求核对
-/
def check_def53be66664_13 : Rule := ⟨.provisions, "加装电梯建设工程和加装完成后的电梯使用管理", "符合", "安全管理要求", []⟩
theorem rule_def53be66664_13 (e : Evidence) :
    review check_def53be66664_13 e = .unmet ↔ gap check_def53be66664_13 e :=
  gap_iff check_def53be66664_13 e
example : tests check_def53be66664_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第四十八条（节选）　调解咨询专家应当遵循独立、客观、公正的原则，
并列原则核对
-/
def check_903ecd00d8eb_48 : Rule := ⟨.principles, "调解咨询专家", "遵循", "独立", ["客观", "公正"]⟩
theorem rule_903ecd00d8eb_48 (e : Evidence) :
    review check_903ecd00d8eb_48 e = .unmet ↔ gap check_903ecd00d8eb_48 e :=
  gap_iff check_903ecd00d8eb_48 e
example : tests check_903ecd00d8eb_48 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第四条（节选）　处理社会信用信息，涉及自然人信息的，应当遵守法律、行政法规的规定。
规定要求核对
-/
def check_0c87d3256e78_4 : Rule := ⟨.provisions, "处理社会信用信息，涉及自然人信息的，", "遵守", "法律、行政法规的规定", []⟩
theorem rule_0c87d3256e78_4 (e : Evidence) :
    review check_0c87d3256e78_4 e = .unmet ↔ gap check_0c87d3256e78_4 e :=
  gap_iff check_0c87d3256e78_4 e
example : tests check_0c87d3256e78_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第三十条（节选）　市和区、县（市）财政安排科普经费时应当符合同级政府科普中长期规划确定的标准。
标准规范核对
-/
def check_beb278225c00_30 : Rule := ⟨.technical, "市和区、县（市）财政安排科普经费时", "符合", "同级政府科普中长期规划确定的标准", []⟩
theorem rule_beb278225c00_30 (e : Evidence) :
    review check_beb278225c00_30 e = .unmet ↔ gap check_beb278225c00_30 e :=
  gap_iff check_beb278225c00_30 e
example : tests check_beb278225c00_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第四条（节选）　千岛湖配水供水工程的运行应当遵循合理取水、有偿配水、优水优用、分类供水、分质供水、优水优价的原则。
并列原则核对
-/
def check_85b8c9d86de7_4 : Rule := ⟨.principles, "千岛湖配水供水工程的运行", "遵循", "合理取水", ["有偿配水", "优水优用", "分类供水", "分质供水", "优水优价"]⟩
theorem rule_85b8c9d86de7_4 (e : Evidence) :
    review check_85b8c9d86de7_4 e = .unmet ↔ gap check_85b8c9d86de7_4 e :=
  gap_iff check_85b8c9d86de7_4 e
example : tests check_85b8c9d86de7_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第二十六条（节选）　精神障碍的诊断、治疗，应当遵循维护患者合法权益、尊重患者人格尊严的原则，
并列原则核对
-/
def check_75bf4d77c42c_26 : Rule := ⟨.principles, "精神障碍的诊断、治疗，", "遵循", "维护患者合法权益", ["尊重患者人格尊严"]⟩
theorem rule_75bf4d77c42c_26 (e : Evidence) :
    review check_75bf4d77c42c_26 e = .unmet ↔ gap check_75bf4d77c42c_26 e :=
  gap_iff check_75bf4d77c42c_26 e
example : tests check_75bf4d77c42c_26 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第十一条（节选）　良渚古城遗址相关规划应当符合杭州市国土空间总体规划要求，
规划方案核对
-/
def check_89cebb83f849_11 : Rule := ⟨.planning, "良渚古城遗址相关规划", "符合", "杭州市国土空间总体规划要求", []⟩
theorem rule_89cebb83f849_11 (e : Evidence) :
    review check_89cebb83f849_11 e = .unmet ↔ gap check_89cebb83f849_11 e :=
  gap_iff check_89cebb83f849_11 e
example : tests check_89cebb83f849_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第十二条（节选）　进入湘湖度假区的投资项目应当符合国家、省产业政策和湘湖度假区规划要求。
规划方案核对
-/
def check_88206e577cde_12 : Rule := ⟨.planning, "进入湘湖度假区的投资项目", "符合", "国家、省产业政策和湘湖度假区规划要求", []⟩
theorem rule_88206e577cde_12 (e : Evidence) :
    review check_88206e577cde_12 e = .unmet ↔ gap check_88206e577cde_12 e :=
  gap_iff check_88206e577cde_12 e
example : tests check_88206e577cde_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第十三条（节选）　湘湖度假区内环境、文物、山体、水资源、湿地和林木的保护工作，应当遵守法律、法规的规定。
规定要求核对
-/
def check_88206e577cde_13 : Rule := ⟨.provisions, "湘湖度假区内环境、文物、山体、水资源、湿地和林木的保护工作，", "遵守", "法律、法规的规定", []⟩
theorem rule_88206e577cde_13 (e : Evidence) :
    review check_88206e577cde_13 e = .unmet ↔ gap check_88206e577cde_13 e :=
  gap_iff check_88206e577cde_13 e
example : tests check_88206e577cde_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第二十四条（节选）　西湖龙井茶产区范围内农药、肥料等的包装废弃物以及其他农业固体废物的回收利用和处置应当遵守法律、法规及国家和省、市有关规定。
规定要求核对
-/
def check_102a912afffd_24 : Rule := ⟨.provisions, "西湖龙井茶产区范围内农药、肥料等的包装废弃物以及其他农业固体废物的回收利用和处置", "遵守", "法律、法规及国家和省、市有关规定", []⟩
theorem rule_102a912afffd_24 (e : Evidence) :
    review check_102a912afffd_24 e = .unmet ↔ gap check_102a912afffd_24 e :=
  gap_iff check_102a912afffd_24 e
example : tests check_102a912afffd_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第四条（节选）　本市推进跨境电子商务发展，应当坚持先行先试、循序渐进、创新发展、依法规范的原则，
并列原则核对
-/
def check_1397956036ca_4 : Rule := ⟨.principles, "本市推进跨境电子商务发展，", "坚持", "先行先试", ["循序渐进", "创新发展", "依法规范"]⟩
theorem rule_1397956036ca_4 (e : Evidence) :
    review check_1397956036ca_4 e = .unmet ↔ gap check_1397956036ca_4 e :=
  gap_iff check_1397956036ca_4 e
example : tests check_1397956036ca_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第九条（节选）　机动车应当符合国家和省机动车污染物排放限值标准；
标准规范核对
-/
def check_77762c64847f_9 : Rule := ⟨.technical, "机动车", "符合", "国家和省机动车污染物排放限值标准", []⟩
theorem rule_77762c64847f_9 (e : Evidence) :
    review check_77762c64847f_9 e = .unmet ↔ gap check_77762c64847f_9 e :=
  gap_iff check_77762c64847f_9 e
example : tests check_77762c64847f_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第十三条（节选）　在本市生产、销售的电动自行车应当符合国家安全技术标准。
标准规范核对
-/
def check_77762c64847f_13 : Rule := ⟨.technical, "在本市生产、销售的电动自行车", "符合", "国家安全技术标准", []⟩
theorem rule_77762c64847f_13 (e : Evidence) :
    review check_77762c64847f_13 e = .unmet ↔ gap check_77762c64847f_13 e :=
  gap_iff check_77762c64847f_13 e
example : tests check_77762c64847f_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文节选
第十一条（节选）　本规定施行后，在本市行政区域内新销售使用的装配有柴油机的非道路移动机械，其排放控制系统应当符合国家标准，
标准规范核对
-/
def check_3e7d1a287ad5_11 : Rule := ⟨.technical, "本规定施行后，在本市行政区域内新销售使用的装配有柴油机的非道路移动机械，其排放控制系统", "符合", "国家标准", []⟩
theorem rule_3e7d1a287ad5_11 (e : Evidence) :
    review check_3e7d1a287ad5_11 e = .unmet ↔ gap check_3e7d1a287ad5_11 e :=
  gap_iff check_3e7d1a287ad5_11 e
example : tests check_3e7d1a287ad5_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第七条（节选）　杭州老字号认定应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_c161619ed6b6_7 : Rule := ⟨.principles, "杭州老字号认定", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_c161619ed6b6_7 (e : Evidence) :
    review check_c161619ed6b6_7 e = .unmet ↔ gap check_c161619ed6b6_7 e :=
  gap_iff check_c161619ed6b6_7 e
example : tests check_c161619ed6b6_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第三条（节选）　湿地公园集城市湿地、农耕湿地、文化湿地于一体，其保护和管理应当遵循保护第一、科学修复、合理利用、持续发展的原则，
并列原则核对
-/
def check_4a4ad3f009f2_3 : Rule := ⟨.principles, "湿地公园集城市湿地、农耕湿地、文化湿地于一体，其保护和管理", "遵循", "保护第一", ["科学修复", "合理利用", "持续发展"]⟩
theorem rule_4a4ad3f009f2_3 (e : Evidence) :
    review check_4a4ad3f009f2_3 e = .unmet ↔ gap check_4a4ad3f009f2_3 e :=
  gap_iff check_4a4ad3f009f2_3 e
example : tests check_4a4ad3f009f2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第二十三条（节选）　向湿地公园引进外来物种应当符合国家有关规定。
规定要求核对
-/
def check_4a4ad3f009f2_23 : Rule := ⟨.provisions, "向湿地公园引进外来物种", "符合", "国家有关规定", []⟩
theorem rule_4a4ad3f009f2_23 (e : Evidence) :
    review check_4a4ad3f009f2_23 e = .unmet ↔ gap check_4a4ad3f009f2_23 e :=
  gap_iff check_4a4ad3f009f2_23 e
example : tests check_4a4ad3f009f2_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第六十二条（节选）　本市国土空间总体规划经国务院批准前，湿地公园总体规划应当符合国务院已批准的本市城市总体规划、土地利用总体规划。
规划方案核对
-/
def check_4a4ad3f009f2_62 : Rule := ⟨.planning, "本市国土空间总体规划经国务院批准前，湿地公园总体规划", "符合", "国务院已批准的本市城市总体规划、土地利用总体规划", []⟩
theorem rule_4a4ad3f009f2_62 (e : Evidence) :
    review check_4a4ad3f009f2_62 e = .unmet ↔ gap check_4a4ad3f009f2_62 e :=
  gap_iff check_4a4ad3f009f2_62 e
example : tests check_4a4ad3f009f2_62 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第十四条（节选）　进入钱塘新区的产业项目应当符合国家、省、市产业政策导向和要求。
规定要求核对
-/
def check_00a0a3d1088b_14 : Rule := ⟨.provisions, "进入钱塘新区的产业项目", "符合", "国家、省、市产业政策导向和要求", []⟩
theorem rule_00a0a3d1088b_14 (e : Evidence) :
    review check_00a0a3d1088b_14 e = .unmet ↔ gap check_00a0a3d1088b_14 e :=
  gap_iff check_00a0a3d1088b_14 e
example : tests check_00a0a3d1088b_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第二十三条（节选）　天目山保护区的发展利用应当符合天目山保护区规划和功能区管理规定，
规定要求核对
-/
def check_8ae7a8bb0dd5_23 : Rule := ⟨.provisions, "天目山保护区的发展利用", "符合", "天目山保护区规划和功能区管理规定", []⟩
theorem rule_8ae7a8bb0dd5_23 (e : Evidence) :
    review check_8ae7a8bb0dd5_23 e = .unmet ↔ gap check_8ae7a8bb0dd5_23 e :=
  gap_iff check_8ae7a8bb0dd5_23 e
example : tests check_8ae7a8bb0dd5_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
