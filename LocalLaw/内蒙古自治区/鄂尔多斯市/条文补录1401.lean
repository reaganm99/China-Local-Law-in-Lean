import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第十九条（节选）　各种类型保护工程，应当符合相关法律法规、技术规范和标准。
标准规范核对
-/
def check_d45f46b5e009_19 : Rule := ⟨.technical, "各种类型保护工程，", "符合", "相关法律法规、技术规范和标准", []⟩
theorem rule_d45f46b5e009_19 (e : Evidence) :
    review check_d45f46b5e009_19 e = .unmet ↔ gap check_d45f46b5e009_19 e :=
  gap_iff check_d45f46b5e009_19 e
example : tests check_d45f46b5e009_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第十二条（节选）　停车场充电设施建设应当符合国家、自治区充电设施建设标准和设计规范。
标准规范核对
-/
def check_445459cded0a_12 : Rule := ⟨.technical, "停车场充电设施建设", "符合", "国家、自治区充电设施建设标准和设计规范", []⟩
theorem rule_445459cded0a_12 (e : Evidence) :
    review check_445459cded0a_12 e = .unmet ↔ gap check_445459cded0a_12 e :=
  gap_iff check_445459cded0a_12 e
example : tests check_445459cded0a_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第十一条（节选）　农村牧区人居环境治理基础设施建设，应当符合国家、自治区相关标准和技术规范。
标准规范核对
-/
def check_1a31f5ffe9b1_11 : Rule := ⟨.technical, "农村牧区人居环境治理基础设施建设，", "符合", "国家、自治区相关标准和技术规范", []⟩
theorem rule_1a31f5ffe9b1_11 (e : Evidence) :
    review check_1a31f5ffe9b1_11 e = .unmet ↔ gap check_1a31f5ffe9b1_11 e :=
  gap_iff check_1a31f5ffe9b1_11 e
example : tests check_1a31f5ffe9b1_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第四十二条（节选）　户外广告设施、招牌、标牌的设置以及语言文字的使用，应当符合有关法律、法规的规定和技术规范。
标准规范核对
-/
def check_1a31f5ffe9b1_42 : Rule := ⟨.technical, "户外广告设施、招牌、标牌的设置以及语言文字的使用，", "符合", "有关法律、法规的规定和技术规范", []⟩
theorem rule_1a31f5ffe9b1_42 (e : Evidence) :
    review check_1a31f5ffe9b1_42 e = .unmet ↔ gap check_1a31f5ffe9b1_42 e :=
  gap_iff check_1a31f5ffe9b1_42 e
example : tests check_1a31f5ffe9b1_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第二十二条（节选）　电动汽车、电动自行车、电动摩托车充电设施的设计、安装、使用、管理应当符合有关法律、法规规定和国家标准、行业标准。
标准规范核对
-/
def check_15495d608bd7_22 : Rule := ⟨.technical, "电动汽车、电动自行车、电动摩托车充电设施的设计、安装、使用、管理", "符合", "有关法律、法规规定和国家标准、行业标准", []⟩
theorem rule_15495d608bd7_22 (e : Evidence) :
    review check_15495d608bd7_22 e = .unmet ↔ gap check_15495d608bd7_22 e :=
  gap_iff check_15495d608bd7_22 e
example : tests check_15495d608bd7_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第三条（节选）　政务服务应当遵循依法诚信、公开公正、廉洁规范、高效便民的原则。
并列原则核对
-/
def check_6e673c210492_3 : Rule := ⟨.principles, "政务服务", "遵循", "依法诚信", ["公开公正", "廉洁规范", "高效便民"]⟩
theorem rule_6e673c210492_3 (e : Evidence) :
    review check_6e673c210492_3 e = .unmet ↔ gap check_6e673c210492_3 e :=
  gap_iff check_6e673c210492_3 e
example : tests check_6e673c210492_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第三条（节选）　智能网联汽车发展应当遵循市场主导、政府引导、创新驱动、开放合作、包容审慎、安全可控的原则。
并列原则核对
-/
def check_f34818534d4b_3 : Rule := ⟨.principles, "智能网联汽车发展", "遵循", "市场主导", ["政府引导", "创新驱动", "开放合作", "包容审慎", "安全可控"]⟩
theorem rule_f34818534d4b_3 (e : Evidence) :
    review check_f34818534d4b_3 e = .unmet ↔ gap check_f34818534d4b_3 e :=
  gap_iff check_f34818534d4b_3 e
example : tests check_f34818534d4b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第三十三条（节选）　智能网联汽车以及功能型无人车上道路行驶，应当遵守道路交通安全法律、法规的规定。
规定要求核对
-/
def check_f34818534d4b_33 : Rule := ⟨.provisions, "智能网联汽车以及功能型无人车上道路行驶，", "遵守", "道路交通安全法律、法规的规定", []⟩
theorem rule_f34818534d4b_33 (e : Evidence) :
    review check_f34818534d4b_33 e = .unmet ↔ gap check_f34818534d4b_33 e :=
  gap_iff check_f34818534d4b_33 e
example : tests check_f34818534d4b_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第三十八条（节选）　处理个人信息，应当遵循合法、正当、必要和诚信的原则，
并列原则核对
-/
def check_f34818534d4b_38 : Rule := ⟨.principles, "处理个人信息，", "遵循", "合法", ["正当", "必要和诚信"]⟩
theorem rule_f34818534d4b_38 (e : Evidence) :
    review check_f34818534d4b_38 e = .unmet ↔ gap check_f34818534d4b_38 e :=
  gap_iff check_f34818534d4b_38 e
example : tests check_f34818534d4b_38 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第三条（节选）　促进民营经济发展应当坚持公平竞争、扶持引导、完善服务、保障权益的原则。
并列原则核对
-/
def check_031a5ec38e46_3 : Rule := ⟨.principles, "促进民营经济发展", "坚持", "公平竞争", ["扶持引导", "完善服务", "保障权益"]⟩
theorem rule_031a5ec38e46_3 (e : Evidence) :
    review check_031a5ec38e46_3 e = .unmet ↔ gap check_031a5ec38e46_3 e :=
  gap_iff check_031a5ec38e46_3 e
example : tests check_031a5ec38e46_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第四条（节选）　开发、利用、节约、保护和管理水资源应当坚持节水优先、统筹兼顾、集约使用、精打细算的原则，
并列原则核对
-/
def check_50b22565abb8_4 : Rule := ⟨.principles, "开发、利用、节约、保护和管理水资源", "坚持", "节水优先", ["统筹兼顾", "集约使用", "精打细算"]⟩
theorem rule_50b22565abb8_4 (e : Evidence) :
    review check_50b22565abb8_4 e = .unmet ↔ gap check_50b22565abb8_4 e :=
  gap_iff check_50b22565abb8_4 e
example : tests check_50b22565abb8_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第十四条（节选）　海绵城市建设项目实施过程中，建设、勘察、设计、施工和监理单位应当执行海绵城市建设各项技术标准，
标准规范核对
-/
def check_3c3d3079b2da_14 : Rule := ⟨.technical, "海绵城市建设项目实施过程中，建设、勘察、设计、施工和监理单位", "执行", "海绵城市建设各项技术标准", []⟩
theorem rule_3c3d3079b2da_14 (e : Evidence) :
    review check_3c3d3079b2da_14 e = .unmet ↔ gap check_3c3d3079b2da_14 e :=
  gap_iff check_3c3d3079b2da_14 e
example : tests check_3c3d3079b2da_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第三十八条（节选）　畜禽养殖场、定点屠宰企业等的选址、建设和管理应当符合法律、法规规定。
规定要求核对
-/
def check_acf0f3999ed2_38 : Rule := ⟨.provisions, "畜禽养殖场、定点屠宰企业等的选址、建设和管理", "符合", "法律、法规规定", []⟩
theorem rule_acf0f3999ed2_38 (e : Evidence) :
    review check_acf0f3999ed2_38 e = .unmet ↔ gap check_acf0f3999ed2_38 e :=
  gap_iff check_acf0f3999ed2_38 e
example : tests check_acf0f3999ed2_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第八条（节选）　电梯机房、井道、底坑、通道等建设工程的设计与施工、电梯的选型和配置，应当符合法律、法规以及相关安全技术规范、标准的规定，
规定要求核对
-/
def check_7071c553e9c2_8 : Rule := ⟨.provisions, "电梯机房、井道、底坑、通道等建设工程的设计与施工、电梯的选型和配置，", "符合", "法律、法规以及相关安全技术规范、标准的规定", []⟩
theorem rule_7071c553e9c2_8 (e : Evidence) :
    review check_7071c553e9c2_8 e = .unmet ↔ gap check_7071c553e9c2_8 e :=
  gap_iff check_7071c553e9c2_8 e
example : tests check_7071c553e9c2_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第二十七条（节选）　加装电梯的方案设计应当符合规划、建设、安全、消防等方面的法律、法规以及技术规范、标准的规定。
规定要求核对
-/
def check_7071c553e9c2_27 : Rule := ⟨.provisions, "加装电梯的方案设计", "符合", "规划、建设、安全、消防等方面的法律、法规以及技术规范、标准的规定", []⟩
theorem rule_7071c553e9c2_27 (e : Evidence) :
    review check_7071c553e9c2_27 e = .unmet ↔ gap check_7071c553e9c2_27 e :=
  gap_iff check_7071c553e9c2_27 e
example : tests check_7071c553e9c2_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第四条（节选）　绿色矿山建设应当执行国家、自治区相关行业标准。
标准规范核对
-/
def check_4a2dd4f781f3_4 : Rule := ⟨.technical, "绿色矿山建设", "执行", "国家、自治区相关行业标准", []⟩
theorem rule_4a2dd4f781f3_4 (e : Evidence) :
    review check_4a2dd4f781f3_4 e = .unmet ↔ gap check_4a2dd4f781f3_4 e :=
  gap_iff check_4a2dd4f781f3_4 e
example : tests check_4a2dd4f781f3_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第九条（节选）　集中式饮用水水源应当符合国家有关水质等标准、规范的要求。
规定要求核对
-/
def check_97982fe04933_9 : Rule := ⟨.provisions, "集中式饮用水水源", "符合", "国家有关水质等标准、规范的要求", []⟩
theorem rule_97982fe04933_9 (e : Evidence) :
    review check_97982fe04933_9 e = .unmet ↔ gap check_97982fe04933_9 e :=
  gap_iff check_97982fe04933_9 e
example : tests check_97982fe04933_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第十四条（节选）　保护区和保护范围的划定应当符合国家集中式饮用水水源保护区划分技术规范。
标准规范核对
-/
def check_97982fe04933_14 : Rule := ⟨.technical, "保护区和保护范围的划定", "符合", "国家集中式饮用水水源保护区划分技术规范", []⟩
theorem rule_97982fe04933_14 (e : Evidence) :
    review check_97982fe04933_14 e = .unmet ↔ gap check_97982fe04933_14 e :=
  gap_iff check_97982fe04933_14 e
example : tests check_97982fe04933_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第二十二条（节选）　新建、改建、扩建集中式饮用水水源工程应当符合生态环境保护规划、水资源综合规划、水功能区划、中长期城乡供水水源规划，
规划方案核对
-/
def check_97982fe04933_22 : Rule := ⟨.planning, "新建、改建、扩建集中式饮用水水源工程", "符合", "生态环境保护规划、水资源综合规划、水功能区划、中长期城乡供水水源规划", []⟩
theorem rule_97982fe04933_22 (e : Evidence) :
    review check_97982fe04933_22 e = .unmet ↔ gap check_97982fe04933_22 e :=
  gap_iff check_97982fe04933_22 e
example : tests check_97982fe04933_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第七条（节选）　黄河河道建设与整治应当符合黄河流域综合规划以及国家规定的防洪标准和其他有关技术要求，
标准规范核对
-/
def check_149fc2916d13_7 : Rule := ⟨.technical, "黄河河道建设与整治", "符合", "黄河流域综合规划以及国家规定的防洪标准和其他有关技术要求", []⟩
theorem rule_149fc2916d13_7 (e : Evidence) :
    review check_149fc2916d13_7 e = .unmet ↔ gap check_149fc2916d13_7 e :=
  gap_iff check_149fc2916d13_7 e
example : tests check_149fc2916d13_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第二十七条（节选）　黄河河道管理范围内绿化，应当符合河道行洪、引排、防汛抢险、工程安全与水土保持的要求。
规定要求核对
-/
def check_149fc2916d13_27 : Rule := ⟨.provisions, "黄河河道管理范围内绿化，", "符合", "河道行洪、引排、防汛抢险、工程安全与水土保持的要求", []⟩
theorem rule_149fc2916d13_27 (e : Evidence) :
    review check_149fc2916d13_27 e = .unmet ↔ gap check_149fc2916d13_27 e :=
  gap_iff check_149fc2916d13_27 e
example : tests check_149fc2916d13_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
