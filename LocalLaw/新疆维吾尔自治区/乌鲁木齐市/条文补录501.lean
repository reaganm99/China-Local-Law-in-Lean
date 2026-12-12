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

/- 《乌鲁木齐市人大常委会讨论、决定重大事项》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f
原文节选
第十条（节选）　市人大常委会关于重大事项的决议、决定通过后，应当及时予以公布。
阶段义务
-/
def check_f41fe4b5c920_10 : Clause := .duty "市人大常委会关于重大事项的决议、决定通过后" "" "及时予以公布"
theorem rule_f41fe4b5c920_10 (f : Key → Fact) :
    evaluate check_f41fe4b5c920_10 f = .opposed ↔ Opposed check_f41fe4b5c920_10 f :=
  opposed_iff _ _
example : probes check_f41fe4b5c920_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第十四条（节选）　主办单位答复代表时，应当向代表说明相关协办单位的办理意见。
阶段义务
-/
def check_03b132b1d4ce_14 : Clause := .duty "主办单位答复代表时" "" "向代表说明相关协办单位的办理意见"
theorem rule_03b132b1d4ce_14 (f : Key → Fact) :
    evaluate check_03b132b1d4ce_14 f = .opposed ↔ Opposed check_03b132b1d4ce_14 f :=
  opposed_iff _ _
example : probes check_03b132b1d4ce_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第十六条（节选）　政府投资建设的管廊建设工程项目竣工验收合格后，应当移交给政府确定的管廊运营单位运营、维护和管理。
阶段义务
-/
def check_34e5a026d9a4_16 : Clause := .duty "政府投资建设的管廊建设工程项目竣工验收合格后" "" "移交给政府确定的管廊运营单位运营、维护和管理"
theorem rule_34e5a026d9a4_16 (f : Key → Fact) :
    evaluate check_34e5a026d9a4_16 f = .opposed ↔ Opposed check_34e5a026d9a4_16 f :=
  opposed_iff _ _
example : probes check_34e5a026d9a4_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第二十五条（节选）　依法作出变更后，应当将变更的决定通报建设用地批准机关。
阶段义务
-/
def check_4c38efe96492_25 : Clause := .duty "依法作出变更后" "" "将变更的决定通报建设用地批准机关"
theorem rule_4c38efe96492_25 (f : Key → Fact) :
    evaluate check_4c38efe96492_25 f = .opposed ↔ Opposed check_4c38efe96492_25 f :=
  opposed_iff _ _
example : probes check_4c38efe96492_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第四十二条（节选）　城市供水企业接到城市供水设施跑水、漏水事故报告后，应当立即进行抢修。
阶段义务
-/
def check_59caad0b5898_42 : Clause := .duty "城市供水企业接到城市供水设施跑水、漏水事故报告后" "" "立即进行抢修"
theorem rule_59caad0b5898_42 (f : Key → Fact) :
    evaluate check_59caad0b5898_42 f = .opposed ↔ Opposed check_59caad0b5898_42 f :=
  opposed_iff _ _
example : probes check_59caad0b5898_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第十三条（节选）　市城乡规划行政主管部门在办理建设项目用地规划条件手续时，应当就建设项目的供热方式征求市城市热力行政主管部门的意见。
阶段义务
-/
def check_b5316fb27c78_13 : Clause := .duty "市城乡规划行政主管部门在办理建设项目用地规划条件手续时" "" "就建设项目的供热方式征求市城市热力行政主管部门的意见"
theorem rule_b5316fb27c78_13 (f : Key → Fact) :
    evaluate check_b5316fb27c78_13 f = .opposed ↔ Opposed check_b5316fb27c78_13 f :=
  opposed_iff _ _
example : probes check_b5316fb27c78_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第十三条（节选）　设计方案确需改变时，应当经原审批机关审批。
阶段义务
-/
def check_ac4ce39fa7fc_13 : Clause := .duty "设计方案确需改变时" "" "经原审批机关审批"
theorem rule_ac4ce39fa7fc_13 (f : Key → Fact) :
    evaluate check_ac4ce39fa7fc_13 f = .opposed ↔ Opposed check_ac4ce39fa7fc_13 f :=
  opposed_iff _ _
example : probes check_ac4ce39fa7fc_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第四条（节选）　行政机关、司法机关及其工作人员在履行职责时，应当遵循依法、公开、公平、公正、便民、诚信、廉洁、高效的原则。
阶段义务
-/
def check_55bb1cc815a9_4 : Clause := .duty "行政机关、司法机关及其工作人员在履行职责时" "" "遵循依法、公开、公平、公正、便民、诚信、廉洁、高效的原则"
theorem rule_55bb1cc815a9_4 (f : Key → Fact) :
    evaluate check_55bb1cc815a9_4 f = .opposed ↔ Opposed check_55bb1cc815a9_4 f :=
  opposed_iff _ _
example : probes check_55bb1cc815a9_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第三十四条（节选）　行政检查结束后，行政管理部门应当将检查结果和处理意见书面告知被检查企业。
阶段义务
-/
def check_55bb1cc815a9_34 : Clause := .duty "行政检查结束后" "行政管理部门" "将检查结果和处理意见书面告知被检查企业"
theorem rule_55bb1cc815a9_34 (f : Key → Fact) :
    evaluate check_55bb1cc815a9_34 f = .opposed ↔ Opposed check_55bb1cc815a9_34 f :=
  opposed_iff _ _
example : probes check_55bb1cc815a9_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第十条（节选）　公众聚集场所在投入使用、营业前，建设单位或者使用单位应当依法申请消防安全检查。
阶段义务
-/
def check_1750f1c76530_10 : Clause := .duty "公众聚集场所在投入使用、营业前" "建设单位或者使用单位" "依法申请消防安全检查"
theorem rule_1750f1c76530_10 (f : Key → Fact) :
    evaluate check_1750f1c76530_10 f = .opposed ↔ Opposed check_1750f1c76530_10 f :=
  opposed_iff _ _
example : probes check_1750f1c76530_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第二十六条（节选）　前期物业服务企业承接物业时，应当对物业共用部位、共用设施设备进行查验。
阶段义务
-/
def check_5a700e25ed78_26 : Clause := .duty "前期物业服务企业承接物业时" "" "对物业共用部位、共用设施设备进行查验"
theorem rule_5a700e25ed78_26 (f : Key → Fact) :
    evaluate check_5a700e25ed78_26 f = .opposed ↔ Opposed check_5a700e25ed78_26 f :=
  opposed_iff _ _
example : probes check_5a700e25ed78_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第三十条（节选）　物业服务企业承接物业时，应当与业主委员会办理物业验收手续。
阶段义务
-/
def check_5a700e25ed78_30 : Clause := .duty "物业服务企业承接物业时" "" "与业主委员会办理物业验收手续"
theorem rule_5a700e25ed78_30 (f : Key → Fact) :
    evaluate check_5a700e25ed78_30 f = .opposed ↔ Opposed check_5a700e25ed78_30 f :=
  opposed_iff _ _
example : probes check_5a700e25ed78_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第三十一条（节选）　未经业主大会同意，物业服务企业不得改变物业管理用房的用途。
批准或同意等前提
-/
def check_5a700e25ed78_31 : Clause := .ban "未经业主大会同意" "物业服务企业" "改变物业管理用房的用途"
theorem rule_5a700e25ed78_31 (f : Key → Fact) :
    evaluate check_5a700e25ed78_31 f = .opposed ↔ Opposed check_5a700e25ed78_31 f :=
  opposed_iff _ _
example : probes check_5a700e25ed78_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第五十七条（节选）　旧住宅区综合改造后，相关业主应当主动参与日常管理并承担卫生清洁等费用。
阶段义务
-/
def check_5a700e25ed78_57 : Clause := .duty "旧住宅区综合改造后" "相关业主" "主动参与日常管理并承担卫生清洁等费用"
theorem rule_5a700e25ed78_57 (f : Key → Fact) :
    evaluate check_5a700e25ed78_57 f = .opposed ↔ Opposed check_5a700e25ed78_57 f :=
  opposed_iff _ _
example : probes check_5a700e25ed78_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第三十四条（节选）　疾病预防控制机构会同工业和信息化、公安、交通等部门开展流行病学调查时，有关单位和个人应当予以配合。
阶段义务
-/
def check_69ddfbab9c65_34 : Clause := .duty "疾病预防控制机构会同工业和信息化、公安、交通等部门开展流行病学调查时" "有关单位和个人" "予以配合"
theorem rule_69ddfbab9c65_34 (f : Key → Fact) :
    evaluate check_69ddfbab9c65_34 f = .opposed ↔ Opposed check_69ddfbab9c65_34 f :=
  opposed_iff _ _
example : probes check_69ddfbab9c65_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第二十一条（节选）　防雷装置检测单位对防雷装置检测后，应当出具检测报告。
阶段义务
-/
def check_4dbf274a3075_21 : Clause := .duty "防雷装置检测单位对防雷装置检测后" "" "出具检测报告"
theorem rule_4dbf274a3075_21 (f : Key → Fact) :
    evaluate check_4dbf274a3075_21 f = .opposed ↔ Opposed check_4dbf274a3075_21 f :=
  opposed_iff _ _
example : probes check_4dbf274a3075_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
