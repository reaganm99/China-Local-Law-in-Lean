import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第十三条（节选）　在喀斯特景观资源保护范围内从事开发建设、生产经营活动，应当符合喀斯特景观资源保护管理规划，
规划方案核对
-/
def check_1b515a7a18f3_13 : Rule := ⟨.planning, "在喀斯特景观资源保护范围内从事开发建设、生产经营活动，", "符合", "喀斯特景观资源保护管理规划", []⟩
theorem rule_1b515a7a18f3_13 (e : Evidence) :
    review check_1b515a7a18f3_13 e = .unmet ↔ gap check_1b515a7a18f3_13 e :=
  gap_iff check_1b515a7a18f3_13 e
example : tests check_1b515a7a18f3_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第十二条（节选）　确因社会经济发展、产业布局调整、城市区域功能调整而需要改变建筑物使用性质的，应当符合控制性详细规划和现行土地政策规定，
规定要求核对
-/
def check_086cb1fe16be_12 : Rule := ⟨.provisions, "确因社会经济发展、产业布局调整、城市区域功能调整而需要改变建筑物使用性质的，", "符合", "控制性详细规划和现行土地政策规定", []⟩
theorem rule_086cb1fe16be_12 (e : Evidence) :
    review check_086cb1fe16be_12 e = .unmet ↔ gap check_086cb1fe16be_12 e :=
  gap_iff check_086cb1fe16be_12 e
example : tests check_086cb1fe16be_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第十一条（节选）　建（构）筑物应当符合城市容貌标准，
标准规范核对
-/
def check_ce749d8b58c7_11 : Rule := ⟨.technical, "建（构）筑物", "符合", "城市容貌标准", []⟩
theorem rule_ce749d8b58c7_11 (e : Evidence) :
    review check_ce749d8b58c7_11 e = .unmet ↔ gap check_ce749d8b58c7_11 e :=
  gap_iff check_ce749d8b58c7_11 e
example : tests check_ce749d8b58c7_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第十二条（节选）　在城市主要街道和重点区域临街建筑物安装空调、热水器等设施应当符合城市容貌标准。
标准规范核对
-/
def check_ce749d8b58c7_12 : Rule := ⟨.technical, "在城市主要街道和重点区域临街建筑物安装空调、热水器等设施", "符合", "城市容貌标准", []⟩
theorem rule_ce749d8b58c7_12 (e : Evidence) :
    review check_ce749d8b58c7_12 e = .unmet ↔ gap check_ce749d8b58c7_12 e :=
  gap_iff check_ce749d8b58c7_12 e
example : tests check_ce749d8b58c7_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第九条（节选）　城市绿化设计应当符合国家、自治区有关标准和规范，
规定要求核对
-/
def check_745aa61d92a0_9 : Rule := ⟨.provisions, "城市绿化设计", "符合", "国家、自治区有关标准和规范", []⟩
theorem rule_745aa61d92a0_9 (e : Evidence) :
    review check_745aa61d92a0_9 e = .unmet ↔ gap check_745aa61d92a0_9 e :=
  gap_iff check_745aa61d92a0_9 e
example : tests check_745aa61d92a0_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第十四条（节选）　旅游经营者应当遵守旅游市场秩序综合监督管理制度，
规定要求核对
-/
def check_21f5f5333ce7_14 : Rule := ⟨.provisions, "旅游经营者", "遵守", "旅游市场秩序综合监督管理制度", []⟩
theorem rule_21f5f5333ce7_14 (e : Evidence) :
    review check_21f5f5333ce7_14 e = .unmet ↔ gap check_21f5f5333ce7_14 e :=
  gap_iff check_21f5f5333ce7_14 e
example : tests check_21f5f5333ce7_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第五条（节选）　在本市行政区域内销售以及办理注册登记、转入登记的机动车船和非道路移动机械，应当符合国家阶段性排放标准。
标准规范核对
-/
def check_8c644459e7ab_5 : Rule := ⟨.technical, "在本市行政区域内销售以及办理注册登记、转入登记的机动车船和非道路移动机械，", "符合", "国家阶段性排放标准", []⟩
theorem rule_8c644459e7ab_5 (e : Evidence) :
    review check_8c644459e7ab_5 e = .unmet ↔ gap check_8c644459e7ab_5 e :=
  gap_iff check_8c644459e7ab_5 e
example : tests check_8c644459e7ab_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第六条（节选）　本市生产、销售的机动车船和非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料添加剂和润滑油添加剂以及其他添加剂的有害物质含量和其他大气环境保护指标应当符合国家有关标准要求。
规定要求核对
-/
def check_8c644459e7ab_6 : Rule := ⟨.provisions, "本市生产、销售的机动车船和非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料添加剂和润滑油添加剂以及其他添加剂的有害物质含量和其他大气环境保护指标", "符合", "国家有关标准要求", []⟩
theorem rule_8c644459e7ab_6 (e : Evidence) :
    review check_8c644459e7ab_6 e = .unmet ↔ gap check_8c644459e7ab_6 e :=
  gap_iff check_8c644459e7ab_6 e
example : tests check_8c644459e7ab_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《桂林市漓江洲岛滩涂保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ed0a7515e4d
原文节选
第四条（节选）　洲岛、滩涂的利用应当符合国土空间规划、桂林世界级旅游城市建设发展规划和漓江风景名胜区规划要求，
规划方案核对
-/
def check_72284afa040c_4 : Rule := ⟨.planning, "洲岛、滩涂的利用", "符合", "国土空间规划、桂林世界级旅游城市建设发展规划和漓江风景名胜区规划要求", []⟩
theorem rule_72284afa040c_4 (e : Evidence) :
    review check_72284afa040c_4 e = .unmet ↔ gap check_72284afa040c_4 e :=
  gap_iff check_72284afa040c_4 e
example : tests check_72284afa040c_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第十条（节选）　漓江风景名胜区内的一切建设活动应当符合漓江风景名胜区规划要求。
规划方案核对
-/
def check_fdd725fcc9f1_10 : Rule := ⟨.planning, "漓江风景名胜区内的一切建设活动", "符合", "漓江风景名胜区规划要求", []⟩
theorem rule_fdd725fcc9f1_10 (e : Evidence) :
    review check_fdd725fcc9f1_10 e = .unmet ↔ gap check_fdd725fcc9f1_10 e :=
  gap_iff check_fdd725fcc9f1_10 e
example : tests check_fdd725fcc9f1_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第三十一条（节选）　在灵渠保护范围及建设控制地带和环境协调区范围内开辟、建设游览区，应当符合灵渠保护规划要求。
规划方案核对
-/
def check_7d08e748f54f_31 : Rule := ⟨.planning, "在灵渠保护范围及建设控制地带和环境协调区范围内开辟、建设游览区，", "符合", "灵渠保护规划要求", []⟩
theorem rule_7d08e748f54f_31 (e : Evidence) :
    review check_7d08e748f54f_31 e = .unmet ↔ gap check_7d08e748f54f_31 e :=
  gap_iff check_7d08e748f54f_31 e
example : tests check_7d08e748f54f_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第十三条（节选）　在经公布为文物保护单位的石刻的建设控制地带内进行的建设工程，应当符合石刻保护规划的要求，
规划方案核对
-/
def check_3054a57c1cae_13 : Rule := ⟨.planning, "在经公布为文物保护单位的石刻的建设控制地带内进行的建设工程，", "符合", "石刻保护规划的要求", []⟩
theorem rule_3054a57c1cae_13 (e : Evidence) :
    review check_3054a57c1cae_13 e = .unmet ↔ gap check_3054a57c1cae_13 e :=
  gap_iff check_3054a57c1cae_13 e
example : tests check_3054a57c1cae_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
