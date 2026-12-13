import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第五十条（节选）　（三）定期选派法官配合司法行政机关培训人民调解员，指导人民调解委员会的工作；
分项释义同一对象核对
-/
def check_dffff1f9936f_50 : Rule :=
  ⟨"定期选派法官配合司法行政机关培训人民调解员", "导人民调解委员会", "工作", none⟩
theorem rule_dffff1f9936f_50 (e : Evidence) :
    positive (review check_dffff1f9936f_50 e) ↔ confirmed check_dffff1f9936f_50 e :=
  positive_iff check_dffff1f9936f_50 e
example : tests check_dffff1f9936f_50 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第三条（节选）　本条例所称会展业，是指通过在特定场所和一定期限内举办会议、展览、赛事、演艺、节庆等活动，为参与者提供各类会议、展示推介、经贸洽谈、文体交流、休闲娱乐等服务的综合性产业。
术语与末尾属类同一对象核对
-/
def check_4334ea68a10f_3 : Rule :=
  ⟨"会展业", "通过在特定场所和一定期限内举办会议、展览、赛事、演艺、节庆等活动，为参与者提供各类会议、展示推介、经贸洽谈、文体交流、休闲娱乐等服务", "综合性产业", none⟩
theorem rule_4334ea68a10f_3 (e : Evidence) :
    positive (review check_4334ea68a10f_3 e) ↔ confirmed check_4334ea68a10f_3 e :=
  positive_iff check_4334ea68a10f_3 e
example : tests check_4334ea68a10f_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第五十五条（节选）　（一）巡游出租汽车，是指以在道路上巡游揽客、站点候客，以符合条件的车辆和驾驶员为乘客提供运输服务，按照乘客意愿行驶，根据行驶里程和时间计费的方式经营的客运出租汽车。
分项释义同一对象核对
-/
def check_4aceeae286f2_55 : Rule :=
  ⟨"巡游出租汽车", "以在道路上巡游揽客、站点候客，以符合条件的车辆和驾驶员为乘客提供运输服务，按照乘客意愿行驶，根据行驶里程和时间计费的方式经营", "客运出租汽车", none⟩
theorem rule_4aceeae286f2_55 (e : Evidence) :
    positive (review check_4aceeae286f2_55 e) ↔ confirmed check_4aceeae286f2_55 e :=
  positive_iff check_4aceeae286f2_55 e
example : tests check_4aceeae286f2_55 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第二条（节选）　本条例所称工会劳动法律监督，是指各级工会依法对用人单位执行劳动法律、法规、规章的情况进行的有组织的群众监督。
术语与末尾属类同一对象核对
-/
def check_b19ab68d1b0c_2 : Rule :=
  ⟨"工会劳动法律监督", "各级工会依法对用人单位执行劳动法律、法规、规章的情况进行的有组织", "群众监督", none⟩
theorem rule_b19ab68d1b0c_2 (e : Evidence) :
    positive (review check_b19ab68d1b0c_2 e) ↔ confirmed check_b19ab68d1b0c_2 e :=
  positive_iff check_b19ab68d1b0c_2 e
example : tests check_b19ab68d1b0c_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第五条（节选）　本条例所称补偿人是指市、区人民政府设立或者指定的实施征地房屋补偿工作的机构；
术语与末尾属类同一对象核对
-/
def check_ba0a3112b7a6_5 : Rule :=
  ⟨"补偿人", "市、区人民政府设立或者指定的实施征地房屋补偿工作", "机构", none⟩
theorem rule_ba0a3112b7a6_5 (e : Evidence) :
    positive (review check_ba0a3112b7a6_5 e) ↔ confirmed check_ba0a3112b7a6_5 e :=
  positive_iff check_ba0a3112b7a6_5 e
example : tests check_ba0a3112b7a6_5 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第三十二条（节选）　（二）功能型无人车，是指搭载传感器、控制器、执行器等装置，融合通信与网络技术，采用无驾驶舱设计，具备自动行驶功能，用于物流、巡检、零售、环卫等特定用途的轮式设备。
分项释义同一对象核对
-/
def check_c16ee67cd9bd_32 : Rule :=
  ⟨"功能型无人车", "搭载传感器、控制器、执行器等装置，融合通信与网络技术，采用无驾驶舱设计，具备自动行驶功能，用于物流、巡检、零售、环卫等特定用途", "轮式设备", none⟩
theorem rule_c16ee67cd9bd_32 (e : Evidence) :
    positive (review check_c16ee67cd9bd_32 e) ↔ confirmed check_c16ee67cd9bd_32 e :=
  positive_iff check_c16ee67cd9bd_32 e
example : tests check_c16ee67cd9bd_32 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第四十三条（节选）　（三）停靠点，是指在内河通航水域内，为了满足观光旅游、公共体育或者公共交通服务等需要而设置的，具有船舶停靠和人员上下功能的固定或者浮动的公共基础设施。
分项释义同一对象核对
-/
def check_c5fc6d525c75_43 : Rule :=
  ⟨"停靠点", "在内河通航水域内，为了满足观光旅游、公共体育或者公共交通服务等需要而设置的，具有船舶停靠和人员上下功能的固定或者浮动", "公共基础设施", none⟩
theorem rule_c5fc6d525c75_43 (e : Evidence) :
    positive (review check_c5fc6d525c75_43 e) ↔ confirmed check_c5fc6d525c75_43 e :=
  positive_iff check_c5fc6d525c75_43 e
example : tests check_c5fc6d525c75_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第四十条（节选）　（二）等效替代工程，是指为避免建设项目及其设施占用河湖，造成行洪空间减少或者功能减退，而采取的空间补偿和功能修复的工程。
分项释义同一对象核对
-/
def check_71edcb100373_40 : Rule :=
  ⟨"等效替代工程", "为避免建设项目及其设施占用河湖，造成行洪空间减少或者功能减退，而采取的空间补偿和功能修复", "工程", none⟩
theorem rule_71edcb100373_40 (e : Evidence) :
    positive (review check_71edcb100373_40 e) ↔ confirmed check_71edcb100373_40 e :=
  positive_iff check_71edcb100373_40 e
example : tests check_71edcb100373_40 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会和经济活动中履行法定义务和约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_0c87d3256e78_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会和经济活动中履行法定义务和约定义务", "状态", none⟩
theorem rule_0c87d3256e78_3 (e : Evidence) :
    positive (review check_0c87d3256e78_3 e) ↔ confirmed check_0c87d3256e78_3 e :=
  positive_iff check_0c87d3256e78_3 e
example : tests check_0c87d3256e78_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第三十六条（节选）　（一）遗产区，是指承载良渚古城遗址世界文化遗产突出普遍价值，对良渚古城遗址世界文化遗产的遗址本体及周围一定范围实施重点保护的区域。
分项释义同一对象核对
-/
def check_89cebb83f849_36 : Rule :=
  ⟨"遗产区", "承载良渚古城遗址世界文化遗产突出普遍价值，对良渚古城遗址世界文化遗产的遗址本体及周围一定范围实施重点保护", "区域", none⟩
theorem rule_89cebb83f849_36 (e : Evidence) :
    positive (review check_89cebb83f849_36 e) ↔ confirmed check_89cebb83f849_36 e :=
  positive_iff check_89cebb83f849_36 e
example : tests check_89cebb83f849_36 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
