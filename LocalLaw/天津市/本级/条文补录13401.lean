import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第九条（节选）　乡、镇人民政府和街道办事处负责本乡、镇和街道范围内的义务植树和绿化造林的具体组织工作。
机构身份与职责记录
-/
def check_89eb8488d368_9 : Rule :=
  ⟨"乡、镇人民政府和街道办事处", "本乡、镇和街道范围内的义务植树和绿化造林的具体组织工作", .responsible⟩
theorem rule_89eb8488d368_9 (e : Evidence) :
    review check_89eb8488d368_9 e = finding check_89eb8488d368_9.role true ↔ e.sameCase = true ∧
    e.identity check_89eb8488d368_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89eb8488d368_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89eb8488d368_9.office check_89eb8488d368_9.remit = .yes :=
  seen_iff check_89eb8488d368_9 e
example : tests check_89eb8488d368_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第九条（节选）　相关区人民政府应当以区域为单位，依托乡村优势特色资源，发展现代种植业、现代养殖业、农产品加工业、乡村商贸流通业、乡村休闲旅游业等产业，因地制宜培育乡村共享经济、创意农业、特色文化产业等乡村产业新业态，支持有条件的乡村建设田园综合体，促进农村一二三产业融合发展。
机构身份与应办事项记录
-/
def check_a8975c7c9aa4_9 : Rule :=
  ⟨"相关区人民政府", "以区域为单位，依托乡村优势特色资源，发展现代种植业、现代养殖业、农产品加工业、乡村商贸流通业、乡村休闲旅游业等产业，因地制宜培育乡村共享经济、创意农业、特色文化产业等乡村产业新业态，支持有条件的乡村建设田园综合体，促进农村一二三产业融合发展", .duty⟩
theorem rule_a8975c7c9aa4_9 (e : Evidence) :
    review check_a8975c7c9aa4_9 e = finding check_a8975c7c9aa4_9.role true ↔ e.sameCase = true ∧
    e.identity check_a8975c7c9aa4_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8975c7c9aa4_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8975c7c9aa4_9.office check_a8975c7c9aa4_9.remit = .yes :=
  seen_iff check_a8975c7c9aa4_9 e
example : tests check_a8975c7c9aa4_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第三十八条（节选）　居民委员会、村民委员会可以依托城乡社区公共服务设施、文明实践所（站）、妇女儿童之家等，设立社区家长学校等家庭教育指导服务站点，配合家庭教育指导机构面向居民、村民开展家庭教育知识宣传，组织家庭教育实践活动，为未成年人的父母或者其他监护人提供家庭教育指导服务。
机构身份与可选事项记录
-/
def check_c3fd5a83cc88_38 : Rule :=
  ⟨"居民委员会、村民委员会", "依托城乡社区公共服务设施、文明实践所（站）、妇女儿童之家等，设立社区家长学校等家庭教育指导服务站点，配合家庭教育指导机构面向居民、村民开展家庭教育知识宣传，组织家庭教育实践活动，为未成年人的父母或者其他监护人提供家庭教育指导服务", .permission⟩
theorem rule_c3fd5a83cc88_38 (e : Evidence) :
    review check_c3fd5a83cc88_38 e = finding check_c3fd5a83cc88_38.role true ↔ e.sameCase = true ∧
    e.identity check_c3fd5a83cc88_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c3fd5a83cc88_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c3fd5a83cc88_38.office check_c3fd5a83cc88_38.remit = .yes :=
  seen_iff check_c3fd5a83cc88_38 e
example : tests check_c3fd5a83cc88_38 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第三条（节选）　市和区总工会负责组织、指导、协调和实施本行政区域内的工会劳动法律监督。
机构身份与职责记录
-/
def check_6583d99f1c45_3 : Rule :=
  ⟨"市和区总工会", "组织、指导、协调和实施本行政区域内的工会劳动法律监督", .responsible⟩
theorem rule_6583d99f1c45_3 (e : Evidence) :
    review check_6583d99f1c45_3 e = finding check_6583d99f1c45_3.role true ↔ e.sameCase = true ∧
    e.identity check_6583d99f1c45_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6583d99f1c45_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6583d99f1c45_3.office check_6583d99f1c45_3.remit = .yes :=
  seen_iff check_6583d99f1c45_3 e
example : tests check_6583d99f1c45_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第五十三条（节选）　人力资源社会保障等部门应当依法对用人单位遵守劳动法律、法规的情况进行监督检查，及时处理用人单位违反国家规定拖欠或者未足额支付劳动报酬等违法用工行为，依法对劳动争议仲裁工作进行指导。
机构身份与应办事项记录
-/
def check_28bde0b0a6f8_53 : Rule :=
  ⟨"人力资源社会保障等部门", "依法对用人单位遵守劳动法律、法规的情况进行监督检查，及时处理用人单位违反国家规定拖欠或者未足额支付劳动报酬等违法用工行为，依法对劳动争议仲裁工作进行指导", .duty⟩
theorem rule_28bde0b0a6f8_53 (e : Evidence) :
    review check_28bde0b0a6f8_53 e = finding check_28bde0b0a6f8_53.role true ↔ e.sameCase = true ∧
    e.identity check_28bde0b0a6f8_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_28bde0b0a6f8_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_28bde0b0a6f8_53.office check_28bde0b0a6f8_53.remit = .yes :=
  seen_iff check_28bde0b0a6f8_53 e
example : tests check_28bde0b0a6f8_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第三十二条（节选）　业主大会和业主委员会可以按照每年不超过实收物业管理服务费百分之一的比例提取活动经费，具体办法在物业服务合同中约定。
机构身份与可选事项记录
-/
def check_d020bc3e5b24_32 : Rule :=
  ⟨"业主大会和业主委员会", "按照每年不超过实收物业管理服务费百分之一的比例提取活动经费，具体办法在物业服务合同中约定", .permission⟩
theorem rule_d020bc3e5b24_32 (e : Evidence) :
    review check_d020bc3e5b24_32 e = finding check_d020bc3e5b24_32.role true ↔ e.sameCase = true ∧
    e.identity check_d020bc3e5b24_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d020bc3e5b24_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d020bc3e5b24_32.office check_d020bc3e5b24_32.remit = .yes :=
  seen_iff check_d020bc3e5b24_32 e
example : tests check_d020bc3e5b24_32 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第八十条（节选）　有关部门应当按照规定，将违反本条例的违法行为信息纳入信用信息共享平台，依法实施失信惩戒。
机构身份与应办事项记录
-/
def check_c4127df071bb_80 : Rule :=
  ⟨"有关部门", "按照规定，将违反本条例的违法行为信息纳入信用信息共享平台，依法实施失信惩戒", .duty⟩
theorem rule_c4127df071bb_80 (e : Evidence) :
    review check_c4127df071bb_80 e = finding check_c4127df071bb_80.role true ↔ e.sameCase = true ∧
    e.identity check_c4127df071bb_80.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c4127df071bb_80.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c4127df071bb_80.office check_c4127df071bb_80.remit = .yes :=
  seen_iff check_c4127df071bb_80 e
example : tests check_c4127df071bb_80 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第二十五条（节选）　市机关事务工作主管部门和区、县公共机构节能工作的主管部门负责本级公共机构节能工作的监督管理，执行国家和本市有关公共机构节能规定和标准，组织实施能源消费统计、能源审计、能效公示等工作。
机构身份与职责记录
-/
def check_bd5974a5473a_25 : Rule :=
  ⟨"市机关事务工作主管部门和区、县公共机构节能工作的主管部门", "本级公共机构节能工作的监督管理，执行国家和本市有关公共机构节能规定和标准，组织实施能源消费统计、能源审计、能效公示等工作", .responsible⟩
theorem rule_bd5974a5473a_25 (e : Evidence) :
    review check_bd5974a5473a_25 e = finding check_bd5974a5473a_25.role true ↔ e.sameCase = true ∧
    e.identity check_bd5974a5473a_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd5974a5473a_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd5974a5473a_25.office check_bd5974a5473a_25.remit = .yes :=
  seen_iff check_bd5974a5473a_25 e
example : tests check_bd5974a5473a_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
