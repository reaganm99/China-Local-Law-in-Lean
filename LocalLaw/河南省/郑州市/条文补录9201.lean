import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第二条（节选）　公路路政管理，是指为保护公路、公路用地及公路设施，为发展公路事业所进行的行政管理。
术语与末尾属类同一对象核对
-/
def check_af0f8ff53a8a_2 : Rule :=
  ⟨"公路路政管理", "为保护公路、公路用地及公路设施，为发展公路事业所进行", "行政管理", none⟩
theorem rule_af0f8ff53a8a_2 (e : Evidence) :
    positive (review check_af0f8ff53a8a_2 e) ↔ confirmed check_af0f8ff53a8a_2 e :=
  positive_iff check_af0f8ff53a8a_2 e
example : tests check_af0f8ff53a8a_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第二条（节选）　本条例所称农业投资，是指各级人民政府及其有关部门、金融机构、农业生产经营组织、其他组织和个人，用于农业基础设施建设、农业科学技术的开发与推广等方面的资金投入。
术语与末尾属类同一对象核对
-/
def check_d4abce5eb44e_2 : Rule :=
  ⟨"农业投资", "各级人民政府及其有关部门、金融机构、农业生产经营组织、其他组织和个人，用于农业基础设施建设、农业科学技术的开发与推广等方面", "资金投入", none⟩
theorem rule_d4abce5eb44e_2 (e : Evidence) :
    positive (review check_d4abce5eb44e_2 e) ↔ confirmed check_d4abce5eb44e_2 e :=
  positive_iff check_d4abce5eb44e_2 e
example : tests check_d4abce5eb44e_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第二十一条（节选）　房地产抵押，是指抵押人以其合法的房地产，以不转移占有的方式向抵押权人提供债务履行担保的行为。
术语与末尾属类同一对象核对
-/
def check_1f60d6f30c91_21 : Rule :=
  ⟨"房地产抵押", "抵押人以其合法的房地产，以不转移占有的方式向抵押权人提供债务履行担保", "行为", none⟩
theorem rule_1f60d6f30c91_21 (e : Evidence) :
    positive (review check_1f60d6f30c91_21 e) ↔ confirmed check_1f60d6f30c91_21 e :=
  positive_iff check_1f60d6f30c91_21 e
example : tests check_1f60d6f30c91_21 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第二条（节选）　本条例所称客运出租汽车是指为乘客提供客运服务，以里程、时间计费的经营客车。
术语与末尾属类同一对象核对
-/
def check_ab3eb89e0c19_2 : Rule :=
  ⟨"客运出租汽车", "为乘客提供客运服务，以里程、时间计费", "经营客车", none⟩
theorem rule_ab3eb89e0c19_2 (e : Evidence) :
    positive (review check_ab3eb89e0c19_2 e) ↔ confirmed check_ab3eb89e0c19_2 e :=
  positive_iff check_ab3eb89e0c19_2 e
example : tests check_ab3eb89e0c19_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第三条（节选）　本条例所称户外广告，是指利用户外场地、空间和市政公用设施、工地围墙（挡）等建（构）筑物以及交通工具外部等户外设施，以指示牌、标识牌、展示牌、灯箱、霓虹灯、电子显示屏、电子翻板、招贴栏、布幅等为载体，以实物造型、图像、文字及其他形式发布的广告。
术语与末尾属类同一对象核对
-/
def check_f317c6cba3f7_3 : Rule :=
  ⟨"户外广告", "利用户外场地、空间和市政公用设施、工地围墙（挡）等建（构）筑物以及交通工具外部等户外设施，以指示牌、标识牌、展示牌、灯箱、霓虹灯、电子显示屏、电子翻板、招贴栏、布幅等为载体，以实物造型、图像、文字及其他形式发布", "广告", none⟩
theorem rule_f317c6cba3f7_3 (e : Evidence) :
    positive (review check_f317c6cba3f7_3 e) ↔ confirmed check_f317c6cba3f7_3 e :=
  positive_iff check_f317c6cba3f7_3 e
example : tests check_f317c6cba3f7_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第五十一条（节选）　（四）燃气企业是指生产、储存、输配、供应燃气的企业；
分项释义同一对象核对
-/
def check_c436ee3d9097_51 : Rule :=
  ⟨"燃气企业", "生产、储存、输配、供应燃气", "企业", none⟩
theorem rule_c436ee3d9097_51 (e : Evidence) :
    positive (review check_c436ee3d9097_51 e) ↔ confirmed check_c436ee3d9097_51 e :=
  positive_iff check_c436ee3d9097_51 e
example : tests check_c436ee3d9097_51 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第二条（节选）　本条例所称科学技术投入，是指政府及其有关部门、金融机构、企业事业组织、社会团体和个人对科学研究和技术开发、科技成果的推广和应用、科技服务、科学技术普及以及其他科学技术发展的资金投入。
术语与末尾属类同一对象核对
-/
def check_f1bcee1d83e9_2 : Rule :=
  ⟨"科学技术投入", "政府及其有关部门、金融机构、企业事业组织、社会团体和个人对科学研究和技术开发、科技成果的推广和应用、科技服务、科学技术普及以及其他科学技术发展", "资金投入", none⟩
theorem rule_f1bcee1d83e9_2 (e : Evidence) :
    positive (review check_f1bcee1d83e9_2 e) ↔ confirmed check_f1bcee1d83e9_2 e :=
  positive_iff check_f1bcee1d83e9_2 e
example : tests check_f1bcee1d83e9_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
