import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第七条（节选）　州人民政府和蒙自市、个旧市、开远市人民政府应当将三海保护管理纳入国民经济和社会发展规划，所需保护管理经费列入本级财政预算，建立保护管理投入和生态补偿长效机制。
机构身份与应办事项记录
-/
def check_edd8197f25fa_7 : Rule :=
  ⟨"州人民政府和蒙自市、个旧市、开远市人民政府", "将三海保护管理纳入国民经济和社会发展规划，所需保护管理经费列入本级财政预算，建立保护管理投入和生态补偿长效机制", .duty⟩
theorem rule_edd8197f25fa_7 (e : Evidence) :
    review check_edd8197f25fa_7 e = finding check_edd8197f25fa_7.role true ↔ e.sameCase = true ∧
    e.identity check_edd8197f25fa_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_edd8197f25fa_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_edd8197f25fa_7.office check_edd8197f25fa_7.remit = .yes :=
  seen_iff check_edd8197f25fa_7 e
example : tests check_edd8197f25fa_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第九条（节选）　蒙自市、个旧市、开远市人民政府及其有关部门、乡（镇）人民政府应当在各自职责范围内共同做好三海保护管理工作。
机构身份与应办事项记录
-/
def check_edd8197f25fa_9 : Rule :=
  ⟨"蒙自市、个旧市、开远市人民政府及其有关部门、乡（镇）人民政府", "在各自职责范围内共同做好三海保护管理工作", .duty⟩
theorem rule_edd8197f25fa_9 (e : Evidence) :
    review check_edd8197f25fa_9 e = finding check_edd8197f25fa_9.role true ↔ e.sameCase = true ∧
    e.identity check_edd8197f25fa_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_edd8197f25fa_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_edd8197f25fa_9.office check_edd8197f25fa_9.remit = .yes :=
  seen_iff check_edd8197f25fa_9 e
example : tests check_edd8197f25fa_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第二十一条（节选）　各级人民政府应当建设雨污分流和污水收集处理设施，推行垃圾分类收集和处理，防治三海污染。
机构身份与应办事项记录
-/
def check_edd8197f25fa_21 : Rule :=
  ⟨"各级人民政府", "建设雨污分流和污水收集处理设施，推行垃圾分类收集和处理，防治三海污染", .duty⟩
theorem rule_edd8197f25fa_21 (e : Evidence) :
    review check_edd8197f25fa_21 e = finding check_edd8197f25fa_21.role true ↔ e.sameCase = true ∧
    e.identity check_edd8197f25fa_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_edd8197f25fa_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_edd8197f25fa_21.office check_edd8197f25fa_21.remit = .yes :=
  seen_iff check_edd8197f25fa_21 e
example : tests check_edd8197f25fa_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第二十二条（节选）　州水行政主管部门应当确定最低运行水位。
机构身份与应办事项记录
-/
def check_edd8197f25fa_22 : Rule :=
  ⟨"州水行政主管部门", "确定最低运行水位", .duty⟩
theorem rule_edd8197f25fa_22 (e : Evidence) :
    review check_edd8197f25fa_22 e = finding check_edd8197f25fa_22.role true ↔ e.sameCase = true ∧
    e.identity check_edd8197f25fa_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_edd8197f25fa_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_edd8197f25fa_22.office check_edd8197f25fa_22.remit = .yes :=
  seen_iff check_edd8197f25fa_22 e
example : tests check_edd8197f25fa_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第二十三条（节选）　蒙自市、个旧市、开远市人民政府应当采取封山育林、植树造林等措施，恢复、保护三海径流区植被，改善生态环境。
机构身份与应办事项记录
-/
def check_edd8197f25fa_23 : Rule :=
  ⟨"蒙自市、个旧市、开远市人民政府", "采取封山育林、植树造林等措施，恢复、保护三海径流区植被，改善生态环境", .duty⟩
theorem rule_edd8197f25fa_23 (e : Evidence) :
    review check_edd8197f25fa_23 e = finding check_edd8197f25fa_23.role true ↔ e.sameCase = true ∧
    e.identity check_edd8197f25fa_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_edd8197f25fa_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_edd8197f25fa_23.office check_edd8197f25fa_23.remit = .yes :=
  seen_iff check_edd8197f25fa_23 e
example : tests check_edd8197f25fa_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第五条（节选）　乡镇人民政府、街道办事处负责本行政区域内留守儿童的关爱保护和服务工作。
机构身份与职责记录
-/
def check_641f3b59ba48_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "本行政区域内留守儿童的关爱保护和服务工作", .responsible⟩
theorem rule_641f3b59ba48_5 (e : Evidence) :
    review check_641f3b59ba48_5 e = finding check_641f3b59ba48_5.role true ↔ e.sameCase = true ∧
    e.identity check_641f3b59ba48_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641f3b59ba48_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641f3b59ba48_5.office check_641f3b59ba48_5.remit = .yes :=
  seen_iff check_641f3b59ba48_5 e
example : tests check_641f3b59ba48_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第十八条（节选）　各级人民政府应当统筹利用儿童之家、社会工作服务站等场所和资源，为留守儿童提供关爱服务。
机构身份与应办事项记录
-/
def check_641f3b59ba48_18 : Rule :=
  ⟨"各级人民政府", "统筹利用儿童之家、社会工作服务站等场所和资源，为留守儿童提供关爱服务", .duty⟩
theorem rule_641f3b59ba48_18 (e : Evidence) :
    review check_641f3b59ba48_18 e = finding check_641f3b59ba48_18.role true ↔ e.sameCase = true ∧
    e.identity check_641f3b59ba48_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641f3b59ba48_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641f3b59ba48_18.office check_641f3b59ba48_18.remit = .yes :=
  seen_iff check_641f3b59ba48_18 e
example : tests check_641f3b59ba48_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第十九条（节选）　各级人民政府应当建立家庭、学校、社会关爱保护联动机制，对留守儿童的安全处境、监护情况、身心健康状况等进行调查评估，实行分类管理，精准施策，有针对性地开展监护指导、心理疏导、行为矫治和社会救助等关爱保护活动。
机构身份与应办事项记录
-/
def check_641f3b59ba48_19 : Rule :=
  ⟨"各级人民政府", "建立家庭、学校、社会关爱保护联动机制，对留守儿童的安全处境、监护情况、身心健康状况等进行调查评估，实行分类管理，精准施策，有针对性地开展监护指导、心理疏导、行为矫治和社会救助等关爱保护活动", .duty⟩
theorem rule_641f3b59ba48_19 (e : Evidence) :
    review check_641f3b59ba48_19 e = finding check_641f3b59ba48_19.role true ↔ e.sameCase = true ∧
    e.identity check_641f3b59ba48_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641f3b59ba48_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641f3b59ba48_19.office check_641f3b59ba48_19.remit = .yes :=
  seen_iff check_641f3b59ba48_19 e
example : tests check_641f3b59ba48_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第二十条（节选）　各级人民政府应当发展地区特色产业，拓宽就业渠道，优先为留守儿童父母推送求职信息、用工岗位、技能培训等服务，促进留守儿童的父母就近就业创业。
机构身份与应办事项记录
-/
def check_641f3b59ba48_20 : Rule :=
  ⟨"各级人民政府", "发展地区特色产业，拓宽就业渠道，优先为留守儿童父母推送求职信息、用工岗位、技能培训等服务，促进留守儿童的父母就近就业创业", .duty⟩
theorem rule_641f3b59ba48_20 (e : Evidence) :
    review check_641f3b59ba48_20 e = finding check_641f3b59ba48_20.role true ↔ e.sameCase = true ∧
    e.identity check_641f3b59ba48_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641f3b59ba48_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641f3b59ba48_20.office check_641f3b59ba48_20.remit = .yes :=
  seen_iff check_641f3b59ba48_20 e
example : tests check_641f3b59ba48_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第二十六条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会以及其他人民团体、有关社会组织应当发挥自身优势，依托各类留守儿童关爱服务平台，利用课后、休息日、节假日、寒暑假期等重点时段，为留守儿童提供日间照料、送教上门、自护教育、品德教育、心理疏导等关爱服务。
机构身份与应办事项记录
-/
def check_641f3b59ba48_26 : Rule :=
  ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会以及其他人民团体、有关社会组织", "发挥自身优势，依托各类留守儿童关爱服务平台，利用课后、休息日、节假日、寒暑假期等重点时段，为留守儿童提供日间照料、送教上门、自护教育、品德教育、心理疏导等关爱服务", .duty⟩
theorem rule_641f3b59ba48_26 (e : Evidence) :
    review check_641f3b59ba48_26 e = finding check_641f3b59ba48_26.role true ↔ e.sameCase = true ∧
    e.identity check_641f3b59ba48_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641f3b59ba48_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641f3b59ba48_26.office check_641f3b59ba48_26.remit = .yes :=
  seen_iff check_641f3b59ba48_26 e
example : tests check_641f3b59ba48_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第四条（节选）　市人民政府应当把城市管理工作纳入国民经济社会发展规划，建立城市管理协调和资金投入保障机制，提高城市管理和服务水平。
机构身份与应办事项记录
-/
def check_e574ee3bd24c_4 : Rule :=
  ⟨"市人民政府", "把城市管理工作纳入国民经济社会发展规划，建立城市管理协调和资金投入保障机制，提高城市管理和服务水平", .duty⟩
theorem rule_e574ee3bd24c_4 (e : Evidence) :
    review check_e574ee3bd24c_4 e = finding check_e574ee3bd24c_4.role true ↔ e.sameCase = true ∧
    e.identity check_e574ee3bd24c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e574ee3bd24c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e574ee3bd24c_4.office check_e574ee3bd24c_4.remit = .yes :=
  seen_iff check_e574ee3bd24c_4 e
example : tests check_e574ee3bd24c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第六条（节选）　公民、法人和其他组织有权对违反城市管理规定的行为进行检举和控告。
机构身份与权利行使记录
-/
def check_e574ee3bd24c_6 : Rule :=
  ⟨"公民、法人和其他组织", "对违反城市管理规定的行为进行检举和控告", .entitlement⟩
theorem rule_e574ee3bd24c_6 (e : Evidence) :
    review check_e574ee3bd24c_6 e = finding check_e574ee3bd24c_6.role true ↔ e.sameCase = true ∧
    e.identity check_e574ee3bd24c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e574ee3bd24c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e574ee3bd24c_6.office check_e574ee3bd24c_6.remit = .yes :=
  seen_iff check_e574ee3bd24c_6 e
example : tests check_e574ee3bd24c_6 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第八条（节选）　市人民政府应当编制文物保护单位、历史风貌街区和风貌建筑等保护规划，依法划定建设控制地带。
机构身份与应办事项记录
-/
def check_e574ee3bd24c_8 : Rule :=
  ⟨"市人民政府", "编制文物保护单位、历史风貌街区和风貌建筑等保护规划，依法划定建设控制地带", .duty⟩
theorem rule_e574ee3bd24c_8 (e : Evidence) :
    review check_e574ee3bd24c_8 e = finding check_e574ee3bd24c_8.role true ↔ e.sameCase = true ∧
    e.identity check_e574ee3bd24c_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e574ee3bd24c_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e574ee3bd24c_8.office check_e574ee3bd24c_8.remit = .yes :=
  seen_iff check_e574ee3bd24c_8 e
example : tests check_e574ee3bd24c_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第十一条（节选）　市人民政府应当科学规划、稳步推进城中村改造，优化城市空间布局，改善人居环境，提升城市品质和城市发展质量。
机构身份与应办事项记录
-/
def check_e574ee3bd24c_11 : Rule :=
  ⟨"市人民政府", "科学规划、稳步推进城中村改造，优化城市空间布局，改善人居环境，提升城市品质和城市发展质量", .duty⟩
theorem rule_e574ee3bd24c_11 (e : Evidence) :
    review check_e574ee3bd24c_11 e = finding check_e574ee3bd24c_11.role true ↔ e.sameCase = true ∧
    e.identity check_e574ee3bd24c_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e574ee3bd24c_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e574ee3bd24c_11.office check_e574ee3bd24c_11.remit = .yes :=
  seen_iff check_e574ee3bd24c_11 e
example : tests check_e574ee3bd24c_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第十二条（节选）　市人民政府应当因地制宜、有序推进老旧小区、老旧街区综合整治改造，提升老旧小区、老旧街区的配套服务功能，推进无障碍环境和公共设施适老化等建设。
机构身份与应办事项记录
-/
def check_e574ee3bd24c_12 : Rule :=
  ⟨"市人民政府", "因地制宜、有序推进老旧小区、老旧街区综合整治改造，提升老旧小区、老旧街区的配套服务功能，推进无障碍环境和公共设施适老化等建设", .duty⟩
theorem rule_e574ee3bd24c_12 (e : Evidence) :
    review check_e574ee3bd24c_12 e = finding check_e574ee3bd24c_12.role true ↔ e.sameCase = true ∧
    e.identity check_e574ee3bd24c_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e574ee3bd24c_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e574ee3bd24c_12.office check_e574ee3bd24c_12.remit = .yes :=
  seen_iff check_e574ee3bd24c_12 e
example : tests check_e574ee3bd24c_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第十三条（节选）　市人民政府应当根据城市现代化和可持续发展的需要，推进城市地下空间合理开发利用。
机构身份与应办事项记录
-/
def check_e574ee3bd24c_13 : Rule :=
  ⟨"市人民政府", "根据城市现代化和可持续发展的需要，推进城市地下空间合理开发利用", .duty⟩
theorem rule_e574ee3bd24c_13 (e : Evidence) :
    review check_e574ee3bd24c_13 e = finding check_e574ee3bd24c_13.role true ↔ e.sameCase = true ∧
    e.identity check_e574ee3bd24c_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e574ee3bd24c_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e574ee3bd24c_13.office check_e574ee3bd24c_13.remit = .yes :=
  seen_iff check_e574ee3bd24c_13 e
example : tests check_e574ee3bd24c_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第二十五条（节选）　市人民政府应当组织有关部门加强对利用户外场所、空间、设施等发布户外广告、招牌的监督管理。
机构身份与应办事项记录
-/
def check_e574ee3bd24c_25 : Rule :=
  ⟨"市人民政府", "组织有关部门加强对利用户外场所、空间、设施等发布户外广告、招牌的监督管理", .duty⟩
theorem rule_e574ee3bd24c_25 (e : Evidence) :
    review check_e574ee3bd24c_25 e = finding check_e574ee3bd24c_25.role true ↔ e.sameCase = true ∧
    e.identity check_e574ee3bd24c_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e574ee3bd24c_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e574ee3bd24c_25.office check_e574ee3bd24c_25.remit = .yes :=
  seen_iff check_e574ee3bd24c_25 e
example : tests check_e574ee3bd24c_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第三十条（节选）　市人民政府城市绿化主管部门负责公共绿地的建设和养护。
机构身份与职责记录
-/
def check_e574ee3bd24c_30 : Rule :=
  ⟨"市人民政府城市绿化主管部门", "公共绿地的建设和养护", .responsible⟩
theorem rule_e574ee3bd24c_30 (e : Evidence) :
    review check_e574ee3bd24c_30 e = finding check_e574ee3bd24c_30.role true ↔ e.sameCase = true ∧
    e.identity check_e574ee3bd24c_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e574ee3bd24c_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e574ee3bd24c_30.office check_e574ee3bd24c_30.remit = .yes :=
  seen_iff check_e574ee3bd24c_30 e
example : tests check_e574ee3bd24c_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第三十六条（节选）　市城市综合执法部门可以根据需要，划定临时区域（点）和时段供摊贩经营，并向社会公布。
机构身份与可选事项记录
-/
def check_e574ee3bd24c_36 : Rule :=
  ⟨"市城市综合执法部门", "根据需要，划定临时区域（点）和时段供摊贩经营，并向社会公布", .permission⟩
theorem rule_e574ee3bd24c_36 (e : Evidence) :
    review check_e574ee3bd24c_36 e = finding check_e574ee3bd24c_36.role true ↔ e.sameCase = true ∧
    e.identity check_e574ee3bd24c_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e574ee3bd24c_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e574ee3bd24c_36.office check_e574ee3bd24c_36.remit = .yes :=
  seen_iff check_e574ee3bd24c_36 e
example : tests check_e574ee3bd24c_36 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第三十七条（节选）　宾馆、饭店和食堂等集中供餐单位应当按照规定单独收集、存放本单位产生的厨余垃圾。
机构身份与应办事项记录
-/
def check_e574ee3bd24c_37 : Rule :=
  ⟨"宾馆、饭店和食堂等集中供餐单位", "按照规定单独收集、存放本单位产生的厨余垃圾", .duty⟩
theorem rule_e574ee3bd24c_37 (e : Evidence) :
    review check_e574ee3bd24c_37 e = finding check_e574ee3bd24c_37.role true ↔ e.sameCase = true ∧
    e.identity check_e574ee3bd24c_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e574ee3bd24c_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e574ee3bd24c_37.office check_e574ee3bd24c_37.remit = .yes :=
  seen_iff check_e574ee3bd24c_37 e
example : tests check_e574ee3bd24c_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第十二条（节选）　州、县（市）人民政府文化行政主管部门可以将已经认定的本级非遗代表性传承人，向上级人民政府文化行政主管部门推荐为上一级非遗代表性传承人。
机构身份与可选事项记录
-/
def check_9cd403870e4a_12 : Rule :=
  ⟨"州、县（市）人民政府文化行政主管部门", "将已经认定的本级非遗代表性传承人，向上级人民政府文化行政主管部门推荐为上一级非遗代表性传承人", .permission⟩
theorem rule_9cd403870e4a_12 (e : Evidence) :
    review check_9cd403870e4a_12 e = finding check_9cd403870e4a_12.role true ↔ e.sameCase = true ∧
    e.identity check_9cd403870e4a_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9cd403870e4a_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9cd403870e4a_12.office check_9cd403870e4a_12.remit = .yes :=
  seen_iff check_9cd403870e4a_12 e
example : tests check_9cd403870e4a_12 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第十五条（节选）　发展与改革、教育、财政、民族事务、住房和城乡建设、自然资源等有关行政主管部门应当在各自职责范围内，做好非遗代表性传承人的保护工作。
机构身份与应办事项记录
-/
def check_9cd403870e4a_15 : Rule :=
  ⟨"发展与改革、教育、财政、民族事务、住房和城乡建设、自然资源等有关行政主管部门", "在各自职责范围内，做好非遗代表性传承人的保护工作", .duty⟩
theorem rule_9cd403870e4a_15 (e : Evidence) :
    review check_9cd403870e4a_15 e = finding check_9cd403870e4a_15.role true ↔ e.sameCase = true ∧
    e.identity check_9cd403870e4a_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9cd403870e4a_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9cd403870e4a_15.office check_9cd403870e4a_15.remit = .yes :=
  seen_iff check_9cd403870e4a_15 e
example : tests check_9cd403870e4a_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第十六条（节选）　州、县（市）人民政府文化行政主管部门应当结合文化和自然遗产日、节庆、民间习俗，组织开展非物质文化遗产传承、传播和展示活动。
机构身份与应办事项记录
-/
def check_9cd403870e4a_16 : Rule :=
  ⟨"州、县（市）人民政府文化行政主管部门", "结合文化和自然遗产日、节庆、民间习俗，组织开展非物质文化遗产传承、传播和展示活动", .duty⟩
theorem rule_9cd403870e4a_16 (e : Evidence) :
    review check_9cd403870e4a_16 e = finding check_9cd403870e4a_16.role true ↔ e.sameCase = true ∧
    e.identity check_9cd403870e4a_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9cd403870e4a_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9cd403870e4a_16.office check_9cd403870e4a_16.remit = .yes :=
  seen_iff check_9cd403870e4a_16 e
example : tests check_9cd403870e4a_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第十七条（节选）　州、县（市）人民政府应当支持和鼓励非物质文化遗产资源的合理利用，对原始经文、典籍等文献进行整理、校阅、翻译、出版，开发特色传统工艺品、服饰、器皿等商品。
机构身份与应办事项记录
-/
def check_9cd403870e4a_17 : Rule :=
  ⟨"州、县（市）人民政府", "支持和鼓励非物质文化遗产资源的合理利用，对原始经文、典籍等文献进行整理、校阅、翻译、出版，开发特色传统工艺品、服饰、器皿等商品", .duty⟩
theorem rule_9cd403870e4a_17 (e : Evidence) :
    review check_9cd403870e4a_17 e = finding check_9cd403870e4a_17.role true ↔ e.sameCase = true ∧
    e.identity check_9cd403870e4a_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9cd403870e4a_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9cd403870e4a_17.office check_9cd403870e4a_17.remit = .yes :=
  seen_iff check_9cd403870e4a_17 e
example : tests check_9cd403870e4a_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第二十二条（节选）　州、县（市）人民政府应当将非遗代表性传承人保护所需的传承人补助、传承场所建设、传承传播活动等经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_9cd403870e4a_22 : Rule :=
  ⟨"州、县（市）人民政府", "将非遗代表性传承人保护所需的传承人补助、传承场所建设、传承传播活动等经费列入本级财政预算", .duty⟩
theorem rule_9cd403870e4a_22 (e : Evidence) :
    review check_9cd403870e4a_22 e = finding check_9cd403870e4a_22.role true ↔ e.sameCase = true ∧
    e.identity check_9cd403870e4a_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9cd403870e4a_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9cd403870e4a_22.office check_9cd403870e4a_22.remit = .yes :=
  seen_iff check_9cd403870e4a_22 e
example : tests check_9cd403870e4a_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第二十三条（节选）　州、县（市）人民政府应当对文化行政主管部门认定的濒危非遗项目的传承人学徒、传承活动，给予适当经费补助，促进濒危非遗项目的传承发展。
机构身份与应办事项记录
-/
def check_9cd403870e4a_23 : Rule :=
  ⟨"州、县（市）人民政府", "对文化行政主管部门认定的濒危非遗项目的传承人学徒、传承活动，给予适当经费补助，促进濒危非遗项目的传承发展", .duty⟩
theorem rule_9cd403870e4a_23 (e : Evidence) :
    review check_9cd403870e4a_23 e = finding check_9cd403870e4a_23.role true ↔ e.sameCase = true ∧
    e.identity check_9cd403870e4a_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9cd403870e4a_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9cd403870e4a_23.office check_9cd403870e4a_23.remit = .yes :=
  seen_iff check_9cd403870e4a_23 e
example : tests check_9cd403870e4a_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第二十五条（节选）　州、县（市）人民政府文化行政主管部门应当建立非物质文化遗产传承场所，用于非遗项目的宣传、展示，为非遗代表性传承人开展培训、传承提供平台。
机构身份与应办事项记录
-/
def check_9cd403870e4a_25 : Rule :=
  ⟨"州、县（市）人民政府文化行政主管部门", "建立非物质文化遗产传承场所，用于非遗项目的宣传、展示，为非遗代表性传承人开展培训、传承提供平台", .duty⟩
theorem rule_9cd403870e4a_25 (e : Evidence) :
    review check_9cd403870e4a_25 e = finding check_9cd403870e4a_25.role true ↔ e.sameCase = true ∧
    e.identity check_9cd403870e4a_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9cd403870e4a_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9cd403870e4a_25.office check_9cd403870e4a_25.remit = .yes :=
  seen_iff check_9cd403870e4a_25 e
example : tests check_9cd403870e4a_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第二十六条（节选）　州、县（市）人民政府应当建立非遗代表性传承人健康检查制度，及时掌握非遗代表性传承人身体健康状况，确保非物质文化遗产传承活动正常开展。
机构身份与应办事项记录
-/
def check_9cd403870e4a_26 : Rule :=
  ⟨"州、县（市）人民政府", "建立非遗代表性传承人健康检查制度，及时掌握非遗代表性传承人身体健康状况，确保非物质文化遗产传承活动正常开展", .duty⟩
theorem rule_9cd403870e4a_26 (e : Evidence) :
    review check_9cd403870e4a_26 e = finding check_9cd403870e4a_26.role true ↔ e.sameCase = true ∧
    e.identity check_9cd403870e4a_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9cd403870e4a_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9cd403870e4a_26.office check_9cd403870e4a_26.remit = .yes :=
  seen_iff check_9cd403870e4a_26 e
example : tests check_9cd403870e4a_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
