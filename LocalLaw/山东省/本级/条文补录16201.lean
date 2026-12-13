import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第六十条（节选）　各级人民政府和公安、民政、人力资源社会保障、卫生健康等部门以及居民委员会、村民委员会按照各自的职责及时发现报告并采取措施解救被拐卖、绑架的妇女，做好被解救妇女的安置、救助和关爱等工作。
分句明示机构与承办事项
-/
def check_4a21d4f72ac0_60 : Rule :=
  ⟨"各级人民政府和公安、民政、人力资源社会保障、卫生健康等部门以及居民委员会、村民委员会", "按照各自的职责及时发现报告并采取措施解救被拐卖、绑架的妇女，做好被解救妇女的安置、救助和关爱等工作", .responsible⟩
theorem rule_4a21d4f72ac0_60 (e : Evidence) :
    review check_4a21d4f72ac0_60 e = finding check_4a21d4f72ac0_60.role true ↔ e.sameCase = true ∧
    e.identity check_4a21d4f72ac0_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4a21d4f72ac0_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4a21d4f72ac0_60.office check_4a21d4f72ac0_60.remit = .yes :=
  seen_iff check_4a21d4f72ac0_60 e
example : tests check_4a21d4f72ac0_60 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第六条（节选）　村民委员会协助乡镇人民政府、街道办事处开展工作。
分句明示机构与承办事项
-/
def check_6b19ac689f38_6 : Rule :=
  ⟨"村民委员会", "协助乡镇人民政府、街道办事处开展工作", .responsible⟩
theorem rule_6b19ac689f38_6 (e : Evidence) :
    review check_6b19ac689f38_6 e = finding check_6b19ac689f38_6.role true ↔ e.sameCase = true ∧
    e.identity check_6b19ac689f38_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b19ac689f38_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b19ac689f38_6.office check_6b19ac689f38_6.remit = .yes :=
  seen_iff check_6b19ac689f38_6 e
example : tests check_6b19ac689f38_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第五条（节选）　省人民政府林业、渔业主管部门分别主管全省陆生、水生野生动物保护管理工作。
分句明示机构与承办事项
-/
def check_4f44749c8740_5 : Rule :=
  ⟨"省人民政府林业、渔业主管部门", "分别主管全省陆生、水生野生动物保护管理工作", .responsible⟩
theorem rule_4f44749c8740_5 (e : Evidence) :
    review check_4f44749c8740_5 e = finding check_4f44749c8740_5.role true ↔ e.sameCase = true ∧
    e.identity check_4f44749c8740_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4f44749c8740_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4f44749c8740_5.office check_4f44749c8740_5.remit = .yes :=
  seen_iff check_4f44749c8740_5 e
example : tests check_4f44749c8740_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第四十四条（节选）　人民检察院建立健全涉未成年人案件家庭教育指导工作体系，在办理涉未成年人案件中全面开展家庭教育指导工作，有针对性地引导未成年人的父母或者其他监护人改善家庭教育方式不当、教育理念和方法欠缺等状况，帮助解决未成年人的父母或者其他监护人主体责任意识不强、责任落实不到位等问题。
分句明示机构与承办事项
-/
def check_472da91e071c_44 : Rule :=
  ⟨"人民检察院", "建立健全涉未成年人案件家庭教育指导工作体系，在办理涉未成年人案件中全面开展家庭教育指导工作，有针对性地引导未成年人的父母或者其他监护人改善家庭教育方式不当、教育理念和方法欠缺等状况，帮助解决未成年人的父母或者其他监护人主体责任意识不强、责任落实不到位等问题", .responsible⟩
theorem rule_472da91e071c_44 (e : Evidence) :
    review check_472da91e071c_44 e = finding check_472da91e071c_44.role true ↔ e.sameCase = true ∧
    e.identity check_472da91e071c_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_472da91e071c_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_472da91e071c_44.office check_472da91e071c_44.remit = .yes :=
  seen_iff check_472da91e071c_44 e
example : tests check_472da91e071c_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第五条（节选）　县级以上人民政府标准化行政主管部门统一管理本行政区域内的标准化工作；
分句明示机构与承办事项
-/
def check_9a2c971c9263_5 : Rule :=
  ⟨"县级以上人民政府标准化行政主管部门", "统一管理本行政区域内的标准化工作", .responsible⟩
theorem rule_9a2c971c9263_5 (e : Evidence) :
    review check_9a2c971c9263_5 e = finding check_9a2c971c9263_5.role true ↔ e.sameCase = true ∧
    e.identity check_9a2c971c9263_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a2c971c9263_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a2c971c9263_5.office check_9a2c971c9263_5.remit = .yes :=
  seen_iff check_9a2c971c9263_5 e
example : tests check_9a2c971c9263_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第十五条（节选）　医疗卫生机构依照法律、法规和其他有关规定，做好婚前、孕前、孕产期保健服务，强化新生儿和儿童疾病筛查，建立健全工作规范，提高医学技术水平。
分句明示机构与承办事项
-/
def check_3fb46c567450_15 : Rule :=
  ⟨"医疗卫生机构", "依照法律、法规和其他有关规定，做好婚前、孕前、孕产期保健服务，强化新生儿和儿童疾病筛查，建立健全工作规范，提高医学技术水平", .responsible⟩
theorem rule_3fb46c567450_15 (e : Evidence) :
    review check_3fb46c567450_15 e = finding check_3fb46c567450_15.role true ↔ e.sameCase = true ∧
    e.identity check_3fb46c567450_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3fb46c567450_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3fb46c567450_15.office check_3fb46c567450_15.remit = .yes :=
  seen_iff check_3fb46c567450_15 e
example : tests check_3fb46c567450_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第二十六条（节选）　审计机关依法对国家机关、事业单位、国有企业支付民营经济组织账款情况实施审计监督。
分句明示机构与承办事项
-/
def check_84990a8038d7_26 : Rule :=
  ⟨"审计机关", "依法对国家机关、事业单位、国有企业支付民营经济组织账款情况实施审计监督", .responsible⟩
theorem rule_84990a8038d7_26 (e : Evidence) :
    review check_84990a8038d7_26 e = finding check_84990a8038d7_26.role true ↔ e.sameCase = true ∧
    e.identity check_84990a8038d7_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84990a8038d7_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84990a8038d7_26.office check_84990a8038d7_26.remit = .yes :=
  seen_iff check_84990a8038d7_26 e
example : tests check_84990a8038d7_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第五条（节选）　县级以上人民政府交通运输主管部门和公安机关按照职责分工，负责本行政区域内的治理货物运输车辆超限超载工作。
分句明示机构与承办事项
-/
def check_766ff4c17d8e_5 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门和公安机关", "按照职责分工，负责本行政区域内的治理货物运输车辆超限超载工作", .responsible⟩
theorem rule_766ff4c17d8e_5 (e : Evidence) :
    review check_766ff4c17d8e_5 e = finding check_766ff4c17d8e_5.role true ↔ e.sameCase = true ∧
    e.identity check_766ff4c17d8e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_766ff4c17d8e_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_766ff4c17d8e_5.office check_766ff4c17d8e_5.remit = .yes :=
  seen_iff check_766ff4c17d8e_5 e
example : tests check_766ff4c17d8e_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第五十二条（节选）　乡镇人民政府、村民委员会、居民委员会以及其他单位建立的志愿消防队，承担本单位或者辖区内的日常消防宣传教育、防火巡查和火灾扑救等群众性自防自救工作。
分句明示机构与承办事项
-/
def check_ca9dd422bfcd_52 : Rule :=
  ⟨"乡镇人民政府、村民委员会、居民委员会以及其他单位", "建立的志愿消防队，承担本单位或者辖区内的日常消防宣传教育、防火巡查和火灾扑救等群众性自防自救工作", .responsible⟩
theorem rule_ca9dd422bfcd_52 (e : Evidence) :
    review check_ca9dd422bfcd_52 e = finding check_ca9dd422bfcd_52.role true ↔ e.sameCase = true ∧
    e.identity check_ca9dd422bfcd_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ca9dd422bfcd_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ca9dd422bfcd_52.office check_ca9dd422bfcd_52.remit = .yes :=
  seen_iff check_ca9dd422bfcd_52 e
example : tests check_ca9dd422bfcd_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第五条（节选）　县级以上人民政府交通运输行政主管部门负责本行政区域内的港口管理工作，港航管理机构具体履行管理职责。
分句明示机构与承办事项
-/
def check_4d5da570eeed_5 : Rule :=
  ⟨"县级以上人民政府交通运输行政主管部门", "负责本行政区域内的港口管理工作，港航管理机构具体履行管理职责", .responsible⟩
theorem rule_4d5da570eeed_5 (e : Evidence) :
    review check_4d5da570eeed_5 e = finding check_4d5da570eeed_5.role true ↔ e.sameCase = true ∧
    e.identity check_4d5da570eeed_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d5da570eeed_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d5da570eeed_5.office check_4d5da570eeed_5.remit = .yes :=
  seen_iff check_4d5da570eeed_5 e
example : tests check_4d5da570eeed_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第十七条（节选）　省人民政府林业主管部门会同生态环境、住房城乡建设、水行政、农业农村、海洋等有关部门以及海事管理机构和黄河河务部门，根据生态区位、面积以及维护生态功能、生物多样性的重要程度，组织符合标准的省级重要湿地开展国家重要湿地申报工作。
分句明示机构与承办事项
-/
def check_e416b85a7b66_17 : Rule :=
  ⟨"省人民政府林业主管部门", "会同生态环境、住房城乡建设、水行政、农业农村、海洋等有关部门以及海事管理机构和黄河河务部门，根据生态区位、面积以及维护生态功能、生物多样性的重要程度，组织符合标准的省级重要湿地开展国家重要湿地申报工作", .responsible⟩
theorem rule_e416b85a7b66_17 (e : Evidence) :
    review check_e416b85a7b66_17 e = finding check_e416b85a7b66_17.role true ↔ e.sameCase = true ∧
    e.identity check_e416b85a7b66_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e416b85a7b66_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e416b85a7b66_17.office check_e416b85a7b66_17.remit = .yes :=
  seen_iff check_e416b85a7b66_17 e
example : tests check_e416b85a7b66_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第五条（节选）　县级以上人民政府自然资源、林业部门按照职责分工负责本行政区域内生物多样性保护相关工作，开展自然保护地标准化、规范化建设，组织开展陆生野生动植物资源调查，组织、指导陆生野生动植物资源保护和经营利用等工作。
分句明示机构与承办事项
-/
def check_94236d90bf1d_5 : Rule :=
  ⟨"县级以上人民政府自然资源、林业部门", "按照职责分工负责本行政区域内生物多样性保护相关工作，开展自然保护地标准化、规范化建设，组织开展陆生野生动植物资源调查，组织、指导陆生野生动植物资源保护和经营利用等工作", .responsible⟩
theorem rule_94236d90bf1d_5 (e : Evidence) :
    review check_94236d90bf1d_5 e = finding check_94236d90bf1d_5.role true ↔ e.sameCase = true ∧
    e.identity check_94236d90bf1d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_94236d90bf1d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_94236d90bf1d_5.office check_94236d90bf1d_5.remit = .yes :=
  seen_iff check_94236d90bf1d_5 e
example : tests check_94236d90bf1d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第十二条（节选）　县级以上人民政府文化和旅游主管部门以及其他有关部门根据各自职责负责调查红色文化遗存，收集代表性实物，征集文献档案史料、口述资料，做好抢救性保护和建档工作。
分句明示机构与承办事项
-/
def check_da4d6a09815e_12 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门以及其他有关部门", "根据各自职责负责调查红色文化遗存，收集代表性实物，征集文献档案史料、口述资料，做好抢救性保护和建档工作", .responsible⟩
theorem rule_da4d6a09815e_12 (e : Evidence) :
    review check_da4d6a09815e_12 e = finding check_da4d6a09815e_12.role true ↔ e.sameCase = true ∧
    e.identity check_da4d6a09815e_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da4d6a09815e_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da4d6a09815e_12.office check_da4d6a09815e_12.remit = .yes :=
  seen_iff check_da4d6a09815e_12 e
example : tests check_da4d6a09815e_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第六条（节选）　县级以上人民政府卫生健康部门负责本行政区域内的医疗机构药事监督管理工作。
分句明示机构与承办事项
-/
def check_e5fa8420741b_6 : Rule :=
  ⟨"县级以上人民政府卫生健康部门", "负责本行政区域内的医疗机构药事监督管理工作", .responsible⟩
theorem rule_e5fa8420741b_6 (e : Evidence) :
    review check_e5fa8420741b_6 e = finding check_e5fa8420741b_6.role true ↔ e.sameCase = true ∧
    e.identity check_e5fa8420741b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e5fa8420741b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e5fa8420741b_6.office check_e5fa8420741b_6.remit = .yes :=
  seen_iff check_e5fa8420741b_6 e
example : tests check_e5fa8420741b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第五条（节选）　县级以上人民政府对本行政区域的食品安全监督管理工作负责，统一领导、组织、协调本行政区域的食品安全监督管理以及食品安全突发事件应对工作，建立健全食品安全全程监督管理工作机制和信息共享机制，并将食品安全工作经费列入本级人民政府财政预算。
分句明示机构与承办事项
-/
def check_715ec9a2c2e1_5 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域的食品安全监督管理工作负责，统一领导、组织、协调本行政区域的食品安全监督管理以及食品安全突发事件应对工作，建立健全食品安全全程监督管理工作机制和信息共享机制，并将食品安全工作经费列入本级人民政府财政预算", .responsible⟩
theorem rule_715ec9a2c2e1_5 (e : Evidence) :
    review check_715ec9a2c2e1_5 e = finding check_715ec9a2c2e1_5.role true ↔ e.sameCase = true ∧
    e.identity check_715ec9a2c2e1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_715ec9a2c2e1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_715ec9a2c2e1_5.office check_715ec9a2c2e1_5.remit = .yes :=
  seen_iff check_715ec9a2c2e1_5 e
example : tests check_715ec9a2c2e1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
