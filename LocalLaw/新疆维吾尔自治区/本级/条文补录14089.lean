import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第三十二条（节选）　开发区符合条件的企业可以发行企业债券，并通过融资担保、科技信贷风险补偿、投贷保联动及设立政府引导产业基金等方式，拓宽开发区融资渠道。
机构身份与可选事项记录
-/
def check_71aceb39468a_32 : Rule :=
  ⟨"开发区符合条件的企业", "发行企业债券，并通过融资担保、科技信贷风险补偿、投贷保联动及设立政府引导产业基金等方式，拓宽开发区融资渠道", .permission⟩
theorem rule_71aceb39468a_32 (e : Evidence) :
    review check_71aceb39468a_32 e = finding check_71aceb39468a_32.role true ↔ e.sameCase = true ∧
    e.identity check_71aceb39468a_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_71aceb39468a_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_71aceb39468a_32.office check_71aceb39468a_32.remit = .yes :=
  seen_iff check_71aceb39468a_32 e
example : tests check_71aceb39468a_32 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第五条（节选）　县级以上人民政府应当将继续教育纳入国民经济和社会发展规划，加大对继续教育的投入，支持重点领域和行业发展继续教育，扶持艰苦边远地区的专业技术人员接受继续教育。
机构身份与应办事项记录
-/
def check_57e0f1838940_5 : Rule :=
  ⟨"县级以上人民政府", "将继续教育纳入国民经济和社会发展规划，加大对继续教育的投入，支持重点领域和行业发展继续教育，扶持艰苦边远地区的专业技术人员接受继续教育", .duty⟩
theorem rule_57e0f1838940_5 (e : Evidence) :
    review check_57e0f1838940_5 e = finding check_57e0f1838940_5.role true ↔ e.sameCase = true ∧
    e.identity check_57e0f1838940_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57e0f1838940_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57e0f1838940_5.office check_57e0f1838940_5.remit = .yes :=
  seen_iff check_57e0f1838940_5 e
example : tests check_57e0f1838940_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第六条（节选）　县级以上人民政府人力资源和社会保障主管部门负责本地区专业技术人员继续教育工作的综合管理和组织实施。
机构身份与职责记录
-/
def check_57e0f1838940_6 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障主管部门", "本地区专业技术人员继续教育工作的综合管理和组织实施", .responsible⟩
theorem rule_57e0f1838940_6 (e : Evidence) :
    review check_57e0f1838940_6 e = finding check_57e0f1838940_6.role true ↔ e.sameCase = true ∧
    e.identity check_57e0f1838940_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57e0f1838940_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57e0f1838940_6.office check_57e0f1838940_6.remit = .yes :=
  seen_iff check_57e0f1838940_6 e
example : tests check_57e0f1838940_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第二十条（节选）　县级以上人民政府人力资源和社会保障主管部门应当会同有关行业主管部门对专业技术人员所在单位继续教育工作的责任目标、学习内容、学习效果等实施定期评估。
机构身份与应办事项记录
-/
def check_57e0f1838940_20 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障主管部门", "会同有关行业主管部门对专业技术人员所在单位继续教育工作的责任目标、学习内容、学习效果等实施定期评估", .duty⟩
theorem rule_57e0f1838940_20 (e : Evidence) :
    review check_57e0f1838940_20 e = finding check_57e0f1838940_20.role true ↔ e.sameCase = true ∧
    e.identity check_57e0f1838940_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57e0f1838940_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57e0f1838940_20.office check_57e0f1838940_20.remit = .yes :=
  seen_iff check_57e0f1838940_20 e
example : tests check_57e0f1838940_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第四条（节选）　县级以上人民政府应当加强对专利工作的领导，将专利工作纳入本行政区域国民经济和社会发展规划，建立健全专利管理工作体系，组织实施专利发展战略，保障相关经费，加强专利保护，促进专利创造、专利成果运用和产业化发展。
机构身份与应办事项记录
-/
def check_eed0a35e25bf_4 : Rule :=
  ⟨"县级以上人民政府", "加强对专利工作的领导，将专利工作纳入本行政区域国民经济和社会发展规划，建立健全专利管理工作体系，组织实施专利发展战略，保障相关经费，加强专利保护，促进专利创造、专利成果运用和产业化发展", .duty⟩
theorem rule_eed0a35e25bf_4 (e : Evidence) :
    review check_eed0a35e25bf_4 e = finding check_eed0a35e25bf_4.role true ↔ e.sameCase = true ∧
    e.identity check_eed0a35e25bf_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eed0a35e25bf_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eed0a35e25bf_4.office check_eed0a35e25bf_4.remit = .yes :=
  seen_iff check_eed0a35e25bf_4 e
example : tests check_eed0a35e25bf_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第九条（节选）　县级以上人民政府应当在本级年度财政预算中安排专利工作专项资金。
机构身份与应办事项记录
-/
def check_eed0a35e25bf_9 : Rule :=
  ⟨"县级以上人民政府", "在本级年度财政预算中安排专利工作专项资金", .duty⟩
theorem rule_eed0a35e25bf_9 (e : Evidence) :
    review check_eed0a35e25bf_9 e = finding check_eed0a35e25bf_9.role true ↔ e.sameCase = true ∧
    e.identity check_eed0a35e25bf_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eed0a35e25bf_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eed0a35e25bf_9.office check_eed0a35e25bf_9.remit = .yes :=
  seen_iff check_eed0a35e25bf_9 e
example : tests check_eed0a35e25bf_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第二十一条（节选）　县级以上人民政府应当建立健全专利保护工作协调机制，统筹协调本行政区域内的专利保护工作，研究解决专利保护工作中的重大问题。
机构身份与应办事项记录
-/
def check_eed0a35e25bf_21 : Rule :=
  ⟨"县级以上人民政府", "建立健全专利保护工作协调机制，统筹协调本行政区域内的专利保护工作，研究解决专利保护工作中的重大问题", .duty⟩
theorem rule_eed0a35e25bf_21 (e : Evidence) :
    review check_eed0a35e25bf_21 e = finding check_eed0a35e25bf_21.role true ↔ e.sameCase = true ∧
    e.identity check_eed0a35e25bf_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eed0a35e25bf_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eed0a35e25bf_21.office check_eed0a35e25bf_21.remit = .yes :=
  seen_iff check_eed0a35e25bf_21 e
example : tests check_eed0a35e25bf_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第二十八条（节选）　县级以上人民政府应当支持和引导法人、非法人组织和自然人提高专利申请质量，依法获得专利权。
机构身份与应办事项记录
-/
def check_eed0a35e25bf_28 : Rule :=
  ⟨"县级以上人民政府", "支持和引导法人、非法人组织和自然人提高专利申请质量，依法获得专利权", .duty⟩
theorem rule_eed0a35e25bf_28 (e : Evidence) :
    review check_eed0a35e25bf_28 e = finding check_eed0a35e25bf_28.role true ↔ e.sameCase = true ∧
    e.identity check_eed0a35e25bf_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eed0a35e25bf_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eed0a35e25bf_28.office check_eed0a35e25bf_28.remit = .yes :=
  seen_iff check_eed0a35e25bf_28 e
example : tests check_eed0a35e25bf_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门应当建立重大经济科技活动专利审议机制，防止技术的盲目引进、重复研发、流失或者侵犯、滥用专利权。
机构身份与应办事项记录
-/
def check_eed0a35e25bf_29 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立重大经济科技活动专利审议机制，防止技术的盲目引进、重复研发、流失或者侵犯、滥用专利权", .duty⟩
theorem rule_eed0a35e25bf_29 (e : Evidence) :
    review check_eed0a35e25bf_29 e = finding check_eed0a35e25bf_29.role true ↔ e.sameCase = true ∧
    e.identity check_eed0a35e25bf_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eed0a35e25bf_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eed0a35e25bf_29.office check_eed0a35e25bf_29.remit = .yes :=
  seen_iff check_eed0a35e25bf_29 e
example : tests check_eed0a35e25bf_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第三十三条（节选）　县级以上人民政府及其有关部门应当建立健全专利公共服务体系，支持建立综合性知识产权公共服务机构，加强专利公共服务能力建设。
机构身份与应办事项记录
-/
def check_eed0a35e25bf_33 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立健全专利公共服务体系，支持建立综合性知识产权公共服务机构，加强专利公共服务能力建设", .duty⟩
theorem rule_eed0a35e25bf_33 (e : Evidence) :
    review check_eed0a35e25bf_33 e = finding check_eed0a35e25bf_33.role true ↔ e.sameCase = true ∧
    e.identity check_eed0a35e25bf_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eed0a35e25bf_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eed0a35e25bf_33.office check_eed0a35e25bf_33.remit = .yes :=
  seen_iff check_eed0a35e25bf_33 e
example : tests check_eed0a35e25bf_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第三十四条（节选）　县级以上人民政府专利工作部门应当建立专利维权援助机制，依法开展专利维权服务，为法人、非法人组织和自然人提供专利维权的信息、法律、技术等帮助。
机构身份与应办事项记录
-/
def check_eed0a35e25bf_34 : Rule :=
  ⟨"县级以上人民政府专利工作部门", "建立专利维权援助机制，依法开展专利维权服务，为法人、非法人组织和自然人提供专利维权的信息、法律、技术等帮助", .duty⟩
theorem rule_eed0a35e25bf_34 (e : Evidence) :
    review check_eed0a35e25bf_34 e = finding check_eed0a35e25bf_34.role true ↔ e.sameCase = true ∧
    e.identity check_eed0a35e25bf_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eed0a35e25bf_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eed0a35e25bf_34.office check_eed0a35e25bf_34.remit = .yes :=
  seen_iff check_eed0a35e25bf_34 e
example : tests check_eed0a35e25bf_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第三十七条（节选）　商会、行业协会等社会组织应当为会员的专利创造、申请、保护、运用、维权等提供指导和帮助。
机构身份与应办事项记录
-/
def check_eed0a35e25bf_37 : Rule :=
  ⟨"商会、行业协会等社会组织", "为会员的专利创造、申请、保护、运用、维权等提供指导和帮助", .duty⟩
theorem rule_eed0a35e25bf_37 (e : Evidence) :
    review check_eed0a35e25bf_37 e = finding check_eed0a35e25bf_37.role true ↔ e.sameCase = true ∧
    e.identity check_eed0a35e25bf_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eed0a35e25bf_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eed0a35e25bf_37.office check_eed0a35e25bf_37.remit = .yes :=
  seen_iff check_eed0a35e25bf_37 e
example : tests check_eed0a35e25bf_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第六条（节选）　乡、民族乡、镇人民代表大会应当提高会议质量和效率，健全议事规则，完善会议程序，明确对政府工作等各项报告的要求，规范代表审议和提出议案，以及审议表决等程序、规则，保障代表围绕议题进行审议发言，依法行使各项权利。
机构身份与应办事项记录
-/
def check_6407868738d0_6 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会", "提高会议质量和效率，健全议事规则，完善会议程序，明确对政府工作等各项报告的要求，规范代表审议和提出议案，以及审议表决等程序、规则，保障代表围绕议题进行审议发言，依法行使各项权利", .duty⟩
theorem rule_6407868738d0_6 (e : Evidence) :
    review check_6407868738d0_6 e = finding check_6407868738d0_6.role true ↔ e.sameCase = true ∧
    e.identity check_6407868738d0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6407868738d0_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6407868738d0_6.office check_6407868738d0_6.remit = .yes :=
  seen_iff check_6407868738d0_6 e
example : tests check_6407868738d0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第四十四条（节选）　乡、民族乡、镇人民代表大会主席团应当向社会和选区通报本级人大工作和人大代表履职情况，激励代表担当作为。
机构身份与应办事项记录
-/
def check_6407868738d0_44 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席团", "向社会和选区通报本级人大工作和人大代表履职情况，激励代表担当作为", .duty⟩
theorem rule_6407868738d0_44 (e : Evidence) :
    review check_6407868738d0_44 e = finding check_6407868738d0_44.role true ↔ e.sameCase = true ∧
    e.identity check_6407868738d0_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6407868738d0_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6407868738d0_44.office check_6407868738d0_44.remit = .yes :=
  seen_iff check_6407868738d0_44 e
example : tests check_6407868738d0_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第三条（节选）　各级人民政府应当加强对产品质量监督管理工作的领导，协调产品质量监督管理工作，并为产品质量监督管理工作提供必要的条件。
机构身份与应办事项记录
-/
def check_8cdc854803cc_3 : Rule :=
  ⟨"各级人民政府", "加强对产品质量监督管理工作的领导，协调产品质量监督管理工作，并为产品质量监督管理工作提供必要的条件", .duty⟩
theorem rule_8cdc854803cc_3 (e : Evidence) :
    review check_8cdc854803cc_3 e = finding check_8cdc854803cc_3.role true ↔ e.sameCase = true ∧
    e.identity check_8cdc854803cc_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8cdc854803cc_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8cdc854803cc_3.office check_8cdc854803cc_3.remit = .yes :=
  seen_iff check_8cdc854803cc_3 e
example : tests check_8cdc854803cc_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第二十四条（节选）　行政执法人员应当严格、公正、文明、廉洁执法。
机构身份与应办事项记录
-/
def check_8cdc854803cc_24 : Rule :=
  ⟨"行政执法人员", "严格、公正、文明、廉洁执法", .duty⟩
theorem rule_8cdc854803cc_24 (e : Evidence) :
    review check_8cdc854803cc_24 e = finding check_8cdc854803cc_24.role true ↔ e.sameCase = true ∧
    e.identity check_8cdc854803cc_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8cdc854803cc_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8cdc854803cc_24.office check_8cdc854803cc_24.remit = .yes :=
  seen_iff check_8cdc854803cc_24 e
example : tests check_8cdc854803cc_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第十四条（节选）　承办单位应当健全代表建议办理工作制度，落实主要领导负责制，严格办理程序，实行领导负责、集体研究、部门承办和专人落实的责任制度，提高办理工作的效率和水平。
机构身份与应办事项记录
-/
def check_2f7eb99c2b52_14 : Rule :=
  ⟨"承办单位", "健全代表建议办理工作制度，落实主要领导负责制，严格办理程序，实行领导负责、集体研究、部门承办和专人落实的责任制度，提高办理工作的效率和水平", .duty⟩
theorem rule_2f7eb99c2b52_14 (e : Evidence) :
    review check_2f7eb99c2b52_14 e = finding check_2f7eb99c2b52_14.role true ↔ e.sameCase = true ∧
    e.identity check_2f7eb99c2b52_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f7eb99c2b52_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f7eb99c2b52_14.office check_2f7eb99c2b52_14.remit = .yes :=
  seen_iff check_2f7eb99c2b52_14 e
example : tests check_2f7eb99c2b52_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第二十五条（节选）　承办单位应当建立代表建议答复承诺事项台账，逐项跟进落实。
机构身份与应办事项记录
-/
def check_2f7eb99c2b52_25 : Rule :=
  ⟨"承办单位", "建立代表建议答复承诺事项台账，逐项跟进落实", .duty⟩
theorem rule_2f7eb99c2b52_25 (e : Evidence) :
    review check_2f7eb99c2b52_25 e = finding check_2f7eb99c2b52_25.role true ↔ e.sameCase = true ∧
    e.identity check_2f7eb99c2b52_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f7eb99c2b52_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f7eb99c2b52_25.office check_2f7eb99c2b52_25.remit = .yes :=
  seen_iff check_2f7eb99c2b52_25 e
example : tests check_2f7eb99c2b52_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第四条（节选）　人大专门委员会和有关机关、组织应当履行法定职责，认真处理代表议案，提高议案处理工作实效。
机构身份与应办事项记录
-/
def check_3f47d77c3759_4 : Rule :=
  ⟨"人大专门委员会和有关机关、组织", "履行法定职责，认真处理代表议案，提高议案处理工作实效", .duty⟩
theorem rule_3f47d77c3759_4 (e : Evidence) :
    review check_3f47d77c3759_4 e = finding check_3f47d77c3759_4.role true ↔ e.sameCase = true ∧
    e.identity check_3f47d77c3759_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f47d77c3759_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f47d77c3759_4.office check_3f47d77c3759_4.remit = .yes :=
  seen_iff check_3f47d77c3759_4 e
example : tests check_3f47d77c3759_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第十七条（节选）　有关机关、组织应当在收到议案后三个月内向专门委员会提出意见。
机构身份与应办事项记录
-/
def check_3f47d77c3759_17 : Rule :=
  ⟨"有关机关、组织", "在收到议案后三个月内向专门委员会提出意见", .duty⟩
theorem rule_3f47d77c3759_17 (e : Evidence) :
    review check_3f47d77c3759_17 e = finding check_3f47d77c3759_17.role true ↔ e.sameCase = true ∧
    e.identity check_3f47d77c3759_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f47d77c3759_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f47d77c3759_17.office check_3f47d77c3759_17.remit = .yes :=
  seen_iff check_3f47d77c3759_17 e
example : tests check_3f47d77c3759_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第十条（节选）　常务委员会主任会议、自治区人民政府、自治区人民代表大会专门委员会、自治区监察委员会、自治区高级人民法院、自治区人民检察院可以依法向常务委员会提出有关重大事项的报告。
机构身份与可选事项记录
-/
def check_0985764f5aa9_10 : Rule :=
  ⟨"常务委员会主任会议、自治区人民政府、自治区人民代表大会专门委员会、自治区监察委员会、自治区高级人民法院、自治区人民检察院", "依法向常务委员会提出有关重大事项的报告", .permission⟩
theorem rule_0985764f5aa9_10 (e : Evidence) :
    review check_0985764f5aa9_10 e = finding check_0985764f5aa9_10.role true ↔ e.sameCase = true ∧
    e.identity check_0985764f5aa9_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0985764f5aa9_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0985764f5aa9_10.office check_0985764f5aa9_10.remit = .yes :=
  seen_iff check_0985764f5aa9_10 e
example : tests check_0985764f5aa9_10 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第十六条（节选）　常务委员会应当对重大事项议案、报告的必要性、合法性、可行性进行审查、研究，采取多种方式听取相关人大代表、常务委员会组成人员和社会公众的意见。
机构身份与应办事项记录
-/
def check_0985764f5aa9_16 : Rule :=
  ⟨"常务委员会", "对重大事项议案、报告的必要性、合法性、可行性进行审查、研究，采取多种方式听取相关人大代表、常务委员会组成人员和社会公众的意见", .duty⟩
theorem rule_0985764f5aa9_16 (e : Evidence) :
    review check_0985764f5aa9_16 e = finding check_0985764f5aa9_16.role true ↔ e.sameCase = true ∧
    e.identity check_0985764f5aa9_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0985764f5aa9_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0985764f5aa9_16.office check_0985764f5aa9_16.remit = .yes :=
  seen_iff check_0985764f5aa9_16 e
example : tests check_0985764f5aa9_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第二十二条（节选）　常务委员会可以通过执法检查、听取审议工作报告、专题询问、代表视察、专题调研等方式，对决议、决定的执行情况进行监督。
机构身份与可选事项记录
-/
def check_0985764f5aa9_22 : Rule :=
  ⟨"常务委员会", "通过执法检查、听取审议工作报告、专题询问、代表视察、专题调研等方式，对决议、决定的执行情况进行监督", .permission⟩
theorem rule_0985764f5aa9_22 (e : Evidence) :
    review check_0985764f5aa9_22 e = finding check_0985764f5aa9_22.role true ↔ e.sameCase = true ∧
    e.identity check_0985764f5aa9_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0985764f5aa9_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0985764f5aa9_22.office check_0985764f5aa9_22.remit = .yes :=
  seen_iff check_0985764f5aa9_22 e
example : tests check_0985764f5aa9_22 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第十二条（节选）　常务委员会会议应当运用现代信息技术，推进会议文件资料电子化，并可采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
机构身份与应办事项记录
-/
def check_f9fdba8a2601_12 : Rule :=
  ⟨"常务委员会会议", "运用现代信息技术，推进会议文件资料电子化，并可采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务", .duty⟩
theorem rule_f9fdba8a2601_12 (e : Evidence) :
    review check_f9fdba8a2601_12 e = finding check_f9fdba8a2601_12.role true ↔ e.sameCase = true ∧
    e.identity check_f9fdba8a2601_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f9fdba8a2601_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f9fdba8a2601_12.office check_f9fdba8a2601_12.remit = .yes :=
  seen_iff check_f9fdba8a2601_12 e
example : tests check_f9fdba8a2601_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第四十一条（节选）　特定问题调查委员会应当于调查结束后向常务委员会提出调查报告。
机构身份与应办事项记录
-/
def check_f9fdba8a2601_41 : Rule :=
  ⟨"特定问题调查委员会", "于调查结束后向常务委员会提出调查报告", .duty⟩
theorem rule_f9fdba8a2601_41 (e : Evidence) :
    review check_f9fdba8a2601_41 e = finding check_f9fdba8a2601_41.role true ↔ e.sameCase = true ∧
    e.identity check_f9fdba8a2601_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f9fdba8a2601_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f9fdba8a2601_41.office check_f9fdba8a2601_41.remit = .yes :=
  seen_iff check_f9fdba8a2601_41 e
example : tests check_f9fdba8a2601_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第四条（节选）　各级人民政府应当鼓励和支持人民调解工作，将人民调解工作纳入社会治理体系，推动人民调解组织建设和工作机制建设，完善人民调解和行政调解、司法调解的衔接联动机制。
机构身份与应办事项记录
-/
def check_9d83558788e6_4 : Rule :=
  ⟨"各级人民政府", "鼓励和支持人民调解工作，将人民调解工作纳入社会治理体系，推动人民调解组织建设和工作机制建设，完善人民调解和行政调解、司法调解的衔接联动机制", .duty⟩
theorem rule_9d83558788e6_4 (e : Evidence) :
    review check_9d83558788e6_4 e = finding check_9d83558788e6_4.role true ↔ e.sameCase = true ∧
    e.identity check_9d83558788e6_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d83558788e6_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d83558788e6_4.office check_9d83558788e6_4.remit = .yes :=
  seen_iff check_9d83558788e6_4 e
example : tests check_9d83558788e6_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第八条（节选）　县级以上人民政府应当对在人民调解工作中有突出贡献的集体、个人，按照国家和自治区有关规定，给予表彰、奖励。
机构身份与应办事项记录
-/
def check_9d83558788e6_8 : Rule :=
  ⟨"县级以上人民政府", "对在人民调解工作中有突出贡献的集体、个人，按照国家和自治区有关规定，给予表彰、奖励", .duty⟩
theorem rule_9d83558788e6_8 (e : Evidence) :
    review check_9d83558788e6_8 e = finding check_9d83558788e6_8.role true ↔ e.sameCase = true ∧
    e.identity check_9d83558788e6_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d83558788e6_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d83558788e6_8.office check_9d83558788e6_8.remit = .yes :=
  seen_iff check_9d83558788e6_8 e
example : tests check_9d83558788e6_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第九条（节选）　村民委员会、居民委员会应当设立人民调解委员会，调解辖区内民间纠纷。
机构身份与应办事项记录
-/
def check_9d83558788e6_9 : Rule :=
  ⟨"村民委员会、居民委员会", "设立人民调解委员会，调解辖区内民间纠纷", .duty⟩
theorem rule_9d83558788e6_9 (e : Evidence) :
    review check_9d83558788e6_9 e = finding check_9d83558788e6_9.role true ↔ e.sameCase = true ∧
    e.identity check_9d83558788e6_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d83558788e6_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d83558788e6_9.office check_9d83558788e6_9.remit = .yes :=
  seen_iff check_9d83558788e6_9 e
example : tests check_9d83558788e6_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第十四条（节选）　县级以上人民政府司法行政部门应当建立人民调解员名册制度，编制辖区内人民调解员名册，报送上一级人民政府司法行政部门，通报所在地基层人民法院，向社会公布公开相关信息。
机构身份与应办事项记录
-/
def check_9d83558788e6_14 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "建立人民调解员名册制度，编制辖区内人民调解员名册，报送上一级人民政府司法行政部门，通报所在地基层人民法院，向社会公布公开相关信息", .duty⟩
theorem rule_9d83558788e6_14 (e : Evidence) :
    review check_9d83558788e6_14 e = finding check_9d83558788e6_14.role true ↔ e.sameCase = true ∧
    e.identity check_9d83558788e6_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d83558788e6_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d83558788e6_14.office check_9d83558788e6_14.remit = .yes :=
  seen_iff check_9d83558788e6_14 e
example : tests check_9d83558788e6_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第十六条（节选）　人民调解委员会应当使用统一规范的名称和人民调解标识，公开人民调解员名单、调解原则、工作纪律等信息，接受群众监督。
机构身份与应办事项记录
-/
def check_9d83558788e6_16 : Rule :=
  ⟨"人民调解委员会", "使用统一规范的名称和人民调解标识，公开人民调解员名单、调解原则、工作纪律等信息，接受群众监督", .duty⟩
theorem rule_9d83558788e6_16 (e : Evidence) :
    review check_9d83558788e6_16 e = finding check_9d83558788e6_16.role true ↔ e.sameCase = true ∧
    e.identity check_9d83558788e6_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d83558788e6_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d83558788e6_16.office check_9d83558788e6_16.remit = .yes :=
  seen_iff check_9d83558788e6_16 e
example : tests check_9d83558788e6_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第十八条（节选）　人民调解委员会应当建立健全岗位责任制、业务登记、统计和档案管理、学习培训、考评、奖惩等各项人民调解管理及业务工作制度。
机构身份与应办事项记录
-/
def check_9d83558788e6_18 : Rule :=
  ⟨"人民调解委员会", "建立健全岗位责任制、业务登记、统计和档案管理、学习培训、考评、奖惩等各项人民调解管理及业务工作制度", .duty⟩
theorem rule_9d83558788e6_18 (e : Evidence) :
    review check_9d83558788e6_18 e = finding check_9d83558788e6_18.role true ↔ e.sameCase = true ∧
    e.identity check_9d83558788e6_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d83558788e6_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d83558788e6_18.office check_9d83558788e6_18.remit = .yes :=
  seen_iff check_9d83558788e6_18 e
example : tests check_9d83558788e6_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第十九条（节选）　各级人民政府应当鼓励和支持人民调解委员会配备专职人民调解员。
机构身份与应办事项记录
-/
def check_9d83558788e6_19 : Rule :=
  ⟨"各级人民政府", "鼓励和支持人民调解委员会配备专职人民调解员", .duty⟩
theorem rule_9d83558788e6_19 (e : Evidence) :
    review check_9d83558788e6_19 e = finding check_9d83558788e6_19.role true ↔ e.sameCase = true ∧
    e.identity check_9d83558788e6_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d83558788e6_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d83558788e6_19.office check_9d83558788e6_19.remit = .yes :=
  seen_iff check_9d83558788e6_19 e
example : tests check_9d83558788e6_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第三十三条（节选）　人民调解委员会应当对人民调解协议履行情况适时进行回访，并填写回访记录。
机构身份与应办事项记录
-/
def check_9d83558788e6_33 : Rule :=
  ⟨"人民调解委员会", "对人民调解协议履行情况适时进行回访，并填写回访记录", .duty⟩
theorem rule_9d83558788e6_33 (e : Evidence) :
    review check_9d83558788e6_33 e = finding check_9d83558788e6_33.role true ↔ e.sameCase = true ∧
    e.identity check_9d83558788e6_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d83558788e6_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d83558788e6_33.office check_9d83558788e6_33.remit = .yes :=
  seen_iff check_9d83558788e6_33 e
example : tests check_9d83558788e6_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第三十六条（节选）　司法行政部门应当坚持分级负责，以县（市、区）为主，对新任人民调解员进行岗前培训。
机构身份与应办事项记录
-/
def check_9d83558788e6_36 : Rule :=
  ⟨"司法行政部门", "坚持分级负责，以县（市、区）为主，对新任人民调解员进行岗前培训", .duty⟩
theorem rule_9d83558788e6_36 (e : Evidence) :
    review check_9d83558788e6_36 e = finding check_9d83558788e6_36.role true ↔ e.sameCase = true ∧
    e.identity check_9d83558788e6_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d83558788e6_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d83558788e6_36.office check_9d83558788e6_36.remit = .yes :=
  seen_iff check_9d83558788e6_36 e
example : tests check_9d83558788e6_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第三十八条（节选）　人民调解委员会的设立单位、特定行业和专业领域主管部门应当加强对所在地、所属行业性、专业性人民调解委员会的管理和监督，配合司法行政部门和基层人民法院做好人民调解工作。
机构身份与应办事项记录
-/
def check_9d83558788e6_38 : Rule :=
  ⟨"人民调解委员会的设立单位、特定行业和专业领域主管部门", "加强对所在地、所属行业性、专业性人民调解委员会的管理和监督，配合司法行政部门和基层人民法院做好人民调解工作", .duty⟩
theorem rule_9d83558788e6_38 (e : Evidence) :
    review check_9d83558788e6_38 e = finding check_9d83558788e6_38.role true ↔ e.sameCase = true ∧
    e.identity check_9d83558788e6_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d83558788e6_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d83558788e6_38.office check_9d83558788e6_38.remit = .yes :=
  seen_iff check_9d83558788e6_38 e
example : tests check_9d83558788e6_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第四十条（节选）　县级以上人民政府应当将人民调解服务事项纳入政府购买服务指导性目录。
机构身份与应办事项记录
-/
def check_9d83558788e6_40 : Rule :=
  ⟨"县级以上人民政府", "将人民调解服务事项纳入政府购买服务指导性目录", .duty⟩
theorem rule_9d83558788e6_40 (e : Evidence) :
    review check_9d83558788e6_40 e = finding check_9d83558788e6_40.role true ↔ e.sameCase = true ∧
    e.identity check_9d83558788e6_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d83558788e6_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d83558788e6_40.office check_9d83558788e6_40.remit = .yes :=
  seen_iff check_9d83558788e6_40 e
example : tests check_9d83558788e6_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第四十三条（节选）　司法行政部门应当加强人民调解工作信息化、智能化建设，指导和推动人民调解委员会加强人民调解工作信息化、智能化应用，提高服务质量和效率。
机构身份与应办事项记录
-/
def check_9d83558788e6_43 : Rule :=
  ⟨"司法行政部门", "加强人民调解工作信息化、智能化建设，指导和推动人民调解委员会加强人民调解工作信息化、智能化应用，提高服务质量和效率", .duty⟩
theorem rule_9d83558788e6_43 (e : Evidence) :
    review check_9d83558788e6_43 e = finding check_9d83558788e6_43.role true ↔ e.sameCase = true ∧
    e.identity check_9d83558788e6_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d83558788e6_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d83558788e6_43.office check_9d83558788e6_43.remit = .yes :=
  seen_iff check_9d83558788e6_43 e
example : tests check_9d83558788e6_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第四条（节选）　各级人民政府应当加强对优化营商环境工作的组织领导，制定完善优化营商环境的政策措施，建立健全优化营商环境工作相关机制，及时协调解决工作中的重大问题。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_4 : Rule :=
  ⟨"各级人民政府", "加强对优化营商环境工作的组织领导，制定完善优化营商环境的政策措施，建立健全优化营商环境工作相关机制，及时协调解决工作中的重大问题", .duty⟩
theorem rule_a23cba3fdac8_4 (e : Evidence) :
    review check_a23cba3fdac8_4 e = finding check_a23cba3fdac8_4.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_4.office check_a23cba3fdac8_4.remit = .yes :=
  seen_iff check_a23cba3fdac8_4 e
example : tests check_a23cba3fdac8_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第五条（节选）　州、市（地）、县（市、区）人民政府（行政公署）确定的工作部门负责本行政区域内优化营商环境工作。
机构身份与职责记录
-/
def check_a23cba3fdac8_5 : Rule :=
  ⟨"州、市（地）、县（市、区）人民政府（行政公署）确定的工作部门", "本行政区域内优化营商环境工作", .responsible⟩
theorem rule_a23cba3fdac8_5 (e : Evidence) :
    review check_a23cba3fdac8_5 e = finding check_a23cba3fdac8_5.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_5.office check_a23cba3fdac8_5.remit = .yes :=
  seen_iff check_a23cba3fdac8_5 e
example : tests check_a23cba3fdac8_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第七条（节选）　各级人民政府及有关部门应当根据营商环境评价结果，及时调整、完善优化营商环境的政策措施。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_7 : Rule :=
  ⟨"各级人民政府及有关部门", "根据营商环境评价结果，及时调整、完善优化营商环境的政策措施", .duty⟩
theorem rule_a23cba3fdac8_7 (e : Evidence) :
    review check_a23cba3fdac8_7 e = finding check_a23cba3fdac8_7.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_7.office check_a23cba3fdac8_7.remit = .yes :=
  seen_iff check_a23cba3fdac8_7 e
example : tests check_a23cba3fdac8_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第九条（节选）　县级以上人民代表大会常务委员会应当采取听取和审议工作报告、执法检查、专题询问、规范性文件备案审查等方式，对优化营商环境工作进行监督。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_9 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "采取听取和审议工作报告、执法检查、专题询问、规范性文件备案审查等方式，对优化营商环境工作进行监督", .duty⟩
theorem rule_a23cba3fdac8_9 (e : Evidence) :
    review check_a23cba3fdac8_9 e = finding check_a23cba3fdac8_9.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_9.office check_a23cba3fdac8_9.remit = .yes :=
  seen_iff check_a23cba3fdac8_9 e
example : tests check_a23cba3fdac8_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第十条（节选）　各级人民政府及有关部门应当加强优化营商环境法律法规和政策文件、典型经验成果的宣传，营造良好的营商环境舆论氛围。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_10 : Rule :=
  ⟨"各级人民政府及有关部门", "加强优化营商环境法律法规和政策文件、典型经验成果的宣传，营造良好的营商环境舆论氛围", .duty⟩
theorem rule_a23cba3fdac8_10 (e : Evidence) :
    review check_a23cba3fdac8_10 e = finding check_a23cba3fdac8_10.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_10.office check_a23cba3fdac8_10.remit = .yes :=
  seen_iff check_a23cba3fdac8_10 e
example : tests check_a23cba3fdac8_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第十一条（节选）　各级人民政府及有关部门应当落实全国统一的市场准入负面清单制度，及时排查、清理或者废除市场准入不合理限制和隐性壁垒。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_11 : Rule :=
  ⟨"各级人民政府及有关部门", "落实全国统一的市场准入负面清单制度，及时排查、清理或者废除市场准入不合理限制和隐性壁垒", .duty⟩
theorem rule_a23cba3fdac8_11 (e : Evidence) :
    review check_a23cba3fdac8_11 e = finding check_a23cba3fdac8_11.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_11.office check_a23cba3fdac8_11.remit = .yes :=
  seen_iff check_a23cba3fdac8_11 e
example : tests check_a23cba3fdac8_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第十二条（节选）　县级以上人民政府应当建立健全公平竞争审查工作机制，有效预防和制止市场经济活动中的垄断行为、不正当竞争行为以及滥用行政权力排除、限制竞争的行为，维护公平竞争的市场环境。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_12 : Rule :=
  ⟨"县级以上人民政府", "建立健全公平竞争审查工作机制，有效预防和制止市场经济活动中的垄断行为、不正当竞争行为以及滥用行政权力排除、限制竞争的行为，维护公平竞争的市场环境", .duty⟩
theorem rule_a23cba3fdac8_12 (e : Evidence) :
    review check_a23cba3fdac8_12 e = finding check_a23cba3fdac8_12.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_12.office check_a23cba3fdac8_12.remit = .yes :=
  seen_iff check_a23cba3fdac8_12 e
example : tests check_a23cba3fdac8_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第二十一条（节选）　工商业联合会应当发挥联系民营经济的桥梁纽带作用，反映企业诉求，助力优化营商环境。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_21 : Rule :=
  ⟨"工商业联合会", "发挥联系民营经济的桥梁纽带作用，反映企业诉求，助力优化营商环境", .duty⟩
theorem rule_a23cba3fdac8_21 (e : Evidence) :
    review check_a23cba3fdac8_21 e = finding check_a23cba3fdac8_21.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_21.office check_a23cba3fdac8_21.remit = .yes :=
  seen_iff check_a23cba3fdac8_21 e
example : tests check_a23cba3fdac8_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第二十三条（节选）　各级人民政府及有关部门应当加快推进数字政府建设，推动互联网、大数据、区块链、人工智能等现代信息技术在政务服务领域的应用，创新管理和服务方式，为经营主体提供规范、便利、高效的政务服务。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_23 : Rule :=
  ⟨"各级人民政府及有关部门", "加快推进数字政府建设，推动互联网、大数据、区块链、人工智能等现代信息技术在政务服务领域的应用，创新管理和服务方式，为经营主体提供规范、便利、高效的政务服务", .duty⟩
theorem rule_a23cba3fdac8_23 (e : Evidence) :
    review check_a23cba3fdac8_23 e = finding check_a23cba3fdac8_23.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_23.office check_a23cba3fdac8_23.remit = .yes :=
  seen_iff check_a23cba3fdac8_23 e
example : tests check_a23cba3fdac8_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第二十四条（节选）　各级人民政府及有关部门应当依托自治区一体化政务服务平台，通过系统联通、数据共享、并联审批等方式，实现服务事项跨部门协同办理、关联事项集成办理、容缺事项承诺办理、异地事项跨域办理、政策服务精准办理，推动高效办成一件事。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_24 : Rule :=
  ⟨"各级人民政府及有关部门", "依托自治区一体化政务服务平台，通过系统联通、数据共享、并联审批等方式，实现服务事项跨部门协同办理、关联事项集成办理、容缺事项承诺办理、异地事项跨域办理、政策服务精准办理，推动高效办成一件事", .duty⟩
theorem rule_a23cba3fdac8_24 (e : Evidence) :
    review check_a23cba3fdac8_24 e = finding check_a23cba3fdac8_24.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_24.office check_a23cba3fdac8_24.remit = .yes :=
  seen_iff check_a23cba3fdac8_24 e
example : tests check_a23cba3fdac8_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第二十六条（节选）　县级以上人民政府有关部门应当按照国家有关规定制定综合性涉企收费目录清单（含涉企行政事业性收费、政府性基金、涉企保证金、经营服务性收费等收费项目），实现部门涉企收费一张目录清单。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_26 : Rule :=
  ⟨"县级以上人民政府有关部门", "按照国家有关规定制定综合性涉企收费目录清单（含涉企行政事业性收费、政府性基金、涉企保证金、经营服务性收费等收费项目），实现部门涉企收费一张目录清单", .duty⟩
theorem rule_a23cba3fdac8_26 (e : Evidence) :
    review check_a23cba3fdac8_26 e = finding check_a23cba3fdac8_26.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_26.office check_a23cba3fdac8_26.remit = .yes :=
  seen_iff check_a23cba3fdac8_26 e
example : tests check_a23cba3fdac8_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第二十七条（节选）　税务机关应当开展涉企税费政策宣传和风险提醒，保障经营主体依法享受减税、免税、退税等有关税收优惠。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_27 : Rule :=
  ⟨"税务机关", "开展涉企税费政策宣传和风险提醒，保障经营主体依法享受减税、免税、退税等有关税收优惠", .duty⟩
theorem rule_a23cba3fdac8_27 (e : Evidence) :
    review check_a23cba3fdac8_27 e = finding check_a23cba3fdac8_27.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_27.office check_a23cba3fdac8_27.remit = .yes :=
  seen_iff check_a23cba3fdac8_27 e
example : tests check_a23cba3fdac8_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第二十八条（节选）　各级人民政府及有关部门应当按照国家有关规定深化政务信用建设，开展政务诚信评价，健全政府诚信履约机制，履行向经营主体依法作出的承诺、订立的各类合同。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_28 : Rule :=
  ⟨"各级人民政府及有关部门", "按照国家有关规定深化政务信用建设，开展政务诚信评价，健全政府诚信履约机制，履行向经营主体依法作出的承诺、订立的各类合同", .duty⟩
theorem rule_a23cba3fdac8_28 (e : Evidence) :
    review check_a23cba3fdac8_28 e = finding check_a23cba3fdac8_28.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_28.office check_a23cba3fdac8_28.remit = .yes :=
  seen_iff check_a23cba3fdac8_28 e
example : tests check_a23cba3fdac8_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第三十二条（节选）　各级人民政府及有关部门应当完善防范化解和清偿拖欠账款长效机制，健全拖欠账款清理与审计、巡视巡察等制度的常态化对接机制。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_32 : Rule :=
  ⟨"各级人民政府及有关部门", "完善防范化解和清偿拖欠账款长效机制，健全拖欠账款清理与审计、巡视巡察等制度的常态化对接机制", .duty⟩
theorem rule_a23cba3fdac8_32 (e : Evidence) :
    review check_a23cba3fdac8_32 e = finding check_a23cba3fdac8_32.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_32.office check_a23cba3fdac8_32.remit = .yes :=
  seen_iff check_a23cba3fdac8_32 e
example : tests check_a23cba3fdac8_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第三十四条（节选）　县级以上人民政府应当统筹新增和存量建设用地，科学制定建设用地供应计划，保障重大建设项目用地需求。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_34 : Rule :=
  ⟨"县级以上人民政府", "统筹新增和存量建设用地，科学制定建设用地供应计划，保障重大建设项目用地需求", .duty⟩
theorem rule_a23cba3fdac8_34 (e : Evidence) :
    review check_a23cba3fdac8_34 e = finding check_a23cba3fdac8_34.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_34.office check_a23cba3fdac8_34.remit = .yes :=
  seen_iff check_a23cba3fdac8_34 e
example : tests check_a23cba3fdac8_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第三十六条（节选）　县级以上人民政府及有关部门应当健全政府性融资担保机构体系，完善融资担保风险补偿机制，加大对中小微企业和科技型、创新型企业的支持力度。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_36 : Rule :=
  ⟨"县级以上人民政府及有关部门", "健全政府性融资担保机构体系，完善融资担保风险补偿机制，加大对中小微企业和科技型、创新型企业的支持力度", .duty⟩
theorem rule_a23cba3fdac8_36 (e : Evidence) :
    review check_a23cba3fdac8_36 e = finding check_a23cba3fdac8_36.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_36.office check_a23cba3fdac8_36.remit = .yes :=
  seen_iff check_a23cba3fdac8_36 e
example : tests check_a23cba3fdac8_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第三十八条（节选）　县级以上人民政府科学技术部门应当会同工业和信息化、教育、发展改革等部门健全科技创新激励机制，完善支持经营主体技术创新的扶持政策和激励措施，统筹安排科技创新资金。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_38 : Rule :=
  ⟨"县级以上人民政府科学技术部门", "会同工业和信息化、教育、发展改革等部门健全科技创新激励机制，完善支持经营主体技术创新的扶持政策和激励措施，统筹安排科技创新资金", .duty⟩
theorem rule_a23cba3fdac8_38 (e : Evidence) :
    review check_a23cba3fdac8_38 e = finding check_a23cba3fdac8_38.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_38.office check_a23cba3fdac8_38.remit = .yes :=
  seen_iff check_a23cba3fdac8_38 e
example : tests check_a23cba3fdac8_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第四十条（节选）　供水、供电、供气、供热、排水与污水处理、通信、邮政和有线电视等公用企业事业单位应当公开服务标准、资费标准等信息，简化报装手续、优化办理流程、推进集成办理，为经营主体提供安全、便捷、稳定和价格合理的服务。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_40 : Rule :=
  ⟨"供水、供电、供气、供热、排水与污水处理、通信、邮政和有线电视等公用企业事业单位", "公开服务标准、资费标准等信息，简化报装手续、优化办理流程、推进集成办理，为经营主体提供安全、便捷、稳定和价格合理的服务", .duty⟩
theorem rule_a23cba3fdac8_40 (e : Evidence) :
    review check_a23cba3fdac8_40 e = finding check_a23cba3fdac8_40.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_40.office check_a23cba3fdac8_40.remit = .yes :=
  seen_iff check_a23cba3fdac8_40 e
example : tests check_a23cba3fdac8_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第四十一条（节选）　县级以上人民政府应当推进高水平对外开放，促进外商投资，保护外商投资合法权益，深化与共建“一带一路”国家在基础设施互联互通、经贸、金融、知识产权等领域的合作，实现内引外联、双向开放、互利共赢。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_41 : Rule :=
  ⟨"县级以上人民政府", "推进高水平对外开放，促进外商投资，保护外商投资合法权益，深化与共建“一带一路”国家在基础设施互联互通、经贸、金融、知识产权等领域的合作，实现内引外联、双向开放、互利共赢", .duty⟩
theorem rule_a23cba3fdac8_41 (e : Evidence) :
    review check_a23cba3fdac8_41 e = finding check_a23cba3fdac8_41.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_41.office check_a23cba3fdac8_41.remit = .yes :=
  seen_iff check_a23cba3fdac8_41 e
example : tests check_a23cba3fdac8_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第四十三条（节选）　各级人民政府及有关部门应当采取措施，支持符合条件的外国投资者在自治区设立投资性公司、地区总部、研发中心、结算中心。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_43 : Rule :=
  ⟨"各级人民政府及有关部门", "采取措施，支持符合条件的外国投资者在自治区设立投资性公司、地区总部、研发中心、结算中心", .duty⟩
theorem rule_a23cba3fdac8_43 (e : Evidence) :
    review check_a23cba3fdac8_43 e = finding check_a23cba3fdac8_43.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_43.office check_a23cba3fdac8_43.remit = .yes :=
  seen_iff check_a23cba3fdac8_43 e
example : tests check_a23cba3fdac8_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第四十五条（节选）　县级以上人民政府商务、发展改革等部门应当健全外商投资服务和管理体系，及时协调、解决外商投资促进、保护和管理工作中的重大问题。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_45 : Rule :=
  ⟨"县级以上人民政府商务、发展改革等部门", "健全外商投资服务和管理体系，及时协调、解决外商投资促进、保护和管理工作中的重大问题", .duty⟩
theorem rule_a23cba3fdac8_45 (e : Evidence) :
    review check_a23cba3fdac8_45 e = finding check_a23cba3fdac8_45.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_45.office check_a23cba3fdac8_45.remit = .yes :=
  seen_iff check_a23cba3fdac8_45 e
example : tests check_a23cba3fdac8_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第五十一条（节选）　行政机关应当建立以信用为基础的新型监管机制。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_51 : Rule :=
  ⟨"行政机关", "建立以信用为基础的新型监管机制", .duty⟩
theorem rule_a23cba3fdac8_51 (e : Evidence) :
    review check_a23cba3fdac8_51 e = finding check_a23cba3fdac8_51.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_51.office check_a23cba3fdac8_51.remit = .yes :=
  seen_iff check_a23cba3fdac8_51 e
example : tests check_a23cba3fdac8_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第五十四条（节选）　行政机关、司法机关应当根据“谁认定、谁修复”原则，建立统一规范、协同共享、科学高效的信用修复机制，按照国家信用修复相关规定，优化内部流程，压缩办理时限。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_54 : Rule :=
  ⟨"行政机关、司法机关", "根据“谁认定、谁修复”原则，建立统一规范、协同共享、科学高效的信用修复机制，按照国家信用修复相关规定，优化内部流程，压缩办理时限", .duty⟩
theorem rule_a23cba3fdac8_54 (e : Evidence) :
    review check_a23cba3fdac8_54 e = finding check_a23cba3fdac8_54.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_54.office check_a23cba3fdac8_54.remit = .yes :=
  seen_iff check_a23cba3fdac8_54 e
example : tests check_a23cba3fdac8_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第五十五条（节选）　县级以上人民政府市场监督管理等部门应当会同司法机关完善知识产权保护体系，建立知识产权快速协同保护机制，健全知识产权纠纷多元化解决和维权援助机制，推动知识产权行政保护和司法保护相衔接，加强知识产权跨区域执法协作。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_55 : Rule :=
  ⟨"县级以上人民政府市场监督管理等部门", "会同司法机关完善知识产权保护体系，建立知识产权快速协同保护机制，健全知识产权纠纷多元化解决和维权援助机制，推动知识产权行政保护和司法保护相衔接，加强知识产权跨区域执法协作", .duty⟩
theorem rule_a23cba3fdac8_55 (e : Evidence) :
    review check_a23cba3fdac8_55 e = finding check_a23cba3fdac8_55.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_55.office check_a23cba3fdac8_55.remit = .yes :=
  seen_iff check_a23cba3fdac8_55 e
example : tests check_a23cba3fdac8_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第五十六条（节选）　县级以上人民政府、人民法院应当建立健全企业破产工作协调联动机制，构建政府主导风险管控与事务协调、法院主导司法程序的一体化处置模式，支持具备破产条件的企业及时重整、和解或者破产清算，统筹协调解决企业破产过程中涉及的职工安置、资产处置、信用修复、风险防范、注销登记、涉税事项处理等问题，保护债权人和债务人的合法权益，降低破产成本，提高破产效率。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_56 : Rule :=
  ⟨"县级以上人民政府、人民法院", "建立健全企业破产工作协调联动机制，构建政府主导风险管控与事务协调、法院主导司法程序的一体化处置模式，支持具备破产条件的企业及时重整、和解或者破产清算，统筹协调解决企业破产过程中涉及的职工安置、资产处置、信用修复、风险防范、注销登记、涉税事项处理等问题，保护债权人和债务人的合法权益，降低破产成本，提高破产效率", .duty⟩
theorem rule_a23cba3fdac8_56 (e : Evidence) :
    review check_a23cba3fdac8_56 e = finding check_a23cba3fdac8_56.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_56.office check_a23cba3fdac8_56.remit = .yes :=
  seen_iff check_a23cba3fdac8_56 e
example : tests check_a23cba3fdac8_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第六十一条（节选）　县级以上人民政府司法行政部门应当会同有关部门整合律师、公证、司法鉴定、调解和仲裁等公共法律服务资源，全面提升公共法律服务能力和水平，为优化营商环境提供全方位、全周期法律服务。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_61 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "会同有关部门整合律师、公证、司法鉴定、调解和仲裁等公共法律服务资源，全面提升公共法律服务能力和水平，为优化营商环境提供全方位、全周期法律服务", .duty⟩
theorem rule_a23cba3fdac8_61 (e : Evidence) :
    review check_a23cba3fdac8_61 e = finding check_a23cba3fdac8_61.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_61.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_61.office check_a23cba3fdac8_61.remit = .yes :=
  seen_iff check_a23cba3fdac8_61 e
example : tests check_a23cba3fdac8_61 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第六十二条（节选）　县级以上人民政府及有关部门、司法机关应当建立健全和解、调解、行政裁决、行政复议、仲裁和诉讼等有机衔接、协调联动的多元化纠纷解决机制，及时有效预防和化解经营主体矛盾纠纷。
机构身份与应办事项记录
-/
def check_a23cba3fdac8_62 : Rule :=
  ⟨"县级以上人民政府及有关部门、司法机关", "建立健全和解、调解、行政裁决、行政复议、仲裁和诉讼等有机衔接、协调联动的多元化纠纷解决机制，及时有效预防和化解经营主体矛盾纠纷", .duty⟩
theorem rule_a23cba3fdac8_62 (e : Evidence) :
    review check_a23cba3fdac8_62 e = finding check_a23cba3fdac8_62.role true ↔ e.sameCase = true ∧
    e.identity check_a23cba3fdac8_62.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a23cba3fdac8_62.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a23cba3fdac8_62.office check_a23cba3fdac8_62.remit = .yes :=
  seen_iff check_a23cba3fdac8_62 e
example : tests check_a23cba3fdac8_62 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第四条（节选）　各级人民政府应当加强对体育工作的领导，将体育事业纳入本地区国民经济和社会发展总体规划，并作为当地精神文明建设的重要内容。
机构身份与应办事项记录
-/
def check_bd907d978046_4 : Rule :=
  ⟨"各级人民政府", "加强对体育工作的领导，将体育事业纳入本地区国民经济和社会发展总体规划，并作为当地精神文明建设的重要内容", .duty⟩
theorem rule_bd907d978046_4 (e : Evidence) :
    review check_bd907d978046_4 e = finding check_bd907d978046_4.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_4.office check_bd907d978046_4.remit = .yes :=
  seen_iff check_bd907d978046_4 e
example : tests check_bd907d978046_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第五条（节选）　各级人民政府应当对为体育事业做出突出贡献的单位和个人予以表彰和奖励。
机构身份与应办事项记录
-/
def check_bd907d978046_5 : Rule :=
  ⟨"各级人民政府", "对为体育事业做出突出贡献的单位和个人予以表彰和奖励", .duty⟩
theorem rule_bd907d978046_5 (e : Evidence) :
    review check_bd907d978046_5 e = finding check_bd907d978046_5.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_5.office check_bd907d978046_5.remit = .yes :=
  seen_iff check_bd907d978046_5 e
example : tests check_bd907d978046_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第七条（节选）　街道办事处、乡（镇）人民政府应当配备专职或者兼职人员，负责做好本辖区的体育工作。
机构身份与应办事项记录
-/
def check_bd907d978046_7 : Rule :=
  ⟨"街道办事处、乡（镇）人民政府", "配备专职或者兼职人员，负责做好本辖区的体育工作", .duty⟩
theorem rule_bd907d978046_7 (e : Evidence) :
    review check_bd907d978046_7 e = finding check_bd907d978046_7.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_7.office check_bd907d978046_7.remit = .yes :=
  seen_iff check_bd907d978046_7 e
example : tests check_bd907d978046_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第八条（节选）　各级人民政府应当组织实施《全民健身计划纲要》，普及体育健身知识，推广科学的健身方法，引导、鼓励公民参与全民健身活动，提高身体素质和健康水平。
机构身份与应办事项记录
-/
def check_bd907d978046_8 : Rule :=
  ⟨"各级人民政府", "组织实施《全民健身计划纲要》，普及体育健身知识，推广科学的健身方法，引导、鼓励公民参与全民健身活动，提高身体素质和健康水平", .duty⟩
theorem rule_bd907d978046_8 (e : Evidence) :
    review check_bd907d978046_8 e = finding check_bd907d978046_8.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_8.office check_bd907d978046_8.remit = .yes :=
  seen_iff check_bd907d978046_8 e
example : tests check_bd907d978046_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第十一条（节选）　街道办事处和乡（镇）人民政府应当组织群众开展适合城市社区和农牧区特点的体育活动，加强对群众性体育和健身活动的宣传、管理、指导。
机构身份与应办事项记录
-/
def check_bd907d978046_11 : Rule :=
  ⟨"街道办事处和乡（镇）人民政府", "组织群众开展适合城市社区和农牧区特点的体育活动，加强对群众性体育和健身活动的宣传、管理、指导", .duty⟩
theorem rule_bd907d978046_11 (e : Evidence) :
    review check_bd907d978046_11 e = finding check_bd907d978046_11.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_11.office check_bd907d978046_11.remit = .yes :=
  seen_iff check_bd907d978046_11 e
example : tests check_bd907d978046_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第十二条（节选）　国家机关、企事业单位和其他组织应当为职工参加体育健身活动提供必要的条件，组织开展工前操、工间操、群众体育竞赛或者其他形式的体育健身活动。
机构身份与应办事项记录
-/
def check_bd907d978046_12 : Rule :=
  ⟨"国家机关、企事业单位和其他组织", "为职工参加体育健身活动提供必要的条件，组织开展工前操、工间操、群众体育竞赛或者其他形式的体育健身活动", .duty⟩
theorem rule_bd907d978046_12 (e : Evidence) :
    review check_bd907d978046_12 e = finding check_bd907d978046_12.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_12.office check_bd907d978046_12.remit = .yes :=
  seen_iff check_bd907d978046_12 e
example : tests check_bd907d978046_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第十三条（节选）　县级以上人民政府体育行政部门应当根据国家有关规定，加强对社会体育指导员工作的指导，建立健全社会体育指导员管理制度。
机构身份与应办事项记录
-/
def check_bd907d978046_13 : Rule :=
  ⟨"县级以上人民政府体育行政部门", "根据国家有关规定，加强对社会体育指导员工作的指导，建立健全社会体育指导员管理制度", .duty⟩
theorem rule_bd907d978046_13 (e : Evidence) :
    review check_bd907d978046_13 e = finding check_bd907d978046_13.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_13.office check_bd907d978046_13.remit = .yes :=
  seen_iff check_bd907d978046_13 e
example : tests check_bd907d978046_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第十五条（节选）　县级以上人民政府教育行政部门应当对学校体育及体育课程设置和体育场地、设施、器材的配置、使用、维护以及体育活动开展情况进行监督管理。
机构身份与应办事项记录
-/
def check_bd907d978046_15 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "对学校体育及体育课程设置和体育场地、设施、器材的配置、使用、维护以及体育活动开展情况进行监督管理", .duty⟩
theorem rule_bd907d978046_15 (e : Evidence) :
    review check_bd907d978046_15 e = finding check_bd907d978046_15.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_15.office check_bd907d978046_15.remit = .yes :=
  seen_iff check_bd907d978046_15 e
example : tests check_bd907d978046_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第十九条（节选）　县级以上人民政府应当组织实施《奥运争光计划纲要》，采取措施提高体育运动竞技水平，促进竞技体育的发展。
机构身份与应办事项记录
-/
def check_bd907d978046_19 : Rule :=
  ⟨"县级以上人民政府", "组织实施《奥运争光计划纲要》，采取措施提高体育运动竞技水平，促进竞技体育的发展", .duty⟩
theorem rule_bd907d978046_19 (e : Evidence) :
    review check_bd907d978046_19 e = finding check_bd907d978046_19.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_19.office check_bd907d978046_19.remit = .yes :=
  seen_iff check_bd907d978046_19 e
example : tests check_bd907d978046_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第二十六条（节选）　县级以上人民政府应当贯彻实施《体育产业发展纲要》，结合本地实际培育体育市场，保障和扶持体育产业的健康发展。
机构身份与应办事项记录
-/
def check_bd907d978046_26 : Rule :=
  ⟨"县级以上人民政府", "贯彻实施《体育产业发展纲要》，结合本地实际培育体育市场，保障和扶持体育产业的健康发展", .duty⟩
theorem rule_bd907d978046_26 (e : Evidence) :
    review check_bd907d978046_26 e = finding check_bd907d978046_26.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_26.office check_bd907d978046_26.remit = .yes :=
  seen_iff check_bd907d978046_26 e
example : tests check_bd907d978046_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第三十条（节选）　县级以上人民政府体育行政部门应当完善体育经营活动监督管理制度，维护体育经营者和消费者的合法权益。
机构身份与应办事项记录
-/
def check_bd907d978046_30 : Rule :=
  ⟨"县级以上人民政府体育行政部门", "完善体育经营活动监督管理制度，维护体育经营者和消费者的合法权益", .duty⟩
theorem rule_bd907d978046_30 (e : Evidence) :
    review check_bd907d978046_30 e = finding check_bd907d978046_30.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_30.office check_bd907d978046_30.remit = .yes :=
  seen_iff check_bd907d978046_30 e
example : tests check_bd907d978046_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第三十一条（节选）　县级以上人民政府应当将体育事业经费、体育基本建设资金列入本级财政预算和基本建设投资计划，并逐步增加对体育事业的投入。
机构身份与应办事项记录
-/
def check_bd907d978046_31 : Rule :=
  ⟨"县级以上人民政府", "将体育事业经费、体育基本建设资金列入本级财政预算和基本建设投资计划，并逐步增加对体育事业的投入", .duty⟩
theorem rule_bd907d978046_31 (e : Evidence) :
    review check_bd907d978046_31 e = finding check_bd907d978046_31.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_31.office check_bd907d978046_31.remit = .yes :=
  seen_iff check_bd907d978046_31 e
example : tests check_bd907d978046_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第三十二条（节选）　县级以上人民政府应当按照国家对城市公共体育设施用地定额指标的规定，将城市公共体育设施建设纳入城镇建设规划和土地利用总体规划，合理布局，统一安排。
机构身份与应办事项记录
-/
def check_bd907d978046_32 : Rule :=
  ⟨"县级以上人民政府", "按照国家对城市公共体育设施用地定额指标的规定，将城市公共体育设施建设纳入城镇建设规划和土地利用总体规划，合理布局，统一安排", .duty⟩
theorem rule_bd907d978046_32 (e : Evidence) :
    review check_bd907d978046_32 e = finding check_bd907d978046_32.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_32.office check_bd907d978046_32.remit = .yes :=
  seen_iff check_bd907d978046_32 e
example : tests check_bd907d978046_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第三十三条（节选）　县级以上人民政府应当根据本地区经济发展水平和人口总量，兴建相应的综合性体育场馆和体育设施，满足当地举办综合性运动会的需要。
机构身份与应办事项记录
-/
def check_bd907d978046_33 : Rule :=
  ⟨"县级以上人民政府", "根据本地区经济发展水平和人口总量，兴建相应的综合性体育场馆和体育设施，满足当地举办综合性运动会的需要", .duty⟩
theorem rule_bd907d978046_33 (e : Evidence) :
    review check_bd907d978046_33 e = finding check_bd907d978046_33.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_33.office check_bd907d978046_33.remit = .yes :=
  seen_iff check_bd907d978046_33 e
example : tests check_bd907d978046_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第三十七条（节选）　县级以上人民政府体育行政部门应当加强体育事业资金的管理，专款专用。
机构身份与应办事项记录
-/
def check_bd907d978046_37 : Rule :=
  ⟨"县级以上人民政府体育行政部门", "加强体育事业资金的管理，专款专用", .duty⟩
theorem rule_bd907d978046_37 (e : Evidence) :
    review check_bd907d978046_37 e = finding check_bd907d978046_37.role true ↔ e.sameCase = true ∧
    e.identity check_bd907d978046_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd907d978046_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd907d978046_37.office check_bd907d978046_37.remit = .yes :=
  seen_iff check_bd907d978046_37 e
example : tests check_bd907d978046_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第五条（节选）　各级人民政府应当将政务服务建设纳入本行政区域国民经济和社会发展规划，加强对政务服务工作的组织领导，健全政务服务工作机制，协调、解决政务服务便利化重大问题，保障政务服务便利化工作经费，并将促进政务服务便利化工作纳入绩效考核。
机构身份与应办事项记录
-/
def check_cd4ddf46377b_5 : Rule :=
  ⟨"各级人民政府", "将政务服务建设纳入本行政区域国民经济和社会发展规划，加强对政务服务工作的组织领导，健全政务服务工作机制，协调、解决政务服务便利化重大问题，保障政务服务便利化工作经费，并将促进政务服务便利化工作纳入绩效考核", .duty⟩
theorem rule_cd4ddf46377b_5 (e : Evidence) :
    review check_cd4ddf46377b_5 e = finding check_cd4ddf46377b_5.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_5.office check_cd4ddf46377b_5.remit = .yes :=
  seen_iff check_cd4ddf46377b_5 e
example : tests check_cd4ddf46377b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第六条（节选）　县级以上人民政府确定的政务服务管理机构负责统筹本行政区域内政务服务便利化工作，其他有关部门按照各自职责做好政务服务便利化相关工作。
机构身份与职责记录
-/
def check_cd4ddf46377b_6 : Rule :=
  ⟨"县级以上人民政府确定的政务服务管理机构", "统筹本行政区域内政务服务便利化工作，其他有关部门按照各自职责做好政务服务便利化相关工作", .responsible⟩
theorem rule_cd4ddf46377b_6 (e : Evidence) :
    review check_cd4ddf46377b_6 e = finding check_cd4ddf46377b_6.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_6.office check_cd4ddf46377b_6.remit = .yes :=
  seen_iff check_cd4ddf46377b_6 e
example : tests check_cd4ddf46377b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第七条（节选）　政务服务管理机构和有关单位应当通过门户网站、新闻媒体等多种形式，宣传政务服务便利化法律、法规和政策措施。
机构身份与应办事项记录
-/
def check_cd4ddf46377b_7 : Rule :=
  ⟨"政务服务管理机构和有关单位", "通过门户网站、新闻媒体等多种形式，宣传政务服务便利化法律、法规和政策措施", .duty⟩
theorem rule_cd4ddf46377b_7 (e : Evidence) :
    review check_cd4ddf46377b_7 e = finding check_cd4ddf46377b_7.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_7.office check_cd4ddf46377b_7.remit = .yes :=
  seen_iff check_cd4ddf46377b_7 e
example : tests check_cd4ddf46377b_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第十五条（节选）　县级以上人民政府政务服务管理机构应当会同有关部门，建立健全跨部门、跨区域业务办理协同标准。
机构身份与应办事项记录
-/
def check_cd4ddf46377b_15 : Rule :=
  ⟨"县级以上人民政府政务服务管理机构", "会同有关部门，建立健全跨部门、跨区域业务办理协同标准", .duty⟩
theorem rule_cd4ddf46377b_15 (e : Evidence) :
    review check_cd4ddf46377b_15 e = finding check_cd4ddf46377b_15.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_15.office check_cd4ddf46377b_15.remit = .yes :=
  seen_iff check_cd4ddf46377b_15 e
example : tests check_cd4ddf46377b_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第二十条（节选）　上级行政机关不得要求申请人重复提交申请材料。
机构身份与禁止事项记录
-/
def check_cd4ddf46377b_20 : Rule :=
  ⟨"上级行政机关", "要求申请人重复提交申请材料", .prohibition⟩
theorem rule_cd4ddf46377b_20 (e : Evidence) :
    review check_cd4ddf46377b_20 e = finding check_cd4ddf46377b_20.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_20.office check_cd4ddf46377b_20.remit = .yes :=
  seen_iff check_cd4ddf46377b_20 e
example : tests check_cd4ddf46377b_20 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第二十三条（节选）　县级以上人民政府应当加强政务服务大厅的统一规划和标准化建设。
机构身份与应办事项记录
-/
def check_cd4ddf46377b_23 : Rule :=
  ⟨"县级以上人民政府", "加强政务服务大厅的统一规划和标准化建设", .duty⟩
theorem rule_cd4ddf46377b_23 (e : Evidence) :
    review check_cd4ddf46377b_23 e = finding check_cd4ddf46377b_23.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_23.office check_cd4ddf46377b_23.remit = .yes :=
  seen_iff check_cd4ddf46377b_23 e
example : tests check_cd4ddf46377b_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第二十四条（节选）　行政机关应当按照应进必进原则，将各类政务服务事项进驻政务服务大厅统一办理。
机构身份与应办事项记录
-/
def check_cd4ddf46377b_24 : Rule :=
  ⟨"行政机关", "按照应进必进原则，将各类政务服务事项进驻政务服务大厅统一办理", .duty⟩
theorem rule_cd4ddf46377b_24 (e : Evidence) :
    review check_cd4ddf46377b_24 e = finding check_cd4ddf46377b_24.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_24.office check_cd4ddf46377b_24.remit = .yes :=
  seen_iff check_cd4ddf46377b_24 e
example : tests check_cd4ddf46377b_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第二十五条（节选）　县级人民政府应当加强乡镇（街道）便民服务中心、村（社区）服务站建设，推进政务服务事项向乡镇（街道）、村（社区）延伸。
机构身份与应办事项记录
-/
def check_cd4ddf46377b_25 : Rule :=
  ⟨"县级人民政府", "加强乡镇（街道）便民服务中心、村（社区）服务站建设，推进政务服务事项向乡镇（街道）、村（社区）延伸", .duty⟩
theorem rule_cd4ddf46377b_25 (e : Evidence) :
    review check_cd4ddf46377b_25 e = finding check_cd4ddf46377b_25.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_25.office check_cd4ddf46377b_25.remit = .yes :=
  seen_iff check_cd4ddf46377b_25 e
example : tests check_cd4ddf46377b_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第三十条（节选）　行政机关应当将本单位的政务服务系统和数据资源与自治区一体化平台对接，及时采集、管理和维护政务服务数据，推进互联共享，全程交互服务。
机构身份与应办事项记录
-/
def check_cd4ddf46377b_30 : Rule :=
  ⟨"行政机关", "将本单位的政务服务系统和数据资源与自治区一体化平台对接，及时采集、管理和维护政务服务数据，推进互联共享，全程交互服务", .duty⟩
theorem rule_cd4ddf46377b_30 (e : Evidence) :
    review check_cd4ddf46377b_30 e = finding check_cd4ddf46377b_30.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_30.office check_cd4ddf46377b_30.remit = .yes :=
  seen_iff check_cd4ddf46377b_30 e
example : tests check_cd4ddf46377b_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第三十二条（节选）　行政机关应当推进电子印章在政务服务领域的应用。
机构身份与应办事项记录
-/
def check_cd4ddf46377b_32 : Rule :=
  ⟨"行政机关", "推进电子印章在政务服务领域的应用", .duty⟩
theorem rule_cd4ddf46377b_32 (e : Evidence) :
    review check_cd4ddf46377b_32 e = finding check_cd4ddf46377b_32.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_32.office check_cd4ddf46377b_32.remit = .yes :=
  seen_iff check_cd4ddf46377b_32 e
example : tests check_cd4ddf46377b_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第三十三条（节选）　行政机关应当按照国家标准和技术规范制作电子证照，归集并上报电子证照数据，实现政务服务过程中证照信息一次生成、多方复用、互认共享。
机构身份与应办事项记录
-/
def check_cd4ddf46377b_33 : Rule :=
  ⟨"行政机关", "按照国家标准和技术规范制作电子证照，归集并上报电子证照数据，实现政务服务过程中证照信息一次生成、多方复用、互认共享", .duty⟩
theorem rule_cd4ddf46377b_33 (e : Evidence) :
    review check_cd4ddf46377b_33 e = finding check_cd4ddf46377b_33.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_33.office check_cd4ddf46377b_33.remit = .yes :=
  seen_iff check_cd4ddf46377b_33 e
example : tests check_cd4ddf46377b_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第三十五条（节选）　县级以上人民政府政务服务管理机构应当推进政务服务事项集成改革，对内部关联性强、办事频率高的多个事项进行集成整合，优化业务办理流程，并在一体化平台设立集成服务专区，为群众和企业提供便捷服务。
机构身份与应办事项记录
-/
def check_cd4ddf46377b_35 : Rule :=
  ⟨"县级以上人民政府政务服务管理机构", "推进政务服务事项集成改革，对内部关联性强、办事频率高的多个事项进行集成整合，优化业务办理流程，并在一体化平台设立集成服务专区，为群众和企业提供便捷服务", .duty⟩
theorem rule_cd4ddf46377b_35 (e : Evidence) :
    review check_cd4ddf46377b_35 e = finding check_cd4ddf46377b_35.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_35.office check_cd4ddf46377b_35.remit = .yes :=
  seen_iff check_cd4ddf46377b_35 e
example : tests check_cd4ddf46377b_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第三十七条（节选）　行政机关应当按照国家规定推行证明事项和涉企经营许可事项告知承诺制，制定告知承诺事项清单，明确承诺具体内容、要求和违反承诺应承担的法律责任，细化一体化平台办事承诺方式和承诺事项监管措施，及时向社会公布。
机构身份与应办事项记录
-/
def check_cd4ddf46377b_37 : Rule :=
  ⟨"行政机关", "按照国家规定推行证明事项和涉企经营许可事项告知承诺制，制定告知承诺事项清单，明确承诺具体内容、要求和违反承诺应承担的法律责任，细化一体化平台办事承诺方式和承诺事项监管措施，及时向社会公布", .duty⟩
theorem rule_cd4ddf46377b_37 (e : Evidence) :
    review check_cd4ddf46377b_37 e = finding check_cd4ddf46377b_37.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_37.office check_cd4ddf46377b_37.remit = .yes :=
  seen_iff check_cd4ddf46377b_37 e
example : tests check_cd4ddf46377b_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第四十二条（节选）　县级以上人民政府政务服务管理机构应当按照有关规定，建立政务服务好差评制度。
机构身份与应办事项记录
-/
def check_cd4ddf46377b_42 : Rule :=
  ⟨"县级以上人民政府政务服务管理机构", "按照有关规定，建立政务服务好差评制度", .duty⟩
theorem rule_cd4ddf46377b_42 (e : Evidence) :
    review check_cd4ddf46377b_42 e = finding check_cd4ddf46377b_42.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_42.office check_cd4ddf46377b_42.remit = .yes :=
  seen_iff check_cd4ddf46377b_42 e
example : tests check_cd4ddf46377b_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第四十四条（节选）　行政机关应当建立健全政务服务工作内部监督管理机制,在办事窗口或者专门区域公示工作人员姓名、工作职责、联系方式、投诉举报电话等内容，自觉接受群众和企业的监督。
机构身份与应办事项记录
-/
def check_cd4ddf46377b_44 : Rule :=
  ⟨"行政机关", "建立健全政务服务工作内部监督管理机制,在办事窗口或者专门区域公示工作人员姓名、工作职责、联系方式、投诉举报电话等内容，自觉接受群众和企业的监督", .duty⟩
theorem rule_cd4ddf46377b_44 (e : Evidence) :
    review check_cd4ddf46377b_44 e = finding check_cd4ddf46377b_44.role true ↔ e.sameCase = true ∧
    e.identity check_cd4ddf46377b_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd4ddf46377b_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd4ddf46377b_44.office check_cd4ddf46377b_44.remit = .yes :=
  seen_iff check_cd4ddf46377b_44 e
example : tests check_cd4ddf46377b_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第五条（节选）　县级以上人民政府应当加强对新型墙体材料发展应用工作的领导，将其纳入国民经济和社会发展总体规划，促进新型墙体材料的发展应用。
机构身份与应办事项记录
-/
def check_81bfcdd69b4b_5 : Rule :=
  ⟨"县级以上人民政府", "加强对新型墙体材料发展应用工作的领导，将其纳入国民经济和社会发展总体规划，促进新型墙体材料的发展应用", .duty⟩
theorem rule_81bfcdd69b4b_5 (e : Evidence) :
    review check_81bfcdd69b4b_5 e = finding check_81bfcdd69b4b_5.role true ↔ e.sameCase = true ∧
    e.identity check_81bfcdd69b4b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81bfcdd69b4b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81bfcdd69b4b_5.office check_81bfcdd69b4b_5.remit = .yes :=
  seen_iff check_81bfcdd69b4b_5 e
example : tests check_81bfcdd69b4b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第六条（节选）　县级以上人民政府及有关部门应当加强对新型墙体材料研究开发、生产、建筑示范和推广应用的宣传，增强公众应用新型墙体材料、保护土地资源和生态环境的意识。
机构身份与应办事项记录
-/
def check_81bfcdd69b4b_6 : Rule :=
  ⟨"县级以上人民政府及有关部门", "加强对新型墙体材料研究开发、生产、建筑示范和推广应用的宣传，增强公众应用新型墙体材料、保护土地资源和生态环境的意识", .duty⟩
theorem rule_81bfcdd69b4b_6 (e : Evidence) :
    review check_81bfcdd69b4b_6 e = finding check_81bfcdd69b4b_6.role true ↔ e.sameCase = true ∧
    e.identity check_81bfcdd69b4b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81bfcdd69b4b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81bfcdd69b4b_6.office check_81bfcdd69b4b_6.remit = .yes :=
  seen_iff check_81bfcdd69b4b_6 e
example : tests check_81bfcdd69b4b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第八条（节选）　市场监督管理等部门应当加强对生产、销售新型墙体材料的质量监督和管理，依法查处违反产品质量管理法律、法规的行为。
机构身份与应办事项记录
-/
def check_81bfcdd69b4b_8 : Rule :=
  ⟨"市场监督管理等部门", "加强对生产、销售新型墙体材料的质量监督和管理，依法查处违反产品质量管理法律、法规的行为", .duty⟩
theorem rule_81bfcdd69b4b_8 (e : Evidence) :
    review check_81bfcdd69b4b_8 e = finding check_81bfcdd69b4b_8.role true ↔ e.sameCase = true ∧
    e.identity check_81bfcdd69b4b_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81bfcdd69b4b_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81bfcdd69b4b_8.office check_81bfcdd69b4b_8.remit = .yes :=
  seen_iff check_81bfcdd69b4b_8 e
example : tests check_81bfcdd69b4b_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第十四条（节选）　施工图设计文件审查机构应当对施工图设计文件中应用新型墙体材料的内容进行审查。
机构身份与应办事项记录
-/
def check_81bfcdd69b4b_14 : Rule :=
  ⟨"施工图设计文件审查机构", "对施工图设计文件中应用新型墙体材料的内容进行审查", .duty⟩
theorem rule_81bfcdd69b4b_14 (e : Evidence) :
    review check_81bfcdd69b4b_14 e = finding check_81bfcdd69b4b_14.role true ↔ e.sameCase = true ∧
    e.identity check_81bfcdd69b4b_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81bfcdd69b4b_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81bfcdd69b4b_14.office check_81bfcdd69b4b_14.remit = .yes :=
  seen_iff check_81bfcdd69b4b_14 e
example : tests check_81bfcdd69b4b_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第九条（节选）　县级以上人民政府广播电视行政管理部门负责编制本行政区域广播电视传输网建设规划，纳入本级信息化发展规划。
机构身份与职责记录
-/
def check_1ac8ba9c4060_9 : Rule :=
  ⟨"县级以上人民政府广播电视行政管理部门", "编制本行政区域广播电视传输网建设规划，纳入本级信息化发展规划", .responsible⟩
theorem rule_1ac8ba9c4060_9 (e : Evidence) :
    review check_1ac8ba9c4060_9 e = finding check_1ac8ba9c4060_9.role true ↔ e.sameCase = true ∧
    e.identity check_1ac8ba9c4060_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1ac8ba9c4060_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1ac8ba9c4060_9.office check_1ac8ba9c4060_9.remit = .yes :=
  seen_iff check_1ac8ba9c4060_9 e
example : tests check_1ac8ba9c4060_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第十条（节选）　县级以上人民政府应当将信息化发展规划中的公共信息基础设施建设专项规划纳入城乡建设规划。
机构身份与应办事项记录
-/
def check_1ac8ba9c4060_10 : Rule :=
  ⟨"县级以上人民政府", "将信息化发展规划中的公共信息基础设施建设专项规划纳入城乡建设规划", .duty⟩
theorem rule_1ac8ba9c4060_10 (e : Evidence) :
    review check_1ac8ba9c4060_10 e = finding check_1ac8ba9c4060_10.role true ↔ e.sameCase = true ∧
    e.identity check_1ac8ba9c4060_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1ac8ba9c4060_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1ac8ba9c4060_10.office check_1ac8ba9c4060_10.remit = .yes :=
  seen_iff check_1ac8ba9c4060_10 e
example : tests check_1ac8ba9c4060_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
