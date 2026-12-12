import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第三条（节选）　三清山风景名胜区的保护、利用和管理，应当遵循科学规划、统一管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_ecad950d4b36_3 : Rule := ⟨.principles, "三清山风景名胜区的保护、利用和管理，", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_ecad950d4b36_3 (e : Evidence) :
    review check_ecad950d4b36_3 e = .unmet ↔ gap check_ecad950d4b36_3 e :=
  gap_iff check_ecad950d4b36_3 e
example : tests check_ecad950d4b36_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第三十条（节选）　从事经营活动的单位和个人，应当遵守环境卫生和食品卫生管理的有关规定。
规定要求核对
-/
def check_ecad950d4b36_30 : Rule := ⟨.provisions, "从事经营活动的单位和个人，", "遵守", "环境卫生和食品卫生管理的有关规定", []⟩
theorem rule_ecad950d4b36_30 (e : Evidence) :
    review check_ecad950d4b36_30 e = .unmet ↔ gap check_ecad950d4b36_30 e :=
  gap_iff check_ecad950d4b36_30 e
example : tests check_ecad950d4b36_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第十六条（节选）　学生应当遵守学生行为规范和学校管理制度，
规定要求核对
-/
def check_2df52d3c7884_16 : Rule := ⟨.provisions, "学生", "遵守", "学生行为规范和学校管理制度", []⟩
theorem rule_2df52d3c7884_16 (e : Evidence) :
    review check_2df52d3c7884_16 e = .unmet ↔ gap check_2df52d3c7884_16 e :=
  gap_iff check_2df52d3c7884_16 e
example : tests check_2df52d3c7884_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第二十八条（节选）　用于接送学生的校车必须符合国家规定的标准，
标准规范核对
-/
def check_2df52d3c7884_28 : Rule := ⟨.technical, "用于接送学生的校车", "符合", "国家规定的标准", []⟩
theorem rule_2df52d3c7884_28 (e : Evidence) :
    review check_2df52d3c7884_28 e = .unmet ↔ gap check_2df52d3c7884_28 e :=
  gap_iff check_2df52d3c7884_28 e
example : tests check_2df52d3c7884_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第四条（节选）　交通建设工程质量与安全生产的监督管理应当遵循依法监管、分级负责、质量第一、安全至上的原则。
并列原则核对
-/
def check_27bf1934bd0d_4 : Rule := ⟨.principles, "交通建设工程质量与安全生产的监督管理", "遵循", "依法监管", ["分级负责", "质量第一", "安全至上"]⟩
theorem rule_27bf1934bd0d_4 (e : Evidence) :
    review check_27bf1934bd0d_4 e = .unmet ↔ gap check_27bf1934bd0d_4 e :=
  gap_iff check_27bf1934bd0d_4 e
example : tests check_27bf1934bd0d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第四条（节选）　人力资源市场活动应当遵循合法、公平、诚实信用的原则。
并列原则核对
-/
def check_c2c209d22cd7_4 : Rule := ⟨.principles, "人力资源市场活动", "遵循", "合法", ["公平", "诚实信用"]⟩
theorem rule_c2c209d22cd7_4 (e : Evidence) :
    review check_c2c209d22cd7_4 e = .unmet ↔ gap check_c2c209d22cd7_4 e :=
  gap_iff check_c2c209d22cd7_4 e
example : tests check_c2c209d22cd7_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第三十四条（节选）　举办大型现场招聘会，应当符合国务院《大型群众性活动安全管理条例》等法律法规的规定。
规定要求核对
-/
def check_c2c209d22cd7_34 : Rule := ⟨.provisions, "举办大型现场招聘会，", "符合", "国务院《大型群众性活动安全管理条例》等法律法规的规定", []⟩
theorem rule_c2c209d22cd7_34 (e : Evidence) :
    review check_c2c209d22cd7_34 e = .unmet ↔ gap check_c2c209d22cd7_34 e :=
  gap_iff check_c2c209d22cd7_34 e
example : tests check_c2c209d22cd7_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第十三条（节选）　行政机关在招商引资以及企业生产、经营过程中对企业作出的书面承诺，应当符合法律、法规、规章以及国家政策的规定。
规定要求核对
-/
def check_0b1dfaaef8bd_13 : Rule := ⟨.provisions, "行政机关在招商引资以及企业生产、经营过程中对企业作出的书面承诺，", "符合", "法律、法规、规章以及国家政策的规定", []⟩
theorem rule_0b1dfaaef8bd_13 (e : Evidence) :
    review check_0b1dfaaef8bd_13 e = .unmet ↔ gap check_0b1dfaaef8bd_13 e :=
  gap_iff check_0b1dfaaef8bd_13 e
example : tests check_0b1dfaaef8bd_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第十四条（节选）　税务部门、金融单位应当执行法律、法规以及国家有关企业减免税费、降低贷款利率的规定，
规定要求核对
-/
def check_9c6fca3bdf23_14 : Rule := ⟨.provisions, "税务部门、金融单位", "执行", "法律、法规以及国家有关企业减免税费、降低贷款利率的规定", []⟩
theorem rule_9c6fca3bdf23_14 (e : Evidence) :
    review check_9c6fca3bdf23_14 e = .unmet ↔ gap check_9c6fca3bdf23_14 e :=
  gap_iff check_9c6fca3bdf23_14 e
example : tests check_9c6fca3bdf23_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第九条（节选）　开采保护性矿种矿产资源必须符合保护性矿种开发利用和保护规划。
规划方案核对
-/
def check_8c0f1066c9fe_9 : Rule := ⟨.planning, "开采保护性矿种矿产资源", "符合", "保护性矿种开发利用和保护规划", []⟩
theorem rule_8c0f1066c9fe_9 (e : Evidence) :
    review check_8c0f1066c9fe_9 e = .unmet ↔ gap check_8c0f1066c9fe_9 e :=
  gap_iff check_8c0f1066c9fe_9 e
example : tests check_8c0f1066c9fe_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文节选
第三条（节选）　促进先进制造业高质量发展，应当坚持市场主导、政府引导、创新驱动、数字赋能、绿色发展、区域协调、开放融合的原则。
并列原则核对
-/
def check_826a7469f3cf_3 : Rule := ⟨.principles, "促进先进制造业高质量发展，", "坚持", "市场主导", ["政府引导", "创新驱动", "数字赋能", "绿色发展", "区域协调", "开放融合"]⟩
theorem rule_826a7469f3cf_3 (e : Evidence) :
    review check_826a7469f3cf_3 e = .unmet ↔ gap check_826a7469f3cf_3 e :=
  gap_iff check_826a7469f3cf_3 e
example : tests check_826a7469f3cf_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第十七条（节选）　公共文化设施的设计和建设，应当符合实用、安全、科学、美观、环保、节约的要求和国家规定的标准，
标准规范核对
-/
def check_4043d8a9983f_17 : Rule := ⟨.technical, "公共文化设施的设计和建设，", "符合", "实用、安全、科学、美观、环保、节约的要求和国家规定的标准", []⟩
theorem rule_4043d8a9983f_17 (e : Evidence) :
    review check_4043d8a9983f_17 e = .unmet ↔ gap check_4043d8a9983f_17 e :=
  gap_iff check_4043d8a9983f_17 e
example : tests check_4043d8a9983f_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第七条（节选）　公路规划应当符合国家公路网规划要求，
规划方案核对
-/
def check_831da815302e_7 : Rule := ⟨.planning, "公路规划", "符合", "国家公路网规划要求", []⟩
theorem rule_831da815302e_7 (e : Evidence) :
    review check_831da815302e_7 e = .unmet ↔ gap check_831da815302e_7 e :=
  gap_iff check_831da815302e_7 e
example : tests check_831da815302e_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第九条（节选）　新建、改建、扩建公路项目应当符合公路规划，
规划方案核对
-/
def check_831da815302e_9 : Rule := ⟨.planning, "新建、改建、扩建公路项目", "符合", "公路规划", []⟩
theorem rule_831da815302e_9 (e : Evidence) :
    review check_831da815302e_9 e = .unmet ↔ gap check_831da815302e_9 e :=
  gap_iff check_831da815302e_9 e
example : tests check_831da815302e_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第三十九条（节选）　通过公路渡口的车辆和人员，应当遵守渡口管理的规定，
规定要求核对
-/
def check_831da815302e_39 : Rule := ⟨.provisions, "通过公路渡口的车辆和人员，", "遵守", "渡口管理的规定", []⟩
theorem rule_831da815302e_39 (e : Evidence) :
    review check_831da815302e_39 e = .unmet ↔ gap check_831da815302e_39 e :=
  gap_iff check_831da815302e_39 e
example : tests check_831da815302e_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第五十条（节选）　设置高速公路广告设施应当符合规划要求，
规划方案核对
-/
def check_831da815302e_50 : Rule := ⟨.planning, "设置高速公路广告设施", "符合", "规划要求", []⟩
theorem rule_831da815302e_50 (e : Evidence) :
    review check_831da815302e_50 e = .unmet ↔ gap check_831da815302e_50 e :=
  gap_iff check_831da815302e_50 e
example : tests check_831da815302e_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第三条（节选）　公路路政管理应当遵循统一管理、分级负责的原则。
并列原则核对
-/
def check_ce5dd1c93fb7_3 : Rule := ⟨.principles, "公路路政管理", "遵循", "统一管理", ["分级负责"]⟩
theorem rule_ce5dd1c93fb7_3 (e : Evidence) :
    review check_ce5dd1c93fb7_3 e = .unmet ↔ gap check_ce5dd1c93fb7_3 e :=
  gap_iff check_ce5dd1c93fb7_3 e
example : tests check_ce5dd1c93fb7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第二十九条（节选）　在公路上行驶车辆的车货总高度、总长度、总宽度和轴载质量以及总质量，应当符合国家道路车辆外廓尺寸、轴荷以及质量限值的规定。
规定要求核对
-/
def check_ce5dd1c93fb7_29 : Rule := ⟨.provisions, "在公路上行驶车辆的车货总高度、总长度、总宽度和轴载质量以及总质量，", "符合", "国家道路车辆外廓尺寸、轴荷以及质量限值的规定", []⟩
theorem rule_ce5dd1c93fb7_29 (e : Evidence) :
    review check_ce5dd1c93fb7_29 e = .unmet ↔ gap check_ce5dd1c93fb7_29 e :=
  gap_iff check_ce5dd1c93fb7_29 e
example : tests check_ce5dd1c93fb7_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第二十三条（节选）　补贴资金的使用应当遵循公开、公正、农民直接受益的原则，
并列原则核对
-/
def check_da1a1e9ed21e_23 : Rule := ⟨.principles, "补贴资金的使用", "遵循", "公开", ["公正", "农民直接受益"]⟩
theorem rule_da1a1e9ed21e_23 (e : Evidence) :
    review check_da1a1e9ed21e_23 e = .unmet ↔ gap check_da1a1e9ed21e_23 e :=
  gap_iff check_da1a1e9ed21e_23 e
example : tests check_da1a1e9ed21e_23 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第十四条（节选）　村民委员会应当遵循村民自愿、民主决策的原则，
并列原则核对
-/
def check_be3134af0827_14 : Rule := ⟨.principles, "村民委员会", "遵循", "村民自愿", ["民主决策"]⟩
theorem rule_be3134af0827_14 (e : Evidence) :
    review check_be3134af0827_14 e = .unmet ↔ gap check_be3134af0827_14 e :=
  gap_iff check_be3134af0827_14 e
example : tests check_be3134af0827_14 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第三十六条（节选）　出版行政部门对出版活动实施监督检查，应当遵循依法、公开、公正和效率的原则。
并列原则核对
-/
def check_246ea1019564_36 : Rule := ⟨.principles, "出版行政部门对出版活动实施监督检查，", "遵循", "依法", ["公开", "公正和效率"]⟩
theorem rule_246ea1019564_36 (e : Evidence) :
    review check_246ea1019564_36 e = .unmet ↔ gap check_246ea1019564_36 e :=
  gap_iff check_246ea1019564_36 e
example : tests check_246ea1019564_36 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第十四条（节选）　经营者上市交易的商品种类、标识、质量、计量、包装及广告宣传等必须符合法律、法规的有关规定，
规定要求核对
-/
def check_7380a93e5b7d_14 : Rule := ⟨.provisions, "经营者上市交易的商品种类、标识、质量、计量、包装及广告宣传等", "符合", "法律、法规的有关规定", []⟩
theorem rule_7380a93e5b7d_14 (e : Evidence) :
    review check_7380a93e5b7d_14 e = .unmet ↔ gap check_7380a93e5b7d_14 e :=
  gap_iff check_7380a93e5b7d_14 e
example : tests check_7380a93e5b7d_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第三十八条（节选）　地质灾害治理工程的勘查、设计、施工和监理应当符合国家和省地质灾害防治工程标准和技术规范；
标准规范核对
-/
def check_7ae6630cecfb_38 : Rule := ⟨.technical, "地质灾害治理工程的勘查、设计、施工和监理", "符合", "国家和省地质灾害防治工程标准和技术规范", []⟩
theorem rule_7ae6630cecfb_38 (e : Evidence) :
    review check_7ae6630cecfb_38 e = .unmet ↔ gap check_7ae6630cecfb_38 e :=
  gap_iff check_7ae6630cecfb_38 e
example : tests check_7ae6630cecfb_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第四条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则；
并列原则核对
-/
def check_e1b3cf9d3cad_4 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_e1b3cf9d3cad_4 (e : Evidence) :
    review check_e1b3cf9d3cad_4 e = .unmet ↔ gap check_e1b3cf9d3cad_4 e :=
  gap_iff check_e1b3cf9d3cad_4 e
example : tests check_e1b3cf9d3cad_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第七条（节选）　各项建设活动应当符合经依法批准的城乡规划。
规划方案核对
-/
def check_e1b3cf9d3cad_7 : Rule := ⟨.planning, "各项建设活动", "符合", "经依法批准的城乡规划", []⟩
theorem rule_e1b3cf9d3cad_7 (e : Evidence) :
    review check_e1b3cf9d3cad_7 e = .unmet ↔ gap check_e1b3cf9d3cad_7 e :=
  gap_iff check_e1b3cf9d3cad_7 e
example : tests check_e1b3cf9d3cad_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第九条（节选）　编制城乡规划应当遵守法律、法规、规章以及国家和本省的技术标准和规范，
规定要求核对
-/
def check_e1b3cf9d3cad_9 : Rule := ⟨.provisions, "编制城乡规划", "遵守", "法律、法规、规章以及国家和本省的技术标准和规范", []⟩
theorem rule_e1b3cf9d3cad_9 (e : Evidence) :
    review check_e1b3cf9d3cad_9 e = .unmet ↔ gap check_e1b3cf9d3cad_9 e :=
  gap_iff check_e1b3cf9d3cad_9 e
example : tests check_e1b3cf9d3cad_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第十三条（节选）　修建性详细规划应当符合控制性详细规划。
规划方案核对
-/
def check_e1b3cf9d3cad_13 : Rule := ⟨.planning, "修建性详细规划", "符合", "控制性详细规划", []⟩
theorem rule_e1b3cf9d3cad_13 (e : Evidence) :
    review check_e1b3cf9d3cad_13 e = .unmet ↔ gap check_e1b3cf9d3cad_13 e :=
  gap_iff check_e1b3cf9d3cad_13 e
example : tests check_e1b3cf9d3cad_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第二十八条（节选）　地下空间的开发利用，应当符合地下空间开发利用规划。
规划方案核对
-/
def check_e1b3cf9d3cad_28 : Rule := ⟨.planning, "地下空间的开发利用，", "符合", "地下空间开发利用规划", []⟩
theorem rule_e1b3cf9d3cad_28 (e : Evidence) :
    review check_e1b3cf9d3cad_28 e = .unmet ↔ gap check_e1b3cf9d3cad_28 e :=
  gap_iff check_e1b3cf9d3cad_28 e
example : tests check_e1b3cf9d3cad_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第二十一条（节选）　城市、镇规划区范围内的土地供应、土地利用、空间布局以及开发建设，应当符合控制性详细规划的要求。
规划方案核对
-/
def check_466bca7dd46a_21 : Rule := ⟨.planning, "城市、镇规划区范围内的土地供应、土地利用、空间布局以及开发建设，", "符合", "控制性详细规划的要求", []⟩
theorem rule_466bca7dd46a_21 (e : Evidence) :
    review check_466bca7dd46a_21 e = .unmet ↔ gap check_466bca7dd46a_21 e :=
  gap_iff check_466bca7dd46a_21 e
example : tests check_466bca7dd46a_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第十条（节选）　土地使用权出让合同应当符合有批准权的人民政府批准的土地使用权出让方案。
规划方案核对
-/
def check_0a05f7f7fd9a_10 : Rule := ⟨.planning, "土地使用权出让合同", "符合", "有批准权的人民政府批准的土地使用权出让方案", []⟩
theorem rule_0a05f7f7fd9a_10 (e : Evidence) :
    review check_0a05f7f7fd9a_10 e = .unmet ↔ gap check_0a05f7f7fd9a_10 e :=
  gap_iff check_0a05f7f7fd9a_10 e
example : tests check_0a05f7f7fd9a_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第二十一条（节选）　房地产开发项目的设计、施工必须符合国家的有关标准和规定，
规定要求核对
-/
def check_8f8537c30b88_21 : Rule := ⟨.provisions, "房地产开发项目的设计、施工", "符合", "国家的有关标准和规定", []⟩
theorem rule_8f8537c30b88_21 (e : Evidence) :
    review check_8f8537c30b88_21 e = .unmet ↔ gap check_8f8537c30b88_21 e :=
  gap_iff check_8f8537c30b88_21 e
example : tests check_8f8537c30b88_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第三条（节选）　学生人身伤害事故预防应当坚持安全优先、多方配合、各司其职的原则。
并列原则核对
-/
def check_16bc05201aec_3 : Rule := ⟨.principles, "学生人身伤害事故预防", "坚持", "安全优先", ["多方配合", "各司其职"]⟩
theorem rule_16bc05201aec_3 (e : Evidence) :
    review check_16bc05201aec_3 e = .unmet ↔ gap check_16bc05201aec_3 e :=
  gap_iff check_16bc05201aec_3 e
example : tests check_16bc05201aec_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第十一条（节选）　在本省注册面向公众开放的中文网站，应当执行国家通用语言文字的各项规范、标准。
标准规范核对
-/
def check_5347b250296c_11 : Rule := ⟨.technical, "在本省注册面向公众开放的中文网站，", "执行", "国家通用语言文字的各项规范、标准", []⟩
theorem rule_5347b250296c_11 (e : Evidence) :
    review check_5347b250296c_11 e = .unmet ↔ gap check_5347b250296c_11 e :=
  gap_iff check_5347b250296c_11 e
example : tests check_5347b250296c_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第十三条（节选）　使用标点符号和汉语拼音，应当符合国家《标点符号用法》《汉语拼音方案》和《汉语拼音正词法基本规则》的规定。
规定要求核对
-/
def check_5347b250296c_13 : Rule := ⟨.provisions, "使用标点符号和汉语拼音，", "符合", "国家《标点符号用法》《汉语拼音方案》和《汉语拼音正词法基本规则》的规定", []⟩
theorem rule_5347b250296c_13 (e : Evidence) :
    review check_5347b250296c_13 e = .unmet ↔ gap check_5347b250296c_13 e :=
  gap_iff check_5347b250296c_13 e
example : tests check_5347b250296c_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第六条（节选）　下级国土空间规划应当符合上级国土空间规划，
规划方案核对
-/
def check_a99591739121_6 : Rule := ⟨.planning, "下级国土空间规划", "符合", "上级国土空间规划", []⟩
theorem rule_a99591739121_6 (e : Evidence) :
    review check_a99591739121_6 e = .unmet ↔ gap check_a99591739121_6 e :=
  gap_iff check_a99591739121_6 e
example : tests check_a99591739121_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第三十三条（节选）　开发利用地下空间，应当符合国土空间规划，
规划方案核对
-/
def check_a99591739121_33 : Rule := ⟨.planning, "开发利用地下空间，", "符合", "国土空间规划", []⟩
theorem rule_a99591739121_33 (e : Evidence) :
    review check_a99591739121_33 e = .unmet ↔ gap check_a99591739121_33 e :=
  gap_iff check_a99591739121_33 e
example : tests check_a99591739121_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第三条（节选）　开展慈善活动，应当遵循合法、自愿、诚信、非营利的原则，
并列原则核对
-/
def check_b7594f51f245_3 : Rule := ⟨.principles, "开展慈善活动，", "遵循", "合法", ["自愿", "诚信", "非营利"]⟩
theorem rule_b7594f51f245_3 (e : Evidence) :
    review check_b7594f51f245_3 e = .unmet ↔ gap check_b7594f51f245_3 e :=
  gap_iff check_b7594f51f245_3 e
example : tests check_b7594f51f245_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第三条（节选）　招标投标活动应当遵循公开、公平、公正和诚信的原则。
并列原则核对
-/
def check_db8c38cd5f79_3 : Rule := ⟨.principles, "招标投标活动", "遵循", "公开", ["公平", "公正和诚信"]⟩
theorem rule_db8c38cd5f79_3 (e : Evidence) :
    review check_db8c38cd5f79_3 e = .unmet ↔ gap check_db8c38cd5f79_3 e :=
  gap_iff check_db8c38cd5f79_3 e
example : tests check_db8c38cd5f79_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第四条（节选）　从事气象业务活动，应当遵守国家制定的气象技术标准、规范和规程。
标准规范核对
-/
def check_f9cd050fb1b9_4 : Rule := ⟨.technical, "从事气象业务活动，", "遵守", "国家制定的气象技术标准、规范和规程", []⟩
theorem rule_f9cd050fb1b9_4 (e : Evidence) :
    review check_f9cd050fb1b9_4 e = .unmet ↔ gap check_f9cd050fb1b9_4 e :=
  gap_iff check_f9cd050fb1b9_4 e
example : tests check_f9cd050fb1b9_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第十一条（节选）　国家基准气候站、基本气象站、一般气象站等的气象探测环境，必须符合国务院气象主管机构规定的技术要求。
标准规范核对
-/
def check_f9cd050fb1b9_11 : Rule := ⟨.technical, "国家基准气候站、基本气象站、一般气象站等的气象探测环境，", "符合", "国务院气象主管机构规定的技术要求", []⟩
theorem rule_f9cd050fb1b9_11 (e : Evidence) :
    review check_f9cd050fb1b9_11 e = .unmet ↔ gap check_f9cd050fb1b9_11 e :=
  gap_iff check_f9cd050fb1b9_11 e
example : tests check_f9cd050fb1b9_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第二十五条（节选）　防雷装置的设计、施工必须符合国家有关的技术标准和规范。
规定要求核对
-/
def check_f9cd050fb1b9_25 : Rule := ⟨.provisions, "防雷装置的设计、施工", "符合", "国家有关的技术标准和规范", []⟩
theorem rule_f9cd050fb1b9_25 (e : Evidence) :
    review check_f9cd050fb1b9_25 e = .unmet ↔ gap check_f9cd050fb1b9_25 e :=
  gap_iff check_f9cd050fb1b9_25 e
example : tests check_f9cd050fb1b9_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第三十五条（节选）　从事水土保持监测活动应当遵守国家有关技术标准、规范和规程，
标准规范核对
-/
def check_9635c3aa9001_35 : Rule := ⟨.technical, "从事水土保持监测活动", "遵守", "国家有关技术标准、规范和规程", []⟩
theorem rule_9635c3aa9001_35 (e : Evidence) :
    review check_9635c3aa9001_35 e = .unmet ↔ gap check_9635c3aa9001_35 e :=
  gap_iff check_9635c3aa9001_35 e
example : tests check_9635c3aa9001_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第二十六条（节选）　经营者收集、使用消费者个人信息，应当遵循合法、正当、必要的原则，
并列原则核对
-/
def check_35382b1984c0_26 : Rule := ⟨.principles, "经营者收集、使用消费者个人信息，", "遵循", "合法", ["正当", "必要"]⟩
theorem rule_35382b1984c0_26 (e : Evidence) :
    review check_35382b1984c0_26 e = .unmet ↔ gap check_35382b1984c0_26 e :=
  gap_iff check_35382b1984c0_26 e
example : tests check_35382b1984c0_26 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第十七条（节选）　准予登记的机动车应当符合机动车国家安全技术标准。
标准规范核对
-/
def check_618dfc6ecd17_17 : Rule := ⟨.technical, "准予登记的机动车", "符合", "机动车国家安全技术标准", []⟩
theorem rule_618dfc6ecd17_17 (e : Evidence) :
    review check_618dfc6ecd17_17 e = .unmet ↔ gap check_618dfc6ecd17_17 e :=
  gap_iff check_618dfc6ecd17_17 e
example : tests check_618dfc6ecd17_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第十九条（节选）　位于城市规划区的广播电视设施的建设布局和选址应当符合城市规划，
规划方案核对
-/
def check_3c7c0a43d31e_19 : Rule := ⟨.planning, "位于城市规划区的广播电视设施的建设布局和选址", "符合", "城市规划", []⟩
theorem rule_3c7c0a43d31e_19 (e : Evidence) :
    review check_3c7c0a43d31e_19 e = .unmet ↔ gap check_3c7c0a43d31e_19 e :=
  gap_iff check_3c7c0a43d31e_19 e
example : tests check_3c7c0a43d31e_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第二十二条（节选）　建筑工程勘察、设计、施工质量应当符合国家有关建筑工程安全标准的要求。
规定要求核对
-/
def check_8d837087e819_22 : Rule := ⟨.provisions, "建筑工程勘察、设计、施工质量", "符合", "国家有关建筑工程安全标准的要求", []⟩
theorem rule_8d837087e819_22 (e : Evidence) :
    review check_8d837087e819_22 e = .unmet ↔ gap check_8d837087e819_22 e :=
  gap_iff check_8d837087e819_22 e
example : tests check_8d837087e819_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第四条（节选）　征收土地应当遵循合法、合理、公平、公开的原则，
并列原则核对
-/
def check_d6a105acbdd2_4 : Rule := ⟨.principles, "征收土地", "遵循", "合法", ["合理", "公平", "公开"]⟩
theorem rule_d6a105acbdd2_4 (e : Evidence) :
    review check_d6a105acbdd2_4 e = .unmet ↔ gap check_d6a105acbdd2_4 e :=
  gap_iff check_d6a105acbdd2_4 e
example : tests check_d6a105acbdd2_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第五条（节选）　政府非税收入管理应当遵循依法、公开、安全、高效和便民的原则。
并列原则核对
-/
def check_1034aad14dff_5 : Rule := ⟨.principles, "政府非税收入管理", "遵循", "依法", ["公开", "安全", "高效和便民"]⟩
theorem rule_1034aad14dff_5 (e : Evidence) :
    review check_1034aad14dff_5 e = .unmet ↔ gap check_1034aad14dff_5 e :=
  gap_iff check_1034aad14dff_5 e
example : tests check_1034aad14dff_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第十三条（节选）　保护措施应当符合保护规划的要求，
规划方案核对
-/
def check_bd47c9e6c64a_13 : Rule := ⟨.planning, "保护措施", "符合", "保护规划的要求", []⟩
theorem rule_bd47c9e6c64a_13 (e : Evidence) :
    review check_bd47c9e6c64a_13 e = .unmet ↔ gap check_bd47c9e6c64a_13 e :=
  gap_iff check_bd47c9e6c64a_13 e
example : tests check_bd47c9e6c64a_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第十五条（节选）　旅游项目开发应当遵守国家和本省节能减排、环境保护规定，
规定要求核对
-/
def check_d2e73a7c2a80_15 : Rule := ⟨.provisions, "旅游项目开发", "遵守", "国家和本省节能减排、环境保护规定", []⟩
theorem rule_d2e73a7c2a80_15 (e : Evidence) :
    review check_d2e73a7c2a80_15 e = .unmet ↔ gap check_d2e73a7c2a80_15 e :=
  gap_iff check_d2e73a7c2a80_15 e
example : tests check_d2e73a7c2a80_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第十八条（节选）　新建、改建、扩建旅游项目和旅游设施建设应当符合旅游发展规划和专项规划，
规划方案核对
-/
def check_d2e73a7c2a80_18 : Rule := ⟨.planning, "新建、改建、扩建旅游项目和旅游设施建设", "符合", "旅游发展规划和专项规划", []⟩
theorem rule_d2e73a7c2a80_18 (e : Evidence) :
    review check_d2e73a7c2a80_18 e = .unmet ↔ gap check_d2e73a7c2a80_18 e :=
  gap_iff check_d2e73a7c2a80_18 e
example : tests check_d2e73a7c2a80_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第十九条（节选）　出让国有旅游资源经营权应当遵循公开、公平和公正的原则，
并列原则核对
-/
def check_d2e73a7c2a80_19 : Rule := ⟨.principles, "出让国有旅游资源经营权", "遵循", "公开", ["公平和公正"]⟩
theorem rule_d2e73a7c2a80_19 (e : Evidence) :
    review check_d2e73a7c2a80_19 e = .unmet ↔ gap check_d2e73a7c2a80_19 e :=
  gap_iff check_d2e73a7c2a80_19 e
example : tests check_d2e73a7c2a80_19 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第四十一条（节选）　依法设立从事无线电检测、技术咨询、培训等业务的技术服务机构应当遵守法律、法规规定，
规定要求核对
-/
def check_7afb6123e475_41 : Rule := ⟨.provisions, "依法设立从事无线电检测、技术咨询、培训等业务的技术服务机构", "遵守", "法律、法规规定", []⟩
theorem rule_7afb6123e475_41 (e : Evidence) :
    review check_7afb6123e475_41 e = .unmet ↔ gap check_7afb6123e475_41 e :=
  gap_iff check_7afb6123e475_41 e
example : tests check_7afb6123e475_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第八条（节选）　新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、交通运输设施、城乡道路等，应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_5a223fca4f85_8 : Rule := ⟨.technical, "新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、交通运输设施、城乡道路等，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_5a223fca4f85_8 (e : Evidence) :
    review check_5a223fca4f85_8 e = .unmet ↔ gap check_5a223fca4f85_8 e :=
  gap_iff check_5a223fca4f85_8 e
example : tests check_5a223fca4f85_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第二十二条（节选）　村镇建筑设计应当坚持适用、经济、安全、卫生、美观的原则，
并列原则核对
-/
def check_c1bc5351dba3_22 : Rule := ⟨.principles, "村镇建筑设计", "坚持", "适用", ["经济", "安全", "卫生", "美观"]⟩
theorem rule_c1bc5351dba3_22 (e : Evidence) :
    review check_c1bc5351dba3_22 e = .unmet ↔ gap check_c1bc5351dba3_22 e :=
  gap_iff check_c1bc5351dba3_22 e
example : tests check_c1bc5351dba3_22 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第十三条（节选）　档案馆的设置和管理应当符合国家有关规定。
规定要求核对
-/
def check_df63097d177b_13 : Rule := ⟨.provisions, "档案馆的设置和管理", "符合", "国家有关规定", []⟩
theorem rule_df63097d177b_13 (e : Evidence) :
    review check_df63097d177b_13 e = .unmet ↔ gap check_df63097d177b_13 e :=
  gap_iff check_df63097d177b_13 e
example : tests check_df63097d177b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第四十九条（节选）　异地备份采用的存储介质和选址应当满足安全保密等要求。
规定要求核对
-/
def check_df63097d177b_49 : Rule := ⟨.provisions, "异地备份采用的存储介质和选址", "满足", "安全保密等要求", []⟩
theorem rule_df63097d177b_49 (e : Evidence) :
    review check_df63097d177b_49 e = .unmet ↔ gap check_df63097d177b_49 e :=
  gap_iff check_df63097d177b_49 e
example : tests check_df63097d177b_49 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第三十四条（节选）　植树造林的设计、施工和监理，应当遵守造林技术规程，
标准规范核对
-/
def check_793c1186639c_34 : Rule := ⟨.technical, "植树造林的设计、施工和监理，", "遵守", "造林技术规程", []⟩
theorem rule_793c1186639c_34 (e : Evidence) :
    review check_793c1186639c_34 e = .unmet ↔ gap check_793c1186639c_34 e :=
  gap_iff check_793c1186639c_34 e
example : tests check_793c1186639c_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第八条（节选）　残疾人应当遵守法律、法规、规章，
规定要求核对
-/
def check_2d81521eaaf1_8 : Rule := ⟨.provisions, "残疾人", "遵守", "法律、法规、规章", []⟩
theorem rule_2d81521eaaf1_8 (e : Evidence) :
    review check_2d81521eaaf1_8 e = .unmet ↔ gap check_2d81521eaaf1_8 e :=
  gap_iff check_2d81521eaaf1_8 e
example : tests check_2d81521eaaf1_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第十五条（节选）　民办高等学校的学历教育招生工作应当遵守国家有关规定，
规定要求核对
-/
def check_f367c1328ca0_15 : Rule := ⟨.provisions, "民办高等学校的学历教育招生工作", "遵守", "国家有关规定", []⟩
theorem rule_f367c1328ca0_15 (e : Evidence) :
    review check_f367c1328ca0_15 e = .unmet ↔ gap check_f367c1328ca0_15 e :=
  gap_iff check_f367c1328ca0_15 e
example : tests check_f367c1328ca0_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第三条（节选）　气候资源的保护和利用应当遵循统筹规划、保护优先、合理利用、趋利避害的原则，
并列原则核对
-/
def check_0e237a72c83b_3 : Rule := ⟨.principles, "气候资源的保护和利用", "遵循", "统筹规划", ["保护优先", "合理利用", "趋利避害"]⟩
theorem rule_0e237a72c83b_3 (e : Evidence) :
    review check_0e237a72c83b_3 e = .unmet ↔ gap check_0e237a72c83b_3 e :=
  gap_iff check_0e237a72c83b_3 e
example : tests check_0e237a72c83b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第七条（节选）　气象台站和其他依法从事气候资源探测的组织和个人开展气候资源探测活动应当执行国家规定的有关技术标准、规范和规程，
标准规范核对
-/
def check_0e237a72c83b_7 : Rule := ⟨.technical, "气象台站和其他依法从事气候资源探测的组织和个人开展气候资源探测活动", "执行", "国家规定的有关技术标准、规范和规程", []⟩
theorem rule_0e237a72c83b_7 (e : Evidence) :
    review check_0e237a72c83b_7 e = .unmet ↔ gap check_0e237a72c83b_7 e :=
  gap_iff check_0e237a72c83b_7 e
example : tests check_0e237a72c83b_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第二十条（节选）　单位和个人经营的水产种苗必须符合种质标准，
标准规范核对
-/
def check_e4d6dc9cb056_20 : Rule := ⟨.technical, "单位和个人经营的水产种苗", "符合", "种质标准", []⟩
theorem rule_e4d6dc9cb056_20 (e : Evidence) :
    review check_e4d6dc9cb056_20 e = .unmet ↔ gap check_e4d6dc9cb056_20 e :=
  gap_iff check_e4d6dc9cb056_20 e
example : tests check_e4d6dc9cb056_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第三条（节选）　水路交通发展应当遵循科学规划、合理利用、安全畅通、绿色生态、智慧高效的原则。
并列原则核对
-/
def check_44737141bb83_3 : Rule := ⟨.principles, "水路交通发展", "遵循", "科学规划", ["合理利用", "安全畅通", "绿色生态", "智慧高效"]⟩
theorem rule_44737141bb83_3 (e : Evidence) :
    review check_44737141bb83_3 e = .unmet ↔ gap check_44737141bb83_3 e :=
  gap_iff check_44737141bb83_3 e
example : tests check_44737141bb83_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第十一条（节选）　交通运输主管部门进行航道整治，应当符合防洪安全要求，
规定要求核对
-/
def check_228549236539_11 : Rule := ⟨.provisions, "交通运输主管部门进行航道整治，", "符合", "防洪安全要求", []⟩
theorem rule_228549236539_11 (e : Evidence) :
    review check_228549236539_11 e = .unmet ↔ gap check_228549236539_11 e :=
  gap_iff check_228549236539_11 e
example : tests check_228549236539_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第十条（节选）　河道采砂规划应当符合河道生态环境安全、防洪安全、通航安全、工程安全要求，
规定要求核对
-/
def check_7414f8ad09ff_10 : Rule := ⟨.provisions, "河道采砂规划", "符合", "河道生态环境安全、防洪安全、通航安全、工程安全要求", []⟩
theorem rule_7414f8ad09ff_10 (e : Evidence) :
    review check_7414f8ad09ff_10 e = .unmet ↔ gap check_7414f8ad09ff_10 e :=
  gap_iff check_7414f8ad09ff_10 e
example : tests check_7414f8ad09ff_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第二十九条（节选）　建设工程的消防设计、施工必须符合国家工程建设消防技术标准。
标准规范核对
-/
def check_af7a4912421b_29 : Rule := ⟨.technical, "建设工程的消防设计、施工", "符合", "国家工程建设消防技术标准", []⟩
theorem rule_af7a4912421b_29 (e : Evidence) :
    review check_af7a4912421b_29 e = .unmet ↔ gap check_af7a4912421b_29 e :=
  gap_iff check_af7a4912421b_29 e
example : tests check_af7a4912421b_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第五十一条（节选）　单位和个人敷设电线、使用电器产品和燃气用具必须符合消防技术标准和管理规定，
规定要求核对
-/
def check_af7a4912421b_51 : Rule := ⟨.provisions, "单位和个人敷设电线、使用电器产品和燃气用具", "符合", "消防技术标准和管理规定", []⟩
theorem rule_af7a4912421b_51 (e : Evidence) :
    review check_af7a4912421b_51 e = .unmet ↔ gap check_af7a4912421b_51 e :=
  gap_iff check_af7a4912421b_51 e
example : tests check_af7a4912421b_51 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第五条（节选）　涉案物品价格鉴证应当遵循合法、科学、公正、效率的原则，
并列原则核对
-/
def check_d005060d1f86_5 : Rule := ⟨.principles, "涉案物品价格鉴证", "遵循", "合法", ["科学", "公正", "效率"]⟩
theorem rule_d005060d1f86_5 (e : Evidence) :
    review check_d005060d1f86_5 e = .unmet ↔ gap check_d005060d1f86_5 e :=
  gap_iff check_d005060d1f86_5 e
example : tests check_d005060d1f86_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第四条（节选）　湖泊保护应当遵循科学规划、保护优先、合理利用、综合治理的原则。
并列原则核对
-/
def check_9fd83f97aa05_4 : Rule := ⟨.principles, "湖泊保护", "遵循", "科学规划", ["保护优先", "合理利用", "综合治理"]⟩
theorem rule_9fd83f97aa05_4 (e : Evidence) :
    review check_9fd83f97aa05_4 e = .unmet ↔ gap check_9fd83f97aa05_4 e :=
  gap_iff check_9fd83f97aa05_4 e
example : tests check_9fd83f97aa05_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第三十条（节选）　湖泊利用应当符合湖泊保护规划，
规划方案核对
-/
def check_9fd83f97aa05_30 : Rule := ⟨.planning, "湖泊利用", "符合", "湖泊保护规划", []⟩
theorem rule_9fd83f97aa05_30 (e : Evidence) :
    review check_9fd83f97aa05_30 e = .unmet ↔ gap check_9fd83f97aa05_30 e :=
  gap_iff check_9fd83f97aa05_30 e
example : tests check_9fd83f97aa05_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第三十二条（节选）　在湖泊管理范围和保护范围内从事旅游、体育、餐饮、娱乐活动的，应当符合湖泊保护规划，
规划方案核对
-/
def check_9fd83f97aa05_32 : Rule := ⟨.planning, "在湖泊管理范围和保护范围内从事旅游、体育、餐饮、娱乐活动的，", "符合", "湖泊保护规划", []⟩
theorem rule_9fd83f97aa05_32 (e : Evidence) :
    review check_9fd83f97aa05_32 e = .unmet ↔ gap check_9fd83f97aa05_32 e :=
  gap_iff check_9fd83f97aa05_32 e
example : tests check_9fd83f97aa05_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第四条（节选）　湿地保护工作应当遵循科学规划、保护优先、突出重点、合理利用和可持续发展的原则。
并列原则核对
-/
def check_017f367cf7cb_4 : Rule := ⟨.principles, "湿地保护工作", "遵循", "科学规划", ["保护优先", "突出重点", "合理利用和可持续发展"]⟩
theorem rule_017f367cf7cb_4 (e : Evidence) :
    review check_017f367cf7cb_4 e = .unmet ↔ gap check_017f367cf7cb_4 e :=
  gap_iff check_017f367cf7cb_4 e
example : tests check_017f367cf7cb_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第三条（节选）　物业管理应当遵循公开公平、诚实信用、市场竞争、服务规范的原则。
并列原则核对
-/
def check_6f620ce6e5e2_3 : Rule := ⟨.principles, "物业管理", "遵循", "公开公平", ["诚实信用", "市场竞争", "服务规范"]⟩
theorem rule_6f620ce6e5e2_3 (e : Evidence) :
    review check_6f620ce6e5e2_3 e = .unmet ↔ gap check_6f620ce6e5e2_3 e :=
  gap_iff check_6f620ce6e5e2_3 e
example : tests check_6f620ce6e5e2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第十条（节选）　从事特种设备生产的单位，应当遵守特种设备有关法律、法规、国家安全技术规范，
标准规范核对
-/
def check_b111b306bc3f_10 : Rule := ⟨.technical, "从事特种设备生产的单位，", "遵守", "特种设备有关法律、法规、国家安全技术规范", []⟩
theorem rule_b111b306bc3f_10 (e : Evidence) :
    review check_b111b306bc3f_10 e = .unmet ↔ gap check_b111b306bc3f_10 e :=
  gap_iff check_b111b306bc3f_10 e
example : tests check_b111b306bc3f_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第二十八条（节选）　电梯井道结构工程、电梯的选型和配置、电梯的安装应当符合法律、法规、国家安全技术规范的规定，
规定要求核对
-/
def check_b111b306bc3f_28 : Rule := ⟨.provisions, "电梯井道结构工程、电梯的选型和配置、电梯的安装", "符合", "法律、法规、国家安全技术规范的规定", []⟩
theorem rule_b111b306bc3f_28 (e : Evidence) :
    review check_b111b306bc3f_28 e = .unmet ↔ gap check_b111b306bc3f_28 e :=
  gap_iff check_b111b306bc3f_28 e
example : tests check_b111b306bc3f_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第十八条（节选）　设区的市、县（市、区）人民政府应当遵循城乡统筹、人口集中、方便献血的原则，
并列原则核对
-/
def check_4cf6228e3d8f_18 : Rule := ⟨.principles, "设区的市、县（市、区）人民政府", "遵循", "城乡统筹", ["人口集中", "方便献血"]⟩
theorem rule_4cf6228e3d8f_18 (e : Evidence) :
    review check_4cf6228e3d8f_18 e = .unmet ↔ gap check_4cf6228e3d8f_18 e :=
  gap_iff check_4cf6228e3d8f_18 e
example : tests check_4cf6228e3d8f_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第十六条（节选）　电动自行车停放场所和充电设施的建设、使用，以及消防设施、器材的配置，应当符合相关消防技术标准和管理规定。
规定要求核对
-/
def check_f06651661462_16 : Rule := ⟨.provisions, "电动自行车停放场所和充电设施的建设、使用，以及消防设施、器材的配置，", "符合", "相关消防技术标准和管理规定", []⟩
theorem rule_f06651661462_16 (e : Evidence) :
    review check_f06651661462_16 e = .unmet ↔ gap check_f06651661462_16 e :=
  gap_iff check_f06651661462_16 e
example : tests check_f06651661462_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第四条（节选）　勘查、开采矿产资源，应当遵守有关土地管理、安全生产、水土保持和环境保护等法律、法规的规定，
规定要求核对
-/
def check_bf45389dc0e3_4 : Rule := ⟨.provisions, "勘查、开采矿产资源，", "遵守", "有关土地管理、安全生产、水土保持和环境保护等法律、法规的规定", []⟩
theorem rule_bf45389dc0e3_4 (e : Evidence) :
    review check_bf45389dc0e3_4 e = .unmet ↔ gap check_bf45389dc0e3_4 e :=
  gap_iff check_bf45389dc0e3_4 e
example : tests check_bf45389dc0e3_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第八条（节选）　矿产资源规划应当符合国民经济和社会发展规划，
规划方案核对
-/
def check_bf45389dc0e3_8 : Rule := ⟨.planning, "矿产资源规划", "符合", "国民经济和社会发展规划", []⟩
theorem rule_bf45389dc0e3_8 (e : Evidence) :
    review check_bf45389dc0e3_8 e = .unmet ↔ gap check_bf45389dc0e3_8 e :=
  gap_iff check_bf45389dc0e3_8 e
example : tests check_bf45389dc0e3_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文节选
第四条（节选）　社会保障卡一卡通管理、应用与服务应当遵循统一组织、协作共享、高效便民、保障安全的原则。
并列原则核对
-/
def check_d885dd701812_4 : Rule := ⟨.principles, "社会保障卡一卡通管理、应用与服务", "遵循", "统一组织", ["协作共享", "高效便民", "保障安全"]⟩
theorem rule_d885dd701812_4 (e : Evidence) :
    review check_d885dd701812_4 e = .unmet ↔ gap check_d885dd701812_4 e :=
  gap_iff check_d885dd701812_4 e
example : tests check_d885dd701812_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第十五条（节选）　地方统计调查项目应当执行国家统计标准。
标准规范核对
-/
def check_a56f8a6a5c0d_15 : Rule := ⟨.technical, "地方统计调查项目", "执行", "国家统计标准", []⟩
theorem rule_a56f8a6a5c0d_15 (e : Evidence) :
    review check_a56f8a6a5c0d_15 e = .unmet ↔ gap check_a56f8a6a5c0d_15 e :=
  gap_iff check_a56f8a6a5c0d_15 e
example : tests check_a56f8a6a5c0d_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第四条（节选）　考核鉴定工作应当遵循科学、客观、公正、公开、规范的原则。
并列原则核对
-/
def check_1ca409835cf5_4 : Rule := ⟨.principles, "考核鉴定工作", "遵循", "科学", ["客观", "公正", "公开", "规范"]⟩
theorem rule_1ca409835cf5_4 (e : Evidence) :
    review check_1ca409835cf5_4 e = .unmet ↔ gap check_1ca409835cf5_4 e :=
  gap_iff check_1ca409835cf5_4 e
example : tests check_1ca409835cf5_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第三条（节选）　县级以上人民政府财政主管部门实施财政监督，应当遵循合法、客观、公开、公正的原则，
并列原则核对
-/
def check_423aa4a7cf33_3 : Rule := ⟨.principles, "县级以上人民政府财政主管部门实施财政监督，", "遵循", "合法", ["客观", "公开", "公正"]⟩
theorem rule_423aa4a7cf33_3 (e : Evidence) :
    review check_423aa4a7cf33_3 e = .unmet ↔ gap check_423aa4a7cf33_3 e :=
  gap_iff check_423aa4a7cf33_3 e
example : tests check_423aa4a7cf33_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第十一条（节选）　财政监督检查人员应当遵守国家有关保密规定，
规定要求核对
-/
def check_423aa4a7cf33_11 : Rule := ⟨.provisions, "财政监督检查人员", "遵守", "国家有关保密规定", []⟩
theorem rule_423aa4a7cf33_11 (e : Evidence) :
    review check_423aa4a7cf33_11 e = .unmet ↔ gap check_423aa4a7cf33_11 e :=
  gap_iff check_423aa4a7cf33_11 e
example : tests check_423aa4a7cf33_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第三条（节选）　道路运输的发展应当遵循统筹规划、合理引导、节能环保、安全便捷的原则。
并列原则核对
-/
def check_27675f8628bd_3 : Rule := ⟨.principles, "道路运输的发展", "遵循", "统筹规划", ["合理引导", "节能环保", "安全便捷"]⟩
theorem rule_27675f8628bd_3 (e : Evidence) :
    review check_27675f8628bd_3 e = .unmet ↔ gap check_27675f8628bd_3 e :=
  gap_iff check_27675f8628bd_3 e
example : tests check_27675f8628bd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第九条（节选）　邮件处理场所的设计和建设，应当符合国家安全机关和海关依法履行职责的要求。
规定要求核对
-/
def check_16f0dc247c9c_9 : Rule := ⟨.provisions, "邮件处理场所的设计和建设，", "符合", "国家安全机关和海关依法履行职责的要求", []⟩
theorem rule_16f0dc247c9c_9 (e : Evidence) :
    review check_16f0dc247c9c_9 e = .unmet ↔ gap check_16f0dc247c9c_9 e :=
  gap_iff check_16f0dc247c9c_9 e
example : tests check_16f0dc247c9c_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第十二条（节选）　信报箱、信报箱间（群）的规格和样式应当符合国家标准。
标准规范核对
-/
def check_16f0dc247c9c_12 : Rule := ⟨.technical, "信报箱、信报箱间（群）的规格和样式", "符合", "国家标准", []⟩
theorem rule_16f0dc247c9c_12 (e : Evidence) :
    review check_16f0dc247c9c_12 e = .unmet ↔ gap check_16f0dc247c9c_12 e :=
  gap_iff check_16f0dc247c9c_12 e
example : tests check_16f0dc247c9c_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第十八条（节选）　船舶尾气排放应当符合国家和省有关规定。
规定要求核对
-/
def check_9105903affcf_18 : Rule := ⟨.provisions, "船舶尾气排放", "符合", "国家和省有关规定", []⟩
theorem rule_9105903affcf_18 (e : Evidence) :
    review check_9105903affcf_18 e = .unmet ↔ gap check_9105903affcf_18 e :=
  gap_iff check_9105903affcf_18 e
example : tests check_9105903affcf_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第十六条（节选）　评审工作应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_116bace29055_16 : Rule := ⟨.principles, "评审工作", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_116bace29055_16 (e : Evidence) :
    review check_116bace29055_16 e = .unmet ↔ gap check_116bace29055_16 e :=
  gap_iff check_116bace29055_16 e
example : tests check_116bace29055_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第八条（节选）　用于加工碘盐的碘剂必须符合国家药典标准。
标准规范核对
-/
def check_b01f28c022a5_8 : Rule := ⟨.technical, "用于加工碘盐的碘剂", "符合", "国家药典标准", []⟩
theorem rule_b01f28c022a5_8 (e : Evidence) :
    review check_b01f28c022a5_8 e = .unmet ↔ gap check_b01f28c022a5_8 e :=
  gap_iff check_b01f28c022a5_8 e
example : tests check_b01f28c022a5_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第三条（节选）　龙虎山和龟峰风景名胜区的保护、利用和管理，应当遵循科学规划、统一管理、严格保护、永续利用的原则，
并列原则核对
-/
def check_f49e4e0b1b01_3 : Rule := ⟨.principles, "龙虎山和龟峰风景名胜区的保护、利用和管理，", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_f49e4e0b1b01_3 (e : Evidence) :
    review check_f49e4e0b1b01_3 e = .unmet ↔ gap check_f49e4e0b1b01_3 e :=
  gap_iff check_f49e4e0b1b01_3 e
example : tests check_f49e4e0b1b01_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第八条（节选）　龙虎山和龟峰风景名胜区详细规划，应当符合风景名胜区总体规划。
规划方案核对
-/
def check_f49e4e0b1b01_8 : Rule := ⟨.planning, "龙虎山和龟峰风景名胜区详细规划，", "符合", "风景名胜区总体规划", []⟩
theorem rule_f49e4e0b1b01_8 (e : Evidence) :
    review check_f49e4e0b1b01_8 e = .unmet ↔ gap check_f49e4e0b1b01_8 e :=
  gap_iff check_f49e4e0b1b01_8 e
example : tests check_f49e4e0b1b01_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第四条（节选）　鄱阳湖生态经济区环境保护应当坚持统筹规划、生态优先、科学发展的原则，
并列原则核对
-/
def check_ec50cc93b5b7_4 : Rule := ⟨.principles, "鄱阳湖生态经济区环境保护", "坚持", "统筹规划", ["生态优先", "科学发展"]⟩
theorem rule_ec50cc93b5b7_4 (e : Evidence) :
    review check_ec50cc93b5b7_4 e = .unmet ↔ gap check_ec50cc93b5b7_4 e :=
  gap_iff check_ec50cc93b5b7_4 e
example : tests check_ec50cc93b5b7_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
