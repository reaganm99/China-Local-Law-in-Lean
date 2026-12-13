import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第九条（节选）　禁止刻划、涂污或者损坏东北抗联革命文物，禁止在东北抗联不可移动革命文物保护范围内进行有损革命文物纪念环境和氛围的活动。
禁令和禁令分句分别核对
-/
def check_99afa30fb275_9 : Rule :=
  ⟨⟨"", .ban, "刻划、涂污或者损坏东北抗联革命文物"⟩, ⟨"", .ban, "在东北抗联不可移动革命文物保护范围内进行有损革命文物纪念环境和氛围的活动"⟩⟩
theorem rule_99afa30fb275_9 (a b : Evidence) :
    verified check_99afa30fb275_9.first a (review check_99afa30fb275_9 a b).1 ∧
    verified check_99afa30fb275_9.second b (review check_99afa30fb275_9 a b).2 :=
  verified_pair check_99afa30fb275_9 a b
example : tests check_99afa30fb275_9 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第二十条（节选）　传播东北抗联文化应当尊重史实，禁止歪曲、丑化、亵渎、否定东北抗联精神、抗联英雄烈士事迹。
义务和禁令分句分别核对
-/
def check_99afa30fb275_20 : Rule :=
  ⟨⟨"传播东北抗联文化", .duty, "尊重史实"⟩, ⟨"", .ban, "歪曲、丑化、亵渎、否定东北抗联精神、抗联英雄烈士事迹"⟩⟩
theorem rule_99afa30fb275_20 (a b : Evidence) :
    verified check_99afa30fb275_20.first a (review check_99afa30fb275_20 a b).1 ∧
    verified check_99afa30fb275_20.second b (review check_99afa30fb275_20 a b).2 :=
  verified_pair check_99afa30fb275_20 a b
example : tests check_99afa30fb275_20 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第三十五条（节选）　市气象主管机构和区、县（市）人工影响天气主管机构工作人员应当依法履行职责，不得玩忽职守、滥用职权。
义务和禁令分句分别核对
-/
def check_b2d3751c88c0_35 : Rule :=
  ⟨⟨"市气象主管机构和区、县（市）人工影响天气主管机构工作人员", .duty, "依法履行职责"⟩, ⟨"", .ban, "玩忽职守、滥用职权"⟩⟩
theorem rule_b2d3751c88c0_35 (a b : Evidence) :
    verified check_b2d3751c88c0_35.first a (review check_b2d3751c88c0_35 a b).1 ∧
    verified check_b2d3751c88c0_35.second b (review check_b2d3751c88c0_35 a b).2 :=
  verified_pair check_b2d3751c88c0_35 a b
example : tests check_b2d3751c88c0_35 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第二十四条（节选）　单位不得将饲养的犬只转让给居民，居民不得将饲养的犬只挂靠在单位名下。
禁令和禁令分句分别核对
-/
def check_fe3a14d16910_24 : Rule :=
  ⟨⟨"单位", .ban, "将饲养的犬只转让给居民"⟩, ⟨"居民", .ban, "将饲养的犬只挂靠在单位名下"⟩⟩
theorem rule_fe3a14d16910_24 (a b : Evidence) :
    verified check_fe3a14d16910_24.first a (review check_fe3a14d16910_24 a b).1 ∧
    verified check_fe3a14d16910_24.second b (review check_fe3a14d16910_24 a b).2 :=
  verified_pair check_fe3a14d16910_24 a b
example : tests check_fe3a14d16910_24 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第三十四条（节选）　禁止携犬进入的区域，应当设置明显的禁入标志。
禁令和义务分句分别核对
-/
def check_fe3a14d16910_34 : Rule :=
  ⟨⟨"", .ban, "携犬进入的区域"⟩, ⟨"", .duty, "设置明显的禁入标志"⟩⟩
theorem rule_fe3a14d16910_34 (a b : Evidence) :
    verified check_fe3a14d16910_34.first a (review check_fe3a14d16910_34 a b).1 ∧
    verified check_fe3a14d16910_34.second b (review check_fe3a14d16910_34 a b).2 :=
  verified_pair check_fe3a14d16910_34 a b
example : tests check_fe3a14d16910_34 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第五十条（节选）　犬只死亡的，养犬人应当将犬只尸体及时送畜牧兽医部门指定的机构进行无害化处理，有关机构应当出具证明。
义务和义务分句分别核对
-/
def check_fe3a14d16910_50 : Rule :=
  ⟨⟨"犬只死亡的，养犬人", .duty, "将犬只尸体及时送畜牧兽医部门指定的机构进行无害化处理"⟩, ⟨"有关机构", .duty, "出具证明"⟩⟩
theorem rule_fe3a14d16910_50 (a b : Evidence) :
    verified check_fe3a14d16910_50.first a (review check_fe3a14d16910_50 a b).1 ∧
    verified check_fe3a14d16910_50.second b (review check_fe3a14d16910_50 a b).2 :=
  verified_pair check_fe3a14d16910_50 a b
example : tests check_fe3a14d16910_50 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第三十九条（节选）　在历史文化街区建设控制地带内，新建、改建、扩建建筑物、构筑物应当在高度、体量和色彩方面与历史风貌相协调，应当符合保护规划确定的建设控制要求。
义务和义务分句分别核对
-/
def check_826390397154_39 : Rule :=
  ⟨⟨"在历史文化街区建设控制地带内，新建、改建、扩建建筑物、构筑物", .duty, "在高度、体量和色彩方面与历史风貌相协调"⟩, ⟨"", .duty, "符合保护规划确定的建设控制要求"⟩⟩
theorem rule_826390397154_39 (a b : Evidence) :
    verified check_826390397154_39.first a (review check_826390397154_39 a b).1 ∧
    verified check_826390397154_39.second b (review check_826390397154_39 a b).2 :=
  verified_pair check_826390397154_39 a b
example : tests check_826390397154_39 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第五十一条（节选）　转让、出租历史建筑的，双方当事人应当在合同中约定保护及修缮义务，出让人、出租人应当将保护修缮要求告知受让人、承租人。
义务和义务分句分别核对
-/
def check_826390397154_51 : Rule :=
  ⟨⟨"转让、出租历史建筑的，双方当事人", .duty, "在合同中约定保护及修缮义务"⟩, ⟨"出让人、出租人", .duty, "将保护修缮要求告知受让人、承租人"⟩⟩
theorem rule_826390397154_51 (a b : Evidence) :
    verified check_826390397154_51.first a (review check_826390397154_51 a b).1 ∧
    verified check_826390397154_51.second b (review check_826390397154_51 a b).2 :=
  verified_pair check_826390397154_51 a b
example : tests check_826390397154_51 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第七十七条（节选）　市容环卫部门、城管执法部门、镇（乡）人民政府和其他主管部门、管理机构及其工作人员，应当依法履行职责，不得玩忽职守、滥用职权、徇私舞弊。
义务和禁令分句分别核对
-/
def check_3dc8d3147aba_77 : Rule :=
  ⟨⟨"市容环卫部门、城管执法部门、镇（乡）人民政府和其他主管部门、管理机构及其工作人员，", .duty, "依法履行职责"⟩, ⟨"", .ban, "玩忽职守、滥用职权、徇私舞弊"⟩⟩
theorem rule_3dc8d3147aba_77 (a b : Evidence) :
    verified check_3dc8d3147aba_77.first a (review check_3dc8d3147aba_77 a b).1 ∧
    verified check_3dc8d3147aba_77.second b (review check_3dc8d3147aba_77 a b).2 :=
  verified_pair check_3dc8d3147aba_77 a b
example : tests check_3dc8d3147aba_77 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第五十四条（节选）　有关机构在依法处置房屋、在建工程、土地权益前应当向城乡规划主管部门了解相关规划情况或者规划意见，城乡规划主管部门应当予以配合。
义务和义务分句分别核对
-/
def check_74a9f6ad62ef_54 : Rule :=
  ⟨⟨"有关机构在依法处置房屋、在建工程、土地权益前", .duty, "向城乡规划主管部门了解相关规划情况或者规划意见"⟩, ⟨"城乡规划主管部门", .duty, "予以配合"⟩⟩
theorem rule_74a9f6ad62ef_54 (a b : Evidence) :
    verified check_74a9f6ad62ef_54.first a (review check_74a9f6ad62ef_54 a b).1 ∧
    verified check_74a9f6ad62ef_54.second b (review check_74a9f6ad62ef_54 a b).2 :=
  verified_pair check_74a9f6ad62ef_54 a b
example : tests check_74a9f6ad62ef_54 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第二十条（节选）　具有建设工程勘察资质、设计资质或者施工总承包资质的企业，可以承揽与其资质类别和等级相应的建设工程总承包业务；建设工程勘察、设计、施工企业也可以组成联合体对工程项目进行工程总承包。
选项和选项分句分别核对
-/
def check_8b7cb6ae18ec_20 : Rule :=
  ⟨⟨"具有建设工程勘察资质、设计资质或者施工总承包资质的企业，", .option, "承揽与其资质类别和等级相应的建设工程总承包业务"⟩, ⟨"建设工程勘察、设计、施工企业也", .option, "组成联合体对工程项目进行工程总承包"⟩⟩
theorem rule_8b7cb6ae18ec_20 (a b : Evidence) :
    verified check_8b7cb6ae18ec_20.first a (review check_8b7cb6ae18ec_20 a b).1 ∧
    verified check_8b7cb6ae18ec_20.second b (review check_8b7cb6ae18ec_20 a b).2 :=
  verified_pair check_8b7cb6ae18ec_20 a b
example : tests check_8b7cb6ae18ec_20 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第三十七条（节选）　受托银行应当通过房地产经纪网上管理和服务平台互认已监管的存量房买卖资金，不得要求房屋交易当事人将已存入其他商业银行的存量房买卖资金，存入本行进行资金监管。
义务和禁令分句分别核对
-/
def check_149080b38a14_37 : Rule :=
  ⟨⟨"受托银行", .duty, "通过房地产经纪网上管理和服务平台互认已监管的存量房买卖资金"⟩, ⟨"", .ban, "要求房屋交易当事人将已存入其他商业银行的存量房买卖资金，存入本行进行资金监管"⟩⟩
theorem rule_149080b38a14_37 (a b : Evidence) :
    verified check_149080b38a14_37.first a (review check_149080b38a14_37 a b).1 ∧
    verified check_149080b38a14_37.second b (review check_149080b38a14_37 a b).2 :=
  verified_pair check_149080b38a14_37 a b
example : tests check_149080b38a14_37 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第四条（节选）　技术交易当事人在技术交易活动中应当遵守法律、法规，尊重社会公德，不得侵犯他人的知识产权，扰乱社会经济秩序，损害社会公共利益。
义务和禁令分句分别核对
-/
def check_4bb0702fabce_4 : Rule :=
  ⟨⟨"技术交易当事人在技术交易活动中", .duty, "遵守法律、法规，尊重社会公德"⟩, ⟨"", .ban, "侵犯他人的知识产权，扰乱社会经济秩序，损害社会公共利益"⟩⟩
theorem rule_4bb0702fabce_4 (a b : Evidence) :
    verified check_4bb0702fabce_4.first a (review check_4bb0702fabce_4 a b).1 ∧
    verified check_4bb0702fabce_4.second b (review check_4bb0702fabce_4 a b).2 :=
  verified_pair check_4bb0702fabce_4 a b
example : tests check_4bb0702fabce_4 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第十三条（节选）　办理丧事提倡节俭、文明，不得妨碍公共秩序，危害公共安全，污染环境卫生，不得侵害他人的合法权益。
禁令和禁令分句分别核对
-/
def check_1b7ca53c8619_13 : Rule :=
  ⟨⟨"办理丧事提倡节俭、文明，", .ban, "妨碍公共秩序，危害公共安全，污染环境卫生"⟩, ⟨"", .ban, "侵害他人的合法权益"⟩⟩
theorem rule_1b7ca53c8619_13 (a b : Evidence) :
    verified check_1b7ca53c8619_13.first a (review check_1b7ca53c8619_13 a b).1 ∧
    verified check_1b7ca53c8619_13.second b (review check_1b7ca53c8619_13 a b).2 :=
  verified_pair check_1b7ca53c8619_13 a b
example : tests check_1b7ca53c8619_13 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第十九条（节选）　死者家属或者单位合法权益受到侵害时，可以向市或者县（市）殡葬管理机构投诉，接受投诉的机构应当及时受理，认真查处。
选项和义务分句分别核对
-/
def check_1b7ca53c8619_19 : Rule :=
  ⟨⟨"死者家属或者单位合法权益受到侵害时，", .option, "向市或者县（市）殡葬管理机构投诉"⟩, ⟨"接受投诉的机构", .duty, "及时受理，认真查处"⟩⟩
theorem rule_1b7ca53c8619_19 (a b : Evidence) :
    verified check_1b7ca53c8619_19.first a (review check_1b7ca53c8619_19 a b).1 ∧
    verified check_1b7ca53c8619_19.second b (review check_1b7ca53c8619_19 a b).2 :=
  verified_pair check_1b7ca53c8619_19 a b
example : tests check_1b7ca53c8619_19 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第二十八条（节选）　禁止制作、销售冥币和纸人、纸马（牛）等扎糊的封建迷信丧葬用品，禁止销售棺木等土葬用品。
禁令和禁令分句分别核对
-/
def check_1b7ca53c8619_28 : Rule :=
  ⟨⟨"", .ban, "制作、销售冥币和纸人、纸马（牛）等扎糊的封建迷信丧葬用品"⟩, ⟨"", .ban, "销售棺木等土葬用品"⟩⟩
theorem rule_1b7ca53c8619_28 (a b : Evidence) :
    verified check_1b7ca53c8619_28.first a (review check_1b7ca53c8619_28 a b).1 ∧
    verified check_1b7ca53c8619_28.second b (review check_1b7ca53c8619_28 a b).2 :=
  verified_pair check_1b7ca53c8619_28 a b
example : tests check_1b7ca53c8619_28 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
