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

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_abeffa6fad7c_8 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_abeffa6fad7c_8 (f : Key → Fact) :
    evaluate check_abeffa6fad7c_8 f = .opposed ↔ Opposed check_abeffa6fad7c_8 f :=
  opposed_iff _ _
example : probes check_abeffa6fad7c_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第十七条（节选）　对有关专门委员会或者工作委员会的重要的审查意见没有采纳的，应当向有关专门委员会或者工作委员会反馈。
条件义务
-/
def check_abeffa6fad7c_17 : Clause := .duty "对有关专门委员会或者工作委员会的重要的审查意见没有采纳的" "" "向有关专门委员会或者工作委员会反馈"
theorem rule_abeffa6fad7c_17 (f : Key → Fact) :
    evaluate check_abeffa6fad7c_17 f = .opposed ↔ Opposed check_abeffa6fad7c_17 f :=
  opposed_iff _ _
example : probes check_abeffa6fad7c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第二十八条（节选）　利用传统村落资源从事经营活动的，应当保障村民依法享有的收益。
条件义务
-/
def check_e9ff96859dd0_28 : Clause := .duty "利用传统村落资源从事经营活动的" "" "保障村民依法享有的收益"
theorem rule_e9ff96859dd0_28 (f : Key → Fact) :
    evaluate check_e9ff96859dd0_28 f = .opposed ↔ Opposed check_e9ff96859dd0_28 f :=
  opposed_iff _ _
example : probes check_e9ff96859dd0_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第三十六条（节选）　在传统村落保护范围内涉及文物保护、非物质文化遗产保护的，应当遵守文物保护、非物质文化遗产保护相关法律、法规的规定。
条件义务
-/
def check_e9ff96859dd0_36 : Clause := .duty "在传统村落保护范围内涉及文物保护、非物质文化遗产保护的" "" "遵守文物保护、非物质文化遗产保护相关法律、法规的规定"
theorem rule_e9ff96859dd0_36 (f : Key → Fact) :
    evaluate check_e9ff96859dd0_36 f = .opposed ↔ Opposed check_e9ff96859dd0_36 f :=
  opposed_iff _ _
example : probes check_e9ff96859dd0_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第二十一条（节选）　业主对上述资金的收支情况有异议的，业主委员会应当作出说明。
条件义务
-/
def check_dab41733de86_21 : Clause := .duty "业主对上述资金的收支情况有异议的" "业主委员会" "作出说明"
theorem rule_dab41733de86_21 (f : Key → Fact) :
    evaluate check_dab41733de86_21 f = .opposed ↔ Opposed check_dab41733de86_21 f :=
  opposed_iff _ _
example : probes check_dab41733de86_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第三十七条（节选）　业主对公示内容有异议的，物业服务企业应当予以答复并提供相关资料查询。
条件义务
-/
def check_dab41733de86_37 : Clause := .duty "业主对公示内容有异议的" "物业服务企业" "予以答复并提供相关资料查询"
theorem rule_dab41733de86_37 (f : Key → Fact) :
    evaluate check_dab41733de86_37 f = .opposed ↔ Opposed check_dab41733de86_37 f :=
  opposed_iff _ _
example : probes check_dab41733de86_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第四十条（节选）　电梯、消防、监控等共用设施设备无法正常使用的，原物业服务企业应当按照合同约定修复或者承担相应责任。
条件义务
-/
def check_dab41733de86_40 : Clause := .duty "电梯、消防、监控等共用设施设备无法正常使用的" "原物业服务企业" "按照合同约定修复或者承担相应责任"
theorem rule_dab41733de86_40 (f : Key → Fact) :
    evaluate check_dab41733de86_40 f = .opposed ↔ Opposed check_dab41733de86_40 f :=
  opposed_iff _ _
example : probes check_dab41733de86_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第四十四条（节选）　因阻挠维修、更新造成其他业主、物业使用人财产损失的，责任人应当依法负责修复或者赔偿。
条件义务
-/
def check_dab41733de86_44 : Clause := .duty "因阻挠维修、更新造成其他业主、物业使用人财产损失的" "责任人" "依法负责修复或者赔偿"
theorem rule_dab41733de86_44 (f : Key → Fact) :
    evaluate check_dab41733de86_44 f = .opposed ↔ Opposed check_dab41733de86_44 f :=
  opposed_iff _ _
example : probes check_dab41733de86_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第四十七条（节选）　已投入使用的设施设备及相关管线尚未移交专业经营单位维护管理的，物业管理行政主管部门应当会同相关行业主管部门组织专业经营单位按照国家有关规定进行验收。
条件义务
-/
def check_dab41733de86_47 : Clause := .duty "已投入使用的设施设备及相关管线尚未移交专业经营单位维护管理的" "物业管理行政主管部门" "会同相关行业主管部门组织专业经营单位按照国家有关规定进行验收"
theorem rule_dab41733de86_47 (f : Key → Fact) :
    evaluate check_dab41733de86_47 f = .opposed ↔ Opposed check_dab41733de86_47 f :=
  opposed_iff _ _
example : probes check_dab41733de86_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文节选
第十六条（节选）　携带未在本市登记的犬只进入本市重点管理区的，应当持有有效狂犬病免疫证明。
条件义务
-/
def check_0785eb40962d_16 : Clause := .duty "携带未在本市登记的犬只进入本市重点管理区的" "" "持有有效狂犬病免疫证明"
theorem rule_0785eb40962d_16 (f : Key → Fact) :
    evaluate check_0785eb40962d_16 f = .opposed ↔ Opposed check_0785eb40962d_16 f :=
  opposed_iff _ _
example : probes check_0785eb40962d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文节选
第十八条（节选）　其他单位、个人发现犬只患有或者疑似患有狂犬病的，应当及时向公安机关报警或者农业农村部门报告。
条件义务
-/
def check_0785eb40962d_18 : Clause := .duty "其他单位、个人发现犬只患有或者疑似患有狂犬病的" "" "及时向公安机关报警或者农业农村部门报告"
theorem rule_0785eb40962d_18 (f : Key → Fact) :
    evaluate check_0785eb40962d_18 f = .opposed ↔ Opposed check_0785eb40962d_18 f :=
  opposed_iff _ _
example : probes check_0785eb40962d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第二条（节选）　县级人民政府应当将辖区内实施城市化管理的区域向社会公布，并报市人民政府备案。
并列义务
-/
def check_48202f8019e7_2 : Clause := .both "县级人民政府" "将辖区内实施城市化管理的区域向社会公布" "报市人民政府备案"
theorem rule_48202f8019e7_2 (f : Key → Fact) :
    evaluate check_48202f8019e7_2 f = .opposed ↔ Opposed check_48202f8019e7_2 f :=
  opposed_iff _ _
example : probes check_48202f8019e7_2 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第三十七条（节选）　举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当向公安机关提出申请。
条件义务
-/
def check_48202f8019e7_37 : Clause := .duty "举办焰火晚会以及其他大型焰火燃放活动的" "主办单位" "向公安机关提出申请"
theorem rule_48202f8019e7_37 (f : Key → Fact) :
    evaluate check_48202f8019e7_37 f = .opposed ↔ Opposed check_48202f8019e7_37 f :=
  opposed_iff _ _
example : probes check_48202f8019e7_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第四十二条（节选）　市、县级人民政府及其城市管理相关部门应当制定相应的城市管理突发事件应急预案，并组织开展应急知识的宣传普及活动和必要的应急演练。
并列义务
-/
def check_48202f8019e7_42 : Clause := .both "市、县级人民政府及其城市管理相关部门" "制定相应的城市管理突发事件应急预案" "组织开展应急知识的宣传普及活动和必要的应急演练"
theorem rule_48202f8019e7_42 (f : Key → Fact) :
    evaluate check_48202f8019e7_42 f = .opposed ↔ Opposed check_48202f8019e7_42 f :=
  opposed_iff _ _
example : probes check_48202f8019e7_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第十三条（节选）　单独选址的，应当选择位置适中、方便老年人及居民进出、便于服务区域内老年人的地段。
条件义务
-/
def check_045075261cb0_13 : Clause := .duty "单独选址的" "" "选择位置适中、方便老年人及居民进出、便于服务区域内老年人的地段"
theorem rule_045075261cb0_13 (f : Key → Fact) :
    evaluate check_045075261cb0_13 f = .opposed ↔ Opposed check_045075261cb0_13 f :=
  opposed_iff _ _
example : probes check_045075261cb0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第二十二条（节选）　见义勇为人员及其亲属因其见义勇为遭受人身伤害或者财产损失请求法律援助的，法律援助机构应当及时提供援助。
条件义务
-/
def check_ee2f43aacf4d_22 : Clause := .duty "见义勇为人员及其亲属因其见义勇为遭受人身伤害或者财产损失请求法律援助的" "法律援助机构" "及时提供援助"
theorem rule_ee2f43aacf4d_22 (f : Key → Fact) :
    evaluate check_ee2f43aacf4d_22 f = .opposed ↔ Opposed check_ee2f43aacf4d_22 f :=
  opposed_iff _ _
example : probes check_ee2f43aacf4d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e700f33130b93
原文节选
第七条（节选）　公安机关作出准予许可决定的，应当向社会公告。
条件义务
-/
def check_28623019e2ca_7 : Clause := .duty "公安机关作出准予许可决定的" "" "向社会公告"
theorem rule_28623019e2ca_7 (f : Key → Fact) :
    evaluate check_28623019e2ca_7 f = .opposed ↔ Opposed check_28623019e2ca_7 f :=
  opposed_iff _ _
example : probes check_28623019e2ca_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e700f33130b93
原文节选
第十二条（节选）　各级人民政府及其部门、有关单位应当加强依法燃放烟花爆竹的宣传、教育，并在重大节日、重污染天气预警期间加大宣传力度。
并列义务
-/
def check_28623019e2ca_12 : Clause := .both "各级人民政府及其部门、有关单位" "加强依法燃放烟花爆竹的宣传、教育" "在重大节日、重污染天气预警期间加大宣传力度"
theorem rule_28623019e2ca_12 (f : Key → Fact) :
    evaluate check_28623019e2ca_12 f = .opposed ↔ Opposed check_28623019e2ca_12 f :=
  opposed_iff _ _
example : probes check_28623019e2ca_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文节选
第十二条（节选）　物业服务企业接受委托承担电梯使用单位职责的，应当接受业主、业主大会、业主委员会或者物业管理委员会的监督。
条件义务
-/
def check_4bb4480c8135_12 : Clause := .duty "物业服务企业接受委托承担电梯使用单位职责的" "" "接受业主、业主大会、业主委员会或者物业管理委员会的监督"
theorem rule_4bb4480c8135_12 (f : Key → Fact) :
    evaluate check_4bb4480c8135_12 f = .opposed ↔ Opposed check_4bb4480c8135_12 f :=
  opposed_iff _ _
example : probes check_4bb4480c8135_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第十一条（节选）　涉及地方政府资金配套的，县级以上人民政府应当及时足额配套到位。
条件义务
-/
def check_0ce4f9a2b610_11 : Clause := .duty "涉及地方政府资金配套的" "县级以上人民政府" "及时足额配套到位"
theorem rule_0ce4f9a2b610_11 (f : Key → Fact) :
    evaluate check_0ce4f9a2b610_11 f = .opposed ↔ Opposed check_0ce4f9a2b610_11 f :=
  opposed_iff _ _
example : probes check_0ce4f9a2b610_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第十四条（节选）　方案确需改变的，应当经原批准机关同意。
条件义务
-/
def check_0ce4f9a2b610_14 : Clause := .duty "方案确需改变的" "" "经原批准机关同意"
theorem rule_0ce4f9a2b610_14 (f : Key → Fact) :
    evaluate check_0ce4f9a2b610_14 f = .opposed ↔ Opposed check_0ce4f9a2b610_14 f :=
  opposed_iff _ _
example : probes check_0ce4f9a2b610_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第二十一条（节选）　占用农业灌溉水源的，应当通过水权转让等方式落实补偿措施。
条件义务
-/
def check_0ce4f9a2b610_21 : Clause := .duty "占用农业灌溉水源的" "" "通过水权转让等方式落实补偿措施"
theorem rule_0ce4f9a2b610_21 (f : Key → Fact) :
    evaluate check_0ce4f9a2b610_21 f = .opposed ↔ Opposed check_0ce4f9a2b610_21 f :=
  opposed_iff _ _
example : probes check_0ce4f9a2b610_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
