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

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第十六条（节选）　未经审查批准，不得发布。
批准或同意等前提
-/
def check_6d8b49744c72_16 : Clause := .ban "未经审查批准" "" "发布"
theorem rule_6d8b49744c72_16 (f : Key → Fact) :
    evaluate check_6d8b49744c72_16 f = .opposed ↔ Opposed check_6d8b49744c72_16 f :=
  opposed_iff _ _
example : probes check_6d8b49744c72_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第五十一条（节选）　县级以上人民政府及有关部门在制定市场准入、产业发展、招标投标、政府采购、资质标准等涉及中小企业经济活动的政策措施时，应当听取相关中小企业和行业协会、商会的意见。
阶段义务
-/
def check_b953d58365b5_51 : Clause := .duty "县级以上人民政府及有关部门在制定市场准入、产业发展、招标投标、政府采购、资质标准等涉及中小企业经济活动的政策措施时" "" "听取相关中小企业和行业协会、商会的意见"
theorem rule_b953d58365b5_51 (f : Key → Fact) :
    evaluate check_b953d58365b5_51 f = .opposed ↔ Opposed check_b953d58365b5_51 f :=
  opposed_iff _ _
example : probes check_b953d58365b5_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第十条（节选）　建设单位在编制工程招标文件时，应当依法对施工单位安全生产的条件、信用、费用管理和保障措施等提出明确要求。
阶段义务
-/
def check_27bf1934bd0d_10 : Clause := .duty "建设单位在编制工程招标文件时" "" "依法对施工单位安全生产的条件、信用、费用管理和保障措施等提出明确要求"
theorem rule_27bf1934bd0d_10 (f : Key → Fact) :
    evaluate check_27bf1934bd0d_10 f = .opposed ↔ Opposed check_27bf1934bd0d_10 f :=
  opposed_iff _ _
example : probes check_27bf1934bd0d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第十二条（节选）　施工过程中，建设单位应当按照省、设区的市交通工程质量安全监督机构或者县级人民政府交通运输主管部门的要求报告工程的质量与安全生产情况。
阶段义务
-/
def check_27bf1934bd0d_12 : Clause := .duty "施工过程中" "建设单位" "按照省、设区的市交通工程质量安全监督机构或者县级人民政府交通运输主管部门的要求报告工程的质量与安全生产情况"
theorem rule_27bf1934bd0d_12 (f : Key → Fact) :
    evaluate check_27bf1934bd0d_12 f = .opposed ↔ Opposed check_27bf1934bd0d_12 f :=
  opposed_iff _ _
example : probes check_27bf1934bd0d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第十三条（节选）　工程交工验收时，建设单位应当对施工单位、监理单位的工程质量与安全生产管理情况、合同执行情况进行评价。
阶段义务
-/
def check_27bf1934bd0d_13 : Clause := .duty "工程交工验收时" "建设单位" "对施工单位、监理单位的工程质量与安全生产管理情况、合同执行情况进行评价"
theorem rule_27bf1934bd0d_13 (f : Key → Fact) :
    evaluate check_27bf1934bd0d_13 f = .opposed ↔ Opposed check_27bf1934bd0d_13 f :=
  opposed_iff _ _
example : probes check_27bf1934bd0d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第七条（节选）　常务委员会举行会议时，常务委员会组成人员必须出席。
阶段义务
-/
def check_5b9d75f7c1e4_7 : Clause := .duty "常务委员会举行会议时" "常务委员会组成人员" "出席"
theorem rule_5b9d75f7c1e4_7 (f : Key → Fact) :
    evaluate check_5b9d75f7c1e4_7 f = .opposed ↔ Opposed check_5b9d75f7c1e4_7 f :=
  opposed_iff _ _
example : probes check_5b9d75f7c1e4_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第二十一条（节选）　省人民政府、省高级人民法院、省人民检察院向常务委员会报告工作时，应当由省长、院长、检察长或者副省长、副院长、副检察长到会报告。
阶段义务
-/
def check_5b9d75f7c1e4_21 : Clause := .duty "省人民政府、省高级人民法院、省人民检察院向常务委员会报告工作时" "" "由省长、院长、检察长或者副省长、副院长、副检察长到会报告"
theorem rule_5b9d75f7c1e4_21 (f : Key → Fact) :
    evaluate check_5b9d75f7c1e4_21 f = .opposed ↔ Opposed check_5b9d75f7c1e4_21 f :=
  opposed_iff _ _
example : probes check_5b9d75f7c1e4_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第四十四条（节选）　传统村落经批准公布后，省人民政府住房和城乡建设主管部门应当会同有关部门对保护状况和保护发展规划编制及实施情况进行定期检查和跟踪监测。
阶段义务
-/
def check_ec49ceb88006_44 : Clause := .duty "传统村落经批准公布后" "省人民政府住房和城乡建设主管部门" "会同有关部门对保护状况和保护发展规划编制及实施情况进行定期检查和跟踪监测"
theorem rule_ec49ceb88006_44 (f : Key → Fact) :
    evaluate check_ec49ceb88006_44 f = .opposed ↔ Opposed check_ec49ceb88006_44 f :=
  opposed_iff _ _
example : probes check_ec49ceb88006_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第十九条（节选）　获奖人按股份、出资比例分红或者转让股权、出资比例时，应当按规定申报缴纳个人所得税。
阶段义务
-/
def check_496b06ea21d0_19 : Clause := .duty "获奖人按股份、出资比例分红或者转让股权、出资比例时" "" "按规定申报缴纳个人所得税"
theorem rule_496b06ea21d0_19 (f : Key → Fact) :
    evaluate check_496b06ea21d0_19 f = .opposed ↔ Opposed check_496b06ea21d0_19 f :=
  opposed_iff _ _
example : probes check_496b06ea21d0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省保护人民代表大会代表人身自由的规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920a9d7e8d243d
原文节选
第四条（节选）　对乡镇人民代表大会代表实施本规定第三条规定的刑事审判以及强制措施或者处罚时，执行机关应当立即书面报告乡镇人民代表大会。
阶段义务
-/
def check_884a6399b243_4 : Clause := .duty "对乡镇人民代表大会代表实施本规定第三条规定的刑事审判以及强制措施或者处罚时" "执行机关" "立即书面报告乡镇人民代表大会"
theorem rule_884a6399b243_4 (f : Key → Fact) :
    evaluate check_884a6399b243_4 f = .opposed ↔ Opposed check_884a6399b243_4 f :=
  opposed_iff _ _
example : probes check_884a6399b243_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第十二条（节选）　未经矿区所在地县级人民政府自然资源主管部门批准，矿山企业不得压覆保护性矿种矿床。
批准或同意等前提
-/
def check_8c0f1066c9fe_12 : Clause := .ban "未经矿区所在地县级人民政府自然资源主管部门批准" "矿山企业" "压覆保护性矿种矿床"
theorem rule_8c0f1066c9fe_12 (f : Key → Fact) :
    evaluate check_8c0f1066c9fe_12 f = .opposed ↔ Opposed check_8c0f1066c9fe_12 f :=
  opposed_iff _ _
example : probes check_8c0f1066c9fe_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第十三条（节选）　新建、改建、扩建公路施工期间，施工单位应当按照规定设置明显的施工标志、安全标志和相应的防护设施。
阶段义务
-/
def check_831da815302e_13 : Clause := .duty "新建、改建、扩建公路施工期间" "施工单位" "按照规定设置明显的施工标志、安全标志和相应的防护设施"
theorem rule_831da815302e_13 (f : Key → Fact) :
    evaluate check_831da815302e_13 f = .opposed ↔ Opposed check_831da815302e_13 f :=
  opposed_iff _ _
example : probes check_831da815302e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第三十六条（节选）　货运车辆经过超限超载动态检测技术监控区域时，不得采取超低速行驶、急刹车、多车辆并排、首尾紧随、停车或者偏离称重装置等方式逃避检测。
阶段禁止
-/
def check_831da815302e_36 : Clause := .ban "货运车辆经过超限超载动态检测技术监控区域时" "" "采取超低速行驶、急刹车、多车辆并排、首尾紧随、停车或者偏离称重装置等方式逃避检测"
theorem rule_831da815302e_36 (f : Key → Fact) :
    evaluate check_831da815302e_36 f = .opposed ↔ Opposed check_831da815302e_36 f :=
  opposed_iff _ _
example : probes check_831da815302e_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第十九条（节选）　检修结束后，应当及时清理路面。
阶段义务
-/
def check_ce5dd1c93fb7_19 : Clause := .duty "检修结束后" "" "及时清理路面"
theorem rule_ce5dd1c93fb7_19 (f : Key → Fact) :
    evaluate check_ce5dd1c93fb7_19 f = .opposed ↔ Opposed check_ce5dd1c93fb7_19 f :=
  opposed_iff _ _
example : probes check_ce5dd1c93fb7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第二十条（节选）　探亲期间，不得扣减军人配偶的工资、奖金和福利。
阶段禁止
-/
def check_e2edd1c806f3_20 : Clause := .ban "探亲期间" "" "扣减军人配偶的工资、奖金和福利"
theorem rule_e2edd1c806f3_20 (f : Key → Fact) :
    evaluate check_e2edd1c806f3_20 f = .opposed ↔ Opposed check_e2edd1c806f3_20 f :=
  opposed_iff _ _
example : probes check_e2edd1c806f3_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第二十九条（节选）　制定地方性法规、规章、规范性文件涉及军人军属权益时，应当征求有关军事机关和军人军属代表的意见和建议。
阶段义务
-/
def check_e2edd1c806f3_29 : Clause := .duty "制定地方性法规、规章、规范性文件涉及军人军属权益时" "" "征求有关军事机关和军人军属代表的意见和建议"
theorem rule_e2edd1c806f3_29 (f : Key → Fact) :
    evaluate check_e2edd1c806f3_29 f = .opposed ↔ Opposed check_e2edd1c806f3_29 f :=
  opposed_iff _ _
example : probes check_e2edd1c806f3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第四十条（节选）　未取得驾驶证或者驾驶证被依法吊销、暂扣期间，不得驾驶操作。
阶段禁止
-/
def check_da1a1e9ed21e_40 : Clause := .ban "未取得驾驶证或者驾驶证被依法吊销、暂扣期间" "" "驾驶操作"
theorem rule_da1a1e9ed21e_40 (f : Key → Fact) :
    evaluate check_da1a1e9ed21e_40 f = .opposed ↔ Opposed check_da1a1e9ed21e_40 f :=
  opposed_iff _ _
example : probes check_da1a1e9ed21e_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第十七条（节选）　渔业水域遭受突发性污染时，县级以上人民政府渔业主管部门应当及时向本级人民政府和上级人民政府渔业主管部门报告。
阶段义务
-/
def check_9daca2d18a89_17 : Clause := .duty "渔业水域遭受突发性污染时" "县级以上人民政府渔业主管部门" "及时向本级人民政府和上级人民政府渔业主管部门报告"
theorem rule_9daca2d18a89_17 (f : Key → Fact) :
    evaluate check_9daca2d18a89_17 f = .opposed ↔ Opposed check_9daca2d18a89_17 f :=
  opposed_iff _ _
example : probes check_9daca2d18a89_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第二十条（节选）　在合作社存续期间，不得将上述财产分配给成员。
阶段禁止
-/
def check_b3e0c991adfe_20 : Clause := .ban "在合作社存续期间" "" "将上述财产分配给成员"
theorem rule_b3e0c991adfe_20 (f : Key → Fact) :
    evaluate check_b3e0c991adfe_20 f = .opposed ↔ Opposed check_b3e0c991adfe_20 f :=
  opposed_iff _ _
example : probes check_b3e0c991adfe_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第二十条（节选）　政府公益性服务机构推介农业生产资料时，不得从中牟利。
阶段禁止
-/
def check_56059db365a8_20 : Clause := .ban "政府公益性服务机构推介农业生产资料时" "" "从中牟利"
theorem rule_56059db365a8_20 (f : Key → Fact) :
    evaluate check_56059db365a8_20 f = .opposed ↔ Opposed check_56059db365a8_20 f :=
  opposed_iff _ _
example : probes check_56059db365a8_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第十条（节选）　未经许可，任何单位和个人不得从事出版活动。
批准或同意等前提
-/
def check_246ea1019564_10 : Clause := .ban "未经许可" "任何单位和个人" "从事出版活动"
theorem rule_246ea1019564_10 (f : Key → Fact) :
    evaluate check_246ea1019564_10 f = .opposed ↔ Opposed check_246ea1019564_10 f :=
  opposed_iff _ _
example : probes check_246ea1019564_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第三十条（节选）　劳动保障监察案件的承办人员在案件处理完毕后，应当将案件查处过程中形成的文件、资料编目立案归档。
阶段义务
-/
def check_03cd4416a7de_30 : Clause := .duty "劳动保障监察案件的承办人员在案件处理完毕后" "" "将案件查处过程中形成的文件、资料编目立案归档"
theorem rule_03cd4416a7de_30 (f : Key → Fact) :
    evaluate check_03cd4416a7de_30 f = .opposed ↔ Opposed check_03cd4416a7de_30 f :=
  opposed_iff _ _
example : probes check_03cd4416a7de_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第二十一条（节选）　复印或者复制病历资料时，应当有患者及其近亲属或者其代理人在场。
阶段义务
-/
def check_6bc161365c4e_21 : Clause := .duty "复印或者复制病历资料时" "" "有患者及其近亲属或者其代理人在场"
theorem rule_6bc161365c4e_21 (f : Key → Fact) :
    evaluate check_6bc161365c4e_21 f = .opposed ↔ Opposed check_6bc161365c4e_21 f :=
  opposed_iff _ _
example : probes check_6bc161365c4e_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第三十七条（节选）　医疗纠纷人民调解员根据需要向有关方面调查、核实医疗纠纷情况时，有关单位或者个人应当予以配合。
阶段义务
-/
def check_6bc161365c4e_37 : Clause := .duty "医疗纠纷人民调解员根据需要向有关方面调查、核实医疗纠纷情况时" "有关单位或者个人" "予以配合"
theorem rule_6bc161365c4e_37 (f : Key → Fact) :
    evaluate check_6bc161365c4e_37 f = .opposed ↔ Opposed check_6bc161365c4e_37 f :=
  opposed_iff _ _
example : probes check_6bc161365c4e_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第五十条（节选）　平安建设统筹协调机构接到影响社会稳定的医疗纠纷报告后，应当协调、督促有关地方和部门做好医疗纠纷处理工作。
阶段义务
-/
def check_6bc161365c4e_50 : Clause := .duty "平安建设统筹协调机构接到影响社会稳定的医疗纠纷报告后" "" "协调、督促有关地方和部门做好医疗纠纷处理工作"
theorem rule_6bc161365c4e_50 (f : Key → Fact) :
    evaluate check_6bc161365c4e_50 f = .opposed ↔ Opposed check_6bc161365c4e_50 f :=
  opposed_iff _ _
example : probes check_6bc161365c4e_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第二十二条（节选）　重大案件或者上级交办的案件处理完毕后，应当报上一级电力主管部门备案。
阶段义务
-/
def check_d0bce740ef96_22 : Clause := .duty "重大案件或者上级交办的案件处理完毕后" "" "报上一级电力主管部门备案"
theorem rule_d0bce740ef96_22 (f : Key → Fact) :
    evaluate check_d0bce740ef96_22 f = .opposed ↔ Opposed check_d0bce740ef96_22 f :=
  opposed_iff _ _
example : probes check_d0bce740ef96_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第三十五条（节选）　国家安全机关工作人员依法执行反间谍工作任务时，应当口头或者书面告知有关人员遵守保密义务及相关法律责任。
阶段义务
-/
def check_a2d805f53855_35 : Clause := .duty "国家安全机关工作人员依法执行反间谍工作任务时" "" "口头或者书面告知有关人员遵守保密义务及相关法律责任"
theorem rule_a2d805f53855_35 (f : Key → Fact) :
    evaluate check_a2d805f53855_35 f = .opposed ↔ Opposed check_a2d805f53855_35 f :=
  opposed_iff _ _
example : probes check_a2d805f53855_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第三十一条（节选）　情况紧急时，应当强行组织避灾疏散。
阶段义务
-/
def check_7ae6630cecfb_31 : Clause := .duty "情况紧急时" "" "强行组织避灾疏散"
theorem rule_7ae6630cecfb_31 (f : Key → Fact) :
    evaluate check_7ae6630cecfb_31 f = .opposed ↔ Opposed check_7ae6630cecfb_31 f :=
  opposed_iff _ _
example : probes check_7ae6630cecfb_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第十四条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_e1b3cf9d3cad_14 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_e1b3cf9d3cad_14 (f : Key → Fact) :
    evaluate check_e1b3cf9d3cad_14 f = .opposed ↔ Opposed check_e1b3cf9d3cad_14 f :=
  opposed_iff _ _
example : probes check_e1b3cf9d3cad_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第十五条（节选）　其他镇的总体规划、乡规划在报送审批机关审批前，应当先经本级人民代表大会审议。
阶段义务
-/
def check_e1b3cf9d3cad_15 : Clause := .duty "其他镇的总体规划、乡规划在报送审批机关审批前" "" "先经本级人民代表大会审议"
theorem rule_e1b3cf9d3cad_15 (f : Key → Fact) :
    evaluate check_e1b3cf9d3cad_15 f = .opposed ↔ Opposed check_e1b3cf9d3cad_15 f :=
  opposed_iff _ _
example : probes check_e1b3cf9d3cad_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第二十一条（节选）　区域性城镇体系规划、城市规划、镇规划和乡规划批准前，审批机关应当组织专家和有关部门审查或者委托有关技术机构审查。
阶段义务
-/
def check_e1b3cf9d3cad_21 : Clause := .duty "区域性城镇体系规划、城市规划、镇规划和乡规划批准前" "审批机关" "组织专家和有关部门审查或者委托有关技术机构审查"
theorem rule_e1b3cf9d3cad_21 (f : Key → Fact) :
    evaluate check_e1b3cf9d3cad_21 f = .opposed ↔ Opposed check_e1b3cf9d3cad_21 f :=
  opposed_iff _ _
example : probes check_e1b3cf9d3cad_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第五十六条（节选）　建设单位在建设工程放线前，应当在施工现场醒目位置设置建设工程规划公示牌。
阶段义务
-/
def check_e1b3cf9d3cad_56 : Clause := .duty "建设单位在建设工程放线前" "" "在施工现场醒目位置设置建设工程规划公示牌"
theorem rule_e1b3cf9d3cad_56 (f : Key → Fact) :
    evaluate check_e1b3cf9d3cad_56 f = .opposed ↔ Opposed check_e1b3cf9d3cad_56 f :=
  opposed_iff _ _
example : probes check_e1b3cf9d3cad_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第十三条（节选）　城乡规划编制单位完成控制性详细规划草案（以下简称规划草案）后，应当报委托其编制规划草案的城乡规划行政主管部门或者镇人民政府审查。
阶段义务
-/
def check_466bca7dd46a_13 : Clause := .duty "城乡规划编制单位完成控制性详细规划草案（以下简称规划草案）后" "" "报委托其编制规划草案的城乡规划行政主管部门或者镇人民政府审查"
theorem rule_466bca7dd46a_13 (f : Key → Fact) :
    evaluate check_466bca7dd46a_13 f = .opposed ↔ Opposed check_466bca7dd46a_13 f :=
  opposed_iff _ _
example : probes check_466bca7dd46a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第十八条（节选）　房地产开发项目实施前，县级以上人民政府房产、建设、城市规划部门应当向土地部门和房地产开发企业提供《房地产开发项目建设条件意见书》。
阶段义务
-/
def check_8f8537c30b88_18 : Clause := .duty "房地产开发项目实施前" "县级以上人民政府房产、建设、城市规划部门" "向土地部门和房地产开发企业提供《房地产开发项目建设条件意见书》"
theorem rule_8f8537c30b88_18 (f : Key → Fact) :
    evaluate check_8f8537c30b88_18 f = .opposed ↔ Opposed check_8f8537c30b88_18 f :=
  opposed_iff _ _
example : probes check_8f8537c30b88_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第十九条（节选）　房地产开发企业在承接开发项目时，应当到县级以上人民政府房产主管部门领取《房地产开发项目手册》。
阶段义务
-/
def check_8f8537c30b88_19 : Clause := .duty "房地产开发企业在承接开发项目时" "" "到县级以上人民政府房产主管部门领取《房地产开发项目手册》"
theorem rule_8f8537c30b88_19 (f : Key → Fact) :
    evaluate check_8f8537c30b88_19 f = .opposed ↔ Opposed check_8f8537c30b88_19 f :=
  opposed_iff _ _
example : probes check_8f8537c30b88_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第二十七条（节选）　学生人身伤害事故纠纷发生后，学校应当及时成立事故纠纷处理小组或者指派专人负责事故纠纷的处理工作。
阶段义务
-/
def check_16bc05201aec_27 : Clause := .duty "学生人身伤害事故纠纷发生后" "学校" "及时成立事故纠纷处理小组或者指派专人负责事故纠纷的处理工作"
theorem rule_16bc05201aec_27 (f : Key → Fact) :
    evaluate check_16bc05201aec_27 f = .opposed ↔ Opposed check_16bc05201aec_27 f :=
  opposed_iff _ _
example : probes check_16bc05201aec_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第四十二条（节选）　社会治安综合治理机构接到影响社会稳定的学生人身伤害事故纠纷报告后，应当协调、督促有关地方和部门做好学生人身伤害事故纠纷处理工作。
阶段义务
-/
def check_16bc05201aec_42 : Clause := .duty "社会治安综合治理机构接到影响社会稳定的学生人身伤害事故纠纷报告后" "" "协调、督促有关地方和部门做好学生人身伤害事故纠纷处理工作"
theorem rule_16bc05201aec_42 (f : Key → Fact) :
    evaluate check_16bc05201aec_42 f = .opposed ↔ Opposed check_16bc05201aec_42 f :=
  opposed_iff _ _
example : probes check_16bc05201aec_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第五十二条（节选）　保险责任范围内的学生人身伤害事故发生后，学校应当及时通知保险人。
阶段义务
-/
def check_16bc05201aec_52 : Clause := .duty "保险责任范围内的学生人身伤害事故发生后" "学校" "及时通知保险人"
theorem rule_16bc05201aec_52 (f : Key → Fact) :
    evaluate check_16bc05201aec_52 f = .opposed ↔ Opposed check_16bc05201aec_52 f :=
  opposed_iff _ _
example : probes check_16bc05201aec_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门接到生产安全事故报告后，应当按照国家有关规定上报事故情况。
阶段义务
-/
def check_3dc590c7f321_47 : Clause := .duty "县级以上人民政府及其有关部门接到生产安全事故报告后" "" "按照国家有关规定上报事故情况"
theorem rule_3dc590c7f321_47 (f : Key → Fact) :
    evaluate check_3dc590c7f321_47 f = .opposed ↔ Opposed check_3dc590c7f321_47 f :=
  opposed_iff _ _
example : probes check_3dc590c7f321_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第四十八条（节选）　可能危及周边人员安全时，当地人民政府应当立即组织人员疏散、撤离和安置。
阶段义务
-/
def check_3dc590c7f321_48 : Clause := .duty "可能危及周边人员安全时" "当地人民政府" "立即组织人员疏散、撤离和安置"
theorem rule_3dc590c7f321_48 (f : Key → Fact) :
    evaluate check_3dc590c7f321_48 f = .opposed ↔ Opposed check_3dc590c7f321_48 f :=
  opposed_iff _ _
example : probes check_3dc590c7f321_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第二十八条（节选）　土地管理、林业主管部门在确定和变更宗教团体或者宗教活动场所土地使用权、林权时，应当征求宗教事务部门的意见。
阶段义务
-/
def check_6d7e5fd787dc_28 : Clause := .duty "土地管理、林业主管部门在确定和变更宗教团体或者宗教活动场所土地使用权、林权时" "" "征求宗教事务部门的意见"
theorem rule_6d7e5fd787dc_28 (f : Key → Fact) :
    evaluate check_6d7e5fd787dc_28 f = .opposed ↔ Opposed check_6d7e5fd787dc_28 f :=
  opposed_iff _ _
example : probes check_6d7e5fd787dc_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第十三条（节选）　发展改革主管部门在审批基本建设项目时，应当明确防空地下室的建设规模和投资概算。
阶段义务
-/
def check_313f0374b5f5_13 : Clause := .duty "发展改革主管部门在审批基本建设项目时" "" "明确防空地下室的建设规模和投资概算"
theorem rule_313f0374b5f5_13 (f : Key → Fact) :
    evaluate check_313f0374b5f5_13 f = .opposed ↔ Opposed check_313f0374b5f5_13 f :=
  opposed_iff _ _
example : probes check_313f0374b5f5_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第十七条（节选）　人民防空工程的使用权发生变更时，有关当事人应当到人民防空主管部门办理变更备案手续。
阶段义务
-/
def check_313f0374b5f5_17 : Clause := .duty "人民防空工程的使用权发生变更时" "有关当事人" "到人民防空主管部门办理变更备案手续"
theorem rule_313f0374b5f5_17 (f : Key → Fact) :
    evaluate check_313f0374b5f5_17 f = .opposed ↔ Opposed check_313f0374b5f5_17 f :=
  opposed_iff _ _
example : probes check_313f0374b5f5_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第二十条（节选）　发现本单位经济活动中存在问题时，应当向单位负责人提出改进意见或者建议。
阶段义务
-/
def check_306f0468118d_20 : Clause := .duty "发现本单位经济活动中存在问题时" "" "向单位负责人提出改进意见或者建议"
theorem rule_306f0468118d_20 (f : Key → Fact) :
    evaluate check_306f0468118d_20 f = .opposed ↔ Opposed check_306f0468118d_20 f :=
  opposed_iff _ _
example : probes check_306f0468118d_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第十三条（节选）　承包合同签订后，应当依法向承包方发放土地承包经营权证、林权证等证书。
阶段义务
-/
def check_e091b4510f99_13 : Clause := .duty "承包合同签订后" "" "依法向承包方发放土地承包经营权证、林权证等证书"
theorem rule_e091b4510f99_13 (f : Key → Fact) :
    evaluate check_e091b4510f99_13 f = .opposed ↔ Opposed check_e091b4510f99_13 f :=
  opposed_iff _ _
example : probes check_e091b4510f99_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第二十六条（节选）　经批准征收、征用的土地交付使用后，市、县自然资源主管部门应当将土地征收、征用批准文件及被征承包地的面积和位置等情况书面告知本级人民政府农村土地承包经营管理部门。
阶段义务
-/
def check_e091b4510f99_26 : Clause := .duty "经批准征收、征用的土地交付使用后" "市、县自然资源主管部门" "将土地征收、征用批准文件及被征承包地的面积和位置等情况书面告知本级人民政府农村土地承包经营管理部门"
theorem rule_e091b4510f99_26 (f : Key → Fact) :
    evaluate check_e091b4510f99_26 f = .opposed ↔ Opposed check_e091b4510f99_26 f :=
  opposed_iff _ _
example : probes check_e091b4510f99_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第十九条（节选）　常务委员会会议审议专项工作报告时，报告机关负责人及有关部门负责人应当到会听取意见、回答询问。
阶段义务
-/
def check_269aa5382a83_19 : Clause := .duty "常务委员会会议审议专项工作报告时" "报告机关负责人及有关部门负责人" "到会听取意见、回答询问"
theorem rule_269aa5382a83_19 (f : Key → Fact) :
    evaluate check_269aa5382a83_19 f = .opposed ↔ Opposed check_269aa5382a83_19 f :=
  opposed_iff _ _
example : probes check_269aa5382a83_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第三十二条（节选）　常务委员会会议审议国民经济和社会发展计划、规划纲要调整方案的议案时，应当听取财政经济委员会的审查报告。
阶段义务
-/
def check_269aa5382a83_32 : Clause := .duty "常务委员会会议审议国民经济和社会发展计划、规划纲要调整方案的议案时" "" "听取财政经济委员会的审查报告"
theorem rule_269aa5382a83_32 (f : Key → Fact) :
    evaluate check_269aa5382a83_32 f = .opposed ↔ Opposed check_269aa5382a83_32 f :=
  opposed_iff _ _
example : probes check_269aa5382a83_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第四十二条（节选）　执法检查时，法律法规实施机关应当向执法检查组如实汇报情况和提供有关资料。
阶段义务
-/
def check_269aa5382a83_42 : Clause := .duty "执法检查时" "法律法规实施机关" "向执法检查组如实汇报情况和提供有关资料"
theorem rule_269aa5382a83_42 (f : Key → Fact) :
    evaluate check_269aa5382a83_42 f = .opposed ↔ Opposed check_269aa5382a83_42 f :=
  opposed_iff _ _
example : probes check_269aa5382a83_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第十二条（节选）　进行投票选举居民委员会成员时，应当推选监票人、唱票人、计票人。
阶段义务
-/
def check_cd1eb8dfc463_12 : Clause := .duty "进行投票选举居民委员会成员时" "" "推选监票人、唱票人、计票人"
theorem rule_cd1eb8dfc463_12 (f : Key → Fact) :
    evaluate check_cd1eb8dfc463_12 f = .opposed ↔ Opposed check_cd1eb8dfc463_12 f :=
  opposed_iff _ _
example : probes check_cd1eb8dfc463_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第二十四条（节选）　各级人民政府在规划和建设基础设施时，应当按照相关规定配备满足妇女需要的公共厕所和母婴室等公共设施。
阶段义务
-/
def check_59500a935225_24 : Clause := .duty "各级人民政府在规划和建设基础设施时" "" "按照相关规定配备满足妇女需要的公共厕所和母婴室等公共设施"
theorem rule_59500a935225_24 (f : Key → Fact) :
    evaluate check_59500a935225_24 f = .opposed ↔ Opposed check_59500a935225_24 f :=
  opposed_iff _ _
example : probes check_59500a935225_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第三十四条（节选）　用人单位制定涉及女职工的劳动保护、生活福利、社会保险等规章制度以及辞退女职工或者给予女职工处分时，应当依法征求本单位工会组织、妇女组织的意见。
阶段义务
-/
def check_59500a935225_34 : Clause := .duty "用人单位制定涉及女职工的劳动保护、生活福利、社会保险等规章制度以及辞退女职工或者给予女职工处分时" "" "依法征求本单位工会组织、妇女组织的意见"
theorem rule_59500a935225_34 (f : Key → Fact) :
    evaluate check_59500a935225_34 f = .opposed ↔ Opposed check_59500a935225_34 f :=
  opposed_iff _ _
example : probes check_59500a935225_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第四十九条（节选）　人民法院作出人身安全保护令后，应当送达申请人、被申请人、公安机关以及村民委员会、居民委员会等有关组织。
阶段义务
-/
def check_59500a935225_49 : Clause := .duty "人民法院作出人身安全保护令后" "" "送达申请人、被申请人、公安机关以及村民委员会、居民委员会等有关组织"
theorem rule_59500a935225_49 (f : Key → Fact) :
    evaluate check_59500a935225_49 f = .opposed ↔ Opposed check_59500a935225_49 f :=
  opposed_iff _ _
example : probes check_59500a935225_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第二十条（节选）　遗赠生效后，慈善组织应当按照遗赠人的意愿将遗赠财产用于慈善目的。
阶段义务
-/
def check_b7594f51f245_20 : Clause := .duty "遗赠生效后" "慈善组织" "按照遗赠人的意愿将遗赠财产用于慈善目的"
theorem rule_b7594f51f245_20 (f : Key → Fact) :
    evaluate check_b7594f51f245_20 f = .opposed ↔ Opposed check_b7594f51f245_20 f :=
  opposed_iff _ _
example : probes check_b7594f51f245_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第四十七条（节选）　慈善组织接受慈善捐赠时，应当开具公益事业捐赠票据。
阶段义务
-/
def check_b7594f51f245_47 : Clause := .duty "慈善组织接受慈善捐赠时" "" "开具公益事业捐赠票据"
theorem rule_b7594f51f245_47 (f : Key → Fact) :
    evaluate check_b7594f51f245_47 f = .opposed ↔ Opposed check_b7594f51f245_47 f :=
  opposed_iff _ _
example : probes check_b7594f51f245_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第三十九条（节选）　评标委员会完成评标后，应当向招标人提出书面评标报告。
阶段义务
-/
def check_db8c38cd5f79_39 : Clause := .duty "评标委员会完成评标后" "" "向招标人提出书面评标报告"
theorem rule_db8c38cd5f79_39 (f : Key → Fact) :
    evaluate check_db8c38cd5f79_39 f = .opposed ↔ Opposed check_db8c38cd5f79_39 f :=
  opposed_iff _ _
example : probes check_db8c38cd5f79_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第十三条（节选）　县级以上人民政府财政、教育行政部门编制年度教育事业经费预算时，应当统筹安排教师培训专项经费。
阶段义务
-/
def check_653be1cb680f_13 : Clause := .duty "县级以上人民政府财政、教育行政部门编制年度教育事业经费预算时" "" "统筹安排教师培训专项经费"
theorem rule_653be1cb680f_13 (f : Key → Fact) :
    evaluate check_653be1cb680f_13 f = .opposed ↔ Opposed check_653be1cb680f_13 f :=
  opposed_iff _ _
example : probes check_653be1cb680f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第十四条（节选）　公安机关在办理户籍登记时，应当查验新生儿出生医学证明。
阶段义务
-/
def check_930992925cd6_14 : Clause := .duty "公安机关在办理户籍登记时" "" "查验新生儿出生医学证明"
theorem rule_930992925cd6_14 (f : Key → Fact) :
    evaluate check_930992925cd6_14 f = .opposed ↔ Opposed check_930992925cd6_14 f :=
  opposed_iff _ _
example : probes check_930992925cd6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第十七条（节选）　价格变动时，应当及时调整。
阶段义务
-/
def check_35382b1984c0_17 : Clause := .duty "价格变动时" "" "及时调整"
theorem rule_35382b1984c0_17 (f : Key → Fact) :
    evaluate check_35382b1984c0_17 f = .opposed ↔ Opposed check_35382b1984c0_17 f :=
  opposed_iff _ _
example : probes check_35382b1984c0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第二十六条（节选）　矿山行业管理部门和矿山安全监管部门接到报告后，应当立即按照国家有关规定分系统逐级上报。
阶段义务
-/
def check_ff68e9000a86_26 : Clause := .duty "矿山行业管理部门和矿山安全监管部门接到报告后" "" "立即按照国家有关规定分系统逐级上报"
theorem rule_ff68e9000a86_26 (f : Key → Fact) :
    evaluate check_ff68e9000a86_26 f = .opposed ↔ Opposed check_ff68e9000a86_26 f :=
  opposed_iff _ _
example : probes check_ff68e9000a86_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第九条（节选）　敬老活动月期间，国家机关、社会团体、企业事业单位和其他组织应当开展敬老、助老活动。
阶段义务
-/
def check_a0a3e8b3a550_9 : Clause := .duty "敬老活动月期间" "国家机关、社会团体、企业事业单位和其他组织" "开展敬老、助老活动"
theorem rule_a0a3e8b3a550_9 (f : Key → Fact) :
    evaluate check_a0a3e8b3a550_9 f = .opposed ↔ Opposed check_a0a3e8b3a550_9 f :=
  opposed_iff _ _
example : probes check_a0a3e8b3a550_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第十六条（节选）　调换、拆迁、改建共有房屋时，应当优先满足老年人选择住房的合理要求。
阶段义务
-/
def check_a0a3e8b3a550_16 : Clause := .duty "调换、拆迁、改建共有房屋时" "" "优先满足老年人选择住房的合理要求"
theorem rule_a0a3e8b3a550_16 (f : Key → Fact) :
    evaluate check_a0a3e8b3a550_16 f = .opposed ↔ Opposed check_a0a3e8b3a550_16 f :=
  opposed_iff _ _
example : probes check_a0a3e8b3a550_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第五十五条（节选）　县级以上人民代表大会及其常务委员会在对涉及老年人权益的法律法规的实施情况进行执法检查时，应当邀请老年人组织和老年人权益保障领域专家学者参与。
阶段义务
-/
def check_a0a3e8b3a550_55 : Clause := .duty "县级以上人民代表大会及其常务委员会在对涉及老年人权益的法律法规的实施情况进行执法检查时" "" "邀请老年人组织和老年人权益保障领域专家学者参与"
theorem rule_a0a3e8b3a550_55 (f : Key → Fact) :
    evaluate check_a0a3e8b3a550_55 f = .opposed ↔ Opposed check_a0a3e8b3a550_55 f :=
  opposed_iff _ _
example : probes check_a0a3e8b3a550_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第三十六条（节选）　机动车借道通行时，应当让所借道路内通行的车辆、行人优先通行。
阶段义务
-/
def check_618dfc6ecd17_36 : Clause := .duty "机动车借道通行时" "" "让所借道路内通行的车辆、行人优先通行"
theorem rule_618dfc6ecd17_36 (f : Key → Fact) :
    evaluate check_618dfc6ecd17_36 f = .opposed ↔ Opposed check_618dfc6ecd17_36 f :=
  opposed_iff _ _
example : probes check_618dfc6ecd17_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第四十五条（节选）　机动车进出道路时，应当让在道路上正常行驶的车辆、行人先行。
阶段义务
-/
def check_618dfc6ecd17_45 : Clause := .duty "机动车进出道路时" "" "让在道路上正常行驶的车辆、行人先行"
theorem rule_618dfc6ecd17_45 (f : Key → Fact) :
    evaluate check_618dfc6ecd17_45 f = .opposed ↔ Opposed check_618dfc6ecd17_45 f :=
  opposed_iff _ _
example : probes check_618dfc6ecd17_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第四十三条（节选）　审计机关按照法定程序实施审计或者专项审计调查后，应当出具审计报告或者专项审计调查报告。
阶段义务
-/
def check_b27ad4300a79_43 : Clause := .duty "审计机关按照法定程序实施审计或者专项审计调查后" "" "出具审计报告或者专项审计调查报告"
theorem rule_b27ad4300a79_43 (f : Key → Fact) :
    evaluate check_b27ad4300a79_43 f = .opposed ↔ Opposed check_b27ad4300a79_43 f :=
  opposed_iff _ _
example : probes check_b27ad4300a79_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第三十八条（节选）　婚姻登记机构在办理结婚、离婚登记时，应当进行家庭教育宣传指导。
阶段义务
-/
def check_54b4d3be4eb1_38 : Clause := .duty "婚姻登记机构在办理结婚、离婚登记时" "" "进行家庭教育宣传指导"
theorem rule_54b4d3be4eb1_38 (f : Key → Fact) :
    evaluate check_54b4d3be4eb1_38 f = .opposed ↔ Opposed check_54b4d3be4eb1_38 f :=
  opposed_iff _ _
example : probes check_54b4d3be4eb1_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第十四条（节选）　辖有民族乡的县级人民政府在确定乡镇财政体制时，应当对民族乡给予优惠。
阶段义务
-/
def check_6cb481994a2c_14 : Clause := .duty "辖有民族乡的县级人民政府在确定乡镇财政体制时" "" "对民族乡给予优惠"
theorem rule_6cb481994a2c_14 (f : Key → Fact) :
    evaluate check_6cb481994a2c_14 f = .opposed ↔ Opposed check_6cb481994a2c_14 f :=
  opposed_iff _ _
example : probes check_6cb481994a2c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第十八条（节选）　县级以上人民政府建设行政主管部门在帮助民族乡制定小城镇规划时，应当突出民族特点和文化特色。
阶段义务
-/
def check_6cb481994a2c_18 : Clause := .duty "县级以上人民政府建设行政主管部门在帮助民族乡制定小城镇规划时" "" "突出民族特点和文化特色"
theorem rule_6cb481994a2c_18 (f : Key → Fact) :
    evaluate check_6cb481994a2c_18 f = .opposed ↔ Opposed check_6cb481994a2c_18 f :=
  opposed_iff _ _
example : probes check_6cb481994a2c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第二十二条（节选）　广播电视工程安装完毕后，县级以上人民政府广播电视行政部门应当按规定组织验收。
阶段义务
-/
def check_3c7c0a43d31e_22 : Clause := .duty "广播电视工程安装完毕后" "县级以上人民政府广播电视行政部门" "按规定组织验收"
theorem rule_3c7c0a43d31e_22 (f : Key → Fact) :
    evaluate check_3c7c0a43d31e_22 f = .opposed ↔ Opposed check_3c7c0a43d31e_22 f :=
  opposed_iff _ _
example : probes check_3c7c0a43d31e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第二十八条（节选）　从事经营服务的单位和个人依法办理审批手续后，应当在指定地点和规定范围内依法经营、文明经商、明码标价。
阶段义务
-/
def check_7ccb75805a56_28 : Clause := .duty "从事经营服务的单位和个人依法办理审批手续后" "" "在指定地点和规定范围内依法经营、文明经商、明码标价"
theorem rule_7ccb75805a56_28 (f : Key → Fact) :
    evaluate check_7ccb75805a56_28 f = .opposed ↔ Opposed check_7ccb75805a56_28 f :=
  opposed_iff _ _
example : probes check_7ccb75805a56_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第二十七条（节选）　建筑工程承包单位在向建设单位提交竣工验收报告时，应当向建设单位出具质量保修书。
阶段义务
-/
def check_8d837087e819_27 : Clause := .duty "建筑工程承包单位在向建设单位提交竣工验收报告时" "" "向建设单位出具质量保修书"
theorem rule_8d837087e819_27 (f : Key → Fact) :
    evaluate check_8d837087e819_27 f = .opposed ↔ Opposed check_8d837087e819_27 f :=
  opposed_iff _ _
example : probes check_8d837087e819_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第十八条（节选）　设区的市、县（市、区）人民政府提出征收土地申请前，应当组织核查征收土地前期工作以及申请材料的合法性、真实性、完整性。
阶段义务
-/
def check_d6a105acbdd2_18 : Clause := .duty "设区的市、县（市、区）人民政府提出征收土地申请前" "" "组织核查征收土地前期工作以及申请材料的合法性、真实性、完整性"
theorem rule_d6a105acbdd2_18 (f : Key → Fact) :
    evaluate check_d6a105acbdd2_18 f = .opposed ↔ Opposed check_d6a105acbdd2_18 f :=
  opposed_iff _ _
example : probes check_d6a105acbdd2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第二十二条（节选）　未经依法批准，所有单位或者个人不得私自发掘地下和水下文物。
批准或同意等前提
-/
def check_bd47c9e6c64a_22 : Clause := .ban "未经依法批准" "所有单位或者个人" "私自发掘地下和水下文物"
theorem rule_bd47c9e6c64a_22 (f : Key → Fact) :
    evaluate check_bd47c9e6c64a_22 f = .opposed ↔ Opposed check_bd47c9e6c64a_22 f :=
  opposed_iff _ _
example : probes check_bd47c9e6c64a_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第二十七条（节选）　在考古发掘结束前，所有单位和个人不得擅自在考古发掘区域内进行施工或者生产活动。
阶段禁止
-/
def check_bd47c9e6c64a_27 : Clause := .ban "在考古发掘结束前" "所有单位和个人" "擅自在考古发掘区域内进行施工或者生产活动"
theorem rule_bd47c9e6c64a_27 (f : Key → Fact) :
    evaluate check_bd47c9e6c64a_27 f = .opposed ↔ Opposed check_bd47c9e6c64a_27 f :=
  opposed_iff _ _
example : probes check_bd47c9e6c64a_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第二十八条（节选）　未经省人民政府文物主管部门同意，发掘单位不得将考古发掘中的重要发现对外公布。
批准或同意等前提
-/
def check_bd47c9e6c64a_28 : Clause := .ban "未经省人民政府文物主管部门同意" "发掘单位" "将考古发掘中的重要发现对外公布"
theorem rule_bd47c9e6c64a_28 (f : Key → Fact) :
    evaluate check_bd47c9e6c64a_28 f = .opposed ↔ Opposed check_bd47c9e6c64a_28 f :=
  opposed_iff _ _
example : probes check_bd47c9e6c64a_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第六条（节选）　实施无线电管制期间，任何单位或者个人应当遵守无线电管制命令和指令。
阶段义务
-/
def check_7afb6123e475_6 : Clause := .duty "实施无线电管制期间" "任何单位或者个人" "遵守无线电管制命令和指令"
theorem rule_7afb6123e475_6 (f : Key → Fact) :
    evaluate check_7afb6123e475_6 f = .opposed ↔ Opposed check_7afb6123e475_6 f :=
  opposed_iff _ _
example : probes check_7afb6123e475_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第四十条（节选）　有关部门接到意见、建议和投诉、举报后，应当在规定时限内核实处理并予以答复。
阶段义务
-/
def check_5a223fca4f85_40 : Clause := .duty "有关部门接到意见、建议和投诉、举报后" "" "在规定时限内核实处理并予以答复"
theorem rule_5a223fca4f85_40 (f : Key → Fact) :
    evaluate check_5a223fca4f85_40 f = .opposed ↔ Opposed check_5a223fca4f85_40 f :=
  opposed_iff _ _
example : probes check_5a223fca4f85_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第三十七条（节选）　未经未成年人的父母或者其他监护人同意，不得向未成年人提供医疗美容服务。
批准或同意等前提
-/
def check_83579ad42747_37 : Clause := .ban "未经未成年人的父母或者其他监护人同意" "" "向未成年人提供医疗美容服务"
theorem rule_83579ad42747_37 (f : Key → Fact) :
    evaluate check_83579ad42747_37 f = .opposed ↔ Opposed check_83579ad42747_37 f :=
  opposed_iff _ _
example : probes check_83579ad42747_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第五十五条（节选）　在交通复杂路段的学校、幼儿园上学放学期间，公安机关应当根据需要部署警力或者交通协管人员维护道路交通秩序。
阶段义务
-/
def check_83579ad42747_55 : Clause := .duty "在交通复杂路段的学校、幼儿园上学放学期间" "公安机关" "根据需要部署警力或者交通协管人员维护道路交通秩序"
theorem rule_83579ad42747_55 (f : Key → Fact) :
    evaluate check_83579ad42747_55 f = .opposed ↔ Opposed check_83579ad42747_55 f :=
  opposed_iff _ _
example : probes check_83579ad42747_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第十四条（节选）　村民委员会选举前，村民选举委员会应当对登记参加选举的村民名单进行审核。
阶段义务
-/
def check_996a48c15d98_14 : Clause := .duty "村民委员会选举前" "村民选举委员会" "对登记参加选举的村民名单进行审核"
theorem rule_996a48c15d98_14 (f : Key → Fact) :
    evaluate check_996a48c15d98_14 f = .opposed ↔ Opposed check_996a48c15d98_14 f :=
  opposed_iff _ _
example : probes check_996a48c15d98_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第四十条（节选）　村民委员会成员被批准辞职、被罢免或者职务终止后，村民委员会应当报乡、民族乡、镇人民政府和县（市、区）人民政府民政主管部门备案。
阶段义务
-/
def check_996a48c15d98_40 : Clause := .duty "村民委员会成员被批准辞职、被罢免或者职务终止后" "村民委员会" "报乡、民族乡、镇人民政府和县（市、区）人民政府民政主管部门备案"
theorem rule_996a48c15d98_40 (f : Key → Fact) :
    evaluate check_996a48c15d98_40 f = .opposed ↔ Opposed check_996a48c15d98_40 f :=
  opposed_iff _ _
example : probes check_996a48c15d98_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第十二条（节选）　村庄、集镇规划经批准后，任何单位和个人不得擅自变更。
阶段禁止
-/
def check_c1bc5351dba3_12 : Clause := .ban "村庄、集镇规划经批准后" "任何单位和个人" "擅自变更"
theorem rule_c1bc5351dba3_12 (f : Key → Fact) :
    evaluate check_c1bc5351dba3_12 f = .opposed ↔ Opposed check_c1bc5351dba3_12 f :=
  opposed_iff _ _
example : probes check_c1bc5351dba3_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第二十一条（节选）　电力、广播电视、通信及其他工程建设单位采购含有松木材料的物品时，应当要求供货商依法提供《植物检疫证书》。
阶段义务
-/
def check_bbfd0346473f_21 : Clause := .duty "电力、广播电视、通信及其他工程建设单位采购含有松木材料的物品时" "" "要求供货商依法提供《植物检疫证书》"
theorem rule_bbfd0346473f_21 (f : Key → Fact) :
    evaluate check_bbfd0346473f_21 f = .opposed ↔ Opposed check_bbfd0346473f_21 f :=
  opposed_iff _ _
example : probes check_bbfd0346473f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第二十三条（节选）　森林植物检疫人员执行检疫任务时，应当穿着检疫制服、佩带林检标志和出示有效证件。
阶段义务
-/
def check_bbfd0346473f_23 : Clause := .duty "森林植物检疫人员执行检疫任务时" "" "穿着检疫制服、佩带林检标志和出示有效证件"
theorem rule_bbfd0346473f_23 (f : Key → Fact) :
    evaluate check_bbfd0346473f_23 f = .opposed ↔ Opposed check_bbfd0346473f_23 f :=
  opposed_iff _ _
example : probes check_bbfd0346473f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第三十七条（节选）　发生食用林产品质量安全事故时，县级以上人民政府林业主管部门应当及时通报同级食品药品监督管理部门。
阶段义务
-/
def check_cf7acbb8e847_37 : Clause := .duty "发生食用林产品质量安全事故时" "县级以上人民政府林业主管部门" "及时通报同级食品药品监督管理部门"
theorem rule_cf7acbb8e847_37 (f : Key → Fact) :
    evaluate check_cf7acbb8e847_37 f = .opposed ↔ Opposed check_cf7acbb8e847_37 f :=
  opposed_iff _ _
example : probes check_cf7acbb8e847_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第十八条（节选）　机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时，应当按照规定向有关单位或者档案馆移交档案。
阶段义务
-/
def check_df63097d177b_18 : Clause := .duty "机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时" "" "按照规定向有关单位或者档案馆移交档案"
theorem rule_df63097d177b_18 (f : Key → Fact) :
    evaluate check_df63097d177b_18 f = .opposed ↔ Opposed check_df63097d177b_18 f :=
  opposed_iff _ _
example : probes check_df63097d177b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第二十六条（节选）　抗灾结束后，应当将征用的物资及时返还被征用者。
阶段义务
-/
def check_57b3eac4a48f_26 : Clause := .duty "抗灾结束后" "" "将征用的物资及时返还被征用者"
theorem rule_57b3eac4a48f_26 (f : Key → Fact) :
    evaluate check_57b3eac4a48f_26 f = .opposed ↔ Opposed check_57b3eac4a48f_26 f :=
  opposed_iff _ _
example : probes check_57b3eac4a48f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第三十条（节选）　省农业农村部门在组织对主要农作物新品种进行审定时，应当对其安全性和抗病虫性进行评定。
阶段义务
-/
def check_57b3eac4a48f_30 : Clause := .duty "省农业农村部门在组织对主要农作物新品种进行审定时" "" "对其安全性和抗病虫性进行评定"
theorem rule_57b3eac4a48f_30 (f : Key → Fact) :
    evaluate check_57b3eac4a48f_30 f = .opposed ↔ Opposed check_57b3eac4a48f_30 f :=
  opposed_iff _ _
example : probes check_57b3eac4a48f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第六条（节选）　各级人民政府和有关部门在开展涉及残疾人权益工作的监督、检查和考核验收时，应当吸收残疾人联合会参加。
阶段义务
-/
def check_2d81521eaaf1_6 : Clause := .duty "各级人民政府和有关部门在开展涉及残疾人权益工作的监督、检查和考核验收时" "" "吸收残疾人联合会参加"
theorem rule_2d81521eaaf1_6 (f : Key → Fact) :
    evaluate check_2d81521eaaf1_6 f = .opposed ↔ Opposed check_2d81521eaaf1_6 f :=
  opposed_iff _ _
example : probes check_2d81521eaaf1_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第九条（节选）　审批机关作出审批决定后，应当将审批决定以书面形式送达申请人。
阶段义务
-/
def check_f367c1328ca0_9 : Clause := .duty "审批机关作出审批决定后" "" "将审批决定以书面形式送达申请人"
theorem rule_f367c1328ca0_9 (f : Key → Fact) :
    evaluate check_f367c1328ca0_9 f = .opposed ↔ Opposed check_f367c1328ca0_9 f :=
  opposed_iff _ _
example : probes check_f367c1328ca0_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第二十四条（节选）　民办学校收取费用时，应当按照有关规定向受教育者出具收费票据。
阶段义务
-/
def check_f367c1328ca0_24 : Clause := .duty "民办学校收取费用时" "" "按照有关规定向受教育者出具收费票据"
theorem rule_f367c1328ca0_24 (f : Key → Fact) :
    evaluate check_f367c1328ca0_24 f = .opposed ↔ Opposed check_f367c1328ca0_24 f :=
  opposed_iff _ _
example : probes check_f367c1328ca0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第十一条（节选）　省人民政府及其有关部门在起草制定相关政策措施开展宏观政策取向一致性评估时，应当对涉及民营经济政策开展专项评估审查。
阶段义务
-/
def check_5d38638ae8f6_11 : Clause := .duty "省人民政府及其有关部门在起草制定相关政策措施开展宏观政策取向一致性评估时" "" "对涉及民营经济政策开展专项评估审查"
theorem rule_5d38638ae8f6_11 (f : Key → Fact) :
    evaluate check_5d38638ae8f6_11 f = .opposed ↔ Opposed check_5d38638ae8f6_11 f :=
  opposed_iff _ _
example : probes check_5d38638ae8f6_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第五十二条（节选）　开展审计、督查时，应当将国家机关、事业单位和国有企业拖欠账款清偿情况纳入其范围。
阶段义务
-/
def check_5d38638ae8f6_52 : Clause := .duty "开展审计、督查时" "" "将国家机关、事业单位和国有企业拖欠账款清偿情况纳入其范围"
theorem rule_5d38638ae8f6_52 (f : Key → Fact) :
    evaluate check_5d38638ae8f6_52 f = .opposed ↔ Opposed check_5d38638ae8f6_52 f :=
  opposed_iff _ _
example : probes check_5d38638ae8f6_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第十一条（节选）　建设单位将水利工程移交给水利工程管理单位时，应当移交该工程土地使用权证书、水利工程建设项目档案等资料。
阶段义务
-/
def check_1719c6a94816_11 : Clause := .duty "建设单位将水利工程移交给水利工程管理单位时" "" "移交该工程土地使用权证书、水利工程建设项目档案等资料"
theorem rule_1719c6a94816_11 (f : Key → Fact) :
    evaluate check_1719c6a94816_11 f = .opposed ↔ Opposed check_1719c6a94816_11 f :=
  opposed_iff _ _
example : probes check_1719c6a94816_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第十八条（节选）　公安机关接到报告后，应当依法处理。
阶段义务
-/
def check_a45a8e9afb35_18 : Clause := .duty "公安机关接到报告后" "" "依法处理"
theorem rule_a45a8e9afb35_18 (f : Key → Fact) :
    evaluate check_a45a8e9afb35_18 f = .opposed ↔ Opposed check_a45a8e9afb35_18 f :=
  opposed_iff _ _
example : probes check_a45a8e9afb35_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第十三条（节选）　水资源规划经批准后，批准机关应当依法向社会公开。
阶段义务
-/
def check_a0bbe7789089_13 : Clause := .duty "水资源规划经批准后" "批准机关" "依法向社会公开"
theorem rule_a0bbe7789089_13 (f : Key → Fact) :
    evaluate check_a0bbe7789089_13 f = .opposed ↔ Opposed check_a0bbe7789089_13 f :=
  opposed_iff _ _
example : probes check_a0bbe7789089_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第五十条（节选）　跨行政区域界河断面水资源监测指标异常时，上一级人民政府及其水行政主管部门应当督促下级人民政府采取控制措施。
阶段义务
-/
def check_a0bbe7789089_50 : Clause := .duty "跨行政区域界河断面水资源监测指标异常时" "上一级人民政府及其水行政主管部门" "督促下级人民政府采取控制措施"
theorem rule_a0bbe7789089_50 (f : Key → Fact) :
    evaluate check_a0bbe7789089_50 f = .opposed ↔ Opposed check_a0bbe7789089_50 f :=
  opposed_iff _ _
example : probes check_a0bbe7789089_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第五十四条（节选）　水行政执法人员监督检查时，应当出示行政执法证件。
阶段义务
-/
def check_a0bbe7789089_54 : Clause := .duty "水行政执法人员监督检查时" "" "出示行政执法证件"
theorem rule_a0bbe7789089_54 (f : Key → Fact) :
    evaluate check_a0bbe7789089_54 f = .opposed ↔ Opposed check_a0bbe7789089_54 f :=
  opposed_iff _ _
example : probes check_a0bbe7789089_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第二十四条（节选）　船舶在靠泊前，应当向港口经营人提供船舶受电设施的配备情况以及主要技术参数等信息。
阶段义务
-/
def check_44737141bb83_24 : Clause := .duty "船舶在靠泊前" "" "向港口经营人提供船舶受电设施的配备情况以及主要技术参数等信息"
theorem rule_44737141bb83_24 (f : Key → Fact) :
    evaluate check_44737141bb83_24 f = .opposed ↔ Opposed check_44737141bb83_24 f :=
  opposed_iff _ _
example : probes check_44737141bb83_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第十六条（节选）　建设项目的性质、规模、地点以及施工安排作较大变动时，应当事先征得河道主管机关同意。
阶段义务
-/
def check_228549236539_16 : Clause := .duty "建设项目的性质、规模、地点以及施工安排作较大变动时" "" "事先征得河道主管机关同意"
theorem rule_228549236539_16 (f : Key → Fact) :
    evaluate check_228549236539_16 f = .opposed ↔ Opposed check_228549236539_16 f :=
  opposed_iff _ _
example : probes check_228549236539_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第二十条（节选）　编制港区划定方案时，港务管理机关应当事先征求河道主管机关的意见。
阶段义务
-/
def check_228549236539_20 : Clause := .duty "编制港区划定方案时" "港务管理机关" "事先征求河道主管机关的意见"
theorem rule_228549236539_20 (f : Key → Fact) :
    evaluate check_228549236539_20 f = .opposed ↔ Opposed check_228549236539_20 f :=
  opposed_iff _ _
example : probes check_228549236539_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第二十一条（节选）　沿河城市在编制和审查城市规划时，应当事先征求河道主管机关的意见。
阶段义务
-/
def check_228549236539_21 : Clause := .duty "沿河城市在编制和审查城市规划时" "" "事先征求河道主管机关的意见"
theorem rule_228549236539_21 (f : Key → Fact) :
    evaluate check_228549236539_21 f = .opposed ↔ Opposed check_228549236539_21 f :=
  opposed_iff _ _
example : probes check_228549236539_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第十七条（节选）　测绘人员进行测绘活动时，应当持有测绘作业证件。
阶段义务
-/
def check_7233263cad29_17 : Clause := .duty "测绘人员进行测绘活动时" "" "持有测绘作业证件"
theorem rule_7233263cad29_17 (f : Key → Fact) :
    evaluate check_7233263cad29_17 f = .opposed ↔ Opposed check_7233263cad29_17 f :=
  opposed_iff _ _
example : probes check_7233263cad29_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第三十七条（节选）　公众聚集场所在投入使用、营业前，建设单位或者使用单位应当向场所所在地的县级以上人民政府消防救援机构申请消防安全检查。
阶段义务
-/
def check_af7a4912421b_37 : Clause := .duty "公众聚集场所在投入使用、营业前" "建设单位或者使用单位" "向场所所在地的县级以上人民政府消防救援机构申请消防安全检查"
theorem rule_af7a4912421b_37 (f : Key → Fact) :
    evaluate check_af7a4912421b_37 f = .opposed ↔ Opposed check_af7a4912421b_37 f :=
  opposed_iff _ _
example : probes check_af7a4912421b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第五十六条（节选）　人员密集场所发生火灾时，该场所的现场工作人员应当立即组织、引导在场人员疏散。
阶段义务
-/
def check_af7a4912421b_56 : Clause := .duty "人员密集场所发生火灾时" "该场所的现场工作人员" "立即组织、引导在场人员疏散"
theorem rule_af7a4912421b_56 (f : Key → Fact) :
    evaluate check_af7a4912421b_56 f = .opposed ↔ Opposed check_af7a4912421b_56 f :=
  opposed_iff _ _
example : probes check_af7a4912421b_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第十一条（节选）　涉案物品价格鉴证机构接受委托后，应当指定两名以上具备相应执业能力水平的涉案物品价格鉴证人员进行鉴证。
阶段义务
-/
def check_d005060d1f86_11 : Clause := .duty "涉案物品价格鉴证机构接受委托后" "" "指定两名以上具备相应执业能力水平的涉案物品价格鉴证人员进行鉴证"
theorem rule_d005060d1f86_11 (f : Key → Fact) :
    evaluate check_d005060d1f86_11 f = .opposed ↔ Opposed check_d005060d1f86_11 f :=
  opposed_iff _ _
example : probes check_d005060d1f86_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第四十三条（节选）　渔业水域遭受突发性污染时，县级以上人民政府渔业主管部门应当及时向本级人民政府和上级人民政府渔业主管部门报告。
阶段义务
-/
def check_1aa3b7c3a431_43 : Clause := .duty "渔业水域遭受突发性污染时" "县级以上人民政府渔业主管部门" "及时向本级人民政府和上级人民政府渔业主管部门报告"
theorem rule_1aa3b7c3a431_43 (f : Key → Fact) :
    evaluate check_1aa3b7c3a431_43 f = .opposed ↔ Opposed check_1aa3b7c3a431_43 f :=
  opposed_iff _ _
example : probes check_1aa3b7c3a431_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第七条（节选）　未经批准，不得擅自设置、迁移或撤销渡口。
批准或同意等前提
-/
def check_d7b5c707d80f_7 : Clause := .ban "未经批准" "" "擅自设置、迁移或撤销渡口"
theorem rule_d7b5c707d80f_7 (f : Key → Fact) :
    evaluate check_d7b5c707d80f_7 f = .opposed ↔ Opposed check_d7b5c707d80f_7 f :=
  opposed_iff _ _
example : probes check_d7b5c707d80f_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第三十一条（节选）　建设单位组织项目工程验收和分户验收时，应当通知前期物业服务企业参与。
阶段义务
-/
def check_6f620ce6e5e2_31 : Clause := .duty "建设单位组织项目工程验收和分户验收时" "" "通知前期物业服务企业参与"
theorem rule_6f620ce6e5e2_31 (f : Key → Fact) :
    evaluate check_6f620ce6e5e2_31 f = .opposed ↔ Opposed check_6f620ce6e5e2_31 f :=
  opposed_iff _ _
example : probes check_6f620ce6e5e2_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第三十三条（节选）　城市、县人民政府城乡规划主管部门或者省人民政府确定的镇人民政府在核发建设工程规划许可证时，应当在许可证附图上注明物业管理用房的具体部位。
阶段义务
-/
def check_6f620ce6e5e2_33 : Clause := .duty "城市、县人民政府城乡规划主管部门或者省人民政府确定的镇人民政府在核发建设工程规划许可证时" "" "在许可证附图上注明物业管理用房的具体部位"
theorem rule_6f620ce6e5e2_33 (f : Key → Fact) :
    evaluate check_6f620ce6e5e2_33 f = .opposed ↔ Opposed check_6f620ce6e5e2_33 f :=
  opposed_iff _ _
example : probes check_6f620ce6e5e2_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第六十六条（节选）　有关主管部门在接到物业服务企业的报告后，应当依法对违法行为予以制止或者处理。
阶段义务
-/
def check_6f620ce6e5e2_66 : Clause := .duty "有关主管部门在接到物业服务企业的报告后" "" "依法对违法行为予以制止或者处理"
theorem rule_6f620ce6e5e2_66 (f : Key → Fact) :
    evaluate check_6f620ce6e5e2_66 f = .opposed ↔ Opposed check_6f620ce6e5e2_66 f :=
  opposed_iff _ _
example : probes check_6f620ce6e5e2_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第二十二条（节选）　经安全和环保技术处理后，特种设备使用单位或者有关专业单位应当将报废的特种设备予以解体、压扁或者拆除等破坏性处理。
阶段义务
-/
def check_b111b306bc3f_22 : Clause := .duty "经安全和环保技术处理后" "特种设备使用单位或者有关专业单位" "将报废的特种设备予以解体、压扁或者拆除等破坏性处理"
theorem rule_b111b306bc3f_22 (f : Key → Fact) :
    evaluate check_b111b306bc3f_22 f = .opposed ↔ Opposed check_b111b306bc3f_22 f :=
  opposed_iff _ _
example : probes check_b111b306bc3f_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第四十二条（节选）　作出受理决定时，应当与申请单位约定现场检验时间。
阶段义务
-/
def check_b111b306bc3f_42 : Clause := .duty "作出受理决定时" "" "与申请单位约定现场检验时间"
theorem rule_b111b306bc3f_42 (f : Key → Fact) :
    evaluate check_b111b306bc3f_42 f = .opposed ↔ Opposed check_b111b306bc3f_42 f :=
  opposed_iff _ _
example : probes check_b111b306bc3f_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第五十四条（节选）　事故发生地人民政府接到事故报告后，应当立即组织有关部门开展事故现场秩序维护、伤亡人员抢救和善后、事故原因调查、责任认定等工作。
阶段义务
-/
def check_b111b306bc3f_54 : Clause := .duty "事故发生地人民政府接到事故报告后" "" "立即组织有关部门开展事故现场秩序维护、伤亡人员抢救和善后、事故原因调查、责任认定等工作"
theorem rule_b111b306bc3f_54 (f : Key → Fact) :
    evaluate check_b111b306bc3f_54 f = .opposed ↔ Opposed check_b111b306bc3f_54 f :=
  opposed_iff _ _
example : probes check_b111b306bc3f_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第十九条（节选）　固定献血点设置后，不得随意拆除、迁移或者改变其功能、用途。
阶段禁止
-/
def check_4cf6228e3d8f_19 : Clause := .ban "固定献血点设置后" "" "随意拆除、迁移或者改变其功能、用途"
theorem rule_4cf6228e3d8f_19 (f : Key → Fact) :
    evaluate check_4cf6228e3d8f_19 f = .opposed ↔ Opposed check_4cf6228e3d8f_19 f :=
  opposed_iff _ _
example : probes check_4cf6228e3d8f_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第三十二条（节选）　未经电信用户同意，不得擅自变更或者终止与电信用户订立的服务协议或者为电信用户提供服务协议以外的电信服务。
批准或同意等前提
-/
def check_e12f1ac97a7b_32 : Clause := .ban "未经电信用户同意" "" "擅自变更或者终止与电信用户订立的服务协议或者为电信用户提供服务协议以外的电信服务"
theorem rule_e12f1ac97a7b_32 (f : Key → Fact) :
    evaluate check_e12f1ac97a7b_32 f = .opposed ↔ Opposed check_e12f1ac97a7b_32 f :=
  opposed_iff _ _
example : probes check_e12f1ac97a7b_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第三十一条（节选）　招标、拍卖、挂牌程序完成后，地质矿产主管部门应当按照有关规定与中标人、竞得人签订合同。
阶段义务
-/
def check_bf45389dc0e3_31 : Clause := .duty "招标、拍卖、挂牌程序完成后" "地质矿产主管部门" "按照有关规定与中标人、竞得人签订合同"
theorem rule_bf45389dc0e3_31 (f : Key → Fact) :
    evaluate check_bf45389dc0e3_31 f = .opposed ↔ Opposed check_bf45389dc0e3_31 f :=
  opposed_iff _ _
example : probes check_bf45389dc0e3_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第三十二条（节选）　人民法院拍卖、变卖被执行人财产时，应当协助税务机关征收税费。
阶段义务
-/
def check_10edd4804f41_32 : Clause := .duty "人民法院拍卖、变卖被执行人财产时" "" "协助税务机关征收税费"
theorem rule_10edd4804f41_32 (f : Key → Fact) :
    evaluate check_10edd4804f41_32 f = .opposed ↔ Opposed check_10edd4804f41_32 f :=
  opposed_iff _ _
example : probes check_10edd4804f41_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第四十四条（节选）　专门委员会之间或者专门委员会与常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_797d3d25c0f4_44 : Clause := .duty "专门委员会之间或者专门委员会与常务委员会工作机构之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_797d3d25c0f4_44 (f : Key → Fact) :
    evaluate check_797d3d25c0f4_44 f = .opposed ↔ Opposed check_797d3d25c0f4_44 f :=
  opposed_iff _ _
example : probes check_797d3d25c0f4_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第八十条（节选）　地方性法规公布后，省人民代表大会常务委员会法制工作机构应当及时将文本纳入江西省法规规章规范性文件数据库。
阶段义务
-/
def check_797d3d25c0f4_80 : Clause := .duty "地方性法规公布后" "省人民代表大会常务委员会法制工作机构" "及时将文本纳入江西省法规规章规范性文件数据库"
theorem rule_797d3d25c0f4_80 (f : Key → Fact) :
    evaluate check_797d3d25c0f4_80 f = .opposed ↔ Opposed check_797d3d25c0f4_80 f :=
  opposed_iff _ _
example : probes check_797d3d25c0f4_80 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第二十五条（节选）　统计执法监督检查人员调离所在的统计机构时，应当交回统计执法证。
阶段义务
-/
def check_a56f8a6a5c0d_25 : Clause := .duty "统计执法监督检查人员调离所在的统计机构时" "" "交回统计执法证"
theorem rule_a56f8a6a5c0d_25 (f : Key → Fact) :
    evaluate check_a56f8a6a5c0d_25 f = .opposed ↔ Opposed check_a56f8a6a5c0d_25 f :=
  opposed_iff _ _
example : probes check_a56f8a6a5c0d_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第八条（节选）　国有资产监督管理机构任命或者免除企业高级管理人员的职务时，应当将职工代表大会评议的结果作为考核、任免和奖惩的重要依据。
阶段义务
-/
def check_e4717c4274ad_8 : Clause := .duty "国有资产监督管理机构任命或者免除企业高级管理人员的职务时" "" "将职工代表大会评议的结果作为考核、任免和奖惩的重要依据"
theorem rule_e4717c4274ad_8 (f : Key → Fact) :
    evaluate check_e4717c4274ad_8 f = .opposed ↔ Opposed check_e4717c4274ad_8 f :=
  opposed_iff _ _
example : probes check_e4717c4274ad_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省自然资源监督检查条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3abf12339d3
原文节选
第十一条（节选）　省人民政府自然资源主管部门开展自然资源督察时，应当向被督察的设区的市、县级人民政府发送督察通知书。
阶段义务
-/
def check_b5ac868be2cc_11 : Clause := .duty "省人民政府自然资源主管部门开展自然资源督察时" "" "向被督察的设区的市、县级人民政府发送督察通知书"
theorem rule_b5ac868be2cc_11 (f : Key → Fact) :
    evaluate check_b5ac868be2cc_11 f = .opposed ↔ Opposed check_b5ac868be2cc_11 f :=
  opposed_iff _ _
example : probes check_b5ac868be2cc_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第十九条（节选）　专项监督结束后，责任部门应当按照方案要求报送专项监督相关报告。
阶段义务
-/
def check_a6f93a69e05a_19 : Clause := .duty "专项监督结束后" "责任部门" "按照方案要求报送专项监督相关报告"
theorem rule_a6f93a69e05a_19 (f : Key → Fact) :
    evaluate check_a6f93a69e05a_19 f = .opposed ↔ Opposed check_a6f93a69e05a_19 f :=
  opposed_iff _ _
example : probes check_a6f93a69e05a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第二十六条（节选）　县级以上人民政府向本级人民代表大会及其常务委员会报告财政工作时，应当包括财政监督工作的有关情况。
阶段义务
-/
def check_423aa4a7cf33_26 : Clause := .duty "县级以上人民政府向本级人民代表大会及其常务委员会报告财政工作时" "" "包括财政监督工作的有关情况"
theorem rule_423aa4a7cf33_26 (f : Key → Fact) :
    evaluate check_423aa4a7cf33_26 f = .opposed ↔ Opposed check_423aa4a7cf33_26 f :=
  opposed_iff _ _
example : probes check_423aa4a7cf33_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第十三条（节选）　水行政主管部门在批准前，应当征求省管理局的意见。
阶段义务
-/
def check_8b6d3b098901_13 : Clause := .duty "水行政主管部门在批准前" "" "征求省管理局的意见"
theorem rule_8b6d3b098901_13 (f : Key → Fact) :
    evaluate check_8b6d3b098901_13 f = .opposed ↔ Opposed check_8b6d3b098901_13 f :=
  opposed_iff _ _
example : probes check_8b6d3b098901_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第二十一条（节选）　年度用水计划确定后，应当分别签订用水合同。
阶段义务
-/
def check_8b6d3b098901_21 : Clause := .duty "年度用水计划确定后" "" "分别签订用水合同"
theorem rule_8b6d3b098901_21 (f : Key → Fact) :
    evaluate check_8b6d3b098901_21 f = .opposed ↔ Opposed check_8b6d3b098901_21 f :=
  opposed_iff _ _
example : probes check_8b6d3b098901_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第三十七条（节选）　货运经营者在受理法律、行政法规规定限运、凭证运输的货物时，应当查验并确认有关手续齐全有效后方可运输。
阶段义务
-/
def check_27675f8628bd_37 : Clause := .duty "货运经营者在受理法律、行政法规规定限运、凭证运输的货物时" "" "查验并确认有关手续齐全有效后方可运输"
theorem rule_27675f8628bd_37 (f : Key → Fact) :
    evaluate check_27675f8628bd_37 f = .opposed ↔ Opposed check_27675f8628bd_37 f :=
  opposed_iff _ _
example : probes check_27675f8628bd_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第三十一条（节选）　未经许可，任何单位和个人不得经营快递业务。
批准或同意等前提
-/
def check_16f0dc247c9c_31 : Clause := .ban "未经许可" "任何单位和个人" "经营快递业务"
theorem rule_16f0dc247c9c_31 (f : Key → Fact) :
    evaluate check_16f0dc247c9c_31 f = .opposed ↔ Opposed check_16f0dc247c9c_31 f :=
  opposed_iff _ _
example : probes check_16f0dc247c9c_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第三十三条（节选）　邮政管理部门在审查第三十一条和第三十二条规定的申请、报告、变更事项时，应当依照邮政法律、法规、规章规定的条件、程序和期限办理。
阶段义务
-/
def check_16f0dc247c9c_33 : Clause := .duty "邮政管理部门在审查第三十一条和第三十二条规定的申请、报告、变更事项时" "" "依照邮政法律、法规、规章规定的条件、程序和期限办理"
theorem rule_16f0dc247c9c_33 (f : Key → Fact) :
    evaluate check_16f0dc247c9c_33 f = .opposed ↔ Opposed check_16f0dc247c9c_33 f :=
  opposed_iff _ _
example : probes check_16f0dc247c9c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第十四条（节选）　船舶污染防治主管部门接到报告后，应当依法调查处理。
阶段义务
-/
def check_9105903affcf_14 : Clause := .duty "船舶污染防治主管部门接到报告后" "" "依法调查处理"
theorem rule_9105903affcf_14 (f : Key → Fact) :
    evaluate check_9105903affcf_14 f = .opposed ↔ Opposed check_9105903affcf_14 f :=
  opposed_iff _ _
example : probes check_9105903affcf_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第十九条（节选）　船舶在依法划定的自然保护区、重要渔业水域以及其他需要特别保护的水域航行、作业时，应当采取降低航速等措施减少水下噪声对水生生物的干扰。
阶段义务
-/
def check_9105903affcf_19 : Clause := .duty "船舶在依法划定的自然保护区、重要渔业水域以及其他需要特别保护的水域航行、作业时" "" "采取降低航速等措施减少水下噪声对水生生物的干扰"
theorem rule_9105903affcf_19 (f : Key → Fact) :
    evaluate check_9105903affcf_19 f = .opposed ↔ Opposed check_9105903affcf_19 f :=
  opposed_iff _ _
example : probes check_9105903affcf_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第十一条（节选）　龙虎山和龟峰风景名胜区规划批准前，不得在风景名胜区内进行各类建设活动。
阶段禁止
-/
def check_f49e4e0b1b01_11 : Clause := .ban "龙虎山和龟峰风景名胜区规划批准前" "" "在风景名胜区内进行各类建设活动"
theorem rule_f49e4e0b1b01_11 (f : Key → Fact) :
    evaluate check_f49e4e0b1b01_11 f = .opposed ↔ Opposed check_f49e4e0b1b01_11 f :=
  opposed_iff _ _
example : probes check_f49e4e0b1b01_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第三十六条（节选）　生态环境主管部门接到报告后，应当及时向本级人民政府报告。
阶段义务
-/
def check_ec50cc93b5b7_36 : Clause := .duty "生态环境主管部门接到报告后" "" "及时向本级人民政府报告"
theorem rule_ec50cc93b5b7_36 (f : Key → Fact) :
    evaluate check_ec50cc93b5b7_36 f = .opposed ↔ Opposed check_ec50cc93b5b7_36 f :=
  opposed_iff _ _
example : probes check_ec50cc93b5b7_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
