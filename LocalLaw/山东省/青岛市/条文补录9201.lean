import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第六十八条（节选）　（三）道路停车泊位，是指依法在城市道路范围内设置的供机动车临时停放的区域。
分项释义同一对象核对
-/
def check_709e18a77cb9_68 : Rule :=
  ⟨"道路停车泊位", "依法在城市道路范围内设置的供机动车临时停放", "区域", none⟩
theorem rule_709e18a77cb9_68 (e : Evidence) :
    positive (review check_709e18a77cb9_68 e) ↔ confirmed check_709e18a77cb9_68 e :=
  positive_iff check_709e18a77cb9_68 e
example : tests check_709e18a77cb9_68 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第五十一条（节选）　本条例所称价值要素，是指能集中体现历史建筑和传统风貌建筑的价值特色的构成要素，包括但不限于总体要素、立面部位要素、屋面部位要素、室内部位要素、装饰要素、环境要素。
释义及其明列示例核对
-/
def check_be1e75f810e4_51 : Rule :=
  ⟨"价值要素", "能集中体现历史建筑和传统风貌建筑的价值特色", "构成要素", some "但不限于总体要素、立面部位要素、屋面部位要素、室内部位要素、装饰要素、环境要素"⟩
theorem rule_be1e75f810e4_51 (e : Evidence) :
    positive (review check_be1e75f810e4_51 e) ↔ confirmed check_be1e75f810e4_51 e :=
  positive_iff check_be1e75f810e4_51 e
example : tests check_be1e75f810e4_51 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第三条（节选）　本条例所称结建式地下空间，是指结合地表建筑开发建设的地下空间。
术语与末尾属类同一对象核对
-/
def check_6ec6308781b3_3 : Rule :=
  ⟨"结建式地下空间", "结合地表建筑开发建设", "地下空间", none⟩
theorem rule_6ec6308781b3_3 (e : Evidence) :
    positive (review check_6ec6308781b3_3 e) ↔ confirmed check_6ec6308781b3_3 e :=
  positive_iff check_6ec6308781b3_3 e
example : tests check_6ec6308781b3_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第三十三条（节选）　(三)包费制,是指用水单位包缴居民生活用水水费的作法。
分项释义同一对象核对
-/
def check_4d2331ec7b76_33 : Rule :=
  ⟨"包费制,", "用水单位包缴居民生活用水水费", "作法", none⟩
theorem rule_4d2331ec7b76_33 (e : Evidence) :
    positive (review check_4d2331ec7b76_33 e) ↔ confirmed check_4d2331ec7b76_33 e :=
  positive_iff check_4d2331ec7b76_33 e
example : tests check_4d2331ec7b76_33 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第五十六条（节选）　（一）排水，是指向排水设施排放雨水、污水，以及接纳、输送、处理雨水、污水的行为；
分项释义同一对象核对
-/
def check_4b3429cc2146_56 : Rule :=
  ⟨"排水", "向排水设施排放雨水、污水，以及接纳、输送、处理雨水、污水", "行为", none⟩
theorem rule_4b3429cc2146_56 (e : Evidence) :
    positive (review check_4b3429cc2146_56 e) ↔ confirmed check_4b3429cc2146_56 e :=
  positive_iff check_4b3429cc2146_56 e
example : tests check_4b3429cc2146_56 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第六十五条（节选）　（二）专职安全生产管理人员，是指在生产经营单位中专门负责安全生产管理，不再兼任其他工作的人员。
分项释义同一对象核对
-/
def check_95956739203e_65 : Rule :=
  ⟨"专职安全生产管理人员", "在生产经营单位中专门负责安全生产管理，不再兼任其他工作", "人员", none⟩
theorem rule_95956739203e_65 (e : Evidence) :
    positive (review check_95956739203e_65 e) ↔ confirmed check_95956739203e_65 e :=
  positive_iff check_95956739203e_65 e
example : tests check_95956739203e_65 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第四十九条（节选）　本条例所称巡游出租汽车，是指可在道路上巡游揽客、站点候客或者以电信、互联网等方式预约揽客，喷涂、安装出租汽车标志，以符合条件的车辆和驾驶劳务为乘客提供出行服务，根据行驶里程和时间计费的出租汽车。
术语与末尾属类同一对象核对
-/
def check_ad6801cd932a_49 : Rule :=
  ⟨"巡游出租汽车", "可在道路上巡游揽客、站点候客或者以电信、互联网等方式预约揽客，喷涂、安装出租汽车标志，以符合条件的车辆和驾驶劳务为乘客提供出行服务，根据行驶里程和时间计费", "出租汽车", none⟩
theorem rule_ad6801cd932a_49 (e : Evidence) :
    positive (review check_ad6801cd932a_49 e) ↔ confirmed check_ad6801cd932a_49 e :=
  positive_iff check_ad6801cd932a_49 e
example : tests check_ad6801cd932a_49 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第六十四条（节选）　（一）新建，是指新建设或者将原建筑物全部拆除而重新建设的建设行为。
分项释义同一对象核对
-/
def check_2825c2053589_64 : Rule :=
  ⟨"新建", "新建设或者将原建筑物全部拆除而重新建设", "建设行为", none⟩
theorem rule_2825c2053589_64 (e : Evidence) :
    positive (review check_2825c2053589_64 e) ↔ confirmed check_2825c2053589_64 e :=
  positive_iff check_2825c2053589_64 e
example : tests check_2825c2053589_64 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第六十四条（节选）　本条例所称环境卫生设施，是指城市公共卫生设施和维护城市环境卫生作业的专业设施，包括厕所、废弃物收集容器、环境卫生专用标志、环境卫生专用车辆及其停车场、废弃物转运站（间）、废弃物处理厂（场）和环卫工作间等。
释义及其明列示例核对
-/
def check_eabe4aa2086b_64 : Rule :=
  ⟨"环境卫生设施", "城市公共卫生设施和维护城市环境卫生作业", "专业设施", some "厕所、废弃物收集容器、环境卫生专用标志、环境卫生专用车辆及其停车场、废弃物转运站（间）、废弃物处理厂（场）和环卫工作间等"⟩
theorem rule_eabe4aa2086b_64 (e : Evidence) :
    positive (review check_eabe4aa2086b_64 e) ↔ confirmed check_eabe4aa2086b_64 e :=
  positive_iff check_eabe4aa2086b_64 e
example : tests check_eabe4aa2086b_64 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第五十九条（节选）　（一）海岸线，是指平均大潮高潮时海陆分界的痕迹线。
分项释义同一对象核对
-/
def check_c4af96de9cfd_59 : Rule :=
  ⟨"海岸线", "平均大潮高潮时海陆分界", "痕迹线", none⟩
theorem rule_c4af96de9cfd_59 (e : Evidence) :
    positive (review check_c4af96de9cfd_59 e) ↔ confirmed check_c4af96de9cfd_59 e :=
  positive_iff check_c4af96de9cfd_59 e
example : tests check_c4af96de9cfd_59 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第五十五条（节选）　（一）燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化石油气和人工煤气等；
释义及其明列示例核对
-/
def check_802428894222_55 : Rule :=
  ⟨"燃气", "作为燃料使用并符合一定要求", "气体燃料", some "天然气（含煤层气）、液化石油气和人工煤气等"⟩
theorem rule_802428894222_55 (e : Evidence) :
    positive (review check_802428894222_55 e) ↔ confirmed check_802428894222_55 e :=
  positive_iff check_802428894222_55 e
example : tests check_802428894222_55 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第三条（节选）　胶州湾保护控制线，是指经市人民代表大会常务委员会批准的，东起团岛湾头，沿沧口湾、红岛、河套、海西湾，西至凤凰岛脚子石的连线。
术语与末尾属类同一对象核对
-/
def check_d42550b1628a_3 : Rule :=
  ⟨"胶州湾保护控制线", "经市人民代表大会常务委员会批准的，东起团岛湾头，沿沧口湾、红岛、河套、海西湾，西至凤凰岛脚子石", "连线", none⟩
theorem rule_d42550b1628a_3 (e : Evidence) :
    positive (review check_d42550b1628a_3 e) ↔ confirmed check_d42550b1628a_3 e :=
  positive_iff check_d42550b1628a_3 e
example : tests check_d42550b1628a_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
