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

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第二十三条（节选）　中小学校、幼儿园由开发建设单位配套建设的，自然资源和规划部门应当在土地出让公告、出让合同中明确中小学校、幼儿园的建设规模、标准要求、产权归属及移交、违约责任等内容。
条件义务
-/
def check_2e9d104412a2_23 : Clause := .duty "中小学校、幼儿园由开发建设单位配套建设的" "自然资源和规划部门" "在土地出让公告、出让合同中明确中小学校、幼儿园的建设规模、标准要求、产权归属及移交、违约责任等内容"
theorem rule_2e9d104412a2_23 (f : Key → Fact) :
    evaluate check_2e9d104412a2_23 f = .opposed ↔ Opposed check_2e9d104412a2_23 f :=
  opposed_iff _ _
example : probes check_2e9d104412a2_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第十条（节选）　确需引入社会力量委托承包经营中小学校食堂的，应当以公开招投标等方式选择依法取得食品经营许可、能承担食品安全责任、社会信誉良好的餐饮服务单位或者符合条件的餐饮管理单位。
条件义务
-/
def check_1074fba9df06_10 : Clause := .duty "确需引入社会力量委托承包经营中小学校食堂的" "" "以公开招投标等方式选择依法取得食品经营许可、能承担食品安全责任、社会信誉良好的餐饮服务单位或者符合条件的餐饮管理单位"
theorem rule_1074fba9df06_10 (f : Key → Fact) :
    evaluate check_1074fba9df06_10 f = .opposed ↔ Opposed check_1074fba9df06_10 f :=
  opposed_iff _ _
example : probes check_1074fba9df06_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第二十七条（节选）　现场分餐的，应当保障分餐环境卫生整洁。
条件义务
-/
def check_1074fba9df06_27 : Clause := .duty "现场分餐的" "" "保障分餐环境卫生整洁"
theorem rule_1074fba9df06_27 (f : Key → Fact) :
    evaluate check_1074fba9df06_27 f = .opposed ↔ Opposed check_1074fba9df06_27 f :=
  opposed_iff _ _
example : probes check_1074fba9df06_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第十四条（节选）　确需转供的，不得向市场主体在政府规定销售价格之外收取各类加价。
条件禁止
-/
def check_d031c4f9c2b2_14 : Clause := .ban "确需转供的" "" "向市场主体在政府规定销售价格之外收取各类加价"
theorem rule_d031c4f9c2b2_14 (f : Key → Fact) :
    evaluate check_d031c4f9c2b2_14 f = .opposed ↔ Opposed check_d031c4f9c2b2_14 f :=
  opposed_iff _ _
example : probes check_d031c4f9c2b2_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第二十八条（节选）　确需限产停产的，应当提前书面告知。
条件义务
-/
def check_d031c4f9c2b2_28 : Clause := .duty "确需限产停产的" "" "提前书面告知"
theorem rule_d031c4f9c2b2_28 (f : Key → Fact) :
    evaluate check_d031c4f9c2b2_28 f = .opposed ↔ Opposed check_d031c4f9c2b2_28 f :=
  opposed_iff _ _
example : probes check_d031c4f9c2b2_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第十条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_065526bfbc6a_10 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_065526bfbc6a_10 (f : Key → Fact) :
    evaluate check_065526bfbc6a_10 f = .opposed ↔ Opposed check_065526bfbc6a_10 f :=
  opposed_iff _ _
example : probes check_065526bfbc6a_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第十一条（节选）　建设工程需要配套建设城市供水设施的，应当与主体工程同时设计、同时施工、同时竣工验收。
条件义务
-/
def check_065526bfbc6a_11 : Clause := .duty "建设工程需要配套建设城市供水设施的" "" "与主体工程同时设计、同时施工、同时竣工验收"
theorem rule_065526bfbc6a_11 (f : Key → Fact) :
    evaluate check_065526bfbc6a_11 f = .opposed ↔ Opposed check_065526bfbc6a_11 f :=
  opposed_iff _ _
example : probes check_065526bfbc6a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第十三条（节选）　已建居民住宅未达到水表出户、一户一表、计量到户要求的，市、县、区人民政府应当组织城市供水行政主管部门、供水企业编制改造计划并实施。
条件义务
-/
def check_065526bfbc6a_13 : Clause := .duty "已建居民住宅未达到水表出户、一户一表、计量到户要求的" "市、县、区人民政府" "组织城市供水行政主管部门、供水企业编制改造计划并实施"
theorem rule_065526bfbc6a_13 (f : Key → Fact) :
    evaluate check_065526bfbc6a_13 f = .opposed ↔ Opposed check_065526bfbc6a_13 f :=
  opposed_iff _ _
example : probes check_065526bfbc6a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第三十九条（节选）　新建、改建、扩建的建筑物对水压要求超过城市公共供水管网水压标准的，建设单位应当配套建设符合技术规范要求的二次供水设施。
条件义务
-/
def check_065526bfbc6a_39 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城市公共供水管网水压标准的" "建设单位" "配套建设符合技术规范要求的二次供水设施"
theorem rule_065526bfbc6a_39 (f : Key → Fact) :
    evaluate check_065526bfbc6a_39 f = .opposed ↔ Opposed check_065526bfbc6a_39 f :=
  opposed_iff _ _
example : probes check_065526bfbc6a_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第二十条（节选）　城市公共汽车客运经营者利用车辆和设施设置广告的，应当遵守有关广告管理的规定。
条件义务
-/
def check_a33f5a33cc2b_20 : Clause := .duty "城市公共汽车客运经营者利用车辆和设施设置广告的" "" "遵守有关广告管理的规定"
theorem rule_a33f5a33cc2b_20 (f : Key → Fact) :
    evaluate check_a33f5a33cc2b_20 f = .opposed ↔ Opposed check_a33f5a33cc2b_20 f :=
  opposed_iff _ _
example : probes check_a33f5a33cc2b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第十五条（节选）　出现污损、破旧的，管理者应当及时更新、修复或者拆除。
条件义务
-/
def check_6e0584873b33_15 : Clause := .duty "出现污损、破旧的" "管理者" "及时更新、修复或者拆除"
theorem rule_6e0584873b33_15 (f : Key → Fact) :
    evaluate check_6e0584873b33_15 f = .opposed ↔ Opposed check_6e0584873b33_15 f :=
  opposed_iff _ _
example : probes check_6e0584873b33_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第三十二条（节选）　在其他区域进行露天烧烤的，应当使用无烟烧烤炉具或者油烟净化设施。
条件义务
-/
def check_6e0584873b33_32 : Clause := .duty "在其他区域进行露天烧烤的" "" "使用无烟烧烤炉具或者油烟净化设施"
theorem rule_6e0584873b33_32 (f : Key → Fact) :
    evaluate check_6e0584873b33_32 f = .opposed ↔ Opposed check_6e0584873b33_32 f :=
  opposed_iff _ _
example : probes check_6e0584873b33_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第十三条（节选）　设置管线对树木生长有影响的，建设单位应当采取保护措施。
条件义务
-/
def check_7b62e7946981_13 : Clause := .duty "设置管线对树木生长有影响的" "建设单位" "采取保护措施"
theorem rule_7b62e7946981_13 (f : Key → Fact) :
    evaluate check_7b62e7946981_13 f = .opposed ↔ Opposed check_7b62e7946981_13 f :=
  opposed_iff _ _
example : probes check_7b62e7946981_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第二十条（节选）　建设工程用地自取得土地使用权之日起三个月内未开工建设的，土地使用权人或者建设单位应当在城市绿化主管部门的指导下进行绿化、铺装或者遮盖。
条件义务
-/
def check_7b62e7946981_20 : Clause := .duty "建设工程用地自取得土地使用权之日起三个月内未开工建设的" "土地使用权人或者建设单位" "在城市绿化主管部门的指导下进行绿化、铺装或者遮盖"
theorem rule_7b62e7946981_20 (f : Key → Fact) :
    evaluate check_7b62e7946981_20 f = .opposed ↔ Opposed check_7b62e7946981_20 f :=
  opposed_iff _ _
example : probes check_7b62e7946981_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第二十五条（节选）　市、县（区）人民政府应当采取措施推广应用新能源机动车，并为单位和个人使用新能源机动车提供便利。
并列义务
-/
def check_814908832c88_25 : Clause := .both "市、县（区）人民政府" "采取措施推广应用新能源机动车" "为单位和个人使用新能源机动车提供便利"
theorem rule_814908832c88_25 (f : Key → Fact) :
    evaluate check_814908832c88_25 f = .opposed ↔ Opposed check_814908832c88_25 f :=
  opposed_iff _ _
example : probes check_814908832c88_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第二十九条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_814908832c88_29 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_814908832c88_29 (f : Key → Fact) :
    evaluate check_814908832c88_29 f = .opposed ↔ Opposed check_814908832c88_29 f :=
  opposed_iff _ _
example : probes check_814908832c88_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第三十条（节选）　已建成的，应当限期搬迁。
条件义务
-/
def check_814908832c88_30 : Clause := .duty "已建成的" "" "限期搬迁"
theorem rule_814908832c88_30 (f : Key → Fact) :
    evaluate check_814908832c88_30 f = .opposed ↔ Opposed check_814908832c88_30 f :=
  opposed_iff _ _
example : probes check_814908832c88_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文节选
第十条（节选）　因客观条件无法增加停车资源的，市、县、区人民政府应当就近组织建设公共停车场、划设道路潮汐停车位。
条件义务
-/
def check_3a3abd587f2f_10 : Clause := .duty "因客观条件无法增加停车资源的" "市、县、区人民政府" "就近组织建设公共停车场、划设道路潮汐停车位"
theorem rule_3a3abd587f2f_10 (f : Key → Fact) :
    evaluate check_3a3abd587f2f_10 f = .opposed ↔ Opposed check_3a3abd587f2f_10 f :=
  opposed_iff _ _
example : probes check_3a3abd587f2f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文节选
第十二条（节选）　负有消防安全管理职责的部门和机构在监督检查中发现火灾隐患、消防安全违法行为需要由其他部门和机构处理的，应当及时移送处理并记录备案。
条件义务
-/
def check_3a3abd587f2f_12 : Clause := .duty "负有消防安全管理职责的部门和机构在监督检查中发现火灾隐患、消防安全违法行为需要由其他部门和机构处理的" "" "及时移送处理并记录备案"
theorem rule_3a3abd587f2f_12 (f : Key → Fact) :
    evaluate check_3a3abd587f2f_12 f = .opposed ↔ Opposed check_3a3abd587f2f_12 f :=
  opposed_iff _ _
example : probes check_3a3abd587f2f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第九条（节选）　市政设施专项规划确需修改的，应当按照原审批程序报批。
条件义务
-/
def check_6bfc63f50cca_9 : Clause := .duty "市政设施专项规划确需修改的" "" "按照原审批程序报批"
theorem rule_6bfc63f50cca_9 (f : Key → Fact) :
    evaluate check_6bfc63f50cca_9 f = .opposed ↔ Opposed check_6bfc63f50cca_9 f :=
  opposed_iff _ _
example : probes check_6bfc63f50cca_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第二十三条（节选）　地下管线施工符合非开挖条件的，应当采取非开挖技术。
条件义务
-/
def check_6bfc63f50cca_23 : Clause := .duty "地下管线施工符合非开挖条件的" "" "采取非开挖技术"
theorem rule_6bfc63f50cca_23 (f : Key → Fact) :
    evaluate check_6bfc63f50cca_23 f = .opposed ↔ Opposed check_6bfc63f50cca_23 f :=
  opposed_iff _ _
example : probes check_6bfc63f50cca_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第八条（节选）　燃气发展规划确需修改的，应当按照原程序报经批准、备案。
条件义务
-/
def check_7a125f218c58_8 : Clause := .duty "燃气发展规划确需修改的" "" "按照原程序报经批准、备案"
theorem rule_7a125f218c58_8 (f : Key → Fact) :
    evaluate check_7a125f218c58_8 f = .opposed ↔ Opposed check_7a125f218c58_8 f :=
  opposed_iff _ _
example : probes check_7a125f218c58_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第十条（节选）　投资建设管道燃气设施的，应当符合燃气发展规划。
条件义务
-/
def check_7a125f218c58_10 : Clause := .duty "投资建设管道燃气设施的" "" "符合燃气发展规划"
theorem rule_7a125f218c58_10 (f : Key → Fact) :
    evaluate check_7a125f218c58_10 f = .opposed ↔ Opposed check_7a125f218c58_10 f :=
  opposed_iff _ _
example : probes check_7a125f218c58_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第九条（节选）　电梯的原制造单位已经注销或者不再具有相应许可的，电梯使用单位应当委托依法取得相应许可的单位实施修理、改造。
条件义务
-/
def check_a070b3695fb3_9 : Clause := .duty "电梯的原制造单位已经注销或者不再具有相应许可的" "电梯使用单位" "委托依法取得相应许可的单位实施修理、改造"
theorem rule_a070b3695fb3_9 (f : Key → Fact) :
    evaluate check_a070b3695fb3_9 f = .opposed ↔ Opposed check_a070b3695fb3_9 f :=
  opposed_iff _ _
example : probes check_a070b3695fb3_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第二十一条（节选）　检验、检测机构应当按照检验、检测安全技术规范出具检验、检测报告，并及时将检验、检测数据上传市场监督管理部门。
并列义务
-/
def check_a070b3695fb3_21 : Clause := .both "检验、检测机构" "按照检验、检测安全技术规范出具检验、检测报告" "及时将检验、检测数据上传市场监督管理部门"
theorem rule_a070b3695fb3_21 (f : Key → Fact) :
    evaluate check_a070b3695fb3_21 f = .opposed ↔ Opposed check_a070b3695fb3_21 f :=
  opposed_iff _ _
example : probes check_a070b3695fb3_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
