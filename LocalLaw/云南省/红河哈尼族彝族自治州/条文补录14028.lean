import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第十四条（节选）　州人民政府和蒙自市、个旧市、开远市人民政府应当实施湿地保护和恢复工程，建设生态湖滨带和水源涵养林等生态隔离带。
适用语境与履行义务
-/
def check_edd8197f25fa_14 : Rule :=
  ⟨"州人民政府和蒙自市、个旧市、开远市人民政府", "州人民政府和蒙自市、个旧市、开远市人民政府", "", "实施湿地保护和恢复工程，建设生态湖滨带和水源涵养林等生态隔离带", .duty⟩
theorem rule_edd8197f25fa_14 (e : Evidence) :
    review check_edd8197f25fa_14 e = outcome check_edd8197f25fa_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_edd8197f25fa_14.context = .yes ∧ e.party check_edd8197f25fa_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edd8197f25fa_14.action = .yes ∧ qualification check_edd8197f25fa_14 e = .yes :=
  review_iff check_edd8197f25fa_14 e
example : tests check_edd8197f25fa_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第十五条（节选）　三海保护管理范围内经批准的建设项目，工程建设和施工单位应当采取措施，防治水体污染。
适用语境与履行义务
-/
def check_edd8197f25fa_15 : Rule :=
  ⟨"三海保护管理范围内经批准的建设项目", "工程建设和施工单位", "", "采取措施，防治水体污染", .duty⟩
theorem rule_edd8197f25fa_15 (e : Evidence) :
    review check_edd8197f25fa_15 e = outcome check_edd8197f25fa_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_edd8197f25fa_15.context = .yes ∧ e.party check_edd8197f25fa_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edd8197f25fa_15.action = .yes ∧ qualification check_edd8197f25fa_15 e = .yes :=
  review_iff check_edd8197f25fa_15 e
example : tests check_edd8197f25fa_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第二十四条（节选）　任何单位和个人利用水工程或者其他方式从三海取水，应当依法申请领取取水许可证，并缴纳相关规费。
适用语境与履行义务
-/
def check_edd8197f25fa_24 : Rule :=
  ⟨"任何单位和个人利用水工程或者其他方式从三海取水", "任何单位和个人利用水工程或者其他方式从三海取水", "", "依法申请领取取水许可证，并缴纳相关规费", .duty⟩
theorem rule_edd8197f25fa_24 (e : Evidence) :
    review check_edd8197f25fa_24 e = outcome check_edd8197f25fa_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_edd8197f25fa_24.context = .yes ∧ e.party check_edd8197f25fa_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edd8197f25fa_24.action = .yes ∧ qualification check_edd8197f25fa_24 e = .yes :=
  review_iff check_edd8197f25fa_24 e
example : tests check_edd8197f25fa_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第四条（节选）　留守儿童的父母应当履行监护职责，与留守儿童保持密切沟通，给予亲情关爱。
适用语境与履行义务
-/
def check_641f3b59ba48_4 : Rule :=
  ⟨"留守儿童的父母", "留守儿童的父母", "", "履行监护职责，与留守儿童保持密切沟通，给予亲情关爱", .duty⟩
theorem rule_641f3b59ba48_4 (e : Evidence) :
    review check_641f3b59ba48_4 e = outcome check_641f3b59ba48_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_641f3b59ba48_4.context = .yes ∧ e.party check_641f3b59ba48_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641f3b59ba48_4.action = .yes ∧ qualification check_641f3b59ba48_4 e = .yes :=
  review_iff check_641f3b59ba48_4 e
example : tests check_641f3b59ba48_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第七条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会以及其他人民团体、有关社会组织，应当协助各级人民政府及其有关部门、人民检察院、人民法院做好留守儿童关爱保护工作。
适用语境与履行义务
-/
def check_641f3b59ba48_7 : Rule :=
  ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会以及其他人民团体、有关社会组织", "共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会以及其他人民团体、有关社会组织", "", "协助各级人民政府及其有关部门、人民检察院、人民法院做好留守儿童关爱保护工作", .duty⟩
theorem rule_641f3b59ba48_7 (e : Evidence) :
    review check_641f3b59ba48_7 e = outcome check_641f3b59ba48_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_641f3b59ba48_7.context = .yes ∧ e.party check_641f3b59ba48_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641f3b59ba48_7.action = .yes ∧ qualification check_641f3b59ba48_7 e = .yes :=
  review_iff check_641f3b59ba48_7 e
example : tests check_641f3b59ba48_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第十条（节选）　留守儿童的父母应当与留守儿童、被委托人通过电话、视频等方式至少每周联系和交流一次，了解留守儿童生活、健康、学习情况，给予亲情关爱。
适用语境与履行义务
-/
def check_641f3b59ba48_10 : Rule :=
  ⟨"留守儿童的父母", "留守儿童的父母", "", "与留守儿童、被委托人通过电话、视频等方式至少每周联系和交流一次，了解留守儿童生活、健康、学习情况，给予亲情关爱", .duty⟩
theorem rule_641f3b59ba48_10 (e : Evidence) :
    review check_641f3b59ba48_10 e = outcome check_641f3b59ba48_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_641f3b59ba48_10.context = .yes ∧ e.party check_641f3b59ba48_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641f3b59ba48_10.action = .yes ∧ qualification check_641f3b59ba48_10 e = .yes :=
  review_iff check_641f3b59ba48_10 e
example : tests check_641f3b59ba48_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第十三条（节选）　学校、幼儿园应当配合政府有关部门建立、更新留守儿童信息档案。
适用语境与履行义务
-/
def check_641f3b59ba48_13 : Rule :=
  ⟨"学校、幼儿园", "学校、幼儿园", "", "配合政府有关部门建立、更新留守儿童信息档案", .duty⟩
theorem rule_641f3b59ba48_13 (e : Evidence) :
    review check_641f3b59ba48_13 e = outcome check_641f3b59ba48_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_641f3b59ba48_13.context = .yes ∧ e.party check_641f3b59ba48_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641f3b59ba48_13.action = .yes ∧ qualification check_641f3b59ba48_13 e = .yes :=
  review_iff check_641f3b59ba48_13 e
example : tests check_641f3b59ba48_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第十七条（节选）　自治州、县级人民政府可以将留守儿童关爱服务纳入政府购买服务指导性目录，通过政府购买服务方式引入社会组织、专业社工等为留守儿童提供专业服务。
适用语境与选择办理
-/
def check_641f3b59ba48_17 : Rule :=
  ⟨"自治州、县级人民政府", "自治州、县级人民政府", "", "将留守儿童关爱服务纳入政府购买服务指导性目录，通过政府购买服务方式引入社会组织、专业社工等为留守儿童提供专业服务", .choice⟩
theorem rule_641f3b59ba48_17 (e : Evidence) :
    review check_641f3b59ba48_17 e = outcome check_641f3b59ba48_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_641f3b59ba48_17.context = .yes ∧ e.party check_641f3b59ba48_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641f3b59ba48_17.action = .yes ∧ qualification check_641f3b59ba48_17 e = .yes :=
  review_iff check_641f3b59ba48_17 e
example : tests check_641f3b59ba48_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第二十八条（节选）　留守儿童的父母不依法履行监护职责或者严重侵犯被监护的留守儿童合法权益的，人民法院可以根据有关人员或者单位的申请，依法作出人身安全保护令或者撤销监护人资格。
适用语境与选择办理
-/
def check_641f3b59ba48_28 : Rule :=
  ⟨"留守儿童的父母不依法履行监护职责或者严重侵犯被监护的留守儿童合法权益的", "人民法院", "", "根据有关人员或者单位的申请，依法作出人身安全保护令或者撤销监护人资格", .choice⟩
theorem rule_641f3b59ba48_28 (e : Evidence) :
    review check_641f3b59ba48_28 e = outcome check_641f3b59ba48_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_641f3b59ba48_28.context = .yes ∧ e.party check_641f3b59ba48_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641f3b59ba48_28.action = .yes ∧ qualification check_641f3b59ba48_28 e = .yes :=
  review_iff check_641f3b59ba48_28 e
example : tests check_641f3b59ba48_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第三条（节选）　城市管理应当坚持政府主导、科学规划、综合治理、公众参与、社会监督的原则。
适用语境与履行义务
-/
def check_e574ee3bd24c_3 : Rule :=
  ⟨"城市管理", "城市管理", "", "坚持政府主导、科学规划、综合治理、公众参与、社会监督的原则", .duty⟩
theorem rule_e574ee3bd24c_3 (e : Evidence) :
    review check_e574ee3bd24c_3 e = outcome check_e574ee3bd24c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e574ee3bd24c_3.context = .yes ∧ e.party check_e574ee3bd24c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e574ee3bd24c_3.action = .yes ∧ qualification check_e574ee3bd24c_3 e = .yes :=
  review_iff check_e574ee3bd24c_3 e
example : tests check_e574ee3bd24c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第十六条（节选）　任何单位和个人不得擅自在城市道路范围内设置道闸、路桩、地锁、隔离墩等设施。
适用语境与禁止行为
-/
def check_e574ee3bd24c_16 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "擅自在城市道路范围内设置道闸、路桩、地锁、隔离墩等设施", .ban⟩
theorem rule_e574ee3bd24c_16 (e : Evidence) :
    review check_e574ee3bd24c_16 e = outcome check_e574ee3bd24c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e574ee3bd24c_16.context = .yes ∧ e.party check_e574ee3bd24c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e574ee3bd24c_16.action = .yes ∧ qualification check_e574ee3bd24c_16 e = .yes :=
  review_iff check_e574ee3bd24c_16 e
example : tests check_e574ee3bd24c_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第十九条（节选）　城市排水与污水处理设施应当定期维护、及时修复，保证井（沟）盖规范、管网完整通畅，泵站完好，运行正常。
适用语境与履行义务
-/
def check_e574ee3bd24c_19 : Rule :=
  ⟨"城市排水与污水处理设施", "城市排水与污水处理设施", "", "定期维护、及时修复，保证井（沟）盖规范、管网完整通畅，泵站完好，运行正常", .duty⟩
theorem rule_e574ee3bd24c_19 (e : Evidence) :
    review check_e574ee3bd24c_19 e = outcome check_e574ee3bd24c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e574ee3bd24c_19.context = .yes ∧ e.party check_e574ee3bd24c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e574ee3bd24c_19.action = .yes ∧ qualification check_e574ee3bd24c_19 e = .yes :=
  review_iff check_e574ee3bd24c_19 e
example : tests check_e574ee3bd24c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第二十三条（节选）　从事道路运输及相关业务车辆应当依法经营。
限定方式与履行义务
-/
def check_e574ee3bd24c_23 : Rule :=
  ⟨"从事道路运输及相关业务车辆", "从事道路运输及相关业务车辆", "依法", "经营", .duty⟩
theorem rule_e574ee3bd24c_23 (e : Evidence) :
    review check_e574ee3bd24c_23 e = outcome check_e574ee3bd24c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e574ee3bd24c_23.context = .yes ∧ e.party check_e574ee3bd24c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e574ee3bd24c_23.action = .yes ∧ qualification check_e574ee3bd24c_23 e = .yes :=
  review_iff check_e574ee3bd24c_23 e
example : tests check_e574ee3bd24c_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第二十七条（节选）　城市绿化应当符合城市绿化规划。
适用语境与履行义务
-/
def check_e574ee3bd24c_27 : Rule :=
  ⟨"城市绿化", "城市绿化", "", "符合城市绿化规划", .duty⟩
theorem rule_e574ee3bd24c_27 (e : Evidence) :
    review check_e574ee3bd24c_27 e = outcome check_e574ee3bd24c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e574ee3bd24c_27.context = .yes ∧ e.party check_e574ee3bd24c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e574ee3bd24c_27.action = .yes ∧ qualification check_e574ee3bd24c_27 e = .yes :=
  review_iff check_e574ee3bd24c_27 e
example : tests check_e574ee3bd24c_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第三十二条（节选）　城市市容与环境卫生管理实行责任区制度，市人民政府环境卫生等主管部门应当合理划定责任区域，明确责任人、责任事项和监管单位。
适用语境与履行义务
-/
def check_e574ee3bd24c_32 : Rule :=
  ⟨"城市市容与环境卫生管理实行责任区制度", "市人民政府环境卫生等主管部门", "", "合理划定责任区域，明确责任人、责任事项和监管单位", .duty⟩
theorem rule_e574ee3bd24c_32 (e : Evidence) :
    review check_e574ee3bd24c_32 e = outcome check_e574ee3bd24c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_e574ee3bd24c_32.context = .yes ∧ e.party check_e574ee3bd24c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e574ee3bd24c_32.action = .yes ∧ qualification check_e574ee3bd24c_32 e = .yes :=
  review_iff check_e574ee3bd24c_32 e
example : tests check_e574ee3bd24c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第三十五条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施，防止物料遗撒造成扬尘污染。
适用语境与履行义务
-/
def check_e574ee3bd24c_35 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆", "运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆", "", "采取密闭或者其他措施，防止物料遗撒造成扬尘污染", .duty⟩
theorem rule_e574ee3bd24c_35 (e : Evidence) :
    review check_e574ee3bd24c_35 e = outcome check_e574ee3bd24c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e574ee3bd24c_35.context = .yes ∧ e.party check_e574ee3bd24c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e574ee3bd24c_35.action = .yes ∧ qualification check_e574ee3bd24c_35 e = .yes :=
  review_iff check_e574ee3bd24c_35 e
example : tests check_e574ee3bd24c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第三十九条（节选）　市人民政府在高考、中考等期间，可以对特定区域内产生噪声污染的建筑施工、商业经营、交通运输等活动采取临时性管制措施并提前公告。
适用语境与选择办理
-/
def check_e574ee3bd24c_39 : Rule :=
  ⟨"市人民政府在高考、中考等期间", "市人民政府在高考、中考等期间", "", "对特定区域内产生噪声污染的建筑施工、商业经营、交通运输等活动采取临时性管制措施并提前公告", .choice⟩
theorem rule_e574ee3bd24c_39 (e : Evidence) :
    review check_e574ee3bd24c_39 e = outcome check_e574ee3bd24c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_e574ee3bd24c_39.context = .yes ∧ e.party check_e574ee3bd24c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e574ee3bd24c_39.action = .yes ∧ qualification check_e574ee3bd24c_39 e = .yes :=
  review_iff check_e574ee3bd24c_39 e
example : tests check_e574ee3bd24c_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第七条（节选）　公民本人也可以申请作为非遗代表性传承人。
适用语境与选择办理
-/
def check_9cd403870e4a_7 : Rule :=
  ⟨"公民本人也", "公民本人也", "", "申请作为非遗代表性传承人", .choice⟩
theorem rule_9cd403870e4a_7 (e : Evidence) :
    review check_9cd403870e4a_7 e = outcome check_9cd403870e4a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9cd403870e4a_7.context = .yes ∧ e.party check_9cd403870e4a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9cd403870e4a_7.action = .yes ∧ qualification check_9cd403870e4a_7 e = .yes :=
  review_iff check_9cd403870e4a_7 e
example : tests check_9cd403870e4a_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
