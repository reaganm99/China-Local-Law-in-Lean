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

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第十六条（节选）　公共管理和服务机构与他人合作开发城市大脑时，应当在开发协议中依法约定数据及其衍生数据等开发成果的权属。
阶段义务
-/
def check_83e7f351f0e9_16 : Clause := .duty "公共管理和服务机构与他人合作开发城市大脑时" "" "在开发协议中依法约定数据及其衍生数据等开发成果的权属"
theorem rule_83e7f351f0e9_16 (f : Key → Fact) :
    evaluate check_83e7f351f0e9_16 f = .opposed ↔ Opposed check_83e7f351f0e9_16 f :=
  opposed_iff _ _
example : probes check_83e7f351f0e9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第十八条（节选）　市管理专利工作的部门查处假冒他人专利或者冒充专利行为时，所在地的区、县（市）管理专利工作的部门应当予以协助。
阶段义务
-/
def check_515045575a24_18 : Clause := .duty "市管理专利工作的部门查处假冒他人专利或者冒充专利行为时" "所在地的区、县（市）管理专利工作的部门" "予以协助"
theorem rule_515045575a24_18 (f : Key → Fact) :
    evaluate check_515045575a24_18 f = .opposed ↔ Opposed check_515045575a24_18 f :=
  opposed_iff _ _
example : probes check_515045575a24_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第十条（节选）　村庄设计在报送审批前，应当听取村民意见。
阶段义务
-/
def check_b5495c42a799_10 : Clause := .duty "村庄设计在报送审批前" "" "听取村民意见"
theorem rule_b5495c42a799_10 (f : Key → Fact) :
    evaluate check_b5495c42a799_10 f = .opposed ↔ Opposed check_b5495c42a799_10 f :=
  opposed_iff _ _
example : probes check_b5495c42a799_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第三十四条（节选）　农村住房建设竣工后，应当依法办理用地和规划核实手续。
阶段义务
-/
def check_b5495c42a799_34 : Clause := .duty "农村住房建设竣工后" "" "依法办理用地和规划核实手续"
theorem rule_b5495c42a799_34 (f : Key → Fact) :
    evaluate check_b5495c42a799_34 f = .opposed ↔ Opposed check_b5495c42a799_34 f :=
  opposed_iff _ _
example : probes check_b5495c42a799_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第二十八条（节选）　交通建设工程完工后，建设单位应当按照有关规定编制工程决算文件。
阶段义务
-/
def check_80fadcb6927e_28 : Clause := .duty "交通建设工程完工后" "建设单位" "按照有关规定编制工程决算文件"
theorem rule_80fadcb6927e_28 (f : Key → Fact) :
    evaluate check_80fadcb6927e_28 f = .opposed ↔ Opposed check_80fadcb6927e_28 f :=
  opposed_iff _ _
example : probes check_80fadcb6927e_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第十七条（节选）　人民调解员不能任职时，应当由原选举或聘任单位和组织另行补选或聘任。
阶段义务
-/
def check_dffff1f9936f_17 : Clause := .duty "人民调解员不能任职时" "" "由原选举或聘任单位和组织另行补选或聘任"
theorem rule_dffff1f9936f_17 (f : Key → Fact) :
    evaluate check_dffff1f9936f_17 f = .opposed ↔ Opposed check_dffff1f9936f_17 f :=
  opposed_iff _ _
example : probes check_dffff1f9936f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第十八条（节选）　协商代表产生后，应当公示。
阶段义务
-/
def check_e54f0ca5cc62_18 : Clause := .duty "协商代表产生后" "" "公示"
theorem rule_e54f0ca5cc62_18 (f : Key → Fact) :
    evaluate check_e54f0ca5cc62_18 f = .opposed ↔ Opposed check_e54f0ca5cc62_18 f :=
  opposed_iff _ _
example : probes check_e54f0ca5cc62_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第十一条（节选）　法定节假日和学校假期期间，学校应当向学生开放健身设施。
阶段义务
-/
def check_30e8f663053d_11 : Clause := .duty "法定节假日和学校假期期间" "学校" "向学生开放健身设施"
theorem rule_30e8f663053d_11 (f : Key → Fact) :
    evaluate check_30e8f663053d_11 f = .opposed ↔ Opposed check_30e8f663053d_11 f :=
  opposed_iff _ _
example : probes check_30e8f663053d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第十六条（节选）　规划、建设行政部门审批公共体育设施建设的规划设计方案时，应当征求同级人民政府体育行政部门的意见。
阶段义务
-/
def check_30e8f663053d_16 : Clause := .duty "规划、建设行政部门审批公共体育设施建设的规划设计方案时" "" "征求同级人民政府体育行政部门的意见"
theorem rule_30e8f663053d_16 (f : Key → Fact) :
    evaluate check_30e8f663053d_16 f = .opposed ↔ Opposed check_30e8f663053d_16 f :=
  opposed_iff _ _
example : probes check_30e8f663053d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第十三条（节选）　有关部门在组织编制控制性详细规划时，应当落实公共汽车客运专项规划确定的场站用地。
阶段义务
-/
def check_817154cf3755_13 : Clause := .duty "有关部门在组织编制控制性详细规划时" "" "落实公共汽车客运专项规划确定的场站用地"
theorem rule_817154cf3755_13 (f : Key → Fact) :
    evaluate check_817154cf3755_13 f = .opposed ↔ Opposed check_817154cf3755_13 f :=
  opposed_iff _ _
example : probes check_817154cf3755_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第三十一条（节选）　取得公共汽车客运线路营运权的经营者在投入营运前，应当取得市、县（市）道路运输管理机构核发的经营许可证。
阶段义务
-/
def check_817154cf3755_31 : Clause := .duty "取得公共汽车客运线路营运权的经营者在投入营运前" "" "取得市、县（市）道路运输管理机构核发的经营许可证"
theorem rule_817154cf3755_31 (f : Key → Fact) :
    evaluate check_817154cf3755_31 f = .opposed ↔ Opposed check_817154cf3755_31 f :=
  opposed_iff _ _
example : probes check_817154cf3755_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第十三条（节选）　新建、改建的高速公路通车前，建设单位应当将上跨高速公路并与其分离的桥梁、下穿高速公路的道路、收费站连接线等设施及时移交给相关管理单位负责管理。
阶段义务
-/
def check_a731c7e7d414_13 : Clause := .duty "新建、改建的高速公路通车前" "建设单位" "将上跨高速公路并与其分离的桥梁、下穿高速公路的道路、收费站连接线等设施及时移交给相关管理单位负责管理"
theorem rule_a731c7e7d414_13 (f : Key → Fact) :
    evaluate check_a731c7e7d414_13 f = .opposed ↔ Opposed check_a731c7e7d414_13 f :=
  opposed_iff _ _
example : probes check_a731c7e7d414_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第十四条（节选）　试运营满两年后，建设单位应当组织竣工验收。
阶段义务
-/
def check_a731c7e7d414_14 : Clause := .duty "试运营满两年后" "建设单位" "组织竣工验收"
theorem rule_a731c7e7d414_14 (f : Key → Fact) :
    evaluate check_a731c7e7d414_14 f = .opposed ↔ Opposed check_a731c7e7d414_14 f :=
  opposed_iff _ _
example : probes check_a731c7e7d414_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第十五条（节选）　道路运输管理机构在进行公路沿线的公共汽车客运线路站点设置或者调整审批时，应当征求公路管理机构、公安机关交通管理部门的意见。
阶段义务
-/
def check_a731c7e7d414_15 : Clause := .duty "道路运输管理机构在进行公路沿线的公共汽车客运线路站点设置或者调整审批时" "" "征求公路管理机构、公安机关交通管理部门的意见"
theorem rule_a731c7e7d414_15 (f : Key → Fact) :
    evaluate check_a731c7e7d414_15 f = .opposed ↔ Opposed check_a731c7e7d414_15 f :=
  opposed_iff _ _
example : probes check_a731c7e7d414_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第二十条（节选）　市和区、县（市）人民政府作出房屋征收决定前，应当依法开展社会稳定风险评估。
阶段义务
-/
def check_054605e2efb7_20 : Clause := .duty "市和区、县（市）人民政府作出房屋征收决定前" "" "依法开展社会稳定风险评估"
theorem rule_054605e2efb7_20 (f : Key → Fact) :
    evaluate check_054605e2efb7_20 f = .opposed ↔ Opposed check_054605e2efb7_20 f :=
  opposed_iff _ _
example : probes check_054605e2efb7_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第三十二条（节选）　过渡期限届满前，房屋征收部门应当交付用于产权调换房屋。
阶段义务
-/
def check_054605e2efb7_32 : Clause := .duty "过渡期限届满前" "房屋征收部门" "交付用于产权调换房屋"
theorem rule_054605e2efb7_32 (f : Key → Fact) :
    evaluate check_054605e2efb7_32 f = .opposed ↔ Opposed check_054605e2efb7_32 f :=
  opposed_iff _ _
example : probes check_054605e2efb7_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第四十一条（节选）　被征收人搬迁后，房屋征收部门应当告知被征收人在三十日内向不动产登记机构申请办理不动产权属注销登记。
阶段义务
-/
def check_054605e2efb7_41 : Clause := .duty "被征收人搬迁后" "房屋征收部门" "告知被征收人在三十日内向不动产登记机构申请办理不动产权属注销登记"
theorem rule_054605e2efb7_41 (f : Key → Fact) :
    evaluate check_054605e2efb7_41 f = .opposed ↔ Opposed check_054605e2efb7_41 f :=
  opposed_iff _ _
example : probes check_054605e2efb7_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第四十二条（节选）　房屋征收部门向被征收人交付用于产权调换房屋后，应当依法及时提供办理不动产登记手续所需的相关资料。
阶段义务
-/
def check_054605e2efb7_42 : Clause := .duty "房屋征收部门向被征收人交付用于产权调换房屋后" "" "依法及时提供办理不动产登记手续所需的相关资料"
theorem rule_054605e2efb7_42 (f : Key → Fact) :
    evaluate check_054605e2efb7_42 f = .opposed ↔ Opposed check_054605e2efb7_42 f :=
  opposed_iff _ _
example : probes check_054605e2efb7_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第二十六条（节选）　以承包集体所有的荒地的土地使用权或乡（镇）村办企业的厂房等建筑物及其占用范围内的土地使用权设定抵押时，应当经农村集体经济组织依法征得村民同意并出具书面证明。
阶段义务
-/
def check_05bb26118c4f_26 : Clause := .duty "以承包集体所有的荒地的土地使用权或乡（镇）村办企业的厂房等建筑物及其占用范围内的土地使用权设定抵押时" "" "经农村集体经济组织依法征得村民同意并出具书面证明"
theorem rule_05bb26118c4f_26 (f : Key → Fact) :
    evaluate check_05bb26118c4f_26 f = .opposed ↔ Opposed check_05bb26118c4f_26 f :=
  opposed_iff _ _
example : probes check_05bb26118c4f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第二十九条（节选）　地名录、地图、电话簿、交通时刻表、邮政编码簿、工商企业名录等地名密集出版物出版前，必须报所在地的地名主管部门审核地名。
阶段义务
-/
def check_de0b118bafec_29 : Clause := .duty "地名录、地图、电话簿、交通时刻表、邮政编码簿、工商企业名录等地名密集出版物出版前" "" "报所在地的地名主管部门审核地名"
theorem rule_de0b118bafec_29 (f : Key → Fact) :
    evaluate check_de0b118bafec_29 f = .opposed ↔ Opposed check_de0b118bafec_29 f :=
  opposed_iff _ _
example : probes check_de0b118bafec_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第十八条（节选）　村庄规划在报送审批前，应当先经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_6e1d1f706004_18 : Clause := .duty "村庄规划在报送审批前" "" "先经村民会议或者村民代表会议讨论同意"
theorem rule_6e1d1f706004_18 (f : Key → Fact) :
    evaluate check_6e1d1f706004_18 f = .opposed ↔ Opposed check_6e1d1f706004_18 f :=
  opposed_iff _ _
example : probes check_6e1d1f706004_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第四十三条（节选）　司法机关处置规划区内无合法权益来源证明的房屋、土地权益前，应当征求城乡规划主管部门意见。
阶段义务
-/
def check_6e1d1f706004_43 : Clause := .duty "司法机关处置规划区内无合法权益来源证明的房屋、土地权益前" "" "征求城乡规划主管部门意见"
theorem rule_6e1d1f706004_43 (f : Key → Fact) :
    evaluate check_6e1d1f706004_43 f = .opposed ↔ Opposed check_6e1d1f706004_43 f :=
  opposed_iff _ _
example : probes check_6e1d1f706004_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第十八条（节选）　城市地下管线工程竣工验收后，管线建设单位应当按照规定向城建档案机构移交竣工图、竣工测量成果等工程档案资料。
阶段义务
-/
def check_1173fc86e5ae_18 : Clause := .duty "城市地下管线工程竣工验收后" "管线建设单位" "按照规定向城建档案机构移交竣工图、竣工测量成果等工程档案资料"
theorem rule_1173fc86e5ae_18 (f : Key → Fact) :
    evaluate check_1173fc86e5ae_18 f = .opposed ↔ Opposed check_1173fc86e5ae_18 f :=
  opposed_iff _ _
example : probes check_1173fc86e5ae_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市城市房地产开发经营管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
原文节选
第十一条（节选）　房地产开发企业交付商品房时，应当向买受人提供商品房使用说明书和商品房质量保证书。
阶段义务
-/
def check_77ddcffda703_11 : Clause := .duty "房地产开发企业交付商品房时" "" "向买受人提供商品房使用说明书和商品房质量保证书"
theorem rule_77ddcffda703_11 (f : Key → Fact) :
    evaluate check_77ddcffda703_11 f = .opposed ↔ Opposed check_77ddcffda703_11 f :=
  opposed_iff _ _
example : probes check_77ddcffda703_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第九条（节选）　居住区配套学前教育设施建成后，建设单位应当按照规定无偿移交给所在地教育行政部门。
阶段义务
-/
def check_6414920be96c_9 : Clause := .duty "居住区配套学前教育设施建成后" "建设单位" "按照规定无偿移交给所在地教育行政部门"
theorem rule_6414920be96c_9 (f : Key → Fact) :
    evaluate check_6414920be96c_9 f = .opposed ↔ Opposed check_6414920be96c_9 f :=
  opposed_iff _ _
example : probes check_6414920be96c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第十条（节选）　规划行政主管部门在组织编制居住区建设用地的控制性详细规划时，应当明确配套设施的性质、建筑规模、用地面积、用地位置、建筑标准等内容。
阶段义务
-/
def check_19a52761a995_10 : Clause := .duty "规划行政主管部门在组织编制居住区建设用地的控制性详细规划时" "" "明确配套设施的性质、建筑规模、用地面积、用地位置、建筑标准等内容"
theorem rule_19a52761a995_10 (f : Key → Fact) :
    evaluate check_19a52761a995_10 f = .opposed ↔ Opposed check_19a52761a995_10 f :=
  opposed_iff _ _
example : probes check_19a52761a995_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第十一条（节选）　开发建设单位在报批方案设计和初步设计时，应当在设计图中注明配套设施的名称、建筑规模、用地位置、用地面积、建筑面积等。
阶段义务
-/
def check_19a52761a995_11 : Clause := .duty "开发建设单位在报批方案设计和初步设计时" "" "在设计图中注明配套设施的名称、建筑规模、用地位置、用地面积、建筑面积等"
theorem rule_19a52761a995_11 (f : Key → Fact) :
    evaluate check_19a52761a995_11 f = .opposed ↔ Opposed check_19a52761a995_11 f :=
  opposed_iff _ _
example : probes check_19a52761a995_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第十八条（节选）　房屋开发建设单位在办理房屋权属登记手续时，应当提供《配套设施建设合同履行确认证明》。
阶段义务
-/
def check_19a52761a995_18 : Clause := .duty "房屋开发建设单位在办理房屋权属登记手续时" "" "提供《配套设施建设合同履行确认证明》"
theorem rule_19a52761a995_18 (f : Key → Fact) :
    evaluate check_19a52761a995_18 f = .opposed ↔ Opposed check_19a52761a995_18 f :=
  opposed_iff _ _
example : probes check_19a52761a995_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第十一条（节选）　规划和自然资源、建设等部门在审查建设项目设计方案、初步设计文件时，应当征求民政部门的意见。
阶段义务
-/
def check_c8036594617d_11 : Clause := .duty "规划和自然资源、建设等部门在审查建设项目设计方案、初步设计文件时" "" "征求民政部门的意见"
theorem rule_c8036594617d_11 (f : Key → Fact) :
    evaluate check_c8036594617d_11 f = .opposed ↔ Opposed check_c8036594617d_11 f :=
  opposed_iff _ _
example : probes check_c8036594617d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第十三条（节选）　住宅小区配套建设的居家养老服务用房经验收合格后，建设单位应当按照土地使用权出让合同等约定移交给乡（镇）人民政府、街道办事处。
阶段义务
-/
def check_c8036594617d_13 : Clause := .duty "住宅小区配套建设的居家养老服务用房经验收合格后" "建设单位" "按照土地使用权出让合同等约定移交给乡（镇）人民政府、街道办事处"
theorem rule_c8036594617d_13 (f : Key → Fact) :
    evaluate check_c8036594617d_13 f = .opposed ↔ Opposed check_c8036594617d_13 f :=
  opposed_iff _ _
example : probes check_c8036594617d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第十四条（节选）　调整社会公共服务设施、城乡社区配套设施用途时，应当优先用于居家养老服务。
阶段义务
-/
def check_c8036594617d_14 : Clause := .duty "调整社会公共服务设施、城乡社区配套设施用途时" "" "优先用于居家养老服务"
theorem rule_c8036594617d_14 (f : Key → Fact) :
    evaluate check_c8036594617d_14 f = .opposed ↔ Opposed check_c8036594617d_14 f :=
  opposed_iff _ _
example : probes check_c8036594617d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第十四条（节选）　工会劳动法律监督委员会在受理举报、转请有关行政管理部门处理时，应当为举报人保密。
阶段义务
-/
def check_b19ab68d1b0c_14 : Clause := .duty "工会劳动法律监督委员会在受理举报、转请有关行政管理部门处理时" "" "为举报人保密"
theorem rule_b19ab68d1b0c_14 (f : Key → Fact) :
    evaluate check_b19ab68d1b0c_14 f = .opposed ↔ Opposed check_b19ab68d1b0c_14 f :=
  opposed_iff _ _
example : probes check_b19ab68d1b0c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第十九条（节选）　特许经营协议签订后，特许经营者应当及时到有关行政主管部门办理相关手续。
阶段义务
-/
def check_e7856c8760e3_19 : Clause := .duty "特许经营协议签订后" "特许经营者" "及时到有关行政主管部门办理相关手续"
theorem rule_e7856c8760e3_19 (f : Key → Fact) :
    evaluate check_e7856c8760e3_19 f = .opposed ↔ Opposed check_e7856c8760e3_19 f :=
  opposed_iff _ _
example : probes check_e7856c8760e3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第三十二条（节选）　财政、价格、国资等部门在制定涉及特许经营项目的有关政策时，应当征求市市政公用事业行政主管部门的意见。
阶段义务
-/
def check_e7856c8760e3_32 : Clause := .duty "财政、价格、国资等部门在制定涉及特许经营项目的有关政策时" "" "征求市市政公用事业行政主管部门的意见"
theorem rule_e7856c8760e3_32 (f : Key → Fact) :
    evaluate check_e7856c8760e3_32 f = .opposed ↔ Opposed check_e7856c8760e3_32 f :=
  opposed_iff _ _
example : probes check_e7856c8760e3_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第十一条（节选）　市政设施建设单位在项目开工前，应当到市政设施主管部门办理接收管理界定、登记手续。
阶段义务
-/
def check_8afb9d0ad596_11 : Clause := .duty "市政设施建设单位在项目开工前" "" "到市政设施主管部门办理接收管理界定、登记手续"
theorem rule_8afb9d0ad596_11 (f : Key → Fact) :
    evaluate check_8afb9d0ad596_11 f = .opposed ↔ Opposed check_8afb9d0ad596_11 f :=
  opposed_iff _ _
example : probes check_8afb9d0ad596_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第十二条（节选）　市政设施交付使用前，建设单位应当与接收管理单位办理工程交接。
阶段义务
-/
def check_8afb9d0ad596_12 : Clause := .duty "市政设施交付使用前" "建设单位" "与接收管理单位办理工程交接"
theorem rule_8afb9d0ad596_12 (f : Key → Fact) :
    evaluate check_8afb9d0ad596_12 f = .opposed ↔ Opposed check_8afb9d0ad596_12 f :=
  opposed_iff _ _
example : probes check_8afb9d0ad596_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第十三条（节选）　设计单位变更施工图设计文件时，应当满足施工安全规范要求。
阶段义务
-/
def check_9068ab1e158f_13 : Clause := .duty "设计单位变更施工图设计文件时" "" "满足施工安全规范要求"
theorem rule_9068ab1e158f_13 (f : Key → Fact) :
    evaluate check_9068ab1e158f_13 f = .opposed ↔ Opposed check_9068ab1e158f_13 f :=
  opposed_iff _ _
example : probes check_9068ab1e158f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第二十一条（节选）　作业人员进入新的岗位或者新的施工现场前，应当接受安全生产教育培训。
阶段义务
-/
def check_9068ab1e158f_21 : Clause := .duty "作业人员进入新的岗位或者新的施工现场前" "" "接受安全生产教育培训"
theorem rule_9068ab1e158f_21 (f : Key → Fact) :
    evaluate check_9068ab1e158f_21 f = .opposed ↔ Opposed check_9068ab1e158f_21 f :=
  opposed_iff _ _
example : probes check_9068ab1e158f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第二十八条（节选）　遇台风、暴风雨、冰雪等天气时，施工单位应当对现场临时设施、起重机械、脚手架、围堰等重点部位及时采取安全措施。
阶段义务
-/
def check_9068ab1e158f_28 : Clause := .duty "遇台风、暴风雨、冰雪等天气时" "施工单位" "对现场临时设施、起重机械、脚手架、围堰等重点部位及时采取安全措施"
theorem rule_9068ab1e158f_28 (f : Key → Fact) :
    evaluate check_9068ab1e158f_28 f = .opposed ↔ Opposed check_9068ab1e158f_28 f :=
  opposed_iff _ _
example : probes check_9068ab1e158f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第三十一条（节选）　建设工程开工前，施工单位应当为施工现场作业人员办理建筑施工人身意外伤害保险。
阶段义务
-/
def check_9068ab1e158f_31 : Clause := .duty "建设工程开工前" "施工单位" "为施工现场作业人员办理建筑施工人身意外伤害保险"
theorem rule_9068ab1e158f_31 (f : Key → Fact) :
    evaluate check_9068ab1e158f_31 f = .opposed ↔ Opposed check_9068ab1e158f_31 f :=
  opposed_iff _ _
example : probes check_9068ab1e158f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第八条（节选）　征地房屋补偿实施方案经批准后，市国土资源管理部门应当予以公告。
阶段义务
-/
def check_ba0a3112b7a6_8 : Clause := .duty "征地房屋补偿实施方案经批准后" "市国土资源管理部门" "予以公告"
theorem rule_ba0a3112b7a6_8 (f : Key → Fact) :
    evaluate check_ba0a3112b7a6_8 f = .opposed ↔ Opposed check_ba0a3112b7a6_8 f :=
  opposed_iff _ _
example : probes check_ba0a3112b7a6_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第十八条（节选）　志愿者因升学、就业等原因需要志愿服务证明时，志愿服务组织应当发给志愿服务绩效证明书。
阶段义务
-/
def check_1798c800d825_18 : Clause := .duty "志愿者因升学、就业等原因需要志愿服务证明时" "志愿服务组织" "发给志愿服务绩效证明书"
theorem rule_1798c800d825_18 (f : Key → Fact) :
    evaluate check_1798c800d825_18 f = .opposed ↔ Opposed check_1798c800d825_18 f :=
  opposed_iff _ _
example : probes check_1798c800d825_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第十七条（节选）　区、县（市）住房城乡建设主管部门受理国有土地上住宅房屋装修备案后，应当提供装修码。
阶段义务
-/
def check_f55caa1537d5_17 : Clause := .duty "区、县（市）住房城乡建设主管部门受理国有土地上住宅房屋装修备案后" "" "提供装修码"
theorem rule_f55caa1537d5_17 (f : Key → Fact) :
    evaluate check_f55caa1537d5_17 f = .opposed ↔ Opposed check_f55caa1537d5_17 f :=
  opposed_iff _ _
example : probes check_f55caa1537d5_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第十二条（节选）　未经批准，任何单位和个人不得进行考古勘探、发掘和采集标本。
批准或同意等前提
-/
def check_a32a112b6f94_12 : Clause := .ban "未经批准" "任何单位和个人" "进行考古勘探、发掘和采集标本"
theorem rule_a32a112b6f94_12 (f : Key → Fact) :
    evaluate check_a32a112b6f94_12 f = .opposed ↔ Opposed check_a32a112b6f94_12 f :=
  opposed_iff _ _
example : probes check_a32a112b6f94_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第二十一条（节选）　墙体和屋面等保温隔热工程隐蔽前，监理人员应当对其进行专项验收。
阶段义务
-/
def check_847d4b1e5572_21 : Clause := .duty "墙体和屋面等保温隔热工程隐蔽前" "监理人员" "对其进行专项验收"
theorem rule_847d4b1e5572_21 (f : Key → Fact) :
    evaluate check_847d4b1e5572_21 f = .opposed ↔ Opposed check_847d4b1e5572_21 f :=
  opposed_iff _ _
example : probes check_847d4b1e5572_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第十八条（节选）　未经水行政主管部门审查同意，建设单位不得开工建设。
批准或同意等前提
-/
def check_71edcb100373_18 : Clause := .ban "未经水行政主管部门审查同意" "建设单位" "开工建设"
theorem rule_71edcb100373_18 (f : Key → Fact) :
    evaluate check_71edcb100373_18 f = .opposed ↔ Opposed check_71edcb100373_18 f :=
  opposed_iff _ _
example : probes check_71edcb100373_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第二十三条（节选）　临时占用、挖掘完毕后，应当恢复原状。
阶段义务
-/
def check_71edcb100373_23 : Clause := .duty "临时占用、挖掘完毕后" "" "恢复原状"
theorem rule_71edcb100373_23 (f : Key → Fact) :
    evaluate check_71edcb100373_23 f = .opposed ↔ Opposed check_71edcb100373_23 f :=
  opposed_iff _ _
example : probes check_71edcb100373_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第十八条（节选）　流动人口在申领居住证时，应当真实、准确、完整地提供有关信息。
阶段义务
-/
def check_d2bfdacd0b66_18 : Clause := .duty "流动人口在申领居住证时" "" "真实、准确、完整地提供有关信息"
theorem rule_d2bfdacd0b66_18 (f : Key → Fact) :
    evaluate check_d2bfdacd0b66_18 f = .opposed ↔ Opposed check_d2bfdacd0b66_18 f :=
  opposed_iff _ _
example : probes check_d2bfdacd0b66_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第十四条（节选）　市级湿地名录发布时，应当同时确定每个湿地的管护责任单位。
阶段义务
-/
def check_c2bb5514f5c1_14 : Clause := .duty "市级湿地名录发布时" "" "同时确定每个湿地的管护责任单位"
theorem rule_c2bb5514f5c1_14 (f : Key → Fact) :
    evaluate check_c2bb5514f5c1_14 f = .opposed ↔ Opposed check_c2bb5514f5c1_14 f :=
  opposed_iff _ _
example : probes check_c2bb5514f5c1_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第二十五条（节选）　燃气设施改迁工程完工后，燃气经营者应当按照有关规定向城建档案管理机构移交工程档案。
阶段义务
-/
def check_3538b5e4481e_25 : Clause := .duty "燃气设施改迁工程完工后" "燃气经营者" "按照有关规定向城建档案管理机构移交工程档案"
theorem rule_3538b5e4481e_25 (f : Key → Fact) :
    evaluate check_3538b5e4481e_25 f = .opposed ↔ Opposed check_3538b5e4481e_25 f :=
  opposed_iff _ _
example : probes check_3538b5e4481e_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第十三条（节选）　爱国卫生活动月期间，应当结合当地突出的社会卫生问题开展活动。
阶段义务
-/
def check_e7f66d2f8b24_13 : Clause := .duty "爱国卫生活动月期间" "" "结合当地突出的社会卫生问题开展活动"
theorem rule_e7f66d2f8b24_13 (f : Key → Fact) :
    evaluate check_e7f66d2f8b24_13 f = .opposed ↔ Opposed check_e7f66d2f8b24_13 f :=
  opposed_iff _ _
example : probes check_e7f66d2f8b24_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第九条（节选）　有关主管部门在进行建设工程设计方案审查时，应当征求区、县（市）房产主管部门的意见。
阶段义务
-/
def check_2b7f3803d975_9 : Clause := .duty "有关主管部门在进行建设工程设计方案审查时" "" "征求区、县（市）房产主管部门的意见"
theorem rule_2b7f3803d975_9 (f : Key → Fact) :
    evaluate check_2b7f3803d975_9 f = .opposed ↔ Opposed check_2b7f3803d975_9 f :=
  opposed_iff _ _
example : probes check_2b7f3803d975_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第六十二条（节选）　物业服务人对物业装饰装修活动进行巡查时，业主、非业主使用人和装饰装修企业及其人员应当予以配合。
阶段义务
-/
def check_2b7f3803d975_62 : Clause := .duty "物业服务人对物业装饰装修活动进行巡查时" "业主、非业主使用人和装饰装修企业及其人员" "予以配合"
theorem rule_2b7f3803d975_62 (f : Key → Fact) :
    evaluate check_2b7f3803d975_62 f = .opposed ↔ Opposed check_2b7f3803d975_62 f :=
  opposed_iff _ _
example : probes check_2b7f3803d975_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第六十四条（节选）　物业交付时，建设单位应当将有关专业设施设备移交专业单位管理的情况予以公布。
阶段义务
-/
def check_2b7f3803d975_64 : Clause := .duty "物业交付时" "建设单位" "将有关专业设施设备移交专业单位管理的情况予以公布"
theorem rule_2b7f3803d975_64 (f : Key → Fact) :
    evaluate check_2b7f3803d975_64 f = .opposed ↔ Opposed check_2b7f3803d975_64 f :=
  opposed_iff _ _
example : probes check_2b7f3803d975_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第四十九条（节选）　生态环境损害发生后，市人民政府或者其指定的部门、机构应当组织开展生态环境损害调查、鉴定评估、修复方案编制等工作。
阶段义务
-/
def check_f0b4232fc984_49 : Clause := .duty "生态环境损害发生后" "市人民政府或者其指定的部门、机构" "组织开展生态环境损害调查、鉴定评估、修复方案编制等工作"
theorem rule_f0b4232fc984_49 (f : Key → Fact) :
    evaluate check_f0b4232fc984_49 f = .opposed ↔ Opposed check_f0b4232fc984_49 f :=
  opposed_iff _ _
example : probes check_f0b4232fc984_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第十条（节选）　在电梯投入使用前，电梯制造单位应当为电梯使用单位提供安全使用电梯培训服务。
阶段义务
-/
def check_def53be66664_10 : Clause := .duty "在电梯投入使用前" "电梯制造单位" "为电梯使用单位提供安全使用电梯培训服务"
theorem rule_def53be66664_10 (f : Key → Fact) :
    evaluate check_def53be66664_10 f = .opposed ↔ Opposed check_def53be66664_10 f :=
  opposed_iff _ _
example : probes check_def53be66664_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第十六条（节选）　新安装的乘客电梯在交付使用前，建设单位应当完成电梯轿厢和井道通信信号覆盖。
阶段义务
-/
def check_def53be66664_16 : Clause := .duty "新安装的乘客电梯在交付使用前" "建设单位" "完成电梯轿厢和井道通信信号覆盖"
theorem rule_def53be66664_16 (f : Key → Fact) :
    evaluate check_def53be66664_16 f = .opposed ↔ Opposed check_def53be66664_16 f :=
  opposed_iff _ _
example : probes check_def53be66664_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第二十六条（节选）　未经电梯使用单位书面同意，不得转包、分包维护保养业务。
批准或同意等前提
-/
def check_def53be66664_26 : Clause := .ban "未经电梯使用单位书面同意" "" "转包、分包维护保养业务"
theorem rule_def53be66664_26 (f : Key → Fact) :
    evaluate check_def53be66664_26 f = .opposed ↔ Opposed check_def53be66664_26 f :=
  opposed_iff _ _
example : probes check_def53be66664_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第二十七条（节选）　商事调解组织、参与矛盾纠纷市场化调解工作的律师事务所及律师在受理矛盾纠纷前，应当将调解服务费收费标准、收费方式明确告知矛盾纠纷的当事人。
阶段义务
-/
def check_903ecd00d8eb_27 : Clause := .duty "商事调解组织、参与矛盾纠纷市场化调解工作的律师事务所及律师在受理矛盾纠纷前" "" "将调解服务费收费标准、收费方式明确告知矛盾纠纷的当事人"
theorem rule_903ecd00d8eb_27 (f : Key → Fact) :
    evaluate check_903ecd00d8eb_27 f = .opposed ↔ Opposed check_903ecd00d8eb_27 f :=
  opposed_iff _ _
example : probes check_903ecd00d8eb_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第二十八条（节选）　在提供信用服务时，不得强迫或者变相强迫信用主体接受关联业务。
阶段禁止
-/
def check_0c87d3256e78_28 : Clause := .ban "在提供信用服务时" "" "强迫或者变相强迫信用主体接受关联业务"
theorem rule_0c87d3256e78_28 (f : Key → Fact) :
    evaluate check_0c87d3256e78_28 f = .opposed ↔ Opposed check_0c87d3256e78_28 f :=
  opposed_iff _ _
example : probes check_0c87d3256e78_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第十六条（节选）　绩效责任单位在编制绩效管理规划、制定和调整年度绩效目标时，应当向社会公众公开征求意见。
阶段义务
-/
def check_1fa10459c64f_16 : Clause := .duty "绩效责任单位在编制绩效管理规划、制定和调整年度绩效目标时" "" "向社会公众公开征求意见"
theorem rule_1fa10459c64f_16 (f : Key → Fact) :
    evaluate check_1fa10459c64f_16 f = .opposed ↔ Opposed check_1fa10459c64f_16 f :=
  opposed_iff _ _
example : probes check_1fa10459c64f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第十六条（节选）　在良渚古城遗址保护区域内依法进行土地出让或者划拨前，余杭区人民政府应当依法报请省文物行政部门组织考古调查、勘探。
阶段义务
-/
def check_89cebb83f849_16 : Clause := .duty "在良渚古城遗址保护区域内依法进行土地出让或者划拨前" "余杭区人民政府" "依法报请省文物行政部门组织考古调查、勘探"
theorem rule_89cebb83f849_16 (f : Key → Fact) :
    evaluate check_89cebb83f849_16 f = .opposed ↔ Opposed check_89cebb83f849_16 f :=
  opposed_iff _ _
example : probes check_89cebb83f849_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第二十七条（节选）　未经该证明商标专用权人许可，不得擅自使用。
批准或同意等前提
-/
def check_102a912afffd_27 : Clause := .ban "未经该证明商标专用权人许可" "" "擅自使用"
theorem rule_102a912afffd_27 (f : Key → Fact) :
    evaluate check_102a912afffd_27 f = .opposed ↔ Opposed check_102a912afffd_27 f :=
  opposed_iff _ _
example : probes check_102a912afffd_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第三十四条（节选）　机动车临时停车时，应当紧靠道路右侧并开启危险报警闪光灯或者右转向灯。
阶段义务
-/
def check_77762c64847f_34 : Clause := .duty "机动车临时停车时" "" "紧靠道路右侧并开启危险报警闪光灯或者右转向灯"
theorem rule_77762c64847f_34 (f : Key → Fact) :
    evaluate check_77762c64847f_34 f = .opposed ↔ Opposed check_77762c64847f_34 f :=
  opposed_iff _ _
example : probes check_77762c64847f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第三十九条（节选）　道路运输管理机构确定行驶路线和停车地点时，应当征求公安机关交通管理部门的意见。
阶段义务
-/
def check_77762c64847f_39 : Clause := .duty "道路运输管理机构确定行驶路线和停车地点时" "" "征求公安机关交通管理部门的意见"
theorem rule_77762c64847f_39 (f : Key → Fact) :
    evaluate check_77762c64847f_39 f = .opposed ↔ Opposed check_77762c64847f_39 f :=
  opposed_iff _ _
example : probes check_77762c64847f_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第三十条（节选）　市和县（市）人民政府在编制土地利用年度计划时，应当依法落实钱塘江及两岸区域基础设施和重点项目的建设用地。
阶段义务
-/
def check_151e28daca59_30 : Clause := .duty "市和县（市）人民政府在编制土地利用年度计划时" "" "依法落实钱塘江及两岸区域基础设施和重点项目的建设用地"
theorem rule_151e28daca59_30 (f : Key → Fact) :
    evaluate check_151e28daca59_30 f = .opposed ↔ Opposed check_151e28daca59_30 f :=
  opposed_iff _ _
example : probes check_151e28daca59_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第七条（节选）　未经许可，任何单位和个人不得养犬。
批准或同意等前提
-/
def check_f08faaa45063_7 : Clause := .ban "未经许可" "任何单位和个人" "养犬"
theorem rule_f08faaa45063_7 (f : Key → Fact) :
    evaluate check_f08faaa45063_7 f = .opposed ↔ Opposed check_f08faaa45063_7 f :=
  opposed_iff _ _
example : probes check_f08faaa45063_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第二十一条（节选）　医疗机构接受家庭暴力受害人就诊时，应当做好诊断、治疗记录。
阶段义务
-/
def check_2b9df8162897_21 : Clause := .duty "医疗机构接受家庭暴力受害人就诊时" "" "做好诊断、治疗记录"
theorem rule_2b9df8162897_21 (f : Key → Fact) :
    evaluate check_2b9df8162897_21 f = .opposed ↔ Opposed check_2b9df8162897_21 f :=
  opposed_iff _ _
example : probes check_2b9df8162897_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第十三条（节选）　市城乡规划主管部门在依法审批建设项目时，应当就建设项目对西湖文化景观的影响情况征求风景区管委会的意见。
阶段义务
-/
def check_e0a9b96423fb_13 : Clause := .duty "市城乡规划主管部门在依法审批建设项目时" "" "就建设项目对西湖文化景观的影响情况征求风景区管委会的意见"
theorem rule_e0a9b96423fb_13 (f : Key → Fact) :
    evaluate check_e0a9b96423fb_13 f = .opposed ↔ Opposed check_e0a9b96423fb_13 f :=
  opposed_iff _ _
example : probes check_e0a9b96423fb_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第四十四条（节选）　工商行政主管部门在核发营业执照时，应当执行风景区商业网点规划。
阶段义务
-/
def check_c7039608f55f_44 : Clause := .duty "工商行政主管部门在核发营业执照时" "" "执行风景区商业网点规划"
theorem rule_c7039608f55f_44 (f : Key → Fact) :
    evaluate check_c7039608f55f_44 f = .opposed ↔ Opposed check_c7039608f55f_44 f :=
  opposed_iff _ _
example : probes check_c7039608f55f_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第六十一条（节选）　在接到责令停止违法建设的决定后，应当立即停止施工。
阶段义务
-/
def check_c7039608f55f_61 : Clause := .duty "在接到责令停止违法建设的决定后" "" "立即停止施工"
theorem rule_c7039608f55f_61 (f : Key → Fact) :
    evaluate check_c7039608f55f_61 f = .opposed ↔ Opposed check_c7039608f55f_61 f :=
  opposed_iff _ _
example : probes check_c7039608f55f_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
