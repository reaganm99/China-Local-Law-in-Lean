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

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第二十条（节选）　利用档案涉及国家秘密、知识产权、个人信息的，应当遵守有关法律法规的规定。
条件义务
-/
def check_8a4430e6e9e7_20 : Clause := .duty "利用档案涉及国家秘密、知识产权、个人信息的" "" "遵守有关法律法规的规定"
theorem rule_8a4430e6e9e7_20 (f : Key → Fact) :
    evaluate check_8a4430e6e9e7_20 f = .opposed ↔ Opposed check_8a4430e6e9e7_20 f :=
  opposed_iff _ _
example : probes check_8a4430e6e9e7_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第十二条（节选）　森林公园经批准合并或者改变经营范围的，应当自批准之日起十二个月内完成总体规划修编工作。
条件义务
-/
def check_38973eedc423_12 : Clause := .duty "森林公园经批准合并或者改变经营范围的" "" "自批准之日起十二个月内完成总体规划修编工作"
theorem rule_38973eedc423_12 (f : Key → Fact) :
    evaluate check_38973eedc423_12 f = .opposed ↔ Opposed check_38973eedc423_12 f :=
  opposed_iff _ _
example : probes check_38973eedc423_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第十四条（节选）　因特殊情况需要修订森林公园总体规划的，应当报原审批机关批准。
条件义务
-/
def check_38973eedc423_14 : Clause := .duty "因特殊情况需要修订森林公园总体规划的" "" "报原审批机关批准"
theorem rule_38973eedc423_14 (f : Key → Fact) :
    evaluate check_38973eedc423_14 f = .opposed ↔ Opposed check_38973eedc423_14 f :=
  opposed_iff _ _
example : probes check_38973eedc423_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第十二条（节选）　因景区、景点开发建设或者林相抚育改造确需采伐林木的，应当按照规定程序报省人民政府林业行政管理部门批准。
条件义务
-/
def check_74947b0dd3d5_12 : Clause := .duty "因景区、景点开发建设或者林相抚育改造确需采伐林木的" "" "按照规定程序报省人民政府林业行政管理部门批准"
theorem rule_74947b0dd3d5_12 (f : Key → Fact) :
    evaluate check_74947b0dd3d5_12 f = .opposed ↔ Opposed check_74947b0dd3d5_12 f :=
  opposed_iff _ _
example : probes check_74947b0dd3d5_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第十一条（节选）　机场运营机构、航空运输企业以及其他驻场单位应当按照各自的职责共同保障机场的安全运营，并承担相应的安全责任。
并列义务
-/
def check_98fe292538e0_11 : Clause := .both "机场运营机构、航空运输企业以及其他驻场单位" "按照各自的职责共同保障机场的安全运营" "承担相应的安全责任"
theorem rule_98fe292538e0_11 (f : Key → Fact) :
    evaluate check_98fe292538e0_11 f = .opposed ↔ Opposed check_98fe292538e0_11 f :=
  opposed_iff _ _
example : probes check_98fe292538e0_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文节选
第九条（节选）　县级以上人民政府应当依法保障新建、改建、扩建水文站房、监测场地、专用道路等水文设施用地，并对已建成的水文设施用地进行确权划界。
并列义务
-/
def check_989158f71ca5_9 : Clause := .both "县级以上人民政府" "依法保障新建、改建、扩建水文站房、监测场地、专用道路等水文设施用地" "对已建成的水文设施用地进行确权划界"
theorem rule_989158f71ca5_9 (f : Key → Fact) :
    evaluate check_989158f71ca5_9 f = .opposed ↔ Opposed check_989158f71ca5_9 f :=
  opposed_iff _ _
example : probes check_989158f71ca5_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文节选
第十二条（节选）　水文机构编制水文情报预报预警需要使用自然资源、生态环境、交通运输、气象、通信、电力等单位相关资料的，有关单位应当及时提供。
条件义务
-/
def check_989158f71ca5_12 : Clause := .duty "水文机构编制水文情报预报预警需要使用自然资源、生态环境、交通运输、气象、通信、电力等单位相关资料的" "有关单位" "及时提供"
theorem rule_989158f71ca5_12 (f : Key → Fact) :
    evaluate check_989158f71ca5_12 f = .opposed ↔ Opposed check_989158f71ca5_12 f :=
  opposed_iff _ _
example : probes check_989158f71ca5_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文节选
第十五条（节选）　从事水资源论证、工程设计以及科学研究等使用水文监测资料的，应当按照有关规定在成果中注明资料来源。
条件义务
-/
def check_989158f71ca5_15 : Clause := .duty "从事水资源论证、工程设计以及科学研究等使用水文监测资料的" "" "按照有关规定在成果中注明资料来源"
theorem rule_989158f71ca5_15 (f : Key → Fact) :
    evaluate check_989158f71ca5_15 f = .opposed ↔ Opposed check_989158f71ca5_15 f :=
  opposed_iff _ _
example : probes check_989158f71ca5_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第三十二条（节选）　因采砂作业导致下游国家地表水水质监测断面超标或者饮用水水源地水质明显下降的，应当立即停止采砂作业并及时采取应急处置措施。
条件义务
-/
def check_dae270e2313d_32 : Clause := .duty "因采砂作业导致下游国家地表水水质监测断面超标或者饮用水水源地水质明显下降的" "" "立即停止采砂作业并及时采取应急处置措施"
theorem rule_dae270e2313d_32 (f : Key → Fact) :
    evaluate check_dae270e2313d_32 f = .opposed ↔ Opposed check_dae270e2313d_32 f :=
  opposed_iff _ _
example : probes check_dae270e2313d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第十七条（节选）　因通行不可解体物品的运输车辆造成公路损坏的，应当按照不低于原有技术标准予以修复或者赔偿。
条件义务
-/
def check_58d2dc9e7847_17 : Clause := .duty "因通行不可解体物品的运输车辆造成公路损坏的" "" "按照不低于原有技术标准予以修复或者赔偿"
theorem rule_58d2dc9e7847_17 (f : Key → Fact) :
    evaluate check_58d2dc9e7847_17 f = .opposed ↔ Opposed check_58d2dc9e7847_17 f :=
  opposed_iff _ _
example : probes check_58d2dc9e7847_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第二十六条（节选）　超限超载货运车辆强行冲卡、故意堵塞收费站、扰乱交通秩序的，高速公路经营管理者应当及时报告当地公安机关依法处理。
条件义务
-/
def check_58d2dc9e7847_26 : Clause := .duty "超限超载货运车辆强行冲卡、故意堵塞收费站、扰乱交通秩序的" "高速公路经营管理者" "及时报告当地公安机关依法处理"
theorem rule_58d2dc9e7847_26 (f : Key → Fact) :
    evaluate check_58d2dc9e7847_26 f = .opposed ↔ Opposed check_58d2dc9e7847_26 f :=
  opposed_iff _ _
example : probes check_58d2dc9e7847_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第二十七条（节选）　未经检定或者检定不合格的，不得使用。
条件禁止
-/
def check_58d2dc9e7847_27 : Clause := .ban "未经检定或者检定不合格的" "" "使用"
theorem rule_58d2dc9e7847_27 (f : Key → Fact) :
    evaluate check_58d2dc9e7847_27 f = .opposed ↔ Opposed check_58d2dc9e7847_27 f :=
  opposed_iff _ _
example : probes check_58d2dc9e7847_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第三十条（节选）　湖区市、县（市、区）人民政府应当合理规划和设置船舶废油、粪便、污水、垃圾等污染物、废弃物收集设施，并对收集的污染物和废弃物进行无害化处理和资源化利用。
并列义务
-/
def check_d5d34d1941fb_30 : Clause := .both "湖区市、县（市、区）人民政府" "合理规划和设置船舶废油、粪便、污水、垃圾等污染物、废弃物收集设施" "对收集的污染物和废弃物进行无害化处理和资源化利用"
theorem rule_d5d34d1941fb_30 (f : Key → Fact) :
    evaluate check_d5d34d1941fb_30 f = .opposed ↔ Opposed check_d5d34d1941fb_30 f :=
  opposed_iff _ _
example : probes check_d5d34d1941fb_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第二十四条（节选）　使用财政资金的新建、改建、扩建项目需要使用卫星导航服务的，应当推广使用北斗卫星导航服务。
条件义务
-/
def check_9f50402cc913_24 : Clause := .duty "使用财政资金的新建、改建、扩建项目需要使用卫星导航服务的" "" "推广使用北斗卫星导航服务"
theorem rule_9f50402cc913_24 (f : Key → Fact) :
    evaluate check_9f50402cc913_24 f = .opposed ↔ Opposed check_9f50402cc913_24 f :=
  opposed_iff _ _
example : probes check_9f50402cc913_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第二十八条（节选）　经营者以预收款方式提供商品或者服务的，应当与消费者明确约定经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任、争议解决等事项。
条件义务
-/
def check_9719d3949c56_28 : Clause := .duty "经营者以预收款方式提供商品或者服务的" "" "与消费者明确约定经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任、争议解决等事项"
theorem rule_9719d3949c56_28 (f : Key → Fact) :
    evaluate check_9719d3949c56_28 f = .opposed ↔ Opposed check_9719d3949c56_28 f :=
  opposed_iff _ _
example : probes check_9719d3949c56_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第三十三条（节选）　美容美发达不到约定效果的，应当按照消费者的要求予以重作或者退还已收取的费用。
条件义务
-/
def check_9719d3949c56_33 : Clause := .duty "美容美发达不到约定效果的" "" "按照消费者的要求予以重作或者退还已收取的费用"
theorem rule_9719d3949c56_33 (f : Key → Fact) :
    evaluate check_9719d3949c56_33 f = .opposed ↔ Opposed check_9719d3949c56_33 f :=
  opposed_iff _ _
example : probes check_9719d3949c56_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第四十一条（节选）　接受委托代收费用的，不得向最终用户收取额外费用。
条件禁止
-/
def check_9719d3949c56_41 : Clause := .ban "接受委托代收费用的" "" "向最终用户收取额外费用"
theorem rule_9719d3949c56_41 (f : Key → Fact) :
    evaluate check_9719d3949c56_41 f = .opposed ↔ Opposed check_9719d3949c56_41 f :=
  opposed_iff _ _
example : probes check_9719d3949c56_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省涉案物价格认定若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f5cb9722628
原文节选
第五条（节选）　需要对涉案物作出真伪鉴定或者出具技术、质量检测报告的，提出机关应当先委托有关鉴定机构或者检测机构进行真伪鉴定或者技术、质量检测。
条件义务
-/
def check_98b21cedf5d7_5 : Clause := .duty "需要对涉案物作出真伪鉴定或者出具技术、质量检测报告的" "提出机关" "先委托有关鉴定机构或者检测机构进行真伪鉴定或者技术、质量检测"
theorem rule_98b21cedf5d7_5 (f : Key → Fact) :
    evaluate check_98b21cedf5d7_5 f = .opposed ↔ Opposed check_98b21cedf5d7_5 f :=
  opposed_iff _ _
example : probes check_98b21cedf5d7_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省涉案物价格认定若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f5cb9722628
原文节选
第六条（节选）　材料不齐全的，价格认定机构应当一次性书面告知提出机关予以补充。
条件义务
-/
def check_98b21cedf5d7_6 : Clause := .duty "材料不齐全的" "价格认定机构" "一次性书面告知提出机关予以补充"
theorem rule_98b21cedf5d7_6 (f : Key → Fact) :
    evaluate check_98b21cedf5d7_6 f = .opposed ↔ Opposed check_98b21cedf5d7_6 f :=
  opposed_iff _ _
example : probes check_98b21cedf5d7_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省涉案物价格认定若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f5cb9722628
原文节选
第十条（节选）　提出机关书面提出中止价格认定或者因不可抗力等原因导致价格认定工作暂时无法正常进行的，价格认定机构应当中止涉案物价格认定。
条件义务
-/
def check_98b21cedf5d7_10 : Clause := .duty "提出机关书面提出中止价格认定或者因不可抗力等原因导致价格认定工作暂时无法正常进行的" "价格认定机构" "中止涉案物价格认定"
theorem rule_98b21cedf5d7_10 (f : Key → Fact) :
    evaluate check_98b21cedf5d7_10 f = .opposed ↔ Opposed check_98b21cedf5d7_10 f :=
  opposed_iff _ _
example : probes check_98b21cedf5d7_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省涉案物价格认定若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f5cb9722628
原文节选
第十一条（节选）　提出机关书面提出终止价格认定或者因不可抗力等原因导致价格认定工作无法继续进行的，价格认定机构应当终止涉案物价格认定。
条件义务
-/
def check_98b21cedf5d7_11 : Clause := .duty "提出机关书面提出终止价格认定或者因不可抗力等原因导致价格认定工作无法继续进行的" "价格认定机构" "终止涉案物价格认定"
theorem rule_98b21cedf5d7_11 (f : Key → Fact) :
    evaluate check_98b21cedf5d7_11 f = .opposed ↔ Opposed check_98b21cedf5d7_11 f :=
  opposed_iff _ _
example : probes check_98b21cedf5d7_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第四十条（节选）　湘江流域县级人民政府应当逐步为本行政区域内的农村居民点配备污水、垃圾收集设施，并对收集的污水、垃圾进行集中处理和资源化利用。
并列义务
-/
def check_e44140fc931c_40 : Clause := .both "湘江流域县级人民政府" "逐步为本行政区域内的农村居民点配备污水、垃圾收集设施" "对收集的污水、垃圾进行集中处理和资源化利用"
theorem rule_e44140fc931c_40 (f : Key → Fact) :
    evaluate check_e44140fc931c_40 f = .opposed ↔ Opposed check_e44140fc931c_40 f :=
  opposed_iff _ _
example : probes check_e44140fc931c_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第十六条（节选）　检验不合格的，不得使用。
条件禁止
-/
def check_f34796336f02_16 : Clause := .ban "检验不合格的" "" "使用"
theorem rule_f34796336f02_16 (f : Key → Fact) :
    evaluate check_f34796336f02_16 f = .opposed ↔ Opposed check_f34796336f02_16 f :=
  opposed_iff _ _
example : probes check_f34796336f02_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第二十五条（节选）　管道燃气用户逾期不支付燃气费的，应当按照约定支付违约金。
条件义务
-/
def check_f34796336f02_25 : Clause := .duty "管道燃气用户逾期不支付燃气费的" "" "按照约定支付违约金"
theorem rule_f34796336f02_25 (f : Key → Fact) :
    evaluate check_f34796336f02_25 f = .opposed ↔ Opposed check_f34796336f02_25 f :=
  opposed_iff _ _
example : probes check_f34796336f02_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第八条（节选）　物业管理用房、供水、供电、消防等配套设施设备和相关场地共用不能分割的，应当划为一个物业管理区域。
条件义务
-/
def check_f6cb45b649f8_8 : Clause := .duty "物业管理用房、供水、供电、消防等配套设施设备和相关场地共用不能分割的" "" "划为一个物业管理区域"
theorem rule_f6cb45b649f8_8 (f : Key → Fact) :
    evaluate check_f6cb45b649f8_8 f = .opposed ↔ Opposed check_f6cb45b649f8_8 f :=
  opposed_iff _ _
example : probes check_f6cb45b649f8_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第三十八条（节选）　项目经理人不能履行职责或者业主大会、业主委员会要求更换项目经理人的，物业服务企业应当及时更换。
条件义务
-/
def check_f6cb45b649f8_38 : Clause := .duty "项目经理人不能履行职责或者业主大会、业主委员会要求更换项目经理人的" "物业服务企业" "及时更换"
theorem rule_f6cb45b649f8_38 (f : Key → Fact) :
    evaluate check_f6cb45b649f8_38 f = .opposed ↔ Opposed check_f6cb45b649f8_38 f :=
  opposed_iff _ _
example : probes check_f6cb45b649f8_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第五十条（节选）　业主要求承租尚未处置的规划车库、车位的，建设单位不得以只售不租为由拒绝出租。
条件禁止
-/
def check_f6cb45b649f8_50 : Clause := .ban "业主要求承租尚未处置的规划车库、车位的" "建设单位" "以只售不租为由拒绝出租"
theorem rule_f6cb45b649f8_50 (f : Key → Fact) :
    evaluate check_f6cb45b649f8_50 f = .opposed ↔ Opposed check_f6cb45b649f8_50 f :=
  opposed_iff _ _
example : probes check_f6cb45b649f8_50 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第六十九条（节选）　物业服务企业未履行物业服务合同义务或者履行合同不符合约定导致业主人身、财产受到损害的，应当依法承担相应的法律责任。
条件义务
-/
def check_f6cb45b649f8_69 : Clause := .duty "物业服务企业未履行物业服务合同义务或者履行合同不符合约定导致业主人身、财产受到损害的" "" "依法承担相应的法律责任"
theorem rule_f6cb45b649f8_69 (f : Key → Fact) :
    evaluate check_f6cb45b649f8_69 f = .opposed ↔ Opposed check_f6cb45b649f8_69 f :=
  opposed_iff _ _
example : probes check_f6cb45b649f8_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第二十条（节选）　建筑物外表面采用反光材料的，应当符合国家和省有关标准。
条件义务
-/
def check_42e9a6b7bb1e_20 : Clause := .duty "建筑物外表面采用反光材料的" "" "符合国家和省有关标准"
theorem rule_42e9a6b7bb1e_20 (f : Key → Fact) :
    evaluate check_42e9a6b7bb1e_20 f = .opposed ↔ Opposed check_42e9a6b7bb1e_20 f :=
  opposed_iff _ _
example : probes check_42e9a6b7bb1e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第二十二条（节选）　利用溶洞、天坑从事经营活动的，应当做到科学利用与严格保护相结合。
条件义务
-/
def check_42e9a6b7bb1e_22 : Clause := .duty "利用溶洞、天坑从事经营活动的" "" "做到科学利用与严格保护相结合"
theorem rule_42e9a6b7bb1e_22 (f : Key → Fact) :
    evaluate check_42e9a6b7bb1e_22 f = .opposed ↔ Opposed check_42e9a6b7bb1e_22 f :=
  opposed_iff _ _
example : probes check_42e9a6b7bb1e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第十二条（节选）　现场目击者是公职人员、医疗卫生人员的，应当积极参与现场救护。
条件义务
-/
def check_8d908d3a1c8b_12 : Clause := .duty "现场目击者是公职人员、医疗卫生人员的" "" "积极参与现场救护"
theorem rule_8d908d3a1c8b_12 (f : Key → Fact) :
    evaluate check_8d908d3a1c8b_12 f = .opposed ↔ Opposed check_8d908d3a1c8b_12 f :=
  opposed_iff _ _
example : probes check_8d908d3a1c8b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第六条（节选）　设区的市、自治州和县级人民政府应当将批准设立的生猪屠宰场所名单及时向社会公布，并向上一级人民政府备案。
并列义务
-/
def check_05bbd60d7081_6 : Clause := .both "设区的市、自治州和县级人民政府" "将批准设立的生猪屠宰场所名单及时向社会公布" "向上一级人民政府备案"
theorem rule_05bbd60d7081_6 (f : Key → Fact) :
    evaluate check_05bbd60d7081_6 f = .opposed ↔ Opposed check_05bbd60d7081_6 f :=
  opposed_iff _ _
example : probes check_05bbd60d7081_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第二十九条（节选）　当事人拒绝和解、调解或者和解、调解不成的，有关单位应当及时依法作出处理决定。
条件义务
-/
def check_5972eb4140d5_29 : Clause := .duty "当事人拒绝和解、调解或者和解、调解不成的" "有关单位" "及时依法作出处理决定"
theorem rule_5972eb4140d5_29 (f : Key → Fact) :
    evaluate check_5972eb4140d5_29 f = .opposed ↔ Opposed check_5972eb4140d5_29 f :=
  opposed_iff _ _
example : probes check_5972eb4140d5_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第四十四条（节选）　勘查、开采矿产资源给他人造成损害的，应当依法赔偿。
条件义务
-/
def check_f909db27834b_44 : Clause := .duty "勘查、开采矿产资源给他人造成损害的" "" "依法赔偿"
theorem rule_f909db27834b_44 (f : Key → Fact) :
    evaluate check_f909db27834b_44 f = .opposed ↔ Opposed check_f909db27834b_44 f :=
  opposed_iff _ _
example : probes check_f909db27834b_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第三十一条（节选）　县级以上人民政府社会保险、财政等部门以及税务机关应当及时研究处理社会保险监督委员会提出的意见和建议，并将研究处理情况反馈给社会保险监督委员会。
并列义务
-/
def check_6201debd981a_31 : Clause := .both "县级以上人民政府社会保险、财政等部门以及税务机关" "及时研究处理社会保险监督委员会提出的意见和建议" "将研究处理情况反馈给社会保险监督委员会"
theorem rule_6201debd981a_31 (f : Key → Fact) :
    evaluate check_6201debd981a_31 f = .opposed ↔ Opposed check_6201debd981a_31 f :=
  opposed_iff _ _
example : probes check_6201debd981a_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省秸秆综合利用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0571e86607c76
原文节选
第六条（节选）　县（市、区）人民政府应当组织乡镇人民政府、街道办事处以村（居）民委员会的辖区为单位分区域、分时段有序错峰焚烧，并加强指导、巡查和管控。
并列义务
-/
def check_021985285fb8_6 : Clause := .both "县（市、区）人民政府" "组织乡镇人民政府、街道办事处以村（居）民委员会的辖区为单位分区域、分时段有序错峰焚烧" "加强指导、巡查和管控"
theorem rule_021985285fb8_6 (f : Key → Fact) :
    evaluate check_021985285fb8_6 f = .opposed ↔ Opposed check_021985285fb8_6 f :=
  opposed_iff _ _
example : probes check_021985285fb8_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第二十五条（节选）　所有人或者使用人不具备修缮能力的，有关人民政府应当给予帮助。
条件义务
-/
def check_01b09441d620_25 : Clause := .duty "所有人或者使用人不具备修缮能力的" "有关人民政府" "给予帮助"
theorem rule_01b09441d620_25 (f : Key → Fact) :
    evaluate check_01b09441d620_25 f = .opposed ↔ Opposed check_01b09441d620_25 f :=
  opposed_iff _ _
example : probes check_01b09441d620_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第七条（节选）　企业、科研机构、高等学校需要通过上述手段开展细胞采集的，应当委托具有相应资质和条件的医疗机构进行。
条件义务
-/
def check_872ae7fb70a9_7 : Clause := .duty "企业、科研机构、高等学校需要通过上述手段开展细胞采集的" "" "委托具有相应资质和条件的医疗机构进行"
theorem rule_872ae7fb70a9_7 (f : Key → Fact) :
    evaluate check_872ae7fb70a9_7 f = .opposed ↔ Opposed check_872ae7fb70a9_7 f :=
  opposed_iff _ _
example : probes check_872ae7fb70a9_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第十三条（节选）　施工图设计文件确需变更的，应当按照施工图设计文件审查程序重新审查。
条件义务
-/
def check_373c4c22b665_13 : Clause := .duty "施工图设计文件确需变更的" "" "按照施工图设计文件审查程序重新审查"
theorem rule_373c4c22b665_13 (f : Key → Fact) :
    evaluate check_373c4c22b665_13 f = .opposed ↔ Opposed check_373c4c22b665_13 f :=
  opposed_iff _ _
example : probes check_373c4c22b665_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第二十六条（节选）　委托物业服务人实施的，应当在服务合同中约定绿色建筑的运行要求。
条件义务
-/
def check_373c4c22b665_26 : Clause := .duty "委托物业服务人实施的" "" "在服务合同中约定绿色建筑的运行要求"
theorem rule_373c4c22b665_26 (f : Key → Fact) :
    evaluate check_373c4c22b665_26 f = .opposed ↔ Opposed check_373c4c22b665_26 f :=
  opposed_iff _ _
example : probes check_373c4c22b665_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第十九条（节选）　涉及耕地质量建设的项目建设单位应当剥离可能遭到破坏的耕作层土壤，并在项目竣工验收前将耕作层土壤恢复利用。
并列义务
-/
def check_76716ab7445e_19 : Clause := .both "涉及耕地质量建设的项目建设单位" "剥离可能遭到破坏的耕作层土壤" "在项目竣工验收前将耕作层土壤恢复利用"
theorem rule_76716ab7445e_19 (f : Key → Fact) :
    evaluate check_76716ab7445e_19 f = .opposed ↔ Opposed check_76716ab7445e_19 f :=
  opposed_iff _ _
example : probes check_76716ab7445e_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第二十六条（节选）　非农建设项目占用耕地的，有关部门应当征求农业行政主管部门对补充耕地的质量要求的意见。
条件义务
-/
def check_76716ab7445e_26 : Clause := .duty "非农建设项目占用耕地的" "有关部门" "征求农业行政主管部门对补充耕地的质量要求的意见"
theorem rule_76716ab7445e_26 (f : Key → Fact) :
    evaluate check_76716ab7445e_26 f = .opposed ↔ Opposed check_76716ab7445e_26 f :=
  opposed_iff _ _
example : probes check_76716ab7445e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第六条（节选）　设立涉企行政事业性收费的，应当有法律、行政法规依据或者经国务院批准。
条件义务
-/
def check_0e36a742b807_6 : Clause := .duty "设立涉企行政事业性收费的" "" "有法律、行政法规依据或者经国务院批准"
theorem rule_0e36a742b807_6 (f : Key → Fact) :
    evaluate check_0e36a742b807_6 f = .opposed ↔ Opposed check_0e36a742b807_6 f :=
  opposed_iff _ _
example : probes check_0e36a742b807_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第十九条（节选）　行政事业性收费单位合并、分设、改变名称的，应当报同级发展和改革、财政行政管理部门批准后方可收费。
条件义务
-/
def check_0e36a742b807_19 : Clause := .duty "行政事业性收费单位合并、分设、改变名称的" "" "报同级发展和改革、财政行政管理部门批准后方可收费"
theorem rule_0e36a742b807_19 (f : Key → Fact) :
    evaluate check_0e36a742b807_19 f = .opposed ↔ Opposed check_0e36a742b807_19 f :=
  opposed_iff _ _
example : probes check_0e36a742b807_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第十六条（节选）　行政执法机关查处违法行为依法需要给予行政处罚的，必须依照《中华人民共和国行政处罚法》的规定执行。
条件义务
-/
def check_012111d661a3_16 : Clause := .duty "行政执法机关查处违法行为依法需要给予行政处罚的" "" "依照《中华人民共和国行政处罚法》的规定执行"
theorem rule_012111d661a3_16 (f : Key → Fact) :
    evaluate check_012111d661a3_16 f = .opposed ↔ Opposed check_012111d661a3_16 f :=
  opposed_iff _ _
example : probes check_012111d661a3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第二十条（节选）　对违法暂扣财物造成损失的，应当依法赔偿。
条件义务
-/
def check_012111d661a3_20 : Clause := .duty "对违法暂扣财物造成损失的" "" "依法赔偿"
theorem rule_012111d661a3_20 (f : Key → Fact) :
    evaluate check_012111d661a3_20 f = .opposed ↔ Opposed check_012111d661a3_20 f :=
  opposed_iff _ _
example : probes check_012111d661a3_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第十七条（节选）　行政执法监督人员与监督事项有利害关系或者有其他关系可能影响监督事项公正处理的，应当回避。
条件义务
-/
def check_2212b37bff8f_17 : Clause := .duty "行政执法监督人员与监督事项有利害关系或者有其他关系可能影响监督事项公正处理的" "" "回避"
theorem rule_2212b37bff8f_17 (f : Key → Fact) :
    evaluate check_2212b37bff8f_17 f = .opposed ↔ Opposed check_2212b37bff8f_17 f :=
  opposed_iff _ _
example : probes check_2212b37bff8f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第十八条（节选）　见义勇为人员及其近亲属因见义勇为致使人身、财产安全受到威胁的，公安机关和其他有关单位应当予以保护。
条件义务
-/
def check_8e02ce192b2c_18 : Clause := .duty "见义勇为人员及其近亲属因见义勇为致使人身、财产安全受到威胁的" "公安机关和其他有关单位" "予以保护"
theorem rule_8e02ce192b2c_18 (f : Key → Fact) :
    evaluate check_8e02ce192b2c_18 f = .opposed ↔ Opposed check_8e02ce192b2c_18 f :=
  opposed_iff _ _
example : probes check_8e02ce192b2c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第十九条（节选）　县级人大常委会备案审查工作机构认为规范性文件需要修改或者废止的，应当报主任会议研究。
条件义务
-/
def check_2c926628545b_19 : Clause := .duty "县级人大常委会备案审查工作机构认为规范性文件需要修改或者废止的" "" "报主任会议研究"
theorem rule_2c926628545b_19 (f : Key → Fact) :
    evaluate check_2c926628545b_19 f = .opposed ↔ Opposed check_2c926628545b_19 f :=
  opposed_iff _ _
example : probes check_2c926628545b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第二十四条（节选）　受理检举、控告的部门应当及时调查处理，并将调查处理结果告知检举人、控告人。
并列义务
-/
def check_59148009aa74_24 : Clause := .both "受理检举、控告的部门" "及时调查处理" "将调查处理结果告知检举人、控告人"
theorem rule_59148009aa74_24 (f : Key → Fact) :
    evaluate check_59148009aa74_24 f = .opposed ↔ Opposed check_59148009aa74_24 f :=
  opposed_iff _ _
example : probes check_59148009aa74_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第十五条（节选）　运用新技术试办《电信业务分类目录》未列出的新型电信业务的，应当向省通信管理机构备案。
条件义务
-/
def check_7fc5fe70fe96_15 : Clause := .duty "运用新技术试办《电信业务分类目录》未列出的新型电信业务的" "" "向省通信管理机构备案"
theorem rule_7fc5fe70fe96_15 (f : Key → Fact) :
    evaluate check_7fc5fe70fe96_15 f = .opposed ↔ Opposed check_7fc5fe70fe96_15 f :=
  opposed_iff _ _
example : probes check_7fc5fe70fe96_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第十七条（节选）　通信用户不提供真实身份信息的，通信业务经营者不得为其提供通信服务。
条件禁止
-/
def check_7fc5fe70fe96_17 : Clause := .ban "通信用户不提供真实身份信息的" "通信业务经营者" "为其提供通信服务"
theorem rule_7fc5fe70fe96_17 (f : Key → Fact) :
    evaluate check_7fc5fe70fe96_17 f = .opposed ↔ Opposed check_7fc5fe70fe96_17 f :=
  opposed_iff _ _
example : probes check_7fc5fe70fe96_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第四十三条（节选）　确因特殊情况需要改动、迁移的，应当与通信设施所有人协商一致后方可施工。
条件义务
-/
def check_7fc5fe70fe96_43 : Clause := .duty "确因特殊情况需要改动、迁移的" "" "与通信设施所有人协商一致后方可施工"
theorem rule_7fc5fe70fe96_43 (f : Key → Fact) :
    evaluate check_7fc5fe70fe96_43 f = .opposed ↔ Opposed check_7fc5fe70fe96_43 f :=
  opposed_iff _ _
example : probes check_7fc5fe70fe96_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第二十三条（节选）　登记信息发生变化的，应当及时办理变更或者注销手续。
条件义务
-/
def check_32d2c9be3bea_23 : Clause := .duty "登记信息发生变化的" "" "及时办理变更或者注销手续"
theorem rule_32d2c9be3bea_23 (f : Key → Fact) :
    evaluate check_32d2c9be3bea_23 f = .opposed ↔ Opposed check_32d2c9be3bea_23 f :=
  opposed_iff _ _
example : probes check_32d2c9be3bea_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第二十四条（节选）　车辆在暂扣期间因保管不善造成被盗、损坏、灭失的，县级以上人民政府交通运输主管部门应当依法赔偿。
条件义务
-/
def check_64b038802951_24 : Clause := .duty "车辆在暂扣期间因保管不善造成被盗、损坏、灭失的" "县级以上人民政府交通运输主管部门" "依法赔偿"
theorem rule_64b038802951_24 (f : Key → Fact) :
    evaluate check_64b038802951_24 f = .opposed ↔ Opposed check_64b038802951_24 f :=
  opposed_iff _ _
example : probes check_64b038802951_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第二十四条（节选）　邮政企业、邮件收发人员和邮件代收人造成给据邮件丢失、损毁或者内件短少的，应当依照国家邮政法律、法规的规定采取补救措施或者予以赔偿。
条件义务
-/
def check_02f218506635_24 : Clause := .duty "邮政企业、邮件收发人员和邮件代收人造成给据邮件丢失、损毁或者内件短少的" "" "依照国家邮政法律、法规的规定采取补救措施或者予以赔偿"
theorem rule_02f218506635_24 (f : Key → Fact) :
    evaluate check_02f218506635_24 f = .opposed ↔ Opposed check_02f218506635_24 f :=
  opposed_iff _ _
example : probes check_02f218506635_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第三十一条（节选）　快递企业设立分支机构或者分立、合并的，应当向邮政管理部门备案。
条件义务
-/
def check_02f218506635_31 : Clause := .duty "快递企业设立分支机构或者分立、合并的" "" "向邮政管理部门备案"
theorem rule_02f218506635_31 (f : Key → Fact) :
    evaluate check_02f218506635_31 f = .opposed ↔ Opposed check_02f218506635_31 f :=
  opposed_iff _ _
example : probes check_02f218506635_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第十四条（节选）　有关科学研究机构因物种保护目的人工繁育、人工培植野生动植物的，有关部门应当在种源、技术等方面给予支持。
条件义务
-/
def check_34c58cabc6c3_14 : Clause := .duty "有关科学研究机构因物种保护目的人工繁育、人工培植野生动植物的" "有关部门" "在种源、技术等方面给予支持"
theorem rule_34c58cabc6c3_14 (f : Key → Fact) :
    evaluate check_34c58cabc6c3_14 f = .opposed ↔ Opposed check_34c58cabc6c3_14 f :=
  opposed_iff _ _
example : probes check_34c58cabc6c3_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第二十条（节选）　铁路运输企业发现杆塔、烟囱等设施危及铁路安全的，应当及时告知所有人、管理人或者使用人采取措施消除安全隐患。
条件义务
-/
def check_ae299a7a036a_20 : Clause := .duty "铁路运输企业发现杆塔、烟囱等设施危及铁路安全的" "" "及时告知所有人、管理人或者使用人采取措施消除安全隐患"
theorem rule_ae299a7a036a_20 (f : Key → Fact) :
    evaluate check_ae299a7a036a_20 f = .opposed ↔ Opposed check_ae299a7a036a_20 f :=
  opposed_iff _ _
example : probes check_ae299a7a036a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第十三条（节选）　未经竣工验收或者竣工验收不合格的，不得交付使用。
条件禁止
-/
def check_b42ffe59787e_13 : Clause := .ban "未经竣工验收或者竣工验收不合格的" "" "交付使用"
theorem rule_b42ffe59787e_13 (f : Key → Fact) :
    evaluate check_b42ffe59787e_13 f = .opposed ↔ Opposed check_b42ffe59787e_13 f :=
  opposed_iff _ _
example : probes check_b42ffe59787e_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第二十一条（节选）　气象主管机构应当及时组织进行雷电灾害调查、鉴定和评估，并将调查结果向当地人民政府和上级气象主管机构报告。
并列义务
-/
def check_b42ffe59787e_21 : Clause := .both "气象主管机构" "及时组织进行雷电灾害调查、鉴定和评估" "将调查结果向当地人民政府和上级气象主管机构报告"
theorem rule_b42ffe59787e_21 (f : Key → Fact) :
    evaluate check_b42ffe59787e_21 f = .opposed ↔ Opposed check_b42ffe59787e_21 f :=
  opposed_iff _ _
example : probes check_b42ffe59787e_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a7ece8776c8
原文节选
第十条（节选）　现场目击者是公职人员、医疗卫生人员的，应当积极参与现场救护。
条件义务
-/
def check_e4035c4df3bb_10 : Clause := .duty "现场目击者是公职人员、医疗卫生人员的" "" "积极参与现场救护"
theorem rule_e4035c4df3bb_10 (f : Key → Fact) :
    evaluate check_e4035c4df3bb_10 f = .opposed ↔ Opposed check_e4035c4df3bb_10 f :=
  opposed_iff _ _
example : probes check_e4035c4df3bb_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第十一条（节选）　风景名胜区规划未经批准的，不得在风景名胜区内开展建设活动。
条件禁止
-/
def check_5c502569772d_11 : Clause := .ban "风景名胜区规划未经批准的" "" "在风景名胜区内开展建设活动"
theorem rule_5c502569772d_11 (f : Key → Fact) :
    evaluate check_5c502569772d_11 f = .opposed ↔ Opposed check_5c502569772d_11 f :=
  opposed_iff _ _
example : probes check_5c502569772d_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第十六条（节选）　风景名胜区详细规划确需修改的，应当报原审批机关批准。
条件义务
-/
def check_5c502569772d_16 : Clause := .duty "风景名胜区详细规划确需修改的" "" "报原审批机关批准"
theorem rule_5c502569772d_16 (f : Key → Fact) :
    evaluate check_5c502569772d_16 f = .opposed ↔ Opposed check_5c502569772d_16 f :=
  opposed_iff _ _
example : probes check_5c502569772d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第二十三条（节选）　确需引进的，应当依法经有关部门批准。
条件义务
-/
def check_5c502569772d_23 : Clause := .duty "确需引进的" "" "依法经有关部门批准"
theorem rule_5c502569772d_23 (f : Key → Fact) :
    evaluate check_5c502569772d_23 f = .opposed ↔ Opposed check_5c502569772d_23 f :=
  opposed_iff _ _
example : probes check_5c502569772d_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第二条（节选）　小作坊、小餐饮等从事食品网络经营的，应当遵守国家食品网络经营管理的相关规定。
条件义务
-/
def check_8f5076f2d086_2 : Clause := .duty "小作坊、小餐饮等从事食品网络经营的" "" "遵守国家食品网络经营管理的相关规定"
theorem rule_8f5076f2d086_2 (f : Key → Fact) :
    evaluate check_8f5076f2d086_2 f = .opposed ↔ Opposed check_8f5076f2d086_2 f :=
  opposed_iff _ _
example : probes check_8f5076f2d086_2 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第十二条（节选）　开采地下水作为饮用水水源的，应当遵守国家和省有关地下水开采和保护规定。
条件义务
-/
def check_f37370784f9c_12 : Clause := .duty "开采地下水作为饮用水水源的" "" "遵守国家和省有关地下水开采和保护规定"
theorem rule_f37370784f9c_12 (f : Key → Fact) :
    evaluate check_f37370784f9c_12 f = .opposed ↔ Opposed check_f37370784f9c_12 f :=
  opposed_iff _ _
example : probes check_f37370784f9c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第十七条（节选）　经认定的高新技术企业变更经营范围或者分立、合并、迁移的，应当重新认定。
条件义务
-/
def check_416b856e0530_17 : Clause := .duty "经认定的高新技术企业变更经营范围或者分立、合并、迁移的" "" "重新认定"
theorem rule_416b856e0530_17 (f : Key → Fact) :
    evaluate check_416b856e0530_17 f = .opposed ↔ Opposed check_416b856e0530_17 f :=
  opposed_iff _ _
example : probes check_416b856e0530_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第三十一条（节选）　高新区所在地设区的市、自治州人民政府应当加强高新区基础设施建设的统筹规划，并采取措施扶持高新区基础设施建设。
并列义务
-/
def check_416b856e0530_31 : Clause := .both "高新区所在地设区的市、自治州人民政府" "加强高新区基础设施建设的统筹规划" "采取措施扶持高新区基础设施建设"
theorem rule_416b856e0530_31 (f : Key → Fact) :
    evaluate check_416b856e0530_31 f = .opposed ↔ Opposed check_416b856e0530_31 f :=
  opposed_iff _ _
example : probes check_416b856e0530_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第二十八条（节选）　高速公路经营者应当按照省人民政府批准的收费标准和期限收费，并在收费站显著位置公布收费站名称、审批机关以及收费标准、单位、起止时间和监督电话等内容。
并列义务
-/
def check_d85874de50f2_28 : Clause := .both "高速公路经营者" "按照省人民政府批准的收费标准和期限收费" "在收费站显著位置公布收费站名称、审批机关以及收费标准、单位、起止时间和监督电话等内容"
theorem rule_d85874de50f2_28 (f : Key → Fact) :
    evaluate check_d85874de50f2_28 f = .opposed ↔ Opposed check_d85874de50f2_28 f :=
  opposed_iff _ _
example : probes check_d85874de50f2_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第二十九条（节选）　收费车道无法满足车辆流量通行需求的，高速公路经营者应当改建或者扩建。
条件义务
-/
def check_d85874de50f2_29 : Clause := .duty "收费车道无法满足车辆流量通行需求的" "高速公路经营者" "改建或者扩建"
theorem rule_d85874de50f2_29 (f : Key → Fact) :
    evaluate check_d85874de50f2_29 f = .opposed ↔ Opposed check_d85874de50f2_29 f :=
  opposed_iff _ _
example : probes check_d85874de50f2_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第四十条（节选）　省人民政府交通运输主管部门应当按照国家和省规定做好相关移交验收工作，并确定养护和运营管理单位。
并列义务
-/
def check_d85874de50f2_40 : Clause := .both "省人民政府交通运输主管部门" "按照国家和省规定做好相关移交验收工作" "确定养护和运营管理单位"
theorem rule_d85874de50f2_40 (f : Key → Fact) :
    evaluate check_d85874de50f2_40 f = .opposed ↔ Opposed check_d85874de50f2_40 f :=
  opposed_iff _ _
example : probes check_d85874de50f2_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第四十六条（节选）　限速标准需要调整的，省人民政府交通运输主管部门、公安机关交通管理部门应当按照有关规定办理。
条件义务
-/
def check_d85874de50f2_46 : Clause := .duty "限速标准需要调整的" "省人民政府交通运输主管部门、公安机关交通管理部门" "按照有关规定办理"
theorem rule_d85874de50f2_46 (f : Key → Fact) :
    evaluate check_d85874de50f2_46 f = .opposed ↔ Opposed check_d85874de50f2_46 f :=
  opposed_iff _ _
example : probes check_d85874de50f2_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
