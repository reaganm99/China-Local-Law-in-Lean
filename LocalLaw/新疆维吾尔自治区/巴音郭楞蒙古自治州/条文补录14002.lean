import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第十八条（节选）　自治州、有关县（市）人民政府应当制定巴音布鲁克羊产业发展政策，鼓励发展规模化养殖，推进产业化经营，支持产学研有机结合，开展巴音布鲁克羊优良品种选育以及畜产品精深加工等技术的推广，推进产业科技创新，提高综合生产能力，推动巴音布鲁克羊产业规模化、集约化、品牌化发展。
同一义务下的连续要求记录
-/
def check_07393a494025_18 : Rule :=
  ⟨"自治州、有关县（市）人民政府", ["制定巴音布鲁克羊产业发展政策", "鼓励发展规模化养殖", "推进产业化经营", "支持产学研有机结合", "开展巴音布鲁克羊优良品种选育以及畜产品精深加工等技术的推广", "推进产业科技创新", "提高综合生产能力", "推动巴音布鲁克羊产业规模化、集约化、品牌化发展"]⟩
theorem rule_07393a494025_18 (e : Evidence) :
    complete check_07393a494025_18 e = true ↔ e.sameCase = true ∧ e.context check_07393a494025_18.subject = .yes ∧
      (∃ a ∈ check_07393a494025_18.actions, documented check_07393a494025_18 e a = true) ∧
      ∀ a ∈ check_07393a494025_18.actions, e.applicable a = .no ∨ documented check_07393a494025_18 e a = true :=
  complete_iff check_07393a494025_18 e
set_option maxRecDepth 4096 in
example : tests check_07393a494025_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第二十四条（节选）　自治州、有关县（市）人民政府应当挖掘巴音布鲁克羊东归历史文化价值，弘扬东归爱国主义精神，开展学术研讨、文艺创作、产品推介以及各类竞赛等活动，支持巴音布鲁克羊产业与特色旅游、民族风情、历史文化、健康养生等产业融合发展，提升巴音布鲁克羊产业综合效益。
同一义务下的连续要求记录
-/
def check_07393a494025_24 : Rule :=
  ⟨"自治州、有关县（市）人民政府", ["挖掘巴音布鲁克羊东归历史文化价值", "弘扬东归爱国主义精神", "开展学术研讨、文艺创作、产品推介以及各类竞赛等活动", "支持巴音布鲁克羊产业与特色旅游、民族风情、历史文化、健康养生等产业融合发展", "提升巴音布鲁克羊产业综合效益"]⟩
theorem rule_07393a494025_24 (e : Evidence) :
    complete check_07393a494025_24 e = true ↔ e.sameCase = true ∧ e.context check_07393a494025_24.subject = .yes ∧
      (∃ a ∈ check_07393a494025_24.actions, documented check_07393a494025_24 e a = true) ∧
      ∀ a ∈ check_07393a494025_24.actions, e.applicable a = .no ∨ documented check_07393a494025_24 e a = true :=
  complete_iff check_07393a494025_24 e
set_option maxRecDepth 4096 in
example : tests check_07393a494025_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第二十八条（节选）　自治州、有关县（市）人民政府应当推进巴音布鲁克羊产业智能化、绿色化、融合化发展，推动人工智能、物联网、大数据等现代信息技术与生产经营深度融合。
同一义务下的连续要求记录
-/
def check_07393a494025_28 : Rule :=
  ⟨"自治州、有关县（市）人民政府", ["推进巴音布鲁克羊产业智能化、绿色化、融合化发展", "推动人工智能、物联网、大数据等现代信息技术与生产经营深度融合"]⟩
theorem rule_07393a494025_28 (e : Evidence) :
    complete check_07393a494025_28 e = true ↔ e.sameCase = true ∧ e.context check_07393a494025_28.subject = .yes ∧
      (∃ a ∈ check_07393a494025_28.actions, documented check_07393a494025_28 e a = true) ∧
      ∀ a ∈ check_07393a494025_28.actions, e.applicable a = .no ∨ documented check_07393a494025_28 e a = true :=
  complete_iff check_07393a494025_28 e
set_option maxRecDepth 4096 in
example : tests check_07393a494025_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第三条（节选）　库尔勒香梨产业高质量发展应当坚持市场主导、政府引导、企业带动、科技创新、品牌引领、绿色高效、融合发展的原则，实现经济效益、社会效益和生态效益的统一。
同一义务下的连续要求记录
-/
def check_4649d597b744_3 : Rule :=
  ⟨"库尔勒香梨产业高质量发展", ["坚持市场主导、政府引导、企业带动、科技创新、品牌引领、绿色高效、融合发展的原则", "实现经济效益、社会效益和生态效益的统一"]⟩
theorem rule_4649d597b744_3 (e : Evidence) :
    complete check_4649d597b744_3 e = true ↔ e.sameCase = true ∧ e.context check_4649d597b744_3.subject = .yes ∧
      (∃ a ∈ check_4649d597b744_3.actions, documented check_4649d597b744_3 e a = true) ∧
      ∀ a ∈ check_4649d597b744_3.actions, e.applicable a = .no ∨ documented check_4649d597b744_3 e a = true :=
  complete_iff check_4649d597b744_3 e
set_option maxRecDepth 4096 in
example : tests check_4649d597b744_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第十三条（节选）　自治州和库尔勒香梨产区县（市）人民政府林业和草原主管部门应当加强对库尔勒香梨品种资源的创新、保护和利用，组织开展库尔勒香梨品种选优，建立优良品种资源圃，完善良种繁育体系。
同一义务下的连续要求记录
-/
def check_4649d597b744_13 : Rule :=
  ⟨"自治州和库尔勒香梨产区县（市）人民政府林业和草原主管部门", ["加强对库尔勒香梨品种资源的创新、保护和利用", "组织开展库尔勒香梨品种选优", "建立优良品种资源圃", "完善良种繁育体系"]⟩
theorem rule_4649d597b744_13 (e : Evidence) :
    complete check_4649d597b744_13 e = true ↔ e.sameCase = true ∧ e.context check_4649d597b744_13.subject = .yes ∧
      (∃ a ∈ check_4649d597b744_13.actions, documented check_4649d597b744_13 e a = true) ∧
      ∀ a ∈ check_4649d597b744_13.actions, e.applicable a = .no ∨ documented check_4649d597b744_13 e a = true :=
  complete_iff check_4649d597b744_13 e
set_option maxRecDepth 4096 in
example : tests check_4649d597b744_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第十九条（节选）　自治州和库尔勒香梨产区县（市）人民政府水利部门应当加强果园水利基础设施建设，根据库尔勒香梨果树生长特点和需水规律，建立配水制度，科学制定用水计划，实行定额管理，保障果树生长用水。
同一义务下的连续要求记录
-/
def check_4649d597b744_19 : Rule :=
  ⟨"自治州和库尔勒香梨产区县（市）人民政府水利部门", ["加强果园水利基础设施建设", "根据库尔勒香梨果树生长特点和需水规律", "建立配水制度", "科学制定用水计划", "实行定额管理", "保障果树生长用水"]⟩
theorem rule_4649d597b744_19 (e : Evidence) :
    complete check_4649d597b744_19 e = true ↔ e.sameCase = true ∧ e.context check_4649d597b744_19.subject = .yes ∧
      (∃ a ∈ check_4649d597b744_19.actions, documented check_4649d597b744_19 e a = true) ∧
      ∀ a ∈ check_4649d597b744_19.actions, e.applicable a = .no ∨ documented check_4649d597b744_19 e a = true :=
  complete_iff check_4649d597b744_19 e
set_option maxRecDepth 4096 in
example : tests check_4649d597b744_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第二十三条（节选）　自治州和库尔勒香梨产区县（市）人民政府农业农村、林业和草原等有关部门应当推行产品质量安全可追溯制度，组织库尔勒香梨生产经营主体使用国家农产品质量安全追溯管理信息平台，开展责任主体和产品流向的追溯管理。
同一义务下的连续要求记录
-/
def check_4649d597b744_23 : Rule :=
  ⟨"自治州和库尔勒香梨产区县（市）人民政府农业农村、林业和草原等有关部门", ["推行产品质量安全可追溯制度", "组织库尔勒香梨生产经营主体使用国家农产品质量安全追溯管理信息平台", "开展责任主体和产品流向的追溯管理"]⟩
theorem rule_4649d597b744_23 (e : Evidence) :
    complete check_4649d597b744_23 e = true ↔ e.sameCase = true ∧ e.context check_4649d597b744_23.subject = .yes ∧
      (∃ a ∈ check_4649d597b744_23.actions, documented check_4649d597b744_23 e a = true) ∧
      ∀ a ∈ check_4649d597b744_23.actions, e.applicable a = .no ∨ documented check_4649d597b744_23 e a = true :=
  complete_iff check_4649d597b744_23 e
set_option maxRecDepth 4096 in
example : tests check_4649d597b744_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第二十四条（节选）　自治州人民政府和库尔勒香梨产区县（市）人民政府应当加强库尔勒香梨产品质量安全信用体系建设，实施安全守信联合激励和失信联合惩戒，推进产品质量安全信用信息的应用和管理。
同一义务下的连续要求记录
-/
def check_4649d597b744_24 : Rule :=
  ⟨"自治州人民政府和库尔勒香梨产区县（市）人民政府", ["加强库尔勒香梨产品质量安全信用体系建设", "实施安全守信联合激励和失信联合惩戒", "推进产品质量安全信用信息的应用和管理"]⟩
theorem rule_4649d597b744_24 (e : Evidence) :
    complete check_4649d597b744_24 e = true ↔ e.sameCase = true ∧ e.context check_4649d597b744_24.subject = .yes ∧
      (∃ a ∈ check_4649d597b744_24.actions, documented check_4649d597b744_24 e a = true) ∧
      ∀ a ∈ check_4649d597b744_24.actions, e.applicable a = .no ∨ documented check_4649d597b744_24 e a = true :=
  complete_iff check_4649d597b744_24 e
set_option maxRecDepth 4096 in
example : tests check_4649d597b744_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第三十一条（节选）　自治州和库尔勒香梨产区县（市）人民政府市场监督管理等部门应当加强对库尔勒香梨品牌的保护，依法查处侵犯注册商标专用权和制售假冒伪劣产品的行为，推动开展跨区域执法协作和维权援助，维护库尔勒香梨市场秩序。
同一义务下的连续要求记录
-/
def check_4649d597b744_31 : Rule :=
  ⟨"自治州和库尔勒香梨产区县（市）人民政府市场监督管理等部门", ["加强对库尔勒香梨品牌的保护", "依法查处侵犯注册商标专用权和制售假冒伪劣产品的行为", "推动开展跨区域执法协作和维权援助", "维护库尔勒香梨市场秩序"]⟩
theorem rule_4649d597b744_31 (e : Evidence) :
    complete check_4649d597b744_31 e = true ↔ e.sameCase = true ∧ e.context check_4649d597b744_31.subject = .yes ∧
      (∃ a ∈ check_4649d597b744_31.actions, documented check_4649d597b744_31 e a = true) ∧
      ∀ a ∈ check_4649d597b744_31.actions, e.applicable a = .no ∨ documented check_4649d597b744_31 e a = true :=
  complete_iff check_4649d597b744_31 e
set_option maxRecDepth 4096 in
example : tests check_4649d597b744_31 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第三十八条（节选）　自治州和库尔勒香梨产区县（市）人民政府林业和草原、农业农村、科学技术等部门应当建立库尔勒香梨产业高质量发展培训制度，促进库尔勒香梨产业技术推广人员的知识更新和专业水平、服务能力的提升。
同一义务下的连续要求记录
-/
def check_4649d597b744_38 : Rule :=
  ⟨"自治州和库尔勒香梨产区县（市）人民政府林业和草原、农业农村、科学技术等部门", ["建立库尔勒香梨产业高质量发展培训制度", "促进库尔勒香梨产业技术推广人员的知识更新和专业水平、服务能力的提升"]⟩
theorem rule_4649d597b744_38 (e : Evidence) :
    complete check_4649d597b744_38 e = true ↔ e.sameCase = true ∧ e.context check_4649d597b744_38.subject = .yes ∧
      (∃ a ∈ check_4649d597b744_38.actions, documented check_4649d597b744_38 e a = true) ∧
      ∀ a ∈ check_4649d597b744_38.actions, e.applicable a = .no ∨ documented check_4649d597b744_38 e a = true :=
  complete_iff check_4649d597b744_38 e
set_option maxRecDepth 4096 in
example : tests check_4649d597b744_38 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第三十九条（节选）　自治州和库尔勒香梨产区县（市）人民政府有关部门应当培育壮大带动能力强、科技含量高、经济效益好的库尔勒香梨产业龙头企业，给予政策扶持。
同一义务下的连续要求记录
-/
def check_4649d597b744_39 : Rule :=
  ⟨"自治州和库尔勒香梨产区县（市）人民政府有关部门", ["培育壮大带动能力强、科技含量高、经济效益好的库尔勒香梨产业龙头企业", "给予政策扶持"]⟩
theorem rule_4649d597b744_39 (e : Evidence) :
    complete check_4649d597b744_39 e = true ↔ e.sameCase = true ∧ e.context check_4649d597b744_39.subject = .yes ∧
      (∃ a ∈ check_4649d597b744_39.actions, documented check_4649d597b744_39 e a = true) ∧
      ∀ a ∈ check_4649d597b744_39.actions, e.applicable a = .no ∨ documented check_4649d597b744_39 e a = true :=
  complete_iff check_4649d597b744_39 e
set_option maxRecDepth 4096 in
example : tests check_4649d597b744_39 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第十条（节选）　自治州、县（市）人民政府应当建立文化旅游资源普查和保护机制，组织开展本行政区域内文化旅游资源的普查、评估，建立资源数据库，并确定重点保护对象，实行动态管理、定时更新、数据共享，统筹协调资源开发和保护工作。
同一义务下的连续要求记录
-/
def check_8d5572ddccb9_10 : Rule :=
  ⟨"自治州、县（市）人民政府", ["建立文化旅游资源普查和保护机制", "组织开展本行政区域内文化旅游资源的普查、评估", "建立资源数据库", "并确定重点保护对象", "实行动态管理、定时更新、数据共享", "统筹协调资源开发和保护工作"]⟩
theorem rule_8d5572ddccb9_10 (e : Evidence) :
    complete check_8d5572ddccb9_10 e = true ↔ e.sameCase = true ∧ e.context check_8d5572ddccb9_10.subject = .yes ∧
      (∃ a ∈ check_8d5572ddccb9_10.actions, documented check_8d5572ddccb9_10 e a = true) ∧
      ∀ a ∈ check_8d5572ddccb9_10.actions, e.applicable a = .no ∨ documented check_8d5572ddccb9_10 e a = true :=
  complete_iff check_8d5572ddccb9_10 e
set_option maxRecDepth 4096 in
example : tests check_8d5572ddccb9_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第十二条（节选）　自治州、县（市）人民政府应当利用巴州铸牢中华民族共同体意识主题馆、巴州博物馆、西域都护府博物馆、楼兰博物馆、孔雀河烽燧群长城国家文化公园、七个星佛寺遗址博物馆、巴伦台黄庙博物馆等历史文化工程，推动文物活化利用，建设文物主题游径，促进各民族文化认同、建设中华民族共有精神家园。
同一义务下的连续要求记录
-/
def check_8d5572ddccb9_12 : Rule :=
  ⟨"自治州、县（市）人民政府", ["利用巴州铸牢中华民族共同体意识主题馆、巴州博物馆、西域都护府博物馆、楼兰博物馆、孔雀河烽燧群长城国家文化公园、七个星佛寺遗址博物馆、巴伦台黄庙博物馆等历史文化工程", "推动文物活化利用", "建设文物主题游径", "促进各民族文化认同、建设中华民族共有精神家园"]⟩
theorem rule_8d5572ddccb9_12 (e : Evidence) :
    complete check_8d5572ddccb9_12 e = true ↔ e.sameCase = true ∧ e.context check_8d5572ddccb9_12.subject = .yes ∧
      (∃ a ∈ check_8d5572ddccb9_12.actions, documented check_8d5572ddccb9_12 e a = true) ∧
      ∀ a ∈ check_8d5572ddccb9_12.actions, e.applicable a = .no ∨ documented check_8d5572ddccb9_12 e a = true :=
  complete_iff check_8d5572ddccb9_12 e
set_option maxRecDepth 4096 in
example : tests check_8d5572ddccb9_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第十五条（节选）　自治州、县（市）人民政府应当加大对文化旅游项目招商引资力度，做好招商引资信息咨询、政策指导、项目推介等服务，在公共服务配套等方面提供便利。
同一义务下的连续要求记录
-/
def check_8d5572ddccb9_15 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加大对文化旅游项目招商引资力度", "做好招商引资信息咨询、政策指导、项目推介等服务", "在公共服务配套等方面提供便利"]⟩
theorem rule_8d5572ddccb9_15 (e : Evidence) :
    complete check_8d5572ddccb9_15 e = true ↔ e.sameCase = true ∧ e.context check_8d5572ddccb9_15.subject = .yes ∧
      (∃ a ∈ check_8d5572ddccb9_15.actions, documented check_8d5572ddccb9_15 e a = true) ∧
      ∀ a ∈ check_8d5572ddccb9_15.actions, e.applicable a = .no ∨ documented check_8d5572ddccb9_15 e a = true :=
  complete_iff check_8d5572ddccb9_15 e
set_option maxRecDepth 4096 in
example : tests check_8d5572ddccb9_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第十六条（节选）　自治州、县（市）人民政府应当建立健全旅游合作机制，增进与疆内外地区、“一带一路”沿线国家和地区的文化旅游交流合作。
同一义务下的连续要求记录
-/
def check_8d5572ddccb9_16 : Rule :=
  ⟨"自治州、县（市）人民政府", ["建立健全旅游合作机制", "增进与疆内外地区、“一带一路”沿线国家和地区的文化旅游交流合作"]⟩
theorem rule_8d5572ddccb9_16 (e : Evidence) :
    complete check_8d5572ddccb9_16 e = true ↔ e.sameCase = true ∧ e.context check_8d5572ddccb9_16.subject = .yes ∧
      (∃ a ∈ check_8d5572ddccb9_16.actions, documented check_8d5572ddccb9_16 e a = true) ∧
      ∀ a ∈ check_8d5572ddccb9_16.actions, e.applicable a = .no ∨ documented check_8d5572ddccb9_16 e a = true :=
  complete_iff check_8d5572ddccb9_16 e
set_option maxRecDepth 4096 in
example : tests check_8d5572ddccb9_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第二十四条（节选）　自治州、县（市）人民政府应当挖掘和开发文化遗产，将博物馆、考古遗址、历史建筑、传统村落、非遗体验基地和非遗工坊等纳入旅游线路。
同一义务下的连续要求记录
-/
def check_8d5572ddccb9_24 : Rule :=
  ⟨"自治州、县（市）人民政府", ["挖掘和开发文化遗产", "将博物馆、考古遗址、历史建筑、传统村落、非遗体验基地和非遗工坊等纳入旅游线路"]⟩
theorem rule_8d5572ddccb9_24 (e : Evidence) :
    complete check_8d5572ddccb9_24 e = true ↔ e.sameCase = true ∧ e.context check_8d5572ddccb9_24.subject = .yes ∧
      (∃ a ∈ check_8d5572ddccb9_24.actions, documented check_8d5572ddccb9_24 e a = true) ∧
      ∀ a ∈ check_8d5572ddccb9_24.actions, e.applicable a = .no ∨ documented check_8d5572ddccb9_24 e a = true :=
  complete_iff check_8d5572ddccb9_24 e
set_option maxRecDepth 4096 in
example : tests check_8d5572ddccb9_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第四条（节选）　自治州、县（市）人民政府应当加强对燃气工作的领导，将燃气工作纳入国民经济和社会发展规划，建立健全燃气管理工作机制，统筹协调本行政区域内的燃气工作。
同一义务下的连续要求记录
-/
def check_c0fb7ef6d5ce_4 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强对燃气工作的领导", "将燃气工作纳入国民经济和社会发展规划", "建立健全燃气管理工作机制", "统筹协调本行政区域内的燃气工作"]⟩
theorem rule_c0fb7ef6d5ce_4 (e : Evidence) :
    complete check_c0fb7ef6d5ce_4 e = true ↔ e.sameCase = true ∧ e.context check_c0fb7ef6d5ce_4.subject = .yes ∧
      (∃ a ∈ check_c0fb7ef6d5ce_4.actions, documented check_c0fb7ef6d5ce_4 e a = true) ∧
      ∀ a ∈ check_c0fb7ef6d5ce_4.actions, e.applicable a = .no ∨ documented check_c0fb7ef6d5ce_4 e a = true :=
  complete_iff check_c0fb7ef6d5ce_4 e
set_option maxRecDepth 4096 in
example : tests check_c0fb7ef6d5ce_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第二十九条（节选）　单位燃气用户还应当建立安全管理制度，加强对操作维护人员燃气安全知识和操作技能的培训。
同一义务下的连续要求记录
-/
def check_c0fb7ef6d5ce_29 : Rule :=
  ⟨"单位燃气用户还", ["建立安全管理制度", "加强对操作维护人员燃气安全知识和操作技能的培训"]⟩
theorem rule_c0fb7ef6d5ce_29 (e : Evidence) :
    complete check_c0fb7ef6d5ce_29 e = true ↔ e.sameCase = true ∧ e.context check_c0fb7ef6d5ce_29.subject = .yes ∧
      (∃ a ∈ check_c0fb7ef6d5ce_29.actions, documented check_c0fb7ef6d5ce_29 e a = true) ∧
      ∀ a ∈ check_c0fb7ef6d5ce_29.actions, e.applicable a = .no ∨ documented check_c0fb7ef6d5ce_29 e a = true :=
  complete_iff check_c0fb7ef6d5ce_29 e
set_option maxRecDepth 4096 in
example : tests check_c0fb7ef6d5ce_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第四十二条（节选）　自治州、县（市）人民政府应当按照监管部门共用共享、分级管理的原则，加快推进燃气安全监管信息化建设，实现燃气安全全程监管。
同一义务下的连续要求记录
-/
def check_c0fb7ef6d5ce_42 : Rule :=
  ⟨"自治州、县（市）人民政府", ["按照监管部门共用共享、分级管理的原则", "加快推进燃气安全监管信息化建设", "实现燃气安全全程监管"]⟩
theorem rule_c0fb7ef6d5ce_42 (e : Evidence) :
    complete check_c0fb7ef6d5ce_42 e = true ↔ e.sameCase = true ∧ e.context check_c0fb7ef6d5ce_42.subject = .yes ∧
      (∃ a ∈ check_c0fb7ef6d5ce_42.actions, documented check_c0fb7ef6d5ce_42 e a = true) ∧
      ∀ a ∈ check_c0fb7ef6d5ce_42.actions, e.applicable a = .no ∨ documented check_c0fb7ef6d5ce_42 e a = true :=
  complete_iff check_c0fb7ef6d5ce_42 e
set_option maxRecDepth 4096 in
example : tests check_c0fb7ef6d5ce_42 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第三条（节选）　红枣产业应当坚持科学规划、绿色发展、优质高效、龙头企业带动、品牌引领的原则，增强核心竞争力，实现生态效益、经济效益和社会效益相统一。
同一义务下的连续要求记录
-/
def check_81d2a4ff27d0_3 : Rule :=
  ⟨"红枣产业", ["坚持科学规划、绿色发展、优质高效、龙头企业带动、品牌引领的原则", "增强核心竞争力", "实现生态效益、经济效益和社会效益相统一"]⟩
theorem rule_81d2a4ff27d0_3 (e : Evidence) :
    complete check_81d2a4ff27d0_3 e = true ↔ e.sameCase = true ∧ e.context check_81d2a4ff27d0_3.subject = .yes ∧
      (∃ a ∈ check_81d2a4ff27d0_3.actions, documented check_81d2a4ff27d0_3 e a = true) ∧
      ∀ a ∈ check_81d2a4ff27d0_3.actions, e.applicable a = .no ∨ documented check_81d2a4ff27d0_3 e a = true :=
  complete_iff check_81d2a4ff27d0_3 e
set_option maxRecDepth 4096 in
example : tests check_81d2a4ff27d0_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第五条（节选）　自治州人民政府应当加强红枣产业发展工作的领导，建立健全红枣产业发展协调和区域联动机制，统筹协调解决红枣产业发展中的重大问题。
同一义务下的连续要求记录
-/
def check_81d2a4ff27d0_5 : Rule :=
  ⟨"自治州人民政府", ["加强红枣产业发展工作的领导", "建立健全红枣产业发展协调和区域联动机制", "统筹协调解决红枣产业发展中的重大问题"]⟩
theorem rule_81d2a4ff27d0_5 (e : Evidence) :
    complete check_81d2a4ff27d0_5 e = true ↔ e.sameCase = true ∧ e.context check_81d2a4ff27d0_5.subject = .yes ∧
      (∃ a ∈ check_81d2a4ff27d0_5.actions, documented check_81d2a4ff27d0_5 e a = true) ∧
      ∀ a ∈ check_81d2a4ff27d0_5.actions, e.applicable a = .no ∨ documented check_81d2a4ff27d0_5 e a = true :=
  complete_iff check_81d2a4ff27d0_5 e
set_option maxRecDepth 4096 in
example : tests check_81d2a4ff27d0_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第七条（节选）　自治州人民政府应当制定红枣产业发展总体规划，将红枣作为营养优质的木本粮食，重点扶持优势红枣产区红枣产业。
同一义务下的连续要求记录
-/
def check_81d2a4ff27d0_7 : Rule :=
  ⟨"自治州人民政府", ["制定红枣产业发展总体规划", "将红枣作为营养优质的木本粮食", "重点扶持优势红枣产区红枣产业"]⟩
theorem rule_81d2a4ff27d0_7 (e : Evidence) :
    complete check_81d2a4ff27d0_7 e = true ↔ e.sameCase = true ∧ e.context check_81d2a4ff27d0_7.subject = .yes ∧
      (∃ a ∈ check_81d2a4ff27d0_7.actions, documented check_81d2a4ff27d0_7 e a = true) ∧
      ∀ a ∈ check_81d2a4ff27d0_7.actions, e.applicable a = .no ∨ documented check_81d2a4ff27d0_7 e a = true :=
  complete_iff check_81d2a4ff27d0_7 e
set_option maxRecDepth 4096 in
example : tests check_81d2a4ff27d0_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第八条（节选）　自治州人民政府和优势红枣产区县级人民政府应当加强红枣标准化种植基地和产业园区基础设施建设，制定促进红枣产业发展优惠政策，并在资金安排、土地使用、供水供电、品牌宣传等方面给予支持。
同一义务下的连续要求记录
-/
def check_81d2a4ff27d0_8 : Rule :=
  ⟨"自治州人民政府和优势红枣产区县级人民政府", ["加强红枣标准化种植基地和产业园区基础设施建设", "制定促进红枣产业发展优惠政策", "并在资金安排、土地使用、供水供电、品牌宣传等方面给予支持"]⟩
theorem rule_81d2a4ff27d0_8 (e : Evidence) :
    complete check_81d2a4ff27d0_8 e = true ↔ e.sameCase = true ∧ e.context check_81d2a4ff27d0_8.subject = .yes ∧
      (∃ a ∈ check_81d2a4ff27d0_8.actions, documented check_81d2a4ff27d0_8 e a = true) ∧
      ∀ a ∈ check_81d2a4ff27d0_8.actions, e.applicable a = .no ∨ documented check_81d2a4ff27d0_8 e a = true :=
  complete_iff check_81d2a4ff27d0_8 e
set_option maxRecDepth 4096 in
example : tests check_81d2a4ff27d0_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第十条（节选）　自治州人民政府和优势红枣产区县级人民政府应当建立和完善红枣产业发展风险防范机制，加强风险预测和风险提示。
同一义务下的连续要求记录
-/
def check_81d2a4ff27d0_10 : Rule :=
  ⟨"自治州人民政府和优势红枣产区县级人民政府", ["建立和完善红枣产业发展风险防范机制", "加强风险预测和风险提示"]⟩
theorem rule_81d2a4ff27d0_10 (e : Evidence) :
    complete check_81d2a4ff27d0_10 e = true ↔ e.sameCase = true ∧ e.context check_81d2a4ff27d0_10.subject = .yes ∧
      (∃ a ∈ check_81d2a4ff27d0_10.actions, documented check_81d2a4ff27d0_10 e a = true) ∧
      ∀ a ∈ check_81d2a4ff27d0_10.actions, e.applicable a = .no ∨ documented check_81d2a4ff27d0_10 e a = true :=
  complete_iff check_81d2a4ff27d0_10 e
set_option maxRecDepth 4096 in
example : tests check_81d2a4ff27d0_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第十一条（节选）　自治州人民政府和优势红枣产区县级人民政府应当培育自主创新能力强、生产加工水平高、示范引领效果显著的龙头企业，推进红枣生产经营专业化、标准化、规模化、集约化。
同一义务下的连续要求记录
-/
def check_81d2a4ff27d0_11 : Rule :=
  ⟨"自治州人民政府和优势红枣产区县级人民政府", ["培育自主创新能力强、生产加工水平高、示范引领效果显著的龙头企业", "推进红枣生产经营专业化、标准化、规模化、集约化"]⟩
theorem rule_81d2a4ff27d0_11 (e : Evidence) :
    complete check_81d2a4ff27d0_11 e = true ↔ e.sameCase = true ∧ e.context check_81d2a4ff27d0_11.subject = .yes ∧
      (∃ a ∈ check_81d2a4ff27d0_11.actions, documented check_81d2a4ff27d0_11 e a = true) ∧
      ∀ a ∈ check_81d2a4ff27d0_11.actions, e.applicable a = .no ∨ documented check_81d2a4ff27d0_11 e a = true :=
  complete_iff check_81d2a4ff27d0_11 e
set_option maxRecDepth 4096 in
example : tests check_81d2a4ff27d0_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第七条（节选）　广播、电视、报刊、网络等新闻媒体应当加强社会公德教育和养犬知识宣传，引导养犬人养成良好的养犬习惯。
同一义务下的连续要求记录
-/
def check_abde26052107_7 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体", ["加强社会公德教育和养犬知识宣传", "引导养犬人养成良好的养犬习惯"]⟩
theorem rule_abde26052107_7 (e : Evidence) :
    complete check_abde26052107_7 e = true ↔ e.sameCase = true ∧ e.context check_abde26052107_7.subject = .yes ∧
      (∃ a ∈ check_abde26052107_7.actions, documented check_abde26052107_7 e a = true) ∧
      ∀ a ∈ check_abde26052107_7.actions, e.applicable a = .no ∨ documented check_abde26052107_7 e a = true :=
  complete_iff check_abde26052107_7 e
set_option maxRecDepth 4096 in
example : tests check_abde26052107_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第十四条（节选）　流域内水资源开发利用应当兼顾上下游、左右岸和有关县、团镇之间的利益，发挥水资源的综合效益。
同一义务下的连续要求记录
-/
def check_573fad5025a7_14 : Rule :=
  ⟨"流域内水资源开发利用", ["兼顾上下游、左右岸和有关县、团镇之间的利益", "发挥水资源的综合效益"]⟩
theorem rule_573fad5025a7_14 (e : Evidence) :
    complete check_573fad5025a7_14 e = true ↔ e.sameCase = true ∧ e.context check_573fad5025a7_14.subject = .yes ∧
      (∃ a ∈ check_573fad5025a7_14.actions, documented check_573fad5025a7_14 e a = true) ∧
      ∀ a ∈ check_573fad5025a7_14.actions, e.applicable a = .no ∨ documented check_573fad5025a7_14 e a = true :=
  complete_iff check_573fad5025a7_14 e
set_option maxRecDepth 4096 in
example : tests check_573fad5025a7_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第十九条（节选）　流域内县级人民政府和兵团第二师各团镇应当加强森林、草原的保护和管理，发挥森林、草原在维护生态平衡、涵养水源、调节气候、水土保持、防风固沙等方面的功能。
同一义务下的连续要求记录
-/
def check_573fad5025a7_19 : Rule :=
  ⟨"流域内县级人民政府和兵团第二师各团镇", ["加强森林、草原的保护和管理", "发挥森林、草原在维护生态平衡、涵养水源、调节气候、水土保持、防风固沙等方面的功能"]⟩
theorem rule_573fad5025a7_19 (e : Evidence) :
    complete check_573fad5025a7_19 e = true ↔ e.sameCase = true ∧ e.context check_573fad5025a7_19.subject = .yes ∧
      (∃ a ∈ check_573fad5025a7_19.actions, documented check_573fad5025a7_19 e a = true) ∧
      ∀ a ∈ check_573fad5025a7_19.actions, e.applicable a = .no ∨ documented check_573fad5025a7_19 e a = true :=
  complete_iff check_573fad5025a7_19 e
set_option maxRecDepth 4096 in
example : tests check_573fad5025a7_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第二十九条（节选）　现有水电开发项目必须按照“电调服从水调”原则，建立调度运行机制。
同一义务下的连续要求记录
-/
def check_573fad5025a7_29 : Rule :=
  ⟨"现有水电开发项目", ["按照“电调服从水调”原则", "建立调度运行机制"]⟩
theorem rule_573fad5025a7_29 (e : Evidence) :
    complete check_573fad5025a7_29 e = true ↔ e.sameCase = true ∧ e.context check_573fad5025a7_29.subject = .yes ∧
      (∃ a ∈ check_573fad5025a7_29.actions, documented check_573fad5025a7_29 e a = true) ∧
      ∀ a ∈ check_573fad5025a7_29.actions, e.applicable a = .no ∨ documented check_573fad5025a7_29 e a = true :=
  complete_iff check_573fad5025a7_29 e
set_option maxRecDepth 4096 in
example : tests check_573fad5025a7_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
