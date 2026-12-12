import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第九条（节选）　确需变更的，应当按照规划编制程序报原批准机关批准，并报上一级人民政府水行政主管部门备案。
条件下的两项义务
-/
def check_c03a27a1bde6_9 : Branch := ⟨.dd, "确需变更的", "", "按照规划编制程序报原批准机关批准", "报上一级人民政府水行政主管部门备案"⟩
theorem rule_c03a27a1bde6_9 (e) :
    evaluate check_c03a27a1bde6_9 e = .opposed ↔ Violated check_c03a27a1bde6_9 e :=
  conflict_iff _ _
example : tests check_c03a27a1bde6_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第十六条（节选）　新建、改建、扩建建设项目取用地下水的，应当制定节水措施方案，并按照相关标准和规范配套建设节约用水设施。
条件下的两项义务
-/
def check_c03a27a1bde6_16 : Branch := ⟨.dd, "新建、改建、扩建建设项目取用地下水的", "", "制定节水措施方案", "按照相关标准和规范配套建设节约用水设施"⟩
theorem rule_c03a27a1bde6_16 (e) :
    evaluate check_c03a27a1bde6_16 e = .opposed ↔ Violated check_c03a27a1bde6_16 e :=
  conflict_iff _ _
example : tests check_c03a27a1bde6_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第三十四条（节选）　供水单位应当保障城市供水不间断供应，不得擅自停水。
义务与禁止
-/
def check_08883c70dd4b_34 : Branch := ⟨.db, "", "供水单位", "保障城市供水不间断供应", "擅自停水"⟩
theorem rule_08883c70dd4b_34 (e) :
    evaluate check_08883c70dd4b_34 e = .opposed ↔ Violated check_08883c70dd4b_34 e :=
  conflict_iff _ _
example : tests check_08883c70dd4b_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第十九条（节选）　任何单位和个人不得破坏城市夜景照明设施，不得阻碍城市夜景照明设施施工。
两项禁止
-/
def check_9967c2792ecc_19 : Branch := ⟨.bb, "", "任何单位和个人", "破坏城市夜景照明设施", "阻碍城市夜景照明设施施工"⟩
theorem rule_9967c2792ecc_19 (e) :
    evaluate check_9967c2792ecc_19 e = .opposed ↔ Violated check_9967c2792ecc_19 e :=
  conflict_iff _ _
example : tests check_9967c2792ecc_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第二十三条（节选）　任何单位和个人不得擅自设置地桩、地锁、升降杆等障碍物阻挠、妨碍他人正常使用公共停车泊位，不得擅自设置、撤除公共停车泊位。
两项禁止
-/
def check_9967c2792ecc_23 : Branch := ⟨.bb, "", "任何单位和个人", "擅自设置地桩、地锁、升降杆等障碍物阻挠、妨碍他人正常使用公共停车泊位", "擅自设置、撤除公共停车泊位"⟩
theorem rule_9967c2792ecc_23 (e) :
    evaluate check_9967c2792ecc_23 e = .opposed ↔ Violated check_9967c2792ecc_23 e :=
  conflict_iff _ _
example : tests check_9967c2792ecc_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第二十五条（节选）　现有管线设施不符合城市容貌标准的，应当按照各级人民政府的规划进行改造。
分句条件义务
-/
def check_9967c2792ecc_25 : Branch := ⟨.d, "现有管线设施不符合城市容貌标准的", "", "按照各级人民政府的规划进行改造", ""⟩
theorem rule_9967c2792ecc_25 (e) :
    evaluate check_9967c2792ecc_25 e = .opposed ↔ Violated check_9967c2792ecc_25 e :=
  conflict_iff _ _
example : tests check_9967c2792ecc_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第三十四条（节选）　任何单位和个人不得擅自拆除、迁移、改建、停用果皮箱、垃圾箱、公共厕所、垃圾转运站等环境卫生设施，不得擅自改变环境卫生设施的用途。
两项禁止
-/
def check_9967c2792ecc_34 : Branch := ⟨.bb, "", "任何单位和个人", "擅自拆除、迁移、改建、停用果皮箱、垃圾箱、公共厕所、垃圾转运站等环境卫生设施", "擅自改变环境卫生设施的用途"⟩
theorem rule_9967c2792ecc_34 (e) :
    evaluate check_9967c2792ecc_34 e = .opposed ↔ Violated check_9967c2792ecc_34 e :=
  conflict_iff _ _
example : tests check_9967c2792ecc_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文节选
第十三条（节选）　寄件人交寄贵重物品的，应当事先声明；
分句条件义务
-/
def check_fcc82348d1ae_13 : Branch := ⟨.d, "寄件人交寄贵重物品的", "", "事先声明", ""⟩
theorem rule_fcc82348d1ae_13 (e) :
    evaluate check_fcc82348d1ae_13 e = .opposed ↔ Violated check_fcc82348d1ae_13 e :=
  conflict_iff _ _
example : tests check_fcc82348d1ae_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文节选
第二十条（节选）　被检查单位及其有关人员应当予以配合，不得拒绝、阻碍。
义务与禁止
-/
def check_fcc82348d1ae_20 : Branch := ⟨.db, "", "被检查单位及其有关人员", "予以配合", "拒绝、阻碍"⟩
theorem rule_fcc82348d1ae_20 (e) :
    evaluate check_fcc82348d1ae_20 e = .opposed ↔ Violated check_fcc82348d1ae_20 e :=
  conflict_iff _ _
example : tests check_fcc82348d1ae_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第二十七条（节选）　在委员资格被罢免前，业主委员会应当停止该委员履行职责，并向业主公示。
条件下的两项义务
-/
def check_56d1cfab6dd6_27 : Branch := ⟨.dd, "在委员资格被罢免前", "业主委员会", "停止该委员履行职责", "向业主公示"⟩
theorem rule_56d1cfab6dd6_27 (e) :
    evaluate check_56d1cfab6dd6_27 e = .opposed ↔ Violated check_56d1cfab6dd6_27 e :=
  conflict_iff _ _
example : tests check_56d1cfab6dd6_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第三十二条（节选）　住宅物业的建设单位选聘物业服务企业提供前期物业服务的，应当通过招投标的方式进行，并签订前期物业服务合同。
条件下的两项义务
-/
def check_56d1cfab6dd6_32 : Branch := ⟨.dd, "住宅物业的建设单位选聘物业服务企业提供前期物业服务的", "", "通过招投标的方式进行", "签订前期物业服务合同"⟩
theorem rule_56d1cfab6dd6_32 (e) :
    evaluate check_56d1cfab6dd6_32 e = .opposed ↔ Violated check_56d1cfab6dd6_32 e :=
  conflict_iff _ _
example : tests check_56d1cfab6dd6_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第五十一条（节选）　业主或者物业使用人在室内装饰装修工程开工前，应当告知物业服务人，并与物业服务人签订装饰装修管理协议。
条件下的两项义务
-/
def check_56d1cfab6dd6_51 : Branch := ⟨.dd, "业主或者物业使用人在室内装饰装修工程开工前", "", "告知物业服务人", "与物业服务人签订装饰装修管理协议"⟩
theorem rule_56d1cfab6dd6_51 (e) :
    evaluate check_56d1cfab6dd6_51 e = .opposed ↔ Violated check_56d1cfab6dd6_51 e :=
  conflict_iff _ _
example : tests check_56d1cfab6dd6_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第五十六条（节选）　收入资金由业主委员会自行管理的，应当以业主委员会名义开设账户，接受居（村）民委员会的监督。
分句条件义务
-/
def check_56d1cfab6dd6_56 : Branch := ⟨.d, "收入资金由业主委员会自行管理的", "", "以业主委员会名义开设账户，接受居（村）民委员会的监督", ""⟩
theorem rule_56d1cfab6dd6_56 (e) :
    evaluate check_56d1cfab6dd6_56 e = .opposed ↔ Violated check_56d1cfab6dd6_56 e :=
  conflict_iff _ _
example : tests check_56d1cfab6dd6_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文节选
第九条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_30e576357e9a_9 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_30e576357e9a_9 (e) :
    evaluate check_30e576357e9a_9 e = .opposed ↔ Violated check_30e576357e9a_9 e :=
  conflict_iff _ _
example : tests check_30e576357e9a_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第十四条（节选）　电梯制造单位委托其他单位进行电梯安装、改造、修理的，应当对其安装、改造、修理进行安全指导和监控，并按照安全技术规范的要求进行校验和调试。
条件下的两项义务
-/
def check_3c3275fb22f5_14 : Branch := ⟨.dd, "电梯制造单位委托其他单位进行电梯安装、改造、修理的", "", "对其安装、改造、修理进行安全指导和监控", "按照安全技术规范的要求进行校验和调试"⟩
theorem rule_3c3275fb22f5_14 (e) :
    evaluate check_3c3275fb22f5_14 e = .opposed ↔ Violated check_3c3275fb22f5_14 e :=
  conflict_iff _ _
example : tests check_3c3275fb22f5_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第五十条（节选）　被检查单位应当予以配合，不得拒绝或者阻碍监督检查人员依法履行职务。
义务与禁止
-/
def check_3c866d3e024b_50 : Branch := ⟨.db, "", "被检查单位", "予以配合", "拒绝或者阻碍监督检查人员依法履行职务"⟩
theorem rule_3c866d3e024b_50 (e) :
    evaluate check_3c866d3e024b_50 e = .opposed ↔ Violated check_3c866d3e024b_50 e :=
  conflict_iff _ _
example : tests check_3c866d3e024b_50 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
