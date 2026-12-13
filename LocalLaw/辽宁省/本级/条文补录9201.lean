import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第四十七条（节选）　经营性人力资源服务机构，是指依法设立的从事人力资源服务经营活动的机构。
术语与末尾属类同一对象核对
-/
def check_7dddee3249dd_47 : Rule :=
  ⟨"经营性人力资源服务机构", "依法设立的从事人力资源服务经营活动", "机构", none⟩
theorem rule_7dddee3249dd_47 (e : Evidence) :
    positive (review check_7dddee3249dd_47 e) ↔ confirmed check_7dddee3249dd_47 e :=
  positive_iff check_7dddee3249dd_47 e
example : tests check_7dddee3249dd_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第三条（节选）　本条例所称企业国有资产，是指省、市、县人民政府对企业各种形式的出资所形成的权益。
术语与末尾属类同一对象核对
-/
def check_67cfe99e8bb9_3 : Rule :=
  ⟨"企业国有资产", "省、市、县人民政府对企业各种形式的出资所形成", "权益", none⟩
theorem rule_67cfe99e8bb9_3 (e : Evidence) :
    positive (review check_67cfe99e8bb9_3 e) ↔ confirmed check_67cfe99e8bb9_3 e :=
  positive_iff check_67cfe99e8bb9_3 e
example : tests check_67cfe99e8bb9_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第二条（节选）　本条例所称大伙房饮用水水源，是指位于大伙房饮用水水源保护区、准保护区内用于城乡集中式供水的地表水水源。
术语与末尾属类同一对象核对
-/
def check_0d76753d5ac8_2 : Rule :=
  ⟨"大伙房饮用水水源", "位于大伙房饮用水水源保护区、准保护区内用于城乡集中式供水", "地表水水源", none⟩
theorem rule_0d76753d5ac8_2 (e : Evidence) :
    positive (review check_0d76753d5ac8_2 e) ↔ confirmed check_0d76753d5ac8_2 e :=
  positive_iff check_0d76753d5ac8_2 e
example : tests check_0d76753d5ac8_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第四十八条（节选）　本条例所称公办幼儿园，是指国家机构或者企业事业单位、社会组织利用财政性经费或者国有（集体）资产举办的幼儿园。
术语与末尾属类同一对象核对
-/
def check_c9f258317277_48 : Rule :=
  ⟨"公办幼儿园", "国家机构或者企业事业单位、社会组织利用财政性经费或者国有（集体）资产举办", "幼儿园", none⟩
theorem rule_c9f258317277_48 (e : Evidence) :
    positive (review check_c9f258317277_48 e) ↔ confirmed check_c9f258317277_48 e :=
  positive_iff check_c9f258317277_48 e
example : tests check_c9f258317277_48 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第二条（节选）　本条例所称学校安全是指学校校园和学校周边环境安全以及学校组织的校外活动安全。
术语与末尾属类同一对象核对
-/
def check_343cf70ce6f5_2 : Rule :=
  ⟨"学校安全", "学校校园和学校周边环境安全以及学校组织", "校外活动安全", none⟩
theorem rule_343cf70ce6f5_2 (e : Evidence) :
    positive (review check_343cf70ce6f5_2 e) ↔ confirmed check_343cf70ce6f5_2 e :=
  positive_iff check_343cf70ce6f5_2 e
example : tests check_343cf70ce6f5_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第三条（节选）　本条例所称客运出租汽车，是指按照乘客或者承租人意愿提供出租汽车运营服务或者汽车租赁服务的小型客车。
术语与末尾属类同一对象核对
-/
def check_88b55be550a7_3 : Rule :=
  ⟨"客运出租汽车", "按照乘客或者承租人意愿提供出租汽车运营服务或者汽车租赁服务", "小型客车", none⟩
theorem rule_88b55be550a7_3 (e : Evidence) :
    positive (review check_88b55be550a7_3 e) ↔ confirmed check_88b55be550a7_3 e :=
  positive_iff check_88b55be550a7_3 e
example : tests check_88b55be550a7_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第二十一条（节选）　巡游车运营服务，是指在道路上巡游揽客、站点候客，喷涂、安装出租汽车标识，使用符合条件的车辆和驾驶员为乘客提供出行服务，并按照乘客意愿行驶，根据行驶里程和时间计费的出租汽车经营活动。
术语与末尾属类同一对象核对
-/
def check_88b55be550a7_21 : Rule :=
  ⟨"巡游车运营服务", "在道路上巡游揽客、站点候客，喷涂、安装出租汽车标识，使用符合条件的车辆和驾驶员为乘客提供出行服务，并按照乘客意愿行驶，根据行驶里程和时间计费", "出租汽车经营活动", none⟩
theorem rule_88b55be550a7_21 (e : Evidence) :
    positive (review check_88b55be550a7_21 e) ↔ confirmed check_88b55be550a7_21 e :=
  positive_iff check_88b55be550a7_21 e
example : tests check_88b55be550a7_21 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第二十九条（节选）　网约车运营服务，是指以互联网技术为依托构建服务平台，整合供需信息，使用符合条件的车辆和驾驶员，提供非巡游的预约出租汽车经营活动。
术语与末尾属类同一对象核对
-/
def check_88b55be550a7_29 : Rule :=
  ⟨"网约车运营服务", "以互联网技术为依托构建服务平台，整合供需信息，使用符合条件的车辆和驾驶员，提供非巡游", "预约出租汽车经营活动", none⟩
theorem rule_88b55be550a7_29 (e : Evidence) :
    positive (review check_88b55be550a7_29 e) ↔ confirmed check_88b55be550a7_29 e :=
  positive_iff check_88b55be550a7_29 e
example : tests check_88b55be550a7_29 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第二条（节选）　本条例所称建设工程质量，是指有关法律、法规、技术标准、设计文件和合同中对建设工程的安全、适用、经济、美观等方面的综合要求。
术语与末尾属类同一对象核对
-/
def check_9b8b0c46fd08_2 : Rule :=
  ⟨"建设工程质量", "有关法律、法规、技术标准、设计文件和合同中对建设工程的安全、适用、经济、美观等方面", "综合要求", none⟩
theorem rule_9b8b0c46fd08_2 (e : Evidence) :
    positive (review check_9b8b0c46fd08_2 e) ↔ confirmed check_9b8b0c46fd08_2 e :=
  positive_iff check_9b8b0c46fd08_2 e
example : tests check_9b8b0c46fd08_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第四十条（节选）　（二）法律援助机构，是指政府设立或者确定的具体负责受理、审查法律援助申请，组织法律服务机构和法律援助人员办理法律援助事项等工作的组织；
分项释义同一对象核对
-/
def check_0d78b7c20544_40 : Rule :=
  ⟨"法律援助机构", "政府设立或者确定的具体负责受理、审查法律援助申请，组织法律服务机构和法律援助人员办理法律援助事项等工作", "组织", none⟩
theorem rule_0d78b7c20544_40 (e : Evidence) :
    positive (review check_0d78b7c20544_40 e) ↔ confirmed check_0d78b7c20544_40 e :=
  positive_iff check_0d78b7c20544_40 e
example : tests check_0d78b7c20544_40 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第二条（节选）　本条例所称清真食品，是指按照回、维吾尔、哈萨克、柯尔克孜、塔吉克、乌孜别克、塔塔尔、撒拉、保安、东乡等少数民族（以下称具有清真饮食习惯的少数民族）的风俗习惯和宗教信仰，生产、加工的食品。
术语与末尾属类同一对象核对
-/
def check_1fad915e71b0_2 : Rule :=
  ⟨"清真食品", "按照回、维吾尔、哈萨克、柯尔克孜、塔吉克、乌孜别克、塔塔尔、撒拉、保安、东乡等少数民族（以下称具有清真饮食习惯的少数民族）的风俗习惯和宗教信仰，生产、加工", "食品", none⟩
theorem rule_1fad915e71b0_2 (e : Evidence) :
    positive (review check_1fad915e71b0_2 e) ↔ confirmed check_1fad915e71b0_2 e :=
  positive_iff check_1fad915e71b0_2 e
example : tests check_1fad915e71b0_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第三条（节选）　本条例所称社会信用，是指自然人、法人和非法人组织（以下统称信用主体）在社会和经济活动中遵循诚信原则，遵守法定义务或者履行约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_3605e77d032a_3 : Rule :=
  ⟨"社会信用", "自然人、法人和非法人组织（以下统称信用主体）在社会和经济活动中遵循诚信原则，遵守法定义务或者履行约定义务", "状态", none⟩
theorem rule_3605e77d032a_3 (e : Evidence) :
    positive (review check_3605e77d032a_3 e) ↔ confirmed check_3605e77d032a_3 e :=
  positive_iff check_3605e77d032a_3 e
example : tests check_3605e77d032a_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第三十一条（节选）　（二）沿海地区是指本省大连市、丹东市、锦州市、营口市、盘锦市、葫芦岛市所辖沿海的县级行政区域；
分项释义同一对象核对
-/
def check_3f707828146f_31 : Rule :=
  ⟨"沿海地区", "本省大连市、丹东市、锦州市、营口市、盘锦市、葫芦岛市所辖沿海", "县级行政区域", none⟩
theorem rule_3f707828146f_31 (e : Evidence) :
    positive (review check_3f707828146f_31 e) ↔ confirmed check_3f707828146f_31 e :=
  positive_iff check_3f707828146f_31 e
example : tests check_3f707828146f_31 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第二条（节选）　营业性道路运输，是指为社会提供劳务、发生各种方式费用结算的道路运输。
术语与末尾属类同一对象核对
-/
def check_6d5bdf5144eb_2 : Rule :=
  ⟨"营业性道路运输", "为社会提供劳务、发生各种方式费用结算", "道路运输", none⟩
theorem rule_6d5bdf5144eb_2 (e : Evidence) :
    positive (review check_6d5bdf5144eb_2 e) ↔ confirmed check_6d5bdf5144eb_2 e :=
  positive_iff check_6d5bdf5144eb_2 e
example : tests check_6d5bdf5144eb_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
