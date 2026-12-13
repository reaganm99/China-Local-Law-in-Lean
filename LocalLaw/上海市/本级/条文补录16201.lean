import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第二十四条（节选）　工商行政管理部门根据国家有关规定和本市产品质量监督工作的需要，对流通领域可能危及人体健康和人身、财产安全的产品，以及消费者、有关组织反映有质量问题的产品实施质量监测。
分句明示机构与承办事项
-/
def check_2515c7d45b79_24 : Rule :=
  ⟨"工商行政管理部门", "根据国家有关规定和本市产品质量监督工作的需要，对流通领域可能危及人体健康和人身、财产安全的产品，以及消费者、有关组织反映有质量问题的产品实施质量监测", .responsible⟩
theorem rule_2515c7d45b79_24 (e : Evidence) :
    review check_2515c7d45b79_24 e = finding check_2515c7d45b79_24.role true ↔ e.sameCase = true ∧
    e.identity check_2515c7d45b79_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2515c7d45b79_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2515c7d45b79_24.office check_2515c7d45b79_24.remit = .yes :=
  seen_iff check_2515c7d45b79_24 e
example : tests check_2515c7d45b79_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第三条（节选）　市人民代表大会常务委员会（以下简称市人大常委会）人事任免工作委员会在市人大常委会领导下负责有关任免事项的审查工作。
分句明示机构与承办事项
-/
def check_01c31fa0278a_3 : Rule :=
  ⟨"市人民代表大会常务委员会（以下简称市人大常委会）人事任免工作委员会在市人大常委会", "领导下负责有关任免事项的审查工作", .responsible⟩
theorem rule_01c31fa0278a_3 (e : Evidence) :
    review check_01c31fa0278a_3 e = finding check_01c31fa0278a_3.role true ↔ e.sameCase = true ∧
    e.identity check_01c31fa0278a_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01c31fa0278a_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01c31fa0278a_3.office check_01c31fa0278a_3.remit = .yes :=
  seen_iff check_01c31fa0278a_3 e
example : tests check_01c31fa0278a_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第五条（节选）　市人民政府统一领导本市公共卫生应急管理工作。
分句明示机构与承办事项
-/
def check_ebc060a6c84f_5 : Rule :=
  ⟨"市人民政府", "统一领导本市公共卫生应急管理工作", .responsible⟩
theorem rule_ebc060a6c84f_5 (e : Evidence) :
    review check_ebc060a6c84f_5 e = finding check_ebc060a6c84f_5.role true ↔ e.sameCase = true ∧
    e.identity check_ebc060a6c84f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebc060a6c84f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebc060a6c84f_5.office check_ebc060a6c84f_5.remit = .yes :=
  seen_iff check_ebc060a6c84f_5 e
example : tests check_ebc060a6c84f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第八条（节选）　居民委员会、村民委员会、业主委员会和物业服务企业协助相关管理部门开展依法养犬、文明养犬的宣传，引导、督促养犬人遵守养犬的行为规范。
分句明示机构与承办事项
-/
def check_bd4abe27c286_8 : Rule :=
  ⟨"居民委员会、村民委员会、业主委员会和物业服务企业协助相关管理部门", "开展依法养犬、文明养犬的宣传，引导、督促养犬人遵守养犬的行为规范", .responsible⟩
theorem rule_bd4abe27c286_8 (e : Evidence) :
    review check_bd4abe27c286_8 e = finding check_bd4abe27c286_8.role true ↔ e.sameCase = true ∧
    e.identity check_bd4abe27c286_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd4abe27c286_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd4abe27c286_8.office check_bd4abe27c286_8.remit = .yes :=
  seen_iff check_bd4abe27c286_8 e
example : tests check_bd4abe27c286_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第四条（节选）　上海市地名委员会和区、县地名委员会在同级人民政府领导下，审议决定地名工作的重大事项，协调本行政区域内的地名管理工作。
分句明示机构与承办事项
-/
def check_ca0bdcdcb82c_4 : Rule :=
  ⟨"上海市地名委员会和区、县地名委员会在同级人民政府", "领导下，审议决定地名工作的重大事项，协调本行政区域内的地名管理工作", .responsible⟩
theorem rule_ca0bdcdcb82c_4 (e : Evidence) :
    review check_ca0bdcdcb82c_4 e = finding check_ca0bdcdcb82c_4.role true ↔ e.sameCase = true ∧
    e.identity check_ca0bdcdcb82c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ca0bdcdcb82c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ca0bdcdcb82c_4.office check_ca0bdcdcb82c_4.remit = .yes :=
  seen_iff check_ca0bdcdcb82c_4 e
example : tests check_ca0bdcdcb82c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第五条（节选）　发展改革、经济信息化、商务、公安、市场监管、财政、国资、宣传、文化旅游、交通、农业农村、科技、教育、民政、住房城乡建设管理、网信、通信管理等部门按照各自职责，做好地方金融监督管理的相关工作。
分句明示机构与承办事项
-/
def check_973b23b2ff80_5 : Rule :=
  ⟨"发展改革、经济信息化、商务、公安、市场监管、财政、国资、宣传、文化旅游、交通、农业农村、科技、教育、民政、住房城乡建设管理、网信、通信管理等部门", "按照各自职责，做好地方金融监督管理的相关工作", .responsible⟩
theorem rule_973b23b2ff80_5 (e : Evidence) :
    review check_973b23b2ff80_5 e = finding check_973b23b2ff80_5.role true ↔ e.sameCase = true ∧
    e.identity check_973b23b2ff80_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_973b23b2ff80_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_973b23b2ff80_5.office check_973b23b2ff80_5.remit = .yes :=
  seen_iff check_973b23b2ff80_5 e
example : tests check_973b23b2ff80_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第六条（节选）　市教育部门主管本市行政区域内的学前教育与托育服务工作，牵头推进学前教育与托育公共服务体系建设，制定发展规划和相关标准、规范，负责监督管理和指导服务工作。
分句明示机构与承办事项
-/
def check_c1af9d7fab8a_6 : Rule :=
  ⟨"市教育部门", "主管本市行政区域内的学前教育与托育服务工作，牵头推进学前教育与托育公共服务体系建设，制定发展规划和相关标准、规范，负责监督管理和指导服务工作", .responsible⟩
theorem rule_c1af9d7fab8a_6 (e : Evidence) :
    review check_c1af9d7fab8a_6 e = finding check_c1af9d7fab8a_6.role true ↔ e.sameCase = true ∧
    e.identity check_c1af9d7fab8a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c1af9d7fab8a_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c1af9d7fab8a_6.office check_c1af9d7fab8a_6.remit = .yes :=
  seen_iff check_c1af9d7fab8a_6 e
example : tests check_c1af9d7fab8a_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第五条（节选）　村民委员会协助乡、镇人民政府开展工作。
分句明示机构与承办事项
-/
def check_0fb7a48fcc14_5 : Rule :=
  ⟨"村民委员会", "协助乡、镇人民政府开展工作", .responsible⟩
theorem rule_0fb7a48fcc14_5 (e : Evidence) :
    review check_0fb7a48fcc14_5 e = finding check_0fb7a48fcc14_5.role true ↔ e.sameCase = true ∧
    e.identity check_0fb7a48fcc14_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0fb7a48fcc14_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0fb7a48fcc14_5.office check_0fb7a48fcc14_5.remit = .yes :=
  seen_iff check_0fb7a48fcc14_5 e
example : tests check_0fb7a48fcc14_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第四十四条（节选）　市经济信息化部门会同相关部门开展市生物医药特殊物品进出境联合监管机制试点，促进生物医药企业进出境特殊物品通关便利化。
分句明示机构与承办事项
-/
def check_3fad0a1087d9_44 : Rule :=
  ⟨"市经济信息化部门", "会同相关部门开展市生物医药特殊物品进出境联合监管机制试点，促进生物医药企业进出境特殊物品通关便利化", .responsible⟩
theorem rule_3fad0a1087d9_44 (e : Evidence) :
    review check_3fad0a1087d9_44 e = finding check_3fad0a1087d9_44.role true ↔ e.sameCase = true ∧
    e.identity check_3fad0a1087d9_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3fad0a1087d9_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3fad0a1087d9_44.office check_3fad0a1087d9_44.remit = .yes :=
  seen_iff check_3fad0a1087d9_44 e
example : tests check_3fad0a1087d9_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第四条（节选）　市交通港口行政管理部门负责机场地区的有关行政管理工作，并组织实施本条例。
分句明示机构与承办事项
-/
def check_a263785f8cf4_4 : Rule :=
  ⟨"市交通港口行政管理部门", "负责机场地区的有关行政管理工作，并组织实施本条例", .responsible⟩
theorem rule_a263785f8cf4_4 (e : Evidence) :
    review check_a263785f8cf4_4 e = finding check_a263785f8cf4_4.role true ↔ e.sameCase = true ∧
    e.identity check_a263785f8cf4_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a263785f8cf4_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a263785f8cf4_4.office check_a263785f8cf4_4.remit = .yes :=
  seen_iff check_a263785f8cf4_4 e
example : tests check_a263785f8cf4_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第三条（节选）　本市有关行政管理部门以及海上安全监督、船舶检验、海关等行政管理部门按照各自的职责，协同实施本条例。
分句明示机构与承办事项
-/
def check_8e8be50d9280_3 : Rule :=
  ⟨"本市有关行政管理部门以及海上安全监督、船舶检验、海关等行政管理部门", "按照各自的职责，协同实施本条例", .responsible⟩
theorem rule_8e8be50d9280_3 (e : Evidence) :
    review check_8e8be50d9280_3 e = finding check_8e8be50d9280_3.role true ↔ e.sameCase = true ∧
    e.identity check_8e8be50d9280_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8e8be50d9280_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8e8be50d9280_3.office check_8e8be50d9280_3.remit = .yes :=
  seen_iff check_8e8be50d9280_3 e
example : tests check_8e8be50d9280_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第二十五条（节选）　建设、设计、施工、工程监理等单位依法对建设工程的消防设计、施工质量负责。
分句明示机构与承办事项
-/
def check_7fa2c991aff9_25 : Rule :=
  ⟨"建设、设计、施工、工程监理等单位", "依法对建设工程的消防设计、施工质量负责", .responsible⟩
theorem rule_7fa2c991aff9_25 (e : Evidence) :
    review check_7fa2c991aff9_25 e = finding check_7fa2c991aff9_25.role true ↔ e.sameCase = true ∧
    e.identity check_7fa2c991aff9_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fa2c991aff9_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fa2c991aff9_25.office check_7fa2c991aff9_25.remit = .yes :=
  seen_iff check_7fa2c991aff9_25 e
example : tests check_7fa2c991aff9_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第五条（节选）　市和区人民政府领导管辖范围内的献血工作，负责制定和下达年度献血计划，保证献血工作经费，统一规划并负责组织、协调有关部门共同做好献血工作。
分句明示机构与承办事项
-/
def check_467b73f31d73_5 : Rule :=
  ⟨"市和区人民政府", "领导管辖范围内的献血工作，负责制定和下达年度献血计划，保证献血工作经费，统一规划并负责组织、协调有关部门共同做好献血工作", .responsible⟩
theorem rule_467b73f31d73_5 (e : Evidence) :
    review check_467b73f31d73_5 e = finding check_467b73f31d73_5.role true ↔ e.sameCase = true ∧
    e.identity check_467b73f31d73_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_467b73f31d73_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_467b73f31d73_5.office check_467b73f31d73_5.remit = .yes :=
  seen_iff check_467b73f31d73_5 e
example : tests check_467b73f31d73_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第六条（节选）　市、区市场监管、文化旅游等部门依据职责，依法查处专利、商标、地理标志、商业秘密、版权等方面的违法行为。
分句明示机构与承办事项
-/
def check_e20ebd3c05f8_6 : Rule :=
  ⟨"市、区市场监管、文化旅游等部门", "依据职责，依法查处专利、商标、地理标志、商业秘密、版权等方面的违法行为", .responsible⟩
theorem rule_e20ebd3c05f8_6 (e : Evidence) :
    review check_e20ebd3c05f8_6 e = finding check_e20ebd3c05f8_6.role true ↔ e.sameCase = true ∧
    e.identity check_e20ebd3c05f8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e20ebd3c05f8_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e20ebd3c05f8_6.office check_e20ebd3c05f8_6.remit = .yes :=
  seen_iff check_e20ebd3c05f8_6 e
example : tests check_e20ebd3c05f8_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第四十条（节选）　农业农村部门负责协调、组织农业社会化服务体系建设。
分句明示机构与承办事项
-/
def check_184b7bdb6999_40 : Rule :=
  ⟨"农业农村部门", "负责协调、组织农业社会化服务体系建设", .responsible⟩
theorem rule_184b7bdb6999_40 (e : Evidence) :
    review check_184b7bdb6999_40 e = finding check_184b7bdb6999_40.role true ↔ e.sameCase = true ∧
    e.identity check_184b7bdb6999_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_184b7bdb6999_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_184b7bdb6999_40.office check_184b7bdb6999_40.remit = .yes :=
  seen_iff check_184b7bdb6999_40 e
example : tests check_184b7bdb6999_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第五十一条（节选）　粮食物资储备部门会同有关部门采取措施，推进智慧粮库建设和粮食仓储基础设施升级改造，推动粮食储存经营者加强精细化、智能化管理并应用控温、气调、生物防治等绿色储粮技术，提高仓储质量和效能，降低粮食储存损失损耗。
分句明示机构与承办事项
-/
def check_184b7bdb6999_51 : Rule :=
  ⟨"粮食物资储备部门", "会同有关部门采取措施，推进智慧粮库建设和粮食仓储基础设施升级改造，推动粮食储存经营者加强精细化、智能化管理并应用控温、气调、生物防治等绿色储粮技术，提高仓储质量和效能，降低粮食储存损失损耗", .responsible⟩
theorem rule_184b7bdb6999_51 (e : Evidence) :
    review check_184b7bdb6999_51 e = finding check_184b7bdb6999_51.role true ↔ e.sameCase = true ∧
    e.identity check_184b7bdb6999_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_184b7bdb6999_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_184b7bdb6999_51.office check_184b7bdb6999_51.remit = .yes :=
  seen_iff check_184b7bdb6999_51 e
example : tests check_184b7bdb6999_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第十一条（节选）　市和区、县精神疾病预防控制机构根据同级卫生计生部门的要求，组织开展精神障碍的预防和监测，社区精神障碍防治工作的指导、评估、培训等工作。
分句明示机构与承办事项
-/
def check_fa1fa3a5574d_11 : Rule :=
  ⟨"市和区、县精神疾病预防控制机构", "根据同级卫生计生部门的要求，组织开展精神障碍的预防和监测，社区精神障碍防治工作的指导、评估、培训等工作", .responsible⟩
theorem rule_fa1fa3a5574d_11 (e : Evidence) :
    review check_fa1fa3a5574d_11 e = finding check_fa1fa3a5574d_11.role true ↔ e.sameCase = true ∧
    e.identity check_fa1fa3a5574d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fa1fa3a5574d_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fa1fa3a5574d_11.office check_fa1fa3a5574d_11.remit = .yes :=
  seen_iff check_fa1fa3a5574d_11 e
example : tests check_fa1fa3a5574d_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第四条（节选）　市、区人民政府对本行政区域内药品和医疗器械管理工作负责，统一领导、组织、协调本行政区域内的药品和医疗器械管理工作以及突发事件应对，建立健全管理工作机制和信息共享机制，将药品和医疗器械管理工作纳入国民经济和社会发展规划，加强监管能力建设，为药品和医疗器械安全工作提供保障。
分句明示机构与承办事项
-/
def check_0b9a2e7e1cb4_4 : Rule :=
  ⟨"市、区人民政府", "对本行政区域内药品和医疗器械管理工作负责，统一领导、组织、协调本行政区域内的药品和医疗器械管理工作以及突发事件应对，建立健全管理工作机制和信息共享机制，将药品和医疗器械管理工作纳入国民经济和社会发展规划，加强监管能力建设，为药品和医疗器械安全工作提供保障", .responsible⟩
theorem rule_0b9a2e7e1cb4_4 (e : Evidence) :
    review check_0b9a2e7e1cb4_4 e = finding check_0b9a2e7e1cb4_4.role true ↔ e.sameCase = true ∧
    e.identity check_0b9a2e7e1cb4_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b9a2e7e1cb4_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b9a2e7e1cb4_4.office check_0b9a2e7e1cb4_4.remit = .yes :=
  seen_iff check_0b9a2e7e1cb4_4 e
example : tests check_0b9a2e7e1cb4_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第二十一条（节选）　市商务部门会同市药品监管、生态环境、农业农村、科技等部门建立生物医药研发和检测用物品进口联合推进机制，对生物医药研发单位、药品和医疗器械企业进口在国内外未按照药品批准上市的原辅料、化合物等生物医药研发用物品以及检测监测机构进口的微量检测用标准品，优化通关流程，促进通关便利化。
分句明示机构与承办事项
-/
def check_0b9a2e7e1cb4_21 : Rule :=
  ⟨"市商务部门", "会同市药品监管、生态环境、农业农村、科技等部门建立生物医药研发和检测用物品进口联合推进机制，对生物医药研发单位、药品和医疗器械企业进口在国内外未按照药品批准上市的原辅料、化合物等生物医药研发用物品以及检测监测机构进口的微量检测用标准品，优化通关流程，促进通关便利化", .responsible⟩
theorem rule_0b9a2e7e1cb4_21 (e : Evidence) :
    review check_0b9a2e7e1cb4_21 e = finding check_0b9a2e7e1cb4_21.role true ↔ e.sameCase = true ∧
    e.identity check_0b9a2e7e1cb4_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b9a2e7e1cb4_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b9a2e7e1cb4_21.office check_0b9a2e7e1cb4_21.remit = .yes :=
  seen_iff check_0b9a2e7e1cb4_21 e
example : tests check_0b9a2e7e1cb4_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第五条（节选）　发展改革、市场监管、公安、交通、规划资源、生态环境、水务（海洋）、教育、邮政和城管执法等部门按照职责分工，负责野生动物保护相关工作。
分句明示机构与承办事项
-/
def check_60f84f94d5f0_5 : Rule :=
  ⟨"发展改革、市场监管、公安、交通、规划资源、生态环境、水务（海洋）、教育、邮政和城管执法等部门", "按照职责分工，负责野生动物保护相关工作", .responsible⟩
theorem rule_60f84f94d5f0_5 (e : Evidence) :
    review check_60f84f94d5f0_5 e = finding check_60f84f94d5f0_5.role true ↔ e.sameCase = true ∧
    e.identity check_60f84f94d5f0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60f84f94d5f0_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60f84f94d5f0_5.office check_60f84f94d5f0_5.remit = .yes :=
  seen_iff check_60f84f94d5f0_5 e
example : tests check_60f84f94d5f0_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第三十四条（节选）　相关行业组织依据章程，制定快递、外卖等行业交通安全和消防安全自律公约，在相关政府部门指导下就快递、外卖等网约配送活动制定规范指引，统一行业非机动车安全管理、驾驶人信息核查与惩戒等标准，并督促会员单位予以落实；
分句明示机构与承办事项
-/
def check_6ce655c35f24_34 : Rule :=
  ⟨"相关行业组织", "依据章程，制定快递、外卖等行业交通安全和消防安全自律公约，在相关政府部门指导下就快递、外卖等网约配送活动制定规范指引，统一行业非机动车安全管理、驾驶人信息核查与惩戒等标准，并督促会员单位予以落实", .responsible⟩
theorem rule_6ce655c35f24_34 (e : Evidence) :
    review check_6ce655c35f24_34 e = finding check_6ce655c35f24_34.role true ↔ e.sameCase = true ∧
    e.identity check_6ce655c35f24_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ce655c35f24_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ce655c35f24_34.office check_6ce655c35f24_34.remit = .yes :=
  seen_iff check_6ce655c35f24_34 e
example : tests check_6ce655c35f24_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第五条（节选）　市、区人民代表大会财政经济委员会（以下简称人大财经委）在本级人民代表大会及其常委会领导下，负责对本级预算草案初步方案及上一年预算执行情况、本级预算调整初步方案、本级决算草案进行初步审查，提出初步审查意见。
分句明示机构与承办事项
-/
def check_9b22b1f1488f_5 : Rule :=
  ⟨"市、区人民代表大会财政经济委员会（以下简称人大财经委）在本级人民代表大会及其常委会", "领导下，负责对本级预算草案初步方案及上一年预算执行情况、本级预算调整初步方案、本级决算草案进行初步审查，提出初步审查意见", .responsible⟩
theorem rule_9b22b1f1488f_5 (e : Evidence) :
    review check_9b22b1f1488f_5 e = finding check_9b22b1f1488f_5.role true ↔ e.sameCase = true ∧
    e.identity check_9b22b1f1488f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9b22b1f1488f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9b22b1f1488f_5.office check_9b22b1f1488f_5.remit = .yes :=
  seen_iff check_9b22b1f1488f_5 e
example : tests check_9b22b1f1488f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第三条（节选）　市港口行政管理部门主管上海港口管理工作，具体负责本条例的实施。
分句明示机构与承办事项
-/
def check_f3a39d0f87f2_3 : Rule :=
  ⟨"市港口行政管理部门", "主管上海港口管理工作，具体负责本条例的实施", .responsible⟩
theorem rule_f3a39d0f87f2_3 (e : Evidence) :
    review check_f3a39d0f87f2_3 e = finding check_f3a39d0f87f2_3.role true ↔ e.sameCase = true ∧
    e.identity check_f3a39d0f87f2_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f3a39d0f87f2_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f3a39d0f87f2_3.office check_f3a39d0f87f2_3.remit = .yes :=
  seen_iff check_f3a39d0f87f2_3 e
example : tests check_f3a39d0f87f2_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
