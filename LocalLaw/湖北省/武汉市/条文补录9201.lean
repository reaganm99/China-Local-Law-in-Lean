import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第三条（节选）　本条例所称住房公积金，是指国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工缴存的长期住房储金。
术语与末尾属类同一对象核对
-/
def check_e181b4e11718_3 : Rule :=
  ⟨"住房公积金", "国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工缴存", "长期住房储金", none⟩
theorem rule_e181b4e11718_3 (e : Evidence) :
    positive (review check_e181b4e11718_3 e) ↔ confirmed check_e181b4e11718_3 e :=
  positive_iff check_e181b4e11718_3 e
example : tests check_e181b4e11718_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第三条（节选）　公共人力资源服务机构，是指市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）设立的提供公共就业和人才服务的机构。
术语与末尾属类同一对象核对
-/
def check_c217686a9158_3 : Rule :=
  ⟨"公共人力资源服务机构", "市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）设立的提供公共就业和人才服务", "机构", none⟩
theorem rule_c217686a9158_3 (e : Evidence) :
    positive (review check_c217686a9158_3 e) ↔ confirmed check_c217686a9158_3 e :=
  positive_iff check_c217686a9158_3 e
example : tests check_c217686a9158_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第二条（节选）　本办法所称革命老区是指第二次国内革命战争和抗日战争时期在中国共产党领导下建立和发展起来的革命老根据地。
术语与末尾属类同一对象核对
-/
def check_c3fad2fc045b_2 : Rule :=
  ⟨"革命老区", "第二次国内革命战争和抗日战争时期在中国共产党领导下建立和发展起来", "革命老根据地", none⟩
theorem rule_c3fad2fc045b_2 (e : Evidence) :
    positive (review check_c3fad2fc045b_2 e) ↔ confirmed check_c3fad2fc045b_2 e :=
  positive_iff check_c3fad2fc045b_2 e
example : tests check_c3fad2fc045b_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第五十三条（节选）　地质遗迹，是指在地球演化的漫长地质历史时期，由于各种内外动力地质作用，形成、发展并遗留下来的珍贵的、不可再生的地质自然遗产。
术语与末尾属类同一对象核对
-/
def check_e1a445aef35f_53 : Rule :=
  ⟨"地质遗迹", "在地球演化的漫长地质历史时期，由于各种内外动力地质作用，形成、发展并遗留下来的珍贵的、不可再生", "地质自然遗产", none⟩
theorem rule_e1a445aef35f_53 (e : Evidence) :
    positive (review check_e1a445aef35f_53 e) ↔ confirmed check_e1a445aef35f_53 e :=
  positive_iff check_e1a445aef35f_53 e
example : tests check_e1a445aef35f_53 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第四十八条（节选）　（一）生态要素，是指为构建城市生态框架体系，需要作为基本生态控制线划定要素的生态资源；
分项释义同一对象核对
-/
def check_2d0221cc7fc0_48 : Rule :=
  ⟨"生态要素", "为构建城市生态框架体系，需要作为基本生态控制线划定要素", "生态资源", none⟩
theorem rule_2d0221cc7fc0_48 (e : Evidence) :
    positive (review check_2d0221cc7fc0_48 e) ↔ confirmed check_2d0221cc7fc0_48 e :=
  positive_iff check_2d0221cc7fc0_48 e
example : tests check_2d0221cc7fc0_48 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第六十四条（节选）　（一）巡游出租汽车，是指在道路上巡游揽客、站点候客，以符合条件的车辆和驾驶员为乘客提供运输服务，按照乘客意愿行驶，根据行驶里程和时间计费的方式经营的客运出租汽车。
分项释义同一对象核对
-/
def check_4def67cc9945_64 : Rule :=
  ⟨"巡游出租汽车", "在道路上巡游揽客、站点候客，以符合条件的车辆和驾驶员为乘客提供运输服务，按照乘客意愿行驶，根据行驶里程和时间计费的方式经营", "客运出租汽车", none⟩
theorem rule_4def67cc9945_64 (e : Evidence) :
    positive (review check_4def67cc9945_64 e) ↔ confirmed check_4def67cc9945_64 e :=
  positive_iff check_4def67cc9945_64 e
example : tests check_4def67cc9945_64 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第三十五条（节选）　吸烟，是指吸入、呼出烟草的烟雾或者有害电子烟气雾，以及持有点燃的烟草制品的行为。
术语与末尾属类同一对象核对
-/
def check_a55396d5dbd2_35 : Rule :=
  ⟨"吸烟", "吸入、呼出烟草的烟雾或者有害电子烟气雾，以及持有点燃的烟草制品", "行为", none⟩
theorem rule_a55396d5dbd2_35 (e : Evidence) :
    positive (review check_a55396d5dbd2_35 e) ↔ confirmed check_a55396d5dbd2_35 e :=
  positive_iff check_a55396d5dbd2_35 e
example : tests check_a55396d5dbd2_35 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第四十七条（节选）　（一）道路测试，是指在指定路段进行的智能网联汽车自动驾驶功能测试活动。
分项释义同一对象核对
-/
def check_b436d893e56e_47 : Rule :=
  ⟨"道路测试", "在指定路段进行", "智能网联汽车自动驾驶功能测试活动", none⟩
theorem rule_b436d893e56e_47 (e : Evidence) :
    positive (review check_b436d893e56e_47 e) ↔ confirmed check_b436d893e56e_47 e :=
  positive_iff check_b436d893e56e_47 e
example : tests check_b436d893e56e_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第四十二条（节选）　（一）机动车和非道路移动机械排气污染，是指由机动车和非道路移动机械排气管、曲轴箱和燃油燃气系统蒸发、排放污染物所造成的污染。
分项释义同一对象核对
-/
def check_3e1c0df76e8c_42 : Rule :=
  ⟨"机动车和非道路移动机械排气污染", "由机动车和非道路移动机械排气管、曲轴箱和燃油燃气系统蒸发、排放污染物所造成", "污染", none⟩
theorem rule_3e1c0df76e8c_42 (e : Evidence) :
    positive (review check_3e1c0df76e8c_42 e) ↔ confirmed check_3e1c0df76e8c_42 e :=
  positive_iff check_3e1c0df76e8c_42 e
example : tests check_3e1c0df76e8c_42 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第五十二条（节选）　（二）专利导航，是指在宏观决策、产业规划、企业经营和创新活动中，以专利数据为核心融合各类数据资源，分析区域发展定位、产业竞争格局、企业经营决策和技术创新方向，服务创新资源有效配置，提高决策精准性和科学性的新型专利信息应用模式。
分项释义同一对象核对
-/
def check_be4e22bd5afe_52 : Rule :=
  ⟨"专利导航", "在宏观决策、产业规划、企业经营和创新活动中，以专利数据为核心融合各类数据资源，分析区域发展定位、产业竞争格局、企业经营决策和技术创新方向，服务创新资源有效配置，提高决策精准性和科学性", "新型专利信息应用模式", none⟩
theorem rule_be4e22bd5afe_52 (e : Evidence) :
    positive (review check_be4e22bd5afe_52 e) ↔ confirmed check_be4e22bd5afe_52 e :=
  positive_iff check_be4e22bd5afe_52 e
example : tests check_be4e22bd5afe_52 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文节选
第三条（节选）　本规定所称含磷洗涤用品，是指总磷酸盐含量（以五氧化二磷计）超过国家标准的洗涤用品。
术语与末尾属类同一对象核对
-/
def check_4ed78de65167_3 : Rule :=
  ⟨"含磷洗涤用品", "总磷酸盐含量（以五氧化二磷计）超过国家标准", "洗涤用品", none⟩
theorem rule_4ed78de65167_3 (e : Evidence) :
    positive (review check_4ed78de65167_3 e) ↔ confirmed check_4ed78de65167_3 e :=
  positive_iff check_4ed78de65167_3 e
example : tests check_4ed78de65167_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
