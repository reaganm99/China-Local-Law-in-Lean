import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第三条（节选）　本办法所称住宅专项维修资金，是指业主按规定比例交存并归业主共有，专项用于住宅共用部位、共用设施设备保修期满后的维修、更新和改造的资金。
术语与末尾属类同一对象核对
-/
def check_a7b399073dfb_3 : Rule :=
  ⟨"住宅专项维修资金", "业主按规定比例交存并归业主共有，专项用于住宅共用部位、共用设施设备保修期满后的维修、更新和改造", "资金", none⟩
theorem rule_a7b399073dfb_3 (e : Evidence) :
    positive (review check_a7b399073dfb_3 e) ↔ confirmed check_a7b399073dfb_3 e :=
  positive_iff check_a7b399073dfb_3 e
example : tests check_a7b399073dfb_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第四十四条（节选）　（三）历史城区，是指以三山两塔区域为核心，东起五一路、五四路，西至白马河（含西湖），北起屏山北麓，南至东西河的古城区和城廓外的滨江地区（含台江城区、仓前城区）构成的区域。
分项释义同一对象核对
-/
def check_25f57fdafde8_44 : Rule :=
  ⟨"历史城区", "以三山两塔区域为核心，东起五一路、五四路，西至白马河（含西湖），北起屏山北麓，南至东西河的古城区和城廓外的滨江地区（含台江城区、仓前城区）构成", "区域", none⟩
theorem rule_25f57fdafde8_44 (e : Evidence) :
    positive (review check_25f57fdafde8_44 e) ↔ confirmed check_25f57fdafde8_44 e :=
  positive_iff check_25f57fdafde8_44 e
example : tests check_25f57fdafde8_44 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第三十二条（节选）　本条例所称城市内河管理范围是指城市内河两岸规划绿线以内的区域范围；
术语与末尾属类同一对象核对
-/
def check_4b6be2c98b9b_32 : Rule :=
  ⟨"城市内河管理范围", "城市内河两岸规划绿线以内", "区域范围", none⟩
theorem rule_4b6be2c98b9b_32 (e : Evidence) :
    positive (review check_4b6be2c98b9b_32 e) ↔ confirmed check_4b6be2c98b9b_32 e :=
  positive_iff check_4b6be2c98b9b_32 e
example : tests check_4b6be2c98b9b_32 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第三条（节选）　本规定所称的寿山石雕刻技艺，是指以福州北部山区寿山村等地出产的寿山石为原料，经过解石、相石、打坯、凿坯、修光、磨光等步骤，融合圆雕、钮雕、薄意雕、镂空雕、浮雕、镶嵌等技法，进行作品创作的艺术表现方法。
术语与末尾属类同一对象核对
-/
def check_23bec4089733_3 : Rule :=
  ⟨"寿山石雕刻技艺", "以福州北部山区寿山村等地出产的寿山石为原料，经过解石、相石、打坯、凿坯、修光、磨光等步骤，融合圆雕、钮雕、薄意雕、镂空雕、浮雕、镶嵌等技法，进行作品创作", "艺术表现方法", none⟩
theorem rule_23bec4089733_3 (e : Evidence) :
    positive (review check_23bec4089733_3 e) ↔ confirmed check_23bec4089733_3 e :=
  positive_iff check_23bec4089733_3 e
example : tests check_23bec4089733_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第二十四条（节选）　本办法所称环境卫生设施是指城市公共卫生设施和维护城市环境卫生的作业专用设施，包括公共厕所、倒桶点、果皮箱、垃圾转运站、粪便处理场、垃圾处理场和环境卫生专用标志、车辆、停车场及工作房等。
释义及其明列示例核对
-/
def check_37220ab34002_24 : Rule :=
  ⟨"环境卫生设施", "城市公共卫生设施和维护城市环境卫生", "作业专用设施", some "公共厕所、倒桶点、果皮箱、垃圾转运站、粪便处理场、垃圾处理场和环境卫生专用标志、车辆、停车场及工作房等"⟩
theorem rule_37220ab34002_24 (e : Evidence) :
    positive (review check_37220ab34002_24 e) ↔ confirmed check_37220ab34002_24 e :=
  positive_iff check_37220ab34002_24 e
example : tests check_37220ab34002_24 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第三条（节选）　商业广告，是指以营利为目的，直接或者间接推销商品或者服务的广告。
术语与末尾属类同一对象核对
-/
def check_b3f0046e0a4e_3 : Rule :=
  ⟨"商业广告", "以营利为目的，直接或者间接推销商品或者服务", "广告", none⟩
theorem rule_b3f0046e0a4e_3 (e : Evidence) :
    positive (review check_b3f0046e0a4e_3 e) ↔ confirmed check_b3f0046e0a4e_3 e :=
  positive_iff check_b3f0046e0a4e_3 e
example : tests check_b3f0046e0a4e_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第四十二条（节选）　（一）公共资源，是指公共场所、市政公用设施、行政事业单位和国有企业的建（构）筑物等国有、集体的公共产权资源。
分项释义同一对象核对
-/
def check_b3f0046e0a4e_42 : Rule :=
  ⟨"公共资源", "公共场所、市政公用设施、行政事业单位和国有企业的建（构）筑物等国有、集体", "公共产权资源", none⟩
theorem rule_b3f0046e0a4e_42 (e : Evidence) :
    positive (review check_b3f0046e0a4e_42 e) ↔ confirmed check_b3f0046e0a4e_42 e :=
  positive_iff check_b3f0046e0a4e_42 e
example : tests check_b3f0046e0a4e_42 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第二条（节选）　本规定所称的防洪岸线是指根据国家规定的防洪标准确定的洪水水面与陆域的交接线。
术语与末尾属类同一对象核对
-/
def check_934be0f954a0_2 : Rule :=
  ⟨"防洪岸线", "根据国家规定的防洪标准确定的洪水水面与陆域", "交接线", none⟩
theorem rule_934be0f954a0_2 (e : Evidence) :
    positive (review check_934be0f954a0_2 e) ↔ confirmed check_934be0f954a0_2 e :=
  positive_iff check_934be0f954a0_2 e
example : tests check_934be0f954a0_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第五十三条（节选）　（一）闽江口内港区，是指上游以三江口大桥和道庆洲大桥为界，外港界以一尖尾山、半洋礁、七星礁、沙峰角的连接为界。
分项释义同一对象核对
-/
def check_229fb5a4feb6_53 : Rule :=
  ⟨"闽江口内港区", "上游以三江口大桥和道庆洲大桥为界，外港界以一尖尾山、半洋礁、七星礁、沙峰角", "连接为界", none⟩
theorem rule_229fb5a4feb6_53 (e : Evidence) :
    positive (review check_229fb5a4feb6_53 e) ↔ confirmed check_229fb5a4feb6_53 e :=
  positive_iff check_229fb5a4feb6_53 e
example : tests check_229fb5a4feb6_53 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第二条（节选）　本条例所称私营企业，是指企业全部资产属于公民个人所有，依法登记注册，并按法律规定对企业债务承担有限或无限责任的营利性经济组织。
术语与末尾属类同一对象核对
-/
def check_25865606be1a_2 : Rule :=
  ⟨"私营企业", "企业全部资产属于公民个人所有，依法登记注册，并按法律规定对企业债务承担有限或无限责任", "营利性经济组织", none⟩
theorem rule_25865606be1a_2 (e : Evidence) :
    positive (review check_25865606be1a_2 e) ↔ confirmed check_25865606be1a_2 e :=
  positive_iff check_25865606be1a_2 e
example : tests check_25865606be1a_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第三条（节选）　本规定所称的脱胎漆器技艺，是指在继承我国传统漆艺基础上，以天然大漆为基本制作材料，利用麻布、瓦灰、金属、螺钿等媒介，以传统手工为主要手段，通过制坯、地底、上漆、髹饰等工序，制作平面和立体造型的漆艺作品的技术方法。
术语与末尾属类同一对象核对
-/
def check_2ad1c08051fc_3 : Rule :=
  ⟨"脱胎漆器技艺", "在继承我国传统漆艺基础上，以天然大漆为基本制作材料，利用麻布、瓦灰、金属、螺钿等媒介，以传统手工为主要手段，通过制坯、地底、上漆、髹饰等工序，制作平面和立体造型的漆艺作品", "技术方法", none⟩
theorem rule_2ad1c08051fc_3 (e : Evidence) :
    positive (review check_2ad1c08051fc_3 e) ↔ confirmed check_2ad1c08051fc_3 e :=
  positive_iff check_2ad1c08051fc_3 e
example : tests check_2ad1c08051fc_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第三条（节选）　本条例所称轨道交通，是指地铁、轻轨等采用专用轨道导向运行的城市公共客运交通系统。
术语与末尾属类同一对象核对
-/
def check_c1c8ed7b74ac_3 : Rule :=
  ⟨"轨道交通", "地铁、轻轨等采用专用轨道导向运行", "城市公共客运交通系统", none⟩
theorem rule_c1c8ed7b74ac_3 (e : Evidence) :
    positive (review check_c1c8ed7b74ac_3 e) ↔ confirmed check_c1c8ed7b74ac_3 e :=
  positive_iff check_c1c8ed7b74ac_3 e
example : tests check_c1c8ed7b74ac_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第三条（节选）　本规定所称的软木画技艺，是指始创于福州，以栎树的木栓层软木为主要原料，通过雕画结合的方式，融合浮雕、圆雕、透雕等技法，经过设计、画图、运刀、布景等步骤进行作品制作的艺术表现方法。
术语与末尾属类同一对象核对
-/
def check_458bcebead27_3 : Rule :=
  ⟨"软木画技艺", "始创于福州，以栎树的木栓层软木为主要原料，通过雕画结合的方式，融合浮雕、圆雕、透雕等技法，经过设计、画图、运刀、布景等步骤进行作品制作", "艺术表现方法", none⟩
theorem rule_458bcebead27_3 (e : Evidence) :
    positive (review check_458bcebead27_3 e) ↔ confirmed check_458bcebead27_3 e :=
  positive_iff check_458bcebead27_3 e
example : tests check_458bcebead27_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
