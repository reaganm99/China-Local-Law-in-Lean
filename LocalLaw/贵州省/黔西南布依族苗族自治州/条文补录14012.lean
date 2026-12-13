import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第六条（节选）　黔西南州人民政府和万峰湖保护区域县级人民政府应当将万峰湖保护所需经费列入本级财政年度预算。
机构身份与应办事项记录
-/
def check_aa39033faa96_6 : Rule :=
  ⟨"黔西南州人民政府和万峰湖保护区域县级人民政府", "将万峰湖保护所需经费列入本级财政年度预算", .duty⟩
theorem rule_aa39033faa96_6 (e : Evidence) :
    review check_aa39033faa96_6 e = finding check_aa39033faa96_6.role true ↔ e.sameCase = true ∧
    e.identity check_aa39033faa96_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa39033faa96_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa39033faa96_6.office check_aa39033faa96_6.remit = .yes :=
  seen_iff check_aa39033faa96_6 e
example : tests check_aa39033faa96_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第十一条（节选）　万峰湖保护区域县级以上人民政府及其有关部门应当积极探索保护与发展并重路径，促进与生态环境相适应的绿色农业、生态旅游等产业发展，利用资源优势打造特色鲜明的生态产品公用品牌，将各类生态产品纳入品牌范围，加强品牌培育和保护，提升生态产品的附加值和公信度。
机构身份与应办事项记录
-/
def check_aa39033faa96_11 : Rule :=
  ⟨"万峰湖保护区域县级以上人民政府及其有关部门", "积极探索保护与发展并重路径，促进与生态环境相适应的绿色农业、生态旅游等产业发展，利用资源优势打造特色鲜明的生态产品公用品牌，将各类生态产品纳入品牌范围，加强品牌培育和保护，提升生态产品的附加值和公信度", .duty⟩
theorem rule_aa39033faa96_11 (e : Evidence) :
    review check_aa39033faa96_11 e = finding check_aa39033faa96_11.role true ↔ e.sameCase = true ∧
    e.identity check_aa39033faa96_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa39033faa96_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa39033faa96_11.office check_aa39033faa96_11.remit = .yes :=
  seen_iff check_aa39033faa96_11 e
example : tests check_aa39033faa96_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第十三条（节选）　兴义市人民政府和安龙县人民政府应当加强万峰湖交通安全管理。
机构身份与应办事项记录
-/
def check_aa39033faa96_13 : Rule :=
  ⟨"兴义市人民政府和安龙县人民政府", "加强万峰湖交通安全管理", .duty⟩
theorem rule_aa39033faa96_13 (e : Evidence) :
    review check_aa39033faa96_13 e = finding check_aa39033faa96_13.role true ↔ e.sameCase = true ∧
    e.identity check_aa39033faa96_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa39033faa96_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa39033faa96_13.office check_aa39033faa96_13.remit = .yes :=
  seen_iff check_aa39033faa96_13 e
example : tests check_aa39033faa96_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第十六条（节选）　万峰湖保护区域县级人民政府应当建立漂浮物、污染物和影响水环境的水生植物打捞清理责任机制。
机构身份与应办事项记录
-/
def check_aa39033faa96_16 : Rule :=
  ⟨"万峰湖保护区域县级人民政府", "建立漂浮物、污染物和影响水环境的水生植物打捞清理责任机制", .duty⟩
theorem rule_aa39033faa96_16 (e : Evidence) :
    review check_aa39033faa96_16 e = finding check_aa39033faa96_16.role true ↔ e.sameCase = true ∧
    e.identity check_aa39033faa96_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aa39033faa96_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aa39033faa96_16.office check_aa39033faa96_16.remit = .yes :=
  seen_iff check_aa39033faa96_16 e
example : tests check_aa39033faa96_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第四条（节选）　县级以上人民政府应当加强对农民工人身损害救助服务工作的组织领导，明确有关部门和单位职责，建立健全咨询疏导、调查核实、救助服务、举报投诉、信息共享、日常监管等工作机制，协调办理重大疑难、跨部门、跨区域协作等事宜。
机构身份与应办事项记录
-/
def check_f4e25d1c64d6_4 : Rule :=
  ⟨"县级以上人民政府", "加强对农民工人身损害救助服务工作的组织领导，明确有关部门和单位职责，建立健全咨询疏导、调查核实、救助服务、举报投诉、信息共享、日常监管等工作机制，协调办理重大疑难、跨部门、跨区域协作等事宜", .duty⟩
theorem rule_f4e25d1c64d6_4 (e : Evidence) :
    review check_f4e25d1c64d6_4 e = finding check_f4e25d1c64d6_4.role true ↔ e.sameCase = true ∧
    e.identity check_f4e25d1c64d6_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f4e25d1c64d6_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f4e25d1c64d6_4.office check_f4e25d1c64d6_4.remit = .yes :=
  seen_iff check_f4e25d1c64d6_4 e
example : tests check_f4e25d1c64d6_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第十条（节选）　县级以上人民政府应当将农民工人身损害救助服务工作经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_f4e25d1c64d6_10 : Rule :=
  ⟨"县级以上人民政府", "将农民工人身损害救助服务工作经费列入本级财政预算", .duty⟩
theorem rule_f4e25d1c64d6_10 (e : Evidence) :
    review check_f4e25d1c64d6_10 e = finding check_f4e25d1c64d6_10.role true ↔ e.sameCase = true ∧
    e.identity check_f4e25d1c64d6_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f4e25d1c64d6_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f4e25d1c64d6_10.office check_f4e25d1c64d6_10.remit = .yes :=
  seen_iff check_f4e25d1c64d6_10 e
example : tests check_f4e25d1c64d6_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第十一条（节选）　县级以上人民政府可以依托劳务协作组织或者有关派出单位等，为农民工人身损害提供救助服务。
机构身份与可选事项记录
-/
def check_f4e25d1c64d6_11 : Rule :=
  ⟨"县级以上人民政府", "依托劳务协作组织或者有关派出单位等，为农民工人身损害提供救助服务", .permission⟩
theorem rule_f4e25d1c64d6_11 (e : Evidence) :
    review check_f4e25d1c64d6_11 e = finding check_f4e25d1c64d6_11.role true ↔ e.sameCase = true ∧
    e.identity check_f4e25d1c64d6_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f4e25d1c64d6_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f4e25d1c64d6_11.office check_f4e25d1c64d6_11.remit = .yes :=
  seen_iff check_f4e25d1c64d6_11 e
example : tests check_f4e25d1c64d6_11 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当持续开展反餐饮浪费的宣传教育，协同有关部门开展监督管理、统计调查等工作，指导村民委员会、居民委员会开展反餐饮浪费工作。
机构身份与应办事项记录
-/
def check_5ecfb808a05d_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "持续开展反餐饮浪费的宣传教育，协同有关部门开展监督管理、统计调查等工作，指导村民委员会、居民委员会开展反餐饮浪费工作", .duty⟩
theorem rule_5ecfb808a05d_4 (e : Evidence) :
    review check_5ecfb808a05d_4 e = finding check_5ecfb808a05d_4.role true ↔ e.sameCase = true ∧
    e.identity check_5ecfb808a05d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ecfb808a05d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ecfb808a05d_4.office check_5ecfb808a05d_4.remit = .yes :=
  seen_iff check_5ecfb808a05d_4 e
example : tests check_5ecfb808a05d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第五条（节选）　发展改革部门应当加强对反餐饮浪费工作的组织协调，会同有关部门每年分析评估餐饮浪费情况，整体部署反餐饮浪费工作。
机构身份与应办事项记录
-/
def check_5ecfb808a05d_5 : Rule :=
  ⟨"发展改革部门", "加强对反餐饮浪费工作的组织协调，会同有关部门每年分析评估餐饮浪费情况，整体部署反餐饮浪费工作", .duty⟩
theorem rule_5ecfb808a05d_5 (e : Evidence) :
    review check_5ecfb808a05d_5 e = finding check_5ecfb808a05d_5.role true ↔ e.sameCase = true ∧
    e.identity check_5ecfb808a05d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ecfb808a05d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ecfb808a05d_5.office check_5ecfb808a05d_5.remit = .yes :=
  seen_iff check_5ecfb808a05d_5 e
example : tests check_5ecfb808a05d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第六条（节选）　机关、人民团体、国有企业事业单位应当遵守公务接待、会议、培训、出差等用餐标准，杜绝公务活动用餐浪费。
机构身份与应办事项记录
-/
def check_5ecfb808a05d_6 : Rule :=
  ⟨"机关、人民团体、国有企业事业单位", "遵守公务接待、会议、培训、出差等用餐标准，杜绝公务活动用餐浪费", .duty⟩
theorem rule_5ecfb808a05d_6 (e : Evidence) :
    review check_5ecfb808a05d_6 e = finding check_5ecfb808a05d_6.role true ↔ e.sameCase = true ∧
    e.identity check_5ecfb808a05d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ecfb808a05d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ecfb808a05d_6.office check_5ecfb808a05d_6.remit = .yes :=
  seen_iff check_5ecfb808a05d_6 e
example : tests check_5ecfb808a05d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第八条（节选）　餐饮服务经营者不得诱导、误导消费者超量点餐。
机构身份与禁止事项记录
-/
def check_5ecfb808a05d_8 : Rule :=
  ⟨"餐饮服务经营者", "诱导、误导消费者超量点餐", .prohibition⟩
theorem rule_5ecfb808a05d_8 (e : Evidence) :
    review check_5ecfb808a05d_8 e = finding check_5ecfb808a05d_8.role true ↔ e.sameCase = true ∧
    e.identity check_5ecfb808a05d_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ecfb808a05d_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ecfb808a05d_8.office check_5ecfb808a05d_8.remit = .yes :=
  seen_iff check_5ecfb808a05d_8 e
example : tests check_5ecfb808a05d_8 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第十条（节选）　设有食堂的单位应当建立健全食堂用餐管理制度，制定、实施防止食品浪费措施，加强宣传教育，增强反食品浪费意识。
机构身份与应办事项记录
-/
def check_5ecfb808a05d_10 : Rule :=
  ⟨"设有食堂的单位", "建立健全食堂用餐管理制度，制定、实施防止食品浪费措施，加强宣传教育，增强反食品浪费意识", .duty⟩
theorem rule_5ecfb808a05d_10 (e : Evidence) :
    review check_5ecfb808a05d_10 e = finding check_5ecfb808a05d_10.role true ↔ e.sameCase = true ∧
    e.identity check_5ecfb808a05d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ecfb808a05d_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ecfb808a05d_10.office check_5ecfb808a05d_10.remit = .yes :=
  seen_iff check_5ecfb808a05d_10 e
example : tests check_5ecfb808a05d_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第十一条（节选）　旅游经营者应当引导游客文明、健康用餐。
机构身份与应办事项记录
-/
def check_5ecfb808a05d_11 : Rule :=
  ⟨"旅游经营者", "引导游客文明、健康用餐", .duty⟩
theorem rule_5ecfb808a05d_11 (e : Evidence) :
    review check_5ecfb808a05d_11 e = finding check_5ecfb808a05d_11.role true ↔ e.sameCase = true ∧
    e.identity check_5ecfb808a05d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ecfb808a05d_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ecfb808a05d_11.office check_5ecfb808a05d_11.remit = .yes :=
  seen_iff check_5ecfb808a05d_11 e
example : tests check_5ecfb808a05d_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第十四条（节选）　精神文明建设指导机构应当会同有关部门和单位将反餐饮浪费作为群众性精神文明创建活动内容，加强反餐饮浪费宣传教育，推动开展“光盘行动”。
机构身份与应办事项记录
-/
def check_5ecfb808a05d_14 : Rule :=
  ⟨"精神文明建设指导机构", "会同有关部门和单位将反餐饮浪费作为群众性精神文明创建活动内容，加强反餐饮浪费宣传教育，推动开展“光盘行动”", .duty⟩
theorem rule_5ecfb808a05d_14 (e : Evidence) :
    review check_5ecfb808a05d_14 e = finding check_5ecfb808a05d_14.role true ↔ e.sameCase = true ∧
    e.identity check_5ecfb808a05d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ecfb808a05d_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ecfb808a05d_14.office check_5ecfb808a05d_14.remit = .yes :=
  seen_iff check_5ecfb808a05d_14 e
example : tests check_5ecfb808a05d_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第五条（节选）　县级以上人民政府林业行政主管部门负责本行政区域内野生茶树资源保护管理工作，县级以上人民政府农业、国土等行政主管部门按照各自职责做好古茶树资源保护管理的有关工作。
机构身份与职责记录
-/
def check_6ef9ae6f3ce0_5 : Rule :=
  ⟨"县级以上人民政府林业行政主管部门", "本行政区域内野生茶树资源保护管理工作，县级以上人民政府农业、国土等行政主管部门按照各自职责做好古茶树资源保护管理的有关工作", .responsible⟩
theorem rule_6ef9ae6f3ce0_5 (e : Evidence) :
    review check_6ef9ae6f3ce0_5 e = finding check_6ef9ae6f3ce0_5.role true ↔ e.sameCase = true ∧
    e.identity check_6ef9ae6f3ce0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ef9ae6f3ce0_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ef9ae6f3ce0_5.office check_6ef9ae6f3ce0_5.remit = .yes :=
  seen_iff check_6ef9ae6f3ce0_5 e
example : tests check_6ef9ae6f3ce0_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第六条（节选）　县级以上人民政府应当加大对古茶树资源保护、研究、开发利用的资金投入。
机构身份与应办事项记录
-/
def check_6ef9ae6f3ce0_6 : Rule :=
  ⟨"县级以上人民政府", "加大对古茶树资源保护、研究、开发利用的资金投入", .duty⟩
theorem rule_6ef9ae6f3ce0_6 (e : Evidence) :
    review check_6ef9ae6f3ce0_6 e = finding check_6ef9ae6f3ce0_6.role true ↔ e.sameCase = true ∧
    e.identity check_6ef9ae6f3ce0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ef9ae6f3ce0_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ef9ae6f3ce0_6.office check_6ef9ae6f3ce0_6.remit = .yes :=
  seen_iff check_6ef9ae6f3ce0_6 e
example : tests check_6ef9ae6f3ce0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第九条（节选）　各级人民政府应当开展古茶树资源保护宣传教育工作，普及古茶树资源知识，提高公民保护古茶树资源的意识。
机构身份与应办事项记录
-/
def check_6ef9ae6f3ce0_9 : Rule :=
  ⟨"各级人民政府", "开展古茶树资源保护宣传教育工作，普及古茶树资源知识，提高公民保护古茶树资源的意识", .duty⟩
theorem rule_6ef9ae6f3ce0_9 (e : Evidence) :
    review check_6ef9ae6f3ce0_9 e = finding check_6ef9ae6f3ce0_9.role true ↔ e.sameCase = true ∧
    e.identity check_6ef9ae6f3ce0_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ef9ae6f3ce0_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ef9ae6f3ce0_9.office check_6ef9ae6f3ce0_9.remit = .yes :=
  seen_iff check_6ef9ae6f3ce0_9 e
example : tests check_6ef9ae6f3ce0_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
