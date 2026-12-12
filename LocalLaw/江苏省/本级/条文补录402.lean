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

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第四十条（节选）　超出规定和约定义务范围要求发布公益广告的，应当支付广告费用。
条件义务
-/
def check_48cf6f57df5d_40 : Clause := .duty "超出规定和约定义务范围要求发布公益广告的" "" "支付广告费用"
theorem rule_48cf6f57df5d_40 (f : Key → Fact) :
    evaluate check_48cf6f57df5d_40 f = .opposed ↔ Opposed check_48cf6f57df5d_40 f :=
  opposed_iff _ _
example : probes check_48cf6f57df5d_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第五十一条（节选）　决定立案的，应当将处理结果告知举报人。
条件义务
-/
def check_48cf6f57df5d_51 : Clause := .duty "决定立案的" "" "将处理结果告知举报人"
theorem rule_48cf6f57df5d_51 (f : Key → Fact) :
    evaluate check_48cf6f57df5d_51 f = .opposed ↔ Opposed check_48cf6f57df5d_51 f :=
  opposed_iff _ _
example : probes check_48cf6f57df5d_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第十八条（节选）　因重大工程项目建设确需迁建广播电视设施的，城乡规划主管部门应当在作出批准决定前征得广播电视行政部门同意。
条件义务
-/
def check_5d84512d94fc_18 : Clause := .duty "因重大工程项目建设确需迁建广播电视设施的" "城乡规划主管部门" "在作出批准决定前征得广播电视行政部门同意"
theorem rule_5d84512d94fc_18 (f : Key → Fact) :
    evaluate check_5d84512d94fc_18 f = .opposed ↔ Opposed check_5d84512d94fc_18 f :=
  opposed_iff _ _
example : probes check_5d84512d94fc_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第二十条（节选）　省、设区的市广播电台、电视台从事互联网视听节目转播类服务的，应当按照国家有关规定办理备案手续。
条件义务
-/
def check_5d84512d94fc_20 : Clause := .duty "省、设区的市广播电台、电视台从事互联网视听节目转播类服务的" "" "按照国家有关规定办理备案手续"
theorem rule_5d84512d94fc_20 (f : Key → Fact) :
    evaluate check_5d84512d94fc_20 f = .opposed ↔ Opposed check_5d84512d94fc_20 f :=
  opposed_iff _ _
example : probes check_5d84512d94fc_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第十二条（节选）　开发区因开发建设需要征收、征用土地的，开发区管理机构应当配合开发区所在地国土资源、房屋征收等部门依法组织实施。
条件义务
-/
def check_4b9c0512a750_12 : Clause := .duty "开发区因开发建设需要征收、征用土地的" "开发区管理机构" "配合开发区所在地国土资源、房屋征收等部门依法组织实施"
theorem rule_4b9c0512a750_12 (f : Key → Fact) :
    evaluate check_4b9c0512a750_12 f = .opposed ↔ Opposed check_4b9c0512a750_12 f :=
  opposed_iff _ _
example : probes check_4b9c0512a750_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第四十一条（节选）　产品因为不当处置可能污染环境或者危害人体健康的，企业应当在产品或者包装物的显著位置标明最终使用后的处置方法等信息。
条件义务
-/
def check_e3de8dab7a2d_41 : Clause := .duty "产品因为不当处置可能污染环境或者危害人体健康的" "企业" "在产品或者包装物的显著位置标明最终使用后的处置方法等信息"
theorem rule_e3de8dab7a2d_41 (f : Key → Fact) :
    evaluate check_e3de8dab7a2d_41 f = .opposed ↔ Opposed check_e3de8dab7a2d_41 f :=
  opposed_iff _ _
example : probes check_e3de8dab7a2d_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第五十一条（节选）　使用财政性资金进行采购的，应当优先采购节能、节水、节材、低碳和有利于资源综合利用、环境保护的产品及再生产品。
条件义务
-/
def check_e3de8dab7a2d_51 : Clause := .duty "使用财政性资金进行采购的" "" "优先采购节能、节水、节材、低碳和有利于资源综合利用、环境保护的产品及再生产品"
theorem rule_e3de8dab7a2d_51 (f : Key → Fact) :
    evaluate check_e3de8dab7a2d_51 f = .opposed ↔ Opposed check_e3de8dab7a2d_51 f :=
  opposed_iff _ _
example : probes check_e3de8dab7a2d_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第十四条（节选）　被移送的部门不受理的，应当在五日内书面说明理由。
条件义务
-/
def check_afb0a8326d07_14 : Clause := .duty "被移送的部门不受理的" "" "在五日内书面说明理由"
theorem rule_afb0a8326d07_14 (f : Key → Fact) :
    evaluate check_afb0a8326d07_14 f = .opposed ↔ Opposed check_afb0a8326d07_14 f :=
  opposed_iff _ _
example : probes check_afb0a8326d07_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第二十二条（节选）　招标人采用公开招标方式的，应当按照规定发布资格预审公告、招标公告。
条件义务
-/
def check_1f012bf1d8d5_22 : Clause := .duty "招标人采用公开招标方式的" "" "按照规定发布资格预审公告、招标公告"
theorem rule_1f012bf1d8d5_22 (f : Key → Fact) :
    evaluate check_1f012bf1d8d5_22 f = .opposed ↔ Opposed check_1f012bf1d8d5_22 f :=
  opposed_iff _ _
example : probes check_1f012bf1d8d5_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第三十二条（节选）　招标人或者中标人采用未中标的投标人的投标文件中技术方案的，应当征得未中标的投标人的书面同意。
条件义务
-/
def check_1f012bf1d8d5_32 : Clause := .duty "招标人或者中标人采用未中标的投标人的投标文件中技术方案的" "" "征得未中标的投标人的书面同意"
theorem rule_1f012bf1d8d5_32 (f : Key → Fact) :
    evaluate check_1f012bf1d8d5_32 f = .opposed ↔ Opposed check_1f012bf1d8d5_32 f :=
  opposed_iff _ _
example : probes check_1f012bf1d8d5_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第三十三条（节选）　招标人设有最高投标限价的，应当在招标文件中明确最高投标限价或者最高投标限价的计算方法。
条件义务
-/
def check_1f012bf1d8d5_33 : Clause := .duty "招标人设有最高投标限价的" "" "在招标文件中明确最高投标限价或者最高投标限价的计算方法"
theorem rule_1f012bf1d8d5_33 (f : Key → Fact) :
    evaluate check_1f012bf1d8d5_33 f = .opposed ↔ Opposed check_1f012bf1d8d5_33 f :=
  opposed_iff _ _
example : probes check_1f012bf1d8d5_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第三十七条（节选）　投标人应当按照资格预审文件、招标文件要求提供资料，并对所提供资料的真实性、准确性负责。
并列义务
-/
def check_1f012bf1d8d5_37 : Clause := .both "投标人" "按照资格预审文件、招标文件要求提供资料" "对所提供资料的真实性、准确性负责"
theorem rule_1f012bf1d8d5_37 (f : Key → Fact) :
    evaluate check_1f012bf1d8d5_37 f = .opposed ↔ Opposed check_1f012bf1d8d5_37 f :=
  opposed_iff _ _
example : probes check_1f012bf1d8d5_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第五十三条（节选）　评标委员会决定否决所有投标的，应当在评标报告中说明理由。
条件义务
-/
def check_1f012bf1d8d5_53 : Clause := .duty "评标委员会决定否决所有投标的" "" "在评标报告中说明理由"
theorem rule_1f012bf1d8d5_53 (f : Key → Fact) :
    evaluate check_1f012bf1d8d5_53 f = .opposed ↔ Opposed check_1f012bf1d8d5_53 f :=
  opposed_iff _ _
example : probes check_1f012bf1d8d5_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第七条（节选）　国内外经济组织获准投资建设经营性公路的，应当与交通运输主管部门签订投资经营协议。
条件义务
-/
def check_1fe930c4113d_7 : Clause := .duty "国内外经济组织获准投资建设经营性公路的" "" "与交通运输主管部门签订投资经营协议"
theorem rule_1fe930c4113d_7 (f : Key → Fact) :
    evaluate check_1fe930c4113d_7 f = .opposed ↔ Opposed check_1fe930c4113d_7 f :=
  opposed_iff _ _
example : probes check_1fe930c4113d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第十四条（节选）　政府还贷公路在批准的收费期限届满前已经还清贷款、有偿集资款的，应当终止收费。
条件义务
-/
def check_1fe930c4113d_14 : Clause := .duty "政府还贷公路在批准的收费期限届满前已经还清贷款、有偿集资款的" "" "终止收费"
theorem rule_1fe930c4113d_14 (f : Key → Fact) :
    evaluate check_1fe930c4113d_14 f = .opposed ↔ Opposed check_1fe930c4113d_14 f :=
  opposed_iff _ _
example : probes check_1fe930c4113d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第十六条（节选）　收费公路终止收费的，应当按照国家规定办理有关移交手续。
条件义务
-/
def check_1fe930c4113d_16 : Clause := .duty "收费公路终止收费的" "" "按照国家规定办理有关移交手续"
theorem rule_1fe930c4113d_16 (f : Key → Fact) :
    evaluate check_1fe930c4113d_16 f = .opposed ↔ Opposed check_1fe930c4113d_16 f :=
  opposed_iff _ _
example : probes check_1fe930c4113d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第三十八条（节选）　由收费公路经营管理者提出调整、变更交通标志、标线方案的，应当报交通运输主管部门批准。
条件义务
-/
def check_1fe930c4113d_38 : Clause := .duty "由收费公路经营管理者提出调整、变更交通标志、标线方案的" "" "报交通运输主管部门批准"
theorem rule_1fe930c4113d_38 (f : Key → Fact) :
    evaluate check_1fe930c4113d_38 f = .opposed ↔ Opposed check_1fe930c4113d_38 f :=
  opposed_iff _ _
example : probes check_1fe930c4113d_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第四十六条（节选）　载有易燃、易爆、剧毒化学物品的车辆确需在停车场内临时停放的，应当停放在指定区域。
条件义务
-/
def check_1fe930c4113d_46 : Clause := .duty "载有易燃、易爆、剧毒化学物品的车辆确需在停车场内临时停放的" "" "停放在指定区域"
theorem rule_1fe930c4113d_46 (f : Key → Fact) :
    evaluate check_1fe930c4113d_46 f = .opposed ↔ Opposed check_1fe930c4113d_46 f :=
  opposed_iff _ _
example : probes check_1fe930c4113d_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第三十四条（节选）　有关部门应当及时处理，并将处理结果反馈教育督导机构。
并列义务
-/
def check_762e8b9b192b_34 : Clause := .both "有关部门" "及时处理" "将处理结果反馈教育督导机构"
theorem rule_762e8b9b192b_34 (f : Key → Fact) :
    evaluate check_762e8b9b192b_34 f = .opposed ↔ Opposed check_762e8b9b192b_34 f :=
  opposed_iff _ _
example : probes check_762e8b9b192b_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第二十六条（节选）　确因公共利益或者其他法定事由需要迁移、拆除数字基础设施的，应当依法给予补偿。
条件义务
-/
def check_fbaa91550a49_26 : Clause := .duty "确因公共利益或者其他法定事由需要迁移、拆除数字基础设施的" "" "依法给予补偿"
theorem rule_fbaa91550a49_26 (f : Key → Fact) :
    evaluate check_fbaa91550a49_26 f = .opposed ↔ Opposed check_fbaa91550a49_26 f :=
  opposed_iff _ _
example : probes check_fbaa91550a49_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第十五条（节选）　法律、行政法规对收集、使用数据的目的、范围有规定的，应当在规定的目的和范围内收集、使用数据。
条件义务
-/
def check_6b8312be9606_15 : Clause := .duty "法律、行政法规对收集、使用数据的目的、范围有规定的" "" "在规定的目的和范围内收集、使用数据"
theorem rule_6b8312be9606_15 (f : Key → Fact) :
    evaluate check_6b8312be9606_15 f = .opposed ↔ Opposed check_6b8312be9606_15 f :=
  opposed_iff _ _
example : probes check_6b8312be9606_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第十九条（节选）　能够通过共享获取数据的，不得重复收集、多头收集。
条件禁止
-/
def check_6b8312be9606_19 : Clause := .ban "能够通过共享获取数据的" "" "重复收集、多头收集"
theorem rule_6b8312be9606_19 (f : Key → Fact) :
    evaluate check_6b8312be9606_19 f = .opposed ↔ Opposed check_6b8312be9606_19 f :=
  opposed_iff _ _
example : probes check_6b8312be9606_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第十条（节选）　文物保护单位需要划定建设控制地带的，应当自文物保护单位核定公布之日起两年内划定公布。
条件义务
-/
def check_42e7901bd425_10 : Clause := .duty "文物保护单位需要划定建设控制地带的" "" "自文物保护单位核定公布之日起两年内划定公布"
theorem rule_42e7901bd425_10 (f : Key → Fact) :
    evaluate check_42e7901bd425_10 f = .opposed ↔ Opposed check_42e7901bd425_10 f :=
  opposed_iff _ _
example : probes check_42e7901bd425_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第十四条（节选）　未定级不可移动文物需要迁移异地保护或者拆除的，应当报省文物行政部门批准。
条件义务
-/
def check_42e7901bd425_14 : Clause := .duty "未定级不可移动文物需要迁移异地保护或者拆除的" "" "报省文物行政部门批准"
theorem rule_42e7901bd425_14 (f : Key → Fact) :
    evaluate check_42e7901bd425_14 f = .opposed ↔ Opposed check_42e7901bd425_14 f :=
  opposed_iff _ _
example : probes check_42e7901bd425_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第十二条（节选）　利用历史、文化、建筑等人文资源开发旅游项目的，应当保持其民族特色、传统格局和历史风貌。
条件义务
-/
def check_744ed1c0d3b9_12 : Clause := .duty "利用历史、文化、建筑等人文资源开发旅游项目的" "" "保持其民族特色、传统格局和历史风貌"
theorem rule_744ed1c0d3b9_12 (f : Key → Fact) :
    evaluate check_744ed1c0d3b9_12 f = .opposed ↔ Opposed check_744ed1c0d3b9_12 f :=
  opposed_iff _ _
example : probes check_744ed1c0d3b9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第四十三条（节选）　旅行社使用自制格式合同的，应当在使用前将合同书面告知当地旅游主管部门和工商行政管理部门。
条件义务
-/
def check_744ed1c0d3b9_43 : Clause := .duty "旅行社使用自制格式合同的" "" "在使用前将合同书面告知当地旅游主管部门和工商行政管理部门"
theorem rule_744ed1c0d3b9_43 (f : Key → Fact) :
    evaluate check_744ed1c0d3b9_43 f = .opposed ↔ Opposed check_744ed1c0d3b9_43 f :=
  opposed_iff _ _
example : probes check_744ed1c0d3b9_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第四十六条（节选）　另行收费项目已收回投资成本的，应当相应降低价格或者取消收费。
条件义务
-/
def check_744ed1c0d3b9_46 : Clause := .duty "另行收费项目已收回投资成本的" "" "相应降低价格或者取消收费"
theorem rule_744ed1c0d3b9_46 (f : Key → Fact) :
    evaluate check_744ed1c0d3b9_46 f = .opposed ↔ Opposed check_744ed1c0d3b9_46 f :=
  opposed_iff _ _
example : probes check_744ed1c0d3b9_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第四十七条（节选）　旅行社从事网络旅游经营的，应当书面告知其所在地县级旅游主管部门。
条件义务
-/
def check_744ed1c0d3b9_47 : Clause := .duty "旅行社从事网络旅游经营的" "" "书面告知其所在地县级旅游主管部门"
theorem rule_744ed1c0d3b9_47 (f : Key → Fact) :
    evaluate check_744ed1c0d3b9_47 f = .opposed ↔ Opposed check_744ed1c0d3b9_47 f :=
  opposed_iff _ _
example : probes check_744ed1c0d3b9_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第四十八条（节选）　旅行社租用客运车辆、船舶的，应当选择具备相应资质的承运人和已投保法定强制保险的车辆、船舶。
条件义务
-/
def check_744ed1c0d3b9_48 : Clause := .duty "旅行社租用客运车辆、船舶的" "" "选择具备相应资质的承运人和已投保法定强制保险的车辆、船舶"
theorem rule_744ed1c0d3b9_48 (f : Key → Fact) :
    evaluate check_744ed1c0d3b9_48 f = .opposed ↔ Opposed check_744ed1c0d3b9_48 f :=
  opposed_iff _ _
example : probes check_744ed1c0d3b9_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第十六条（节选）　无线电台执照有效期届满需要继续使用无线电台（站）的，应当在有效期届满三十个工作日前申请延续。
条件义务
-/
def check_e2af60b177f9_16 : Clause := .duty "无线电台执照有效期届满需要继续使用无线电台（站）的" "" "在有效期届满三十个工作日前申请延续"
theorem rule_e2af60b177f9_16 (f : Key → Fact) :
    evaluate check_e2af60b177f9_16 f = .opposed ↔ Opposed check_e2af60b177f9_16 f :=
  opposed_iff _ _
example : probes check_e2af60b177f9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第十二条（节选）　需要了解未成年人学习、生活和交往情况的，应当采取适当的方式。
条件义务
-/
def check_46d6ebc11c89_12 : Clause := .duty "需要了解未成年人学习、生活和交往情况的" "" "采取适当的方式"
theorem rule_46d6ebc11c89_12 (f : Key → Fact) :
    evaluate check_46d6ebc11c89_12 f = .opposed ↔ Opposed check_46d6ebc11c89_12 f :=
  opposed_iff _ _
example : probes check_46d6ebc11c89_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第三十一条（节选）　公安机关对虐待、遗弃、伤害、拐骗未成年人和胁迫、教唆、诱骗未成年人违法犯罪的，应当依法予以处理。
条件义务
-/
def check_46d6ebc11c89_31 : Clause := .duty "公安机关对虐待、遗弃、伤害、拐骗未成年人和胁迫、教唆、诱骗未成年人违法犯罪的" "" "依法予以处理"
theorem rule_46d6ebc11c89_31 (f : Key → Fact) :
    evaluate check_46d6ebc11c89_31 f = .opposed ↔ Opposed check_46d6ebc11c89_31 f :=
  opposed_iff _ _
example : probes check_46d6ebc11c89_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第三十二条（节选）　公安机关应当配合有关部门完善学校门口及其周边道路交通安全设施，并加强对校车交通安全的检查监督。
并列义务
-/
def check_46d6ebc11c89_32 : Clause := .both "公安机关" "配合有关部门完善学校门口及其周边道路交通安全设施" "加强对校车交通安全的检查监督"
theorem rule_46d6ebc11c89_32 (f : Key → Fact) :
    evaluate check_46d6ebc11c89_32 f = .opposed ↔ Opposed check_46d6ebc11c89_32 f :=
  opposed_iff _ _
example : probes check_46d6ebc11c89_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第四十条（节选）　对难以判明是否已成年的，应当要求其出示身份证件。
条件义务
-/
def check_46d6ebc11c89_40 : Clause := .duty "对难以判明是否已成年的" "" "要求其出示身份证件"
theorem rule_46d6ebc11c89_40 (f : Key → Fact) :
    evaluate check_46d6ebc11c89_40 f = .opposed ↔ Opposed check_46d6ebc11c89_40 f :=
  opposed_iff _ _
example : probes check_46d6ebc11c89_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第五十一条（节选）　外出时间较长的，应当与未成年子女及其所在学校、居民委员会或者村民委员会建立经常性的联系。
条件义务
-/
def check_46d6ebc11c89_51 : Clause := .duty "外出时间较长的" "" "与未成年子女及其所在学校、居民委员会或者村民委员会建立经常性的联系"
theorem rule_46d6ebc11c89_51 (f : Key → Fact) :
    evaluate check_46d6ebc11c89_51 f = .opposed ↔ Opposed check_46d6ebc11c89_51 f :=
  opposed_iff _ _
example : probes check_46d6ebc11c89_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第九条（节选）　提前执行国家阶段性机动车排放标准的，省人民政府应当在实施三十日前向社会公告。
条件义务
-/
def check_8efdf5b0b9d4_9 : Clause := .duty "提前执行国家阶段性机动车排放标准的" "省人民政府" "在实施三十日前向社会公告"
theorem rule_8efdf5b0b9d4_9 (f : Key → Fact) :
    evaluate check_8efdf5b0b9d4_9 f = .opposed ↔ Opposed check_8efdf5b0b9d4_9 f :=
  opposed_iff _ _
example : probes check_8efdf5b0b9d4_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第十六条（节选）　机动车和非道路移动机械生产、进口企业应当向社会公开其生产、进口机动车车型和非道路移动机械机型的排放检验信息、污染控制技术信息和有关维修技术信息，并对信息的真实性、准确性、及时性、完整性负责。
并列义务
-/
def check_8efdf5b0b9d4_16 : Clause := .both "机动车和非道路移动机械生产、进口企业" "向社会公开其生产、进口机动车车型和非道路移动机械机型的排放检验信息、污染控制技术信息和有关维修技术信息" "对信息的真实性、准确性、及时性、完整性负责"
theorem rule_8efdf5b0b9d4_16 (f : Key → Fact) :
    evaluate check_8efdf5b0b9d4_16 f = .opposed ↔ Opposed check_8efdf5b0b9d4_16 f :=
  opposed_iff _ _
example : probes check_8efdf5b0b9d4_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第二十二条（节选）　机动车、非道路移动机械排放黑烟等明显可视污染物或者车载排放诊断系统报警的，其所有人、使用人应当及时维修。
条件义务
-/
def check_8efdf5b0b9d4_22 : Clause := .duty "机动车、非道路移动机械排放黑烟等明显可视污染物或者车载排放诊断系统报警的" "其所有人、使用人" "及时维修"
theorem rule_8efdf5b0b9d4_22 (f : Key → Fact) :
    evaluate check_8efdf5b0b9d4_22 f = .opposed ↔ Opposed check_8efdf5b0b9d4_22 f :=
  opposed_iff _ _
example : probes check_8efdf5b0b9d4_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第二十五条（节选）　机动车、非道路移动机械排放检验机构应当依法通过资质认定，并与生态环境主管部门联网。
并列义务
-/
def check_8efdf5b0b9d4_25 : Clause := .both "机动车、非道路移动机械排放检验机构" "依法通过资质认定" "与生态环境主管部门联网"
theorem rule_8efdf5b0b9d4_25 (f : Key → Fact) :
    evaluate check_8efdf5b0b9d4_25 f = .opposed ↔ Opposed check_8efdf5b0b9d4_25 f :=
  opposed_iff _ _
example : probes check_8efdf5b0b9d4_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第三十八条（节选）　对有不良记录的，应当增加监督检查频次。
条件义务
-/
def check_8efdf5b0b9d4_38 : Clause := .duty "对有不良记录的" "" "增加监督检查频次"
theorem rule_8efdf5b0b9d4_38 (f : Key → Fact) :
    evaluate check_8efdf5b0b9d4_38 f = .opposed ↔ Opposed check_8efdf5b0b9d4_38 f :=
  opposed_iff _ _
example : probes check_8efdf5b0b9d4_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第五条（节选）　从事机动车维修经营活动的，应当具备与其经营类别和范围相适应的场所、设备、设施、专业人员、管理制度、环境保护措施等条件。
条件义务
-/
def check_dfc0bd9a91ff_5 : Clause := .duty "从事机动车维修经营活动的" "" "具备与其经营类别和范围相适应的场所、设备、设施、专业人员、管理制度、环境保护措施等条件"
theorem rule_dfc0bd9a91ff_5 (f : Key → Fact) :
    evaluate check_dfc0bd9a91ff_5 f = .opposed ↔ Opposed check_dfc0bd9a91ff_5 f :=
  opposed_iff _ _
example : probes check_dfc0bd9a91ff_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第八条（节选）　机动车维修经营者名称、法定代表人、经营范围、经营地址等备案事项发生变化的，应当向原办理备案的交通运输主管部门办理备案变更。
条件义务
-/
def check_dfc0bd9a91ff_8 : Clause := .duty "机动车维修经营者名称、法定代表人、经营范围、经营地址等备案事项发生变化的" "" "向原办理备案的交通运输主管部门办理备案变更"
theorem rule_dfc0bd9a91ff_8 (f : Key → Fact) :
    evaluate check_dfc0bd9a91ff_8 f = .opposed ↔ Opposed check_dfc0bd9a91ff_8 f :=
  opposed_iff _ _
example : probes check_dfc0bd9a91ff_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第十九条（节选）　机动车维修经营者对机动车进行二级维护、总成修理、整车修理的，应当依法建立竣工质量检验制度。
条件义务
-/
def check_dfc0bd9a91ff_19 : Clause := .duty "机动车维修经营者对机动车进行二级维护、总成修理、整车修理的" "" "依法建立竣工质量检验制度"
theorem rule_dfc0bd9a91ff_19 (f : Key → Fact) :
    evaluate check_dfc0bd9a91ff_19 f = .opposed ↔ Opposed check_dfc0bd9a91ff_19 f :=
  opposed_iff _ _
example : probes check_dfc0bd9a91ff_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第十三条（节选）　已经登记参加村民委员会选举的，不得参加其他地方村民委员会的选举。
条件禁止
-/
def check_64d5cea611c1_13 : Clause := .ban "已经登记参加村民委员会选举的" "" "参加其他地方村民委员会的选举"
theorem rule_64d5cea611c1_13 (f : Key → Fact) :
    evaluate check_64d5cea611c1_13 f = .opposed ↔ Opposed check_64d5cea611c1_13 f :=
  opposed_iff _ _
example : probes check_64d5cea611c1_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第十五条（节选）　选民名单发生变动的，村民选举委员会应当在选举日前公布变动情况。
条件义务
-/
def check_64d5cea611c1_15 : Clause := .duty "选民名单发生变动的" "村民选举委员会" "在选举日前公布变动情况"
theorem rule_64d5cea611c1_15 (f : Key → Fact) :
    evaluate check_64d5cea611c1_15 f = .opposed ↔ Opposed check_64d5cea611c1_15 f :=
  opposed_iff _ _
example : probes check_64d5cea611c1_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第三十二条（节选）　暂时空缺主任名额的，应当在首次选举日后的两个月内完成选举工作。
条件义务
-/
def check_64d5cea611c1_32 : Clause := .duty "暂时空缺主任名额的" "" "在首次选举日后的两个月内完成选举工作"
theorem rule_64d5cea611c1_32 (f : Key → Fact) :
    evaluate check_64d5cea611c1_32 f = .opposed ↔ Opposed check_64d5cea611c1_32 f :=
  opposed_iff _ _
example : probes check_64d5cea611c1_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第四十三条（节选）　对涉及国有资金使用等情形的，县（市、区）审计部门应当按照国家有关规定加强监督。
条件义务
-/
def check_64d5cea611c1_43 : Clause := .duty "对涉及国有资金使用等情形的" "县（市、区）审计部门" "按照国家有关规定加强监督"
theorem rule_64d5cea611c1_43 (f : Key → Fact) :
    evaluate check_64d5cea611c1_43 f = .opposed ↔ Opposed check_64d5cea611c1_43 f :=
  opposed_iff _ _
example : probes check_64d5cea611c1_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第二十三条（节选）　因科学研究需要人工繁育检疫性、危险性林业有害生物的，应当遵守有关法律、法规的规定和安全管理规范。
条件义务
-/
def check_e69e766c658f_23 : Clause := .duty "因科学研究需要人工繁育检疫性、危险性林业有害生物的" "" "遵守有关法律、法规的规定和安全管理规范"
theorem rule_e69e766c658f_23 (f : Key → Fact) :
    evaluate check_e69e766c658f_23 f = .opposed ↔ Opposed check_e69e766c658f_23 f :=
  opposed_iff _ _
example : probes check_e69e766c658f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第二十六条（节选）　调入应施检疫的林业植物及其产品的，调入单位应当在调运物品到达当日告知调入地检疫防治机构。
条件义务
-/
def check_e69e766c658f_26 : Clause := .duty "调入应施检疫的林业植物及其产品的" "调入单位" "在调运物品到达当日告知调入地检疫防治机构"
theorem rule_e69e766c658f_26 (f : Key → Fact) :
    evaluate check_e69e766c658f_26 f = .opposed ↔ Opposed check_e69e766c658f_26 f :=
  opposed_iff _ _
example : probes check_e69e766c658f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第三十条（节选）　网络平台经营者以承运人身份与托运人签订运输合同、委托实际承运人完成运输的，应当提示实际承运人查验植物检疫证书。
条件义务
-/
def check_e69e766c658f_30 : Clause := .duty "网络平台经营者以承运人身份与托运人签订运输合同、委托实际承运人完成运输的" "" "提示实际承运人查验植物检疫证书"
theorem rule_e69e766c658f_30 (f : Key → Fact) :
    evaluate check_e69e766c658f_30 f = .opposed ↔ Opposed check_e69e766c658f_30 f :=
  opposed_iff _ _
example : probes check_e69e766c658f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第三十九条（节选）　发现未及时除治或者除治不符合要求的，林业主管部门应当责令林业经营者、管理者限期除治。
条件义务
-/
def check_e69e766c658f_39 : Clause := .duty "发现未及时除治或者除治不符合要求的" "林业主管部门" "责令林业经营者、管理者限期除治"
theorem rule_e69e766c658f_39 (f : Key → Fact) :
    evaluate check_e69e766c658f_39 f = .opposed ↔ Opposed check_e69e766c658f_39 f :=
  opposed_iff _ _
example : probes check_e69e766c658f_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第五十五条（节选）　因林业有害生物防治需要强制清除、销毁未感染林业有害生物的林业植物及其产品和相关物品的，应当依法给予补偿。
条件义务
-/
def check_e69e766c658f_55 : Clause := .duty "因林业有害生物防治需要强制清除、销毁未感染林业有害生物的林业植物及其产品和相关物品的" "" "依法给予补偿"
theorem rule_e69e766c658f_55 (f : Key → Fact) :
    evaluate check_e69e766c658f_55 f = .opposed ↔ Opposed check_e69e766c658f_55 f :=
  opposed_iff _ _
example : probes check_e69e766c658f_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第十三条（节选）　法律、行政法规对检验检测人员有执业资格或者从业条件规定的，检验检测人员应当取得相应的执业资格或者具备相应的从业条件。
条件义务
-/
def check_b8e7e3acf88d_13 : Clause := .duty "法律、行政法规对检验检测人员有执业资格或者从业条件规定的" "检验检测人员" "取得相应的执业资格或者具备相应的从业条件"
theorem rule_b8e7e3acf88d_13 (f : Key → Fact) :
    evaluate check_b8e7e3acf88d_13 f = .opposed ↔ Opposed check_b8e7e3acf88d_13 f :=
  opposed_iff _ _
example : probes check_b8e7e3acf88d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第二十七条（节选）　检验检测监督管理部门发现并认定检验检测机构出具的检验检测数据、结果确有错误的，应当立即责令检验检测机构采取更正、警示、声明、收回等措施消除不良影响。
条件义务
-/
def check_b8e7e3acf88d_27 : Clause := .duty "检验检测监督管理部门发现并认定检验检测机构出具的检验检测数据、结果确有错误的" "" "立即责令检验检测机构采取更正、警示、声明、收回等措施消除不良影响"
theorem rule_b8e7e3acf88d_27 (f : Key → Fact) :
    evaluate check_b8e7e3acf88d_27 f = .opposed ↔ Opposed check_b8e7e3acf88d_27 f :=
  opposed_iff _ _
example : probes check_b8e7e3acf88d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第三十四条（节选）　安排残疾人就业未达到规定比例的，应当按照规定缴纳残疾人就业保障金。
条件义务
-/
def check_fa87354493a0_34 : Clause := .duty "安排残疾人就业未达到规定比例的" "" "按照规定缴纳残疾人就业保障金"
theorem rule_fa87354493a0_34 (f : Key → Fact) :
    evaluate check_fa87354493a0_34 f = .opposed ↔ Opposed check_fa87354493a0_34 f :=
  opposed_iff _ _
example : probes check_fa87354493a0_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第六条（节选）　对采取节地生态安葬的，县级以上地方人民政府应当给予适当补贴。
条件义务
-/
def check_13b1277af2ef_6 : Clause := .duty "对采取节地生态安葬的" "县级以上地方人民政府" "给予适当补贴"
theorem rule_13b1277af2ef_6 (f : Key → Fact) :
    evaluate check_13b1277af2ef_6 f = .opposed ↔ Opposed check_13b1277af2ef_6 f :=
  opposed_iff _ _
example : probes check_13b1277af2ef_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第十二条（节选）　公墓、骨灰堂等殡葬设施未经竣工验收、交付使用的，殡葬服务单位不得与骨灰寄放人预签安葬服务合同。
条件禁止
-/
def check_13b1277af2ef_12 : Clause := .ban "公墓、骨灰堂等殡葬设施未经竣工验收、交付使用的" "殡葬服务单位" "与骨灰寄放人预签安葬服务合同"
theorem rule_13b1277af2ef_12 (f : Key → Fact) :
    evaluate check_13b1277af2ef_12 f = .opposed ↔ Opposed check_13b1277af2ef_12 f :=
  opposed_iff _ _
example : probes check_13b1277af2ef_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第十四条（节选）　因建设开发需要迁坟的，应当迁至公墓、骨灰堂安葬或者生态安葬。
条件义务
-/
def check_13b1277af2ef_14 : Clause := .duty "因建设开发需要迁坟的" "" "迁至公墓、骨灰堂安葬或者生态安葬"
theorem rule_13b1277af2ef_14 (f : Key → Fact) :
    evaluate check_13b1277af2ef_14 f = .opposed ↔ Opposed check_13b1277af2ef_14 f :=
  opposed_iff _ _
example : probes check_13b1277af2ef_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第二十四条（节选）　因特殊原因确需将遗体运往异地的，应当经死亡地民政部门批准。
条件义务
-/
def check_13b1277af2ef_24 : Clause := .duty "因特殊原因确需将遗体运往异地的" "" "经死亡地民政部门批准"
theorem rule_13b1277af2ef_24 (f : Key → Fact) :
    evaluate check_13b1277af2ef_24 f = .opposed ↔ Opposed check_13b1277af2ef_24 f :=
  opposed_iff _ _
example : probes check_13b1277af2ef_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第二十八条（节选）　殡葬服务单位应当建立殡葬设施、设备管理制度，并将服务规程、服务标准、收费项目、收费标准在服务场所公示。
并列义务
-/
def check_13b1277af2ef_28 : Clause := .both "殡葬服务单位" "建立殡葬设施、设备管理制度" "将服务规程、服务标准、收费项目、收费标准在服务场所公示"
theorem rule_13b1277af2ef_28 (f : Key → Fact) :
    evaluate check_13b1277af2ef_28 f = .opposed ↔ Opposed check_13b1277af2ef_28 f :=
  opposed_iff _ _
example : probes check_13b1277af2ef_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第二十条（节选）　航空运输期间造成旅客、行李或者货物损失的，航空运输企业、机场管理机构应当依法承担相应责任。
条件义务
-/
def check_7995fee0d640_20 : Clause := .duty "航空运输期间造成旅客、行李或者货物损失的" "航空运输企业、机场管理机构" "依法承担相应责任"
theorem rule_7995fee0d640_20 (f : Key → Fact) :
    evaluate check_7995fee0d640_20 f = .opposed ↔ Opposed check_7995fee0d640_20 f :=
  opposed_iff _ _
example : probes check_7995fee0d640_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第二十八条（节选）　运输机场净空保护区域跨行政区域的，其共同上一级人民政府应当做好协调工作。
条件义务
-/
def check_7995fee0d640_28 : Clause := .duty "运输机场净空保护区域跨行政区域的" "其共同上一级人民政府" "做好协调工作"
theorem rule_7995fee0d640_28 (f : Key → Fact) :
    evaluate check_7995fee0d640_28 f = .opposed ↔ Opposed check_7995fee0d640_28 f :=
  opposed_iff _ _
example : probes check_7995fee0d640_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第三十四条（节选）　运输机场所在地设区的市人民政府应当在航空器起飞、降落的净空周围划定限制建设噪声敏感建筑物的区域，并组织县（市、区）人民政府及有关部门实施控制。
并列义务
-/
def check_7995fee0d640_34 : Clause := .both "运输机场所在地设区的市人民政府" "在航空器起飞、降落的净空周围划定限制建设噪声敏感建筑物的区域" "组织县（市、区）人民政府及有关部门实施控制"
theorem rule_7995fee0d640_34 (f : Key → Fact) :
    evaluate check_7995fee0d640_34 f = .opposed ↔ Opposed check_7995fee0d640_34 f :=
  opposed_iff _ _
example : probes check_7995fee0d640_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第六十九条（节选）　行政机关依法委托中介服务机构实施中介服务的，不得向民营经济组织转嫁中介服务费用。
条件禁止
-/
def check_4db926376db4_69 : Clause := .ban "行政机关依法委托中介服务机构实施中介服务的" "" "向民营经济组织转嫁中介服务费用"
theorem rule_4db926376db4_69 (f : Key → Fact) :
    evaluate check_4db926376db4_69 f = .opposed ↔ Opposed check_4db926376db4_69 f :=
  opposed_iff _ _
example : probes check_4db926376db4_69 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第七十二条（节选）　办理案件需要异地执法的，应当遵守法定权限、条件和程序。
条件义务
-/
def check_4db926376db4_72 : Clause := .duty "办理案件需要异地执法的" "" "遵守法定权限、条件和程序"
theorem rule_4db926376db4_72 (f : Key → Fact) :
    evaluate check_4db926376db4_72 f = .opposed ↔ Opposed check_4db926376db4_72 f :=
  opposed_iff _ _
example : probes check_4db926376db4_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第二十条（节选）　省气象主管机构应当及时组织有关专家进行评审，并出具书面专家评审意见。
并列义务
-/
def check_e79c9ce463b2_20 : Clause := .both "省气象主管机构" "及时组织有关专家进行评审" "出具书面专家评审意见"
theorem rule_e79c9ce463b2_20 (f : Key → Fact) :
    evaluate check_e79c9ce463b2_20 f = .opposed ↔ Opposed check_e79c9ce463b2_20 f :=
  opposed_iff _ _
example : probes check_e79c9ce463b2_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第二十七条（节选）　农业经营主体建设温室、大棚等农业设施利用太阳光照、热量资源的，地方人民政府应当按照国家和省的有关规定给予支持和奖励。
条件义务
-/
def check_e79c9ce463b2_27 : Clause := .duty "农业经营主体建设温室、大棚等农业设施利用太阳光照、热量资源的" "地方人民政府" "按照国家和省的有关规定给予支持和奖励"
theorem rule_e79c9ce463b2_27 (f : Key → Fact) :
    evaluate check_e79c9ce463b2_27 f = .opposed ↔ Opposed check_e79c9ce463b2_27 f :=
  opposed_iff _ _
example : probes check_e79c9ce463b2_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第二十一条（节选）　气象主管机构所属的气象台站提供的气象预报超出预报服务责任区的，应当使用所跨责任区内气象主管机构所属的气象台站提供的实时气象预报。
条件义务
-/
def check_4eaed6f18972_21 : Clause := .duty "气象主管机构所属的气象台站提供的气象预报超出预报服务责任区的" "" "使用所跨责任区内气象主管机构所属的气象台站提供的实时气象预报"
theorem rule_4eaed6f18972_21 (f : Key → Fact) :
    evaluate check_4eaed6f18972_21 f = .opposed ↔ Opposed check_4eaed6f18972_21 f :=
  opposed_iff _ _
example : probes check_4eaed6f18972_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第十八条（节选）　财产被征用或者征用后毁损、灭失的，应当给予补偿。
条件义务
-/
def check_87c1b1e47fd8_18 : Clause := .duty "财产被征用或者征用后毁损、灭失的" "" "给予补偿"
theorem rule_87c1b1e47fd8_18 (f : Key → Fact) :
    evaluate check_87c1b1e47fd8_18 f = .opposed ↔ Opposed check_87c1b1e47fd8_18 f :=
  opposed_iff _ _
example : probes check_87c1b1e47fd8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第二十三条（节选）　遇险船舶、设施、航空器及其人员经自救、他救解除险情的，应当及时向水上搜救中心或者海事管理机构报告。
条件义务
-/
def check_87c1b1e47fd8_23 : Clause := .duty "遇险船舶、设施、航空器及其人员经自救、他救解除险情的" "" "及时向水上搜救中心或者海事管理机构报告"
theorem rule_87c1b1e47fd8_23 (f : Key → Fact) :
    evaluate check_87c1b1e47fd8_23 f = .opposed ↔ Opposed check_87c1b1e47fd8_23 f :=
  opposed_iff _ _
example : probes check_87c1b1e47fd8_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第三十四条（节选）　省水上搜救中心获悉本省籍船舶、设施、航空器及其人员在省外水域发生险情的，应当跟踪搜寻救助情况。
条件义务
-/
def check_87c1b1e47fd8_34 : Clause := .duty "省水上搜救中心获悉本省籍船舶、设施、航空器及其人员在省外水域发生险情的" "" "跟踪搜寻救助情况"
theorem rule_87c1b1e47fd8_34 (f : Key → Fact) :
    evaluate check_87c1b1e47fd8_34 f = .opposed ↔ Opposed check_87c1b1e47fd8_34 f :=
  opposed_iff _ _
example : probes check_87c1b1e47fd8_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第十六条（节选）　沿海滩涂的开发利用涉及排水骨干河道下游港河管理范围的，必须经所在地市、县水利部门、海岸带主管部门批准。
条件义务
-/
def check_09d692cefa33_16 : Clause := .duty "沿海滩涂的开发利用涉及排水骨干河道下游港河管理范围的" "" "经所在地市、县水利部门、海岸带主管部门批准"
theorem rule_09d692cefa33_16 (f : Key → Fact) :
    evaluate check_09d692cefa33_16 f = .opposed ↔ Opposed check_09d692cefa33_16 f :=
  opposed_iff _ _
example : probes check_09d692cefa33_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第二十四条（节选）　严重影响防洪安全的，必须服从防汛防旱指挥部的紧急处理决定。
条件义务
-/
def check_09d692cefa33_24 : Clause := .duty "严重影响防洪安全的" "" "服从防汛防旱指挥部的紧急处理决定"
theorem rule_09d692cefa33_24 (f : Key → Fact) :
    evaluate check_09d692cefa33_24 f = .opposed ↔ Opposed check_09d692cefa33_24 f :=
  opposed_iff _ _
example : probes check_09d692cefa33_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第十三条（节选）　在二十五度以下、五度以上荒坡地开垦种植农作物和经济林的，应当采取修建梯田、水平阶、等高条垦等种植方式和坡面拦水、排水等措施。
条件义务
-/
def check_b711265250c9_13 : Clause := .duty "在二十五度以下、五度以上荒坡地开垦种植农作物和经济林的" "" "采取修建梯田、水平阶、等高条垦等种植方式和坡面拦水、排水等措施"
theorem rule_b711265250c9_13 (f : Key → Fact) :
    evaluate check_b711265250c9_13 f = .opposed ↔ Opposed check_b711265250c9_13 f :=
  opposed_iff _ _
example : probes check_b711265250c9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第二十一条（节选）　水土保持设施在设计、施工中有重大变更的，应当报原审批水土保持方案的水行政主管部门批准。
条件义务
-/
def check_b711265250c9_21 : Clause := .duty "水土保持设施在设计、施工中有重大变更的" "" "报原审批水土保持方案的水行政主管部门批准"
theorem rule_b711265250c9_21 (f : Key → Fact) :
    evaluate check_b711265250c9_21 f = .opposed ↔ Opposed check_b711265250c9_21 f :=
  opposed_iff _ _
example : probes check_b711265250c9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第二十七条（节选）　开办生产建设项目或者从事其他生产活动造成水土流失的，应当负责治理。
条件义务
-/
def check_b711265250c9_27 : Clause := .duty "开办生产建设项目或者从事其他生产活动造成水土流失的" "" "负责治理"
theorem rule_b711265250c9_27 (f : Key → Fact) :
    evaluate check_b711265250c9_27 f = .opposed ↔ Opposed check_b711265250c9_27 f :=
  opposed_iff _ _
example : probes check_b711265250c9_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第十三条（节选）　对身份不明或者拒绝身份查验的，不得提供服务。
条件禁止
-/
def check_0ff3dfd51d73_13 : Clause := .ban "对身份不明或者拒绝身份查验的" "" "提供服务"
theorem rule_0ff3dfd51d73_13 (f : Key → Fact) :
    evaluate check_0ff3dfd51d73_13 f = .opposed ↔ Opposed check_0ff3dfd51d73_13 f :=
  opposed_iff _ _
example : probes check_0ff3dfd51d73_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第十条（节选）　需要办理事业单位机构编制事项的，机构编制管理机关应当参与项目立项的研究、论证工作。
条件义务
-/
def check_d62f180aa3a4_10 : Clause := .duty "需要办理事业单位机构编制事项的" "机构编制管理机关" "参与项目立项的研究、论证工作"
theorem rule_d62f180aa3a4_10 (f : Key → Fact) :
    evaluate check_d62f180aa3a4_10 f = .opposed ↔ Opposed check_d62f180aa3a4_10 f :=
  opposed_iff _ _
example : probes check_d62f180aa3a4_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第十三条（节选）　已建水库的管理单位应当依法申请办理水库管理范围和管理设施的用地手续，并申请办理不动产登记。
并列义务
-/
def check_d62f180aa3a4_13 : Clause := .both "已建水库的管理单位" "依法申请办理水库管理范围和管理设施的用地手续" "申请办理不动产登记"
theorem rule_d62f180aa3a4_13 (f : Key → Fact) :
    evaluate check_d62f180aa3a4_13 f = .opposed ↔ Opposed check_d62f180aa3a4_13 f :=
  opposed_iff _ _
example : probes check_d62f180aa3a4_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第二十二条（节选）　水库主管单位应当及时组织整改，并将整改情况向水行政主管部门通报。
并列义务
-/
def check_d62f180aa3a4_22 : Clause := .both "水库主管单位" "及时组织整改" "将整改情况向水行政主管部门通报"
theorem rule_d62f180aa3a4_22 (f : Key → Fact) :
    evaluate check_d62f180aa3a4_22 f = .opposed ↔ Opposed check_d62f180aa3a4_22 f :=
  opposed_iff _ _
example : probes check_d62f180aa3a4_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第二十四条（节选）　水库主管单位应当做好汛前检查和其他各项防汛工作，并及时向县级以上地方人民政府防汛抗旱指挥机构报告。
并列义务
-/
def check_d62f180aa3a4_24 : Clause := .both "水库主管单位" "做好汛前检查和其他各项防汛工作" "及时向县级以上地方人民政府防汛抗旱指挥机构报告"
theorem rule_d62f180aa3a4_24 (f : Key → Fact) :
    evaluate check_d62f180aa3a4_24 f = .opposed ↔ Opposed check_d62f180aa3a4_24 f :=
  opposed_iff _ _
example : probes check_d62f180aa3a4_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第八条（节选）　新建、改建、扩建水利工程需要配套建设或者更新改造水文测站的，应当将水文测站的建设或者更新改造经费纳入工程建设概算。
条件义务
-/
def check_ea3356327426_8 : Clause := .duty "新建、改建、扩建水利工程需要配套建设或者更新改造水文测站的" "" "将水文测站的建设或者更新改造经费纳入工程建设概算"
theorem rule_ea3356327426_8 (f : Key → Fact) :
    evaluate check_ea3356327426_8 f = .opposed ↔ Opposed check_ea3356327426_8 f :=
  opposed_iff _ _
example : probes check_ea3356327426_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第二十五条（节选）　因经营性活动需要提供水文专项咨询服务的，应当签订有偿服务合同。
条件义务
-/
def check_ea3356327426_25 : Clause := .duty "因经营性活动需要提供水文专项咨询服务的" "" "签订有偿服务合同"
theorem rule_ea3356327426_25 (f : Key → Fact) :
    evaluate check_ea3356327426_25 f = .opposed ↔ Opposed check_ea3356327426_25 f :=
  opposed_iff _ _
example : probes check_ea3356327426_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第十三条（节选）　限期达标规划在实施期间根据水生态环境质量改善目标完成情况进行动态修编的，应当及时重新备案并向社会公开。
条件义务
-/
def check_68c7c935e7ba_13 : Clause := .duty "限期达标规划在实施期间根据水生态环境质量改善目标完成情况进行动态修编的" "" "及时重新备案并向社会公开"
theorem rule_68c7c935e7ba_13 (f : Key → Fact) :
    evaluate check_68c7c935e7ba_13 f = .opposed ↔ Opposed check_68c7c935e7ba_13 f :=
  opposed_iff _ _
example : probes check_68c7c935e7ba_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第十六条（节选）　河湖长相关信息发生变更的，应当及时予以更新。
条件义务
-/
def check_68c7c935e7ba_16 : Clause := .duty "河湖长相关信息发生变更的" "" "及时予以更新"
theorem rule_68c7c935e7ba_16 (f : Key → Fact) :
    evaluate check_68c7c935e7ba_16 f = .opposed ↔ Opposed check_68c7c935e7ba_16 f :=
  opposed_iff _ _
example : probes check_68c7c935e7ba_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第二十五条（节选）　工业集聚区未按照规划建设污水集中处理设施或者集中处理设施废水排放不达标的，生态环境主管部门应当暂停审批该工业集聚区新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表。
条件义务
-/
def check_68c7c935e7ba_25 : Clause := .duty "工业集聚区未按照规划建设污水集中处理设施或者集中处理设施废水排放不达标的" "生态环境主管部门" "暂停审批该工业集聚区新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表"
theorem rule_68c7c935e7ba_25 (f : Key → Fact) :
    evaluate check_68c7c935e7ba_25 f = .opposed ↔ Opposed check_68c7c935e7ba_25 f :=
  opposed_iff _ _
example : probes check_68c7c935e7ba_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第三十三条（节选）　未配套建设污泥处置设施或者不具备污泥处置能力的，应当委托具备相应能力的单位进行污泥处置。
条件义务
-/
def check_68c7c935e7ba_33 : Clause := .duty "未配套建设污泥处置设施或者不具备污泥处置能力的" "" "委托具备相应能力的单位进行污泥处置"
theorem rule_68c7c935e7ba_33 (f : Key → Fact) :
    evaluate check_68c7c935e7ba_33 f = .opposed ↔ Opposed check_68c7c935e7ba_33 f :=
  opposed_iff _ _
example : probes check_68c7c935e7ba_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第四十三条（节选）　乡镇人民政府、基层群众自治组织发现畜禽养殖环境污染行为的，应当及时制止和报告。
条件义务
-/
def check_68c7c935e7ba_43 : Clause := .duty "乡镇人民政府、基层群众自治组织发现畜禽养殖环境污染行为的" "" "及时制止和报告"
theorem rule_68c7c935e7ba_43 (f : Key → Fact) :
    evaluate check_68c7c935e7ba_43 f = .opposed ↔ Opposed check_68c7c935e7ba_43 f :=
  opposed_iff _ _
example : probes check_68c7c935e7ba_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第七十五条（节选）　污染水环境、破坏水生态给国家造成损失的，设区的市以上地方人民政府或者其指定的部门、机构应当组织与造成环境污染和生态破坏的企业事业单位和其他生产经营者就损害赔偿进行磋商。
条件义务
-/
def check_68c7c935e7ba_75 : Clause := .duty "污染水环境、破坏水生态给国家造成损失的" "设区的市以上地方人民政府或者其指定的部门、机构" "组织与造成环境污染和生态破坏的企业事业单位和其他生产经营者就损害赔偿进行磋商"
theorem rule_68c7c935e7ba_75 (f : Key → Fact) :
    evaluate check_68c7c935e7ba_75 f = .opposed ↔ Opposed check_68c7c935e7ba_75 f :=
  opposed_iff _ _
example : probes check_68c7c935e7ba_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第八十一条（节选）　因污染水环境、破坏水生态造成损害的，应当依法承担侵权责任。
条件义务
-/
def check_68c7c935e7ba_81 : Clause := .duty "因污染水环境、破坏水生态造成损害的" "" "依法承担侵权责任"
theorem rule_68c7c935e7ba_81 (f : Key → Fact) :
    evaluate check_68c7c935e7ba_81 f = .opposed ↔ Opposed check_68c7c935e7ba_81 f :=
  opposed_iff _ _
example : probes check_68c7c935e7ba_81 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第十七条（节选）　已建项目未配套建设节水设施的，应当在水行政主管部门或者有关部门规定的期限内进行节水设施的配套建设。
条件义务
-/
def check_2ec49ccdef84_17 : Clause := .duty "已建项目未配套建设节水设施的" "" "在水行政主管部门或者有关部门规定的期限内进行节水设施的配套建设"
theorem rule_2ec49ccdef84_17 (f : Key → Fact) :
    evaluate check_2ec49ccdef84_17 f = .opposed ↔ Opposed check_2ec49ccdef84_17 f :=
  opposed_iff _ _
example : probes check_2ec49ccdef84_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第二十条（节选）　地方各级人民政府应当对农业节水项目优先立项，并在资金等方面给予重点扶持。
并列义务
-/
def check_2ec49ccdef84_20 : Clause := .both "地方各级人民政府" "对农业节水项目优先立项" "在资金等方面给予重点扶持"
theorem rule_2ec49ccdef84_20 (f : Key → Fact) :
    evaluate check_2ec49ccdef84_20 f = .opposed ↔ Opposed check_2ec49ccdef84_20 f :=
  opposed_iff _ _
example : probes check_2ec49ccdef84_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第三十一条（节选）　经批准的工程设施的性质、规模、地点、用途确需变更的，建设单位或者个人应当向水行政主管部门重新办理审批手续。
条件义务
-/
def check_8acff79b0580_31 : Clause := .duty "经批准的工程设施的性质、规模、地点、用途确需变更的" "建设单位或者个人" "向水行政主管部门重新办理审批手续"
theorem rule_8acff79b0580_31 (f : Key → Fact) :
    evaluate check_8acff79b0580_31 f = .opposed ↔ Opposed check_8acff79b0580_31 f :=
  opposed_iff _ _
example : probes check_8acff79b0580_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第三十二条（节选）　对河道堤防等水工程设施造成损害或者造成河道淤积的，建设单位或者个人应当负责修复、清淤或者承担维修费用。
条件义务
-/
def check_8acff79b0580_32 : Clause := .duty "对河道堤防等水工程设施造成损害或者造成河道淤积的" "建设单位或者个人" "负责修复、清淤或者承担维修费用"
theorem rule_8acff79b0580_32 (f : Key → Fact) :
    evaluate check_8acff79b0580_32 f = .opposed ↔ Opposed check_8acff79b0580_32 f :=
  opposed_iff _ _
example : probes check_8acff79b0580_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第四十二条（节选）　从事采砂活动的单位和个人需要改变河道采砂许可证规定的事项和内容的，应当依法办理变更手续。
条件义务
-/
def check_8acff79b0580_42 : Clause := .duty "从事采砂活动的单位和个人需要改变河道采砂许可证规定的事项和内容的" "" "依法办理变更手续"
theorem rule_8acff79b0580_42 (f : Key → Fact) :
    evaluate check_8acff79b0580_42 f = .opposed ↔ Opposed check_8acff79b0580_42 f :=
  opposed_iff _ _
example : probes check_8acff79b0580_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第四十条（节选）　受援人申请公证、司法鉴定的，公证机构、司法鉴定机构应当依法减收或者免收公证费、鉴定费。
条件义务
-/
def check_32614bfcebe5_40 : Clause := .duty "受援人申请公证、司法鉴定的" "公证机构、司法鉴定机构" "依法减收或者免收公证费、鉴定费"
theorem rule_32614bfcebe5_40 (f : Key → Fact) :
    evaluate check_32614bfcebe5_40 f = .opposed ↔ Opposed check_32614bfcebe5_40 f :=
  opposed_iff _ _
example : probes check_32614bfcebe5_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第二十一条（节选）　省人民政府水行政主管部门应当会同省有关部门每两年对洪泽湖保护状况进行评估，并向社会公布评估结果。
并列义务
-/
def check_5e510dac9013_21 : Clause := .both "省人民政府水行政主管部门" "会同省有关部门每两年对洪泽湖保护状况进行评估" "向社会公布评估结果"
theorem rule_5e510dac9013_21 (f : Key → Fact) :
    evaluate check_5e510dac9013_21 f = .opposed ↔ Opposed check_5e510dac9013_21 f :=
  opposed_iff _ _
example : probes check_5e510dac9013_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第二十七条（节选）　河湖和航道的清淤疏浚、综合治理工程涉及疏浚砂综合利用的，应当在项目实施方案中明确疏浚砂处置方案。
条件义务
-/
def check_5e510dac9013_27 : Clause := .duty "河湖和航道的清淤疏浚、综合治理工程涉及疏浚砂综合利用的" "" "在项目实施方案中明确疏浚砂处置方案"
theorem rule_5e510dac9013_27 (f : Key → Fact) :
    evaluate check_5e510dac9013_27 f = .opposed ↔ Opposed check_5e510dac9013_27 f :=
  opposed_iff _ _
example : probes check_5e510dac9013_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第七条（节选）　县级以上地方人民政府应当将基础测绘纳入本级国民经济和社会发展规划及年度计划，并将基础测绘工作所需经费列入本级政府预算。
并列义务
-/
def check_c6c452e0011e_7 : Clause := .both "县级以上地方人民政府" "将基础测绘纳入本级国民经济和社会发展规划及年度计划" "将基础测绘工作所需经费列入本级政府预算"
theorem rule_c6c452e0011e_7 (f : Key → Fact) :
    evaluate check_c6c452e0011e_7 f = .opposed ↔ Opposed check_c6c452e0011e_7 f :=
  opposed_iff _ _
example : probes check_c6c452e0011e_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第十二条（节选）　因测绘使用无人机进行摄影的，应当遵守国家航空飞行管制的有关规定。
条件义务
-/
def check_c6c452e0011e_12 : Clause := .duty "因测绘使用无人机进行摄影的" "" "遵守国家航空飞行管制的有关规定"
theorem rule_c6c452e0011e_12 (f : Key → Fact) :
    evaluate check_c6c452e0011e_12 f = .opposed ↔ Opposed check_c6c452e0011e_12 f :=
  opposed_iff _ _
example : probes check_c6c452e0011e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第十四条（节选）　造成测绘设备毁损、灭失的，应当依法给予补偿。
条件义务
-/
def check_c6c452e0011e_14 : Clause := .duty "造成测绘设备毁损、灭失的" "" "依法给予补偿"
theorem rule_c6c452e0011e_14 (f : Key → Fact) :
    evaluate check_c6c452e0011e_14 f = .opposed ↔ Opposed check_c6c452e0011e_14 f :=
  opposed_iff _ _
example : probes check_c6c452e0011e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第十六条（节选）　不动产登记主管部门核发不动产权属证书的附图涉及测绘的，应当由具有相应测绘资质的单位测制。
条件义务
-/
def check_c6c452e0011e_16 : Clause := .duty "不动产登记主管部门核发不动产权属证书的附图涉及测绘的" "" "由具有相应测绘资质的单位测制"
theorem rule_c6c452e0011e_16 (f : Key → Fact) :
    evaluate check_c6c452e0011e_16 f = .opposed ↔ Opposed check_c6c452e0011e_16 f :=
  opposed_iff _ _
example : probes check_c6c452e0011e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第十九条（节选）　有关单位和个人需要查询测绘成果的，测绘地理信息主管部门应当提供便利。
条件义务
-/
def check_c6c452e0011e_19 : Clause := .duty "有关单位和个人需要查询测绘成果的" "测绘地理信息主管部门" "提供便利"
theorem rule_c6c452e0011e_19 (f : Key → Fact) :
    evaluate check_c6c452e0011e_19 f = .opposed ↔ Opposed check_c6c452e0011e_19 f :=
  opposed_iff _ _
example : probes check_c6c452e0011e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第二十条（节选）　确需复制、转让、转借测绘成果的，应当经该测绘成果提供部门或者权利人同意。
条件义务
-/
def check_c6c452e0011e_20 : Clause := .duty "确需复制、转让、转借测绘成果的" "" "经该测绘成果提供部门或者权利人同意"
theorem rule_c6c452e0011e_20 (f : Key → Fact) :
    evaluate check_c6c452e0011e_20 f = .opposed ↔ Opposed check_c6c452e0011e_20 f :=
  opposed_iff _ _
example : probes check_c6c452e0011e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第三十七条（节选）　测绘地理信息主管部门应当会同有关部门定期组织开展涉水、大气、植被、土壤、矿产、地面沉降等生态保护地理国情专题监测，并按照要求及时提供。
并列义务
-/
def check_c6c452e0011e_37 : Clause := .both "测绘地理信息主管部门" "会同有关部门定期组织开展涉水、大气、植被、土壤、矿产、地面沉降等生态保护地理国情专题监测" "按照要求及时提供"
theorem rule_c6c452e0011e_37 (f : Key → Fact) :
    evaluate check_c6c452e0011e_37 f = .opposed ↔ Opposed check_c6c452e0011e_37 f :=
  opposed_iff _ _
example : probes check_c6c452e0011e_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第四十九条（节选）　测绘地理信息项目实行招标、政府采购的，应当按照相关法律、法规的规定执行。
条件义务
-/
def check_c6c452e0011e_49 : Clause := .duty "测绘地理信息项目实行招标、政府采购的" "" "按照相关法律、法规的规定执行"
theorem rule_c6c452e0011e_49 (f : Key → Fact) :
    evaluate check_c6c452e0011e_49 f = .opposed ↔ Opposed check_c6c452e0011e_49 f :=
  opposed_iff _ _
example : probes check_c6c452e0011e_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第二十五条（节选）　海域使用权依法继承、转让、出租的，不得擅自改变海域用途和法律、法规规定的使用条件。
条件禁止
-/
def check_4a1e892b9c1c_25 : Clause := .ban "海域使用权依法继承、转让、出租的" "" "擅自改变海域用途和法律、法规规定的使用条件"
theorem rule_4a1e892b9c1c_25 (f : Key → Fact) :
    evaluate check_4a1e892b9c1c_25 f = .opposed ↔ Opposed check_4a1e892b9c1c_25 f :=
  opposed_iff _ _
example : probes check_4a1e892b9c1c_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第五条（节选）　船舶污染事故给渔业造成损害的，应当吸收渔业渔政主管部门参与调查处理。
条件义务
-/
def check_aed9ba28e3b9_5 : Clause := .duty "船舶污染事故给渔业造成损害的" "" "吸收渔业渔政主管部门参与调查处理"
theorem rule_aed9ba28e3b9_5 (f : Key → Fact) :
    evaluate check_aed9ba28e3b9_5 f = .opposed ↔ Opposed check_aed9ba28e3b9_5 f :=
  opposed_iff _ _
example : probes check_aed9ba28e3b9_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第二十七条（节选）　未作约定或者约定不明确的，应当作有利于消费者的解释。
条件义务
-/
def check_5105daa0642a_27 : Clause := .duty "未作约定或者约定不明确的" "" "作有利于消费者的解释"
theorem rule_5105daa0642a_27 (f : Key → Fact) :
    evaluate check_5105daa0642a_27 f = .opposed ↔ Opposed check_5105daa0642a_27 f :=
  opposed_iff _ _
example : probes check_5105daa0642a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第二十九条（节选）　消防专项规划不适应经济和社会发展需要的，应当及时修改。
条件义务
-/
def check_01a9c73ee46d_29 : Clause := .duty "消防专项规划不适应经济和社会发展需要的" "" "及时修改"
theorem rule_01a9c73ee46d_29 (f : Key → Fact) :
    evaluate check_01a9c73ee46d_29 f = .opposed ↔ Opposed check_01a9c73ee46d_29 f :=
  opposed_iff _ _
example : probes check_01a9c73ee46d_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第三十条（节选）　建设项目符合详细规划中明确的消防安全布局的，相关主管部门应当依法核发用地预审与选址意见书、建设用地规划许可证、建设工程规划许可证。
条件义务
-/
def check_01a9c73ee46d_30 : Clause := .duty "建设项目符合详细规划中明确的消防安全布局的" "相关主管部门" "依法核发用地预审与选址意见书、建设用地规划许可证、建设工程规划许可证"
theorem rule_01a9c73ee46d_30 (f : Key → Fact) :
    evaluate check_01a9c73ee46d_30 f = .opposed ↔ Opposed check_01a9c73ee46d_30 f :=
  opposed_iff _ _
example : probes check_01a9c73ee46d_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第四十条（节选）　单位自身不具备维护保养检测能力的，应当委托符合从业条件的消防技术服务机构或者具有相应资质的消防设施施工单位对消防设施进行维护保养和检测。
条件义务
-/
def check_01a9c73ee46d_40 : Clause := .duty "单位自身不具备维护保养检测能力的" "" "委托符合从业条件的消防技术服务机构或者具有相应资质的消防设施施工单位对消防设施进行维护保养和检测"
theorem rule_01a9c73ee46d_40 (f : Key → Fact) :
    evaluate check_01a9c73ee46d_40 f = .opposed ↔ Opposed check_01a9c73ee46d_40 f :=
  opposed_iff _ _
example : probes check_01a9c73ee46d_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第二十条（节选）　渔业港口经营性收费依法实行政府指导价或者政府定价的，渔业港口经营人应当按照规定执行。
条件义务
-/
def check_8b440ac3f355_20 : Clause := .duty "渔业港口经营性收费依法实行政府指导价或者政府定价的" "渔业港口经营人" "按照规定执行"
theorem rule_8b440ac3f355_20 (f : Key → Fact) :
    evaluate check_8b440ac3f355_20 f = .opposed ↔ Opposed check_8b440ac3f355_20 f :=
  opposed_iff _ _
example : probes check_8b440ac3f355_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第三十一条（节选）　渔业船舶的光船租赁、抵押或者登记内容发生变更的，应当向原登记发证机关申请办理相关登记。
条件义务
-/
def check_8b440ac3f355_31 : Clause := .duty "渔业船舶的光船租赁、抵押或者登记内容发生变更的" "" "向原登记发证机关申请办理相关登记"
theorem rule_8b440ac3f355_31 (f : Key → Fact) :
    evaluate check_8b440ac3f355_31 f = .opposed ↔ Opposed check_8b440ac3f355_31 f :=
  opposed_iff _ _
example : probes check_8b440ac3f355_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第三十八条（节选）　海洋渔业船舶安装海洋渔业安全生产信息系统通信终端设备的，应当给予财政补贴。
条件义务
-/
def check_8b440ac3f355_38 : Clause := .duty "海洋渔业船舶安装海洋渔业安全生产信息系统通信终端设备的" "" "给予财政补贴"
theorem rule_8b440ac3f355_38 (f : Key → Fact) :
    evaluate check_8b440ac3f355_38 f = .opposed ↔ Opposed check_8b440ac3f355_38 f :=
  opposed_iff _ _
example : probes check_8b440ac3f355_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第三十三条（节选）　渔业船舶未依法取得有效证书、不符合适航要求、船载网具与捕捞许可证核准的作业类型不符的，不得离港从事渔业活动。
条件禁止
-/
def check_9467bd115ba2_33 : Clause := .ban "渔业船舶未依法取得有效证书、不符合适航要求、船载网具与捕捞许可证核准的作业类型不符的" "" "离港从事渔业活动"
theorem rule_9467bd115ba2_33 (f : Key → Fact) :
    evaluate check_9467bd115ba2_33 f = .opposed ↔ Opposed check_9467bd115ba2_33 f :=
  opposed_iff _ _
example : probes check_9467bd115ba2_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第七条（节选）　水行政主管部门应当根据实际情况的变化对湖泊保护规划进行修订和调整，并报原批准机关批准。
并列义务
-/
def check_d6e230d5e98c_7 : Clause := .both "水行政主管部门" "根据实际情况的变化对湖泊保护规划进行修订和调整" "报原批准机关批准"
theorem rule_d6e230d5e98c_7 (f : Key → Fact) :
    evaluate check_d6e230d5e98c_7 f = .opposed ↔ Opposed check_d6e230d5e98c_7 f :=
  opposed_iff _ _
example : probes check_d6e230d5e98c_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第十八条（节选）　自然资源主管部门办理自然资源权属登记涉及湿地的，应当按照规定记载湿地的地理坐标、空间范围、类型、面积等信息。
条件义务
-/
def check_76bd6ac33b75_18 : Clause := .duty "自然资源主管部门办理自然资源权属登记涉及湿地的" "" "按照规定记载湿地的地理坐标、空间范围、类型、面积等信息"
theorem rule_76bd6ac33b75_18 (f : Key → Fact) :
    evaluate check_76bd6ac33b75_18 f = .opposed ↔ Opposed check_76bd6ac33b75_18 f :=
  opposed_iff _ _
example : probes check_76bd6ac33b75_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第二十条（节选）　占用省级重要湿地没有条件恢复或者重建的，应当依法缴纳湿地恢复费。
条件义务
-/
def check_76bd6ac33b75_20 : Clause := .duty "占用省级重要湿地没有条件恢复或者重建的" "" "依法缴纳湿地恢复费"
theorem rule_76bd6ac33b75_20 (f : Key → Fact) :
    evaluate check_76bd6ac33b75_20 f = .opposed ↔ Opposed check_76bd6ac33b75_20 f :=
  opposed_iff _ _
example : probes check_76bd6ac33b75_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第四十一条（节选）　市场监管部门应当加强对燃气燃烧器具、软管、减压阀、燃气泄漏安全保护装置产品的监管，并公布不合格产品名单。
并列义务
-/
def check_bd58f25bb91e_41 : Clause := .both "市场监管部门" "加强对燃气燃烧器具、软管、减压阀、燃气泄漏安全保护装置产品的监管" "公布不合格产品名单"
theorem rule_bd58f25bb91e_41 (f : Key → Fact) :
    evaluate check_bd58f25bb91e_41 f = .opposed ↔ Opposed check_bd58f25bb91e_41 f :=
  opposed_iff _ _
example : probes check_bd58f25bb91e_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第四十七条（节选）　建设工程施工可能影响燃气设施安全的，建设单位、施工单位应当与燃气经营者协商采取相应的安全保护措施。
条件义务
-/
def check_bd58f25bb91e_47 : Clause := .duty "建设工程施工可能影响燃气设施安全的" "建设单位、施工单位" "与燃气经营者协商采取相应的安全保护措施"
theorem rule_bd58f25bb91e_47 (f : Key → Fact) :
    evaluate check_bd58f25bb91e_47 f = .opposed ↔ Opposed check_bd58f25bb91e_47 f :=
  opposed_iff _ _
example : probes check_bd58f25bb91e_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第四十三条（节选）　物业服务企业应当对其管理区域内公共场所、公用设施的病媒生物实施预防控制，并在物业服务合同中载明。
并列义务
-/
def check_2229c3ad0e74_43 : Clause := .both "物业服务企业" "对其管理区域内公共场所、公用设施的病媒生物实施预防控制" "在物业服务合同中载明"
theorem rule_2229c3ad0e74_43 (f : Key → Fact) :
    evaluate check_2229c3ad0e74_43 f = .opposed ↔ Opposed check_2229c3ad0e74_43 f :=
  opposed_iff _ _
example : probes check_2229c3ad0e74_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第十九条（节选）　业主委员会应当做好业主大会会议记录，并妥善保存。
并列义务
-/
def check_4ba1afce5484_19 : Clause := .both "业主委员会" "做好业主大会会议记录" "妥善保存"
theorem rule_4ba1afce5484_19 (f : Key → Fact) :
    evaluate check_4ba1afce5484_19 f = .opposed ↔ Opposed check_4ba1afce5484_19 f :=
  opposed_iff _ _
example : probes check_4ba1afce5484_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第三十六条（节选）　物业服务用房设置在住宅楼内的，应当具有独立的通道。
条件义务
-/
def check_4ba1afce5484_36 : Clause := .duty "物业服务用房设置在住宅楼内的" "" "具有独立的通道"
theorem rule_4ba1afce5484_36 (f : Key → Fact) :
    evaluate check_4ba1afce5484_36 f = .opposed ↔ Opposed check_4ba1afce5484_36 f :=
  opposed_iff _ _
example : probes check_4ba1afce5484_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第四十九条（节选）　价格行政主管部门应当每三年内对物业服务等级标准以及相应的基准价与浮动幅度进行评估，并根据评估结果适时调整。
并列义务
-/
def check_4ba1afce5484_49 : Clause := .both "价格行政主管部门" "每三年内对物业服务等级标准以及相应的基准价与浮动幅度进行评估" "根据评估结果适时调整"
theorem rule_4ba1afce5484_49 (f : Key → Fact) :
    evaluate check_4ba1afce5484_49 f = .opposed ↔ Opposed check_4ba1afce5484_49 f :=
  opposed_iff _ _
example : probes check_4ba1afce5484_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第六十五条（节选）　在物业管理区域内公共、共用车库、道路、场地停放汽车的，应当根据业主大会或者业主大会授权的业主委员会决定交纳汽车停放费。
条件义务
-/
def check_4ba1afce5484_65 : Clause := .duty "在物业管理区域内公共、共用车库、道路、场地停放汽车的" "" "根据业主大会或者业主大会授权的业主委员会决定交纳汽车停放费"
theorem rule_4ba1afce5484_65 (f : Key → Fact) :
    evaluate check_4ba1afce5484_65 f = .opposed ↔ Opposed check_4ba1afce5484_65 f :=
  opposed_iff _ _
example : probes check_4ba1afce5484_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第七十一条（节选）　业主或者物业使用人对住宅装饰装修的，应当事先告知物业服务企业。
条件义务
-/
def check_4ba1afce5484_71 : Clause := .duty "业主或者物业使用人对住宅装饰装修的" "" "事先告知物业服务企业"
theorem rule_4ba1afce5484_71 (f : Key → Fact) :
    evaluate check_4ba1afce5484_71 f = .opposed ↔ Opposed check_4ba1afce5484_71 f :=
  opposed_iff _ _
example : probes check_4ba1afce5484_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第七十四条（节选）　物业存在安全隐患、严重影响市容或者妨碍他人正常使用的，业主、物业使用人或者物业服务企业应当及时维修、养护或者采取防范措施。
条件义务
-/
def check_4ba1afce5484_74 : Clause := .duty "物业存在安全隐患、严重影响市容或者妨碍他人正常使用的" "业主、物业使用人或者物业服务企业" "及时维修、养护或者采取防范措施"
theorem rule_4ba1afce5484_74 (f : Key → Fact) :
    evaluate check_4ba1afce5484_74 f = .opposed ↔ Opposed check_4ba1afce5484_74 f :=
  opposed_iff _ _
example : probes check_4ba1afce5484_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第十条（节选）　销售、转让使用过的特种设备的，应当向购买者或者受让者提供原使用单位的特种设备使用登记注销证明、安全技术档案和监督检验或者定期检验合格证明。
条件义务
-/
def check_0f7841316b79_10 : Clause := .duty "销售、转让使用过的特种设备的" "" "向购买者或者受让者提供原使用单位的特种设备使用登记注销证明、安全技术档案和监督检验或者定期检验合格证明"
theorem rule_0f7841316b79_10 (f : Key → Fact) :
    evaluate check_0f7841316b79_10 f = .opposed ↔ Opposed check_0f7841316b79_10 f :=
  opposed_iff _ _
example : probes check_0f7841316b79_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第十四条（节选）　特种设备拟暂停使用一年以上的，特种设备使用单位应当书面告知使用登记的特种设备安全监督管理部门。
条件义务
-/
def check_0f7841316b79_14 : Clause := .duty "特种设备拟暂停使用一年以上的" "特种设备使用单位" "书面告知使用登记的特种设备安全监督管理部门"
theorem rule_0f7841316b79_14 (f : Key → Fact) :
    evaluate check_0f7841316b79_14 f = .opposed ↔ Opposed check_0f7841316b79_14 f :=
  opposed_iff _ _
example : probes check_0f7841316b79_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第十三条（节选）　逾期不完成献血计划的，不得评为文明单位。
条件禁止
-/
def check_1d40a7474914_13 : Clause := .ban "逾期不完成献血计划的" "" "评为文明单位"
theorem rule_1d40a7474914_13 (f : Key → Fact) :
    evaluate check_1d40a7474914_13 f = .opposed ↔ Opposed check_1d40a7474914_13 f :=
  opposed_iff _ _
example : probes check_1d40a7474914_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第九条（节选）　确需变更的，应当经原批准机关批准。
条件义务
-/
def check_d0f5e6a79d4f_9 : Clause := .duty "确需变更的" "" "经原批准机关批准"
theorem rule_d0f5e6a79d4f_9 (f : Key → Fact) :
    evaluate check_d0f5e6a79d4f_9 f = .opposed ↔ Opposed check_d0f5e6a79d4f_9 f :=
  opposed_iff _ _
example : probes check_d0f5e6a79d4f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第二十三条（节选）　因科学研究等特殊需要采伐珍贵树木的，应当经林业行政主管部门批准。
条件义务
-/
def check_d0f5e6a79d4f_23 : Clause := .duty "因科学研究等特殊需要采伐珍贵树木的" "" "经林业行政主管部门批准"
theorem rule_d0f5e6a79d4f_23 (f : Key → Fact) :
    evaluate check_d0f5e6a79d4f_23 f = .opposed ↔ Opposed check_d0f5e6a79d4f_23 f :=
  opposed_iff _ _
example : probes check_d0f5e6a79d4f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第二十四条（节选）　属于国家级、省级生态公益林的，应当依法报经省林业行政主管部门审批。
条件义务
-/
def check_d0f5e6a79d4f_24 : Clause := .duty "属于国家级、省级生态公益林的" "" "依法报经省林业行政主管部门审批"
theorem rule_d0f5e6a79d4f_24 (f : Key → Fact) :
    evaluate check_d0f5e6a79d4f_24 f = .opposed ↔ Opposed check_d0f5e6a79d4f_24 f :=
  opposed_iff _ _
example : probes check_d0f5e6a79d4f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第六条（节选）　设区的市、县级人民政府应当结合本行政区域实际情况依法确定大气、噪声等污染防治具体监管部门，并按照有关规定纳入行政权力事项清单。
并列义务
-/
def check_494db03361b4_6 : Clause := .both "设区的市、县级人民政府" "结合本行政区域实际情况依法确定大气、噪声等污染防治具体监管部门" "按照有关规定纳入行政权力事项清单"
theorem rule_494db03361b4_6 (f : Key → Fact) :
    evaluate check_494db03361b4_6 f = .opposed ↔ Opposed check_494db03361b4_6 f :=
  opposed_iff _ _
example : probes check_494db03361b4_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第六十一条（节选）　建筑物外墙采用反光材料的，应当符合国家和省有关规定和标准。
条件义务
-/
def check_494db03361b4_61 : Clause := .duty "建筑物外墙采用反光材料的" "" "符合国家和省有关规定和标准"
theorem rule_494db03361b4_61 (f : Key → Fact) :
    evaluate check_494db03361b4_61 f = .opposed ↔ Opposed check_494db03361b4_61 f :=
  opposed_iff _ _
example : probes check_494db03361b4_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第七十五条（节选）　省生态环境主管部门应当根据国家有关规定向温室气体重点排放单位分配碳排放配额，并加强对碳排放配额清缴情况的监督管理和温室气体排放报告的核查。
并列义务
-/
def check_494db03361b4_75 : Clause := .both "省生态环境主管部门" "根据国家有关规定向温室气体重点排放单位分配碳排放配额" "加强对碳排放配额清缴情况的监督管理和温室气体排放报告的核查"
theorem rule_494db03361b4_75 (f : Key → Fact) :
    evaluate check_494db03361b4_75 f = .opposed ↔ Opposed check_494db03361b4_75 f :=
  opposed_iff _ _
example : probes check_494db03361b4_75 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第二十五条（节选）　具有独立法人资格的发电企业或者符合相关规定的分布式发电项目要求将生产的电力并网运行的，电网企业应当接受。
条件义务
-/
def check_f19cabe5c762_25 : Clause := .duty "具有独立法人资格的发电企业或者符合相关规定的分布式发电项目要求将生产的电力并网运行的" "电网企业" "接受"
theorem rule_f19cabe5c762_25 (f : Key → Fact) :
    evaluate check_f19cabe5c762_25 f = .opposed ↔ Opposed check_f19cabe5c762_25 f :=
  opposed_iff _ _
example : probes check_f19cabe5c762_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第二十八条（节选）　在非现场监督中发现存在违法违规问题的，相关行政部门应当组织现场监督。
条件义务
-/
def check_c4ffbea6240c_28 : Clause := .duty "在非现场监督中发现存在违法违规问题的" "相关行政部门" "组织现场监督"
theorem rule_c4ffbea6240c_28 (f : Key → Fact) :
    evaluate check_c4ffbea6240c_28 f = .opposed ↔ Opposed check_c4ffbea6240c_28 f :=
  opposed_iff _ _
example : probes check_c4ffbea6240c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第三十二条（节选）　法人和非法人组织被列入严重失信主体名单的，行业领域信用管理部门应当在负有责任的法定代表人、主要负责人、实际控制人和其他直接责任人的个人信用记录中同步标注。
条件义务
-/
def check_1e7b9c7ee0a1_32 : Clause := .duty "法人和非法人组织被列入严重失信主体名单的" "行业领域信用管理部门" "在负有责任的法定代表人、主要负责人、实际控制人和其他直接责任人的个人信用记录中同步标注"
theorem rule_1e7b9c7ee0a1_32 (f : Key → Fact) :
    evaluate check_1e7b9c7ee0a1_32 f = .opposed ↔ Opposed check_1e7b9c7ee0a1_32 f :=
  opposed_iff _ _
example : probes check_1e7b9c7ee0a1_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
