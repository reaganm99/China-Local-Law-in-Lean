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

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第十八条（节选）　现有中小学校、幼儿园不动产权属存在争议的，市、县（区）人民政府应当予以协调解决。
条件义务
-/
def check_582952536ed1_18 : Clause := .duty "现有中小学校、幼儿园不动产权属存在争议的" "市、县（区）人民政府" "予以协调解决"
theorem rule_582952536ed1_18 (f : Key → Fact) :
    evaluate check_582952536ed1_18 f = .opposed ↔ Opposed check_582952536ed1_18 f :=
  opposed_iff _ _
example : probes check_582952536ed1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第三十九条（节选）　建设项目施工图与建设工程规划许可内容不一致的，不得办理施工许可手续或者开工手续。
条件禁止
-/
def check_a828623c4362_39 : Clause := .ban "建设项目施工图与建设工程规划许可内容不一致的" "" "办理施工许可手续或者开工手续"
theorem rule_a828623c4362_39 (f : Key → Fact) :
    evaluate check_a828623c4362_39 f = .opposed ↔ Opposed check_a828623c4362_39 f :=
  opposed_iff _ _
example : probes check_a828623c4362_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文节选
第九条（节选）　具备条件的，应当同步规划、建设港湾式停靠站等公共交通设施。
条件义务
-/
def check_897f0c3823e0_9 : Clause := .duty "具备条件的" "" "同步规划、建设港湾式停靠站等公共交通设施"
theorem rule_897f0c3823e0_9 (f : Key → Fact) :
    evaluate check_897f0c3823e0_9 f = .opposed ↔ Opposed check_897f0c3823e0_9 f :=
  opposed_iff _ _
example : probes check_897f0c3823e0_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第二十四条（节选）　封闭临街建筑物阳台、平台的，不得超出原建筑物设计外沿。
条件禁止
-/
def check_b10c271d7b12_24 : Clause := .ban "封闭临街建筑物阳台、平台的" "" "超出原建筑物设计外沿"
theorem rule_b10c271d7b12_24 (f : Key → Fact) :
    evaluate check_b10c271d7b12_24 f = .opposed ↔ Opposed check_b10c271d7b12_24 f :=
  opposed_iff _ _
example : probes check_b10c271d7b12_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第二十四条（节选）　城市生活垃圾收集、运输单位应当根据区域生活垃圾的产生量科学合理确定收集频率、运输线路，并报环境卫生主管部门备案。
并列义务
-/
def check_7c1199979800_24 : Clause := .both "城市生活垃圾收集、运输单位" "根据区域生活垃圾的产生量科学合理确定收集频率、运输线路" "报环境卫生主管部门备案"
theorem rule_7c1199979800_24 (f : Key → Fact) :
    evaluate check_7c1199979800_24 f = .opposed ↔ Opposed check_7c1199979800_24 f :=
  opposed_iff _ _
example : probes check_7c1199979800_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第十二条（节选）　设计方案确需变更的，应当报原批准机关审批。
条件义务
-/
def check_669c880f94e6_12 : Clause := .duty "设计方案确需变更的" "" "报原批准机关审批"
theorem rule_669c880f94e6_12 (f : Key → Fact) :
    evaluate check_669c880f94e6_12 f = .opposed ↔ Opposed check_669c880f94e6_12 f :=
  opposed_iff _ _
example : probes check_669c880f94e6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第十三条（节选）　因季节原因不能同步建设的，应当在不迟于主体工程建成后第一个绿化季节完成。
条件义务
-/
def check_669c880f94e6_13 : Clause := .duty "因季节原因不能同步建设的" "" "在不迟于主体工程建成后第一个绿化季节完成"
theorem rule_669c880f94e6_13 (f : Key → Fact) :
    evaluate check_669c880f94e6_13 f = .opposed ↔ Opposed check_669c880f94e6_13 f :=
  opposed_iff _ _
example : probes check_669c880f94e6_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第九条（节选）　公交、市政环卫、邮政、物流、出租车等车辆新增或者更换的，应当优先使用新能源汽车。
条件义务
-/
def check_d63706766b0d_9 : Clause := .duty "公交、市政环卫、邮政、物流、出租车等车辆新增或者更换的" "" "优先使用新能源汽车"
theorem rule_d63706766b0d_9 (f : Key → Fact) :
    evaluate check_d63706766b0d_9 f = .opposed ↔ Opposed check_d63706766b0d_9 f :=
  opposed_iff _ _
example : probes check_d63706766b0d_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第十六条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_d63706766b0d_16 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_d63706766b0d_16 (f : Key → Fact) :
    evaluate check_d63706766b0d_16 f = .opposed ↔ Opposed check_d63706766b0d_16 f :=
  opposed_iff _ _
example : probes check_d63706766b0d_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第八条（节选）　确需变更的，应当依法重新报批或者备案。
条件义务
-/
def check_0db1a9cfba58_8 : Clause := .duty "确需变更的" "" "依法重新报批或者备案"
theorem rule_0db1a9cfba58_8 (f : Key → Fact) :
    evaluate check_0db1a9cfba58_8 f = .opposed ↔ Opposed check_0db1a9cfba58_8 f :=
  opposed_iff _ _
example : probes check_0db1a9cfba58_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第十一条（节选）　风景区内已经建成的建筑物、构筑物和其他设施与风景区规划不符的，风景区管理机构应当组织协调有关单位按照有关法律、法规进行改造或者限期迁出。
条件义务
-/
def check_0db1a9cfba58_11 : Clause := .duty "风景区内已经建成的建筑物、构筑物和其他设施与风景区规划不符的" "风景区管理机构" "组织协调有关单位按照有关法律、法规进行改造或者限期迁出"
theorem rule_0db1a9cfba58_11 (f : Key → Fact) :
    evaluate check_0db1a9cfba58_11 f = .opposed ↔ Opposed check_0db1a9cfba58_11 f :=
  opposed_iff _ _
example : probes check_0db1a9cfba58_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第十三条（节选）　经批准在风景区内进行建设的，建设和施工单位应当服从风景区管理机构的监管。
条件义务
-/
def check_0db1a9cfba58_13 : Clause := .duty "经批准在风景区内进行建设的" "建设和施工单位" "服从风景区管理机构的监管"
theorem rule_0db1a9cfba58_13 (f : Key → Fact) :
    evaluate check_0db1a9cfba58_13 f = .opposed ↔ Opposed check_0db1a9cfba58_13 f :=
  opposed_iff _ _
example : probes check_0db1a9cfba58_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第十七条（节选）　确因建设需要的，应当办理相关审批手续。
条件义务
-/
def check_0db1a9cfba58_17 : Clause := .duty "确因建设需要的" "" "办理相关审批手续"
theorem rule_0db1a9cfba58_17 (f : Key → Fact) :
    evaluate check_0db1a9cfba58_17 f = .opposed ↔ Opposed check_0db1a9cfba58_17 f :=
  opposed_iff _ _
example : probes check_0db1a9cfba58_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第二十三条（节选）　需搭建临时设施的，不得影响风景区景观。
条件禁止
-/
def check_0db1a9cfba58_23 : Clause := .ban "需搭建临时设施的" "" "影响风景区景观"
theorem rule_0db1a9cfba58_23 (f : Key → Fact) :
    evaluate check_0db1a9cfba58_23 f = .opposed ↔ Opposed check_0db1a9cfba58_23 f :=
  opposed_iff _ _
example : probes check_0db1a9cfba58_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第八条（节选）　有关部门应当畅通投诉、举报渠道，并及时对投诉、举报事项依法调查处理。
并列义务
-/
def check_dca7a61bd553_8 : Clause := .both "有关部门" "畅通投诉、举报渠道" "及时对投诉、举报事项依法调查处理"
theorem rule_dca7a61bd553_8 (f : Key → Fact) :
    evaluate check_dca7a61bd553_8 f = .opposed ↔ Opposed check_dca7a61bd553_8 f :=
  opposed_iff _ _
example : probes check_dca7a61bd553_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第十三条（节选）　确需变更的，应当按照原报批程序批准。
条件义务
-/
def check_dca7a61bd553_13 : Clause := .duty "确需变更的" "" "按照原报批程序批准"
theorem rule_dca7a61bd553_13 (f : Key → Fact) :
    evaluate check_dca7a61bd553_13 f = .opposed ↔ Opposed check_dca7a61bd553_13 f :=
  opposed_iff _ _
example : probes check_dca7a61bd553_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第九条（节选）　确需调整的，应当按照程序报省人民政府批准。
条件义务
-/
def check_3f0334e0b49b_9 : Clause := .duty "确需调整的" "" "按照程序报省人民政府批准"
theorem rule_3f0334e0b49b_9 (f : Key → Fact) :
    evaluate check_3f0334e0b49b_9 f = .opposed ↔ Opposed check_3f0334e0b49b_9 f :=
  opposed_iff _ _
example : probes check_3f0334e0b49b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第十一条（节选）　公路、桥梁穿越澧河集中式饮用水水源保护区的，相关责任单位应当设置防撞护栏、事故导流槽和应急池等设施。
条件义务
-/
def check_3f0334e0b49b_11 : Clause := .duty "公路、桥梁穿越澧河集中式饮用水水源保护区的" "相关责任单位" "设置防撞护栏、事故导流槽和应急池等设施"
theorem rule_3f0334e0b49b_11 (f : Key → Fact) :
    evaluate check_3f0334e0b49b_11 f = .opposed ↔ Opposed check_3f0334e0b49b_11 f :=
  opposed_iff _ _
example : probes check_3f0334e0b49b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第十二条（节选）　确实无法避开的，市、县、区人民政府及公安、交通等部门应当按照相关规定采取相应的安全防护措施。
条件义务
-/
def check_3f0334e0b49b_12 : Clause := .duty "确实无法避开的" "市、县、区人民政府及公安、交通等部门" "按照相关规定采取相应的安全防护措施"
theorem rule_3f0334e0b49b_12 (f : Key → Fact) :
    evaluate check_3f0334e0b49b_12 f = .opposed ↔ Opposed check_3f0334e0b49b_12 f :=
  opposed_iff _ _
example : probes check_3f0334e0b49b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第二十六条（节选）　业主对公示内容提出异议的，物业服务人应当及时答复。
条件义务
-/
def check_4a578a5cf8b0_26 : Clause := .duty "业主对公示内容提出异议的" "物业服务人" "及时答复"
theorem rule_4a578a5cf8b0_26 (f : Key → Fact) :
    evaluate check_4a578a5cf8b0_26 f = .opposed ↔ Opposed check_4a578a5cf8b0_26 f :=
  opposed_iff _ _
example : probes check_4a578a5cf8b0_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第三十三条（节选）　业主要求承租尚未处置且空置的规划车位、车库的，建设单位不得以只售不租为由拒绝出租。
条件禁止
-/
def check_4a578a5cf8b0_33 : Clause := .ban "业主要求承租尚未处置且空置的规划车位、车库的" "建设单位" "以只售不租为由拒绝出租"
theorem rule_4a578a5cf8b0_33 (f : Key → Fact) :
    evaluate check_4a578a5cf8b0_33 f = .opposed ↔ Opposed check_4a578a5cf8b0_33 f :=
  opposed_iff _ _
example : probes check_4a578a5cf8b0_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第三十四条（节选）　业主或者物业使用人因住宅内装饰装修活动造成管道堵塞、渗透水、停水停电、物品损坏、外立面损坏等情形的，应当负责修复和赔偿。
条件义务
-/
def check_4a578a5cf8b0_34 : Clause := .duty "业主或者物业使用人因住宅内装饰装修活动造成管道堵塞、渗透水、停水停电、物品损坏、外立面损坏等情形的" "" "负责修复和赔偿"
theorem rule_4a578a5cf8b0_34 (f : Key → Fact) :
    evaluate check_4a578a5cf8b0_34 f = .opposed ↔ Opposed check_4a578a5cf8b0_34 f :=
  opposed_iff _ _
example : probes check_4a578a5cf8b0_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文节选
第十五条（节选）　因客观条件受限无法设置集中停放区域、充电设施的，应当划设电动自行车临时停放点。
条件义务
-/
def check_ba19949f90c4_15 : Clause := .duty "因客观条件受限无法设置集中停放区域、充电设施的" "" "划设电动自行车临时停放点"
theorem rule_ba19949f90c4_15 (f : Key → Fact) :
    evaluate check_ba19949f90c4_15 f = .opposed ↔ Opposed check_ba19949f90c4_15 f :=
  opposed_iff _ _
example : probes check_ba19949f90c4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第十二条（节选）　舞阳县人民政府应当依法在贾湖遗址保护范围和建设控制地带设置明显的保护标志和界桩界碑，并做好管理维护工作。
并列义务
-/
def check_76d96d07e4de_12 : Clause := .both "舞阳县人民政府" "依法在贾湖遗址保护范围和建设控制地带设置明显的保护标志和界桩界碑" "做好管理维护工作"
theorem rule_76d96d07e4de_12 (f : Key → Fact) :
    evaluate check_76d96d07e4de_12 f = .opposed ↔ Opposed check_76d96d07e4de_12 f :=
  opposed_iff _ _
example : probes check_76d96d07e4de_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
