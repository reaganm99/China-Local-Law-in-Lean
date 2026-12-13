import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第四条（节选）　道路停车泊位，是指在城市道路路内施划，供机动车临时停放的区域。
术语与末尾属类同一对象核对
-/
def check_b966712276a8_4 : Rule :=
  ⟨"道路停车泊位", "在城市道路路内施划，供机动车临时停放", "区域", none⟩
theorem rule_b966712276a8_4 (e : Evidence) :
    positive (review check_b966712276a8_4 e) ↔ confirmed check_b966712276a8_4 e :=
  positive_iff check_b966712276a8_4 e
example : tests check_b966712276a8_4 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第三条（节选）　本条例所称公共文明行为,是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
术语与末尾属类同一对象核对
-/
def check_c660a187536d_3 : Rule :=
  ⟨"公共文明行为,", "遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步", "行为", none⟩
theorem rule_c660a187536d_3 (e : Evidence) :
    positive (review check_c660a187536d_3 e) ↔ confirmed check_c660a187536d_3 e :=
  positive_iff check_c660a187536d_3 e
example : tests check_c660a187536d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第三条（节选）　本条例所称规范性文件，是指依照法定权限和程序制定，涉及公民、法人和其他组织权利、义务，具有普遍约束力，在一定时期内反复适用、公开发布的文件。
术语与末尾属类同一对象核对
-/
def check_70986d3f0121_3 : Rule :=
  ⟨"规范性文件", "依照法定权限和程序制定，涉及公民、法人和其他组织权利、义务，具有普遍约束力，在一定时期内反复适用、公开发布", "文件", none⟩
theorem rule_70986d3f0121_3 (e : Evidence) :
    positive (review check_70986d3f0121_3 e) ↔ confirmed check_70986d3f0121_3 e :=
  positive_iff check_70986d3f0121_3 e
example : tests check_70986d3f0121_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第七十三条（节选）　本条例所称违法建设工程，是指新建、扩建、改建的存在违反城乡规划事实的建（构）筑物的单体。
术语与末尾属类同一对象核对
-/
def check_c9f8eb2faa87_73 : Rule :=
  ⟨"违法建设工程", "新建、扩建、改建的存在违反城乡规划事实的建（构）筑物", "单体", none⟩
theorem rule_c9f8eb2faa87_73 (e : Evidence) :
    positive (review check_c9f8eb2faa87_73 e) ↔ confirmed check_c9f8eb2faa87_73 e :=
  positive_iff check_c9f8eb2faa87_73 e
example : tests check_c9f8eb2faa87_73 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第三条（节选）　本条例所称城市排水,是指向城市排水设施排放污水、雨水以及对排入城市排水设施的污水和雨水的排放、收集、输送、处理的行为。
术语与末尾属类同一对象核对
-/
def check_8af34adee6d2_3 : Rule :=
  ⟨"城市排水,", "向城市排水设施排放污水、雨水以及对排入城市排水设施的污水和雨水的排放、收集、输送、处理", "行为", none⟩
theorem rule_8af34adee6d2_3 (e : Evidence) :
    positive (review check_8af34adee6d2_3 e) ↔ confirmed check_8af34adee6d2_3 e :=
  positive_iff check_8af34adee6d2_3 e
example : tests check_8af34adee6d2_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第三条（节选）　本条例所称城市管理综合执法，是指城市管理综合行政执法部门在城市管理领域依法履行行政处罚、行政强制等行政执法职责的行为。
术语与末尾属类同一对象核对
-/
def check_9a37abb5fb9a_3 : Rule :=
  ⟨"城市管理综合执法", "城市管理综合行政执法部门在城市管理领域依法履行行政处罚、行政强制等行政执法职责", "行为", none⟩
theorem rule_9a37abb5fb9a_3 (e : Evidence) :
    positive (review check_9a37abb5fb9a_3 e) ↔ confirmed check_9a37abb5fb9a_3 e :=
  positive_iff check_9a37abb5fb9a_3 e
example : tests check_9a37abb5fb9a_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第八十四条（节选）　本条例所称城市建成区是指城市行政区内实际已成片开发建设、市政公用设施和公共设施基本具备的地区。
术语与末尾属类同一对象核对
-/
def check_685506ab50f3_84 : Rule :=
  ⟨"城市建成区", "城市行政区内实际已成片开发建设、市政公用设施和公共设施基本具备", "地区", none⟩
theorem rule_685506ab50f3_84 (e : Evidence) :
    positive (review check_685506ab50f3_84 e) ↔ confirmed check_685506ab50f3_84 e :=
  positive_iff check_685506ab50f3_84 e
example : tests check_685506ab50f3_84 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《石家庄市市花管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211
原文节选
第二条（节选）　本规定所称的市花是指经本市人民代表大会常务委员会审议确定，体现本市地域特色、景观风貌和品格精神的植物。
术语与末尾属类同一对象核对
-/
def check_c1e68a807069_2 : Rule :=
  ⟨"市花", "经本市人民代表大会常务委员会审议确定，体现本市地域特色、景观风貌和品格精神", "植物", none⟩
theorem rule_c1e68a807069_2 (e : Evidence) :
    positive (review check_c1e68a807069_2 e) ↔ confirmed check_c1e68a807069_2 e :=
  positive_iff check_c1e68a807069_2 e
example : tests check_c1e68a807069_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第三十四条（节选）　绿色施工，是指在保证质量、安全等基本要求的前提下，以人为本，通过科学管理和技术进步，最大限度节约资源，减少对生态环境影响的工程施工活动。
术语与末尾属类同一对象核对
-/
def check_28825b784aff_34 : Rule :=
  ⟨"绿色施工", "在保证质量、安全等基本要求的前提下，以人为本，通过科学管理和技术进步，最大限度节约资源，减少对生态环境影响", "工程施工活动", none⟩
theorem rule_28825b784aff_34 (e : Evidence) :
    positive (review check_28825b784aff_34 e) ↔ confirmed check_28825b784aff_34 e :=
  positive_iff check_28825b784aff_34 e
example : tests check_28825b784aff_34 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
