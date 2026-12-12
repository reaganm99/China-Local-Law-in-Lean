import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第十八条（节选）　对不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_a4f0c10d137c_18 : Clause := .duty "对不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_a4f0c10d137c_18 (f : Key → Fact) :
    evaluate check_a4f0c10d137c_18 f = .opposed ↔ Opposed check_a4f0c10d137c_18 f :=
  opposed_iff _ _
example : probes check_a4f0c10d137c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第二十五条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_a4f0c10d137c_25 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_a4f0c10d137c_25 (f : Key → Fact) :
    evaluate check_a4f0c10d137c_25 f = .opposed ↔ Opposed check_a4f0c10d137c_25 f :=
  opposed_iff _ _
example : probes check_a4f0c10d137c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第四十八条（节选）　地方性法规明确要求有关国家机关对专门事项作出配套规定的，有关国家机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_a4f0c10d137c_48 : Clause := .duty "地方性法规明确要求有关国家机关对专门事项作出配套规定的" "有关国家机关" "自法规施行之日起一年内作出规定"
theorem rule_a4f0c10d137c_48 (f : Key → Fact) :
    evaluate check_a4f0c10d137c_48 f = .opposed ↔ Opposed check_a4f0c10d137c_48 f :=
  opposed_iff _ _
example : probes check_a4f0c10d137c_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第十二条（节选）　因预保护造成合法权益受到损失的，县（市、区）人民政府应当给予补偿。
条件义务
-/
def check_4b5aa0d8d87f_12 : Clause := .duty "因预保护造成合法权益受到损失的" "县（市、区）人民政府" "给予补偿"
theorem rule_4b5aa0d8d87f_12 (f : Key → Fact) :
    evaluate check_4b5aa0d8d87f_12 f = .opposed ↔ Opposed check_4b5aa0d8d87f_12 f :=
  opposed_iff _ _
example : probes check_4b5aa0d8d87f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文节选
第六条（节选）　物业服务企业应当对服务区域内违法养犬行为予以制止，并向有关行政管理部门报告。
并列义务
-/
def check_72061826798d_6 : Clause := .both "物业服务企业" "对服务区域内违法养犬行为予以制止" "向有关行政管理部门报告"
theorem rule_72061826798d_6 (f : Key → Fact) :
    evaluate check_72061826798d_6 f = .opposed ↔ Opposed check_72061826798d_6 f :=
  opposed_iff _ _
example : probes check_72061826798d_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文节选
第十一条（节选）　单位申请办理实名养犬登记的，应当提供单位信息、犬只管理人身份信息。
条件义务
-/
def check_72061826798d_11 : Clause := .duty "单位申请办理实名养犬登记的" "" "提供单位信息、犬只管理人身份信息"
theorem rule_72061826798d_11 (f : Key → Fact) :
    evaluate check_72061826798d_11 f = .opposed ↔ Opposed check_72061826798d_11 f :=
  opposed_iff _ _
example : probes check_72061826798d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第十五条（节选）　农贸市场开办者发现场内经营者存在违反食品安全法律、法规情形的，应当及时制止并报告相关行政主管部门。
条件义务
-/
def check_c4557adc36ee_15 : Clause := .duty "农贸市场开办者发现场内经营者存在违反食品安全法律、法规情形的" "" "及时制止并报告相关行政主管部门"
theorem rule_c4557adc36ee_15 (f : Key → Fact) :
    evaluate check_c4557adc36ee_15 f = .opposed ↔ Opposed check_c4557adc36ee_15 f :=
  opposed_iff _ _
example : probes check_c4557adc36ee_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第二十九条（节选）　市、县（市、区）人民政府相关部门应当及时受理农贸市场开办者、场内经营者、消费者以及其他公民、法人、组织的投诉、举报，并按照规定时限告知处理结果。
并列义务
-/
def check_c4557adc36ee_29 : Clause := .both "市、县（市、区）人民政府相关部门" "及时受理农贸市场开办者、场内经营者、消费者以及其他公民、法人、组织的投诉、举报" "按照规定时限告知处理结果"
theorem rule_c4557adc36ee_29 (f : Key → Fact) :
    evaluate check_c4557adc36ee_29 f = .opposed ↔ Opposed check_c4557adc36ee_29 f :=
  opposed_iff _ _
example : probes check_c4557adc36ee_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第十七条（节选）　经批准临时占用城市道路、广场等公共场所进行文化、商业、装修等活动的，应当保持公共场所整洁、通行畅通。
条件义务
-/
def check_0b8f22303edb_17 : Clause := .duty "经批准临时占用城市道路、广场等公共场所进行文化、商业、装修等活动的" "" "保持公共场所整洁、通行畅通"
theorem rule_0b8f22303edb_17 (f : Key → Fact) :
    evaluate check_0b8f22303edb_17 f = .opposed ↔ Opposed check_0b8f22303edb_17 f :=
  opposed_iff _ _
example : probes check_0b8f22303edb_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第二十七条（节选）　委托环境卫生专业单位清扫处理的，应当按照有关规定交纳服务费。
条件义务
-/
def check_0b8f22303edb_27 : Clause := .duty "委托环境卫生专业单位清扫处理的" "" "按照有关规定交纳服务费"
theorem rule_0b8f22303edb_27 (f : Key → Fact) :
    evaluate check_0b8f22303edb_27 f = .opposed ↔ Opposed check_0b8f22303edb_27 f :=
  opposed_iff _ _
example : probes check_0b8f22303edb_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第八条（节选）　未达到标准的，县（市、区）人民政府应当通过补建、购置、置换、租赁、改造等方式配置到位。
条件义务
-/
def check_422c45febc0c_8 : Clause := .duty "未达到标准的" "县（市、区）人民政府" "通过补建、购置、置换、租赁、改造等方式配置到位"
theorem rule_422c45febc0c_8 (f : Key → Fact) :
    evaluate check_422c45febc0c_8 f = .opposed ↔ Opposed check_422c45febc0c_8 f :=
  opposed_iff _ _
example : probes check_422c45febc0c_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第二十五条（节选）　委托重新鉴定的，应当选择原鉴定单位以外的其他鉴定单位。
条件义务
-/
def check_f75dcba1fc6f_25 : Clause := .duty "委托重新鉴定的" "" "选择原鉴定单位以外的其他鉴定单位"
theorem rule_f75dcba1fc6f_25 (f : Key → Fact) :
    evaluate check_f75dcba1fc6f_25 f = .opposed ↔ Opposed check_f75dcba1fc6f_25 f :=
  opposed_iff _ _
example : probes check_f75dcba1fc6f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第三十二条（节选）　对鉴定属于危险房屋不能继续使用的，不得居住、转让、出租或者用作生产经营场所。
条件禁止
-/
def check_f75dcba1fc6f_32 : Clause := .ban "对鉴定属于危险房屋不能继续使用的" "" "居住、转让、出租或者用作生产经营场所"
theorem rule_f75dcba1fc6f_32 (f : Key → Fact) :
    evaluate check_f75dcba1fc6f_32 f = .opposed ↔ Opposed check_f75dcba1fc6f_32 f :=
  opposed_iff _ _
example : probes check_f75dcba1fc6f_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第三十六条（节选）　房产主管部门应当将达到设计合理使用年限房屋的相关信息书面告知房屋安全责任人，并督促其及时委托房屋安全鉴定单位进行鉴定。
并列义务
-/
def check_f75dcba1fc6f_36 : Clause := .both "房产主管部门" "将达到设计合理使用年限房屋的相关信息书面告知房屋安全责任人" "督促其及时委托房屋安全鉴定单位进行鉴定"
theorem rule_f75dcba1fc6f_36 (f : Key → Fact) :
    evaluate check_f75dcba1fc6f_36 f = .opposed ↔ Opposed check_f75dcba1fc6f_36 f :=
  opposed_iff _ _
example : probes check_f75dcba1fc6f_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第二十一条（节选）　市、县（市、区）精神文明建设工作机构应当制定本行政区域文明行为指引规范和需要重点治理的不文明行为清单，并向社会公布。
并列义务
-/
def check_d2315485ce1c_21 : Clause := .both "市、县（市、区）精神文明建设工作机构" "制定本行政区域文明行为指引规范和需要重点治理的不文明行为清单" "向社会公布"
theorem rule_d2315485ce1c_21 (f : Key → Fact) :
    evaluate check_d2315485ce1c_21 f = .opposed ↔ Opposed check_d2315485ce1c_21 f :=
  opposed_iff _ _
example : probes check_d2315485ce1c_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第二十五条（节选）　合法建（构）筑物因苏仙岭―万华岩风景名胜区规划和保护需要改造、拆除、迁出的，应当依法给予补偿。
条件义务
-/
def check_2e11101802d3_25 : Clause := .duty "合法建（构）筑物因苏仙岭―万华岩风景名胜区规划和保护需要改造、拆除、迁出的" "" "依法给予补偿"
theorem rule_2e11101802d3_25 (f : Key → Fact) :
    evaluate check_2e11101802d3_25 f = .opposed ↔ Opposed check_2e11101802d3_25 f :=
  opposed_iff _ _
example : probes check_2e11101802d3_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
