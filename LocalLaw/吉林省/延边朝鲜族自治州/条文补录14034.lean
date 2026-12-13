import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第三条（节选）　养犬管理应当遵循政府部门监管，养犬人自律，基层组织参与和公众监督相结合的原则。
适用语境与履行义务
-/
def check_bac08cd5f46c_3 : Rule :=
  ⟨"养犬管理", "养犬管理", "", "遵循政府部门监管，养犬人自律，基层组织参与和公众监督相结合的原则", .duty⟩
theorem rule_bac08cd5f46c_3 (e : Evidence) :
    review check_bac08cd5f46c_3 e = outcome check_bac08cd5f46c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_bac08cd5f46c_3.context = .yes ∧ e.party check_bac08cd5f46c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bac08cd5f46c_3.action = .yes ∧ qualification check_bac08cd5f46c_3 e = .yes :=
  review_iff check_bac08cd5f46c_3 e
example : tests check_bac08cd5f46c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第七条（节选）　广播、电视、报刊、网站等新闻媒体应当加强文明养犬宣传教育,引导养犬人形成良好的养犬习惯。
适用语境与履行义务
-/
def check_bac08cd5f46c_7 : Rule :=
  ⟨"广播、电视、报刊、网站等新闻媒体", "广播、电视、报刊、网站等新闻媒体", "", "加强文明养犬宣传教育,引导养犬人形成良好的养犬习惯", .duty⟩
theorem rule_bac08cd5f46c_7 (e : Evidence) :
    review check_bac08cd5f46c_7 e = outcome check_bac08cd5f46c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_bac08cd5f46c_7.context = .yes ∧ e.party check_bac08cd5f46c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bac08cd5f46c_7.action = .yes ∧ qualification check_bac08cd5f46c_7 e = .yes :=
  review_iff check_bac08cd5f46c_7 e
example : tests check_bac08cd5f46c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第二十三条（节选）　任何单位和个人发现禁养犬、流浪犬、无主犬，可以送交犬只留检场所或者报告城市管理行政执法部门。
适用语境与选择办理
-/
def check_bac08cd5f46c_23 : Rule :=
  ⟨"任何单位和个人发现禁养犬、流浪犬、无主犬", "任何单位和个人发现禁养犬、流浪犬、无主犬", "", "送交犬只留检场所或者报告城市管理行政执法部门", .choice⟩
theorem rule_bac08cd5f46c_23 (e : Evidence) :
    review check_bac08cd5f46c_23 e = outcome check_bac08cd5f46c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_bac08cd5f46c_23.context = .yes ∧ e.party check_bac08cd5f46c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bac08cd5f46c_23.action = .yes ∧ qualification check_bac08cd5f46c_23 e = .yes :=
  review_iff check_bac08cd5f46c_23 e
example : tests check_bac08cd5f46c_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第二十六条（节选）　收容救助的犬只不得用于营利活动。
适用语境与禁止行为
-/
def check_bac08cd5f46c_26 : Rule :=
  ⟨"收容救助的犬只", "收容救助的犬只", "", "用于营利活动", .ban⟩
theorem rule_bac08cd5f46c_26 (e : Evidence) :
    review check_bac08cd5f46c_26 e = outcome check_bac08cd5f46c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_bac08cd5f46c_26.context = .yes ∧ e.party check_bac08cd5f46c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bac08cd5f46c_26.action = .yes ∧ qualification check_bac08cd5f46c_26 e = .yes :=
  review_iff check_bac08cd5f46c_26 e
example : tests check_bac08cd5f46c_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第二十一条（节选）　现有架空线缆、杆架和控制箱柜等应当根据城市规划逐步下地铺设或者采取隐蔽措施。
适用语境与履行义务
-/
def check_ee8032f9c823_21 : Rule :=
  ⟨"现有架空线缆、杆架和控制箱柜等", "现有架空线缆、杆架和控制箱柜等", "", "根据城市规划逐步下地铺设或者采取隐蔽措施", .duty⟩
theorem rule_ee8032f9c823_21 (e : Evidence) :
    review check_ee8032f9c823_21 e = outcome check_ee8032f9c823_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee8032f9c823_21.context = .yes ∧ e.party check_ee8032f9c823_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee8032f9c823_21.action = .yes ∧ qualification check_ee8032f9c823_21 e = .yes :=
  review_iff check_ee8032f9c823_21 e
example : tests check_ee8032f9c823_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第二十四条（节选）　市场监督管理部门对依法确认告知的违法建（构）筑物不得登记为生产经营性场所。
适用语境与禁止行为
-/
def check_ee8032f9c823_24 : Rule :=
  ⟨"市场监督管理部门对依法确认告知的违法建（构）筑物", "市场监督管理部门对依法确认告知的违法建（构）筑物", "", "登记为生产经营性场所", .ban⟩
theorem rule_ee8032f9c823_24 (e : Evidence) :
    review check_ee8032f9c823_24 e = outcome check_ee8032f9c823_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee8032f9c823_24.context = .yes ∧ e.party check_ee8032f9c823_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee8032f9c823_24.action = .yes ∧ qualification check_ee8032f9c823_24 e = .yes :=
  review_iff check_ee8032f9c823_24 e
example : tests check_ee8032f9c823_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_485532ed9ccc_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_485532ed9ccc_3 (e : Evidence) :
    review check_485532ed9ccc_3 e = outcome check_485532ed9ccc_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_3.context = .yes ∧ e.party check_485532ed9ccc_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_3.action = .yes ∧ qualification check_485532ed9ccc_3 e = .yes :=
  review_iff check_485532ed9ccc_3 e
example : tests check_485532ed9ccc_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第六条（节选）　州、县（市）人民政府应当加强对安全生产工作的领导，支持、督促有关部门依法履行安全生产监督管理职责，建立健全安全生产工作协调机制，统筹协调解决本行政区域内安全生产工作的重大事项。
适用语境与履行义务
-/
def check_485532ed9ccc_6 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "加强对安全生产工作的领导，支持、督促有关部门依法履行安全生产监督管理职责，建立健全安全生产工作协调机制，统筹协调解决本行政区域内安全生产工作的重大事项", .duty⟩
theorem rule_485532ed9ccc_6 (e : Evidence) :
    review check_485532ed9ccc_6 e = outcome check_485532ed9ccc_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_6.context = .yes ∧ e.party check_485532ed9ccc_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_6.action = .yes ∧ qualification check_485532ed9ccc_6 e = .yes :=
  review_iff check_485532ed9ccc_6 e
example : tests check_485532ed9ccc_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第十五条（节选）　生产经营单位主要负责人和安全生产管理人员应当具备与生产经营活动相适应的安全生产知识和管理能力。
适用语境与履行义务
-/
def check_485532ed9ccc_15 : Rule :=
  ⟨"生产经营单位主要负责人和安全生产管理人员", "生产经营单位主要负责人和安全生产管理人员", "", "具备与生产经营活动相适应的安全生产知识和管理能力", .duty⟩
theorem rule_485532ed9ccc_15 (e : Evidence) :
    review check_485532ed9ccc_15 e = outcome check_485532ed9ccc_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_15.context = .yes ∧ e.party check_485532ed9ccc_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_15.action = .yes ∧ qualification check_485532ed9ccc_15 e = .yes :=
  review_iff check_485532ed9ccc_15 e
example : tests check_485532ed9ccc_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第二十五条（节选）　生产经营单位在户外设置的广告、岗亭、灯箱、牌匾、雕塑等设施以及安装的空调室外机、排气扇等悬挂物，应当定期检查、维护，将检查维护情况记录存档。
适用语境与履行义务
-/
def check_485532ed9ccc_25 : Rule :=
  ⟨"生产经营单位在户外设置的广告、岗亭、灯箱、牌匾、雕塑等设施以及安装的空调室外机、排气扇等悬挂物", "生产经营单位在户外设置的广告、岗亭、灯箱、牌匾、雕塑等设施以及安装的空调室外机、排气扇等悬挂物", "", "定期检查、维护，将检查维护情况记录存档", .duty⟩
theorem rule_485532ed9ccc_25 (e : Evidence) :
    review check_485532ed9ccc_25 e = outcome check_485532ed9ccc_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_25.context = .yes ∧ e.party check_485532ed9ccc_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_25.action = .yes ∧ qualification check_485532ed9ccc_25 e = .yes :=
  review_iff check_485532ed9ccc_25 e
example : tests check_485532ed9ccc_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第三十一条（节选）　监督检查不得影响被检查单位的正常生产经营活动。
适用语境与禁止行为
-/
def check_485532ed9ccc_31 : Rule :=
  ⟨"监督检查", "监督检查", "", "影响被检查单位的正常生产经营活动", .ban⟩
theorem rule_485532ed9ccc_31 (e : Evidence) :
    review check_485532ed9ccc_31 e = outcome check_485532ed9ccc_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_31.context = .yes ∧ e.party check_485532ed9ccc_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_31.action = .yes ∧ qualification check_485532ed9ccc_31 e = .yes :=
  review_iff check_485532ed9ccc_31 e
example : tests check_485532ed9ccc_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第三十三条（节选）　州、县（市）人民政府应当加强安全生产诚信体系建设。
适用语境与履行义务
-/
def check_485532ed9ccc_33 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "加强安全生产诚信体系建设", .duty⟩
theorem rule_485532ed9ccc_33 (e : Evidence) :
    review check_485532ed9ccc_33 e = outcome check_485532ed9ccc_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_33.context = .yes ∧ e.party check_485532ed9ccc_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_33.action = .yes ∧ qualification check_485532ed9ccc_33 e = .yes :=
  review_iff check_485532ed9ccc_33 e
example : tests check_485532ed9ccc_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第十条（节选）　公民应当牢固树立新时代中国特色社会主义共同理想，自觉践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，尊重民族习俗,提升个人品德，遵守宪法、法律法规和公序良俗及其他文明行为规范。
适用语境与履行义务
-/
def check_79ab1049284c_10 : Rule :=
  ⟨"公民", "公民", "", "牢固树立新时代中国特色社会主义共同理想，自觉践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，尊重民族习俗,提升个人品德，遵守宪法、法律法规和公序良俗及其他文明行为规范", .duty⟩
theorem rule_79ab1049284c_10 (e : Evidence) :
    review check_79ab1049284c_10 e = outcome check_79ab1049284c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_79ab1049284c_10.context = .yes ∧ e.party check_79ab1049284c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79ab1049284c_10.action = .yes ∧ qualification check_79ab1049284c_10 e = .yes :=
  review_iff check_79ab1049284c_10 e
example : tests check_79ab1049284c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第二十条（节选）　公民应当遵循诚信原则，秉持诚实，恪守承诺，增强守信自律意识。
适用语境与履行义务
-/
def check_79ab1049284c_20 : Rule :=
  ⟨"公民", "公民", "", "遵循诚信原则，秉持诚实，恪守承诺，增强守信自律意识", .duty⟩
theorem rule_79ab1049284c_20 (e : Evidence) :
    review check_79ab1049284c_20 e = outcome check_79ab1049284c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_79ab1049284c_20.context = .yes ∧ e.party check_79ab1049284c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79ab1049284c_20.action = .yes ∧ qualification check_79ab1049284c_20 e = .yes :=
  review_iff check_79ab1049284c_20 e
example : tests check_79ab1049284c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第二十二条（节选）　公民在涉外活动中，应当尊重对方文化习俗，遵守国际礼仪的基本准则，展现中华美德，树立自尊自信、开放包容、积极向上的良好形象。
适用语境与履行义务
-/
def check_79ab1049284c_22 : Rule :=
  ⟨"公民在涉外活动中", "公民在涉外活动中", "", "尊重对方文化习俗，遵守国际礼仪的基本准则，展现中华美德，树立自尊自信、开放包容、积极向上的良好形象", .duty⟩
theorem rule_79ab1049284c_22 (e : Evidence) :
    review check_79ab1049284c_22 e = outcome check_79ab1049284c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_79ab1049284c_22.context = .yes ∧ e.party check_79ab1049284c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79ab1049284c_22.action = .yes ∧ qualification check_79ab1049284c_22 e = .yes :=
  review_iff check_79ab1049284c_22 e
example : tests check_79ab1049284c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第四十六条（节选）　报纸、广播、电视及网络媒体和户外广告设施经营管理单位应当刊播公益广告，褒扬和宣传文明行为，依法依规曝光和批评不文明行为。
适用语境与履行义务
-/
def check_79ab1049284c_46 : Rule :=
  ⟨"报纸、广播、电视及网络媒体和户外广告设施经营管理单位", "报纸、广播、电视及网络媒体和户外广告设施经营管理单位", "", "刊播公益广告，褒扬和宣传文明行为，依法依规曝光和批评不文明行为", .duty⟩
theorem rule_79ab1049284c_46 (e : Evidence) :
    review check_79ab1049284c_46 e = outcome check_79ab1049284c_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_79ab1049284c_46.context = .yes ∧ e.party check_79ab1049284c_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79ab1049284c_46.action = .yes ∧ qualification check_79ab1049284c_46 e = .yes :=
  review_iff check_79ab1049284c_46 e
example : tests check_79ab1049284c_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
