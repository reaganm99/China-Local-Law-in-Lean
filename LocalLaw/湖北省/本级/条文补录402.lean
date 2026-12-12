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

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第十九条（节选）　捐赠人匿名或者放弃接受捐赠票据的，慈善组织应当做好相关记录。
条件义务
-/
def check_43035e93b678_19 : Clause := .duty "捐赠人匿名或者放弃接受捐赠票据的" "慈善组织" "做好相关记录"
theorem rule_43035e93b678_19 (f : Key → Fact) :
    evaluate check_43035e93b678_19 f = .opposed ↔ Opposed check_43035e93b678_19 f :=
  opposed_iff _ _
example : probes check_43035e93b678_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第四十二条（节选）　信息有重大变更的，应当及时向社会公开。
条件义务
-/
def check_43035e93b678_42 : Clause := .duty "信息有重大变更的" "" "及时向社会公开"
theorem rule_43035e93b678_42 (f : Key → Fact) :
    evaluate check_43035e93b678_42 f = .opposed ↔ Opposed check_43035e93b678_42 f :=
  opposed_iff _ _
example : probes check_43035e93b678_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第四十条（节选）　没有条件的，应当按照有关规定发放清真伙食补助费。
条件义务
-/
def check_862d13e5b518_40 : Clause := .duty "没有条件的" "" "按照有关规定发放清真伙食补助费"
theorem rule_862d13e5b518_40 (f : Key → Fact) :
    evaluate check_862d13e5b518_40 f = .opposed ↔ Opposed check_862d13e5b518_40 f :=
  opposed_iff _ _
example : probes check_862d13e5b518_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第二十五条（节选）　进行实效发射试验的，应当依法向省无线电管理机构申请办理临时设置、使用无线电台（站）手续。
条件义务
-/
def check_f4f7a9a06d81_25 : Clause := .duty "进行实效发射试验的" "" "依法向省无线电管理机构申请办理临时设置、使用无线电台（站）手续"
theorem rule_f4f7a9a06d81_25 (f : Key → Fact) :
    evaluate check_f4f7a9a06d81_25 f = .opposed ↔ Opposed check_f4f7a9a06d81_25 f :=
  opposed_iff _ _
example : probes check_f4f7a9a06d81_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第三十三条（节选）　任何无线电发射设备和辐射无线电波的非无线电设备对其产生有害干扰的，应当立即消除有害干扰。
条件义务
-/
def check_f4f7a9a06d81_33 : Clause := .duty "任何无线电发射设备和辐射无线电波的非无线电设备对其产生有害干扰的" "" "立即消除有害干扰"
theorem rule_f4f7a9a06d81_33 (f : Key → Fact) :
    evaluate check_f4f7a9a06d81_33 f = .opposed ↔ Opposed check_f4f7a9a06d81_33 f :=
  opposed_iff _ _
example : probes check_f4f7a9a06d81_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第十一条（节选）　村民委员会应当及时公布村民选举委员会成员名单，并报乡镇村民委员会选举工作指导组备案。
并列义务
-/
def check_1fce0984abe0_11 : Clause := .both "村民委员会" "及时公布村民选举委员会成员名单" "报乡镇村民委员会选举工作指导组备案"
theorem rule_1fce0984abe0_11 (f : Key → Fact) :
    evaluate check_1fce0984abe0_11 f = .opposed ↔ Opposed check_1fce0984abe0_11 f :=
  opposed_iff _ _
example : probes check_1fce0984abe0_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第十三条（节选）　村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的，应当退出村民选举委员会。
条件义务
-/
def check_1fce0984abe0_13 : Clause := .duty "村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的" "" "退出村民选举委员会"
theorem rule_1fce0984abe0_13 (f : Key → Fact) :
    evaluate check_1fce0984abe0_13 f = .opposed ↔ Opposed check_1fce0984abe0_13 f :=
  opposed_iff _ _
example : probes check_1fce0984abe0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第二十九条（节选）　选举工作人员对选票是否有效存在争议的，应当提交村民选举委员会决定。
条件义务
-/
def check_1fce0984abe0_29 : Clause := .duty "选举工作人员对选票是否有效存在争议的" "" "提交村民选举委员会决定"
theorem rule_1fce0984abe0_29 (f : Key → Fact) :
    evaluate check_1fce0984abe0_29 f = .opposed ↔ Opposed check_1fce0984abe0_29 f :=
  opposed_iff _ _
example : probes check_1fce0984abe0_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第三十二条（节选）　村民委员会选举无效需要重新选举的，应当在宣布选举无效之日起三个月内进行。
条件义务
-/
def check_1fce0984abe0_32 : Clause := .duty "村民委员会选举无效需要重新选举的" "" "在宣布选举无效之日起三个月内进行"
theorem rule_1fce0984abe0_32 (f : Key → Fact) :
    evaluate check_1fce0984abe0_32 f = .opposed ↔ Opposed check_1fce0984abe0_32 f :=
  opposed_iff _ _
example : probes check_1fce0984abe0_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第十八条（节选）　检疫不合格的，受检单位或者个人应当按照规定进行除害处理。
条件义务
-/
def check_1b3e925060c1_18 : Clause := .duty "检疫不合格的" "受检单位或者个人" "按照规定进行除害处理"
theorem rule_1b3e925060c1_18 (f : Key → Fact) :
    evaluate check_1b3e925060c1_18 f = .opposed ↔ Opposed check_1b3e925060c1_18 f :=
  opposed_iff _ _
example : probes check_1b3e925060c1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第十九条（节选）　应施检疫的森林植物及其产品进入流通环节的，生产经营者应当依法向林业有害生物防治检疫机构申请流通检疫。
条件义务
-/
def check_1b3e925060c1_19 : Clause := .duty "应施检疫的森林植物及其产品进入流通环节的" "生产经营者" "依法向林业有害生物防治检疫机构申请流通检疫"
theorem rule_1b3e925060c1_19 (f : Key → Fact) :
    evaluate check_1b3e925060c1_19 f = .opposed ↔ Opposed check_1b3e925060c1_19 f :=
  opposed_iff _ _
example : probes check_1b3e925060c1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第十八条（节选）　确需征用、占用的，必须征得原批准设立该类林地的机关同意。
条件义务
-/
def check_c5379a1fe1a7_18 : Clause := .duty "确需征用、占用的" "" "征得原批准设立该类林地的机关同意"
theorem rule_c5379a1fe1a7_18 (f : Key → Fact) :
    evaluate check_c5379a1fe1a7_18 f = .opposed ↔ Opposed check_c5379a1fe1a7_18 f :=
  opposed_iff _ _
example : probes check_c5379a1fe1a7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第四十五条（节选）　县级以上档案主管部门发现档案馆和机关、团体、企业事业单位以及其他组织存在档案安全隐患的，应当责令限期整改。
条件义务
-/
def check_068a878dedaa_45 : Clause := .duty "县级以上档案主管部门发现档案馆和机关、团体、企业事业单位以及其他组织存在档案安全隐患的" "" "责令限期整改"
theorem rule_068a878dedaa_45 (f : Key → Fact) :
    evaluate check_068a878dedaa_45 f = .opposed ↔ Opposed check_068a878dedaa_45 f :=
  opposed_iff _ _
example : probes check_068a878dedaa_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第六条（节选）　省建设主管部门应当依法制定地方建筑节能标准，并根据本省经济和社会发展的需要适时修订。
并列义务
-/
def check_eb0208c26ead_6 : Clause := .both "省建设主管部门" "依法制定地方建筑节能标准" "根据本省经济和社会发展的需要适时修订"
theorem rule_eb0208c26ead_6 (f : Key → Fact) :
    evaluate check_eb0208c26ead_6 f = .opposed ↔ Opposed check_eb0208c26ead_6 f :=
  opposed_iff _ _
example : probes check_eb0208c26ead_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第十三条（节选）　在民用机场净空保护区边界接壤的区域升放无人驾驶自由气球、系留气球的，必须依法经气象主管机构批准。
条件义务
-/
def check_d4fdb04e05a8_13 : Clause := .duty "在民用机场净空保护区边界接壤的区域升放无人驾驶自由气球、系留气球的" "" "依法经气象主管机构批准"
theorem rule_d4fdb04e05a8_13 (f : Key → Fact) :
    evaluate check_d4fdb04e05a8_13 f = .opposed ↔ Opposed check_d4fdb04e05a8_13 f :=
  opposed_iff _ _
example : probes check_d4fdb04e05a8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第十三条（节选）　有关行业主管部门办理注册登记的，应当及时将登记信息汇集至同级水行政主管部门。
条件义务
-/
def check_8fea2cc63fca_13 : Clause := .duty "有关行业主管部门办理注册登记的" "" "及时将登记信息汇集至同级水行政主管部门"
theorem rule_8fea2cc63fca_13 (f : Key → Fact) :
    evaluate check_8fea2cc63fca_13 f = .opposed ↔ Opposed check_8fea2cc63fca_13 f :=
  opposed_iff _ _
example : probes check_8fea2cc63fca_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第三十三条（节选）　发生影响安全的突发事件或者出现安全隐患的，应当及时进行安全鉴定或者安全评价。
条件义务
-/
def check_8fea2cc63fca_33 : Clause := .duty "发生影响安全的突发事件或者出现安全隐患的" "" "及时进行安全鉴定或者安全评价"
theorem rule_8fea2cc63fca_33 (f : Key → Fact) :
    evaluate check_8fea2cc63fca_33 f = .opposed ↔ Opposed check_8fea2cc63fca_33 f :=
  opposed_iff _ _
example : probes check_8fea2cc63fca_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第十八条（节选）　排放水污染物的，不得超过国家或者地方规定的水污染物排放标准和重点水污染物排放总量控制指标。
条件禁止
-/
def check_11584eabb1f8_18 : Clause := .ban "排放水污染物的" "" "超过国家或者地方规定的水污染物排放标准和重点水污染物排放总量控制指标"
theorem rule_11584eabb1f8_18 (f : Key → Fact) :
    evaluate check_11584eabb1f8_18 f = .opposed ↔ Opposed check_11584eabb1f8_18 f :=
  opposed_iff _ _
example : probes check_11584eabb1f8_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第三十五条（节选）　因检修等原因需要停运或者部分停运污水处理设施的，应当征得生态环境主管部门同意。
条件义务
-/
def check_11584eabb1f8_35 : Clause := .duty "因检修等原因需要停运或者部分停运污水处理设施的" "" "征得生态环境主管部门同意"
theorem rule_11584eabb1f8_35 (f : Key → Fact) :
    evaluate check_11584eabb1f8_35 f = .opposed ↔ Opposed check_11584eabb1f8_35 f :=
  opposed_iff _ _
example : probes check_11584eabb1f8_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第三十六条（节选）　排污单位对污水进行预处理后向污水集中处理设施排放的，应当符合集中处理设施的接纳标准。
条件义务
-/
def check_11584eabb1f8_36 : Clause := .duty "排污单位对污水进行预处理后向污水集中处理设施排放的" "" "符合集中处理设施的接纳标准"
theorem rule_11584eabb1f8_36 (f : Key → Fact) :
    evaluate check_11584eabb1f8_36 f = .opposed ↔ Opposed check_11584eabb1f8_36 f :=
  opposed_iff _ _
example : probes check_11584eabb1f8_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第十九条（节选）　闸坝工程施工和改造确需中断通航的，建设单位应当征得交通运输主管部门同意。
条件义务
-/
def check_9e49b8e8a7f1_19 : Clause := .duty "闸坝工程施工和改造确需中断通航的" "建设单位" "征得交通运输主管部门同意"
theorem rule_9e49b8e8a7f1_19 (f : Key → Fact) :
    evaluate check_9e49b8e8a7f1_19 f = .opposed ↔ Opposed check_9e49b8e8a7f1_19 f :=
  opposed_iff _ _
example : probes check_9e49b8e8a7f1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第二十三条（节选）　运行方案不能适应船舶通行需要的，运行单位应当按照法定程序及时调整。
条件义务
-/
def check_9e49b8e8a7f1_23 : Clause := .duty "运行方案不能适应船舶通行需要的" "运行单位" "按照法定程序及时调整"
theorem rule_9e49b8e8a7f1_23 (f : Key → Fact) :
    evaluate check_9e49b8e8a7f1_23 f = .opposed ↔ Opposed check_9e49b8e8a7f1_23 f :=
  opposed_iff _ _
example : probes check_9e49b8e8a7f1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第三十条（节选）　确需变更的，应当按照批准程序办理变更手续。
条件义务
-/
def check_9e49b8e8a7f1_30 : Clause := .duty "确需变更的" "" "按照批准程序办理变更手续"
theorem rule_9e49b8e8a7f1_30 (f : Key → Fact) :
    evaluate check_9e49b8e8a7f1_30 f = .opposed ↔ Opposed check_9e49b8e8a7f1_30 f :=
  opposed_iff _ _
example : probes check_9e49b8e8a7f1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第四十四条（节选）　法律、法规未明确规定安全监督管理部门的，县级以上人民政府应当按照业务相近的原则确定安全监督管理部门。
条件义务
-/
def check_9e49b8e8a7f1_44 : Clause := .duty "法律、法规未明确规定安全监督管理部门的" "县级以上人民政府" "按照业务相近的原则确定安全监督管理部门"
theorem rule_9e49b8e8a7f1_44 (f : Key → Fact) :
    evaluate check_9e49b8e8a7f1_44 f = .opposed ↔ Opposed check_9e49b8e8a7f1_44 f :=
  opposed_iff _ _
example : probes check_9e49b8e8a7f1_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第十五条（节选）　省人民政府应当定期对水污染物排放标准执行情况进行评估，并根据水环境保护需要依法进行修订。
并列义务
-/
def check_c678db679fa1_15 : Clause := .both "省人民政府" "定期对水污染物排放标准执行情况进行评估" "根据水环境保护需要依法进行修订"
theorem rule_c678db679fa1_15 (f : Key → Fact) :
    evaluate check_c678db679fa1_15 f = .opposed ↔ Opposed check_c678db679fa1_15 f :=
  opposed_iff _ _
example : probes check_c678db679fa1_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第二十二条（节选）　属于危险废物的，应当委托有资质的单位处置。
条件义务
-/
def check_c678db679fa1_22 : Clause := .duty "属于危险废物的" "" "委托有资质的单位处置"
theorem rule_c678db679fa1_22 (f : Key → Fact) :
    evaluate check_c678db679fa1_22 f = .opposed ↔ Opposed check_c678db679fa1_22 f :=
  opposed_iff _ _
example : probes check_c678db679fa1_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第二十三条（节选）　依法整治疏浚河道、航道、涉水工程所产生的砂石需要综合利用的，应当由项目所在地县级以上人民政府报上一级人民政府河道采砂主管部门审批后依法处置。
条件义务
-/
def check_4eae8bf072a2_23 : Clause := .duty "依法整治疏浚河道、航道、涉水工程所产生的砂石需要综合利用的" "" "由项目所在地县级以上人民政府报上一级人民政府河道采砂主管部门审批后依法处置"
theorem rule_4eae8bf072a2_23 (f : Key → Fact) :
    evaluate check_4eae8bf072a2_23 f = .opposed ↔ Opposed check_4eae8bf072a2_23 f :=
  opposed_iff _ _
example : probes check_4eae8bf072a2_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第三十四条（节选）　出现影响河势稳定、防洪安全、通航安全或者生态环境的自然灾害或者其他重大事件需要暂停采砂的，采砂单位和个人应当按照县级以上人民政府河道采砂主管部门的规定暂停采砂活动。
条件义务
-/
def check_4eae8bf072a2_34 : Clause := .duty "出现影响河势稳定、防洪安全、通航安全或者生态环境的自然灾害或者其他重大事件需要暂停采砂的" "采砂单位和个人" "按照县级以上人民政府河道采砂主管部门的规定暂停采砂活动"
theorem rule_4eae8bf072a2_34 (f : Key → Fact) :
    evaluate check_4eae8bf072a2_34 f = .opposed ↔ Opposed check_4eae8bf072a2_34 f :=
  opposed_iff _ _
example : probes check_4eae8bf072a2_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第六条（节选）　乡镇人民政府、街道办事处以及社区、村（居）民委员会应当支持配合法律援助机构做好法律援助工作，并为辖区内需要法律援助的公民提供帮助。
并列义务
-/
def check_09bf010a5a0e_6 : Clause := .both "乡镇人民政府、街道办事处以及社区、村（居）民委员会" "支持配合法律援助机构做好法律援助工作" "为辖区内需要法律援助的公民提供帮助"
theorem rule_09bf010a5a0e_6 (f : Key → Fact) :
    evaluate check_09bf010a5a0e_6 f = .opposed ↔ Opposed check_09bf010a5a0e_6 f :=
  opposed_iff _ _
example : probes check_09bf010a5a0e_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第十五条（节选）　采用电话申请、邮寄申请、网上申请等方式的，法律援助机构应当作书面记载。
条件义务
-/
def check_09bf010a5a0e_15 : Clause := .duty "采用电话申请、邮寄申请、网上申请等方式的" "法律援助机构" "作书面记载"
theorem rule_09bf010a5a0e_15 (f : Key → Fact) :
    evaluate check_09bf010a5a0e_15 f = .opposed ↔ Opposed check_09bf010a5a0e_15 f :=
  opposed_iff _ _
example : probes check_09bf010a5a0e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第二十四条（节选）　受援人以法律援助机构的法律援助决定书为依据申请司法救助的，人民法院应当直接给予司法救助。
条件义务
-/
def check_09bf010a5a0e_24 : Clause := .duty "受援人以法律援助机构的法律援助决定书为依据申请司法救助的" "人民法院" "直接给予司法救助"
theorem rule_09bf010a5a0e_24 (f : Key → Fact) :
    evaluate check_09bf010a5a0e_24 f = .opposed ↔ Opposed check_09bf010a5a0e_24 f :=
  opposed_iff _ _
example : probes check_09bf010a5a0e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第三十一条（节选）　受援人在受援期间因经济状况改善不再符合法律援助条件的，应当告知法律援助机构。
条件义务
-/
def check_09bf010a5a0e_31 : Clause := .duty "受援人在受援期间因经济状况改善不再符合法律援助条件的" "" "告知法律援助机构"
theorem rule_09bf010a5a0e_31 (f : Key → Fact) :
    evaluate check_09bf010a5a0e_31 f = .opposed ↔ Opposed check_09bf010a5a0e_31 f :=
  opposed_iff _ _
example : probes check_09bf010a5a0e_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第三十二条（节选）　受援人申请仲裁、公证、司法鉴定的，有关仲裁机构、公证机构、司法鉴定机构应当依照有关规定减免相关费用。
条件义务
-/
def check_09bf010a5a0e_32 : Clause := .duty "受援人申请仲裁、公证、司法鉴定的" "有关仲裁机构、公证机构、司法鉴定机构" "依照有关规定减免相关费用"
theorem rule_09bf010a5a0e_32 (f : Key → Fact) :
    evaluate check_09bf010a5a0e_32 f = .opposed ↔ Opposed check_09bf010a5a0e_32 f :=
  opposed_iff _ _
example : probes check_09bf010a5a0e_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第三十三条（节选）　法律援助机构应当及时审查，并根据审查和案件情况支付办案补贴。
并列义务
-/
def check_09bf010a5a0e_33 : Clause := .both "法律援助机构" "及时审查" "根据审查和案件情况支付办案补贴"
theorem rule_09bf010a5a0e_33 (f : Key → Fact) :
    evaluate check_09bf010a5a0e_33 f = .opposed ↔ Opposed check_09bf010a5a0e_33 f :=
  opposed_iff _ _
example : probes check_09bf010a5a0e_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第四十八条（节选）　因遗失、损坏而补领、换领居住证的，应当缴纳工本费。
条件义务
-/
def check_176346ce7c47_48 : Clause := .duty "因遗失、损坏而补领、换领居住证的" "" "缴纳工本费"
theorem rule_176346ce7c47_48 (f : Key → Fact) :
    evaluate check_176346ce7c47_48 f = .opposed ↔ Opposed check_176346ce7c47_48 f :=
  opposed_iff _ _
example : probes check_176346ce7c47_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第十六条（节选）　业务范围、单位名称等需要变更的，应当及时向省测绘行政主管部门申请办理测绘资质证书变更手续。
条件义务
-/
def check_ee0d4604dfa3_16 : Clause := .duty "业务范围、单位名称等需要变更的" "" "及时向省测绘行政主管部门申请办理测绘资质证书变更手续"
theorem rule_ee0d4604dfa3_16 (f : Key → Fact) :
    evaluate check_ee0d4604dfa3_16 f = .opposed ↔ Opposed check_ee0d4604dfa3_16 f :=
  opposed_iff _ _
example : probes check_ee0d4604dfa3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第十七条（节选）　省外测绘单位进入本省承担测绘项目的，应当向省测绘行政主管部门备案。
条件义务
-/
def check_ee0d4604dfa3_17 : Clause := .duty "省外测绘单位进入本省承担测绘项目的" "" "向省测绘行政主管部门备案"
theorem rule_ee0d4604dfa3_17 (f : Key → Fact) :
    evaluate check_ee0d4604dfa3_17 f = .opposed ↔ Opposed check_ee0d4604dfa3_17 f :=
  opposed_iff _ _
example : probes check_ee0d4604dfa3_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第十六条（节选）　网络交易平台提供者发现平台内经营者利用其平台侵害消费者合法权益的，应当立即采取删除、屏蔽、断开链接等必要措施。
条件义务
-/
def check_95bd2cc527c3_16 : Clause := .duty "网络交易平台提供者发现平台内经营者利用其平台侵害消费者合法权益的" "" "立即采取删除、屏蔽、断开链接等必要措施"
theorem rule_95bd2cc527c3_16 (f : Key → Fact) :
    evaluate check_95bd2cc527c3_16 f = .opposed ↔ Opposed check_95bd2cc527c3_16 f :=
  opposed_iff _ _
example : probes check_95bd2cc527c3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第二十二条（节选）　美容、美发、保健服务业经营者应当使用符合国家标准的产品、材料和器具，并事先向消费者告知服务真实效果及注意事项。
并列义务
-/
def check_95bd2cc527c3_22 : Clause := .both "美容、美发、保健服务业经营者" "使用符合国家标准的产品、材料和器具" "事先向消费者告知服务真实效果及注意事项"
theorem rule_95bd2cc527c3_22 (f : Key → Fact) :
    evaluate check_95bd2cc527c3_22 f = .opposed ↔ Opposed check_95bd2cc527c3_22 f :=
  opposed_iff _ _
example : probes check_95bd2cc527c3_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第三十一条（节选）　通信服务业经营者提供通话、短信、上网等服务的，应当以显著方式明示收费标准、计费方式和使用期限。
条件义务
-/
def check_95bd2cc527c3_31 : Clause := .duty "通信服务业经营者提供通话、短信、上网等服务的" "" "以显著方式明示收费标准、计费方式和使用期限"
theorem rule_95bd2cc527c3_31 (f : Key → Fact) :
    evaluate check_95bd2cc527c3_31 f = .opposed ↔ Opposed check_95bd2cc527c3_31 f :=
  opposed_iff _ _
example : probes check_95bd2cc527c3_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第四十六条（节选）　不属于本部门管辖的，应当及时告知消费者向其他有关行政部门投诉。
条件义务
-/
def check_95bd2cc527c3_46 : Clause := .duty "不属于本部门管辖的" "" "及时告知消费者向其他有关行政部门投诉"
theorem rule_95bd2cc527c3_46 (f : Key → Fact) :
    evaluate check_95bd2cc527c3_46 f = .opposed ↔ Opposed check_95bd2cc527c3_46 f :=
  opposed_iff _ _
example : probes check_95bd2cc527c3_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第四十七条（节选）　发生火灾事故造成人员伤亡或者重大财产损失的，火灾发生地县级人民政府应当组织或者责成有关单位和个人为受灾人员提供必要的生活和医疗救助。
条件义务
-/
def check_0292a1a33743_47 : Clause := .duty "发生火灾事故造成人员伤亡或者重大财产损失的" "火灾发生地县级人民政府" "组织或者责成有关单位和个人为受灾人员提供必要的生活和医疗救助"
theorem rule_0292a1a33743_47 (f : Key → Fact) :
    evaluate check_0292a1a33743_47 f = .opposed ↔ Opposed check_0292a1a33743_47 f :=
  opposed_iff _ _
example : probes check_0292a1a33743_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第二十一条（节选）　属于危险废物的，应当委托有资质的单位处置。
条件义务
-/
def check_c29499afb362_21 : Clause := .duty "属于危险废物的" "" "委托有资质的单位处置"
theorem rule_c29499afb362_21 (f : Key → Fact) :
    evaluate check_c29499afb362_21 f = .opposed ↔ Opposed check_c29499afb362_21 f :=
  opposed_iff _ _
example : probes check_c29499afb362_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第四十一条（节选）　因供水、防洪、灌溉等确需建设的，应当依法进行生态环境影响评价。
条件义务
-/
def check_c29499afb362_41 : Clause := .duty "因供水、防洪、灌溉等确需建设的" "" "依法进行生态环境影响评价"
theorem rule_c29499afb362_41 (f : Key → Fact) :
    evaluate check_c29499afb362_41 f = .opposed ↔ Opposed check_c29499afb362_41 f :=
  opposed_iff _ _
example : probes check_c29499afb362_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第二十一条（节选）　在湖泊保护区内建设防洪、改善水环境、生态保护、航运和道路等公共设施的，应当进行生态环境影响评价。
条件义务
-/
def check_a6386d3bf255_21 : Clause := .duty "在湖泊保护区内建设防洪、改善水环境、生态保护、航运和道路等公共设施的" "" "进行生态环境影响评价"
theorem rule_a6386d3bf255_21 (f : Key → Fact) :
    evaluate check_a6386d3bf255_21 f = .opposed ↔ Opposed check_a6386d3bf255_21 f :=
  opposed_iff _ _
example : probes check_a6386d3bf255_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第十七条（节选）　燃气经营企业从事瓶装燃气、车用燃气充装活动的，应当依法向负责特种设备安全监督管理的部门申请取得气瓶充装许可。
条件义务
-/
def check_1b1bd60fbc4c_17 : Clause := .duty "燃气经营企业从事瓶装燃气、车用燃气充装活动的" "" "依法向负责特种设备安全监督管理的部门申请取得气瓶充装许可"
theorem rule_1b1bd60fbc4c_17 (f : Key → Fact) :
    evaluate check_1b1bd60fbc4c_17 f = .opposed ↔ Opposed check_1b1bd60fbc4c_17 f :=
  opposed_iff _ _
example : probes check_1b1bd60fbc4c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第十八条（节选）　燃气经营许可证到期需要延续的，燃气经营企业应当按照规定在许可证有效期届满前向发证机关提出申请。
条件义务
-/
def check_1b1bd60fbc4c_18 : Clause := .duty "燃气经营许可证到期需要延续的" "燃气经营企业" "按照规定在许可证有效期届满前向发证机关提出申请"
theorem rule_1b1bd60fbc4c_18 (f : Key → Fact) :
    evaluate check_1b1bd60fbc4c_18 f = .opposed ↔ Opposed check_1b1bd60fbc4c_18 f :=
  opposed_iff _ _
example : probes check_1b1bd60fbc4c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第二十二条（节选）　管道燃气经营企业应当为燃气用户提供符合国家标准并经依法检定的燃气计量装置，并按照规定进行维护、更新。
并列义务
-/
def check_1b1bd60fbc4c_22 : Clause := .both "管道燃气经营企业" "为燃气用户提供符合国家标准并经依法检定的燃气计量装置" "按照规定进行维护、更新"
theorem rule_1b1bd60fbc4c_22 (f : Key → Fact) :
    evaluate check_1b1bd60fbc4c_22 f = .opposed ↔ Opposed check_1b1bd60fbc4c_22 f :=
  opposed_iff _ _
example : probes check_1b1bd60fbc4c_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第三十条（节选）　县级以上人民政府市场监督管理部门应当加强对生产和销售环节的燃气燃烧器具、专用连接管、调压器等产品质量的监督检查，并向社会公布监督检查结果。
并列义务
-/
def check_1b1bd60fbc4c_30 : Clause := .both "县级以上人民政府市场监督管理部门" "加强对生产和销售环节的燃气燃烧器具、专用连接管、调压器等产品质量的监督检查" "向社会公布监督检查结果"
theorem rule_1b1bd60fbc4c_30 (f : Key → Fact) :
    evaluate check_1b1bd60fbc4c_30 f = .opposed ↔ Opposed check_1b1bd60fbc4c_30 f :=
  opposed_iff _ _
example : probes check_1b1bd60fbc4c_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第三十三条（节选）　非居民燃气用户以及在高层建筑、文物建筑、文物保护单位和公共场所使用燃气的，应当按照国家标准和规范设置、使用燃气泄漏报警和切断装置。
条件义务
-/
def check_1b1bd60fbc4c_33 : Clause := .duty "非居民燃气用户以及在高层建筑、文物建筑、文物保护单位和公共场所使用燃气的" "" "按照国家标准和规范设置、使用燃气泄漏报警和切断装置"
theorem rule_1b1bd60fbc4c_33 (f : Key → Fact) :
    evaluate check_1b1bd60fbc4c_33 f = .opposed ↔ Opposed check_1b1bd60fbc4c_33 f :=
  opposed_iff _ _
example : probes check_1b1bd60fbc4c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第四十三条（节选）　任何单位和个人发现燃气安全事故隐患、燃气安全事故以及盗用燃气、毁损燃气设施等行为的，应当立即告知燃气经营企业或者向燃气管理、公安、应急管理、消防救援机构等有关部门和单位报告。
条件义务
-/
def check_1b1bd60fbc4c_43 : Clause := .duty "任何单位和个人发现燃气安全事故隐患、燃气安全事故以及盗用燃气、毁损燃气设施等行为的" "" "立即告知燃气经营企业或者向燃气管理、公安、应急管理、消防救援机构等有关部门和单位报告"
theorem rule_1b1bd60fbc4c_43 (f : Key → Fact) :
    evaluate check_1b1bd60fbc4c_43 f = .opposed ↔ Opposed check_1b1bd60fbc4c_43 f :=
  opposed_iff _ _
example : probes check_1b1bd60fbc4c_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第十一条（节选）　调整物业区域的，应当经专有部分占建筑物总面积过半数的业主且占总人数过半数的业主同意。
条件义务
-/
def check_298c3d502484_11 : Clause := .duty "调整物业区域的" "" "经专有部分占建筑物总面积过半数的业主且占总人数过半数的业主同意"
theorem rule_298c3d502484_11 (f : Key → Fact) :
    evaluate check_298c3d502484_11 f = .opposed ↔ Opposed check_298c3d502484_11 f :=
  opposed_iff _ _
example : probes check_298c3d502484_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第十六条（节选）　决定移交的，房产行政主管部门应当组织有关专业经营单位按照国家技术标准和技术规范进行验收。
条件义务
-/
def check_298c3d502484_16 : Clause := .duty "决定移交的" "房产行政主管部门" "组织有关专业经营单位按照国家技术标准和技术规范进行验收"
theorem rule_298c3d502484_16 (f : Key → Fact) :
    evaluate check_298c3d502484_16 f = .opposed ↔ Opposed check_298c3d502484_16 f :=
  opposed_iff _ _
example : probes check_298c3d502484_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第三十二条（节选）　逾期未完成的，街道办事处、乡镇人民政府应当组织召开业主大会会议完成换届选举。
条件义务
-/
def check_298c3d502484_32 : Clause := .duty "逾期未完成的" "街道办事处、乡镇人民政府" "组织召开业主大会会议完成换届选举"
theorem rule_298c3d502484_32 (f : Key → Fact) :
    evaluate check_298c3d502484_32 f = .opposed ↔ Opposed check_298c3d502484_32 f :=
  opposed_iff _ _
example : probes check_298c3d502484_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第三十八条（节选）　业主对公示内容有异议的，物业服务企业应当答复。
条件义务
-/
def check_298c3d502484_38 : Clause := .duty "业主对公示内容有异议的" "物业服务企业" "答复"
theorem rule_298c3d502484_38 (f : Key → Fact) :
    evaluate check_298c3d502484_38 f = .opposed ↔ Opposed check_298c3d502484_38 f :=
  opposed_iff _ _
example : probes check_298c3d502484_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第五十六条（节选）　业主、物业使用人修缮、装饰装修房屋的，应当事先告知物业服务企业。
条件义务
-/
def check_298c3d502484_56 : Clause := .duty "业主、物业使用人修缮、装饰装修房屋的" "" "事先告知物业服务企业"
theorem rule_298c3d502484_56 (f : Key → Fact) :
    evaluate check_298c3d502484_56 f = .opposed ↔ Opposed check_298c3d502484_56 f :=
  opposed_iff _ _
example : probes check_298c3d502484_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第十九条（节选）　220千伏及以下架空电力线路跨越房屋的，应当确保跨越安全距离。
条件义务
-/
def check_1bdfdbe77caf_19 : Clause := .duty "220千伏及以下架空电力线路跨越房屋的" "" "确保跨越安全距离"
theorem rule_1bdfdbe77caf_19 (f : Key → Fact) :
    evaluate check_1bdfdbe77caf_19 f = .opposed ↔ Opposed check_1bdfdbe77caf_19 f :=
  opposed_iff _ _
example : probes check_1bdfdbe77caf_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第二十条（节选）　由于电力设施建设造成相关设施损坏的，电力设施建设单位应当依法赔偿。
条件义务
-/
def check_1bdfdbe77caf_20 : Clause := .duty "由于电力设施建设造成相关设施损坏的" "电力设施建设单位" "依法赔偿"
theorem rule_1bdfdbe77caf_20 (f : Key → Fact) :
    evaluate check_1bdfdbe77caf_20 f = .opposed ↔ Opposed check_1bdfdbe77caf_20 f :=
  opposed_iff _ _
example : probes check_1bdfdbe77caf_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第三十五条（节选）　铁路、公路、水利、电信、航运、城市道路、桥梁、涵道、管线等设施后于电力设施建设（包括改建、扩建）的，不得危及电力设施安全。
条件禁止
-/
def check_1bdfdbe77caf_35 : Clause := .ban "铁路、公路、水利、电信、航运、城市道路、桥梁、涵道、管线等设施后于电力设施建设（包括改建、扩建）的" "" "危及电力设施安全"
theorem rule_1bdfdbe77caf_35 (f : Key → Fact) :
    evaluate check_1bdfdbe77caf_35 f = .opposed ↔ Opposed check_1bdfdbe77caf_35 f :=
  opposed_iff _ _
example : probes check_1bdfdbe77caf_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第三十条（节选）　电梯无修理、改造价值的，应当及时予以报废、更新。
条件义务
-/
def check_12ea15f0c5c4_30 : Clause := .duty "电梯无修理、改造价值的" "" "及时予以报废、更新"
theorem rule_12ea15f0c5c4_30 (f : Key → Fact) :
    evaluate check_12ea15f0c5c4_30 f = .opposed ↔ Opposed check_12ea15f0c5c4_30 f :=
  opposed_iff _ _
example : probes check_12ea15f0c5c4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第十九条（节选）　国家规定要求加施畜禽标识而没有加施的，动物卫生监督机构不得出具动物检疫合格证明。
条件禁止
-/
def check_84aaa05e14de_19 : Clause := .ban "国家规定要求加施畜禽标识而没有加施的" "动物卫生监督机构" "出具动物检疫合格证明"
theorem rule_84aaa05e14de_19 (f : Key → Fact) :
    evaluate check_84aaa05e14de_19 f = .opposed ↔ Opposed check_84aaa05e14de_19 f :=
  opposed_iff _ _
example : probes check_84aaa05e14de_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第二十五条（节选）　畜禽养殖场养殖废弃物未经处理或者经过处理但不符合国家和地方规定标准的，不得向环境排放。
条件禁止
-/
def check_84aaa05e14de_25 : Clause := .ban "畜禽养殖场养殖废弃物未经处理或者经过处理但不符合国家和地方规定标准的" "" "向环境排放"
theorem rule_84aaa05e14de_25 (f : Key → Fact) :
    evaluate check_84aaa05e14de_25 f = .opposed ↔ Opposed check_84aaa05e14de_25 f :=
  opposed_iff _ _
example : probes check_84aaa05e14de_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第十二条（节选）　其他相关生产经营者应当依法对磷石膏进行综合利用、履行污染防治要求，并将相关情况告知产生磷石膏的企业。
并列义务
-/
def check_218f6b4eadcd_12 : Clause := .both "其他相关生产经营者" "依法对磷石膏进行综合利用、履行污染防治要求" "将相关情况告知产生磷石膏的企业"
theorem rule_218f6b4eadcd_12 (f : Key → Fact) :
    evaluate check_218f6b4eadcd_12 f = .opposed ↔ Opposed check_218f6b4eadcd_12 f :=
  opposed_iff _ _
example : probes check_218f6b4eadcd_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第二十一条（节选）　省、相关设区的市和县（市、区）人民政府有关部门防治磷石膏污染、推动磷石膏综合利用不力的，本级人民政府或者上级人民政府有关部门应当对其主要负责人进行约谈。
条件义务
-/
def check_218f6b4eadcd_21 : Clause := .duty "省、相关设区的市和县（市、区）人民政府有关部门防治磷石膏污染、推动磷石膏综合利用不力的" "本级人民政府或者上级人民政府有关部门" "对其主要负责人进行约谈"
theorem rule_218f6b4eadcd_21 (f : Key → Fact) :
    evaluate check_218f6b4eadcd_21 f = .opposed ↔ Opposed check_218f6b4eadcd_21 f :=
  opposed_iff _ _
example : probes check_218f6b4eadcd_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第三十一条（节选）　国家机关决定对失信信用主体采取惩戒措施的，应当告知实施理由、依据和救济途径以及解除惩戒措施的条件。
条件义务
-/
def check_6b9207781be9_31 : Clause := .duty "国家机关决定对失信信用主体采取惩戒措施的" "" "告知实施理由、依据和救济途径以及解除惩戒措施的条件"
theorem rule_6b9207781be9_31 (f : Key → Fact) :
    evaluate check_6b9207781be9_31 f = .opposed ↔ Opposed check_6b9207781be9_31 f :=
  opposed_iff _ _
example : probes check_6b9207781be9_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第七条（节选）　因工程建设、自然灾害、环境变化等情况使种质资源受到威胁的，县级以上人民政府农业农村、林业主管部门应当及时组织抢救性收集、保护。
条件义务
-/
def check_359a14a5b043_7 : Clause := .duty "因工程建设、自然灾害、环境变化等情况使种质资源受到威胁的" "县级以上人民政府农业农村、林业主管部门" "及时组织抢救性收集、保护"
theorem rule_359a14a5b043_7 (f : Key → Fact) :
    evaluate check_359a14a5b043_7 f = .opposed ↔ Opposed check_359a14a5b043_7 f :=
  opposed_iff _ _
example : probes check_359a14a5b043_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第二十五条（节选）　引种本省没有自然分布的林木品种的，应当按照国家引种标准通过试验。
条件义务
-/
def check_359a14a5b043_25 : Clause := .duty "引种本省没有自然分布的林木品种的" "" "按照国家引种标准通过试验"
theorem rule_359a14a5b043_25 (f : Key → Fact) :
    evaluate check_359a14a5b043_25 f = .opposed ↔ Opposed check_359a14a5b043_25 f :=
  opposed_iff _ _
example : probes check_359a14a5b043_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第三十七条（节选）　农民专业合作社以营利为目的从事种子经营活动的，应当办理种子生产经营许可证或者备案。
条件义务
-/
def check_359a14a5b043_37 : Clause := .duty "农民专业合作社以营利为目的从事种子经营活动的" "" "办理种子生产经营许可证或者备案"
theorem rule_359a14a5b043_37 (f : Key → Fact) :
    evaluate check_359a14a5b043_37 f = .opposed ↔ Opposed check_359a14a5b043_37 f :=
  opposed_iff _ _
example : probes check_359a14a5b043_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第二十条（节选）　建设工程不符合施工图设计文件和绿色建筑标准的，不得出具竣工验收合格报告。
条件禁止
-/
def check_eae75f59858a_20 : Clause := .ban "建设工程不符合施工图设计文件和绿色建筑标准的" "" "出具竣工验收合格报告"
theorem rule_eae75f59858a_20 (f : Key → Fact) :
    evaluate check_eae75f59858a_20 f = .opposed ↔ Opposed check_eae75f59858a_20 f :=
  opposed_iff _ _
example : probes check_eae75f59858a_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第二十五条（节选）　委托物业服务企业或者专业服务机构进行维护和保养的，应当在服务合同中载明符合绿色建筑运行要求的服务内容。
条件义务
-/
def check_eae75f59858a_25 : Clause := .duty "委托物业服务企业或者专业服务机构进行维护和保养的" "" "在服务合同中载明符合绿色建筑运行要求的服务内容"
theorem rule_eae75f59858a_25 (f : Key → Fact) :
    evaluate check_eae75f59858a_25 f = .opposed ↔ Opposed check_eae75f59858a_25 f :=
  opposed_iff _ _
example : probes check_eae75f59858a_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第三十条（节选）　非农建设项目经批准占用耕地的，占用耕地的单位应当开垦与所占耕地质量和数量相当的耕地。
条件义务
-/
def check_bfd734c6c040_30 : Clause := .duty "非农建设项目经批准占用耕地的" "占用耕地的单位" "开垦与所占耕地质量和数量相当的耕地"
theorem rule_bfd734c6c040_30 (f : Key → Fact) :
    evaluate check_bfd734c6c040_30 f = .opposed ↔ Opposed check_bfd734c6c040_30 f :=
  opposed_iff _ _
example : probes check_bfd734c6c040_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第十八条（节选）　不动产登记机构应当依法办理英雄烈士纪念设施不动产登记，并按照规定减免相关费用。
并列义务
-/
def check_ebb28f10c8a3_18 : Clause := .both "不动产登记机构" "依法办理英雄烈士纪念设施不动产登记" "按照规定减免相关费用"
theorem rule_ebb28f10c8a3_18 (f : Key → Fact) :
    evaluate check_ebb28f10c8a3_18 f = .opposed ↔ Opposed check_ebb28f10c8a3_18 f :=
  opposed_iff _ _
example : probes check_ebb28f10c8a3_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第三十二条（节选）　文化和旅游、新闻出版、广播电视、电影、网信等部门应当鼓励和支持以英雄烈士事迹为题材、弘扬英雄烈士精神的优秀文学艺术作品、广播电视和网络视听节目以及出版物的创作生产和宣传推广，并在申报创作重点扶持项目、专项资金和评优评奖等方面给予支持。
并列义务
-/
def check_ebb28f10c8a3_32 : Clause := .both "文化和旅游、新闻出版、广播电视、电影、网信等部门" "鼓励和支持以英雄烈士事迹为题材、弘扬英雄烈士精神的优秀文学艺术作品、广播电视和网络视听节目以及出版物的创作生产和宣传推广" "在申报创作重点扶持项目、专项资金和评优评奖等方面给予支持"
theorem rule_ebb28f10c8a3_32 (f : Key → Fact) :
    evaluate check_ebb28f10c8a3_32 f = .opposed ↔ Opposed check_ebb28f10c8a3_32 f :=
  opposed_iff _ _
example : probes check_ebb28f10c8a3_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第三十七条（节选）　省人民政府及其有关部门应当依法制定、及时更新英雄烈士遗属优待目录清单，并保障实施。
并列义务
-/
def check_ebb28f10c8a3_37 : Clause := .both "省人民政府及其有关部门" "依法制定、及时更新英雄烈士遗属优待目录清单" "保障实施"
theorem rule_ebb28f10c8a3_37 (f : Key → Fact) :
    evaluate check_ebb28f10c8a3_37 f = .opposed ↔ Opposed check_ebb28f10c8a3_37 f :=
  opposed_iff _ _
example : probes check_ebb28f10c8a3_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第十一条（节选）　中药饮片不符合国家药品标准或者不按照省药品监督管理部门制定的炮制规范炮制的，不得出厂、销售。
条件禁止
-/
def check_85d358200c7f_11 : Clause := .ban "中药饮片不符合国家药品标准或者不按照省药品监督管理部门制定的炮制规范炮制的" "" "出厂、销售"
theorem rule_85d358200c7f_11 (f : Key → Fact) :
    evaluate check_85d358200c7f_11 f = .opposed ↔ Opposed check_85d358200c7f_11 f :=
  opposed_iff _ _
example : probes check_85d358200c7f_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第二十一条（节选）　通过网络销售药品的，应当遵守国家相关规定。
条件义务
-/
def check_85d358200c7f_21 : Clause := .duty "通过网络销售药品的" "" "遵守国家相关规定"
theorem rule_85d358200c7f_21 (f : Key → Fact) :
    evaluate check_85d358200c7f_21 f = .opposed ↔ Opposed check_85d358200c7f_21 f :=
  opposed_iff _ _
example : probes check_85d358200c7f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第四十二条（节选）　省药品监督管理部门应当定期公告药品质量抽验的结果，并建立药品质量评估制度。
并列义务
-/
def check_85d358200c7f_42 : Clause := .both "省药品监督管理部门" "定期公告药品质量抽验的结果" "建立药品质量评估制度"
theorem rule_85d358200c7f_42 (f : Key → Fact) :
    evaluate check_85d358200c7f_42 f = .opposed ↔ Opposed check_85d358200c7f_42 f :=
  opposed_iff _ _
example : probes check_85d358200c7f_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第十一条（节选）　国土资源主管部门应当优先在血防地区实施土地整理等项目，并落实血防设施。
并列义务
-/
def check_3a961b5359b9_11 : Clause := .both "国土资源主管部门" "优先在血防地区实施土地整理等项目" "落实血防设施"
theorem rule_3a961b5359b9_11 (f : Key → Fact) :
    evaluate check_3a961b5359b9_11 f = .opposed ↔ Opposed check_3a961b5359b9_11 f :=
  opposed_iff _ _
example : probes check_3a961b5359b9_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第十七条（节选）　捐赠人意愿不明确或者没有约定用途的，应当统筹安排使用。
条件义务
-/
def check_c95021a4b8fc_17 : Clause := .duty "捐赠人意愿不明确或者没有约定用途的" "" "统筹安排使用"
theorem rule_c95021a4b8fc_17 (f : Key → Fact) :
    evaluate check_c95021a4b8fc_17 f = .opposed ↔ Opposed check_c95021a4b8fc_17 f :=
  opposed_iff _ _
example : probes check_c95021a4b8fc_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第十六条（节选）　公民、法人和其他组织要求行政执法机关对公示内容予以说明、解释的，行政执法机关应当说明、解释。
条件义务
-/
def check_5c25e84629db_16 : Clause := .duty "公民、法人和其他组织要求行政执法机关对公示内容予以说明、解释的" "行政执法机关" "说明、解释"
theorem rule_5c25e84629db_16 (f : Key → Fact) :
    evaluate check_5c25e84629db_16 f = .opposed ↔ Opposed check_5c25e84629db_16 f :=
  opposed_iff _ _
example : probes check_5c25e84629db_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第十七条（节选）　行政相对人对执法行为提出异议或者申辩的，行政执法机关及其行政执法人员不得对行政相对人进行刁难或者加重处理。
条件禁止
-/
def check_5c25e84629db_17 : Clause := .ban "行政相对人对执法行为提出异议或者申辩的" "行政执法机关及其行政执法人员" "对行政相对人进行刁难或者加重处理"
theorem rule_5c25e84629db_17 (f : Key → Fact) :
    evaluate check_5c25e84629db_17 f = .opposed ↔ Opposed check_5c25e84629db_17 f :=
  opposed_iff _ _
example : probes check_5c25e84629db_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第三条（节选）　从事计量活动使用计量单位的，应当使用国家法定计量单位。
条件义务
-/
def check_419863ec2cee_3 : Clause := .duty "从事计量活动使用计量单位的" "" "使用国家法定计量单位"
theorem rule_419863ec2cee_3 (f : Key → Fact) :
    evaluate check_419863ec2cee_3 f = .opposed ↔ Opposed check_419863ec2cee_3 f :=
  opposed_iff _ _
example : probes check_419863ec2cee_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第六条（节选）　制造计量器具新产品的，应当按规定向国务院或者省市场监督管理部门申请定型鉴定、型式批准或者样机试验。
条件义务
-/
def check_419863ec2cee_6 : Clause := .duty "制造计量器具新产品的" "" "按规定向国务院或者省市场监督管理部门申请定型鉴定、型式批准或者样机试验"
theorem rule_419863ec2cee_6 (f : Key → Fact) :
    evaluate check_419863ec2cee_6 f = .opposed ↔ Opposed check_419863ec2cee_6 f :=
  opposed_iff _ _
example : probes check_419863ec2cee_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第十三条（节选）　新增检测项目的，应当申请单项认证。
条件义务
-/
def check_419863ec2cee_13 : Clause := .duty "新增检测项目的" "" "申请单项认证"
theorem rule_419863ec2cee_13 (f : Key → Fact) :
    evaluate check_419863ec2cee_13 f = .opposed ↔ Opposed check_419863ec2cee_13 f :=
  opposed_iff _ _
example : probes check_419863ec2cee_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第十条（节选）　对暂时不能利用的，应当采取有效的保护措施。
条件义务
-/
def check_1e422418cc69_10 : Clause := .duty "对暂时不能利用的" "" "采取有效的保护措施"
theorem rule_1e422418cc69_10 (f : Key → Fact) :
    evaluate check_1e422418cc69_10 f = .opposed ↔ Opposed check_1e422418cc69_10 f :=
  opposed_iff _ _
example : probes check_1e422418cc69_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第十条（节选）　从事客运、货运经营的，应当依法取得道路运输经营许可证和营业执照。
条件义务
-/
def check_6c94a8a8a5c2_10 : Clause := .duty "从事客运、货运经营的" "" "依法取得道路运输经营许可证和营业执照"
theorem rule_6c94a8a8a5c2_10 (f : Key → Fact) :
    evaluate check_6c94a8a8a5c2_10 f = .opposed ↔ Opposed check_6c94a8a8a5c2_10 f :=
  opposed_iff _ _
example : probes check_6c94a8a8a5c2_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第十八条（节选）　从事客运经营和危险货物运输的，应当依法分别为旅客或者危险货物投保承运人责任险。
条件义务
-/
def check_6c94a8a8a5c2_18 : Clause := .duty "从事客运经营和危险货物运输的" "" "依法分别为旅客或者危险货物投保承运人责任险"
theorem rule_6c94a8a8a5c2_18 (f : Key → Fact) :
    evaluate check_6c94a8a8a5c2_18 f = .opposed ↔ Opposed check_6c94a8a8a5c2_18 f :=
  opposed_iff _ _
example : probes check_6c94a8a8a5c2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第七条（节选）　城市建成区已有的邮政设施不能满足邮政普遍服务要求的，应当改建、扩建或者重建。
条件义务
-/
def check_2c9507505cfe_7 : Clause := .duty "城市建成区已有的邮政设施不能满足邮政普遍服务要求的" "" "改建、扩建或者重建"
theorem rule_2c9507505cfe_7 (f : Key → Fact) :
    evaluate check_2c9507505cfe_7 f = .opposed ↔ Opposed check_2c9507505cfe_7 f :=
  opposed_iff _ _
example : probes check_2c9507505cfe_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第十一条（节选）　已建成使用的城镇旧居民楼和住宅区未配置信报箱或者配置的信报箱不符合国家标准的，所在地人民政府应当依法根据实际安排资金补建或者改造。
条件义务
-/
def check_2c9507505cfe_11 : Clause := .duty "已建成使用的城镇旧居民楼和住宅区未配置信报箱或者配置的信报箱不符合国家标准的" "所在地人民政府" "依法根据实际安排资金补建或者改造"
theorem rule_2c9507505cfe_11 (f : Key → Fact) :
    evaluate check_2c9507505cfe_11 f = .opposed ↔ Opposed check_2c9507505cfe_11 f :=
  opposed_iff _ _
example : probes check_2c9507505cfe_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第十二条（节选）　邮政企业应当对村邮站提供业务支持和指导，并与村邮站签订邮件接收、转投协议。
并列义务
-/
def check_2c9507505cfe_12 : Clause := .both "邮政企业" "对村邮站提供业务支持和指导" "与村邮站签订邮件接收、转投协议"
theorem rule_2c9507505cfe_12 (f : Key → Fact) :
    evaluate check_2c9507505cfe_12 f = .opposed ↔ Opposed check_2c9507505cfe_12 f :=
  opposed_iff _ _
example : probes check_2c9507505cfe_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第十三条（节选）　因公共利益需要依法征收邮政营业场所或者邮件处理场所的，房屋征收部门应当事先与邮政企业协商。
条件义务
-/
def check_2c9507505cfe_13 : Clause := .duty "因公共利益需要依法征收邮政营业场所或者邮件处理场所的" "房屋征收部门" "事先与邮政企业协商"
theorem rule_2c9507505cfe_13 (f : Key → Fact) :
    evaluate check_2c9507505cfe_13 f = .opposed ↔ Opposed check_2c9507505cfe_13 f :=
  opposed_iff _ _
example : probes check_2c9507505cfe_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第十八条（节选）　邮政企业采取按址投递或者与用户协商的其他方式投递邮件的，物业服务企业应当为邮政企业投递邮件提供便利。
条件义务
-/
def check_2c9507505cfe_18 : Clause := .duty "邮政企业采取按址投递或者与用户协商的其他方式投递邮件的" "物业服务企业" "为邮政企业投递邮件提供便利"
theorem rule_2c9507505cfe_18 (f : Key → Fact) :
    evaluate check_2c9507505cfe_18 f = .opposed ↔ Opposed check_2c9507505cfe_18 f :=
  opposed_iff _ _
example : probes check_2c9507505cfe_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第二十一条（节选）　带有邮政专用标志的车辆在运输、投递邮件途中发生道路交通安全违法行为或者交通事故的，公安机关交通管理部门应当及时处理并协助保护邮件安全。
条件义务
-/
def check_2c9507505cfe_21 : Clause := .duty "带有邮政专用标志的车辆在运输、投递邮件途中发生道路交通安全违法行为或者交通事故的" "公安机关交通管理部门" "及时处理并协助保护邮件安全"
theorem rule_2c9507505cfe_21 (f : Key → Fact) :
    evaluate check_2c9507505cfe_21 f = .opposed ↔ Opposed check_2c9507505cfe_21 f :=
  opposed_iff _ _
example : probes check_2c9507505cfe_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第二十五条（节选）　快递企业设立分支机构或者合并、分立的，应当按照国家规定向邮政管理部门备案。
条件义务
-/
def check_2c9507505cfe_25 : Clause := .duty "快递企业设立分支机构或者合并、分立的" "" "按照国家规定向邮政管理部门备案"
theorem rule_2c9507505cfe_25 (f : Key → Fact) :
    evaluate check_2c9507505cfe_25 f = .opposed ↔ Opposed check_2c9507505cfe_25 f :=
  opposed_iff _ _
example : probes check_2c9507505cfe_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第四十六条（节选）　邮政企业、快递企业应当在规定期限内如实向邮政管理部门报送有关经营情况、服务质量自查情况和统计资料，并及时报告重大事故和重大服务质量问题。
并列义务
-/
def check_2c9507505cfe_46 : Clause := .both "邮政企业、快递企业" "在规定期限内如实向邮政管理部门报送有关经营情况、服务质量自查情况和统计资料" "及时报告重大事故和重大服务质量问题"
theorem rule_2c9507505cfe_46 (f : Key → Fact) :
    evaluate check_2c9507505cfe_46 f = .opposed ↔ Opposed check_2c9507505cfe_46 f :=
  opposed_iff _ _
example : probes check_2c9507505cfe_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第三十条（节选）　因工程建设等人为活动引发铁路沿线地质灾害风险隐患的，责任单位应当及时整治。
条件义务
-/
def check_de1fa597a792_30 : Clause := .duty "因工程建设等人为活动引发铁路沿线地质灾害风险隐患的" "责任单位" "及时整治"
theorem rule_de1fa597a792_30 (f : Key → Fact) :
    evaluate check_de1fa597a792_30 f = .opposed ↔ Opposed check_de1fa597a792_30 f :=
  opposed_iff _ _
example : probes check_de1fa597a792_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第三十八条（节选）　新建、改建、扩建经过噪声敏感建筑物集中区域铁路的，铁路建设单位应当在可能造成噪声污染的重点路段设置声屏障或者采取其他减少振动、降低噪声的措施。
条件义务
-/
def check_de1fa597a792_38 : Clause := .duty "新建、改建、扩建经过噪声敏感建筑物集中区域铁路的" "铁路建设单位" "在可能造成噪声污染的重点路段设置声屏障或者采取其他减少振动、降低噪声的措施"
theorem rule_de1fa597a792_38 (f : Key → Fact) :
    evaluate check_de1fa597a792_38 f = .opposed ↔ Opposed check_de1fa597a792_38 f :=
  opposed_iff _ _
example : probes check_de1fa597a792_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第四十八条（节选）　铁路运输企业、铁路监管部门、交通运输主管部门、公安机关等单位、部门应当公开举报电话，并运用现代信息技术手段为社会公众报告、举报提供便利。
并列义务
-/
def check_de1fa597a792_48 : Clause := .both "铁路运输企业、铁路监管部门、交通运输主管部门、公安机关等单位、部门" "公开举报电话" "运用现代信息技术手段为社会公众报告、举报提供便利"
theorem rule_de1fa597a792_48 (f : Key → Fact) :
    evaluate check_de1fa597a792_48 f = .opposed ↔ Opposed check_de1fa597a792_48 f :=
  opposed_iff _ _
example : probes check_de1fa597a792_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第三十四条（节选）　船舶载运易散发有毒有害气体的货物的，不得使用开舱通风的方式替代船舶洗舱和驱气作业。
条件禁止
-/
def check_5dcb054b2bcb_34 : Clause := .ban "船舶载运易散发有毒有害气体的货物的" "" "使用开舱通风的方式替代船舶洗舱和驱气作业"
theorem rule_5dcb054b2bcb_34 (f : Key → Fact) :
    evaluate check_5dcb054b2bcb_34 f = .opposed ↔ Opposed check_5dcb054b2bcb_34 f :=
  opposed_iff _ _
example : probes check_5dcb054b2bcb_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第四十三条（节选）　发生船舶污染事故的，船舶所有人、经营人或者管理人和船舶有关作业活动单位应当及时消除污染影响。
条件义务
-/
def check_5dcb054b2bcb_43 : Clause := .duty "发生船舶污染事故的" "船舶所有人、经营人或者管理人和船舶有关作业活动单位" "及时消除污染影响"
theorem rule_5dcb054b2bcb_43 (f : Key → Fact) :
    evaluate check_5dcb054b2bcb_43 f = .opposed ↔ Opposed check_5dcb054b2bcb_43 f :=
  opposed_iff _ _
example : probes check_5dcb054b2bcb_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第四十四条（节选）　需要征用船舶和相关设施设备的，船舶、相关单位应当服从统一调度和指挥。
条件义务
-/
def check_5dcb054b2bcb_44 : Clause := .duty "需要征用船舶和相关设施设备的" "船舶、相关单位" "服从统一调度和指挥"
theorem rule_5dcb054b2bcb_44 (f : Key → Fact) :
    evaluate check_5dcb054b2bcb_44 f = .opposed ↔ Opposed check_5dcb054b2bcb_44 f :=
  opposed_iff _ _
example : probes check_5dcb054b2bcb_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第六十条（节选）　船舶以及船舶有关作业活动造成生态环境损害的，应当依法承担生态环境损害赔偿责任。
条件义务
-/
def check_5dcb054b2bcb_60 : Clause := .duty "船舶以及船舶有关作业活动造成生态环境损害的" "" "依法承担生态环境损害赔偿责任"
theorem rule_5dcb054b2bcb_60 (f : Key → Fact) :
    evaluate check_5dcb054b2bcb_60 f = .opposed ↔ Opposed check_5dcb054b2bcb_60 f :=
  opposed_iff _ _
example : probes check_5dcb054b2bcb_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第十二条（节选）　未经设计审核或者审核不合格的，建设单位不得开工建设。
条件禁止
-/
def check_0be4e1b69f9a_12 : Clause := .ban "未经设计审核或者审核不合格的" "建设单位" "开工建设"
theorem rule_0be4e1b69f9a_12 (f : Key → Fact) :
    evaluate check_0be4e1b69f9a_12 f = .opposed ↔ Opposed check_0be4e1b69f9a_12 f :=
  opposed_iff _ _
example : probes check_0be4e1b69f9a_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第八条（节选）　用户发现用电计量装置损坏、丢失或者发生故障的，应当及时告知电力企业。
条件义务
-/
def check_a86c08691218_8 : Clause := .duty "用户发现用电计量装置损坏、丢失或者发生故障的" "" "及时告知电力企业"
theorem rule_a86c08691218_8 (f : Key → Fact) :
    evaluate check_a86c08691218_8 f = .opposed ↔ Opposed check_a86c08691218_8 f :=
  opposed_iff _ _
example : probes check_a86c08691218_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第十三条（节选）　采用暴力、威胁手段妨碍电力监督检查人员执行公务和妨碍电力企业用电检查人员进行用电检查的，公安机关应当依法处理。
条件义务
-/
def check_a86c08691218_13 : Clause := .duty "采用暴力、威胁手段妨碍电力监督检查人员执行公务和妨碍电力企业用电检查人员进行用电检查的" "公安机关" "依法处理"
theorem rule_a86c08691218_13 (f : Key → Fact) :
    evaluate check_a86c08691218_13 f = .opposed ↔ Opposed check_a86c08691218_13 f :=
  opposed_iff _ _
example : probes check_a86c08691218_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第二十七条（节选）　窃电者的窃电行为造成供用电设施损坏、停电事故或者导致他人人身伤害、财产损失的，应当依法承担赔偿责任。
条件义务
-/
def check_a86c08691218_27 : Clause := .duty "窃电者的窃电行为造成供用电设施损坏、停电事故或者导致他人人身伤害、财产损失的" "" "依法承担赔偿责任"
theorem rule_a86c08691218_27 (f : Key → Fact) :
    evaluate check_a86c08691218_27 f = .opposed ↔ Opposed check_a86c08691218_27 f :=
  opposed_iff _ _
example : probes check_a86c08691218_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第二十一条（节选）　未成年人的父母分居或者离异的，应当互相配合做好未成年子女的预防犯罪教育。
条件义务
-/
def check_cfc90dae5a2f_21 : Clause := .duty "未成年人的父母分居或者离异的" "" "互相配合做好未成年子女的预防犯罪教育"
theorem rule_cfc90dae5a2f_21 (f : Key → Fact) :
    evaluate check_cfc90dae5a2f_21 f = .opposed ↔ Opposed check_cfc90dae5a2f_21 f :=
  opposed_iff _ _
example : probes check_cfc90dae5a2f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第三十四条（节选）　未成年人的父母或者其他监护人发现未成年人有不良行为的，应当及时制止并加强管教。
条件义务
-/
def check_cfc90dae5a2f_34 : Clause := .duty "未成年人的父母或者其他监护人发现未成年人有不良行为的" "" "及时制止并加强管教"
theorem rule_cfc90dae5a2f_34 (f : Key → Fact) :
    evaluate check_cfc90dae5a2f_34 f = .opposed ↔ Opposed check_cfc90dae5a2f_34 f :=
  opposed_iff _ _
example : probes check_cfc90dae5a2f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第十七条（节选）　风景名胜区详细规划确需修改的，应当报原批准机关批准。
条件义务
-/
def check_bb41621a16cb_17 : Clause := .duty "风景名胜区详细规划确需修改的" "" "报原批准机关批准"
theorem rule_bb41621a16cb_17 (f : Key → Fact) :
    evaluate check_bb41621a16cb_17 f = .opposed ↔ Opposed check_bb41621a16cb_17 f :=
  opposed_iff _ _
example : probes check_bb41621a16cb_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第十条（节选）　仅销售预包装食品的，应当报所在地县级以上人民政府食品安全监督管理部门备案。
条件义务
-/
def check_73230c315ebb_10 : Clause := .duty "仅销售预包装食品的" "" "报所在地县级以上人民政府食品安全监督管理部门备案"
theorem rule_73230c315ebb_10 (f : Key → Fact) :
    evaluate check_73230c315ebb_10 f = .opposed ↔ Opposed check_73230c315ebb_10 f :=
  opposed_iff _ _
example : probes check_73230c315ebb_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第十六条（节选）　利用自动售货设备从事食品销售的，应当在自动售货设备的显著位置公示经营者名称、地址、联系方式、营业执照、食品经营许可证等信息。
条件义务
-/
def check_73230c315ebb_16 : Clause := .duty "利用自动售货设备从事食品销售的" "" "在自动售货设备的显著位置公示经营者名称、地址、联系方式、营业执照、食品经营许可证等信息"
theorem rule_73230c315ebb_16 (f : Key → Fact) :
    evaluate check_73230c315ebb_16 f = .opposed ↔ Opposed check_73230c315ebb_16 f :=
  opposed_iff _ _
example : probes check_73230c315ebb_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第二十二条（节选）　食品生产经营者委托仓储、物流配送企业贮存、运输食品的，应当对受托的仓储、物流配送企业的食品安全保障能力进行审查。
条件义务
-/
def check_73230c315ebb_22 : Clause := .duty "食品生产经营者委托仓储、物流配送企业贮存、运输食品的" "" "对受托的仓储、物流配送企业的食品安全保障能力进行审查"
theorem rule_73230c315ebb_22 (f : Key → Fact) :
    evaluate check_73230c315ebb_22 f = .opposed ↔ Opposed check_73230c315ebb_22 f :=
  opposed_iff _ _
example : probes check_73230c315ebb_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第二十六条（节选）　食品生产加工小作坊、小餐饮许可事项发生变化的，应当在十个工作日内向原发证机关申请办理变更手续。
条件义务
-/
def check_73230c315ebb_26 : Clause := .duty "食品生产加工小作坊、小餐饮许可事项发生变化的" "" "在十个工作日内向原发证机关申请办理变更手续"
theorem rule_73230c315ebb_26 (f : Key → Fact) :
    evaluate check_73230c315ebb_26 f = .opposed ↔ Opposed check_73230c315ebb_26 f :=
  opposed_iff _ _
example : probes check_73230c315ebb_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第五十二条（节选）　省人民政府卫生健康主管部门认为需要制定或者修订地方标准的，应当及时组织制定或者修订。
条件义务
-/
def check_73230c315ebb_52 : Clause := .duty "省人民政府卫生健康主管部门认为需要制定或者修订地方标准的" "" "及时组织制定或者修订"
theorem rule_73230c315ebb_52 (f : Key → Fact) :
    evaluate check_73230c315ebb_52 f = .opposed ↔ Opposed check_73230c315ebb_52 f :=
  opposed_iff _ _
example : probes check_73230c315ebb_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第五十六条（节选）　不具备设立检验机构条件的，应当委托具有法定资质的食品检验机构进行检验。
条件义务
-/
def check_73230c315ebb_56 : Clause := .duty "不具备设立检验机构条件的" "" "委托具有法定资质的食品检验机构进行检验"
theorem rule_73230c315ebb_56 (f : Key → Fact) :
    evaluate check_73230c315ebb_56 f = .opposed ↔ Opposed check_73230c315ebb_56 f :=
  opposed_iff _ _
example : probes check_73230c315ebb_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第二十四条（节选）　因养护维修等原因确需关闭服务区的，应当报省人民政府交通运输主管部门批准。
条件义务
-/
def check_b3ba3e7c2f82_24 : Clause := .duty "因养护维修等原因确需关闭服务区的" "" "报省人民政府交通运输主管部门批准"
theorem rule_b3ba3e7c2f82_24 (f : Key → Fact) :
    evaluate check_b3ba3e7c2f82_24 f = .opposed ↔ Opposed check_b3ba3e7c2f82_24 f :=
  opposed_iff _ _
example : probes check_b3ba3e7c2f82_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第三十九条（节选）　省公安机关交通管理部门在处理交通事故涉及路产损失的，应当及时通知省人民政府交通运输主管部门。
条件义务
-/
def check_b3ba3e7c2f82_39 : Clause := .duty "省公安机关交通管理部门在处理交通事故涉及路产损失的" "" "及时通知省人民政府交通运输主管部门"
theorem rule_b3ba3e7c2f82_39 (f : Key → Fact) :
    evaluate check_b3ba3e7c2f82_39 f = .opposed ↔ Opposed check_b3ba3e7c2f82_39 f :=
  opposed_iff _ _
example : probes check_b3ba3e7c2f82_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第十九条（节选）　现有建设项目不符合神农架国家公园规划的，应当按照规划要求限期改造或者拆除。
条件义务
-/
def check_c51764d30e3d_19 : Clause := .duty "现有建设项目不符合神农架国家公园规划的" "" "按照规划要求限期改造或者拆除"
theorem rule_c51764d30e3d_19 (f : Key → Fact) :
    evaluate check_c51764d30e3d_19 f = .opposed ↔ Opposed check_c51764d30e3d_19 f :=
  opposed_iff _ _
example : probes check_c51764d30e3d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
