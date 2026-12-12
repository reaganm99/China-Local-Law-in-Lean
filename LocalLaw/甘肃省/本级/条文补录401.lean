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

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第二十八条（节选）　改变敦煌莫高窟使用人或者用途的，应当由省人民政府报国务院审批。
条件义务
-/
def check_5c4892e7d977_28 : Clause := .duty "改变敦煌莫高窟使用人或者用途的" "" "由省人民政府报国务院审批"
theorem rule_5c4892e7d977_28 (f : Key → Fact) :
    evaluate check_5c4892e7d977_28 f = .opposed ↔ Opposed check_5c4892e7d977_28 f :=
  opposed_iff _ _
example : probes check_5c4892e7d977_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第十一条（节选）　专业技术人员自主要求脱产、半脱产接受继续教育超过国家规定时间的，应当与所在单位就双方的权利和义务等事项签订书面协议。
条件义务
-/
def check_01d800fe30f9_11 : Clause := .duty "专业技术人员自主要求脱产、半脱产接受继续教育超过国家规定时间的" "" "与所在单位就双方的权利和义务等事项签订书面协议"
theorem rule_01d800fe30f9_11 (f : Key → Fact) :
    evaluate check_01d800fe30f9_11 f = .opposed ↔ Opposed check_01d800fe30f9_11 f :=
  opposed_iff _ _
example : probes check_01d800fe30f9_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第十四条（节选）　专业技术人员承担全部或者大部分继续教育费用的，用人单位不得指定继续教育机构。
条件禁止
-/
def check_01d800fe30f9_14 : Clause := .ban "专业技术人员承担全部或者大部分继续教育费用的" "用人单位" "指定继续教育机构"
theorem rule_01d800fe30f9_14 (f : Key → Fact) :
    evaluate check_01d800fe30f9_14 f = .opposed ↔ Opposed check_01d800fe30f9_14 f :=
  opposed_iff _ _
example : probes check_01d800fe30f9_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第二十条（节选）　开展继续教育收取费用的，应当按照国家有关规定执行。
条件义务
-/
def check_01d800fe30f9_20 : Clause := .duty "开展继续教育收取费用的" "" "按照国家有关规定执行"
theorem rule_01d800fe30f9_20 (f : Key → Fact) :
    evaluate check_01d800fe30f9_20 f = .opposed ↔ Opposed check_01d800fe30f9_20 f :=
  opposed_iff _ _
example : probes check_01d800fe30f9_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第十五条（节选）　依据电子技术监控设备记录的数据资料作为证据对交通运输违法行为实施行政处罚的，应当依照《中华人民共和国行政处罚法》等法律法规的规定实施。
条件义务
-/
def check_62c94517d1d2_15 : Clause := .duty "依据电子技术监控设备记录的数据资料作为证据对交通运输违法行为实施行政处罚的" "" "依照《中华人民共和国行政处罚法》等法律法规的规定实施"
theorem rule_62c94517d1d2_15 (f : Key → Fact) :
    evaluate check_62c94517d1d2_15 f = .opposed ↔ Opposed check_62c94517d1d2_15 f :=
  opposed_iff _ _
example : probes check_62c94517d1d2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第二十条（节选）　协助事项属于被请求部门或者单位职责范围内的，被请求部门或者单位应当依法予以协助。
条件义务
-/
def check_62c94517d1d2_20 : Clause := .duty "协助事项属于被请求部门或者单位职责范围内的" "被请求部门或者单位" "依法予以协助"
theorem rule_62c94517d1d2_20 (f : Key → Fact) :
    evaluate check_62c94517d1d2_20 f = .opposed ↔ Opposed check_62c94517d1d2_20 f :=
  opposed_iff _ _
example : probes check_62c94517d1d2_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第二十八条（节选）　有关机关、组织应当认真研究办理代表建议、批评和意见，并自交办之日起三个月内答复。
并列义务
-/
def check_12b985e4e692_28 : Clause := .both "有关机关、组织" "认真研究办理代表建议、批评和意见" "自交办之日起三个月内答复"
theorem rule_12b985e4e692_28 (f : Key → Fact) :
    evaluate check_12b985e4e692_28 f = .opposed ↔ Opposed check_12b985e4e692_28 f :=
  opposed_iff _ _
example : probes check_12b985e4e692_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第五十五条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_12b985e4e692_55 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_12b985e4e692_55 (f : Key → Fact) :
    evaluate check_12b985e4e692_55 f = .opposed ↔ Opposed check_12b985e4e692_55 f :=
  opposed_iff _ _
example : probes check_12b985e4e692_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第二十四条（节选）　价格主管部门和财政部门应当通过政府网站或其他媒体向社会公布收费目录清单，并适时进行调整。
并列义务
-/
def check_1773282985a8_24 : Clause := .both "价格主管部门和财政部门" "通过政府网站或其他媒体向社会公布收费目录清单" "适时进行调整"
theorem rule_1773282985a8_24 (f : Key → Fact) :
    evaluate check_1773282985a8_24 f = .opposed ↔ Opposed check_1773282985a8_24 f :=
  opposed_iff _ _
example : probes check_1773282985a8_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第十二条（节选）　担任单位会计机构负责人（会计主管人员）的，应当具备会计师以上专业技术职务资格或者从事会计工作三年以上经历。
条件义务
-/
def check_e3ba323f7c05_12 : Clause := .duty "担任单位会计机构负责人（会计主管人员）的" "" "具备会计师以上专业技术职务资格或者从事会计工作三年以上经历"
theorem rule_e3ba323f7c05_12 (f : Key → Fact) :
    evaluate check_e3ba323f7c05_12 f = .opposed ↔ Opposed check_e3ba323f7c05_12 f :=
  opposed_iff _ _
example : probes check_e3ba323f7c05_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第二十七条（节选）　接到举报的机关应当依法处理，并为检举人保密。
并列义务
-/
def check_e3ba323f7c05_27 : Clause := .both "接到举报的机关" "依法处理" "为检举人保密"
theorem rule_e3ba323f7c05_27 (f : Key → Fact) :
    evaluate check_e3ba323f7c05_27 f = .opposed ↔ Opposed check_e3ba323f7c05_27 f :=
  opposed_iff _ _
example : probes check_e3ba323f7c05_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第三十九条（节选）　电力用户依据交易规则参与电力市场化交易的，售电企业不得拒绝电力用户的合理售电要求。
条件禁止
-/
def check_ceb74e470c72_39 : Clause := .ban "电力用户依据交易规则参与电力市场化交易的" "售电企业" "拒绝电力用户的合理售电要求"
theorem rule_ceb74e470c72_39 (f : Key → Fact) :
    evaluate check_ceb74e470c72_39 f = .opposed ↔ Opposed check_ceb74e470c72_39 f :=
  opposed_iff _ _
example : probes check_ceb74e470c72_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第四十条（节选）　专线电力用户电气设施由电网调管的，应当按照国家规定签订调度协议。
条件义务
-/
def check_ceb74e470c72_40 : Clause := .duty "专线电力用户电气设施由电网调管的" "" "按照国家规定签订调度协议"
theorem rule_ceb74e470c72_40 (f : Key → Fact) :
    evaluate check_ceb74e470c72_40 f = .opposed ↔ Opposed check_ceb74e470c72_40 f :=
  opposed_iff _ _
example : probes check_ceb74e470c72_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第四十一条（节选）　电力用户申请新装用电、临时用电、变更用电、终止用电或者转让合同权利义务的，应当按照供电企业公告的用电程序办理相关手续。
条件义务
-/
def check_ceb74e470c72_41 : Clause := .duty "电力用户申请新装用电、临时用电、变更用电、终止用电或者转让合同权利义务的" "" "按照供电企业公告的用电程序办理相关手续"
theorem rule_ceb74e470c72_41 (f : Key → Fact) :
    evaluate check_ceb74e470c72_41 f = .opposed ↔ Opposed check_ceb74e470c72_41 f :=
  opposed_iff _ _
example : probes check_ceb74e470c72_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第五十一条（节选）　收费项目、标准、范围和依据发生变更的，应当及时公布。
条件义务
-/
def check_8feb23118829_51 : Clause := .duty "收费项目、标准、范围和依据发生变更的" "" "及时公布"
theorem rule_8feb23118829_51 (f : Key → Fact) :
    evaluate check_8feb23118829_51 f = .opposed ↔ Opposed check_8feb23118829_51 f :=
  opposed_iff _ _
example : probes check_8feb23118829_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第二十八条（节选）　已建城市居民住宅区没有公共体育场地设施或者场地设施未达到标准的，当地人民政府应当组织有关单位补建、购置、改造公共体育场地设施。
条件义务
-/
def check_646e60b1800d_28 : Clause := .duty "已建城市居民住宅区没有公共体育场地设施或者场地设施未达到标准的" "当地人民政府" "组织有关单位补建、购置、改造公共体育场地设施"
theorem rule_646e60b1800d_28 (f : Key → Fact) :
    evaluate check_646e60b1800d_28 f = .opposed ↔ Opposed check_646e60b1800d_28 f :=
  opposed_iff _ _
example : probes check_646e60b1800d_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第三十四条（节选）　因城乡建设确需拆除或者改变公共体育场地设施的功能、用途的，应当依法办理批准手续。
条件义务
-/
def check_646e60b1800d_34 : Clause := .duty "因城乡建设确需拆除或者改变公共体育场地设施的功能、用途的" "" "依法办理批准手续"
theorem rule_646e60b1800d_34 (f : Key → Fact) :
    evaluate check_646e60b1800d_34 f = .opposed ↔ Opposed check_646e60b1800d_34 f :=
  opposed_iff _ _
example : probes check_646e60b1800d_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第十四条（节选）　因特殊情况确需调整的，应当重新确定建设用地。
条件义务
-/
def check_099eb5788a1e_14 : Clause := .duty "因特殊情况确需调整的" "" "重新确定建设用地"
theorem rule_099eb5788a1e_14 (f : Key → Fact) :
    evaluate check_099eb5788a1e_14 f = .opposed ↔ Opposed check_099eb5788a1e_14 f :=
  opposed_iff _ _
example : probes check_099eb5788a1e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第二十四条（节选）　公共文化设施开放或者服务项目收取费用的，应当对未成年人、老年人、残疾人、现（退）役军人、消防救援人员和人民警察等实行免费或者其他优惠。
条件义务
-/
def check_099eb5788a1e_24 : Clause := .duty "公共文化设施开放或者服务项目收取费用的" "" "对未成年人、老年人、残疾人、现（退）役军人、消防救援人员和人民警察等实行免费或者其他优惠"
theorem rule_099eb5788a1e_24 (f : Key → Fact) :
    evaluate check_099eb5788a1e_24 f = .opposed ↔ Opposed check_099eb5788a1e_24 f :=
  opposed_iff _ _
example : probes check_099eb5788a1e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第二十五条（节选）　县级以上人民政府公安机关应当每年组织警务辅助人员参加健康体检，并建立健康档案。
并列义务
-/
def check_0038ef84349d_25 : Clause := .both "县级以上人民政府公安机关" "每年组织警务辅助人员参加健康体检" "建立健康档案"
theorem rule_0038ef84349d_25 (f : Key → Fact) :
    evaluate check_0038ef84349d_25 f = .opposed ↔ Opposed check_0038ef84349d_25 f :=
  opposed_iff _ _
example : probes check_0038ef84349d_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第二十七条（节选）　警务辅助人员因协助人民警察依法履行职责、行使职权受到不法侵害的，公安机关应当依法做好提供救济、恢复名誉、挽回损失等工作。
条件义务
-/
def check_0038ef84349d_27 : Clause := .duty "警务辅助人员因协助人民警察依法履行职责、行使职权受到不法侵害的" "公安机关" "依法做好提供救济、恢复名誉、挽回损失等工作"
theorem rule_0038ef84349d_27 (f : Key → Fact) :
    evaluate check_0038ef84349d_27 f = .opposed ↔ Opposed check_0038ef84349d_27 f :=
  opposed_iff _ _
example : probes check_0038ef84349d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第五十六条（节选）　车辆驾乘人员或者其他人员发现公路上有影响交通安全的障碍物的，应当及时报告交通运输主管部门及其所属机构、公安机关交通管理部门处理。
条件义务
-/
def check_85b302223cfa_56 : Clause := .duty "车辆驾乘人员或者其他人员发现公路上有影响交通安全的障碍物的" "" "及时报告交通运输主管部门及其所属机构、公安机关交通管理部门处理"
theorem rule_85b302223cfa_56 (f : Key → Fact) :
    evaluate check_85b302223cfa_56 f = .opposed ↔ Opposed check_85b302223cfa_56 f :=
  opposed_iff _ _
example : probes check_85b302223cfa_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第十条（节选）　旧城区和已建成的住宅区无养老服务设施或者养老服务设施未达到建设规划标准的，应当通过新建、改建、购置、置换、租赁等方式进行配置。
条件义务
-/
def check_cc23b9ca1c1b_10 : Clause := .duty "旧城区和已建成的住宅区无养老服务设施或者养老服务设施未达到建设规划标准的" "" "通过新建、改建、购置、置换、租赁等方式进行配置"
theorem rule_cc23b9ca1c1b_10 (f : Key → Fact) :
    evaluate check_cc23b9ca1c1b_10 f = .opposed ↔ Opposed check_cc23b9ca1c1b_10 f :=
  opposed_iff _ _
example : probes check_cc23b9ca1c1b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第四十九条（节选）　外埠老年人到子女所在地与子女共同生活的，有关部门应当在医保结算、公共交通等方面给予便利。
条件义务
-/
def check_cc23b9ca1c1b_49 : Clause := .duty "外埠老年人到子女所在地与子女共同生活的" "有关部门" "在医保结算、公共交通等方面给予便利"
theorem rule_cc23b9ca1c1b_49 (f : Key → Fact) :
    evaluate check_cc23b9ca1c1b_49 f = .opposed ↔ Opposed check_cc23b9ca1c1b_49 f :=
  opposed_iff _ _
example : probes check_cc23b9ca1c1b_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第十二条（节选）　因科研等特殊情况需要采集或者采伐的，应当经国务院或者省人民政府农业农村主管部门批准。
条件义务
-/
def check_3f8c023d0159_12 : Clause := .duty "因科研等特殊情况需要采集或者采伐的" "" "经国务院或者省人民政府农业农村主管部门批准"
theorem rule_3f8c023d0159_12 (f : Key → Fact) :
    evaluate check_3f8c023d0159_12 f = .opposed ↔ Opposed check_3f8c023d0159_12 f :=
  opposed_iff _ _
example : probes check_3f8c023d0159_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第十二条（节选）　年度财务预算需要调整的，应当按照规定程序执行。
条件义务
-/
def check_2af2d57af4c8_12 : Clause := .duty "年度财务预算需要调整的" "" "按照规定程序执行"
theorem rule_2af2d57af4c8_12 (f : Key → Fact) :
    evaluate check_2af2d57af4c8_12 f = .opposed ↔ Opposed check_2af2d57af4c8_12 f :=
  opposed_iff _ _
example : probes check_2af2d57af4c8_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第十六条（节选）　农村饮用水集中供水工程跨行政区域和穿越铁路、公路、电力、通信等设施及林草地的，有关人民政府、部门和单位应当给予支持和协调。
条件义务
-/
def check_8a8a1fd97796_16 : Clause := .duty "农村饮用水集中供水工程跨行政区域和穿越铁路、公路、电力、通信等设施及林草地的" "有关人民政府、部门和单位" "给予支持和协调"
theorem rule_8a8a1fd97796_16 (f : Key → Fact) :
    evaluate check_8a8a1fd97796_16 f = .opposed ↔ Opposed check_8a8a1fd97796_16 f :=
  opposed_iff _ _
example : probes check_8a8a1fd97796_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第七条（节选）　县级以上人民政府组织村级防疫员参加动物防疫工作的，应当保障村级防疫员合理劳务报酬。
条件义务
-/
def check_d2738782f38e_7 : Clause := .duty "县级以上人民政府组织村级防疫员参加动物防疫工作的" "" "保障村级防疫员合理劳务报酬"
theorem rule_d2738782f38e_7 (f : Key → Fact) :
    evaluate check_d2738782f38e_7 f = .opposed ↔ Opposed check_d2738782f38e_7 f :=
  opposed_iff _ _
example : probes check_d2738782f38e_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第二十四条（节选）　其他单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_d2738782f38e_24 : Clause := .duty "其他单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_d2738782f38e_24 (f : Key → Fact) :
    evaluate check_d2738782f38e_24 f = .opposed ↔ Opposed check_d2738782f38e_24 f :=
  opposed_iff _ _
example : probes check_d2738782f38e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第三十一条（节选）　因依法实施强制免疫、疫病监测采样造成动物应激死亡的，应当给予补偿。
条件义务
-/
def check_d2738782f38e_31 : Clause := .duty "因依法实施强制免疫、疫病监测采样造成动物应激死亡的" "" "给予补偿"
theorem rule_d2738782f38e_31 (f : Key → Fact) :
    evaluate check_d2738782f38e_31 f = .opposed ↔ Opposed check_d2738782f38e_31 f :=
  opposed_iff _ _
example : probes check_d2738782f38e_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第三十三条（节选）　动物卫生监督机构应当根据动物养殖规模、分布和地域环境合理设置动物检疫申报点，并向社会公布动物检疫申报点、检疫范围和检疫对象。
并列义务
-/
def check_d2738782f38e_33 : Clause := .both "动物卫生监督机构" "根据动物养殖规模、分布和地域环境合理设置动物检疫申报点" "向社会公布动物检疫申报点、检疫范围和检疫对象"
theorem rule_d2738782f38e_33 (f : Key → Fact) :
    evaluate check_d2738782f38e_33 f = .opposed ↔ Opposed check_d2738782f38e_33 f :=
  opposed_iff _ _
example : probes check_d2738782f38e_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第十三条（节选）　经营者预收资金余额达到风险警示标准的，行业主管部门应当责令经营者暂时停止发行单用途预付消费卡。
条件义务
-/
def check_15dd48d27e6a_13 : Clause := .duty "经营者预收资金余额达到风险警示标准的" "行业主管部门" "责令经营者暂时停止发行单用途预付消费卡"
theorem rule_15dd48d27e6a_13 (f : Key → Fact) :
    evaluate check_15dd48d27e6a_13 f = .opposed ↔ Opposed check_15dd48d27e6a_13 f :=
  opposed_iff _ _
example : probes check_15dd48d27e6a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第六条（节选）　未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_861fa29a8974_6 : Clause := .duty "未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_861fa29a8974_6 (f : Key → Fact) :
    evaluate check_861fa29a8974_6 f = .opposed ↔ Opposed check_861fa29a8974_6 f :=
  opposed_iff _ _
example : probes check_861fa29a8974_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第三十五条（节选）　对符合法律援助条件的家庭暴力受害人申请司法鉴定的，司法鉴定机关应当按照有关规定减收或者免收司法鉴定费用。
条件义务
-/
def check_861fa29a8974_35 : Clause := .duty "对符合法律援助条件的家庭暴力受害人申请司法鉴定的" "司法鉴定机关" "按照有关规定减收或者免收司法鉴定费用"
theorem rule_861fa29a8974_35 (f : Key → Fact) :
    evaluate check_861fa29a8974_35 f = .opposed ↔ Opposed check_861fa29a8974_35 f :=
  opposed_iff _ _
example : probes check_861fa29a8974_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第二十一条（节选）　餐饮服务提供者通过餐饮外卖平台提供服务的，应当在平台页面上向消费者提供餐品份额、规格、建议食用人数等信息内容。
条件义务
-/
def check_6576b4bf35c6_21 : Clause := .duty "餐饮服务提供者通过餐饮外卖平台提供服务的" "" "在平台页面上向消费者提供餐品份额、规格、建议食用人数等信息内容"
theorem rule_6576b4bf35c6_21 (f : Key → Fact) :
    evaluate check_6576b4bf35c6_21 f = .opposed ↔ Opposed check_6576b4bf35c6_21 f :=
  opposed_iff _ _
example : probes check_6576b4bf35c6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第四十三条（节选）　对移送的规范性文件开展审查的，备案审查工作机构应当及时将存在问题的规范性文件的审查结论反馈制定机关和移送机关。
条件义务
-/
def check_d8449a05defa_43 : Clause := .duty "对移送的规范性文件开展审查的" "备案审查工作机构" "及时将存在问题的规范性文件的审查结论反馈制定机关和移送机关"
theorem rule_d8449a05defa_43 (f : Key → Fact) :
    evaluate check_d8449a05defa_43 f = .opposed ↔ Opposed check_d8449a05defa_43 f :=
  opposed_iff _ _
example : probes check_d8449a05defa_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第十二条（节选）　本省行政区域内确需使用方言或者繁体字和异体字的，应当符合《中华人民共和国国家通用语言文字法》的有关规定。
条件义务
-/
def check_539e7d7ce588_12 : Clause := .duty "本省行政区域内确需使用方言或者繁体字和异体字的" "" "符合《中华人民共和国国家通用语言文字法》的有关规定"
theorem rule_539e7d7ce588_12 (f : Key → Fact) :
    evaluate check_539e7d7ce588_12 f = .opposed ↔ Opposed check_539e7d7ce588_12 f :=
  opposed_iff _ _
example : probes check_539e7d7ce588_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第八条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请省人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_32091514bb1a_8 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请省人民代表大会或者其常务委员会制定地方性法规"
theorem rule_32091514bb1a_8 (f : Key → Fact) :
    evaluate check_32091514bb1a_8 f = .opposed ↔ Opposed check_32091514bb1a_8 f :=
  opposed_iff _ _
example : probes check_32091514bb1a_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第二十一条（节选）　省人民代表大会常务委员会有关工作机构应当提出本部门的立法建议，并负责所联系部门提出的立法建议的研究、筛选工作。
并列义务
-/
def check_32091514bb1a_21 : Clause := .both "省人民代表大会常务委员会有关工作机构" "提出本部门的立法建议" "负责所联系部门提出的立法建议的研究、筛选工作"
theorem rule_32091514bb1a_21 (f : Key → Fact) :
    evaluate check_32091514bb1a_21 f = .opposed ↔ Opposed check_32091514bb1a_21 f :=
  opposed_iff _ _
example : probes check_32091514bb1a_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第三十三条（节选）　法规案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的，起草单位应当依法采取听证会、论证会等形式听取意见。
条件义务
-/
def check_32091514bb1a_33 : Clause := .duty "法规案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的" "起草单位" "依法采取听证会、论证会等形式听取意见"
theorem rule_32091514bb1a_33 (f : Key → Fact) :
    evaluate check_32091514bb1a_33 f = .opposed ↔ Opposed check_32091514bb1a_33 f :=
  opposed_iff _ _
example : probes check_32091514bb1a_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第三十四条（节选）　采取修正、修订方式修改地方性法规的，应当提交修改前后对照文本。
条件义务
-/
def check_32091514bb1a_34 : Clause := .duty "采取修正、修订方式修改地方性法规的" "" "提交修改前后对照文本"
theorem rule_32091514bb1a_34 (f : Key → Fact) :
    evaluate check_32091514bb1a_34 f = .opposed ↔ Opposed check_32091514bb1a_34 f :=
  opposed_iff _ _
example : probes check_32091514bb1a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第三十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_32091514bb1a_39 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_32091514bb1a_39 (f : Key → Fact) :
    evaluate check_32091514bb1a_39 f = .opposed ↔ Opposed check_32091514bb1a_39 f :=
  opposed_iff _ _
example : probes check_32091514bb1a_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第五十八条（节选）　有关机关在期限内未能作出配套规定的，应当向省人民代表大会常务委员会说明情况。
条件义务
-/
def check_32091514bb1a_58 : Clause := .duty "有关机关在期限内未能作出配套规定的" "" "向省人民代表大会常务委员会说明情况"
theorem rule_32091514bb1a_58 (f : Key → Fact) :
    evaluate check_32091514bb1a_58 f = .opposed ↔ Opposed check_32091514bb1a_58 f :=
  opposed_iff _ _
example : probes check_32091514bb1a_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第七十五条（节选）　与省政府规章相抵触的，应当作出处理决定。
条件义务
-/
def check_32091514bb1a_75 : Clause := .duty "与省政府规章相抵触的" "" "作出处理决定"
theorem rule_32091514bb1a_75 (f : Key → Fact) :
    evaluate check_32091514bb1a_75 f = .opposed ↔ Opposed check_32091514bb1a_75 f :=
  opposed_iff _ _
example : probes check_32091514bb1a_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第十七条（节选）　地震安全性评价单位在本省行政区域内承揽地震安全性评价业务的，应当向省人民政府地震工作主管部门和建设工程所在地的市（州）、县（市、区）人民政府地震工作主管部门或者机构备案。
条件义务
-/
def check_d934c067feff_17 : Clause := .duty "地震安全性评价单位在本省行政区域内承揽地震安全性评价业务的" "" "向省人民政府地震工作主管部门和建设工程所在地的市（州）、县（市、区）人民政府地震工作主管部门或者机构备案"
theorem rule_d934c067feff_17 (f : Key → Fact) :
    evaluate check_d934c067feff_17 f = .opposed ↔ Opposed check_d934c067feff_17 f :=
  opposed_iff _ _
example : probes check_d934c067feff_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第二十三条（节选）　地震安全性评价报告审定未通过的，应当重新评价。
条件义务
-/
def check_d934c067feff_23 : Clause := .duty "地震安全性评价报告审定未通过的" "" "重新评价"
theorem rule_d934c067feff_23 (f : Key → Fact) :
    evaluate check_d934c067feff_23 f = .opposed ↔ Opposed check_d934c067feff_23 f :=
  opposed_iff _ _
example : probes check_d934c067feff_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第六条（节选）　房地产开发企业从事房地产开发经营的，应当依法申请核定企业资质等级。
条件义务
-/
def check_bd49e22160c2_6 : Clause := .duty "房地产开发企业从事房地产开发经营的" "" "依法申请核定企业资质等级"
theorem rule_bd49e22160c2_6 (f : Key → Fact) :
    evaluate check_bd49e22160c2_6 f = .opposed ↔ Opposed check_bd49e22160c2_6 f :=
  opposed_iff _ _
example : probes check_bd49e22160c2_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第十八条（节选）　未取得商品房预售许可的，不得进行商品房预售。
条件禁止
-/
def check_bd49e22160c2_18 : Clause := .ban "未取得商品房预售许可的" "" "进行商品房预售"
theorem rule_bd49e22160c2_18 (f : Key → Fact) :
    evaluate check_bd49e22160c2_18 f = .opposed ↔ Opposed check_bd49e22160c2_18 f :=
  opposed_iff _ _
example : probes check_bd49e22160c2_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第三十条（节选）　对因自然灾害、家属突发重大疾病以及遇到其他特殊情况导致生活困难的，应当及时予以救助。
条件义务
-/
def check_17d1838a5481_30 : Clause := .duty "对因自然灾害、家属突发重大疾病以及遇到其他特殊情况导致生活困难的" "" "及时予以救助"
theorem rule_17d1838a5481_30 (f : Key → Fact) :
    evaluate check_17d1838a5481_30 f = .opposed ↔ Opposed check_17d1838a5481_30 f :=
  opposed_iff _ _
example : probes check_17d1838a5481_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第五十四条（节选）　有关部门和机构应当对存在失信行为的生产经营单位及其有关从业人员进行联合惩戒，并向社会公示。
并列义务
-/
def check_2c9bd9d35166_54 : Clause := .both "有关部门和机构" "对存在失信行为的生产经营单位及其有关从业人员进行联合惩戒" "向社会公示"
theorem rule_2c9bd9d35166_54 (f : Key → Fact) :
    evaluate check_2c9bd9d35166_54 f = .opposed ↔ Opposed check_2c9bd9d35166_54 f :=
  opposed_iff _ _
example : probes check_2c9bd9d35166_54 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第三十五条（节选）　宗教活动场所终止或者变更登记内容的，应当到原登记管理机关办理相应的注销或者变更登记手续。
条件义务
-/
def check_4bc68c1b298e_35 : Clause := .duty "宗教活动场所终止或者变更登记内容的" "" "到原登记管理机关办理相应的注销或者变更登记手续"
theorem rule_4bc68c1b298e_35 (f : Key → Fact) :
    evaluate check_4bc68c1b298e_35 f = .opposed ↔ Opposed check_4bc68c1b298e_35 f :=
  opposed_iff _ _
example : probes check_4bc68c1b298e_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第七十三条（节选）　宗教团体申请接受境外组织或者个人捐赠金额超过十万元的，应当将申请材料报作为其业务主管单位的宗教事务部门审批。
条件义务
-/
def check_4bc68c1b298e_73 : Clause := .duty "宗教团体申请接受境外组织或者个人捐赠金额超过十万元的" "" "将申请材料报作为其业务主管单位的宗教事务部门审批"
theorem rule_4bc68c1b298e_73 (f : Key → Fact) :
    evaluate check_4bc68c1b298e_73 f = .opposed ↔ Opposed check_4bc68c1b298e_73 f :=
  opposed_iff _ _
example : probes check_4bc68c1b298e_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第十八条（节选）　县级以上人民代表大会常务委员会代表工作机构应当每年向常委会会议报告代表建议、批评和意见办理情况，并印发下一次人民代表大会会议。
并列义务
-/
def check_261e897a005c_18 : Clause := .both "县级以上人民代表大会常务委员会代表工作机构" "每年向常委会会议报告代表建议、批评和意见办理情况" "印发下一次人民代表大会会议"
theorem rule_261e897a005c_18 (f : Key → Fact) :
    evaluate check_261e897a005c_18 f = .opposed ↔ Opposed check_261e897a005c_18 f :=
  opposed_iff _ _
example : probes check_261e897a005c_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第八条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_c41837ddbaee_8 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_c41837ddbaee_8 (f : Key → Fact) :
    evaluate check_c41837ddbaee_8 f = .opposed ↔ Opposed check_c41837ddbaee_8 f :=
  opposed_iff _ _
example : probes check_c41837ddbaee_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第五十三条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_c41837ddbaee_53 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_c41837ddbaee_53 (f : Key → Fact) :
    evaluate check_c41837ddbaee_53 f = .opposed ↔ Opposed check_c41837ddbaee_53 f :=
  opposed_iff _ _
example : probes check_c41837ddbaee_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第二十九条（节选）　规划纲要经中期评估需要调整的，县级以上人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件义务
-/
def check_e774851a4655_29 : Clause := .duty "规划纲要经中期评估需要调整的" "县级以上人民政府" "将调整方案提请本级人民代表大会常务委员会审查和批准"
theorem rule_e774851a4655_29 (f : Key → Fact) :
    evaluate check_e774851a4655_29 f = .opposed ↔ Opposed check_e774851a4655_29 f :=
  opposed_iff _ _
example : probes check_e774851a4655_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第七十条（节选）　受质询机关应当将处理结果书面答复提出质询案的常务委员会组成人员，并报送督办机构。
并列义务
-/
def check_e774851a4655_70 : Clause := .both "受质询机关" "将处理结果书面答复提出质询案的常务委员会组成人员" "报送督办机构"
theorem rule_e774851a4655_70 (f : Key → Fact) :
    evaluate check_e774851a4655_70 f = .opposed ↔ Opposed check_e774851a4655_70 f :=
  opposed_iff _ _
example : probes check_e774851a4655_70 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第十三条（节选）　县（市、区）人民政府自然资源主管部门应当会同同级农业农村主管部门、乡（镇）人民政府建立永久基本农田数据库，并实行严格管理。
并列义务
-/
def check_b31370d62281_13 : Clause := .both "县（市、区）人民政府自然资源主管部门" "会同同级农业农村主管部门、乡（镇）人民政府建立永久基本农田数据库" "实行严格管理"
theorem rule_b31370d62281_13 (f : Key → Fact) :
    evaluate check_b31370d62281_13 f = .opposed ↔ Opposed check_b31370d62281_13 f :=
  opposed_iff _ _
example : probes check_b31370d62281_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第二十七条（节选）　征地补偿等有关费用未按规定足额落实到位的，不得强行征收、占用被征收土地。
条件禁止
-/
def check_b31370d62281_27 : Clause := .ban "征地补偿等有关费用未按规定足额落实到位的" "" "强行征收、占用被征收土地"
theorem rule_b31370d62281_27 (f : Key → Fact) :
    evaluate check_b31370d62281_27 f = .opposed ↔ Opposed check_b31370d62281_27 f :=
  opposed_iff _ _
example : probes check_b31370d62281_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第三十六条（节选）　工会因经费不足影响工作正常开展的，同级人民政府、用人单位应当给予补助。
条件义务
-/
def check_78619d819541_36 : Clause := .duty "工会因经费不足影响工作正常开展的" "同级人民政府、用人单位" "给予补助"
theorem rule_78619d819541_36 (f : Key → Fact) :
    evaluate check_78619d819541_36 f = .opposed ↔ Opposed check_78619d819541_36 f :=
  opposed_iff _ _
example : probes check_78619d819541_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第十六条（节选）　归侨、侨眷符合购买经济适用房或租住政府提供的廉租房条件的，有关部门应当优先安排。
条件义务
-/
def check_0bada2df6129_16 : Clause := .duty "归侨、侨眷符合购买经济适用房或租住政府提供的廉租房条件的" "有关部门" "优先安排"
theorem rule_0bada2df6129_16 (f : Key → Fact) :
    evaluate check_0bada2df6129_16 f = .opposed ↔ Opposed check_0bada2df6129_16 f :=
  opposed_iff _ _
example : probes check_0bada2df6129_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第十七条（节选）　归侨、侨眷继承、接受境外亲友的遗产、遗赠或者赠与以及处分境外财产的，有关部门应当及时办理手续。
条件义务
-/
def check_0bada2df6129_17 : Clause := .duty "归侨、侨眷继承、接受境外亲友的遗产、遗赠或者赠与以及处分境外财产的" "有关部门" "及时办理手续"
theorem rule_0bada2df6129_17 (f : Key → Fact) :
    evaluate check_0bada2df6129_17 f = .opposed ↔ Opposed check_0bada2df6129_17 f :=
  opposed_iff _ _
example : probes check_0bada2df6129_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第二十三条（节选）　其他在职职工经批准出境定居的，应当按照法律、法规的有关规定与用人单位解除劳动关系。
条件义务
-/
def check_0bada2df6129_23 : Clause := .duty "其他在职职工经批准出境定居的" "" "按照法律、法规的有关规定与用人单位解除劳动关系"
theorem rule_0bada2df6129_23 (f : Key → Fact) :
    evaluate check_0bada2df6129_23 f = .opposed ↔ Opposed check_0bada2df6129_23 f :=
  opposed_iff _ _
example : probes check_0bada2df6129_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第三十九条（节选）　新闻媒体对未成年人违法犯罪案件确需报道的，不得披露未成年人的姓名、住所、照片、图像、就读学校及可能识别出该未成年人身份的信息。
条件禁止
-/
def check_48f5db816f89_39 : Clause := .ban "新闻媒体对未成年人违法犯罪案件确需报道的" "" "披露未成年人的姓名、住所、照片、图像、就读学校及可能识别出该未成年人身份的信息"
theorem rule_48f5db816f89_39 (f : Key → Fact) :
    evaluate check_48f5db816f89_39 f = .opposed ↔ Opposed check_48f5db816f89_39 f :=
  opposed_iff _ _
example : probes check_48f5db816f89_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第五十一条（节选）　通过查询或者其他方式发现其工作人员具有上述行为的，应当及时解聘。
条件义务
-/
def check_48f5db816f89_51 : Clause := .duty "通过查询或者其他方式发现其工作人员具有上述行为的" "" "及时解聘"
theorem rule_48f5db816f89_51 (f : Key → Fact) :
    evaluate check_48f5db816f89_51 f = .opposed ↔ Opposed check_48f5db816f89_51 f :=
  opposed_iff _ _
example : probes check_48f5db816f89_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第十九条（节选）　各级医疗保健机构应当开展婴幼儿常见病、多发病及地方病的防治工作，并对高危体弱者进行重点监护。
并列义务
-/
def check_27584b7c4922_19 : Clause := .both "各级医疗保健机构" "开展婴幼儿常见病、多发病及地方病的防治工作" "对高危体弱者进行重点监护"
theorem rule_27584b7c4922_19 (f : Key → Fact) :
    evaluate check_27584b7c4922_19 f = .opposed ↔ Opposed check_27584b7c4922_19 f :=
  opposed_iff _ _
example : probes check_27584b7c4922_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第十九条（节选）　对单位和个人投资建设再生水利用工程的，应当给予支持。
条件义务
-/
def check_0c3c655e3f95_19 : Clause := .duty "对单位和个人投资建设再生水利用工程的" "" "给予支持"
theorem rule_0c3c655e3f95_19 (f : Key → Fact) :
    evaluate check_0c3c655e3f95_19 f = .opposed ↔ Opposed check_0c3c655e3f95_19 f :=
  opposed_iff _ _
example : probes check_0c3c655e3f95_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第二十条（节选）　在国家确定的重要江河、湖泊和跨省的江河、湖泊上建设水工程的，应当取得有关流域管理机构签署的符合流域综合规划要求的规划同意书。
条件义务
-/
def check_0c3c655e3f95_20 : Clause := .duty "在国家确定的重要江河、湖泊和跨省的江河、湖泊上建设水工程的" "" "取得有关流域管理机构签署的符合流域综合规划要求的规划同意书"
theorem rule_0c3c655e3f95_20 (f : Key → Fact) :
    evaluate check_0c3c655e3f95_20 f = .opposed ↔ Opposed check_0c3c655e3f95_20 f :=
  opposed_iff _ _
example : probes check_0c3c655e3f95_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第十八条（节选）　涉及水产种质资源保护区的，应当编制专题论证报告。
条件义务
-/
def check_390c586843c6_18 : Clause := .duty "涉及水产种质资源保护区的" "" "编制专题论证报告"
theorem rule_390c586843c6_18 (f : Key → Fact) :
    evaluate check_390c586843c6_18 f = .opposed ↔ Opposed check_390c586843c6_18 f :=
  opposed_iff _ _
example : probes check_390c586843c6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第三十八条（节选）　应急处置措施可能影响公民、法人或者其他组织合法权益的，采取处置措施的人员应当履行表明身份、告知事由、说明理由等程序义务。
条件义务
-/
def check_3d2631f4608e_38 : Clause := .duty "应急处置措施可能影响公民、法人或者其他组织合法权益的" "采取处置措施的人员" "履行表明身份、告知事由、说明理由等程序义务"
theorem rule_3d2631f4608e_38 (f : Key → Fact) :
    evaluate check_3d2631f4608e_38 f = .opposed ↔ Opposed check_3d2631f4608e_38 f :=
  opposed_iff _ _
example : probes check_3d2631f4608e_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第十六条（节选）　人工繁育省重点保护野生动物和有重要生态、科学、社会价值的陆生野生动物的，应当将人工繁育物种、来源、规模、目的、场所、专业人员以及人工繁育技术和设施、防疫措施、防逃逸措施等基本信息向县级人民政府野生动物保护主管部门备案。
条件义务
-/
def check_32cd9c7b7453_16 : Clause := .duty "人工繁育省重点保护野生动物和有重要生态、科学、社会价值的陆生野生动物的" "" "将人工繁育物种、来源、规模、目的、场所、专业人员以及人工繁育技术和设施、防疫措施、防逃逸措施等基本信息向县级人民政府野生动物保护主管部门备案"
theorem rule_32cd9c7b7453_16 (f : Key → Fact) :
    evaluate check_32cd9c7b7453_16 f = .opposed ↔ Opposed check_32cd9c7b7453_16 f :=
  opposed_iff _ _
example : probes check_32cd9c7b7453_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第十四条（节选）　已经设置的浮动设施影响行洪的，县级以上人民政府有关部门应当采取必要的措施予以处置。
条件义务
-/
def check_1f2c3ed51a00_14 : Clause := .duty "已经设置的浮动设施影响行洪的" "县级以上人民政府有关部门" "采取必要的措施予以处置"
theorem rule_1f2c3ed51a00_14 (f : Key → Fact) :
    evaluate check_1f2c3ed51a00_14 f = .opposed ↔ Opposed check_1f2c3ed51a00_14 f :=
  opposed_iff _ _
example : probes check_1f2c3ed51a00_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第十八条（节选）　确需填堵或者废除的，应当经城市人民政府批准。
条件义务
-/
def check_1f2c3ed51a00_18 : Clause := .duty "确需填堵或者废除的" "" "经城市人民政府批准"
theorem rule_1f2c3ed51a00_18 (f : Key → Fact) :
    evaluate check_1f2c3ed51a00_18 f = .opposed ↔ Opposed check_1f2c3ed51a00_18 f :=
  opposed_iff _ _
example : probes check_1f2c3ed51a00_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第八条（节选）　以国家机关、政党、社会团体、企业事业组织的名义申请组织或者参加集会、游行、示威的，必须经本单位负责人批准。
条件义务
-/
def check_2076942d25df_8 : Clause := .duty "以国家机关、政党、社会团体、企业事业组织的名义申请组织或者参加集会、游行、示威的" "" "经本单位负责人批准"
theorem rule_2076942d25df_8 (f : Key → Fact) :
    evaluate check_2076942d25df_8 f = .opposed ↔ Opposed check_2076942d25df_8 f :=
  opposed_iff _ _
example : probes check_2076942d25df_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第九条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_2076942d25df_9 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_2076942d25df_9 (f : Key → Fact) :
    evaluate check_2076942d25df_9 f = .opposed ↔ Opposed check_2076942d25df_9 f :=
  opposed_iff _ _
example : probes check_2076942d25df_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第四十条（节选）　县级以上人民政府对城镇登记失业人员、贫困家庭子女、毕业年度高校毕业生、城乡未继续升学的应届初高中毕业生、农村转移就业劳动者、退役军人以及符合条件的企业职工参加就业培训的，应当按照有关规定给予职业培训补贴。
条件义务
-/
def check_dfe0c77d9a1e_40 : Clause := .duty "县级以上人民政府对城镇登记失业人员、贫困家庭子女、毕业年度高校毕业生、城乡未继续升学的应届初高中毕业生、农村转移就业劳动者、退役军人以及符合条件的企业职工参加就业培训的" "" "按照有关规定给予职业培训补贴"
theorem rule_dfe0c77d9a1e_40 (f : Key → Fact) :
    evaluate check_dfe0c77d9a1e_40 f = .opposed ↔ Opposed check_dfe0c77d9a1e_40 f :=
  opposed_iff _ _
example : probes check_dfe0c77d9a1e_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第五十条（节选）　街道、社区公共就业服务机构经确认属实的，应当及时提供就业援助。
条件义务
-/
def check_dfe0c77d9a1e_50 : Clause := .duty "街道、社区公共就业服务机构经确认属实的" "" "及时提供就业援助"
theorem rule_dfe0c77d9a1e_50 (f : Key → Fact) :
    evaluate check_dfe0c77d9a1e_50 f = .opposed ↔ Opposed check_dfe0c77d9a1e_50 f :=
  opposed_iff _ _
example : probes check_dfe0c77d9a1e_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第十二条（节选）　居民选举委员会成员或者其近亲属被提名为居民委员会成员候选人的，应当退出居民选举委员会。
条件义务
-/
def check_844369fb9bf6_12 : Clause := .duty "居民选举委员会成员或者其近亲属被提名为居民委员会成员候选人的" "" "退出居民选举委员会"
theorem rule_844369fb9bf6_12 (f : Key → Fact) :
    evaluate check_844369fb9bf6_12 f = .opposed ↔ Opposed check_844369fb9bf6_12 f :=
  opposed_iff _ _
example : probes check_844369fb9bf6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第十七条（节选）　采取每户派代表选举方式的，居民选举委员会应当在选举前组织每户推选一名有选举权的居民作为代表进行登记。
条件义务
-/
def check_844369fb9bf6_17 : Clause := .duty "采取每户派代表选举方式的" "居民选举委员会" "在选举前组织每户推选一名有选举权的居民作为代表进行登记"
theorem rule_844369fb9bf6_17 (f : Key → Fact) :
    evaluate check_844369fb9bf6_17 f = .opposed ↔ Opposed check_844369fb9bf6_17 f :=
  opposed_iff _ _
example : probes check_844369fb9bf6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第十八条（节选）　采取居民代表选举方式的，居民选举委员会应当在选举前对推选的新一届居民代表进行登记。
条件义务
-/
def check_844369fb9bf6_18 : Clause := .duty "采取居民代表选举方式的" "居民选举委员会" "在选举前对推选的新一届居民代表进行登记"
theorem rule_844369fb9bf6_18 (f : Key → Fact) :
    evaluate check_844369fb9bf6_18 f = .opposed ↔ Opposed check_844369fb9bf6_18 f :=
  opposed_iff _ _
example : probes check_844369fb9bf6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第六十二条（节选）　参与平安建设志愿服务活动受到恐吓威胁、滋事骚扰、攻击辱骂、财产损失以及其他伤害的，公安机关应当依法处理。
条件义务
-/
def check_977271dc10d2_62 : Clause := .duty "参与平安建设志愿服务活动受到恐吓威胁、滋事骚扰、攻击辱骂、财产损失以及其他伤害的" "公安机关" "依法处理"
theorem rule_977271dc10d2_62 (f : Key → Fact) :
    evaluate check_977271dc10d2_62 f = .opposed ↔ Opposed check_977271dc10d2_62 f :=
  opposed_iff _ _
example : probes check_977271dc10d2_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第十条（节选）　广告中涉及专利产品或者专利方法的，应当标明专利号和专利种类。
条件义务
-/
def check_78669e779933_10 : Clause := .duty "广告中涉及专利产品或者专利方法的" "" "标明专利号和专利种类"
theorem rule_78669e779933_10 (f : Key → Fact) :
    evaluate check_78669e779933_10 f = .opposed ↔ Opposed check_78669e779933_10 f :=
  opposed_iff _ _
example : probes check_78669e779933_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第二十七条（节选）　通过程序化购买方式发布互联网广告的，应当在广告展示页面中标明广告发布者名称。
条件义务
-/
def check_78669e779933_27 : Clause := .duty "通过程序化购买方式发布互联网广告的" "" "在广告展示页面中标明广告发布者名称"
theorem rule_78669e779933_27 (f : Key → Fact) :
    evaluate check_78669e779933_27 f = .opposed ↔ Opposed check_78669e779933_27 f :=
  opposed_iff _ _
example : probes check_78669e779933_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第三十四条（节选）　市场监督管理部门要求提供有关证明文件的，有关单位和个人应当及时提供。
条件义务
-/
def check_78669e779933_34 : Clause := .duty "市场监督管理部门要求提供有关证明文件的" "有关单位和个人" "及时提供"
theorem rule_78669e779933_34 (f : Key → Fact) :
    evaluate check_78669e779933_34 f = .opposed ↔ Opposed check_78669e779933_34 f :=
  opposed_iff _ _
example : probes check_78669e779933_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第九条（节选）　确需变更的，应当事先报经原审批机关批准。
条件义务
-/
def check_f2d1f22e0c42_9 : Clause := .duty "确需变更的" "" "事先报经原审批机关批准"
theorem rule_f2d1f22e0c42_9 (f : Key → Fact) :
    evaluate check_f2d1f22e0c42_9 f = .opposed ↔ Opposed check_f2d1f22e0c42_9 f :=
  opposed_iff _ _
example : probes check_f2d1f22e0c42_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第二十九条（节选）　利用互联网等信息网络传播广播电视节目的，应当取得信息网络传播视听节目许可证。
条件义务
-/
def check_f2d1f22e0c42_29 : Clause := .duty "利用互联网等信息网络传播广播电视节目的" "" "取得信息网络传播视听节目许可证"
theorem rule_f2d1f22e0c42_29 (f : Key → Fact) :
    evaluate check_f2d1f22e0c42_29 f = .opposed ↔ Opposed check_f2d1f22e0c42_29 f :=
  opposed_iff _ _
example : probes check_f2d1f22e0c42_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第十条（节选）　使用农膜的企业、农民专业合作社等农业生产经营组织应当建立规范的农膜使用台账，并至少保存两年。
并列义务
-/
def check_ca489e241d4b_10 : Clause := .both "使用农膜的企业、农民专业合作社等农业生产经营组织" "建立规范的农膜使用台账" "至少保存两年"
theorem rule_ca489e241d4b_10 (f : Key → Fact) :
    evaluate check_ca489e241d4b_10 f = .opposed ↔ Opposed check_ca489e241d4b_10 f :=
  opposed_iff _ _
example : probes check_ca489e241d4b_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第七条（节选）　建设工程勘察、设计单位设立的分支机构未单独取得资质证书的，不得以分支机构名义承揽建设工程勘察设计业务、收取费用、对外报审、发送勘察设计文件。
条件禁止
-/
def check_87475d177329_7 : Clause := .ban "建设工程勘察、设计单位设立的分支机构未单独取得资质证书的" "" "以分支机构名义承揽建设工程勘察设计业务、收取费用、对外报审、发送勘察设计文件"
theorem rule_87475d177329_7 (f : Key → Fact) :
    evaluate check_87475d177329_7 f = .opposed ↔ Opposed check_87475d177329_7 f :=
  opposed_iff _ _
example : probes check_87475d177329_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第十四条（节选）　建设工程勘察、设计单位应当按照规定向人民政府住房城乡建设行政主管部门报送统计报表，并向资质许可机关提供真实、准确、完整的企业信用档案信息。
并列义务
-/
def check_87475d177329_14 : Clause := .both "建设工程勘察、设计单位" "按照规定向人民政府住房城乡建设行政主管部门报送统计报表" "向资质许可机关提供真实、准确、完整的企业信用档案信息"
theorem rule_87475d177329_14 (f : Key → Fact) :
    evaluate check_87475d177329_14 f = .opposed ↔ Opposed check_87475d177329_14 f :=
  opposed_iff _ _
example : probes check_87475d177329_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第二十三条（节选）　建设工程施工可能对毗邻建筑物、构筑物和地下管线等造成损害的，施工单位应当采取专项保护措施。
条件义务
-/
def check_40eb5e28222a_23 : Clause := .duty "建设工程施工可能对毗邻建筑物、构筑物和地下管线等造成损害的" "施工单位" "采取专项保护措施"
theorem rule_40eb5e28222a_23 (f : Key → Fact) :
    evaluate check_40eb5e28222a_23 f = .opposed ↔ Opposed check_40eb5e28222a_23 f :=
  opposed_iff _ _
example : probes check_40eb5e28222a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第二十一条（节选）　建设单位应当有满足施工所需的资金安排，并向施工单位提供工程款支付担保。
并列义务
-/
def check_e2086a87a87f_21 : Clause := .both "建设单位" "有满足施工所需的资金安排" "向施工单位提供工程款支付担保"
theorem rule_e2086a87a87f_21 (f : Key → Fact) :
    evaluate check_e2086a87a87f_21 f = .opposed ↔ Opposed check_e2086a87a87f_21 f :=
  opposed_iff _ _
example : probes check_e2086a87a87f_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第七条（节选）　对投诉、举报经审查符合立案条件的，应当依照法定程序立案。
条件义务
-/
def check_92de523f6f46_7 : Clause := .duty "对投诉、举报经审查符合立案条件的" "" "依照法定程序立案"
theorem rule_92de523f6f46_7 (f : Key → Fact) :
    evaluate check_92de523f6f46_7 f = .opposed ↔ Opposed check_92de523f6f46_7 f :=
  opposed_iff _ _
example : probes check_92de523f6f46_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第十六条（节选）　采取先行登记保存证据措施的，应当填写先行登记保存证据通知书。
条件义务
-/
def check_92de523f6f46_16 : Clause := .duty "采取先行登记保存证据措施的" "" "填写先行登记保存证据通知书"
theorem rule_92de523f6f46_16 (f : Key → Fact) :
    evaluate check_92de523f6f46_16 f = .opposed ↔ Opposed check_92de523f6f46_16 f :=
  opposed_iff _ _
example : probes check_92de523f6f46_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第十八条（节选）　当事人提出的事实、理由成立的，应当采纳。
条件义务
-/
def check_92de523f6f46_18 : Clause := .duty "当事人提出的事实、理由成立的" "" "采纳"
theorem rule_92de523f6f46_18 (f : Key → Fact) :
    evaluate check_92de523f6f46_18 f = .opposed ↔ Opposed check_92de523f6f46_18 f :=
  opposed_iff _ _
example : probes check_92de523f6f46_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第十五条（节选）　开发区名称、区位、面积等需要调整的，应当按照设立程序报请批准。
条件义务
-/
def check_a2f21c192f35_15 : Clause := .duty "开发区名称、区位、面积等需要调整的" "" "按照设立程序报请批准"
theorem rule_a2f21c192f35_15 (f : Key → Fact) :
    evaluate check_a2f21c192f35_15 f = .opposed ↔ Opposed check_a2f21c192f35_15 f :=
  opposed_iff _ _
example : probes check_a2f21c192f35_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第十七条（节选）　新建、扩建和改建项目涉及淘汰名录所列技术、工艺、设备、材料和产品的，有关部门不得批准和办理相关手续。
条件禁止
-/
def check_4a43c0af6082_17 : Clause := .ban "新建、扩建和改建项目涉及淘汰名录所列技术、工艺、设备、材料和产品的" "有关部门" "批准和办理相关手续"
theorem rule_4a43c0af6082_17 (f : Key → Fact) :
    evaluate check_4a43c0af6082_17 f = .opposed ↔ Opposed check_4a43c0af6082_17 f :=
  opposed_iff _ _
example : probes check_4a43c0af6082_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第五十七条（节选）　使用财政性资金进行采购的，应当优先采购节能、节水、节材和有利于保护环境的产品及再生产品。
条件义务
-/
def check_4a43c0af6082_57 : Clause := .duty "使用财政性资金进行采购的" "" "优先采购节能、节水、节材和有利于保护环境的产品及再生产品"
theorem rule_4a43c0af6082_57 (f : Key → Fact) :
    evaluate check_4a43c0af6082_57 f = .opposed ↔ Opposed check_4a43c0af6082_57 f :=
  opposed_iff _ _
example : probes check_4a43c0af6082_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第十八条（节选）　当事人在技术合同中约定了保密义务的，技术合同登记机构应当对有关经营信息和技术信息采取保密措施。
条件义务
-/
def check_ee87960ac23f_18 : Clause := .duty "当事人在技术合同中约定了保密义务的" "技术合同登记机构" "对有关经营信息和技术信息采取保密措施"
theorem rule_ee87960ac23f_18 (f : Key → Fact) :
    evaluate check_ee87960ac23f_18 f = .opposed ↔ Opposed check_ee87960ac23f_18 f :=
  opposed_iff _ _
example : probes check_ee87960ac23f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第六条（节选）　公共资源交易平台运行服务机构提供公共服务确需收费的，不得以营利为目的。
条件禁止
-/
def check_bbe0c75b8c95_6 : Clause := .ban "公共资源交易平台运行服务机构提供公共服务确需收费的" "" "以营利为目的"
theorem rule_bbe0c75b8c95_6 (f : Key → Fact) :
    evaluate check_bbe0c75b8c95_6 f = .opposed ↔ Opposed check_bbe0c75b8c95_6 f :=
  opposed_iff _ _
example : probes check_bbe0c75b8c95_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第七条（节选）　具备条件的，应当进行电子招标投标。
条件义务
-/
def check_bbe0c75b8c95_7 : Clause := .duty "具备条件的" "" "进行电子招标投标"
theorem rule_bbe0c75b8c95_7 (f : Key → Fact) :
    evaluate check_bbe0c75b8c95_7 f = .opposed ↔ Opposed check_bbe0c75b8c95_7 f :=
  opposed_iff _ _
example : probes check_bbe0c75b8c95_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第十五条（节选）　招标人采用资格预审方式招标的，应当按照资格预审文件载明的条件、标准和方法对资格预审申请人进行资格审查。
条件义务
-/
def check_bbe0c75b8c95_15 : Clause := .duty "招标人采用资格预审方式招标的" "" "按照资格预审文件载明的条件、标准和方法对资格预审申请人进行资格审查"
theorem rule_bbe0c75b8c95_15 (f : Key → Fact) :
    evaluate check_bbe0c75b8c95_15 f = .opposed ↔ Opposed check_bbe0c75b8c95_15 f :=
  opposed_iff _ _
example : probes check_bbe0c75b8c95_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第十九条（节选）　投标文件逾期送达或者未送达到指定地点、未按照招标文件要求密封以及提交投标文件的申请人未通过资格预审的，招标人或者招标代理机构应当拒收相应的投标文件。
条件义务
-/
def check_bbe0c75b8c95_19 : Clause := .duty "投标文件逾期送达或者未送达到指定地点、未按照招标文件要求密封以及提交投标文件的申请人未通过资格预审的" "招标人或者招标代理机构" "拒收相应的投标文件"
theorem rule_bbe0c75b8c95_19 (f : Key → Fact) :
    evaluate check_bbe0c75b8c95_19 f = .opposed ↔ Opposed check_bbe0c75b8c95_19 f :=
  opposed_iff _ _
example : probes check_bbe0c75b8c95_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第二十三条（节选）　投标少于3个的，不得开标。
条件禁止
-/
def check_bbe0c75b8c95_23 : Clause := .ban "投标少于3个的" "" "开标"
theorem rule_bbe0c75b8c95_23 (f : Key → Fact) :
    evaluate check_bbe0c75b8c95_23 f = .opposed ↔ Opposed check_bbe0c75b8c95_23 f :=
  opposed_iff _ _
example : probes check_bbe0c75b8c95_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第二十一条（节选）　国有文物收藏单位未达到安全防护条件的，不得展览展示文物。
条件禁止
-/
def check_a7cee6142817_21 : Clause := .ban "国有文物收藏单位未达到安全防护条件的" "" "展览展示文物"
theorem rule_a7cee6142817_21 (f : Key → Fact) :
    evaluate check_a7cee6142817_21 f = .opposed ↔ Opposed check_a7cee6142817_21 f :=
  opposed_iff _ _
example : probes check_a7cee6142817_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第二十四条（节选）　调拨国有馆藏一级文物的，应当依法报国务院文物行政部门备案。
条件义务
-/
def check_a7cee6142817_24 : Clause := .duty "调拨国有馆藏一级文物的" "" "依法报国务院文物行政部门备案"
theorem rule_a7cee6142817_24 (f : Key → Fact) :
    evaluate check_a7cee6142817_24 f = .opposed ↔ Opposed check_a7cee6142817_24 f :=
  opposed_iff _ _
example : probes check_a7cee6142817_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第二十五条（节选）　非国有文物收藏单位和其他单位举办展览需借用国有馆藏文物的，出借单位应当依法履行审批程序。
条件义务
-/
def check_a7cee6142817_25 : Clause := .duty "非国有文物收藏单位和其他单位举办展览需借用国有馆藏文物的" "出借单位" "依法履行审批程序"
theorem rule_a7cee6142817_25 (f : Key → Fact) :
    evaluate check_a7cee6142817_25 f = .opposed ↔ Opposed check_a7cee6142817_25 f :=
  opposed_iff _ _
example : probes check_a7cee6142817_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第二十六条（节选）　修复、复制、拓印馆藏文物的，应当遵守文物保护相关法律法规和技术规范。
条件义务
-/
def check_a7cee6142817_26 : Clause := .duty "修复、复制、拓印馆藏文物的" "" "遵守文物保护相关法律法规和技术规范"
theorem rule_a7cee6142817_26 (f : Key → Fact) :
    evaluate check_a7cee6142817_26 f = .opposed ↔ Opposed check_a7cee6142817_26 f :=
  opposed_iff _ _
example : probes check_a7cee6142817_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第五十一条（节选）　旅游经营者及旅游从业人员租用客运车辆、船舶的，应当选择具有相应资质的运输企业和已投保法定强制保险及经安全技术检验合格的车辆、船舶。
条件义务
-/
def check_00a1e21648f1_51 : Clause := .duty "旅游经营者及旅游从业人员租用客运车辆、船舶的" "" "选择具有相应资质的运输企业和已投保法定强制保险及经安全技术检验合格的车辆、船舶"
theorem rule_00a1e21648f1_51 (f : Key → Fact) :
    evaluate check_00a1e21648f1_51 f = .opposed ↔ Opposed check_00a1e21648f1_51 f :=
  opposed_iff _ _
example : probes check_00a1e21648f1_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第五十二条（节选）　不符合安全标准的，不得投入使用。
条件禁止
-/
def check_00a1e21648f1_52 : Clause := .ban "不符合安全标准的" "" "投入使用"
theorem rule_00a1e21648f1_52 (f : Key → Fact) :
    evaluate check_00a1e21648f1_52 f = .opposed ↔ Opposed check_00a1e21648f1_52 f :=
  opposed_iff _ _
example : probes check_00a1e21648f1_52 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第六十四条（节选）　景区（点）内的核心游览项目因故暂停向旅游者开放或者停止提供服务的，应当公示并相应减少收费。
条件义务
-/
def check_00a1e21648f1_64 : Clause := .duty "景区（点）内的核心游览项目因故暂停向旅游者开放或者停止提供服务的" "" "公示并相应减少收费"
theorem rule_00a1e21648f1_64 (f : Key → Fact) :
    evaluate check_00a1e21648f1_64 f = .opposed ↔ Opposed check_00a1e21648f1_64 f :=
  opposed_iff _ _
example : probes check_00a1e21648f1_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第十二条（节选）　村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的，应当退出村民选举委员会。
条件义务
-/
def check_6171613955d9_12 : Clause := .duty "村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的" "" "退出村民选举委员会"
theorem rule_6171613955d9_12 (f : Key → Fact) :
    evaluate check_6171613955d9_12 f = .opposed ↔ Opposed check_6171613955d9_12 f :=
  opposed_iff _ _
example : probes check_6171613955d9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第二十六条（节选）　省内调运的，调出单位和个人应当向当地林业有害生物防治检疫机构申请检疫。
条件义务
-/
def check_633c78c6f876_26 : Clause := .duty "省内调运的" "调出单位和个人" "向当地林业有害生物防治检疫机构申请检疫"
theorem rule_633c78c6f876_26 (f : Key → Fact) :
    evaluate check_633c78c6f876_26 f = .opposed ↔ Opposed check_633c78c6f876_26 f :=
  opposed_iff _ _
example : probes check_633c78c6f876_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第十一条（节选）　单位和个人因林业主管部门为选育林木良种建立测定林、试验林、优树收集区、基因库等而减少经济收入的，批准建立的林业主管部门应当按照国家有关规定给予经济补偿。
条件义务
-/
def check_72699bfb0296_11 : Clause := .duty "单位和个人因林业主管部门为选育林木良种建立测定林、试验林、优树收集区、基因库等而减少经济收入的" "批准建立的林业主管部门" "按照国家有关规定给予经济补偿"
theorem rule_72699bfb0296_11 (f : Key → Fact) :
    evaluate check_72699bfb0296_11 f = .opposed ↔ Opposed check_72699bfb0296_11 f :=
  opposed_iff _ _
example : probes check_72699bfb0296_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第二十四条（节选）　因科研等特殊情况需要采集或者采伐的，应当依法审批。
条件义务
-/
def check_72699bfb0296_24 : Clause := .duty "因科研等特殊情况需要采集或者采伐的" "" "依法审批"
theorem rule_72699bfb0296_24 (f : Key → Fact) :
    evaluate check_72699bfb0296_24 f = .opposed ↔ Opposed check_72699bfb0296_24 f :=
  opposed_iff _ _
example : probes check_72699bfb0296_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第十二条（节选）　未组建标准化技术委员会的，应当成立专家组承担标准的起草、技术审查工作。
条件义务
-/
def check_b3cc62ac21d0_12 : Clause := .duty "未组建标准化技术委员会的" "" "成立专家组承担标准的起草、技术审查工作"
theorem rule_b3cc62ac21d0_12 (f : Key → Fact) :
    evaluate check_b3cc62ac21d0_12 f = .opposed ↔ Opposed check_b3cc62ac21d0_12 f :=
  opposed_iff _ _
example : probes check_b3cc62ac21d0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第三十条（节选）　复审结论为修订地方标准的，应当按照规定的制定程序予以修订。
条件义务
-/
def check_b3cc62ac21d0_30 : Clause := .duty "复审结论为修订地方标准的" "" "按照规定的制定程序予以修订"
theorem rule_b3cc62ac21d0_30 (f : Key → Fact) :
    evaluate check_b3cc62ac21d0_30 f = .opposed ↔ Opposed check_b3cc62ac21d0_30 f :=
  opposed_iff _ _
example : probes check_b3cc62ac21d0_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第二十五条（节选）　机关、团体、企业事业单位和其他组织应当收集保管本单位编印、出版的志书、年鉴、大事记等资料，并送同级综合档案馆保存。
并列义务
-/
def check_bc9a48e43f00_25 : Clause := .both "机关、团体、企业事业单位和其他组织" "收集保管本单位编印、出版的志书、年鉴、大事记等资料" "送同级综合档案馆保存"
theorem rule_bc9a48e43f00_25 (f : Key → Fact) :
    evaluate check_bc9a48e43f00_25 f = .opposed ↔ Opposed check_bc9a48e43f00_25 f :=
  opposed_iff _ _
example : probes check_bc9a48e43f00_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第三十条（节选）　需要向外国组织或者外国人赠送、交换、出卖其复制件的，应当依法办理审批手续。
条件义务
-/
def check_bc9a48e43f00_30 : Clause := .duty "需要向外国组织或者外国人赠送、交换、出卖其复制件的" "" "依法办理审批手续"
theorem rule_bc9a48e43f00_30 (f : Key → Fact) :
    evaluate check_bc9a48e43f00_30 f = .opposed ↔ Opposed check_bc9a48e43f00_30 f :=
  opposed_iff _ _
example : probes check_bc9a48e43f00_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第四十四条（节选）　残疾人组织对残疾人通过诉讼维护其合法权益需要帮助的，应当给予支持。
条件义务
-/
def check_f9605f80d088_44 : Clause := .duty "残疾人组织对残疾人通过诉讼维护其合法权益需要帮助的" "" "给予支持"
theorem rule_f9605f80d088_44 (f : Key → Fact) :
    evaluate check_f9605f80d088_44 f = .opposed ↔ Opposed check_f9605f80d088_44 f :=
  opposed_iff _ _
example : probes check_f9605f80d088_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第二十八条（节选）　因特殊情况需要减少、免除或者调整当年训练任务的，应当报经省人民政府和省军区批准。
条件义务
-/
def check_42a50e4b00ba_28 : Clause := .duty "因特殊情况需要减少、免除或者调整当年训练任务的" "" "报经省人民政府和省军区批准"
theorem rule_42a50e4b00ba_28 (f : Key → Fact) :
    evaluate check_42a50e4b00ba_28 f = .opposed ↔ Opposed check_42a50e4b00ba_28 f :=
  opposed_iff _ _
example : probes check_42a50e4b00ba_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第十二条（节选）　经批准的规划需要修改的，应当按照规划编制程序报原批准机关批准。
条件义务
-/
def check_bf5fd5d5fa35_12 : Clause := .duty "经批准的规划需要修改的" "" "按照规划编制程序报原批准机关批准"
theorem rule_bf5fd5d5fa35_12 (f : Key → Fact) :
    evaluate check_bf5fd5d5fa35_12 f = .opposed ↔ Opposed check_bf5fd5d5fa35_12 f :=
  opposed_iff _ _
example : probes check_bf5fd5d5fa35_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第三十一条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当进行治理。
条件义务
-/
def check_bf5fd5d5fa35_31 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "进行治理"
theorem rule_bf5fd5d5fa35_31 (f : Key → Fact) :
    evaluate check_bf5fd5d5fa35_31 f = .opposed ↔ Opposed check_bf5fd5d5fa35_31 f :=
  opposed_iff _ _
example : probes check_bf5fd5d5fa35_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第三十五条（节选）　单位和个人承包治理水土流失、投资参与水土保持工程建设的，县级以上人民政府及有关部门应当在水土流失治理补助资金、防治技术等方面予以扶持。
条件义务
-/
def check_bf5fd5d5fa35_35 : Clause := .duty "单位和个人承包治理水土流失、投资参与水土保持工程建设的" "县级以上人民政府及有关部门" "在水土流失治理补助资金、防治技术等方面予以扶持"
theorem rule_bf5fd5d5fa35_35 (f : Key → Fact) :
    evaluate check_bf5fd5d5fa35_35 f = .opposed ↔ Opposed check_bf5fd5d5fa35_35 f :=
  opposed_iff _ _
example : probes check_bf5fd5d5fa35_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第五条（节选）　省、市（州）人民政府交通运输主管部门应当认定本行政区域内通航水域，并向社会公布。
并列义务
-/
def check_644bd831af48_5 : Clause := .both "省、市（州）人民政府交通运输主管部门" "认定本行政区域内通航水域" "向社会公布"
theorem rule_644bd831af48_5 (f : Key → Fact) :
    evaluate check_644bd831af48_5 f = .opposed ↔ Opposed check_644bd831af48_5 f :=
  opposed_iff _ _
example : probes check_644bd831af48_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第三十三条（节选）　船舶、浮动设施对交通安全、畅通造成严重影响或者危害的，县级以上人民政府交通运输主管部门及其所属的机构应当采取必要措施紧急予以处置。
条件义务
-/
def check_644bd831af48_33 : Clause := .duty "船舶、浮动设施对交通安全、畅通造成严重影响或者危害的" "县级以上人民政府交通运输主管部门及其所属的机构" "采取必要措施紧急予以处置"
theorem rule_644bd831af48_33 (f : Key → Fact) :
    evaluate check_644bd831af48_33 f = .opposed ↔ Opposed check_644bd831af48_33 f :=
  opposed_iff _ _
example : probes check_644bd831af48_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第十九条（节选）　人民法院、人民检察院、公安机关依法通知法律援助机构指派律师提供法律援助的，应当为法律援助机构和律师预留必要的工作时间。
条件义务
-/
def check_a6b504e9dcdb_19 : Clause := .duty "人民法院、人民检察院、公安机关依法通知法律援助机构指派律师提供法律援助的" "" "为法律援助机构和律师预留必要的工作时间"
theorem rule_a6b504e9dcdb_19 (f : Key → Fact) :
    evaluate check_a6b504e9dcdb_19 f = .opposed ↔ Opposed check_a6b504e9dcdb_19 f :=
  opposed_iff _ _
example : probes check_a6b504e9dcdb_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第二十五条（节选）　省人民政府自然资源主管部门应当及时编制测绘成果目录，并向社会公布。
并列义务
-/
def check_7426b1d4b6c0_25 : Clause := .both "省人民政府自然资源主管部门" "及时编制测绘成果目录" "向社会公布"
theorem rule_7426b1d4b6c0_25 (f : Key → Fact) :
    evaluate check_7426b1d4b6c0_25 f = .opposed ↔ Opposed check_7426b1d4b6c0_25 f :=
  opposed_iff _ _
example : probes check_7426b1d4b6c0_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第三十三条（节选）　使用无人驾驶航空器进行测绘航空摄影的，应当遵守国家无人驾驶航空器管理和航空飞行管制的有关规定。
条件义务
-/
def check_7426b1d4b6c0_33 : Clause := .duty "使用无人驾驶航空器进行测绘航空摄影的" "" "遵守国家无人驾驶航空器管理和航空飞行管制的有关规定"
theorem rule_7426b1d4b6c0_33 (f : Key → Fact) :
    evaluate check_7426b1d4b6c0_33 f = .opposed ↔ Opposed check_7426b1d4b6c0_33 f :=
  opposed_iff _ _
example : probes check_7426b1d4b6c0_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第三十六条（节选）　地理信息生产、利用单位和互联网地图服务提供者收集、使用用户个人信息的，应当遵守法律、行政法规关于个人信息保护的规定。
条件义务
-/
def check_7426b1d4b6c0_36 : Clause := .duty "地理信息生产、利用单位和互联网地图服务提供者收集、使用用户个人信息的" "" "遵守法律、行政法规关于个人信息保护的规定"
theorem rule_7426b1d4b6c0_36 (f : Key → Fact) :
    evaluate check_7426b1d4b6c0_36 f = .opposed ↔ Opposed check_7426b1d4b6c0_36 f :=
  opposed_iff _ _
example : probes check_7426b1d4b6c0_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第二十四条（节选）　代理经销进口商品的，应当在商品上标明代理商的名称、地址和商品的中文标识。
条件义务
-/
def check_f0d85173c229_24 : Clause := .duty "代理经销进口商品的" "" "在商品上标明代理商的名称、地址和商品的中文标识"
theorem rule_f0d85173c229_24 (f : Key → Fact) :
    evaluate check_f0d85173c229_24 f = .opposed ↔ Opposed check_f0d85173c229_24 f :=
  opposed_iff _ _
example : probes check_f0d85173c229_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第三十一条（节选）　检查、维护设备影响消费者正常使用的，应当至少提前三日告知消费者。
条件义务
-/
def check_f0d85173c229_31 : Clause := .duty "检查、维护设备影响消费者正常使用的" "" "至少提前三日告知消费者"
theorem rule_f0d85173c229_31 (f : Key → Fact) :
    evaluate check_f0d85173c229_31 f = .opposed ↔ Opposed check_f0d85173c229_31 f :=
  opposed_iff _ _
example : probes check_f0d85173c229_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第三十六条（节选）　经营者以预收款方式提供商品或者服务的，应当按照约定提供。
条件义务
-/
def check_f0d85173c229_36 : Clause := .duty "经营者以预收款方式提供商品或者服务的" "" "按照约定提供"
theorem rule_f0d85173c229_36 (f : Key → Fact) :
    evaluate check_f0d85173c229_36 f = .opposed ↔ Opposed check_f0d85173c229_36 f :=
  opposed_iff _ _
example : probes check_f0d85173c229_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第四十三条（节选）　不具备国家规定资质或者资格的，不得从事医疗美容服务。
条件禁止
-/
def check_f0d85173c229_43 : Clause := .ban "不具备国家规定资质或者资格的" "" "从事医疗美容服务"
theorem rule_f0d85173c229_43 (f : Key → Fact) :
    evaluate check_f0d85173c229_43 f = .opposed ↔ Opposed check_f0d85173c229_43 f :=
  opposed_iff _ _
example : probes check_f0d85173c229_43 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第四十四条（节选）　经营者提供的服务不符合约定要求的，应当按照约定的保价额赔偿消费者损失。
条件义务
-/
def check_f0d85173c229_44 : Clause := .duty "经营者提供的服务不符合约定要求的" "" "按照约定的保价额赔偿消费者损失"
theorem rule_f0d85173c229_44 (f : Key → Fact) :
    evaluate check_f0d85173c229_44 f = .opposed ↔ Opposed check_f0d85173c229_44 f :=
  opposed_iff _ _
example : probes check_f0d85173c229_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第二十条（节选）　消防安全评估不合格的，应当采取有效措施消除消防安全隐患。
条件义务
-/
def check_94c68ecf1065_20 : Clause := .duty "消防安全评估不合格的" "" "采取有效措施消除消防安全隐患"
theorem rule_94c68ecf1065_20 (f : Key → Fact) :
    evaluate check_94c68ecf1065_20 f = .opposed ↔ Opposed check_94c68ecf1065_20 f :=
  opposed_iff _ _
example : probes check_94c68ecf1065_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第二十五条（节选）　城乡消防安全布局不符合消防安全要求的，应当及时调整、完善。
条件义务
-/
def check_94c68ecf1065_25 : Clause := .duty "城乡消防安全布局不符合消防安全要求的" "" "及时调整、完善"
theorem rule_94c68ecf1065_25 (f : Key → Fact) :
    evaluate check_94c68ecf1065_25 f = .opposed ↔ Opposed check_94c68ecf1065_25 f :=
  opposed_iff _ _
example : probes check_94c68ecf1065_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第三十二条（节选）　生产、储存、经营其他物品的场所与居住场所设置在同一建筑物内的，应当符合国家工程建设消防技术标准。
条件义务
-/
def check_94c68ecf1065_32 : Clause := .duty "生产、储存、经营其他物品的场所与居住场所设置在同一建筑物内的" "" "符合国家工程建设消防技术标准"
theorem rule_94c68ecf1065_32 (f : Key → Fact) :
    evaluate check_94c68ecf1065_32 f = .opposed ↔ Opposed check_94c68ecf1065_32 f :=
  opposed_iff _ _
example : probes check_94c68ecf1065_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文节选
第九条（节选）　未取得清真食品标志牌的，不得生产、加工、经营清真食品。
条件禁止
-/
def check_feaacc421ac2_9 : Clause := .ban "未取得清真食品标志牌的" "" "生产、加工、经营清真食品"
theorem rule_feaacc421ac2_9 (f : Key → Fact) :
    evaluate check_feaacc421ac2_9 f = .opposed ↔ Opposed check_feaacc421ac2_9 f :=
  opposed_iff _ _
example : probes check_feaacc421ac2_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文节选
第六条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
条件义务
-/
def check_a0dd52356138_6 : Clause := .duty "对难以判明是否是未成年人的" "" "要求其出示身份证件"
theorem rule_a0dd52356138_6 (f : Key → Fact) :
    evaluate check_a0dd52356138_6 f = .opposed ↔ Opposed check_a0dd52356138_6 f :=
  opposed_iff _ _
example : probes check_a0dd52356138_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第三十九条（节选）　未按时送交的，燃气经营者应当通知燃气用户。
条件义务
-/
def check_35cd305b4b5f_39 : Clause := .duty "未按时送交的" "燃气经营者" "通知燃气用户"
theorem rule_35cd305b4b5f_39 (f : Key → Fact) :
    evaluate check_35cd305b4b5f_39 f = .opposed ↔ Opposed check_35cd305b4b5f_39 f :=
  opposed_iff _ _
example : probes check_35cd305b4b5f_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
