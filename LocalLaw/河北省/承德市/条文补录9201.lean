import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第三十七条（节选）　本条例所称城市供热，是指利用热电联产、大型区域锅炉、工业余热、地热、分布式能源等方式所产生的热水、蒸汽，通过管网及其它设施向热用户有偿提供生产和生活用热的行为。
术语与末尾属类同一对象核对
-/
def check_8bd86154a2e1_37 : Rule :=
  ⟨"城市供热", "利用热电联产、大型区域锅炉、工业余热、地热、分布式能源等方式所产生的热水、蒸汽，通过管网及其它设施向热用户有偿提供生产和生活用热", "行为", none⟩
theorem rule_8bd86154a2e1_37 (e : Evidence) :
    positive (review check_8bd86154a2e1_37 e) ↔ confirmed check_8bd86154a2e1_37 e :=
  positive_iff check_8bd86154a2e1_37 e
example : tests check_8bd86154a2e1_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第三条（节选）　本条例所称居家养老服务，是指在政府主导下，以家庭为基础，以社区（村）为依托，以社会保障制度为支撑，由政府提供基本公共服务，企业事业单位、社会组织提供专业化服务，居（村）民委员会和志愿者提供公益互助服务，满足居住在家老年人社会化服务需求的养老服务模式。
术语与末尾属类同一对象核对
-/
def check_20d0fb88607a_3 : Rule :=
  ⟨"居家养老服务", "在政府主导下，以家庭为基础，以社区（村）为依托，以社会保障制度为支撑，由政府提供基本公共服务，企业事业单位、社会组织提供专业化服务，居（村）民委员会和志愿者提供公益互助服务，满足居住在家老年人社会化服务需求", "养老服务模式", none⟩
theorem rule_20d0fb88607a_3 (e : Evidence) :
    positive (review check_20d0fb88607a_3 e) ↔ confirmed check_20d0fb88607a_3 e :=
  positive_iff check_20d0fb88607a_3 e
example : tests check_20d0fb88607a_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第三条（节选）　本条例所称工业遗产，是指承德历史上具有时代特征和工业风貌特色，承载公众认同和地域归属感，反映承德工业体系和城市发展过程，具有历史、科技、文化、艺术、社会等价值，经过依法认定的工业遗存。
术语与末尾属类同一对象核对
-/
def check_0e2179c0ff4c_3 : Rule :=
  ⟨"工业遗产", "承德历史上具有时代特征和工业风貌特色，承载公众认同和地域归属感，反映承德工业体系和城市发展过程，具有历史、科技、文化、艺术、社会等价值，经过依法认定", "工业遗存", none⟩
theorem rule_0e2179c0ff4c_3 (e : Evidence) :
    positive (review check_0e2179c0ff4c_3 e) ↔ confirmed check_0e2179c0ff4c_3 e :=
  positive_iff check_0e2179c0ff4c_3 e
example : tests check_0e2179c0ff4c_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织等信用主体，在社会和经济活动中履行法定义务、约定义务和践行承诺的状态。
术语与末尾属类同一对象核对
-/
def check_c9bfc578c8ab_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织等信用主体，在社会和经济活动中履行法定义务、约定义务和践行承诺", "状态", none⟩
theorem rule_c9bfc578c8ab_3 (e : Evidence) :
    positive (review check_c9bfc578c8ab_3 e) ↔ confirmed check_c9bfc578c8ab_3 e :=
  positive_iff check_c9bfc578c8ab_3 e
example : tests check_c9bfc578c8ab_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文节选
第二条（节选）　本规定所称野外用火是指森林、草原防火期内，在森林防火区和草原火险区内单位或个人从事可能引发森林、草原火险火灾的行为。
术语与末尾属类同一对象核对
-/
def check_ca3c3155b874_2 : Rule :=
  ⟨"野外用火", "森林、草原防火期内，在森林防火区和草原火险区内单位或个人从事可能引发森林、草原火险火灾", "行为", none⟩
theorem rule_ca3c3155b874_2 (e : Evidence) :
    positive (review check_ca3c3155b874_2 e) ↔ confirmed check_ca3c3155b874_2 e :=
  positive_iff check_ca3c3155b874_2 e
example : tests check_ca3c3155b874_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
