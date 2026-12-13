import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第九条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织的作用，协助做好养老服务相关工作。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_9 : Rule :=
  ⟨"村民委员会、居民委员会", "发挥基层群众性自治组织的作用，协助做好养老服务相关工作", .duty⟩
theorem rule_9d2660b36a4d_9 (e : Evidence) :
    review check_9d2660b36a4d_9 e = finding check_9d2660b36a4d_9.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_9.office check_9d2660b36a4d_9.remit = .yes :=
  seen_iff check_9d2660b36a4d_9 e
example : tests check_9d2660b36a4d_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第十条（节选）　县级以上人民政府及其民政等有关部门应当加强养老服务法律法规和政策宣传教育，引导全社会践行社会主义核心价值观，大力弘扬中华民族敬老、孝老、助老的传统美德，树立尊重、关心、帮助老年人的社会风尚。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_10 : Rule :=
  ⟨"县级以上人民政府及其民政等有关部门", "加强养老服务法律法规和政策宣传教育，引导全社会践行社会主义核心价值观，大力弘扬中华民族敬老、孝老、助老的传统美德，树立尊重、关心、帮助老年人的社会风尚", .duty⟩
theorem rule_9d2660b36a4d_10 (e : Evidence) :
    review check_9d2660b36a4d_10 e = finding check_9d2660b36a4d_10.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_10.office check_9d2660b36a4d_10.remit = .yes :=
  seen_iff check_9d2660b36a4d_10 e
example : tests check_9d2660b36a4d_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第十二条（节选）　县级以上人民政府民政部门应当根据国土空间规划、经济社会发展水平、人口老龄化发展趋势、老年人口分布以及养老服务需求等因素，按照医养结合、就近便利、相对集中、布局合理的原则和人均用地不少于零点一二平方米的标准编制分区分级养老服务设施布局规划，并根据经济社会发展水平和养老服务需求等情况逐步提高标准。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_12 : Rule :=
  ⟨"县级以上人民政府民政部门", "根据国土空间规划、经济社会发展水平、人口老龄化发展趋势、老年人口分布以及养老服务需求等因素，按照医养结合、就近便利、相对集中、布局合理的原则和人均用地不少于零点一二平方米的标准编制分区分级养老服务设施布局规划，并根据经济社会发展水平和养老服务需求等情况逐步提高标准", .duty⟩
theorem rule_9d2660b36a4d_12 (e : Evidence) :
    review check_9d2660b36a4d_12 e = finding check_9d2660b36a4d_12.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_12.office check_9d2660b36a4d_12.remit = .yes :=
  seen_iff check_9d2660b36a4d_12 e
example : tests check_9d2660b36a4d_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第十四条（节选）　设区的市、县级人民政府应当优先保障特困人员供养服务设施建设，统筹推进居家社区养老服务设施建设，因地制宜配建农村养老服务设施。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_14 : Rule :=
  ⟨"设区的市、县级人民政府", "优先保障特困人员供养服务设施建设，统筹推进居家社区养老服务设施建设，因地制宜配建农村养老服务设施", .duty⟩
theorem rule_9d2660b36a4d_14 (e : Evidence) :
    review check_9d2660b36a4d_14 e = finding check_9d2660b36a4d_14.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_14.office check_9d2660b36a4d_14.remit = .yes :=
  seen_iff check_9d2660b36a4d_14 e
example : tests check_9d2660b36a4d_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第十七条（节选）　县级以上人民政府及其有关部门应当简化办事程序，及时办理相关手续，并加强监督管理。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_17 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "简化办事程序，及时办理相关手续，并加强监督管理", .duty⟩
theorem rule_9d2660b36a4d_17 (e : Evidence) :
    review check_9d2660b36a4d_17 e = finding check_9d2660b36a4d_17.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_17.office check_9d2660b36a4d_17.remit = .yes :=
  seen_iff check_9d2660b36a4d_17 e
example : tests check_9d2660b36a4d_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第二十条（节选）　县级以上人民政府民政部门应当及时做好养老服务设施选址与建设的宣传解释工作。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_20 : Rule :=
  ⟨"县级以上人民政府民政部门", "及时做好养老服务设施选址与建设的宣传解释工作", .duty⟩
theorem rule_9d2660b36a4d_20 (e : Evidence) :
    review check_9d2660b36a4d_20 e = finding check_9d2660b36a4d_20.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_20.office check_9d2660b36a4d_20.remit = .yes :=
  seen_iff check_9d2660b36a4d_20 e
example : tests check_9d2660b36a4d_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第二十一条（节选）　县级以上人民政府及其有关部门应当将养老服务设施建设项目用地纳入年度建设用地供应计划，并优先安排。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_21 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "将养老服务设施建设项目用地纳入年度建设用地供应计划，并优先安排", .duty⟩
theorem rule_9d2660b36a4d_21 (e : Evidence) :
    review check_9d2660b36a4d_21 e = finding check_9d2660b36a4d_21.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_21.office check_9d2660b36a4d_21.remit = .yes :=
  seen_iff check_9d2660b36a4d_21 e
example : tests check_9d2660b36a4d_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第二十七条（节选）　乡镇人民政府、街道办事处应当引导村民委员会、居民委员会组织开展邻里互助、亲友相助、志愿服务等互助式养老服务，提倡低龄健康老年人帮助计划生育特殊家庭、独居、空巢、留守、失能、高龄、重度残疾、重病等老年人。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_27 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "引导村民委员会、居民委员会组织开展邻里互助、亲友相助、志愿服务等互助式养老服务，提倡低龄健康老年人帮助计划生育特殊家庭、独居、空巢、留守、失能、高龄、重度残疾、重病等老年人", .duty⟩
theorem rule_9d2660b36a4d_27 (e : Evidence) :
    review check_9d2660b36a4d_27 e = finding check_9d2660b36a4d_27.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_27.office check_9d2660b36a4d_27.remit = .yes :=
  seen_iff check_9d2660b36a4d_27 e
example : tests check_9d2660b36a4d_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第二十八条（节选）　县级以上人民政府应当建立健全老年教育网络，大力发展社区老年教育，为老年人提供线上线下相结合的教育服务。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_28 : Rule :=
  ⟨"县级以上人民政府", "建立健全老年教育网络，大力发展社区老年教育，为老年人提供线上线下相结合的教育服务", .duty⟩
theorem rule_9d2660b36a4d_28 (e : Evidence) :
    review check_9d2660b36a4d_28 e = finding check_9d2660b36a4d_28.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_28.office check_9d2660b36a4d_28.remit = .yes :=
  seen_iff check_9d2660b36a4d_28 e
example : tests check_9d2660b36a4d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第三十一条（节选）　养老机构应当按照有关标准、规定和养老服务合同为入住的老年人提供养老服务。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_31 : Rule :=
  ⟨"养老机构", "按照有关标准、规定和养老服务合同为入住的老年人提供养老服务", .duty⟩
theorem rule_9d2660b36a4d_31 (e : Evidence) :
    review check_9d2660b36a4d_31 e = finding check_9d2660b36a4d_31.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_31.office check_9d2660b36a4d_31.remit = .yes :=
  seen_iff check_9d2660b36a4d_31 e
example : tests check_9d2660b36a4d_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第三十七条（节选）　县级人民政府和乡镇人民政府、街道办事处应当采取措施，改善农村特困人员供养设施和环境，确保有集中供养意愿的农村特困老年人应养尽养。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_37 : Rule :=
  ⟨"县级人民政府和乡镇人民政府、街道办事处", "采取措施，改善农村特困人员供养设施和环境，确保有集中供养意愿的农村特困老年人应养尽养", .duty⟩
theorem rule_9d2660b36a4d_37 (e : Evidence) :
    review check_9d2660b36a4d_37 e = finding check_9d2660b36a4d_37.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_37.office check_9d2660b36a4d_37.remit = .yes :=
  seen_iff check_9d2660b36a4d_37 e
example : tests check_9d2660b36a4d_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第四十九条（节选）　县级以上人民政府应当根据本行政区域人文、地理、气候和生态环境特征以及资源承载能力，制定促进养老服务与旅游、文化、教育、体育、康寿等产业融合发展的政策措施，发展森林康养、休闲养生、生态疗养、温泉养生、旅居养老、健康食品等大健康产业，加快形成大健康产业集群。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_49 : Rule :=
  ⟨"县级以上人民政府", "根据本行政区域人文、地理、气候和生态环境特征以及资源承载能力，制定促进养老服务与旅游、文化、教育、体育、康寿等产业融合发展的政策措施，发展森林康养、休闲养生、生态疗养、温泉养生、旅居养老、健康食品等大健康产业，加快形成大健康产业集群", .duty⟩
theorem rule_9d2660b36a4d_49 (e : Evidence) :
    review check_9d2660b36a4d_49 e = finding check_9d2660b36a4d_49.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_49.office check_9d2660b36a4d_49.remit = .yes :=
  seen_iff check_9d2660b36a4d_49 e
example : tests check_9d2660b36a4d_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第五十二条（节选）　县级以上人民政府应当采取措施，推动金融机构为符合条件的养老服务产业提供信贷支持。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_52 : Rule :=
  ⟨"县级以上人民政府", "采取措施，推动金融机构为符合条件的养老服务产业提供信贷支持", .duty⟩
theorem rule_9d2660b36a4d_52 (e : Evidence) :
    review check_9d2660b36a4d_52 e = finding check_9d2660b36a4d_52.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_52.office check_9d2660b36a4d_52.remit = .yes :=
  seen_iff check_9d2660b36a4d_52 e
example : tests check_9d2660b36a4d_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第五十七条（节选）　县级以上人民政府民政部门应当培育和扶持各类为老年人服务的志愿服务组织，规范和完善志愿服务注册登记、奖励激励等管理制度，加强对志愿者的培训，探索为老年人志愿服务的“时间银行”、优惠待遇、适当补贴等激励机制。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_57 : Rule :=
  ⟨"县级以上人民政府民政部门", "培育和扶持各类为老年人服务的志愿服务组织，规范和完善志愿服务注册登记、奖励激励等管理制度，加强对志愿者的培训，探索为老年人志愿服务的“时间银行”、优惠待遇、适当补贴等激励机制", .duty⟩
theorem rule_9d2660b36a4d_57 (e : Evidence) :
    review check_9d2660b36a4d_57 e = finding check_9d2660b36a4d_57.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_57.office check_9d2660b36a4d_57.remit = .yes :=
  seen_iff check_9d2660b36a4d_57 e
example : tests check_9d2660b36a4d_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第五十八条（节选）　县级以上人民政府及其有关部门应当采取措施，发挥市场主体、社会力量的作用，扩大多层次、多样化、高品质、个性化养老服务和产品供给，支持、培育和推动养老产业发展。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_58 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "采取措施，发挥市场主体、社会力量的作用，扩大多层次、多样化、高品质、个性化养老服务和产品供给，支持、培育和推动养老产业发展", .duty⟩
theorem rule_9d2660b36a4d_58 (e : Evidence) :
    review check_9d2660b36a4d_58 e = finding check_9d2660b36a4d_58.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_58.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_58.office check_9d2660b36a4d_58.remit = .yes :=
  seen_iff check_9d2660b36a4d_58 e
example : tests check_9d2660b36a4d_58 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第六十一条（节选）　县级以上人民政府及其有关部门应当鼓励和支持养老服务机构规模化、连锁化发展。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_61 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "鼓励和支持养老服务机构规模化、连锁化发展", .duty⟩
theorem rule_9d2660b36a4d_61 (e : Evidence) :
    review check_9d2660b36a4d_61 e = finding check_9d2660b36a4d_61.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_61.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_61.office check_9d2660b36a4d_61.remit = .yes :=
  seen_iff check_9d2660b36a4d_61 e
example : tests check_9d2660b36a4d_61 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第六十四条（节选）　县级以上人民政府应当加强老年人人力资源开发利用，为有劳动意愿的老年人提供职业介绍、职业技能培训和创新创业指导服务。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_64 : Rule :=
  ⟨"县级以上人民政府", "加强老年人人力资源开发利用，为有劳动意愿的老年人提供职业介绍、职业技能培训和创新创业指导服务", .duty⟩
theorem rule_9d2660b36a4d_64 (e : Evidence) :
    review check_9d2660b36a4d_64 e = finding check_9d2660b36a4d_64.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_64.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_64.office check_9d2660b36a4d_64.remit = .yes :=
  seen_iff check_9d2660b36a4d_64 e
example : tests check_9d2660b36a4d_64 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第六十六条（节选）　县级以上人民政府应当统筹整合养老服务信息资源，建立健全养老服务监督管理信息共享机制，实现跨部门、跨区域的协同合作和信息共享，推进养老服务与管理的智慧化应用。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_66 : Rule :=
  ⟨"县级以上人民政府", "统筹整合养老服务信息资源，建立健全养老服务监督管理信息共享机制，实现跨部门、跨区域的协同合作和信息共享，推进养老服务与管理的智慧化应用", .duty⟩
theorem rule_9d2660b36a4d_66 (e : Evidence) :
    review check_9d2660b36a4d_66 e = finding check_9d2660b36a4d_66.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_66.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_66.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_66.office check_9d2660b36a4d_66.remit = .yes :=
  seen_iff check_9d2660b36a4d_66 e
example : tests check_9d2660b36a4d_66 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第六十七条（节选）　县级以上人民政府自然资源、住房城乡建设和民政等部门应当依法对养老服务设施规划、设计、施工、监理、验收、移交等环节实施全过程监督管理。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_67 : Rule :=
  ⟨"县级以上人民政府自然资源、住房城乡建设和民政等部门", "依法对养老服务设施规划、设计、施工、监理、验收、移交等环节实施全过程监督管理", .duty⟩
theorem rule_9d2660b36a4d_67 (e : Evidence) :
    review check_9d2660b36a4d_67 e = finding check_9d2660b36a4d_67.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_67.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_67.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_67.office check_9d2660b36a4d_67.remit = .yes :=
  seen_iff check_9d2660b36a4d_67 e
example : tests check_9d2660b36a4d_67 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第六十九条（节选）　县级以上人民政府民政部门应当建立健全养老机构等级评定和养老服务质量评估制度，定期组织或者委托第三方专业机构等，对养老机构进行等级评定和养老服务质量评估。
机构身份与应办事项记录
-/
def check_9d2660b36a4d_69 : Rule :=
  ⟨"县级以上人民政府民政部门", "建立健全养老机构等级评定和养老服务质量评估制度，定期组织或者委托第三方专业机构等，对养老机构进行等级评定和养老服务质量评估", .duty⟩
theorem rule_9d2660b36a4d_69 (e : Evidence) :
    review check_9d2660b36a4d_69 e = finding check_9d2660b36a4d_69.role true ↔ e.sameCase = true ∧
    e.identity check_9d2660b36a4d_69.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d2660b36a4d_69.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d2660b36a4d_69.office check_9d2660b36a4d_69.remit = .yes :=
  seen_iff check_9d2660b36a4d_69 e
example : tests check_9d2660b36a4d_69 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第三条（节选）　县级以上人民政府应当加强对农业机械化促进工作的领导，把发展农业机械化纳入国民经济和社会发展计划，逐步增加对农业机械化的资金投入，加强农业机械化服务体系、安全保障体系和基础设施建设，支持农业机械化新技术、新产品推广应用，促进农业机械化的发展。
机构身份与应办事项记录
-/
def check_b059cde410f3_3 : Rule :=
  ⟨"县级以上人民政府", "加强对农业机械化促进工作的领导，把发展农业机械化纳入国民经济和社会发展计划，逐步增加对农业机械化的资金投入，加强农业机械化服务体系、安全保障体系和基础设施建设，支持农业机械化新技术、新产品推广应用，促进农业机械化的发展", .duty⟩
theorem rule_b059cde410f3_3 (e : Evidence) :
    review check_b059cde410f3_3 e = finding check_b059cde410f3_3.role true ↔ e.sameCase = true ∧
    e.identity check_b059cde410f3_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b059cde410f3_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b059cde410f3_3.office check_b059cde410f3_3.remit = .yes :=
  seen_iff check_b059cde410f3_3 e
example : tests check_b059cde410f3_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第七条（节选）　县级人民政府应当合理配置基层农业机械化技术推广专业人员。
机构身份与应办事项记录
-/
def check_b059cde410f3_7 : Rule :=
  ⟨"县级人民政府", "合理配置基层农业机械化技术推广专业人员", .duty⟩
theorem rule_b059cde410f3_7 (e : Evidence) :
    review check_b059cde410f3_7 e = finding check_b059cde410f3_7.role true ↔ e.sameCase = true ∧
    e.identity check_b059cde410f3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b059cde410f3_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b059cde410f3_7.office check_b059cde410f3_7.remit = .yes :=
  seen_iff check_b059cde410f3_7 e
example : tests check_b059cde410f3_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第十一条（节选）　各级人民政府应当鼓励和扶持农民以及其他从事农业生产经营的组织和个人实行农业机械联合经营或者合作经营，扶持农业机械专业合作社、作业公司、租赁公司、作业服务协会、信息网络平台、中介组织等，建立健全农业机械化服务体系，推动农业机械化服务向市场化、规模化、信息化、产业化、社会化发展。
机构身份与应办事项记录
-/
def check_b059cde410f3_11 : Rule :=
  ⟨"各级人民政府", "鼓励和扶持农民以及其他从事农业生产经营的组织和个人实行农业机械联合经营或者合作经营，扶持农业机械专业合作社、作业公司、租赁公司、作业服务协会、信息网络平台、中介组织等，建立健全农业机械化服务体系，推动农业机械化服务向市场化、规模化、信息化、产业化、社会化发展", .duty⟩
theorem rule_b059cde410f3_11 (e : Evidence) :
    review check_b059cde410f3_11 e = finding check_b059cde410f3_11.role true ↔ e.sameCase = true ∧
    e.identity check_b059cde410f3_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b059cde410f3_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b059cde410f3_11.office check_b059cde410f3_11.remit = .yes :=
  seen_iff check_b059cde410f3_11 e
example : tests check_b059cde410f3_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第十三条（节选）　县级以上人民政府应当采取措施，推进农业机械化信息网络建设，完善农业机械化公益性信息收集与发布机制，及时提供公益性农业机械化信息服务。
机构身份与应办事项记录
-/
def check_b059cde410f3_13 : Rule :=
  ⟨"县级以上人民政府", "采取措施，推进农业机械化信息网络建设，完善农业机械化公益性信息收集与发布机制，及时提供公益性农业机械化信息服务", .duty⟩
theorem rule_b059cde410f3_13 (e : Evidence) :
    review check_b059cde410f3_13 e = finding check_b059cde410f3_13.role true ↔ e.sameCase = true ∧
    e.identity check_b059cde410f3_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b059cde410f3_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b059cde410f3_13.office check_b059cde410f3_13.remit = .yes :=
  seen_iff check_b059cde410f3_13 e
example : tests check_b059cde410f3_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第十四条（节选）　县级以上人民政府农业机械化主管部门负责农业机械化服务体系的建设规划和监督管理，鼓励和引导农业机械服务组织开展农业机械示范推广、技术培训以及信息、中介、销售、维修等服务。
机构身份与职责记录
-/
def check_b059cde410f3_14 : Rule :=
  ⟨"县级以上人民政府农业机械化主管部门", "农业机械化服务体系的建设规划和监督管理，鼓励和引导农业机械服务组织开展农业机械示范推广、技术培训以及信息、中介、销售、维修等服务", .responsible⟩
theorem rule_b059cde410f3_14 (e : Evidence) :
    review check_b059cde410f3_14 e = finding check_b059cde410f3_14.role true ↔ e.sameCase = true ∧
    e.identity check_b059cde410f3_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b059cde410f3_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b059cde410f3_14.office check_b059cde410f3_14.remit = .yes :=
  seen_iff check_b059cde410f3_14 e
example : tests check_b059cde410f3_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第十七条（节选）　县级以上人民政府应当将农业机械科研开发纳入科学和技术发展规划，结合实际制定优惠政策和扶持措施，加强农业机械科研平台建设。
机构身份与应办事项记录
-/
def check_b059cde410f3_17 : Rule :=
  ⟨"县级以上人民政府", "将农业机械科研开发纳入科学和技术发展规划，结合实际制定优惠政策和扶持措施，加强农业机械科研平台建设", .duty⟩
theorem rule_b059cde410f3_17 (e : Evidence) :
    review check_b059cde410f3_17 e = finding check_b059cde410f3_17.role true ↔ e.sameCase = true ∧
    e.identity check_b059cde410f3_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b059cde410f3_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b059cde410f3_17.office check_b059cde410f3_17.remit = .yes :=
  seen_iff check_b059cde410f3_17 e
example : tests check_b059cde410f3_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第二十一条（节选）　县级以上人民政府农业机械化主管部门应当及时处理农业机械产品质量、作业质量、维修质量和服务质量投诉。
机构身份与应办事项记录
-/
def check_b059cde410f3_21 : Rule :=
  ⟨"县级以上人民政府农业机械化主管部门", "及时处理农业机械产品质量、作业质量、维修质量和服务质量投诉", .duty⟩
theorem rule_b059cde410f3_21 (e : Evidence) :
    review check_b059cde410f3_21 e = finding check_b059cde410f3_21.role true ↔ e.sameCase = true ∧
    e.identity check_b059cde410f3_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b059cde410f3_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b059cde410f3_21.office check_b059cde410f3_21.remit = .yes :=
  seen_iff check_b059cde410f3_21 e
example : tests check_b059cde410f3_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第二十五条（节选）　县级人民政府应当提高补贴服务质量和效率，简化补贴发放程序，推进农业机械补贴服务窗口逐步向农村延伸设置。
机构身份与应办事项记录
-/
def check_b059cde410f3_25 : Rule :=
  ⟨"县级人民政府", "提高补贴服务质量和效率，简化补贴发放程序，推进农业机械补贴服务窗口逐步向农村延伸设置", .duty⟩
theorem rule_b059cde410f3_25 (e : Evidence) :
    review check_b059cde410f3_25 e = finding check_b059cde410f3_25.role true ↔ e.sameCase = true ∧
    e.identity check_b059cde410f3_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b059cde410f3_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b059cde410f3_25.office check_b059cde410f3_25.remit = .yes :=
  seen_iff check_b059cde410f3_25 e
example : tests check_b059cde410f3_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第二十六条（节选）　县级以上人民政府可以采用贷款贴息方式，引导金融机构向购置农业机械、开展农业机械作业服务以及从事农业机械科研开发、技术创新的组织和个人提供贷款。
机构身份与可选事项记录
-/
def check_b059cde410f3_26 : Rule :=
  ⟨"县级以上人民政府", "采用贷款贴息方式，引导金融机构向购置农业机械、开展农业机械作业服务以及从事农业机械科研开发、技术创新的组织和个人提供贷款", .permission⟩
theorem rule_b059cde410f3_26 (e : Evidence) :
    review check_b059cde410f3_26 e = finding check_b059cde410f3_26.role true ↔ e.sameCase = true ∧
    e.identity check_b059cde410f3_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b059cde410f3_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b059cde410f3_26.office check_b059cde410f3_26.remit = .yes :=
  seen_iff check_b059cde410f3_26 e
example : tests check_b059cde410f3_26 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第六条（节选）　各级人民政府应当加强对农业机械安全监督管理工作的领导，有关部门依照各自职责，配合农业机械主管部门及其农机监理机构做好农业机械安全监督管理工作。
机构身份与应办事项记录
-/
def check_db16ac8789e5_6 : Rule :=
  ⟨"各级人民政府", "加强对农业机械安全监督管理工作的领导，有关部门依照各自职责，配合农业机械主管部门及其农机监理机构做好农业机械安全监督管理工作", .duty⟩
theorem rule_db16ac8789e5_6 (e : Evidence) :
    review check_db16ac8789e5_6 e = finding check_db16ac8789e5_6.role true ↔ e.sameCase = true ∧
    e.identity check_db16ac8789e5_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db16ac8789e5_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db16ac8789e5_6.office check_db16ac8789e5_6.remit = .yes :=
  seen_iff check_db16ac8789e5_6 e
example : tests check_db16ac8789e5_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第三条（节选）　各级人民政府应当将农业环境保护纳入国民经济和社会发展规划，对本行政区域的农业环境质量负责。
机构身份与应办事项记录
-/
def check_38c2bb4ab0e1_3 : Rule :=
  ⟨"各级人民政府", "将农业环境保护纳入国民经济和社会发展规划，对本行政区域的农业环境质量负责", .duty⟩
theorem rule_38c2bb4ab0e1_3 (e : Evidence) :
    review check_38c2bb4ab0e1_3 e = finding check_38c2bb4ab0e1_3.role true ↔ e.sameCase = true ∧
    e.identity check_38c2bb4ab0e1_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_38c2bb4ab0e1_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_38c2bb4ab0e1_3.office check_38c2bb4ab0e1_3.remit = .yes :=
  seen_iff check_38c2bb4ab0e1_3 e
example : tests check_38c2bb4ab0e1_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第十二条（节选）　农业行政主管部门可以对污染和破坏农业环境的单位或者个人进行现场检查。
机构身份与可选事项记录
-/
def check_38c2bb4ab0e1_12 : Rule :=
  ⟨"农业行政主管部门", "对污染和破坏农业环境的单位或者个人进行现场检查", .permission⟩
theorem rule_38c2bb4ab0e1_12 (e : Evidence) :
    review check_38c2bb4ab0e1_12 e = finding check_38c2bb4ab0e1_12.role true ↔ e.sameCase = true ∧
    e.identity check_38c2bb4ab0e1_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_38c2bb4ab0e1_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_38c2bb4ab0e1_12.office check_38c2bb4ab0e1_12.remit = .yes :=
  seen_iff check_38c2bb4ab0e1_12 e
example : tests check_38c2bb4ab0e1_12 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第十五条（节选）　县级以上人民政府应当根据当地农业自然资源状况和农业环境保护要求，合理调整农业生产结构，因地制宜开展生态建设，改善农业环境质量。
机构身份与应办事项记录
-/
def check_38c2bb4ab0e1_15 : Rule :=
  ⟨"县级以上人民政府", "根据当地农业自然资源状况和农业环境保护要求，合理调整农业生产结构，因地制宜开展生态建设，改善农业环境质量", .duty⟩
theorem rule_38c2bb4ab0e1_15 (e : Evidence) :
    review check_38c2bb4ab0e1_15 e = finding check_38c2bb4ab0e1_15.role true ↔ e.sameCase = true ∧
    e.identity check_38c2bb4ab0e1_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_38c2bb4ab0e1_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_38c2bb4ab0e1_15.office check_38c2bb4ab0e1_15.remit = .yes :=
  seen_iff check_38c2bb4ab0e1_15 e
example : tests check_38c2bb4ab0e1_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第三十二条（节选）　县级以上人民政府农业农村、科技、市场监督管理等有关部门应当加强种业知识产权保护，优化种业科技成果转移转化服务，健全种业科技成果权益分配机制，推动科技人员在科技成果转化收益分配上享有更大自主权。
机构身份与应办事项记录
-/
def check_d4664004c6ae_32 : Rule :=
  ⟨"县级以上人民政府农业农村、科技、市场监督管理等有关部门", "加强种业知识产权保护，优化种业科技成果转移转化服务，健全种业科技成果权益分配机制，推动科技人员在科技成果转化收益分配上享有更大自主权", .duty⟩
theorem rule_d4664004c6ae_32 (e : Evidence) :
    review check_d4664004c6ae_32 e = finding check_d4664004c6ae_32.role true ↔ e.sameCase = true ∧
    e.identity check_d4664004c6ae_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4664004c6ae_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4664004c6ae_32.office check_d4664004c6ae_32.remit = .yes :=
  seen_iff check_d4664004c6ae_32 e
example : tests check_d4664004c6ae_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第四条（节选）　县级以上人民政府应当将发展农村供水事业纳入国民经济和社会发展规划,加大对农村供水工程建设和运行管护的投入,保障农村供水用水。
机构身份与应办事项记录
-/
def check_a762b80d8c52_4 : Rule :=
  ⟨"县级以上人民政府", "将发展农村供水事业纳入国民经济和社会发展规划,加大对农村供水工程建设和运行管护的投入,保障农村供水用水", .duty⟩
theorem rule_a762b80d8c52_4 (e : Evidence) :
    review check_a762b80d8c52_4 e = finding check_a762b80d8c52_4.role true ↔ e.sameCase = true ∧
    e.identity check_a762b80d8c52_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a762b80d8c52_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a762b80d8c52_4.office check_a762b80d8c52_4.remit = .yes :=
  seen_iff check_a762b80d8c52_4 e
example : tests check_a762b80d8c52_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内农村供水工程建设以及运行管护的监督管理工作。
机构身份与职责记录
-/
def check_a762b80d8c52_5 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "本行政区域内农村供水工程建设以及运行管护的监督管理工作", .responsible⟩
theorem rule_a762b80d8c52_5 (e : Evidence) :
    review check_a762b80d8c52_5 e = finding check_a762b80d8c52_5.role true ↔ e.sameCase = true ∧
    e.identity check_a762b80d8c52_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a762b80d8c52_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a762b80d8c52_5.office check_a762b80d8c52_5.remit = .yes :=
  seen_iff check_a762b80d8c52_5 e
example : tests check_a762b80d8c52_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第八条（节选）　各级人民政府以及有关主管部门应当加强农村饮用水安全宣传工作,提高农村居民的饮用水安全和节约用水、保护供水设施意识。
机构身份与应办事项记录
-/
def check_a762b80d8c52_8 : Rule :=
  ⟨"各级人民政府以及有关主管部门", "加强农村饮用水安全宣传工作,提高农村居民的饮用水安全和节约用水、保护供水设施意识", .duty⟩
theorem rule_a762b80d8c52_8 (e : Evidence) :
    review check_a762b80d8c52_8 e = finding check_a762b80d8c52_8.role true ↔ e.sameCase = true ∧
    e.identity check_a762b80d8c52_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a762b80d8c52_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a762b80d8c52_8.office check_a762b80d8c52_8.remit = .yes :=
  seen_iff check_a762b80d8c52_8 e
example : tests check_a762b80d8c52_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第十八条（节选）　县级人民政府应当对农村供水工程维修养护给予资金支持,并多渠道筹集农村供水工程维修养护资金,专项用于农村供水工程的维修养护。
机构身份与应办事项记录
-/
def check_a762b80d8c52_18 : Rule :=
  ⟨"县级人民政府", "对农村供水工程维修养护给予资金支持,并多渠道筹集农村供水工程维修养护资金,专项用于农村供水工程的维修养护", .duty⟩
theorem rule_a762b80d8c52_18 (e : Evidence) :
    review check_a762b80d8c52_18 e = finding check_a762b80d8c52_18.role true ↔ e.sameCase = true ∧
    e.identity check_a762b80d8c52_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a762b80d8c52_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a762b80d8c52_18.office check_a762b80d8c52_18.remit = .yes :=
  seen_iff check_a762b80d8c52_18 e
example : tests check_a762b80d8c52_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第二十条（节选）　县级以上人民政府应当采取水土保持、生态保护和修复、水质净化等措施,保持和改善农村供水水源地水生态环境。
机构身份与应办事项记录
-/
def check_a762b80d8c52_20 : Rule :=
  ⟨"县级以上人民政府", "采取水土保持、生态保护和修复、水质净化等措施,保持和改善农村供水水源地水生态环境", .duty⟩
theorem rule_a762b80d8c52_20 (e : Evidence) :
    review check_a762b80d8c52_20 e = finding check_a762b80d8c52_20.role true ↔ e.sameCase = true ∧
    e.identity check_a762b80d8c52_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a762b80d8c52_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a762b80d8c52_20.office check_a762b80d8c52_20.remit = .yes :=
  seen_iff check_a762b80d8c52_20 e
example : tests check_a762b80d8c52_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第四条（节选）　县级以上人民政府应当加强对农村公路工作的组织领导，将农村公路的发展纳入当地国民经济和社会发展规划，建立健全农村公路规划、建设、养护、运营和管理体制，协调解决农村公路工作的重大问题，促进本行政区域内农村公路协调可持续发展。
机构身份与应办事项记录
-/
def check_b794883fe0ab_4 : Rule :=
  ⟨"县级以上人民政府", "加强对农村公路工作的组织领导，将农村公路的发展纳入当地国民经济和社会发展规划，建立健全农村公路规划、建设、养护、运营和管理体制，协调解决农村公路工作的重大问题，促进本行政区域内农村公路协调可持续发展", .duty⟩
theorem rule_b794883fe0ab_4 (e : Evidence) :
    review check_b794883fe0ab_4 e = finding check_b794883fe0ab_4.role true ↔ e.sameCase = true ∧
    e.identity check_b794883fe0ab_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b794883fe0ab_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b794883fe0ab_4.office check_b794883fe0ab_4.remit = .yes :=
  seen_iff check_b794883fe0ab_4 e
example : tests check_b794883fe0ab_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第七条（节选）　县级以上人民政府应当将农村公路规划、建设、养护、运营和管理经费列入本级财政预算，结合物价、里程、财力等因素，建立以财政预算安排为主、其他渠道筹措为辅的资金筹措机制，并建立健全农村公路资金管理制度，实行预算绩效管理，提高资金使用效能。
机构身份与应办事项记录
-/
def check_b794883fe0ab_7 : Rule :=
  ⟨"县级以上人民政府", "将农村公路规划、建设、养护、运营和管理经费列入本级财政预算，结合物价、里程、财力等因素，建立以财政预算安排为主、其他渠道筹措为辅的资金筹措机制，并建立健全农村公路资金管理制度，实行预算绩效管理，提高资金使用效能", .duty⟩
theorem rule_b794883fe0ab_7 (e : Evidence) :
    review check_b794883fe0ab_7 e = finding check_b794883fe0ab_7.role true ↔ e.sameCase = true ∧
    e.identity check_b794883fe0ab_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b794883fe0ab_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b794883fe0ab_7.office check_b794883fe0ab_7.remit = .yes :=
  seen_iff check_b794883fe0ab_7 e
example : tests check_b794883fe0ab_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第十一条（节选）　县级人民政府交通运输主管部门应当会同同级有关部门依据经批准的农村公路规划，编制建设项目库，统筹考虑财政投入、经济和社会发展等因素，编制农村公路年度投资计划。
机构身份与应办事项记录
-/
def check_b794883fe0ab_11 : Rule :=
  ⟨"县级人民政府交通运输主管部门", "会同同级有关部门依据经批准的农村公路规划，编制建设项目库，统筹考虑财政投入、经济和社会发展等因素，编制农村公路年度投资计划", .duty⟩
theorem rule_b794883fe0ab_11 (e : Evidence) :
    review check_b794883fe0ab_11 e = finding check_b794883fe0ab_11.role true ↔ e.sameCase = true ∧
    e.identity check_b794883fe0ab_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b794883fe0ab_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b794883fe0ab_11.office check_b794883fe0ab_11.remit = .yes :=
  seen_iff check_b794883fe0ab_11 e
example : tests check_b794883fe0ab_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第十四条（节选）　县级人民政府应当逐步完善现有农村公路的招呼站、便民候车亭等公路附属设施，并根据农村经济和社会发展需要，配套完善农村客运站。
机构身份与应办事项记录
-/
def check_b794883fe0ab_14 : Rule :=
  ⟨"县级人民政府", "逐步完善现有农村公路的招呼站、便民候车亭等公路附属设施，并根据农村经济和社会发展需要，配套完善农村客运站", .duty⟩
theorem rule_b794883fe0ab_14 (e : Evidence) :
    review check_b794883fe0ab_14 e = finding check_b794883fe0ab_14.role true ↔ e.sameCase = true ∧
    e.identity check_b794883fe0ab_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b794883fe0ab_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b794883fe0ab_14.office check_b794883fe0ab_14.remit = .yes :=
  seen_iff check_b794883fe0ab_14 e
example : tests check_b794883fe0ab_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第十五条（节选）　县级以上人民政府应当发挥政府资金的引导作用，采取多种方式支持农村公路建设，并根据需要将农村公路建设纳入政府一般债券支持范围。
机构身份与应办事项记录
-/
def check_b794883fe0ab_15 : Rule :=
  ⟨"县级以上人民政府", "发挥政府资金的引导作用，采取多种方式支持农村公路建设，并根据需要将农村公路建设纳入政府一般债券支持范围", .duty⟩
theorem rule_b794883fe0ab_15 (e : Evidence) :
    review check_b794883fe0ab_15 e = finding check_b794883fe0ab_15.role true ↔ e.sameCase = true ∧
    e.identity check_b794883fe0ab_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b794883fe0ab_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b794883fe0ab_15.office check_b794883fe0ab_15.remit = .yes :=
  seen_iff check_b794883fe0ab_15 e
example : tests check_b794883fe0ab_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第十六条（节选）　设区的市、县级人民政府应当结合当地传统文化、特色农业、特色小镇及其他资源，推进农村客运发展，建设可提供客运、旅游、邮政、物流、电商、车辆维护等多功能服务的农村客运站，提高综合利用效率。
机构身份与应办事项记录
-/
def check_b794883fe0ab_16 : Rule :=
  ⟨"设区的市、县级人民政府", "结合当地传统文化、特色农业、特色小镇及其他资源，推进农村客运发展，建设可提供客运、旅游、邮政、物流、电商、车辆维护等多功能服务的农村客运站，提高综合利用效率", .duty⟩
theorem rule_b794883fe0ab_16 (e : Evidence) :
    review check_b794883fe0ab_16 e = finding check_b794883fe0ab_16.role true ↔ e.sameCase = true ∧
    e.identity check_b794883fe0ab_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b794883fe0ab_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b794883fe0ab_16.office check_b794883fe0ab_16.remit = .yes :=
  seen_iff check_b794883fe0ab_16 e
example : tests check_b794883fe0ab_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第十八条（节选）　农村公路建设项目的勘察、设计、施工、监理等从业单位应当具备相应资质。
机构身份与应办事项记录
-/
def check_b794883fe0ab_18 : Rule :=
  ⟨"农村公路建设项目的勘察、设计、施工、监理等从业单位", "具备相应资质", .duty⟩
theorem rule_b794883fe0ab_18 (e : Evidence) :
    review check_b794883fe0ab_18 e = finding check_b794883fe0ab_18.role true ↔ e.sameCase = true ∧
    e.identity check_b794883fe0ab_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b794883fe0ab_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b794883fe0ab_18.office check_b794883fe0ab_18.remit = .yes :=
  seen_iff check_b794883fe0ab_18 e
example : tests check_b794883fe0ab_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第二十二条（节选）　县级人民政府应当建立以政府公共财政投入为主的资金保障机制，将农村公路养护资金纳入本级财政预算，保障农村公路养护所需资金。
机构身份与应办事项记录
-/
def check_b794883fe0ab_22 : Rule :=
  ⟨"县级人民政府", "建立以政府公共财政投入为主的资金保障机制，将农村公路养护资金纳入本级财政预算，保障农村公路养护所需资金", .duty⟩
theorem rule_b794883fe0ab_22 (e : Evidence) :
    review check_b794883fe0ab_22 e = finding check_b794883fe0ab_22.role true ↔ e.sameCase = true ∧
    e.identity check_b794883fe0ab_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b794883fe0ab_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b794883fe0ab_22.office check_b794883fe0ab_22.remit = .yes :=
  seen_iff check_b794883fe0ab_22 e
example : tests check_b794883fe0ab_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处负责乡道、村道的日常养护，指派专职工作人员具体负责辖区内乡道、村道的养护工作，指导村（居）民委员会协助做好村道养护工作，并开展农村公路养护技能培训。
机构身份与职责记录
-/
def check_b794883fe0ab_23 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡道、村道的日常养护，指派专职工作人员具体负责辖区内乡道、村道的养护工作，指导村（居）民委员会协助做好村道养护工作，并开展农村公路养护技能培训", .responsible⟩
theorem rule_b794883fe0ab_23 (e : Evidence) :
    review check_b794883fe0ab_23 e = finding check_b794883fe0ab_23.role true ↔ e.sameCase = true ∧
    e.identity check_b794883fe0ab_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b794883fe0ab_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b794883fe0ab_23.office check_b794883fe0ab_23.remit = .yes :=
  seen_iff check_b794883fe0ab_23 e
example : tests check_b794883fe0ab_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第四十一条（节选）　县级以上人民政府交通运输主管部门负责对农村公路、公路用地、公路附属设施以及公路用地上的树木（以下统称公路路产）调查核实、登记造册，统一建立健全农村公路路产档案，逐步建立农村公路基础数据库，并及时更新农村公路路产档案登记信息。
机构身份与职责记录
-/
def check_b794883fe0ab_41 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "对农村公路、公路用地、公路附属设施以及公路用地上的树木（以下统称公路路产）调查核实、登记造册，统一建立健全农村公路路产档案，逐步建立农村公路基础数据库，并及时更新农村公路路产档案登记信息", .responsible⟩
theorem rule_b794883fe0ab_41 (e : Evidence) :
    review check_b794883fe0ab_41 e = finding check_b794883fe0ab_41.role true ↔ e.sameCase = true ∧
    e.identity check_b794883fe0ab_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b794883fe0ab_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b794883fe0ab_41.office check_b794883fe0ab_41.remit = .yes :=
  seen_iff check_b794883fe0ab_41 e
example : tests check_b794883fe0ab_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第四十七条（节选）　县级以上人民政府交通运输主管部门应当建立以质量为核心的农村公路勘察、设计、施工、养护、监理等单位信用评价机制，实施守信联合激励和失信联合惩戒，将信用记录按照国家有关规定纳入公共信用信息共享平台，并依法向社会公开。
机构身份与应办事项记录
-/
def check_b794883fe0ab_47 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "建立以质量为核心的农村公路勘察、设计、施工、养护、监理等单位信用评价机制，实施守信联合激励和失信联合惩戒，将信用记录按照国家有关规定纳入公共信用信息共享平台，并依法向社会公开", .duty⟩
theorem rule_b794883fe0ab_47 (e : Evidence) :
    review check_b794883fe0ab_47 e = finding check_b794883fe0ab_47.role true ↔ e.sameCase = true ∧
    e.identity check_b794883fe0ab_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b794883fe0ab_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b794883fe0ab_47.office check_b794883fe0ab_47.remit = .yes :=
  seen_iff check_b794883fe0ab_47 e
example : tests check_b794883fe0ab_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第四条（节选）　各级人民政府应当对农村能源建设作出统筹规划，将其纳入国民经济和社会发展中长期规划和年度计划，采取措施扶持农村能源建设事业。
机构身份与应办事项记录
-/
def check_81c1f7a66fad_4 : Rule :=
  ⟨"各级人民政府", "对农村能源建设作出统筹规划，将其纳入国民经济和社会发展中长期规划和年度计划，采取措施扶持农村能源建设事业", .duty⟩
theorem rule_81c1f7a66fad_4 (e : Evidence) :
    review check_81c1f7a66fad_4 e = finding check_81c1f7a66fad_4.role true ↔ e.sameCase = true ∧
    e.identity check_81c1f7a66fad_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81c1f7a66fad_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81c1f7a66fad_4.office check_81c1f7a66fad_4.remit = .yes :=
  seen_iff check_81c1f7a66fad_4 e
example : tests check_81c1f7a66fad_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第五条（节选）　乡镇人民政府负责本行政区域内农村能源建设与管理工作。
机构身份与职责记录
-/
def check_81c1f7a66fad_5 : Rule :=
  ⟨"乡镇人民政府", "本行政区域内农村能源建设与管理工作", .responsible⟩
theorem rule_81c1f7a66fad_5 (e : Evidence) :
    review check_81c1f7a66fad_5 e = finding check_81c1f7a66fad_5.role true ↔ e.sameCase = true ∧
    e.identity check_81c1f7a66fad_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81c1f7a66fad_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81c1f7a66fad_5.office check_81c1f7a66fad_5.remit = .yes :=
  seen_iff check_81c1f7a66fad_5 e
example : tests check_81c1f7a66fad_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第七条（节选）　各级人民政府应当根据本地的实际情况和财力，安排一定的专项资金，扶持、引导农村能源新技术、新设备、器材的研究与开发。
机构身份与应办事项记录
-/
def check_81c1f7a66fad_7 : Rule :=
  ⟨"各级人民政府", "根据本地的实际情况和财力，安排一定的专项资金，扶持、引导农村能源新技术、新设备、器材的研究与开发", .duty⟩
theorem rule_81c1f7a66fad_7 (e : Evidence) :
    review check_81c1f7a66fad_7 e = finding check_81c1f7a66fad_7.role true ↔ e.sameCase = true ∧
    e.identity check_81c1f7a66fad_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81c1f7a66fad_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81c1f7a66fad_7.office check_81c1f7a66fad_7.remit = .yes :=
  seen_iff check_81c1f7a66fad_7 e
example : tests check_81c1f7a66fad_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第十一条（节选）　各级农村能源主管部门应当协同农业、科技、环保等有关部门，加强对农作物秸秆的综合开发利用。
机构身份与应办事项记录
-/
def check_81c1f7a66fad_11 : Rule :=
  ⟨"各级农村能源主管部门", "协同农业、科技、环保等有关部门，加强对农作物秸秆的综合开发利用", .duty⟩
theorem rule_81c1f7a66fad_11 (e : Evidence) :
    review check_81c1f7a66fad_11 e = finding check_81c1f7a66fad_11.role true ↔ e.sameCase = true ∧
    e.identity check_81c1f7a66fad_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81c1f7a66fad_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81c1f7a66fad_11.office check_81c1f7a66fad_11.remit = .yes :=
  seen_iff check_81c1f7a66fad_11 e
example : tests check_81c1f7a66fad_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第二十条（节选）　县级以上农村能源主管部门应当对农村能源工程设施，进行定期或者不定期的质量监督检查。
机构身份与应办事项记录
-/
def check_81c1f7a66fad_20 : Rule :=
  ⟨"县级以上农村能源主管部门", "对农村能源工程设施，进行定期或者不定期的质量监督检查", .duty⟩
theorem rule_81c1f7a66fad_20 (e : Evidence) :
    review check_81c1f7a66fad_20 e = finding check_81c1f7a66fad_20.role true ↔ e.sameCase = true ∧
    e.identity check_81c1f7a66fad_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81c1f7a66fad_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81c1f7a66fad_20.office check_81c1f7a66fad_20.remit = .yes :=
  seen_iff check_81c1f7a66fad_20 e
example : tests check_81c1f7a66fad_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第十一条（节选）　农村集体经济组织有权决定集体资产实行承包、租赁、参股、联营、股份合作等经营方式。
机构身份与权利行使记录
-/
def check_7fdd8cbc6f7a_11 : Rule :=
  ⟨"农村集体经济组织", "决定集体资产实行承包、租赁、参股、联营、股份合作等经营方式", .entitlement⟩
theorem rule_7fdd8cbc6f7a_11 (e : Evidence) :
    review check_7fdd8cbc6f7a_11 e = finding check_7fdd8cbc6f7a_11.role true ↔ e.sameCase = true ∧
    e.identity check_7fdd8cbc6f7a_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fdd8cbc6f7a_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fdd8cbc6f7a_11.office check_7fdd8cbc6f7a_11.remit = .yes :=
  seen_iff check_7fdd8cbc6f7a_11 e
example : tests check_7fdd8cbc6f7a_11 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第十二条（节选）　承包或者租赁经营者必须按照合同规定及时交纳承包款或者租金。
机构身份与应办事项记录
-/
def check_7fdd8cbc6f7a_12 : Rule :=
  ⟨"承包或者租赁经营者", "按照合同规定及时交纳承包款或者租金", .duty⟩
theorem rule_7fdd8cbc6f7a_12 (e : Evidence) :
    review check_7fdd8cbc6f7a_12 e = finding check_7fdd8cbc6f7a_12.role true ↔ e.sameCase = true ∧
    e.identity check_7fdd8cbc6f7a_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fdd8cbc6f7a_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fdd8cbc6f7a_12.office check_7fdd8cbc6f7a_12.remit = .yes :=
  seen_iff check_7fdd8cbc6f7a_12 e
example : tests check_7fdd8cbc6f7a_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第二十一条（节选）　农村集体经济组织应当建立健全固定资产管理使用制度。
机构身份与应办事项记录
-/
def check_7fdd8cbc6f7a_21 : Rule :=
  ⟨"农村集体经济组织", "建立健全固定资产管理使用制度", .duty⟩
theorem rule_7fdd8cbc6f7a_21 (e : Evidence) :
    review check_7fdd8cbc6f7a_21 e = finding check_7fdd8cbc6f7a_21.role true ↔ e.sameCase = true ∧
    e.identity check_7fdd8cbc6f7a_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fdd8cbc6f7a_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fdd8cbc6f7a_21.office check_7fdd8cbc6f7a_21.remit = .yes :=
  seen_iff check_7fdd8cbc6f7a_21 e
example : tests check_7fdd8cbc6f7a_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第六条（节选）　县级以上人民政府人力资源社会保障行政部门应当会同工会、用人单位代表组织健全协调劳动人事关系三方机制，建立劳动人事争议处理平台，研究解决劳动人事争议重大问题，预防和化解劳动人事争议。
机构身份与应办事项记录
-/
def check_ee0877faad2f_6 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "会同工会、用人单位代表组织健全协调劳动人事关系三方机制，建立劳动人事争议处理平台，研究解决劳动人事争议重大问题，预防和化解劳动人事争议", .duty⟩
theorem rule_ee0877faad2f_6 (e : Evidence) :
    review check_ee0877faad2f_6 e = finding check_ee0877faad2f_6.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_6.office check_ee0877faad2f_6.remit = .yes :=
  seen_iff check_ee0877faad2f_6 e
example : tests check_ee0877faad2f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第十条（节选）　县级以上人民政府人力资源社会保障行政部门以及有关单位应当加快劳动人事争议预防、调解和仲裁信息化建设，提升劳动人事争议处理信息化水平。
机构身份与应办事项记录
-/
def check_ee0877faad2f_10 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门以及有关单位", "加快劳动人事争议预防、调解和仲裁信息化建设，提升劳动人事争议处理信息化水平", .duty⟩
theorem rule_ee0877faad2f_10 (e : Evidence) :
    review check_ee0877faad2f_10 e = finding check_ee0877faad2f_10.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_10.office check_ee0877faad2f_10.remit = .yes :=
  seen_iff check_ee0877faad2f_10 e
example : tests check_ee0877faad2f_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第十二条（节选）　处理劳动人事争议的有关单位可以邀请专家库的专家参与劳动人事争议处理，听取专家咨询意见或者建议。
机构身份与可选事项记录
-/
def check_ee0877faad2f_12 : Rule :=
  ⟨"处理劳动人事争议的有关单位", "邀请专家库的专家参与劳动人事争议处理，听取专家咨询意见或者建议", .permission⟩
theorem rule_ee0877faad2f_12 (e : Evidence) :
    review check_ee0877faad2f_12 e = finding check_ee0877faad2f_12.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_12.office check_ee0877faad2f_12.remit = .yes :=
  seen_iff check_ee0877faad2f_12 e
example : tests check_ee0877faad2f_12 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第十四条（节选）　各级人民政府应当建立健全构建和谐劳动关系的领导协调机制，开展和谐劳动关系创建活动，形成全社会协同参与的工作合力，预防发生劳动人事争议的矛盾和风险。
机构身份与应办事项记录
-/
def check_ee0877faad2f_14 : Rule :=
  ⟨"各级人民政府", "建立健全构建和谐劳动关系的领导协调机制，开展和谐劳动关系创建活动，形成全社会协同参与的工作合力，预防发生劳动人事争议的矛盾和风险", .duty⟩
theorem rule_ee0877faad2f_14 (e : Evidence) :
    review check_ee0877faad2f_14 e = finding check_ee0877faad2f_14.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_14.office check_ee0877faad2f_14.remit = .yes :=
  seen_iff check_ee0877faad2f_14 e
example : tests check_ee0877faad2f_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第十五条（节选）　县级以上人民政府人力资源社会保障行政部门、地方总工会应当加强劳动关系工作人员业务培训，提高队伍素质。
机构身份与应办事项记录
-/
def check_ee0877faad2f_15 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门、地方总工会", "加强劳动关系工作人员业务培训，提高队伍素质", .duty⟩
theorem rule_ee0877faad2f_15 (e : Evidence) :
    review check_ee0877faad2f_15 e = finding check_ee0877faad2f_15.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_15.office check_ee0877faad2f_15.remit = .yes :=
  seen_iff check_ee0877faad2f_15 e
example : tests check_ee0877faad2f_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第十七条（节选）　用人单位应当依法保障劳动者劳动报酬、休息休假、劳动安全卫生保护、社会保险等基本权益。
机构身份与应办事项记录
-/
def check_ee0877faad2f_17 : Rule :=
  ⟨"用人单位", "依法保障劳动者劳动报酬、休息休假、劳动安全卫生保护、社会保险等基本权益", .duty⟩
theorem rule_ee0877faad2f_17 (e : Evidence) :
    review check_ee0877faad2f_17 e = finding check_ee0877faad2f_17.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_17.office check_ee0877faad2f_17.remit = .yes :=
  seen_iff check_ee0877faad2f_17 e
example : tests check_ee0877faad2f_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第十九条（节选）　用人单位代表组织应当支持和指导用人单位开展劳动人事争议预防工作，教育和引导用人单位承担社会责任，依法维护用人单位和劳动者的合法权益。
机构身份与应办事项记录
-/
def check_ee0877faad2f_19 : Rule :=
  ⟨"用人单位代表组织", "支持和指导用人单位开展劳动人事争议预防工作，教育和引导用人单位承担社会责任，依法维护用人单位和劳动者的合法权益", .duty⟩
theorem rule_ee0877faad2f_19 (e : Evidence) :
    review check_ee0877faad2f_19 e = finding check_ee0877faad2f_19.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_19.office check_ee0877faad2f_19.remit = .yes :=
  seen_iff check_ee0877faad2f_19 e
example : tests check_ee0877faad2f_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第二十条（节选）　用人单位应当建立与劳动者的沟通协商机制，畅通劳动者诉求表达渠道，及时回应劳动者诉求。
机构身份与应办事项记录
-/
def check_ee0877faad2f_20 : Rule :=
  ⟨"用人单位", "建立与劳动者的沟通协商机制，畅通劳动者诉求表达渠道，及时回应劳动者诉求", .duty⟩
theorem rule_ee0877faad2f_20 (e : Evidence) :
    review check_ee0877faad2f_20 e = finding check_ee0877faad2f_20.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_20.office check_ee0877faad2f_20.remit = .yes :=
  seen_iff check_ee0877faad2f_20 e
example : tests check_ee0877faad2f_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第二十二条（节选）　有关人力资源社会保障行政部门以及其他有关行政部门、工会、用人单位代表组织应当根据需要或者用人单位、劳动者的请求，及时给予指导帮助。
机构身份与应办事项记录
-/
def check_ee0877faad2f_22 : Rule :=
  ⟨"有关人力资源社会保障行政部门以及其他有关行政部门、工会、用人单位代表组织", "根据需要或者用人单位、劳动者的请求，及时给予指导帮助", .duty⟩
theorem rule_ee0877faad2f_22 (e : Evidence) :
    review check_ee0877faad2f_22 e = finding check_ee0877faad2f_22.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_22.office check_ee0877faad2f_22.remit = .yes :=
  seen_iff check_ee0877faad2f_22 e
example : tests check_ee0877faad2f_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第二十三条（节选）　县级以上人民政府人力资源社会保障行政部门负责本辖区内人力资源社会保障领域严重失信人名单的具体实施管理工作，发展改革等部门对人力资源社会保障领域严重失信人依法予以限制和惩戒。
机构身份与职责记录
-/
def check_ee0877faad2f_23 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "本辖区内人力资源社会保障领域严重失信人名单的具体实施管理工作，发展改革等部门对人力资源社会保障领域严重失信人依法予以限制和惩戒", .responsible⟩
theorem rule_ee0877faad2f_23 (e : Evidence) :
    review check_ee0877faad2f_23 e = finding check_ee0877faad2f_23.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_23.office check_ee0877faad2f_23.remit = .yes :=
  seen_iff check_ee0877faad2f_23 e
example : tests check_ee0877faad2f_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第二十五条（节选）　县级以上人民政府人力资源社会保障行政部门应当会同地方总工会、用人单位代表组织等单位推动专业性劳动人事争议调解组织建设。
机构身份与应办事项记录
-/
def check_ee0877faad2f_25 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "会同地方总工会、用人单位代表组织等单位推动专业性劳动人事争议调解组织建设", .duty⟩
theorem rule_ee0877faad2f_25 (e : Evidence) :
    review check_ee0877faad2f_25 e = finding check_ee0877faad2f_25.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_25.office check_ee0877faad2f_25.remit = .yes :=
  seen_iff check_ee0877faad2f_25 e
example : tests check_ee0877faad2f_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第二十八条（节选）　县级以上人民政府人力资源社会保障行政部门会同地方总工会、用人单位代表组织等单位负责劳动人事争议调解员的业务培训工作，共同指导专业性劳动人事争议调解组织开展调解工作。
机构身份与职责记录
-/
def check_ee0877faad2f_28 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门会同地方总工会、用人单位代表组织等单位", "劳动人事争议调解员的业务培训工作，共同指导专业性劳动人事争议调解组织开展调解工作", .responsible⟩
theorem rule_ee0877faad2f_28 (e : Evidence) :
    review check_ee0877faad2f_28 e = finding check_ee0877faad2f_28.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_28.office check_ee0877faad2f_28.remit = .yes :=
  seen_iff check_ee0877faad2f_28 e
example : tests check_ee0877faad2f_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第三十四条（节选）　仲裁委员会应当建立仲裁员名册，从符合法律规定的仲裁员条件的人员中聘任专职仲裁员或者兼职仲裁员。
机构身份与应办事项记录
-/
def check_ee0877faad2f_34 : Rule :=
  ⟨"仲裁委员会", "建立仲裁员名册，从符合法律规定的仲裁员条件的人员中聘任专职仲裁员或者兼职仲裁员", .duty⟩
theorem rule_ee0877faad2f_34 (e : Evidence) :
    review check_ee0877faad2f_34 e = finding check_ee0877faad2f_34.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_34.office check_ee0877faad2f_34.remit = .yes :=
  seen_iff check_ee0877faad2f_34 e
example : tests check_ee0877faad2f_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第四条（节选）　县级以上市场监督管理部门负责对不正当竞争行为进行监督检查。
机构身份与职责记录
-/
def check_1249672d3bd7_4 : Rule :=
  ⟨"县级以上市场监督管理部门", "对不正当竞争行为进行监督检查", .responsible⟩
theorem rule_1249672d3bd7_4 (e : Evidence) :
    review check_1249672d3bd7_4 e = finding check_1249672d3bd7_4.role true ↔ e.sameCase = true ∧
    e.identity check_1249672d3bd7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1249672d3bd7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1249672d3bd7_4.office check_1249672d3bd7_4.remit = .yes :=
  seen_iff check_1249672d3bd7_4 e
example : tests check_1249672d3bd7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第五条（节选）　各级人民政府应当鼓励、支持和保护一切组织和个人对不正当竞争行为进行社会监督和舆论监督，保障监督检查部门依法履行职责。
机构身份与应办事项记录
-/
def check_1249672d3bd7_5 : Rule :=
  ⟨"各级人民政府", "鼓励、支持和保护一切组织和个人对不正当竞争行为进行社会监督和舆论监督，保障监督检查部门依法履行职责", .duty⟩
theorem rule_1249672d3bd7_5 (e : Evidence) :
    review check_1249672d3bd7_5 e = finding check_1249672d3bd7_5.role true ↔ e.sameCase = true ∧
    e.identity check_1249672d3bd7_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1249672d3bd7_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1249672d3bd7_5.office check_1249672d3bd7_5.remit = .yes :=
  seen_iff check_1249672d3bd7_5 e
example : tests check_1249672d3bd7_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第十条（节选）　广告经营者不得在明知或者应知的情况下，代理、设计、制作、发布虚假广告或者违法有奖销售广告。
机构身份与禁止事项记录
-/
def check_1249672d3bd7_10 : Rule :=
  ⟨"广告经营者", "在明知或者应知的情况下，代理、设计、制作、发布虚假广告或者违法有奖销售广告", .prohibition⟩
theorem rule_1249672d3bd7_10 (e : Evidence) :
    review check_1249672d3bd7_10 e = finding check_1249672d3bd7_10.role true ↔ e.sameCase = true ∧
    e.identity check_1249672d3bd7_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1249672d3bd7_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1249672d3bd7_10.office check_1249672d3bd7_10.remit = .yes :=
  seen_iff check_1249672d3bd7_10 e
example : tests check_1249672d3bd7_10 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第二十二条（节选）　上级监督检查部门可以直接查处下级监督检查部门管辖的案件。
机构身份与可选事项记录
-/
def check_1249672d3bd7_22 : Rule :=
  ⟨"上级监督检查部门", "直接查处下级监督检查部门管辖的案件", .permission⟩
theorem rule_1249672d3bd7_22 (e : Evidence) :
    review check_1249672d3bd7_22 e = finding check_1249672d3bd7_22.role true ↔ e.sameCase = true ∧
    e.identity check_1249672d3bd7_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1249672d3bd7_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1249672d3bd7_22.office check_1249672d3bd7_22.remit = .yes :=
  seen_iff check_1249672d3bd7_22 e
example : tests check_1249672d3bd7_22 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第七条（节选）　各级人民政府应当加强对古树名木保护科学研究工作的支持，推广应用科研成果，宣传普及保护知识，提高保护管理水平。
机构身份与应办事项记录
-/
def check_84cb87b14cc1_7 : Rule :=
  ⟨"各级人民政府", "加强对古树名木保护科学研究工作的支持，推广应用科研成果，宣传普及保护知识，提高保护管理水平", .duty⟩
theorem rule_84cb87b14cc1_7 (e : Evidence) :
    review check_84cb87b14cc1_7 e = finding check_84cb87b14cc1_7.role true ↔ e.sameCase = true ∧
    e.identity check_84cb87b14cc1_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84cb87b14cc1_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84cb87b14cc1_7.office check_84cb87b14cc1_7.remit = .yes :=
  seen_iff check_84cb87b14cc1_7 e
example : tests check_84cb87b14cc1_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第十条（节选）　古树名木主管部门应当对古树名木进行登记、编号、拍照、定位，建立图文档案，并根据古树名木生长、存活情况及时更新。
机构身份与应办事项记录
-/
def check_84cb87b14cc1_10 : Rule :=
  ⟨"古树名木主管部门", "对古树名木进行登记、编号、拍照、定位，建立图文档案，并根据古树名木生长、存活情况及时更新", .duty⟩
theorem rule_84cb87b14cc1_10 (e : Evidence) :
    review check_84cb87b14cc1_10 e = finding check_84cb87b14cc1_10.role true ↔ e.sameCase = true ∧
    e.identity check_84cb87b14cc1_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84cb87b14cc1_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84cb87b14cc1_10.office check_84cb87b14cc1_10.remit = .yes :=
  seen_iff check_84cb87b14cc1_10 e
example : tests check_84cb87b14cc1_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第十一条（节选）　接到报告的古树名木主管部门应当及时进行调查、认定和建档。
机构身份与应办事项记录
-/
def check_84cb87b14cc1_11 : Rule :=
  ⟨"接到报告的古树名木主管部门", "及时进行调查、认定和建档", .duty⟩
theorem rule_84cb87b14cc1_11 (e : Evidence) :
    review check_84cb87b14cc1_11 e = finding check_84cb87b14cc1_11.role true ↔ e.sameCase = true ∧
    e.identity check_84cb87b14cc1_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84cb87b14cc1_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84cb87b14cc1_11.office check_84cb87b14cc1_11.remit = .yes :=
  seen_iff check_84cb87b14cc1_11 e
example : tests check_84cb87b14cc1_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第十五条（节选）　县级人民政府古树名木主管部门应当根据古树名木资源普查、补充调查情况，确定树龄在八十年以上不满一百年的树木作为古树后续资源，参照三级古树的保护措施实行保护。
机构身份与应办事项记录
-/
def check_84cb87b14cc1_15 : Rule :=
  ⟨"县级人民政府古树名木主管部门", "根据古树名木资源普查、补充调查情况，确定树龄在八十年以上不满一百年的树木作为古树后续资源，参照三级古树的保护措施实行保护", .duty⟩
theorem rule_84cb87b14cc1_15 (e : Evidence) :
    review check_84cb87b14cc1_15 e = finding check_84cb87b14cc1_15.role true ↔ e.sameCase = true ∧
    e.identity check_84cb87b14cc1_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84cb87b14cc1_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84cb87b14cc1_15.office check_84cb87b14cc1_15.remit = .yes :=
  seen_iff check_84cb87b14cc1_15 e
example : tests check_84cb87b14cc1_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第十七条（节选）　古树名木主管部门应当自收到申请之日起十个工作日内作出决定。
机构身份与应办事项记录
-/
def check_84cb87b14cc1_17 : Rule :=
  ⟨"古树名木主管部门", "自收到申请之日起十个工作日内作出决定", .duty⟩
theorem rule_84cb87b14cc1_17 (e : Evidence) :
    review check_84cb87b14cc1_17 e = finding check_84cb87b14cc1_17.role true ↔ e.sameCase = true ∧
    e.identity check_84cb87b14cc1_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84cb87b14cc1_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84cb87b14cc1_17.office check_84cb87b14cc1_17.remit = .yes :=
  seen_iff check_84cb87b14cc1_17 e
example : tests check_84cb87b14cc1_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第十九条（节选）　县级人民政府古树名木主管部门应当与日常养护责任人签订日常养护协议，明确双方的权利和义务。
机构身份与应办事项记录
-/
def check_84cb87b14cc1_19 : Rule :=
  ⟨"县级人民政府古树名木主管部门", "与日常养护责任人签订日常养护协议，明确双方的权利和义务", .duty⟩
theorem rule_84cb87b14cc1_19 (e : Evidence) :
    review check_84cb87b14cc1_19 e = finding check_84cb87b14cc1_19.role true ↔ e.sameCase = true ∧
    e.identity check_84cb87b14cc1_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84cb87b14cc1_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84cb87b14cc1_19.office check_84cb87b14cc1_19.remit = .yes :=
  seen_iff check_84cb87b14cc1_19 e
example : tests check_84cb87b14cc1_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第二十四条（节选）　县级人民政府应当按照国务院古树名木主管部门的规定，划定古树名木保护范围，并依法公布。
机构身份与应办事项记录
-/
def check_84cb87b14cc1_24 : Rule :=
  ⟨"县级人民政府", "按照国务院古树名木主管部门的规定，划定古树名木保护范围，并依法公布", .duty⟩
theorem rule_84cb87b14cc1_24 (e : Evidence) :
    review check_84cb87b14cc1_24 e = finding check_84cb87b14cc1_24.role true ↔ e.sameCase = true ∧
    e.identity check_84cb87b14cc1_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84cb87b14cc1_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84cb87b14cc1_24.office check_84cb87b14cc1_24.remit = .yes :=
  seen_iff check_84cb87b14cc1_24 e
example : tests check_84cb87b14cc1_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第三十条（节选）　移出地和移入地古树名木主管部门应当办理移植登记，变更日常养护责任人。
机构身份与应办事项记录
-/
def check_84cb87b14cc1_30 : Rule :=
  ⟨"移出地和移入地古树名木主管部门", "办理移植登记，变更日常养护责任人", .duty⟩
theorem rule_84cb87b14cc1_30 (e : Evidence) :
    review check_84cb87b14cc1_30 e = finding check_84cb87b14cc1_30.role true ↔ e.sameCase = true ∧
    e.identity check_84cb87b14cc1_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84cb87b14cc1_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84cb87b14cc1_30.office check_84cb87b14cc1_30.remit = .yes :=
  seen_iff check_84cb87b14cc1_30 e
example : tests check_84cb87b14cc1_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第三十四条（节选）　古树名木主管部门应当组织专业技术人员进行确认，查明原因、提出处置意见报本级人民政府，并注销档案。
机构身份与应办事项记录
-/
def check_84cb87b14cc1_34 : Rule :=
  ⟨"古树名木主管部门", "组织专业技术人员进行确认，查明原因、提出处置意见报本级人民政府，并注销档案", .duty⟩
theorem rule_84cb87b14cc1_34 (e : Evidence) :
    review check_84cb87b14cc1_34 e = finding check_84cb87b14cc1_34.role true ↔ e.sameCase = true ∧
    e.identity check_84cb87b14cc1_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84cb87b14cc1_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84cb87b14cc1_34.office check_84cb87b14cc1_34.remit = .yes :=
  seen_iff check_84cb87b14cc1_34 e
example : tests check_84cb87b14cc1_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第九条（节选）　司法鉴定协会应当依照本条例和司法鉴定协会章程开展活动，对会员加强职业道德、行为规范以及执业技能等行业自律管理，依法保护会员的合法权益，维护有序竞争。
机构身份与应办事项记录
-/
def check_31a6894971ec_9 : Rule :=
  ⟨"司法鉴定协会", "依照本条例和司法鉴定协会章程开展活动，对会员加强职业道德、行为规范以及执业技能等行业自律管理，依法保护会员的合法权益，维护有序竞争", .duty⟩
theorem rule_31a6894971ec_9 (e : Evidence) :
    review check_31a6894971ec_9 e = finding check_31a6894971ec_9.role true ↔ e.sameCase = true ∧
    e.identity check_31a6894971ec_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31a6894971ec_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31a6894971ec_9.office check_31a6894971ec_9.remit = .yes :=
  seen_iff check_31a6894971ec_9 e
example : tests check_31a6894971ec_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第三十九条（节选）　司法行政部门应当依照有关规定进行调查处理。
机构身份与应办事项记录
-/
def check_31a6894971ec_39 : Rule :=
  ⟨"司法行政部门", "依照有关规定进行调查处理", .duty⟩
theorem rule_31a6894971ec_39 (e : Evidence) :
    review check_31a6894971ec_39 e = finding check_31a6894971ec_39.role true ↔ e.sameCase = true ∧
    e.identity check_31a6894971ec_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31a6894971ec_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31a6894971ec_39.office check_31a6894971ec_39.remit = .yes :=
  seen_iff check_31a6894971ec_39 e
example : tests check_31a6894971ec_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第七条（节选）　公民、法人和其他组织可以向常委会提出听取专项工作报告的议题建议。
机构身份与可选事项记录
-/
def check_4bcaa70420bf_7 : Rule :=
  ⟨"公民、法人和其他组织", "向常委会提出听取专项工作报告的议题建议", .permission⟩
theorem rule_4bcaa70420bf_7 (e : Evidence) :
    review check_4bcaa70420bf_7 e = finding check_4bcaa70420bf_7.role true ↔ e.sameCase = true ∧
    e.identity check_4bcaa70420bf_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4bcaa70420bf_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4bcaa70420bf_7.office check_4bcaa70420bf_7.remit = .yes :=
  seen_iff check_4bcaa70420bf_7 e
example : tests check_4bcaa70420bf_7 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第十三条（节选）　办事机构应当在常委会举行会议的七日前，将专项工作报告印发本级人大常委会组成人员。
机构身份与应办事项记录
-/
def check_4bcaa70420bf_13 : Rule :=
  ⟨"办事机构", "在常委会举行会议的七日前，将专项工作报告印发本级人大常委会组成人员", .duty⟩
theorem rule_4bcaa70420bf_13 (e : Evidence) :
    review check_4bcaa70420bf_13 e = finding check_4bcaa70420bf_13.role true ↔ e.sameCase = true ∧
    e.identity check_4bcaa70420bf_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4bcaa70420bf_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4bcaa70420bf_13.office check_4bcaa70420bf_13.remit = .yes :=
  seen_iff check_4bcaa70420bf_13 e
example : tests check_4bcaa70420bf_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第十一条（节选）　办事机构应当在执法检查开始三十日前，将执法检查工作方案通知“一府一委两院”，并向社会公开执法检查事项和执法检查组联系方式。
机构身份与应办事项记录
-/
def check_8472b5f24357_11 : Rule :=
  ⟨"办事机构", "在执法检查开始三十日前，将执法检查工作方案通知“一府一委两院”，并向社会公开执法检查事项和执法检查组联系方式", .duty⟩
theorem rule_8472b5f24357_11 (e : Evidence) :
    review check_8472b5f24357_11 e = finding check_8472b5f24357_11.role true ↔ e.sameCase = true ∧
    e.identity check_8472b5f24357_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8472b5f24357_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8472b5f24357_11.office check_8472b5f24357_11.remit = .yes :=
  seen_iff check_8472b5f24357_11 e
example : tests check_8472b5f24357_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第二十条（节选）　新闻单位应当对各级人大常委会的执法检查活动及时进行宣传报道。
机构身份与应办事项记录
-/
def check_8472b5f24357_20 : Rule :=
  ⟨"新闻单位", "对各级人大常委会的执法检查活动及时进行宣传报道", .duty⟩
theorem rule_8472b5f24357_20 (e : Evidence) :
    review check_8472b5f24357_20 e = finding check_8472b5f24357_20.role true ↔ e.sameCase = true ∧
    e.identity check_8472b5f24357_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8472b5f24357_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8472b5f24357_20.office check_8472b5f24357_20.remit = .yes :=
  seen_iff check_8472b5f24357_20 e
example : tests check_8472b5f24357_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第六条（节选）　县级以上人民代表大会常务委员会应当加强对规范性文件备案审查工作的组织领导，加强备案审查制度和能力建设，加强备案审查信息化建设，推动健全备案审查统筹协调、衔接联动等工作机制。
机构身份与应办事项记录
-/
def check_e2d3e0481cbb_6 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "加强对规范性文件备案审查工作的组织领导，加强备案审查制度和能力建设，加强备案审查信息化建设，推动健全备案审查统筹协调、衔接联动等工作机制", .duty⟩
theorem rule_e2d3e0481cbb_6 (e : Evidence) :
    review check_e2d3e0481cbb_6 e = finding check_e2d3e0481cbb_6.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_6.office check_e2d3e0481cbb_6.remit = .yes :=
  seen_iff check_e2d3e0481cbb_6 e
example : tests check_e2d3e0481cbb_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第八条（节选）　制定机关应当建立健全工作机制，依照法定权限和程序制定、发布规范性文件，明确负责规范性文件报送备案工作的机构和人员，加强规范性文件报送备案工作。
机构身份与应办事项记录
-/
def check_e2d3e0481cbb_8 : Rule :=
  ⟨"制定机关", "建立健全工作机制，依照法定权限和程序制定、发布规范性文件，明确负责规范性文件报送备案工作的机构和人员，加强规范性文件报送备案工作", .duty⟩
theorem rule_e2d3e0481cbb_8 (e : Evidence) :
    review check_e2d3e0481cbb_8 e = finding check_e2d3e0481cbb_8.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_8.office check_e2d3e0481cbb_8.remit = .yes :=
  seen_iff check_e2d3e0481cbb_8 e
example : tests check_e2d3e0481cbb_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第十四条（节选）　备案审查工作机构应当对报送机关的报送工作进行督促检查，并对瞒报、迟报、漏报等情况予以通报。
机构身份与应办事项记录
-/
def check_e2d3e0481cbb_14 : Rule :=
  ⟨"备案审查工作机构", "对报送机关的报送工作进行督促检查，并对瞒报、迟报、漏报等情况予以通报", .duty⟩
theorem rule_e2d3e0481cbb_14 (e : Evidence) :
    review check_e2d3e0481cbb_14 e = finding check_e2d3e0481cbb_14.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_14.office check_e2d3e0481cbb_14.remit = .yes :=
  seen_iff check_e2d3e0481cbb_14 e
example : tests check_e2d3e0481cbb_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第十五条（节选）　县级以上人民代表大会常务委员会应当在每年第一季度通过门户网站向社会公布上一年度备案登记的规范性文件目录。
机构身份与应办事项记录
-/
def check_e2d3e0481cbb_15 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "在每年第一季度通过门户网站向社会公布上一年度备案登记的规范性文件目录", .duty⟩
theorem rule_e2d3e0481cbb_15 (e : Evidence) :
    review check_e2d3e0481cbb_15 e = finding check_e2d3e0481cbb_15.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_15.office check_e2d3e0481cbb_15.remit = .yes :=
  seen_iff check_e2d3e0481cbb_15 e
example : tests check_e2d3e0481cbb_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第十七条（节选）　县级以上人民代表大会常务委员会应当加强对备案登记的规范性文件的主动审查工作，健全主动审查的工作机制和方式，围绕贯彻落实国家和本地重大决策部署，针对规范性文件中存在的倾向性、典型性问题，突出审查重点，提高主动审查质量和效率。
机构身份与应办事项记录
-/
def check_e2d3e0481cbb_17 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "加强对备案登记的规范性文件的主动审查工作，健全主动审查的工作机制和方式，围绕贯彻落实国家和本地重大决策部署，针对规范性文件中存在的倾向性、典型性问题，突出审查重点，提高主动审查质量和效率", .duty⟩
theorem rule_e2d3e0481cbb_17 (e : Evidence) :
    review check_e2d3e0481cbb_17 e = finding check_e2d3e0481cbb_17.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_17.office check_e2d3e0481cbb_17.remit = .yes :=
  seen_iff check_e2d3e0481cbb_17 e
example : tests check_e2d3e0481cbb_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第二十二条（节选）　制定机关应当建立健全常态化清理工作机制，根据维护法制统一的原则和改革发展的需要，定期对制定的规范性文件开展清理，或者对有关规范性文件组织开展集中清理。
机构身份与应办事项记录
-/
def check_e2d3e0481cbb_22 : Rule :=
  ⟨"制定机关", "建立健全常态化清理工作机制，根据维护法制统一的原则和改革发展的需要，定期对制定的规范性文件开展清理，或者对有关规范性文件组织开展集中清理", .duty⟩
theorem rule_e2d3e0481cbb_22 (e : Evidence) :
    review check_e2d3e0481cbb_22 e = finding check_e2d3e0481cbb_22.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_22.office check_e2d3e0481cbb_22.remit = .yes :=
  seen_iff check_e2d3e0481cbb_22 e
example : tests check_e2d3e0481cbb_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第二十七条（节选）　备案审查工作机构负责对审查要求、审查建议进行接收、登记。
机构身份与职责记录
-/
def check_e2d3e0481cbb_27 : Rule :=
  ⟨"备案审查工作机构", "对审查要求、审查建议进行接收、登记", .responsible⟩
theorem rule_e2d3e0481cbb_27 (e : Evidence) :
    review check_e2d3e0481cbb_27 e = finding check_e2d3e0481cbb_27.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_27.office check_e2d3e0481cbb_27.remit = .yes :=
  seen_iff check_e2d3e0481cbb_27 e
example : tests check_e2d3e0481cbb_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第三十六条（节选）　制定机关应当将修改后的规范性文件、修改或者废止规范性文件的决定，依照本条例的有关规定，报送人民代表大会常务委员会备案。
机构身份与应办事项记录
-/
def check_e2d3e0481cbb_36 : Rule :=
  ⟨"制定机关", "将修改后的规范性文件、修改或者废止规范性文件的决定，依照本条例的有关规定，报送人民代表大会常务委员会备案", .duty⟩
theorem rule_e2d3e0481cbb_36 (e : Evidence) :
    review check_e2d3e0481cbb_36 e = finding check_e2d3e0481cbb_36.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_36.office check_e2d3e0481cbb_36.remit = .yes :=
  seen_iff check_e2d3e0481cbb_36 e
example : tests check_e2d3e0481cbb_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第四十三条（节选）　制定机关应当按照处理意见办理并反馈相关情况。
机构身份与应办事项记录
-/
def check_e2d3e0481cbb_43 : Rule :=
  ⟨"制定机关", "按照处理意见办理并反馈相关情况", .duty⟩
theorem rule_e2d3e0481cbb_43 (e : Evidence) :
    review check_e2d3e0481cbb_43 e = finding check_e2d3e0481cbb_43.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_43.office check_e2d3e0481cbb_43.remit = .yes :=
  seen_iff check_e2d3e0481cbb_43 e
example : tests check_e2d3e0481cbb_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第四十五条（节选）　县级以上人民代表大会常务委员会应当加强备案审查队伍建设，探索完善备案审查制度机制和方式方法，不断提高备案审查能力和工作质量。
机构身份与应办事项记录
-/
def check_e2d3e0481cbb_45 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "加强备案审查队伍建设，探索完善备案审查制度机制和方式方法，不断提高备案审查能力和工作质量", .duty⟩
theorem rule_e2d3e0481cbb_45 (e : Evidence) :
    review check_e2d3e0481cbb_45 e = finding check_e2d3e0481cbb_45.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_45.office check_e2d3e0481cbb_45.remit = .yes :=
  seen_iff check_e2d3e0481cbb_45 e
example : tests check_e2d3e0481cbb_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
