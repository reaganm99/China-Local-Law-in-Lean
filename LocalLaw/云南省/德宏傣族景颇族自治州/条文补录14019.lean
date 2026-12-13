import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第十二条（节选）　县（市）、乡（镇）人民政府应当积极推行生活垃圾分类投放、分类收集、集中转运处置，实现垃圾无害化、减量化处理和资源化利用。
机构身份与应办事项记录
-/
def check_15fd050bfd24_12 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "积极推行生活垃圾分类投放、分类收集、集中转运处置，实现垃圾无害化、减量化处理和资源化利用", .duty⟩
theorem rule_15fd050bfd24_12 (e : Evidence) :
    review check_15fd050bfd24_12 e = finding check_15fd050bfd24_12.role true ↔ e.sameCase = true ∧
    e.identity check_15fd050bfd24_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_15fd050bfd24_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_15fd050bfd24_12.office check_15fd050bfd24_12.remit = .yes :=
  seen_iff check_15fd050bfd24_12 e
example : tests check_15fd050bfd24_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第二十五条（节选）　教育行政主管部门、学校应当对学生进行乡村清洁环境保护知识的宣传教育，增强学生维护乡村清洁的意识。
机构身份与应办事项记录
-/
def check_15fd050bfd24_25 : Rule :=
  ⟨"教育行政主管部门、学校", "对学生进行乡村清洁环境保护知识的宣传教育，增强学生维护乡村清洁的意识", .duty⟩
theorem rule_15fd050bfd24_25 (e : Evidence) :
    review check_15fd050bfd24_25 e = finding check_15fd050bfd24_25.role true ↔ e.sameCase = true ∧
    e.identity check_15fd050bfd24_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_15fd050bfd24_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_15fd050bfd24_25.office check_15fd050bfd24_25.remit = .yes :=
  seen_iff check_15fd050bfd24_25 e
example : tests check_15fd050bfd24_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第四条（节选）　乡（镇）人民政府负责辖区内的乡村绿化工作。
机构身份与职责记录
-/
def check_86d9aa2f4eb2_4 : Rule :=
  ⟨"乡（镇）人民政府", "辖区内的乡村绿化工作", .responsible⟩
theorem rule_86d9aa2f4eb2_4 (e : Evidence) :
    review check_86d9aa2f4eb2_4 e = finding check_86d9aa2f4eb2_4.role true ↔ e.sameCase = true ∧
    e.identity check_86d9aa2f4eb2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_86d9aa2f4eb2_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_86d9aa2f4eb2_4.office check_86d9aa2f4eb2_4.remit = .yes :=
  seen_iff check_86d9aa2f4eb2_4 e
example : tests check_86d9aa2f4eb2_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第五条（节选）　发展和改革、民政、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、农业农村、水利、文化和旅游、铁路、油气管道等部门和单位应当按照各自职责，协同做好乡村绿化工作。
机构身份与应办事项记录
-/
def check_86d9aa2f4eb2_5 : Rule :=
  ⟨"发展和改革、民政、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、农业农村、水利、文化和旅游、铁路、油气管道等部门和单位", "按照各自职责，协同做好乡村绿化工作", .duty⟩
theorem rule_86d9aa2f4eb2_5 (e : Evidence) :
    review check_86d9aa2f4eb2_5 e = finding check_86d9aa2f4eb2_5.role true ↔ e.sameCase = true ∧
    e.identity check_86d9aa2f4eb2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_86d9aa2f4eb2_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_86d9aa2f4eb2_5.office check_86d9aa2f4eb2_5.remit = .yes :=
  seen_iff check_86d9aa2f4eb2_5 e
example : tests check_86d9aa2f4eb2_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第十五条（节选）　各绿化责任部门和单位应当按照绿化管理养护的需要，建立管护队伍、配备管护人员，落实管护责任。
机构身份与应办事项记录
-/
def check_86d9aa2f4eb2_15 : Rule :=
  ⟨"各绿化责任部门和单位", "按照绿化管理养护的需要，建立管护队伍、配备管护人员，落实管护责任", .duty⟩
theorem rule_86d9aa2f4eb2_15 (e : Evidence) :
    review check_86d9aa2f4eb2_15 e = finding check_86d9aa2f4eb2_15.role true ↔ e.sameCase = true ∧
    e.identity check_86d9aa2f4eb2_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_86d9aa2f4eb2_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_86d9aa2f4eb2_15.office check_86d9aa2f4eb2_15.remit = .yes :=
  seen_iff check_86d9aa2f4eb2_15 e
example : tests check_86d9aa2f4eb2_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区网格化服务管理工作。
机构身份与应办事项记录
-/
def check_689f1197be44_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "按照职责做好本辖区网格化服务管理工作", .duty⟩
theorem rule_689f1197be44_4 (e : Evidence) :
    review check_689f1197be44_4 e = finding check_689f1197be44_4.role true ↔ e.sameCase = true ∧
    e.identity check_689f1197be44_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_689f1197be44_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_689f1197be44_4.office check_689f1197be44_4.remit = .yes :=
  seen_iff check_689f1197be44_4 e
example : tests check_689f1197be44_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第十条（节选）　网格化工作机构应当按照“多格合一”要求，会同有关部门对各类网格进行统一整合，实现“一格多用”。
机构身份与应办事项记录
-/
def check_689f1197be44_10 : Rule :=
  ⟨"网格化工作机构", "按照“多格合一”要求，会同有关部门对各类网格进行统一整合，实现“一格多用”", .duty⟩
theorem rule_689f1197be44_10 (e : Evidence) :
    review check_689f1197be44_10 e = finding check_689f1197be44_10.role true ↔ e.sameCase = true ∧
    e.identity check_689f1197be44_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_689f1197be44_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_689f1197be44_10.office check_689f1197be44_10.remit = .yes :=
  seen_iff check_689f1197be44_10 e
example : tests check_689f1197be44_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当通过设立公示牌、发放联系卡、建立网络工作平台等线上线下方式依法公布网格基本信息。
机构身份与应办事项记录
-/
def check_689f1197be44_12 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "通过设立公示牌、发放联系卡、建立网络工作平台等线上线下方式依法公布网格基本信息", .duty⟩
theorem rule_689f1197be44_12 (e : Evidence) :
    review check_689f1197be44_12 e = finding check_689f1197be44_12.role true ↔ e.sameCase = true ∧
    e.identity check_689f1197be44_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_689f1197be44_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_689f1197be44_12.office check_689f1197be44_12.remit = .yes :=
  seen_iff check_689f1197be44_12 e
example : tests check_689f1197be44_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第二十六条（节选）　网格化工作机构应当建立网格员培训机制，根据网格化服务管理工作需要，定期开展培训，提高网格员履职能力。
机构身份与应办事项记录
-/
def check_689f1197be44_26 : Rule :=
  ⟨"网格化工作机构", "建立网格员培训机制，根据网格化服务管理工作需要，定期开展培训，提高网格员履职能力", .duty⟩
theorem rule_689f1197be44_26 (e : Evidence) :
    review check_689f1197be44_26 e = finding check_689f1197be44_26.role true ↔ e.sameCase = true ∧
    e.identity check_689f1197be44_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_689f1197be44_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_689f1197be44_26.office check_689f1197be44_26.remit = .yes :=
  seen_iff check_689f1197be44_26 e
example : tests check_689f1197be44_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第四条（节选）　州、县（市）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，所需经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_26adc26992a1_4 : Rule :=
  ⟨"州、县（市）人民政府", "将文明行为促进工作纳入国民经济和社会发展规划，所需经费列入本级财政预算", .duty⟩
theorem rule_26adc26992a1_4 (e : Evidence) :
    review check_26adc26992a1_4 e = finding check_26adc26992a1_4.role true ↔ e.sameCase = true ∧
    e.identity check_26adc26992a1_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26adc26992a1_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26adc26992a1_4.office check_26adc26992a1_4.remit = .yes :=
  seen_iff check_26adc26992a1_4 e
example : tests check_26adc26992a1_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第五条（节选）　州、县（市）有关单位和部门应当在各自职责范围内做好文明行为促进工作。
机构身份与应办事项记录
-/
def check_26adc26992a1_5 : Rule :=
  ⟨"州、县（市）有关单位和部门", "在各自职责范围内做好文明行为促进工作", .duty⟩
theorem rule_26adc26992a1_5 (e : Evidence) :
    review check_26adc26992a1_5 e = finding check_26adc26992a1_5.role true ↔ e.sameCase = true ∧
    e.identity check_26adc26992a1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26adc26992a1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26adc26992a1_5.office check_26adc26992a1_5.remit = .yes :=
  seen_iff check_26adc26992a1_5 e
example : tests check_26adc26992a1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第十三条（节选）　县（市）、乡（镇）人民政府、街道办事处、农场社区管委会和有关职能部门应当指导、推动本行政区域内村（居）民委员会、业主委员会、行业协会等在村规民约（居民公约）、业主公约、行业协会章程中纳入文明行为规范的内容。
机构身份与应办事项记录
-/
def check_26adc26992a1_13 : Rule :=
  ⟨"县（市）、乡（镇）人民政府、街道办事处、农场社区管委会和有关职能部门", "指导、推动本行政区域内村（居）民委员会、业主委员会、行业协会等在村规民约（居民公约）、业主公约、行业协会章程中纳入文明行为规范的内容", .duty⟩
theorem rule_26adc26992a1_13 (e : Evidence) :
    review check_26adc26992a1_13 e = finding check_26adc26992a1_13.role true ↔ e.sameCase = true ∧
    e.identity check_26adc26992a1_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_26adc26992a1_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_26adc26992a1_13.office check_26adc26992a1_13.remit = .yes :=
  seen_iff check_26adc26992a1_13 e
example : tests check_26adc26992a1_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第六条（节选）　村民委员会负责组织村民参与法治乡村建设，依法组织制定和实施村民自治章程、村规民约。
机构身份与职责记录
-/
def check_cbceb2a9c5d9_6 : Rule :=
  ⟨"村民委员会", "组织村民参与法治乡村建设，依法组织制定和实施村民自治章程、村规民约", .responsible⟩
theorem rule_cbceb2a9c5d9_6 (e : Evidence) :
    review check_cbceb2a9c5d9_6 e = finding check_cbceb2a9c5d9_6.role true ↔ e.sameCase = true ∧
    e.identity check_cbceb2a9c5d9_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cbceb2a9c5d9_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cbceb2a9c5d9_6.office check_cbceb2a9c5d9_6.remit = .yes :=
  seen_iff check_cbceb2a9c5d9_6 e
example : tests check_cbceb2a9c5d9_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第十二条（节选）　村民委员会负责指导和监督所辖村民小组遵循民主、公开、合法的原则，按照村规民约的规定制定村民小组的规章制度。
机构身份与职责记录
-/
def check_cbceb2a9c5d9_12 : Rule :=
  ⟨"村民委员会", "指导和监督所辖村民小组遵循民主、公开、合法的原则，按照村规民约的规定制定村民小组的规章制度", .responsible⟩
theorem rule_cbceb2a9c5d9_12 (e : Evidence) :
    review check_cbceb2a9c5d9_12 e = finding check_cbceb2a9c5d9_12.role true ↔ e.sameCase = true ∧
    e.identity check_cbceb2a9c5d9_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cbceb2a9c5d9_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cbceb2a9c5d9_12.office check_cbceb2a9c5d9_12.remit = .yes :=
  seen_iff check_cbceb2a9c5d9_12 e
example : tests check_cbceb2a9c5d9_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第十三条（节选）　乡（镇）人民政府应当加强对村规民约制定或者修订工作以及实施情况的指导。
机构身份与应办事项记录
-/
def check_cbceb2a9c5d9_13 : Rule :=
  ⟨"乡（镇）人民政府", "加强对村规民约制定或者修订工作以及实施情况的指导", .duty⟩
theorem rule_cbceb2a9c5d9_13 (e : Evidence) :
    review check_cbceb2a9c5d9_13 e = finding check_cbceb2a9c5d9_13.role true ↔ e.sameCase = true ∧
    e.identity check_cbceb2a9c5d9_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cbceb2a9c5d9_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cbceb2a9c5d9_13.office check_cbceb2a9c5d9_13.remit = .yes :=
  seen_iff check_cbceb2a9c5d9_13 e
example : tests check_cbceb2a9c5d9_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第十四条（节选）　村民委员会应当建立健全议事协商制度，明确议事协商的主体、内容、范围、渠道，完善议事决策程序，建立说事、议事、办事、评事的流程。
机构身份与应办事项记录
-/
def check_cbceb2a9c5d9_14 : Rule :=
  ⟨"村民委员会", "建立健全议事协商制度，明确议事协商的主体、内容、范围、渠道，完善议事决策程序，建立说事、议事、办事、评事的流程", .duty⟩
theorem rule_cbceb2a9c5d9_14 (e : Evidence) :
    review check_cbceb2a9c5d9_14 e = finding check_cbceb2a9c5d9_14.role true ↔ e.sameCase = true ∧
    e.identity check_cbceb2a9c5d9_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cbceb2a9c5d9_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cbceb2a9c5d9_14.office check_cbceb2a9c5d9_14.remit = .yes :=
  seen_iff check_cbceb2a9c5d9_14 e
example : tests check_cbceb2a9c5d9_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第十六条（节选）　农村集体经济组织应当每年至少一次向本村（组）集体经济组织成员大会、成员代表大会依法报告本村（组）集体经济经营情况。
机构身份与应办事项记录
-/
def check_cbceb2a9c5d9_16 : Rule :=
  ⟨"农村集体经济组织", "每年至少一次向本村（组）集体经济组织成员大会、成员代表大会依法报告本村（组）集体经济经营情况", .duty⟩
theorem rule_cbceb2a9c5d9_16 (e : Evidence) :
    review check_cbceb2a9c5d9_16 e = finding check_cbceb2a9c5d9_16.role true ↔ e.sameCase = true ∧
    e.identity check_cbceb2a9c5d9_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cbceb2a9c5d9_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cbceb2a9c5d9_16.office check_cbceb2a9c5d9_16.remit = .yes :=
  seen_iff check_cbceb2a9c5d9_16 e
example : tests check_cbceb2a9c5d9_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第十八条（节选）　乡（镇）人民政府应当指导农村集体经济组织依法合理制定集体资产处置、集体土地征收征用补偿费的分配和使用等方案，保障集体经济组织成员公平享受权益。
机构身份与应办事项记录
-/
def check_cbceb2a9c5d9_18 : Rule :=
  ⟨"乡（镇）人民政府", "指导农村集体经济组织依法合理制定集体资产处置、集体土地征收征用补偿费的分配和使用等方案，保障集体经济组织成员公平享受权益", .duty⟩
theorem rule_cbceb2a9c5d9_18 (e : Evidence) :
    review check_cbceb2a9c5d9_18 e = finding check_cbceb2a9c5d9_18.role true ↔ e.sameCase = true ∧
    e.identity check_cbceb2a9c5d9_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cbceb2a9c5d9_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cbceb2a9c5d9_18.office check_cbceb2a9c5d9_18.remit = .yes :=
  seen_iff check_cbceb2a9c5d9_18 e
example : tests check_cbceb2a9c5d9_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第二十二条（节选）　县（市）人民政府有关部门和乡（镇）人民政府应当积极培育法治副村长、农村法治带头人、法律明白人、农村学法用法示范户等，充分发挥其在宣传法律知识、引导法律服务、化解矛盾纠纷、参与社会治理中的示范引领作用。
机构身份与应办事项记录
-/
def check_cbceb2a9c5d9_22 : Rule :=
  ⟨"县（市）人民政府有关部门和乡（镇）人民政府", "积极培育法治副村长、农村法治带头人、法律明白人、农村学法用法示范户等，充分发挥其在宣传法律知识、引导法律服务、化解矛盾纠纷、参与社会治理中的示范引领作用", .duty⟩
theorem rule_cbceb2a9c5d9_22 (e : Evidence) :
    review check_cbceb2a9c5d9_22 e = finding check_cbceb2a9c5d9_22.role true ↔ e.sameCase = true ∧
    e.identity check_cbceb2a9c5d9_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cbceb2a9c5d9_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cbceb2a9c5d9_22.office check_cbceb2a9c5d9_22.remit = .yes :=
  seen_iff check_cbceb2a9c5d9_22 e
example : tests check_cbceb2a9c5d9_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第二十七条（节选）　县（市）人民政府可以在外国人相对集中的产业园区、乡（镇）等区域建立涉外矛盾纠纷调处机构，依法开展涉外矛盾纠纷调处工作。
机构身份与可选事项记录
-/
def check_cbceb2a9c5d9_27 : Rule :=
  ⟨"县（市）人民政府", "在外国人相对集中的产业园区、乡（镇）等区域建立涉外矛盾纠纷调处机构，依法开展涉外矛盾纠纷调处工作", .permission⟩
theorem rule_cbceb2a9c5d9_27 (e : Evidence) :
    review check_cbceb2a9c5d9_27 e = finding check_cbceb2a9c5d9_27.role true ↔ e.sameCase = true ∧
    e.identity check_cbceb2a9c5d9_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cbceb2a9c5d9_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cbceb2a9c5d9_27.office check_cbceb2a9c5d9_27.remit = .yes :=
  seen_iff check_cbceb2a9c5d9_27 e
example : tests check_cbceb2a9c5d9_27 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第三十三条（节选）　乡（镇）人民政府应当每年向本级人民代表大会报告法治乡村建设工作情况。
机构身份与应办事项记录
-/
def check_cbceb2a9c5d9_33 : Rule :=
  ⟨"乡（镇）人民政府", "每年向本级人民代表大会报告法治乡村建设工作情况", .duty⟩
theorem rule_cbceb2a9c5d9_33 (e : Evidence) :
    review check_cbceb2a9c5d9_33 e = finding check_cbceb2a9c5d9_33.role true ↔ e.sameCase = true ∧
    e.identity check_cbceb2a9c5d9_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cbceb2a9c5d9_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cbceb2a9c5d9_33.office check_cbceb2a9c5d9_33.remit = .yes :=
  seen_iff check_cbceb2a9c5d9_33 e
example : tests check_cbceb2a9c5d9_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第六条（节选）　村（居）民委员会应当协助有关部门做好城中田园保护工作。
机构身份与应办事项记录
-/
def check_75ff19f9805e_6 : Rule :=
  ⟨"村（居）民委员会", "协助有关部门做好城中田园保护工作", .duty⟩
theorem rule_75ff19f9805e_6 (e : Evidence) :
    review check_75ff19f9805e_6 e = finding check_75ff19f9805e_6.role true ↔ e.sameCase = true ∧
    e.identity check_75ff19f9805e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75ff19f9805e_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75ff19f9805e_6.office check_75ff19f9805e_6.remit = .yes :=
  seen_iff check_75ff19f9805e_6 e
example : tests check_75ff19f9805e_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第十六条（节选）　芒市人民政府应当建设城中田园数字化智能平台，提升田园保护管理能力和服务水平。
机构身份与应办事项记录
-/
def check_75ff19f9805e_16 : Rule :=
  ⟨"芒市人民政府", "建设城中田园数字化智能平台，提升田园保护管理能力和服务水平", .duty⟩
theorem rule_75ff19f9805e_16 (e : Evidence) :
    review check_75ff19f9805e_16 e = finding check_75ff19f9805e_16.role true ↔ e.sameCase = true ∧
    e.identity check_75ff19f9805e_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75ff19f9805e_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75ff19f9805e_16.office check_75ff19f9805e_16.remit = .yes :=
  seen_iff check_75ff19f9805e_16 e
example : tests check_75ff19f9805e_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处负责辖区内的野生鸟类保护工作。
机构身份与职责记录
-/
def check_5ae52315fb27_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "辖区内的野生鸟类保护工作", .responsible⟩
theorem rule_5ae52315fb27_6 (e : Evidence) :
    review check_5ae52315fb27_6 e = finding check_5ae52315fb27_6.role true ↔ e.sameCase = true ∧
    e.identity check_5ae52315fb27_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ae52315fb27_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ae52315fb27_6.office check_5ae52315fb27_6.remit = .yes :=
  seen_iff check_5ae52315fb27_6 e
example : tests check_5ae52315fb27_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第九条（节选）　县（市）人民政府应当采取相应措施，及时改善可能受到危害的野生鸟类栖息地环境，修复遭到破坏的野生鸟类栖息地。
机构身份与应办事项记录
-/
def check_5ae52315fb27_9 : Rule :=
  ⟨"县（市）人民政府", "采取相应措施，及时改善可能受到危害的野生鸟类栖息地环境，修复遭到破坏的野生鸟类栖息地", .duty⟩
theorem rule_5ae52315fb27_9 (e : Evidence) :
    review check_5ae52315fb27_9 e = finding check_5ae52315fb27_9.role true ↔ e.sameCase = true ∧
    e.identity check_5ae52315fb27_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ae52315fb27_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ae52315fb27_9.office check_5ae52315fb27_9.remit = .yes :=
  seen_iff check_5ae52315fb27_9 e
example : tests check_5ae52315fb27_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第十条（节选）　县（市）人民政府林业草原主管部门应当根据野生鸟类种群和生存状况，合理规划种植野生鸟类食源植物，增加野生鸟类食源地和食源量。
机构身份与应办事项记录
-/
def check_5ae52315fb27_10 : Rule :=
  ⟨"县（市）人民政府林业草原主管部门", "根据野生鸟类种群和生存状况，合理规划种植野生鸟类食源植物，增加野生鸟类食源地和食源量", .duty⟩
theorem rule_5ae52315fb27_10 (e : Evidence) :
    review check_5ae52315fb27_10 e = finding check_5ae52315fb27_10.role true ↔ e.sameCase = true ∧
    e.identity check_5ae52315fb27_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ae52315fb27_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ae52315fb27_10.office check_5ae52315fb27_10.remit = .yes :=
  seen_iff check_5ae52315fb27_10 e
example : tests check_5ae52315fb27_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内非物质文化遗产保护工作，农场管委会配合有关行政部门做好非物质文化遗产保护工作。
机构身份与应办事项记录
-/
def check_1e943acc02a0_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "做好本辖区内非物质文化遗产保护工作，农场管委会配合有关行政部门做好非物质文化遗产保护工作", .duty⟩
theorem rule_1e943acc02a0_6 (e : Evidence) :
    review check_1e943acc02a0_6 e = finding check_1e943acc02a0_6.role true ↔ e.sameCase = true ∧
    e.identity check_1e943acc02a0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1e943acc02a0_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1e943acc02a0_6.office check_1e943acc02a0_6.remit = .yes :=
  seen_iff check_1e943acc02a0_6 e
example : tests check_1e943acc02a0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第九条（节选）　公民、法人和其他组织可以依法进行非物质文化遗产调查。
机构身份与可选事项记录
-/
def check_1e943acc02a0_9 : Rule :=
  ⟨"公民、法人和其他组织", "依法进行非物质文化遗产调查", .permission⟩
theorem rule_1e943acc02a0_9 (e : Evidence) :
    review check_1e943acc02a0_9 e = finding check_1e943acc02a0_9.role true ↔ e.sameCase = true ∧
    e.identity check_1e943acc02a0_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1e943acc02a0_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1e943acc02a0_9.office check_1e943acc02a0_9.remit = .yes :=
  seen_iff check_1e943acc02a0_9 e
example : tests check_1e943acc02a0_9 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第十条（节选）　文化和旅游行政主管部门应当建立健全非物质文化遗产档案管理制度，接收、整理、保管非物质文化遗产档案，防止档案损毁、流失。
机构身份与应办事项记录
-/
def check_1e943acc02a0_10 : Rule :=
  ⟨"文化和旅游行政主管部门", "建立健全非物质文化遗产档案管理制度，接收、整理、保管非物质文化遗产档案，防止档案损毁、流失", .duty⟩
theorem rule_1e943acc02a0_10 (e : Evidence) :
    review check_1e943acc02a0_10 e = finding check_1e943acc02a0_10.role true ↔ e.sameCase = true ∧
    e.identity check_1e943acc02a0_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1e943acc02a0_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1e943acc02a0_10.office check_1e943acc02a0_10.remit = .yes :=
  seen_iff check_1e943acc02a0_10 e
example : tests check_1e943acc02a0_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第十九条（节选）　公民、法人和其他组织可以向当地文化和旅游行政主管部门提出列入本级名录的建议。
机构身份与可选事项记录
-/
def check_1e943acc02a0_19 : Rule :=
  ⟨"公民、法人和其他组织", "向当地文化和旅游行政主管部门提出列入本级名录的建议", .permission⟩
theorem rule_1e943acc02a0_19 (e : Evidence) :
    review check_1e943acc02a0_19 e = finding check_1e943acc02a0_19.role true ↔ e.sameCase = true ∧
    e.identity check_1e943acc02a0_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1e943acc02a0_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1e943acc02a0_19.office check_1e943acc02a0_19.remit = .yes :=
  seen_iff check_1e943acc02a0_19 e
example : tests check_1e943acc02a0_19 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第二十条（节选）　文化和旅游行政主管部门应当将评审后拟列入本级非物质文化遗产保护名录的代表性项目及其保护责任单位、代表性传承人，征求有关部门意见，并进行公示。
机构身份与应办事项记录
-/
def check_1e943acc02a0_20 : Rule :=
  ⟨"文化和旅游行政主管部门", "将评审后拟列入本级非物质文化遗产保护名录的代表性项目及其保护责任单位、代表性传承人，征求有关部门意见，并进行公示", .duty⟩
theorem rule_1e943acc02a0_20 (e : Evidence) :
    review check_1e943acc02a0_20 e = finding check_1e943acc02a0_20.role true ↔ e.sameCase = true ∧
    e.identity check_1e943acc02a0_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1e943acc02a0_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1e943acc02a0_20.office check_1e943acc02a0_20.remit = .yes :=
  seen_iff check_1e943acc02a0_20 e
example : tests check_1e943acc02a0_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
