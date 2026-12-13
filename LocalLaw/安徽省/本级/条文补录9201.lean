import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第五十条（节选）　（一）政府指导价，是指价格主管部门或者其他有关部门，按照定价权限和范围，规定基准价、浮动幅度（含最高限价、最低限价，以及差价率、利润率），依法指导经营者制定的价格。
分项释义同一对象核对
-/
def check_a3d6ad48f021_50 : Rule :=
  ⟨"政府指导价", "价格主管部门或者其他有关部门，按照定价权限和范围，规定基准价、浮动幅度（含最高限价、最低限价，以及差价率、利润率），依法指导经营者制定", "价格", none⟩
theorem rule_a3d6ad48f021_50 (e : Evidence) :
    positive (review check_a3d6ad48f021_50 e) ↔ confirmed check_a3d6ad48f021_50 e :=
  positive_iff check_a3d6ad48f021_50 e
example : tests check_a3d6ad48f021_50 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第四十五条（节选）　本条例所称行政事业性收费，是指国家机关、事业单位、代行政府职能的社会团体及其他组织根据法律法规等有关规定，依照国务院规定程序批准，在实施社会公共管理，以及在向公民、法人和其他组织提供特定公共服务过程中，向特定对象收取的费用。
术语与末尾属类同一对象核对
-/
def check_5ab207dc2548_45 : Rule :=
  ⟨"行政事业性收费", "国家机关、事业单位、代行政府职能的社会团体及其他组织根据法律法规等有关规定，依照国务院规定程序批准，在实施社会公共管理，以及在向公民、法人和其他组织提供特定公共服务过程中，向特定对象收取", "费用", none⟩
theorem rule_5ab207dc2548_45 (e : Evidence) :
    positive (review check_5ab207dc2548_45 e) ↔ confirmed check_5ab207dc2548_45 e :=
  positive_iff check_5ab207dc2548_45 e
example : tests check_5ab207dc2548_45 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第三条（节选）　本条例所称散装水泥，是指不用包装，直接通过专用装备出厂、运输、储存和使用的水泥。
术语与末尾属类同一对象核对
-/
def check_ac211aa3058c_3 : Rule :=
  ⟨"散装水泥", "不用包装，直接通过专用装备出厂、运输、储存和使用", "水泥", none⟩
theorem rule_ac211aa3058c_3 (e : Evidence) :
    positive (review check_ac211aa3058c_3 e) ↔ confirmed check_ac211aa3058c_3 e :=
  positive_iff check_ac211aa3058c_3 e
example : tests check_ac211aa3058c_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第三条（节选）　本条例所称国家工作人员是指在我省的各级国家机关、国营企业、国家事业单位中工作的人员，以及其他各种依法从事公务的人员。
术语与末尾属类同一对象核对
-/
def check_16e73e429b23_3 : Rule :=
  ⟨"国家工作人员", "在我省的各级国家机关、国营企业、国家事业单位中工作的人员，以及其他各种依法从事公务", "人员", none⟩
theorem rule_16e73e429b23_3 (e : Evidence) :
    positive (review check_16e73e429b23_3 e) ↔ confirmed check_16e73e429b23_3 e :=
  positive_iff check_16e73e429b23_3 e
example : tests check_16e73e429b23_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第七十条（节选）　（四）养老机构，是指依法登记、备案的为老年人提供集中居住和照料服务的机构。
分项释义同一对象核对
-/
def check_11ce53b2c413_70 : Rule :=
  ⟨"养老机构", "依法登记、备案的为老年人提供集中居住和照料服务", "机构", none⟩
theorem rule_11ce53b2c413_70 (e : Evidence) :
    positive (review check_11ce53b2c413_70 e) ↔ confirmed check_11ce53b2c413_70 e :=
  positive_iff check_11ce53b2c413_70 e
example : tests check_11ce53b2c413_70 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第四十五条（节选）　（三）村道，是指纳入农村公路规划，连接乡镇与建制村或者建制村与建制村的公路；
分项释义同一对象核对
-/
def check_77511b143c63_45 : Rule :=
  ⟨"村道", "纳入农村公路规划，连接乡镇与建制村或者建制村与建制村", "公路", none⟩
theorem rule_77511b143c63_45 (e : Evidence) :
    positive (review check_77511b143c63_45 e) ↔ confirmed check_77511b143c63_45 e :=
  positive_iff check_77511b143c63_45 e
example : tests check_77511b143c63_45 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第二条（节选）　本条例所称劳动保护，是指为保障劳动者在劳动生产过程中的安全与健康所采取的各种措施。
术语与末尾属类同一对象核对
-/
def check_4c8391f57392_2 : Rule :=
  ⟨"劳动保护", "为保障劳动者在劳动生产过程中的安全与健康所采取", "各种措施", none⟩
theorem rule_4c8391f57392_2 (e : Evidence) :
    positive (review check_4c8391f57392_2 e) ↔ confirmed check_4c8391f57392_2 e :=
  positive_iff check_4c8391f57392_2 e
example : tests check_4c8391f57392_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第二条（节选）　本条例所称地方志书，是指全面系统地记述本行政区域自然、政治、经济、文化和社会的历史与现状的资料性文献。
术语与末尾属类同一对象核对
-/
def check_bb83bd2a6dde_2 : Rule :=
  ⟨"地方志书", "全面系统地记述本行政区域自然、政治、经济、文化和社会的历史与现状", "资料性文献", none⟩
theorem rule_bb83bd2a6dde_2 (e : Evidence) :
    positive (review check_bb83bd2a6dde_2 e) ↔ confirmed check_bb83bd2a6dde_2 e :=
  positive_iff check_bb83bd2a6dde_2 e
example : tests check_bb83bd2a6dde_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第三条（节选）　多元化解纠纷，是指通过和解、调解、行政裁决、行政复议、仲裁、诉讼等多种途径，形成合理衔接、相互协调的化解纠纷体系，为当事人提供多样、便捷、高效的化解纠纷服务。
术语与末尾属类同一对象核对
-/
def check_45e59abc919f_3 : Rule :=
  ⟨"多元化解纠纷", "通过和解、调解、行政裁决、行政复议、仲裁、诉讼等多种途径，形成合理衔接、相互协调的化解纠纷体系，为当事人提供多样、便捷、高效", "化解纠纷服务", none⟩
theorem rule_45e59abc919f_3 (e : Evidence) :
    positive (review check_45e59abc919f_3 e) ↔ confirmed check_45e59abc919f_3 e :=
  positive_iff check_45e59abc919f_3 e
example : tests check_45e59abc919f_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第三十五条（节选）　本办法所称烟草专卖品货值金额是指按照同一品名的正品烟草专卖品当地同期市场销售价格计算的价值。
术语与末尾属类同一对象核对
-/
def check_88171c16cdfe_35 : Rule :=
  ⟨"烟草专卖品货值金额", "按照同一品名的正品烟草专卖品当地同期市场销售价格计算", "价值", none⟩
theorem rule_88171c16cdfe_35 (e : Evidence) :
    positive (review check_88171c16cdfe_35 e) ↔ confirmed check_88171c16cdfe_35 e :=
  positive_iff check_88171c16cdfe_35 e
example : tests check_88171c16cdfe_35 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第六十一条（节选）　（一）电力需求响应，指用户根据价格信号或者激励机制，主动改变其固有的习惯用电模式，减少或者增加用电，从而促进电力供需平衡、保障电网稳定运行的行为。
分项释义同一对象核对
-/
def check_b06286f3bb1d_61 : Rule :=
  ⟨"电力需求响应", "用户根据价格信号或者激励机制，主动改变其固有的习惯用电模式，减少或者增加用电，从而促进电力供需平衡、保障电网稳定运行", "行为", none⟩
theorem rule_b06286f3bb1d_61 (e : Evidence) :
    positive (review check_b06286f3bb1d_61 e) ↔ confirmed check_b06286f3bb1d_61 e :=
  positive_iff check_b06286f3bb1d_61 e
example : tests check_b06286f3bb1d_61 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第六十二条（节选）　发电企业，指从事电力生产的企业。
术语与末尾属类同一对象核对
-/
def check_b06286f3bb1d_62 : Rule :=
  ⟨"发电企业", "从事电力生产", "企业", none⟩
theorem rule_b06286f3bb1d_62 (e : Evidence) :
    positive (review check_b06286f3bb1d_62 e) ↔ confirmed check_b06286f3bb1d_62 e :=
  positive_iff check_b06286f3bb1d_62 e
example : tests check_b06286f3bb1d_62 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第三十五条（节选）　（一）工程量清单，是指载明建设工程分部分项工程项目、措施项目、其他项目的名称和相应数量，以及规费、税金项目等内容的明细清单。
分项释义同一对象核对
-/
def check_49976b2cb930_35 : Rule :=
  ⟨"工程量清单", "载明建设工程分部分项工程项目、措施项目、其他项目的名称和相应数量，以及规费、税金项目等内容", "明细清单", none⟩
theorem rule_49976b2cb930_35 (e : Evidence) :
    positive (review check_49976b2cb930_35 e) ↔ confirmed check_49976b2cb930_35 e :=
  positive_iff check_49976b2cb930_35 e
example : tests check_49976b2cb930_35 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第二条（节选）　本规定所称新就业形态劳动者，是指线上接受互联网平台发布的配送、出行、运输、家政服务等工作任务，按照平台要求提供平台网约服务，并获取劳动报酬的劳动者。
术语与末尾属类同一对象核对
-/
def check_e09639a590d7_2 : Rule :=
  ⟨"新就业形态劳动者", "线上接受互联网平台发布的配送、出行、运输、家政服务等工作任务，按照平台要求提供平台网约服务，并获取劳动报酬", "劳动者", none⟩
theorem rule_e09639a590d7_2 (e : Evidence) :
    positive (review check_e09639a590d7_2 e) ↔ confirmed check_e09639a590d7_2 e :=
  positive_iff check_e09639a590d7_2 e
example : tests check_e09639a590d7_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第三条（节选）　本条例所称新能源汽车，是指采用新型动力系统，完全或者主要依靠新型能源驱动的汽车，包括插电式混合动力（含增程式）汽车、纯电动汽车和燃料电池汽车等。
释义及其明列示例核对
-/
def check_935fed87757d_3 : Rule :=
  ⟨"新能源汽车", "采用新型动力系统，完全或者主要依靠新型能源驱动", "汽车", some "插电式混合动力（含增程式）汽车、纯电动汽车和燃料电池汽车等"⟩
theorem rule_935fed87757d_3 (e : Evidence) :
    positive (review check_935fed87757d_3 e) ↔ confirmed check_935fed87757d_3 e :=
  positive_iff check_935fed87757d_3 e
example : tests check_935fed87757d_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第四十七条（节选）　本条例所称乡镇自用船舶，是指用于农业生产、日常生活的非营业性船舶。
术语与末尾属类同一对象核对
-/
def check_43af8a84b3e8_47 : Rule :=
  ⟨"乡镇自用船舶", "用于农业生产、日常生活", "非营业性船舶", none⟩
theorem rule_43af8a84b3e8_47 (e : Evidence) :
    positive (review check_43af8a84b3e8_47 e) ↔ confirmed check_43af8a84b3e8_47 e :=
  positive_iff check_43af8a84b3e8_47 e
example : tests check_43af8a84b3e8_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第九十五条（节选）　（一）食品小作坊，是指有固定生产加工场所，从业人员较少、生产加工规模小、生产条件和工艺技术简单，生产加工传统、特色食品的生产经营者。
分项释义同一对象核对
-/
def check_fc44524b33ec_95 : Rule :=
  ⟨"食品小作坊", "有固定生产加工场所，从业人员较少、生产加工规模小、生产条件和工艺技术简单，生产加工传统、特色食品", "生产经营者", none⟩
theorem rule_fc44524b33ec_95 (e : Evidence) :
    positive (review check_fc44524b33ec_95 e) ↔ confirmed check_fc44524b33ec_95 e :=
  positive_iff check_fc44524b33ec_95 e
example : tests check_fc44524b33ec_95 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
