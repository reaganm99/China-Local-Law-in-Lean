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

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第五十三条（节选）　大型企业在项目转包、分包过程中，不得利用优势地位要求中小企业接受不合理的条件或者对中小企业的经营活动进行不合理的限制。
阶段禁止
-/
def check_6e5a65df1ffb_53 : Clause := .ban "大型企业在项目转包、分包过程中" "" "利用优势地位要求中小企业接受不合理的条件或者对中小企业的经营活动进行不合理的限制"
theorem rule_6e5a65df1ffb_53 (f : Key → Fact) :
    evaluate check_6e5a65df1ffb_53 f = .opposed ↔ Opposed check_6e5a65df1ffb_53 f :=
  opposed_iff _ _
example : probes check_6e5a65df1ffb_53 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第十九条（节选）　城乡规划主管部门在核发学校建设规划许可证前，应当征求教育行政部门的意见。
阶段义务
-/
def check_98ff8c4e68c3_19 : Clause := .duty "城乡规划主管部门在核发学校建设规划许可证前" "" "征求教育行政部门的意见"
theorem rule_98ff8c4e68c3_19 (f : Key → Fact) :
    evaluate check_98ff8c4e68c3_19 f = .opposed ↔ Opposed check_98ff8c4e68c3_19 f :=
  opposed_iff _ _
example : probes check_98ff8c4e68c3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第二十七条（节选）　学校建设工程完工后，应当依法组织竣工验收。
阶段义务
-/
def check_98ff8c4e68c3_27 : Clause := .duty "学校建设工程完工后" "" "依法组织竣工验收"
theorem rule_98ff8c4e68c3_27 (f : Key → Fact) :
    evaluate check_98ff8c4e68c3_27 f = .opposed ↔ Opposed check_98ff8c4e68c3_27 f :=
  opposed_iff _ _
example : probes check_98ff8c4e68c3_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第三十条（节选）　未经本级人民政府有关部门批准，学校不得出让出租校舍、教育教学设施设备和场地或者改变其用途。
批准或同意等前提
-/
def check_98ff8c4e68c3_30 : Clause := .ban "未经本级人民政府有关部门批准" "学校" "出让出租校舍、教育教学设施设备和场地或者改变其用途"
theorem rule_98ff8c4e68c3_30 (f : Key → Fact) :
    evaluate check_98ff8c4e68c3_30 f = .opposed ↔ Opposed check_98ff8c4e68c3_30 f :=
  opposed_iff _ _
example : probes check_98ff8c4e68c3_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第五条（节选）　县（市、区）人民政府工作部门及其派出机构办理涉及乡镇辖区的服务管理事项时，乡镇人民政府应当依照法律、法规、规章和县级以上人民政府相关规定予以配合。
阶段义务
-/
def check_4b1bbe0b176b_5 : Clause := .duty "县（市、区）人民政府工作部门及其派出机构办理涉及乡镇辖区的服务管理事项时" "乡镇人民政府" "依照法律、法规、规章和县级以上人民政府相关规定予以配合"
theorem rule_4b1bbe0b176b_5 (f : Key → Fact) :
    evaluate check_4b1bbe0b176b_5 f = .opposed ↔ Opposed check_4b1bbe0b176b_5 f :=
  opposed_iff _ _
example : probes check_4b1bbe0b176b_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第二十八条（节选）　立法听证会结束之后，听证机构应当尽快组织制作听证报告。
阶段义务
-/
def check_a853768c455c_28 : Clause := .duty "立法听证会结束之后" "听证机构" "尽快组织制作听证报告"
theorem rule_a853768c455c_28 (f : Key → Fact) :
    evaluate check_a853768c455c_28 f = .opposed ↔ Opposed check_a853768c455c_28 f :=
  opposed_iff _ _
example : probes check_a853768c455c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第三十八条（节选）　采用按表决器方式时，常务委员会组成人员应当按表决器。
阶段义务
-/
def check_0328901fc30f_38 : Clause := .duty "采用按表决器方式时" "常务委员会组成人员" "按表决器"
theorem rule_0328901fc30f_38 (f : Key → Fact) :
    evaluate check_0328901fc30f_38 f = .opposed ↔ Opposed check_0328901fc30f_38 f :=
  opposed_iff _ _
example : probes check_0328901fc30f_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第三十七条（节选）　重新办理时，承办单位应当听取代表意见。
阶段义务
-/
def check_54d1c01650ec_37 : Clause := .duty "重新办理时" "承办单位" "听取代表意见"
theorem rule_54d1c01650ec_37 (f : Key → Fact) :
    evaluate check_54d1c01650ec_37 f = .opposed ↔ Opposed check_54d1c01650ec_37 f :=
  opposed_iff _ _
example : probes check_54d1c01650ec_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第三十九条（节选）　财政经济委员会进行初步审查时，应当邀请省人民代表大会代表参加。
阶段义务
-/
def check_54d1c01650ec_39 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请省人民代表大会代表参加"
theorem rule_54d1c01650ec_39 (f : Key → Fact) :
    evaluate check_54d1c01650ec_39 f = .opposed ↔ Opposed check_54d1c01650ec_39 f :=
  opposed_iff _ _
example : probes check_54d1c01650ec_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第十四条（节选）　国有资产监督管理机构对其委派的国家出资企业董事会成员进行考核时，应当将其在重大决策时的表决意见纳入考核内容。
阶段义务
-/
def check_d4ffc7ba2a70_14 : Clause := .duty "国有资产监督管理机构对其委派的国家出资企业董事会成员进行考核时" "" "将其在重大决策时的表决意见纳入考核内容"
theorem rule_d4ffc7ba2a70_14 (f : Key → Fact) :
    evaluate check_d4ffc7ba2a70_14 f = .opposed ↔ Opposed check_d4ffc7ba2a70_14 f :=
  opposed_iff _ _
example : probes check_d4ffc7ba2a70_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第二十一条（节选）　县级以上人民政府制定行业发展政策措施和开展实施效果评价时，应当充分听取行业协会商会的意见。
阶段义务
-/
def check_6c39065599ce_21 : Clause := .duty "县级以上人民政府制定行业发展政策措施和开展实施效果评价时" "" "充分听取行业协会商会的意见"
theorem rule_6c39065599ce_21 (f : Key → Fact) :
    evaluate check_6c39065599ce_21 f = .opposed ↔ Opposed check_6c39065599ce_21 f :=
  opposed_iff _ _
example : probes check_6c39065599ce_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第三十七条（节选）　建设单位在建设工程开工前，应当向城建档案管理机构或者供热企业查明有关地下供热管线的情况。
阶段义务
-/
def check_a01acc47c94e_37 : Clause := .duty "建设单位在建设工程开工前" "" "向城建档案管理机构或者供热企业查明有关地下供热管线的情况"
theorem rule_a01acc47c94e_37 (f : Key → Fact) :
    evaluate check_a01acc47c94e_37 f = .opposed ↔ Opposed check_a01acc47c94e_37 f :=
  opposed_iff _ _
example : probes check_a01acc47c94e_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第三十三条（节选）　非工作期间，不得穿着制式服装、佩戴标识。
阶段禁止
-/
def check_0ee12b4ac75d_33 : Clause := .ban "非工作期间" "" "穿着制式服装、佩戴标识"
theorem rule_0ee12b4ac75d_33 (f : Key → Fact) :
    evaluate check_0ee12b4ac75d_33 f = .opposed ↔ Opposed check_0ee12b4ac75d_33 f :=
  opposed_iff _ _
example : probes check_0ee12b4ac75d_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第十五条（节选）　涉路工程设施、非公路标志建成后，交通运输主管部门应当按规定会同公安机关交通管理等部门验收。
阶段义务
-/
def check_2dc39b38b2df_15 : Clause := .duty "涉路工程设施、非公路标志建成后" "交通运输主管部门" "按规定会同公安机关交通管理等部门验收"
theorem rule_2dc39b38b2df_15 (f : Key → Fact) :
    evaluate check_2dc39b38b2df_15 f = .opposed ↔ Opposed check_2dc39b38b2df_15 f :=
  opposed_iff _ _
example : probes check_2dc39b38b2df_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第二十四条（节选）　农业机械在易燃物场区作业时，应当安装防火罩。
阶段义务
-/
def check_cac238dd912a_24 : Clause := .duty "农业机械在易燃物场区作业时" "" "安装防火罩"
theorem rule_cac238dd912a_24 (f : Key → Fact) :
    evaluate check_cac238dd912a_24 f = .opposed ↔ Opposed check_cac238dd912a_24 f :=
  opposed_iff _ _
example : probes check_cac238dd912a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第二十九条（节选）　因自然灾害或者其他突发事件致使农村公路中断或者严重损坏时，县（市、区）和乡镇人民政府应当及时组织修复。
阶段义务
-/
def check_c8ff79c0c7bf_29 : Clause := .duty "因自然灾害或者其他突发事件致使农村公路中断或者严重损坏时" "县（市、区）和乡镇人民政府" "及时组织修复"
theorem rule_c8ff79c0c7bf_29 (f : Key → Fact) :
    evaluate check_c8ff79c0c7bf_29 f = .opposed ↔ Opposed check_c8ff79c0c7bf_29 f :=
  opposed_iff _ _
example : probes check_c8ff79c0c7bf_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第八条（节选）　乡（镇）经营管理部门对村办企业进行审计时，应当会同乡镇企业主管部门进行。
阶段义务
-/
def check_7333a7e5c99c_8 : Clause := .duty "乡（镇）经营管理部门对村办企业进行审计时" "" "会同乡镇企业主管部门进行"
theorem rule_7333a7e5c99c_8 (f : Key → Fact) :
    evaluate check_7333a7e5c99c_8 f = .opposed ↔ Opposed check_7333a7e5c99c_8 f :=
  opposed_iff _ _
example : probes check_7333a7e5c99c_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第十六条（节选）　审计决定经送达生效后，被审计单位和有关单位必须执行。
阶段义务
-/
def check_7333a7e5c99c_16 : Clause := .duty "审计决定经送达生效后" "被审计单位和有关单位" "执行"
theorem rule_7333a7e5c99c_16 (f : Key → Fact) :
    evaluate check_7333a7e5c99c_16 f = .opposed ↔ Opposed check_7333a7e5c99c_16 f :=
  opposed_iff _ _
example : probes check_7333a7e5c99c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第三十一条（节选）　动物检疫机构受理检疫申报后，应当指派官方兽医依照国家标准、技术规程等实施检疫。
阶段义务
-/
def check_25adf47f94ad_31 : Clause := .duty "动物检疫机构受理检疫申报后" "" "指派官方兽医依照国家标准、技术规程等实施检疫"
theorem rule_25adf47f94ad_31 (f : Key → Fact) :
    evaluate check_25adf47f94ad_31 f = .opposed ↔ Opposed check_25adf47f94ad_31 f :=
  opposed_iff _ _
example : probes check_25adf47f94ad_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第三十二条（节选）　仲裁庭在作出裁决前，应当先行调解。
阶段义务
-/
def check_ad20becafe1b_32 : Clause := .duty "仲裁庭在作出裁决前" "" "先行调解"
theorem rule_ad20becafe1b_32 (f : Key → Fact) :
    evaluate check_ad20becafe1b_32 f = .opposed ↔ Opposed check_ad20becafe1b_32 f :=
  opposed_iff _ _
example : probes check_ad20becafe1b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第八条（节选）　用人单位招用劳动者时，应当如实告知劳动者工作内容、工作条件、工作地点、安全生产状况、职业危害、劳动报酬、社会保险以及直接涉及劳动者切身利益的其他事项。
阶段义务
-/
def check_7912c8cb29ce_8 : Clause := .duty "用人单位招用劳动者时" "" "如实告知劳动者工作内容、工作条件、工作地点、安全生产状况、职业危害、劳动报酬、社会保险以及直接涉及劳动者切身利益的其他事项"
theorem rule_7912c8cb29ce_8 (f : Key → Fact) :
    evaluate check_7912c8cb29ce_8 f = .opposed ↔ Opposed check_7912c8cb29ce_8 f :=
  opposed_iff _ _
example : probes check_7912c8cb29ce_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第二十八条（节选）　在政府采购活动和政府组织的招标投标活动中，任何组织和个人不得以不合理的条件对华侨投资企业实行差别待遇或者歧视待遇。
阶段禁止
-/
def check_bd37acf5fbc1_28 : Clause := .ban "在政府采购活动和政府组织的招标投标活动中" "任何组织和个人" "以不合理的条件对华侨投资企业实行差别待遇或者歧视待遇"
theorem rule_bd37acf5fbc1_28 (f : Key → Fact) :
    evaluate check_bd37acf5fbc1_28 f = .opposed ↔ Opposed check_bd37acf5fbc1_28 f :=
  opposed_iff _ _
example : probes check_bd37acf5fbc1_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第三十一条（节选）　代表候选人提名前，选举委员会应当向选民说明提名的方法、程序和应注意的事项。
阶段义务
-/
def check_1e09e07284c3_31 : Clause := .duty "代表候选人提名前" "选举委员会" "向选民说明提名的方法、程序和应注意的事项"
theorem rule_1e09e07284c3_31 (f : Key → Fact) :
    evaluate check_1e09e07284c3_31 f = .opposed ↔ Opposed check_1e09e07284c3_31 f :=
  opposed_iff _ _
example : probes check_1e09e07284c3_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第七条（节选）　新建口岸港口、码头、机场、集装箱中转站以及老口岸扩建工程正式立项前，项目主管部门应当征求口岸综合管理机构的意见。
阶段义务
-/
def check_f9bad2dc8c42_7 : Clause := .duty "新建口岸港口、码头、机场、集装箱中转站以及老口岸扩建工程正式立项前" "项目主管部门" "征求口岸综合管理机构的意见"
theorem rule_f9bad2dc8c42_7 (f : Key → Fact) :
    evaluate check_f9bad2dc8c42_7 f = .opposed ↔ Opposed check_f9bad2dc8c42_7 f :=
  opposed_iff _ _
example : probes check_f9bad2dc8c42_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第十四条（节选）　房地产开发企业在商品房现售前，应当将房地产开发项目手册及符合商品房现售条件的有关证明文件报商品房销售管理部门备案。
阶段义务
-/
def check_7ee3cbba4920_14 : Clause := .duty "房地产开发企业在商品房现售前" "" "将房地产开发项目手册及符合商品房现售条件的有关证明文件报商品房销售管理部门备案"
theorem rule_7ee3cbba4920_14 (f : Key → Fact) :
    evaluate check_7ee3cbba4920_14 f = .opposed ↔ Opposed check_7ee3cbba4920_14 f :=
  opposed_iff _ _
example : probes check_7ee3cbba4920_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第三十一条（节选）　房地产开发企业和商品房承销机构与买受人未解除商品房买卖合同前，不得将作为合同标的物的商品房再行销售给他人。
阶段禁止
-/
def check_7ee3cbba4920_31 : Clause := .ban "房地产开发企业和商品房承销机构与买受人未解除商品房买卖合同前" "" "将作为合同标的物的商品房再行销售给他人"
theorem rule_7ee3cbba4920_31 (f : Key → Fact) :
    evaluate check_7ee3cbba4920_31 f = .opposed ↔ Opposed check_7ee3cbba4920_31 f :=
  opposed_iff _ _
example : probes check_7ee3cbba4920_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第三十九条（节选）　产生、收集、贮存、利用、处置危险废物的单位终止或者搬迁前，应当制定并实施污染防治工作方案。
阶段义务
-/
def check_0655d78b77ae_39 : Clause := .duty "产生、收集、贮存、利用、处置危险废物的单位终止或者搬迁前" "" "制定并实施污染防治工作方案"
theorem rule_0655d78b77ae_39 (f : Key → Fact) :
    evaluate check_0655d78b77ae_39 f = .opposed ↔ Opposed check_0655d78b77ae_39 f :=
  opposed_iff _ _
example : probes check_0655d78b77ae_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第三十五条（节选）　被征收人搬迁后，房屋征收部门应当将房屋征收决定、被征收房屋清单提供给房屋、土地登记机构。
阶段义务
-/
def check_344b89e5164a_35 : Clause := .duty "被征收人搬迁后" "房屋征收部门" "将房屋征收决定、被征收房屋清单提供给房屋、土地登记机构"
theorem rule_344b89e5164a_35 (f : Key → Fact) :
    evaluate check_344b89e5164a_35 f = .opposed ↔ Opposed check_344b89e5164a_35 f :=
  opposed_iff _ _
example : probes check_344b89e5164a_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第三十九条（节选）　采取集中投票、抽签或者摇号等方式选定房地产价格评估机构时，房屋征收部门应当邀请被征收人、乡镇人民政府、街道办事处和居民委员会代表等进行现场监督。
阶段义务
-/
def check_344b89e5164a_39 : Clause := .duty "采取集中投票、抽签或者摇号等方式选定房地产价格评估机构时" "房屋征收部门" "邀请被征收人、乡镇人民政府、街道办事处和居民委员会代表等进行现场监督"
theorem rule_344b89e5164a_39 (f : Key → Fact) :
    evaluate check_344b89e5164a_39 f = .opposed ↔ Opposed check_344b89e5164a_39 f :=
  opposed_iff _ _
example : probes check_344b89e5164a_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第九条（节选）　申请设立国有林场时，应当附具可行性研究报告、规划设计文件和国有林地权属证明。
阶段义务
-/
def check_da28f18c756f_9 : Clause := .duty "申请设立国有林场时" "" "附具可行性研究报告、规划设计文件和国有林地权属证明"
theorem rule_da28f18c756f_9 (f : Key → Fact) :
    evaluate check_da28f18c756f_9 f = .opposed ↔ Opposed check_da28f18c756f_9 f :=
  opposed_iff _ _
example : probes check_da28f18c756f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第十条（节选）　国有林场被批准设立后，应当按规定办理林权证和国有资产登记手续。
阶段义务
-/
def check_da28f18c756f_10 : Clause := .duty "国有林场被批准设立后" "" "按规定办理林权证和国有资产登记手续"
theorem rule_da28f18c756f_10 (f : Key → Fact) :
    evaluate check_da28f18c756f_10 f = .opposed ↔ Opposed check_da28f18c756f_10 f :=
  opposed_iff _ _
example : probes check_da28f18c756f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第十四条（节选）　国有林场进行林木主伐、更新采伐、低产林分改造、抚育采伐和占用林地伐除林木时，必须严格执行国家森林采伐限额和造林育林、采伐更新技术规程及审批制度。
阶段义务
-/
def check_da28f18c756f_14 : Clause := .duty "国有林场进行林木主伐、更新采伐、低产林分改造、抚育采伐和占用林地伐除林木时" "" "严格执行国家森林采伐限额和造林育林、采伐更新技术规程及审批制度"
theorem rule_da28f18c756f_14 (f : Key → Fact) :
    evaluate check_da28f18c756f_14 f = .opposed ↔ Opposed check_da28f18c756f_14 f :=
  opposed_iff _ _
example : probes check_da28f18c756f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第三十四条（节选）　林业行政主管部门和其他有关机关实施罚款处罚时，必须使用省财政部门统一制发的罚没收据。
阶段义务
-/
def check_da28f18c756f_34 : Clause := .duty "林业行政主管部门和其他有关机关实施罚款处罚时" "" "使用省财政部门统一制发的罚没收据"
theorem rule_da28f18c756f_34 (f : Key → Fact) :
    evaluate check_da28f18c756f_34 f = .opposed ↔ Opposed check_da28f18c756f_34 f :=
  opposed_iff _ _
example : probes check_da28f18c756f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第十七条（节选）　土地整治项目可行性研究报告审核通过后，项目承担单位应当采取招标投标方式确定具备相应资质的设计单位编制项目设计与预算。
阶段义务
-/
def check_e93f5c3223c4_17 : Clause := .duty "土地整治项目可行性研究报告审核通过后" "项目承担单位" "采取招标投标方式确定具备相应资质的设计单位编制项目设计与预算"
theorem rule_e93f5c3223c4_17 (f : Key → Fact) :
    evaluate check_e93f5c3223c4_17 f = .opposed ↔ Opposed check_e93f5c3223c4_17 f :=
  opposed_iff _ _
example : probes check_e93f5c3223c4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第十一条（节选）　县级以上人民政府及其有关部门编制各类涉及土地利用的规划时，应当包含土壤污染防治的内容。
阶段义务
-/
def check_3bab600ae07f_11 : Clause := .duty "县级以上人民政府及其有关部门编制各类涉及土地利用的规划时" "" "包含土壤污染防治的内容"
theorem rule_3bab600ae07f_11 (f : Key → Fact) :
    evaluate check_3bab600ae07f_11 f = .opposed ↔ Opposed check_3bab600ae07f_11 f :=
  opposed_iff _ _
example : probes check_3bab600ae07f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第十八条（节选）　居民住宅区、学校、医院、疗养院、养老院和饮用水水源地等公共建设项目选址时，应当重点调查、分析项目所在地以及周边土壤对项目的环境影响。
阶段义务
-/
def check_3bab600ae07f_18 : Clause := .duty "居民住宅区、学校、医院、疗养院、养老院和饮用水水源地等公共建设项目选址时" "" "重点调查、分析项目所在地以及周边土壤对项目的环境影响"
theorem rule_3bab600ae07f_18 (f : Key → Fact) :
    evaluate check_3bab600ae07f_18 f = .opposed ↔ Opposed check_3bab600ae07f_18 f :=
  opposed_iff _ _
example : probes check_3bab600ae07f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第三十四条（节选）　土壤污染责任人、土地使用权人在实施风险管控、修复活动前，应当按照规定要求采取移除污染源、防止污染扩散、实施安全隔离等措施。
阶段义务
-/
def check_3bab600ae07f_34 : Clause := .duty "土壤污染责任人、土地使用权人在实施风险管控、修复活动前" "" "按照规定要求采取移除污染源、防止污染扩散、实施安全隔离等措施"
theorem rule_3bab600ae07f_34 (f : Key → Fact) :
    evaluate check_3bab600ae07f_34 f = .opposed ↔ Opposed check_3bab600ae07f_34 f :=
  opposed_iff _ _
example : probes check_3bab600ae07f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第四十四条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_0a3ad8d73c99_44 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_0a3ad8d73c99_44 (f : Key → Fact) :
    evaluate check_0a3ad8d73c99_44 f = .opposed ↔ Opposed check_0a3ad8d73c99_44 f :=
  opposed_iff _ _
example : probes check_0a3ad8d73c99_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第五十六条（节选）　设区的市的人民代表大会常务委员会编制地方立法规划和年度立法计划时，应当征求省人民代表大会常务委员会法制工作机构的意见。
阶段义务
-/
def check_0a3ad8d73c99_56 : Clause := .duty "设区的市的人民代表大会常务委员会编制地方立法规划和年度立法计划时" "" "征求省人民代表大会常务委员会法制工作机构的意见"
theorem rule_0a3ad8d73c99_56 (f : Key → Fact) :
    evaluate check_0a3ad8d73c99_56 f = .opposed ↔ Opposed check_0a3ad8d73c99_56 f :=
  opposed_iff _ _
example : probes check_0a3ad8d73c99_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第五十三条（节选）　建设工程竣工后，建设单位和个人应当向城市、县城乡规划主管部门申请竣工规划核实。
阶段义务
-/
def check_7633544400d9_53 : Clause := .duty "建设工程竣工后" "建设单位和个人" "向城市、县城乡规划主管部门申请竣工规划核实"
theorem rule_7633544400d9_53 (f : Key → Fact) :
    evaluate check_7633544400d9_53 f = .opposed ↔ Opposed check_7633544400d9_53 f :=
  opposed_iff _ _
example : probes check_7633544400d9_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第三十七条（节选）　有关机关在审批时，应当征求相关单位和市民的意见。
阶段义务
-/
def check_64e2ab4459f9_37 : Clause := .duty "有关机关在审批时" "" "征求相关单位和市民的意见"
theorem rule_64e2ab4459f9_37 (f : Key → Fact) :
    evaluate check_64e2ab4459f9_37 f = .opposed ↔ Opposed check_64e2ab4459f9_37 f :=
  opposed_iff _ _
example : probes check_64e2ab4459f9_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府住房城乡建设主管部门提出建设条件意见前，应当就房地产开发项目配套基础设施的建设标准等内容征求供水、供电、供气、供暖等专业经营单位的意见。
阶段义务
-/
def check_3bf4cc48da8f_12 : Clause := .duty "设区的市、县（市、区）人民政府住房城乡建设主管部门提出建设条件意见前" "" "就房地产开发项目配套基础设施的建设标准等内容征求供水、供电、供气、供暖等专业经营单位的意见"
theorem rule_3bf4cc48da8f_12 (f : Key → Fact) :
    evaluate check_3bf4cc48da8f_12 f = .opposed ↔ Opposed check_3bf4cc48da8f_12 f :=
  opposed_iff _ _
example : probes check_3bf4cc48da8f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第十八条（节选）　开发项目及其配套建设的供水、供电、供气、供暖等设施和公共服务设施竣工后，开发企业必须依法组织竣工验收。
阶段义务
-/
def check_3bf4cc48da8f_18 : Clause := .duty "开发项目及其配套建设的供水、供电、供气、供暖等设施和公共服务设施竣工后" "开发企业" "依法组织竣工验收"
theorem rule_3bf4cc48da8f_18 (f : Key → Fact) :
    evaluate check_3bf4cc48da8f_18 f = .opposed ↔ Opposed check_3bf4cc48da8f_18 f :=
  opposed_iff _ _
example : probes check_3bf4cc48da8f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第二十四条（节选）　开发企业销售商品房或者通过广告等方式推销商品房时，必须出示预售许可证、现售备案证或者标明预售许可证号、现售备案证号。
阶段义务
-/
def check_3bf4cc48da8f_24 : Clause := .duty "开发企业销售商品房或者通过广告等方式推销商品房时" "" "出示预售许可证、现售备案证或者标明预售许可证号、现售备案证号"
theorem rule_3bf4cc48da8f_24 (f : Key → Fact) :
    evaluate check_3bf4cc48da8f_24 f = .opposed ↔ Opposed check_3bf4cc48da8f_24 f :=
  opposed_iff _ _
example : probes check_3bf4cc48da8f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第九条（节选）　进行评估、修订、废止时，应当征求公众意见并将评估情况和修订后的标准及时向社会公布。
阶段义务
-/
def check_3a96df763123_9 : Clause := .duty "进行评估、修订、废止时" "" "征求公众意见并将评估情况和修订后的标准及时向社会公布"
theorem rule_3a96df763123_9 (f : Key → Fact) :
    evaluate check_3a96df763123_9 f = .opposed ↔ Opposed check_3a96df763123_9 f :=
  opposed_iff _ _
example : probes check_3a96df763123_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第三十七条（节选）　用人单位在录（聘）用女职工时，应当依法与其签订劳动（聘用）合同或者服务协议。
阶段义务
-/
def check_4a21d4f72ac0_37 : Clause := .duty "用人单位在录（聘）用女职工时" "" "依法与其签订劳动（聘用）合同或者服务协议"
theorem rule_4a21d4f72ac0_37 (f : Key → Fact) :
    evaluate check_4a21d4f72ac0_37 f = .opposed ↔ Opposed check_4a21d4f72ac0_37 f :=
  opposed_iff _ _
example : probes check_4a21d4f72ac0_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第二十四条（节选）　未经县级以上人民政府教育行政部门和机构编制主管部门批准，不得停办公办幼儿园。
批准或同意等前提
-/
def check_1aa457435d95_24 : Clause := .ban "未经县级以上人民政府教育行政部门和机构编制主管部门批准" "" "停办公办幼儿园"
theorem rule_1aa457435d95_24 (f : Key → Fact) :
    evaluate check_1aa457435d95_24 f = .opposed ↔ Opposed check_1aa457435d95_24 f :=
  opposed_iff _ _
example : probes check_1aa457435d95_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第四十七条（节选）　负有安全生产监督管理职责的部门接到报告后，应当及时予以处理。
阶段义务
-/
def check_f2944509df6c_47 : Clause := .duty "负有安全生产监督管理职责的部门接到报告后" "" "及时予以处理"
theorem rule_f2944509df6c_47 (f : Key → Fact) :
    evaluate check_f2944509df6c_47 f = .opposed ↔ Opposed check_f2944509df6c_47 f :=
  opposed_iff _ _
example : probes check_f2944509df6c_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第六十四条（节选）　生产安全事故发生后，生产经营单位应当立即启动应急救援预案。
阶段义务
-/
def check_f2944509df6c_64 : Clause := .duty "生产安全事故发生后" "生产经营单位" "立即启动应急救援预案"
theorem rule_f2944509df6c_64 (f : Key → Fact) :
    evaluate check_f2944509df6c_64 f = .opposed ↔ Opposed check_f2944509df6c_64 f :=
  opposed_iff _ _
example : probes check_f2944509df6c_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第六十五条（节选）　负有安全生产监督管理职责的部门接到生产安全事故报告后，应当立即按照国家和省有关规定上报事故情况。
阶段义务
-/
def check_f2944509df6c_65 : Clause := .duty "负有安全生产监督管理职责的部门接到生产安全事故报告后" "" "立即按照国家和省有关规定上报事故情况"
theorem rule_f2944509df6c_65 (f : Key → Fact) :
    evaluate check_f2944509df6c_65 f = .opposed ↔ Opposed check_f2944509df6c_65 f :=
  opposed_iff _ _
example : probes check_f2944509df6c_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第四十五条（节选）　涉及宗教团体、宗教院校、宗教活动场所土地使用权变更或者转移时，不动产登记机构应当事先征求本级宗教事务部门的意见。
阶段义务
-/
def check_7c497a7af6eb_45 : Clause := .duty "涉及宗教团体、宗教院校、宗教活动场所土地使用权变更或者转移时" "不动产登记机构" "事先征求本级宗教事务部门的意见"
theorem rule_7c497a7af6eb_45 (f : Key → Fact) :
    evaluate check_7c497a7af6eb_45 f = .opposed ↔ Opposed check_7c497a7af6eb_45 f :=
  opposed_iff _ _
example : probes check_7c497a7af6eb_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第四十二条（节选）　依照本办法实施罚款处罚时，必须使用省财政部门统一制发的罚款收据。
阶段义务
-/
def check_ff7f1656ee46_42 : Clause := .duty "依照本办法实施罚款处罚时" "" "使用省财政部门统一制发的罚款收据"
theorem rule_ff7f1656ee46_42 (f : Key → Fact) :
    evaluate check_ff7f1656ee46_42 f = .opposed ↔ Opposed check_ff7f1656ee46_42 f :=
  opposed_iff _ _
example : probes check_ff7f1656ee46_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第五十四条（节选）　少数民族代表执行代表职务时，有关部门应当在语言文字、生活习惯等方面给予必要的帮助和照顾。
阶段义务
-/
def check_23bea56af515_54 : Clause := .duty "少数民族代表执行代表职务时" "有关部门" "在语言文字、生活习惯等方面给予必要的帮助和照顾"
theorem rule_23bea56af515_54 (f : Key → Fact) :
    evaluate check_23bea56af515_54 f = .opposed ↔ Opposed check_23bea56af515_54 f :=
  opposed_iff _ _
example : probes check_23bea56af515_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第五十五条（节选）　身体残疾或者其他行动不便的代表执行代表职务时，有关部门应当根据需要给予必要的帮助和照顾。
阶段义务
-/
def check_23bea56af515_55 : Clause := .duty "身体残疾或者其他行动不便的代表执行代表职务时" "有关部门" "根据需要给予必要的帮助和照顾"
theorem rule_23bea56af515_55 (f : Key → Fact) :
    evaluate check_23bea56af515_55 f = .opposed ↔ Opposed check_23bea56af515_55 f :=
  opposed_iff _ _
example : probes check_23bea56af515_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第五条（节选）　商业、邮政、通信、文化、公路、铁路、航运、民航、旅游、银行、证券、保险、医疗等公共服务行业及其人员面向公众服务时，应当使用普通话和规范汉字。
阶段义务
-/
def check_2bb3173de388_5 : Clause := .duty "商业、邮政、通信、文化、公路、铁路、航运、民航、旅游、银行、证券、保险、医疗等公共服务行业及其人员面向公众服务时" "" "使用普通话和规范汉字"
theorem rule_2bb3173de388_5 (f : Key → Fact) :
    evaluate check_2bb3173de388_5 f = .opposed ↔ Opposed check_2bb3173de388_5 f :=
  opposed_iff _ _
example : probes check_2bb3173de388_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第三条（节选）　土地行政主管部门在履行监督检查职责时，公安、行政监察、审计、税务、银行等部门应当依法予以配合。
阶段义务
-/
def check_feb9c044a4c4_3 : Clause := .duty "土地行政主管部门在履行监督检查职责时" "公安、行政监察、审计、税务、银行等部门" "依法予以配合"
theorem rule_feb9c044a4c4_3 (f : Key → Fact) :
    evaluate check_feb9c044a4c4_3 f = .opposed ↔ Opposed check_feb9c044a4c4_3 f :=
  opposed_iff _ _
example : probes check_feb9c044a4c4_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第四十条（节选）　未经投标人同意，招标人不得将投标人的投标文件以及图纸、资料等提供给他人。
批准或同意等前提
-/
def check_6abcebca8cd5_40 : Clause := .ban "未经投标人同意" "招标人" "将投标人的投标文件以及图纸、资料等提供给他人"
theorem rule_6abcebca8cd5_40 (f : Key → Fact) :
    evaluate check_6abcebca8cd5_40 f = .opposed ↔ Opposed check_6abcebca8cd5_40 f :=
  opposed_iff _ _
example : probes check_6abcebca8cd5_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第二十二条（节选）　统计副主任职务票数时，应当将其获得的主任票数和副主任票数相加。
阶段义务
-/
def check_6b19ac689f38_22 : Clause := .duty "统计副主任职务票数时" "" "将其获得的主任票数和副主任票数相加"
theorem rule_6b19ac689f38_22 (f : Key → Fact) :
    evaluate check_6b19ac689f38_22 f = .opposed ↔ Opposed check_6b19ac689f38_22 f :=
  opposed_iff _ _
example : probes check_6b19ac689f38_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第九条（节选）　各级人民政府和有关部门在开展涉及残疾人权益工作的监督、检查、验收时，应当吸收残疾人组织参加。
阶段义务
-/
def check_e6aa27b1e2a6_9 : Clause := .duty "各级人民政府和有关部门在开展涉及残疾人权益工作的监督、检查、验收时" "" "吸收残疾人组织参加"
theorem rule_e6aa27b1e2a6_9 (f : Key → Fact) :
    evaluate check_e6aa27b1e2a6_9 f = .opposed ↔ Opposed check_e6aa27b1e2a6_9 f :=
  opposed_iff _ _
example : probes check_e6aa27b1e2a6_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第二十二条（节选）　矿山企业在矿山闭坑前，应当向管理矿山企业的主管部门提出闭坑报告。
阶段义务
-/
def check_79f283f17670_22 : Clause := .duty "矿山企业在矿山闭坑前" "" "向管理矿山企业的主管部门提出闭坑报告"
theorem rule_79f283f17670_22 (f : Key → Fact) :
    evaluate check_79f283f17670_22 f = .opposed ↔ Opposed check_79f283f17670_22 f :=
  opposed_iff _ _
example : probes check_79f283f17670_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第二十九条（节选）　在道路、停车场和道路配套设施的规划、设计过程中，规划部门应当征求公安机关交通管理部门的意见。
阶段义务
-/
def check_f8d99323e4e3_29 : Clause := .duty "在道路、停车场和道路配套设施的规划、设计过程中" "规划部门" "征求公安机关交通管理部门的意见"
theorem rule_f8d99323e4e3_29 (f : Key → Fact) :
    evaluate check_f8d99323e4e3_29 f = .opposed ↔ Opposed check_f8d99323e4e3_29 f :=
  opposed_iff _ _
example : probes check_f8d99323e4e3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第六十条（节选）　清障单位接到通知后，应当及时到达现场清障。
阶段义务
-/
def check_f8d99323e4e3_60 : Clause := .duty "清障单位接到通知后" "" "及时到达现场清障"
theorem rule_f8d99323e4e3_60 (f : Key → Fact) :
    evaluate check_f8d99323e4e3_60 f = .opposed ↔ Opposed check_f8d99323e4e3_60 f :=
  opposed_iff _ _
example : probes check_f8d99323e4e3_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第八条（节选）　审计机关接到举报后，应当依法及时处理。
阶段义务
-/
def check_a35c85e95ada_8 : Clause := .duty "审计机关接到举报后" "" "依法及时处理"
theorem rule_a35c85e95ada_8 (f : Key → Fact) :
    evaluate check_a35c85e95ada_8 f = .opposed ↔ Opposed check_a35c85e95ada_8 f :=
  opposed_iff _ _
example : probes check_a35c85e95ada_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第二十九条（节选）　审计机关依法检查被审计单位相关信息系统时，被审计单位应当提供便利条件和技术支持以及其他必要的协助。
阶段义务
-/
def check_a35c85e95ada_29 : Clause := .duty "审计机关依法检查被审计单位相关信息系统时" "被审计单位" "提供便利条件和技术支持以及其他必要的协助"
theorem rule_a35c85e95ada_29 (f : Key → Fact) :
    evaluate check_a35c85e95ada_29 f = .opposed ↔ Opposed check_a35c85e95ada_29 f :=
  opposed_iff _ _
example : probes check_a35c85e95ada_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第三十九条（节选）　医疗卫生机构和优生优育指导机构在开展婚前保健、孕产期保健、未成年人保健、预防接种等服务时，应当对有关成年人、未成年人的父母或者其他监护人开展科学养育知识和婴幼儿早期发展的宣传和指导。
阶段义务
-/
def check_472da91e071c_39 : Clause := .duty "医疗卫生机构和优生优育指导机构在开展婚前保健、孕产期保健、未成年人保健、预防接种等服务时" "" "对有关成年人、未成年人的父母或者其他监护人开展科学养育知识和婴幼儿早期发展的宣传和指导"
theorem rule_472da91e071c_39 (f : Key → Fact) :
    evaluate check_472da91e071c_39 f = .opposed ↔ Opposed check_472da91e071c_39 f :=
  opposed_iff _ _
example : probes check_472da91e071c_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第四十一条（节选）　县级以上人民政府人力资源社会保障部门进行劳动保障年检、办理新增参保人员手续、核发失业保险金时，应当查验就业、失业登记证情况。
阶段义务
-/
def check_b44000a27e24_41 : Clause := .duty "县级以上人民政府人力资源社会保障部门进行劳动保障年检、办理新增参保人员手续、核发失业保险金时" "" "查验就业、失业登记证情况"
theorem rule_b44000a27e24_41 (f : Key → Fact) :
    evaluate check_b44000a27e24_41 f = .opposed ↔ Opposed check_b44000a27e24_41 f :=
  opposed_iff _ _
example : probes check_b44000a27e24_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第四十条（节选）　建设工程勘察、设计文件审查合格后，任何单位和个人不得擅自修改。
阶段禁止
-/
def check_a1f0a083c243_40 : Clause := .ban "建设工程勘察、设计文件审查合格后" "任何单位和个人" "擅自修改"
theorem rule_a1f0a083c243_40 (f : Key → Fact) :
    evaluate check_a1f0a083c243_40 f = .opposed ↔ Opposed check_a1f0a083c243_40 f :=
  opposed_iff _ _
example : probes check_a1f0a083c243_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第十七条（节选）　自然资源主管部门核发建设项目选址意见书和规划许可证时，应当审查建设工程是否符合抗震防灾规划中的强制性要求。
阶段义务
-/
def check_6d8e39b17234_17 : Clause := .duty "自然资源主管部门核发建设项目选址意见书和规划许可证时" "" "审查建设工程是否符合抗震防灾规划中的强制性要求"
theorem rule_6d8e39b17234_17 (f : Key → Fact) :
    evaluate check_6d8e39b17234_17 f = .opposed ↔ Opposed check_6d8e39b17234_17 f :=
  opposed_iff _ _
example : probes check_6d8e39b17234_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第二十五条（节选）　超限高层建筑工程初步设计文件编制完成后，建设单位应当向省人民政府住房城乡建设主管部门申请抗震设防专项审查。
阶段义务
-/
def check_6d8e39b17234_25 : Clause := .duty "超限高层建筑工程初步设计文件编制完成后" "建设单位" "向省人民政府住房城乡建设主管部门申请抗震设防专项审查"
theorem rule_6d8e39b17234_25 (f : Key → Fact) :
    evaluate check_6d8e39b17234_25 f = .opposed ↔ Opposed check_6d8e39b17234_25 f :=
  opposed_iff _ _
example : probes check_6d8e39b17234_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第三十六条（节选）　捐赠人与慈善组织约定捐赠财产的用途和受益人时，不得指定捐赠人的利害关系人作为受益人。
阶段禁止
-/
def check_5f75e283cdf8_36 : Clause := .ban "捐赠人与慈善组织约定捐赠财产的用途和受益人时" "" "指定捐赠人的利害关系人作为受益人"
theorem rule_5f75e283cdf8_36 (f : Key → Fact) :
    evaluate check_5f75e283cdf8_36 f = .opposed ↔ Opposed check_5f75e283cdf8_36 f :=
  opposed_iff _ _
example : probes check_5f75e283cdf8_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第六十五条（节选）　县级以上人民政府民政部门和其他有关部门在接到投诉、举报或者新闻媒体提供的线索后，应当及时核实有关情况并依法处理。
阶段义务
-/
def check_5f75e283cdf8_65 : Clause := .duty "县级以上人民政府民政部门和其他有关部门在接到投诉、举报或者新闻媒体提供的线索后" "" "及时核实有关情况并依法处理"
theorem rule_5f75e283cdf8_65 (f : Key → Fact) :
    evaluate check_5f75e283cdf8_65 f = .opposed ↔ Opposed check_5f75e283cdf8_65 f :=
  opposed_iff _ _
example : probes check_5f75e283cdf8_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第十一条（节选）　督学进行教育督导时，应当出示督学证书。
阶段义务
-/
def check_f565d27448f3_11 : Clause := .duty "督学进行教育督导时" "" "出示督学证书"
theorem rule_f565d27448f3_11 (f : Key → Fact) :
    evaluate check_f565d27448f3_11 f = .opposed ↔ Opposed check_f565d27448f3_11 f :=
  opposed_iff _ _
example : probes check_f565d27448f3_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第十二条（节选）　有关部门在编制和调整与旅游业发展相关规划时，应当征求同级旅游主管部门的意见。
阶段义务
-/
def check_09bd5585ebde_12 : Clause := .duty "有关部门在编制和调整与旅游业发展相关规划时" "" "征求同级旅游主管部门的意见"
theorem rule_09bd5585ebde_12 (f : Key → Fact) :
    evaluate check_09bd5585ebde_12 f = .opposed ↔ Opposed check_09bd5585ebde_12 f :=
  opposed_iff _ _
example : probes check_09bd5585ebde_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第十三条（节选）　有关部门在审批或者核准旅游资源开发项目时，应当征求同级旅游主管部门的意见。
阶段义务
-/
def check_09bd5585ebde_13 : Clause := .duty "有关部门在审批或者核准旅游资源开发项目时" "" "征求同级旅游主管部门的意见"
theorem rule_09bd5585ebde_13 (f : Key → Fact) :
    evaluate check_09bd5585ebde_13 f = .opposed ↔ Opposed check_09bd5585ebde_13 f :=
  opposed_iff _ _
example : probes check_09bd5585ebde_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第十五条（节选）　未经批准，不得转让、出租、出借无线电频率。
批准或同意等前提
-/
def check_64bbfdf49564_15 : Clause := .ban "未经批准" "" "转让、出租、出借无线电频率"
theorem rule_64bbfdf49564_15 (f : Key → Fact) :
    evaluate check_64bbfdf49564_15 f = .opposed ↔ Opposed check_64bbfdf49564_15 f :=
  opposed_iff _ _
example : probes check_64bbfdf49564_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第二十条（节选）　紧急情况解除后，应当及时关闭无线电台（站）。
阶段义务
-/
def check_64bbfdf49564_20 : Clause := .duty "紧急情况解除后" "" "及时关闭无线电台（站）"
theorem rule_64bbfdf49564_20 (f : Key → Fact) :
    evaluate check_64bbfdf49564_20 f = .opposed ↔ Opposed check_64bbfdf49564_20 f :=
  opposed_iff _ _
example : probes check_64bbfdf49564_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第二十五条（节选）　生态环境主管部门进行监督抽测时，任何单位和个人不得拒绝、阻挠。
阶段禁止
-/
def check_8020718a9deb_25 : Clause := .ban "生态环境主管部门进行监督抽测时" "任何单位和个人" "拒绝、阻挠"
theorem rule_8020718a9deb_25 (f : Key → Fact) :
    evaluate check_8020718a9deb_25 f = .opposed ↔ Opposed check_8020718a9deb_25 f :=
  opposed_iff _ _
example : probes check_8020718a9deb_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第十二条（节选）　标准化行政主管部门接到地方标准立项建议后，应当按照职责分工移交有关部门办理。
阶段义务
-/
def check_9a2c971c9263_12 : Clause := .duty "标准化行政主管部门接到地方标准立项建议后" "" "按照职责分工移交有关部门办理"
theorem rule_9a2c971c9263_12 (f : Key → Fact) :
    evaluate check_9a2c971c9263_12 f = .opposed ↔ Opposed check_9a2c971c9263_12 f :=
  opposed_iff _ _
example : probes check_9a2c971c9263_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第十六条（节选）　科学技术研究成果的鉴定或者推广、产品试制、设备开箱、基本建设工程和其他技术项目进行鉴定或者验收时，应当由本单位档案工作人员参加。
阶段义务
-/
def check_053f8eff7652_16 : Clause := .duty "科学技术研究成果的鉴定或者推广、产品试制、设备开箱、基本建设工程和其他技术项目进行鉴定或者验收时" "" "由本单位档案工作人员参加"
theorem rule_053f8eff7652_16 (f : Key → Fact) :
    evaluate check_053f8eff7652_16 f = .opposed ↔ Opposed check_053f8eff7652_16 f :=
  opposed_iff _ _
example : probes check_053f8eff7652_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第三十条（节选）　利用档案时，任何单位和个人不得涂改、毁损、丢弃档案。
阶段禁止
-/
def check_053f8eff7652_30 : Clause := .ban "利用档案时" "任何单位和个人" "涂改、毁损、丢弃档案"
theorem rule_053f8eff7652_30 (f : Key → Fact) :
    evaluate check_053f8eff7652_30 f = .opposed ↔ Opposed check_053f8eff7652_30 f :=
  opposed_iff _ _
example : probes check_053f8eff7652_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第三十条（节选）　民族乡所在地的县（市、区）人民政府在安排专项资金、编制财政预算时，应当对民族乡的发展优先给予支持。
阶段义务
-/
def check_a9a5c0a9a0a5_30 : Clause := .duty "民族乡所在地的县（市、区）人民政府在安排专项资金、编制财政预算时" "" "对民族乡的发展优先给予支持"
theorem rule_a9a5c0a9a0a5_30 (f : Key → Fact) :
    evaluate check_a9a5c0a9a0a5_30 f = .opposed ↔ Opposed check_a9a5c0a9a0a5_30 f :=
  opposed_iff _ _
example : probes check_a9a5c0a9a0a5_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第二十九条（节选）　在实施旧城区改造、住宅小区综合整治时，应当按照既有建筑节能改造计划同步进行建筑节能改造。
阶段义务
-/
def check_0962f592862f_29 : Clause := .duty "在实施旧城区改造、住宅小区综合整治时" "" "按照既有建筑节能改造计划同步进行建筑节能改造"
theorem rule_0962f592862f_29 (f : Key → Fact) :
    evaluate check_0962f592862f_29 f = .opposed ↔ Opposed check_0962f592862f_29 f :=
  opposed_iff _ _
example : probes check_0962f592862f_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第四十九条（节选）　住房城乡建设主管部门和有关部门接到举报后，应当依法查处。
阶段义务
-/
def check_0962f592862f_49 : Clause := .duty "住房城乡建设主管部门和有关部门接到举报后" "" "依法查处"
theorem rule_0962f592862f_49 (f : Key → Fact) :
    evaluate check_0962f592862f_49 f = .opposed ↔ Opposed check_0962f592862f_49 f :=
  opposed_iff _ _
example : probes check_0962f592862f_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第十二条（节选）　城乡规划部门对气象探测环境保护范围内的建设项目实施规划许可时，应当书面征求同级气象主管机构的意见。
阶段义务
-/
def check_ccd185ade6df_12 : Clause := .duty "城乡规划部门对气象探测环境保护范围内的建设项目实施规划许可时" "" "书面征求同级气象主管机构的意见"
theorem rule_ccd185ade6df_12 (f : Key → Fact) :
    evaluate check_ccd185ade6df_12 f = .opposed ↔ Opposed check_ccd185ade6df_12 f :=
  opposed_iff _ _
example : probes check_ccd185ade6df_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第五十条（节选）　水政监督检查人员依法履行监督检查职责时，应当出示执法证件。
阶段义务
-/
def check_30cb59a90895_50 : Clause := .duty "水政监督检查人员依法履行监督检查职责时" "" "出示执法证件"
theorem rule_30cb59a90895_50 (f : Key → Fact) :
    evaluate check_30cb59a90895_50 f = .opposed ↔ Opposed check_30cb59a90895_50 f :=
  opposed_iff _ _
example : probes check_30cb59a90895_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第四十四条（节选）　城镇排水主管部门或者生态环境主管部门接到报告后，应当及时核查处理。
阶段义务
-/
def check_8979e7549857_44 : Clause := .duty "城镇排水主管部门或者生态环境主管部门接到报告后" "" "及时核查处理"
theorem rule_8979e7549857_44 (f : Key → Fact) :
    evaluate check_8979e7549857_44 f = .opposed ↔ Opposed check_8979e7549857_44 f :=
  opposed_iff _ _
example : probes check_8979e7549857_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第八条（节选）　县级以上人民政府在编制国土空间规划时，应当对航道规划建设用地、用海予以优先保障。
阶段义务
-/
def check_be691cf34257_8 : Clause := .duty "县级以上人民政府在编制国土空间规划时" "" "对航道规划建设用地、用海予以优先保障"
theorem rule_be691cf34257_8 (f : Key → Fact) :
    evaluate check_be691cf34257_8 f = .opposed ↔ Opposed check_be691cf34257_8 f :=
  opposed_iff _ _
example : probes check_be691cf34257_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第二十条（节选）　港口危险货物作业建设项目安全设施投入使用前，应当依法进行验收。
阶段义务
-/
def check_be691cf34257_20 : Clause := .duty "港口危险货物作业建设项目安全设施投入使用前" "" "依法进行验收"
theorem rule_be691cf34257_20 (f : Key → Fact) :
    evaluate check_be691cf34257_20 f = .opposed ↔ Opposed check_be691cf34257_20 f :=
  opposed_iff _ _
example : probes check_be691cf34257_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第二十六条（节选）　交通运输主管部门作出处理决定前，应当听取当事人的陈述和申辩。
阶段义务
-/
def check_766ff4c17d8e_26 : Clause := .duty "交通运输主管部门作出处理决定前" "" "听取当事人的陈述和申辩"
theorem rule_766ff4c17d8e_26 (f : Key → Fact) :
    evaluate check_766ff4c17d8e_26 f = .opposed ↔ Opposed check_766ff4c17d8e_26 f :=
  opposed_iff _ _
example : probes check_766ff4c17d8e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第十八条（节选）　法律援助机构受理法律援助案件后，应当及时指派法律服务机构。
阶段义务
-/
def check_5df19917c446_18 : Clause := .duty "法律援助机构受理法律援助案件后" "" "及时指派法律服务机构"
theorem rule_5df19917c446_18 (f : Key → Fact) :
    evaluate check_5df19917c446_18 f = .opposed ↔ Opposed check_5df19917c446_18 f :=
  opposed_iff _ _
example : probes check_5df19917c446_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第二十二条（节选）　法律援助机构收到结案材料后，应当向接受指派或者接受安排的办案人员支付办案补贴。
阶段义务
-/
def check_5df19917c446_22 : Clause := .duty "法律援助机构收到结案材料后" "" "向接受指派或者接受安排的办案人员支付办案补贴"
theorem rule_5df19917c446_22 (f : Key → Fact) :
    evaluate check_5df19917c446_22 f = .opposed ↔ Opposed check_5df19917c446_22 f :=
  opposed_iff _ _
example : probes check_5df19917c446_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第二十一条（节选）　测绘人员从事测绘地理信息活动时，应当持有国家统一规定的测绘作业证件。
阶段义务
-/
def check_c01ec17fe3ce_21 : Clause := .duty "测绘人员从事测绘地理信息活动时" "" "持有国家统一规定的测绘作业证件"
theorem rule_c01ec17fe3ce_21 (f : Key → Fact) :
    evaluate check_c01ec17fe3ce_21 f = .opposed ↔ Opposed check_c01ec17fe3ce_21 f :=
  opposed_iff _ _
example : probes check_c01ec17fe3ce_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第二十条（节选）　任何单位和个人发现或者获悉船舶、设施、民用航空器及人员在海上遇险时，应当立即向海上搜救中心报告。
阶段义务
-/
def check_b778c354ebb3_20 : Clause := .duty "任何单位和个人发现或者获悉船舶、设施、民用航空器及人员在海上遇险时" "" "立即向海上搜救中心报告"
theorem rule_b778c354ebb3_20 (f : Key → Fact) :
    evaluate check_b778c354ebb3_20 f = .opposed ↔ Opposed check_b778c354ebb3_20 f :=
  opposed_iff _ _
example : probes check_b778c354ebb3_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第二十七条（节选）　船舶、设施、民用航空器以及人员在海上获悉遇险求救信息时，应当及时与求救者联系并转发遇险求救信息。
阶段义务
-/
def check_b778c354ebb3_27 : Clause := .duty "船舶、设施、民用航空器以及人员在海上获悉遇险求救信息时" "" "及时与求救者联系并转发遇险求救信息"
theorem rule_b778c354ebb3_27 (f : Key → Fact) :
    evaluate check_b778c354ebb3_27 f = .opposed ↔ Opposed check_b778c354ebb3_27 f :=
  opposed_iff _ _
example : probes check_b778c354ebb3_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第三十五条（节选）　未经海上搜救中心同意，参加搜寻救助的船舶、设施、民用航空器以及单位和个人不得擅自退出海上搜寻救助行动。
批准或同意等前提
-/
def check_b778c354ebb3_35 : Clause := .ban "未经海上搜救中心同意" "参加搜寻救助的船舶、设施、民用航空器以及单位和个人" "擅自退出海上搜寻救助行动"
theorem rule_b778c354ebb3_35 (f : Key → Fact) :
    evaluate check_b778c354ebb3_35 f = .opposed ↔ Opposed check_b778c354ebb3_35 f :=
  opposed_iff _ _
example : probes check_b778c354ebb3_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第十四条（节选）　当气象、海洋主管部门、单位发布的海上风浪预报等级超过装备设计载荷时，所有人员应当撤离。
阶段义务
-/
def check_76ff1c197754_14 : Clause := .duty "当气象、海洋主管部门、单位发布的海上风浪预报等级超过装备设计载荷时" "所有人员" "撤离"
theorem rule_76ff1c197754_14 (f : Key → Fact) :
    evaluate check_76ff1c197754_14 f = .opposed ↔ Opposed check_76ff1c197754_14 f :=
  opposed_iff _ _
example : probes check_76ff1c197754_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第九条（节选）　爱国卫生监督员实施监督时，应当佩带标志、出示证件。
阶段义务
-/
def check_ed99be269c28_9 : Clause := .duty "爱国卫生监督员实施监督时" "" "佩带标志、出示证件"
theorem rule_ed99be269c28_9 (f : Key → Fact) :
    evaluate check_ed99be269c28_9 f = .opposed ↔ Opposed check_ed99be269c28_9 f :=
  opposed_iff _ _
example : probes check_ed99be269c28_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第十九条（节选）　未经批准，不得生产、销售。
批准或同意等前提
-/
def check_ed99be269c28_19 : Clause := .ban "未经批准" "" "生产、销售"
theorem rule_ed99be269c28_19 (f : Key → Fact) :
    evaluate check_ed99be269c28_19 f = .opposed ↔ Opposed check_ed99be269c28_19 f :=
  opposed_iff _ _
example : probes check_ed99be269c28_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第三十条（节选）　行政执法机关实施罚款处罚时，应当使用省财政部门统一印制的罚款收据。
阶段义务
-/
def check_ed99be269c28_30 : Clause := .duty "行政执法机关实施罚款处罚时" "" "使用省财政部门统一印制的罚款收据"
theorem rule_ed99be269c28_30 (f : Key → Fact) :
    evaluate check_ed99be269c28_30 f = .opposed ↔ Opposed check_ed99be269c28_30 f :=
  opposed_iff _ _
example : probes check_ed99be269c28_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第十五条（节选）　物业服务人承接物业时，应当对物业共用部位、共用设施设备进行查验。
阶段义务
-/
def check_4a45af942e52_15 : Clause := .duty "物业服务人承接物业时" "" "对物业共用部位、共用设施设备进行查验"
theorem rule_4a45af942e52_15 (f : Key → Fact) :
    evaluate check_4a45af942e52_15 f = .opposed ↔ Opposed check_4a45af942e52_15 f :=
  opposed_iff _ _
example : probes check_4a45af942e52_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第十八条（节选）　建设单位交付住宅物业时，应当向业主提供住宅质量保证书、住宅使用说明书等资料。
阶段义务
-/
def check_4a45af942e52_18 : Clause := .duty "建设单位交付住宅物业时" "" "向业主提供住宅质量保证书、住宅使用说明书等资料"
theorem rule_4a45af942e52_18 (f : Key → Fact) :
    evaluate check_4a45af942e52_18 f = .opposed ↔ Opposed check_4a45af942e52_18 f :=
  opposed_iff _ _
example : probes check_4a45af942e52_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第四十一条（节选）　业主或者物业使用人在住宅装饰装修工程开工前，应当告知相邻业主。
阶段义务
-/
def check_4a45af942e52_41 : Clause := .duty "业主或者物业使用人在住宅装饰装修工程开工前" "" "告知相邻业主"
theorem rule_4a45af942e52_41 (f : Key → Fact) :
    evaluate check_4a45af942e52_41 f = .opposed ↔ Opposed check_4a45af942e52_41 f :=
  opposed_iff _ _
example : probes check_4a45af942e52_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第六十三条（节选）　物业产权转移时，业主应当结清物业服务费。
阶段义务
-/
def check_4a45af942e52_63 : Clause := .duty "物业产权转移时" "业主" "结清物业服务费"
theorem rule_4a45af942e52_63 (f : Key → Fact) :
    evaluate check_4a45af942e52_63 f = .opposed ↔ Opposed check_4a45af942e52_63 f :=
  opposed_iff _ _
example : probes check_4a45af942e52_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第七十条（节选）　专业经营单位对相关管线和设施设备进行维修、养护、更新时，业主应当予以配合。
阶段义务
-/
def check_4a45af942e52_70 : Clause := .duty "专业经营单位对相关管线和设施设备进行维修、养护、更新时" "业主" "予以配合"
theorem rule_4a45af942e52_70 (f : Key → Fact) :
    evaluate check_4a45af942e52_70 f = .opposed ↔ Opposed check_4a45af942e52_70 f :=
  opposed_iff _ _
example : probes check_4a45af942e52_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第二十四条（节选）　新建、改建、扩建架空电力线路穿越林区需要砍伐出通道时，电力设施建设单位应当按照国家有关规定办理采伐手续。
阶段义务
-/
def check_eb386d22c9e8_24 : Clause := .duty "新建、改建、扩建架空电力线路穿越林区需要砍伐出通道时" "电力设施建设单位" "按照国家有关规定办理采伐手续"
theorem rule_eb386d22c9e8_24 (f : Key → Fact) :
    evaluate check_eb386d22c9e8_24 f = .opposed ↔ Opposed check_eb386d22c9e8_24 f :=
  opposed_iff _ _
example : probes check_eb386d22c9e8_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第四十条（节选）　用户支付所欠电费以及违约金后，供电企业应当在二十四小时内恢复供电。
阶段义务
-/
def check_eb386d22c9e8_40 : Clause := .duty "用户支付所欠电费以及违约金后" "供电企业" "在二十四小时内恢复供电"
theorem rule_eb386d22c9e8_40 (f : Key → Fact) :
    evaluate check_eb386d22c9e8_40 f = .opposed ↔ Opposed check_eb386d22c9e8_40 f :=
  opposed_iff _ _
example : probes check_eb386d22c9e8_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第十条（节选）　省财政部门在省级预算编制过程中，应当及时向省人大财经委员会通报有关情况。
阶段义务
-/
def check_effea198ecce_10 : Clause := .duty "省财政部门在省级预算编制过程中" "" "及时向省人大财经委员会通报有关情况"
theorem rule_effea198ecce_10 (f : Key → Fact) :
    evaluate check_effea198ecce_10 f = .opposed ↔ Opposed check_effea198ecce_10 f :=
  opposed_iff _ _
example : probes check_effea198ecce_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第二十四条（节选）　省人大常委会或者省人大财经委员会对预算执行情况进行视察、执法检查、专题调查时，省政府及有关预算部门、单位应当如实反映情况和提供必要的材料。
阶段义务
-/
def check_effea198ecce_24 : Clause := .duty "省人大常委会或者省人大财经委员会对预算执行情况进行视察、执法检查、专题调查时" "省政府及有关预算部门、单位" "如实反映情况和提供必要的材料"
theorem rule_effea198ecce_24 (f : Key → Fact) :
    evaluate check_effea198ecce_24 f = .opposed ↔ Opposed check_effea198ecce_24 f :=
  opposed_iff _ _
example : probes check_effea198ecce_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第三十二条（节选）　省人大常委会审查和批准省级决算之前，应当先听取和审议省政府关于省级预算执行和其他财政收支的审计工作报告。
阶段义务
-/
def check_effea198ecce_32 : Clause := .duty "省人大常委会审查和批准省级决算之前" "" "先听取和审议省政府关于省级预算执行和其他财政收支的审计工作报告"
theorem rule_effea198ecce_32 (f : Key → Fact) :
    evaluate check_effea198ecce_32 f = .opposed ↔ Opposed check_effea198ecce_32 f :=
  opposed_iff _ _
example : probes check_effea198ecce_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第三十五条（节选）　省政府在向省人大常委会报告财政决算时，应当包括省级预算外资金决算以及使用管理情况。
阶段义务
-/
def check_effea198ecce_35 : Clause := .duty "省政府在向省人大常委会报告财政决算时" "" "包括省级预算外资金决算以及使用管理情况"
theorem rule_effea198ecce_35 (f : Key → Fact) :
    evaluate check_effea198ecce_35 f = .opposed ↔ Opposed check_effea198ecce_35 f :=
  opposed_iff _ _
example : probes check_effea198ecce_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第二十一条（节选）　未经信用主体书面授权，任何单位和个人不得查询其非公开的市场信用信息。
批准或同意等前提
-/
def check_f9a29fdd18d4_21 : Clause := .ban "未经信用主体书面授权" "任何单位和个人" "查询其非公开的市场信用信息"
theorem rule_f9a29fdd18d4_21 (f : Key → Fact) :
    evaluate check_f9a29fdd18d4_21 f = .opposed ↔ Opposed check_f9a29fdd18d4_21 f :=
  opposed_iff _ _
example : probes check_f9a29fdd18d4_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第三十九条（节选）　有关部门、单位组织社会科学专业技术职务资格评审时，应当将社会科学普及作品作为综合评价的重要内容。
阶段义务
-/
def check_43925676c8d7_39 : Clause := .duty "有关部门、单位组织社会科学专业技术职务资格评审时" "" "将社会科学普及作品作为综合评价的重要内容"
theorem rule_43925676c8d7_39 (f : Key → Fact) :
    evaluate check_43925676c8d7_39 f = .opposed ↔ Opposed check_43925676c8d7_39 f :=
  opposed_iff _ _
example : probes check_43925676c8d7_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第六条（节选）　未经批准，任何单位和个人不得开展胎儿性别鉴定和终止妊娠手术。
批准或同意等前提
-/
def check_5dbd15b1fc65_6 : Clause := .ban "未经批准" "任何单位和个人" "开展胎儿性别鉴定和终止妊娠手术"
theorem rule_5dbd15b1fc65_6 (f : Key → Fact) :
    evaluate check_5dbd15b1fc65_6 f = .opposed ↔ Opposed check_5dbd15b1fc65_6 f :=
  opposed_iff _ _
example : probes check_5dbd15b1fc65_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第十一条（节选）　医疗保健机构、计划生育技术服务机构在为妊娠十四周以上的妇女施行终止妊娠手术前，应当查验、登记相关证明。
阶段义务
-/
def check_5dbd15b1fc65_11 : Clause := .duty "医疗保健机构、计划生育技术服务机构在为妊娠十四周以上的妇女施行终止妊娠手术前" "" "查验、登记相关证明"
theorem rule_5dbd15b1fc65_11 (f : Key → Fact) :
    evaluate check_5dbd15b1fc65_11 f = .opposed ↔ Opposed check_5dbd15b1fc65_11 f :=
  opposed_iff _ _
example : probes check_5dbd15b1fc65_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第九条（节选）　县级以上人民政府财政部门在编制收入预算草案时，应当征求税务机关等预算收入征收部门和单位的意见。
阶段义务
-/
def check_9dc624140249_9 : Clause := .duty "县级以上人民政府财政部门在编制收入预算草案时" "" "征求税务机关等预算收入征收部门和单位的意见"
theorem rule_9dc624140249_9 (f : Key → Fact) :
    evaluate check_9dc624140249_9 f = .opposed ↔ Opposed check_9dc624140249_9 f :=
  opposed_iff _ _
example : probes check_9dc624140249_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第十四条（节选）　税务机关依法履行职责时，有关部门和单位应当予以支持、协助。
阶段义务
-/
def check_9dc624140249_14 : Clause := .duty "税务机关依法履行职责时" "有关部门和单位" "予以支持、协助"
theorem rule_9dc624140249_14 (f : Key → Fact) :
    evaluate check_9dc624140249_14 f = .opposed ↔ Opposed check_9dc624140249_14 f :=
  opposed_iff _ _
example : probes check_9dc624140249_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第二十一条（节选）　税务机关依法查询纳税人的金融账户信息时，商业银行和其他金融机构应当予以协助。
阶段义务
-/
def check_9dc624140249_21 : Clause := .duty "税务机关依法查询纳税人的金融账户信息时" "商业银行和其他金融机构" "予以协助"
theorem rule_9dc624140249_21 (f : Key → Fact) :
    evaluate check_9dc624140249_21 f = .opposed ↔ Opposed check_9dc624140249_21 f :=
  opposed_iff _ _
example : probes check_9dc624140249_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第二十四条（节选）　人民法院依法拍卖、变卖被执行人财产时，应当协助税务机关依法征收该财产在本次交易过程中产生的应纳税款。
阶段义务
-/
def check_9dc624140249_24 : Clause := .duty "人民法院依法拍卖、变卖被执行人财产时" "" "协助税务机关依法征收该财产在本次交易过程中产生的应纳税款"
theorem rule_9dc624140249_24 (f : Key → Fact) :
    evaluate check_9dc624140249_24 f = .opposed ↔ Opposed check_9dc624140249_24 f :=
  opposed_iff _ _
example : probes check_9dc624140249_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第四条（节选）　突发事件发生后，应当按照规定及时向上一级应急指挥机构报告。
阶段义务
-/
def check_b3e14f148fa0_4 : Clause := .duty "突发事件发生后" "" "按照规定及时向上一级应急指挥机构报告"
theorem rule_b3e14f148fa0_4 (f : Key → Fact) :
    evaluate check_b3e14f148fa0_4 f = .opposed ↔ Opposed check_b3e14f148fa0_4 f :=
  opposed_iff _ _
example : probes check_b3e14f148fa0_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第二十五条（节选）　精神障碍患者的监护人、近亲属或者公安机关发现擅自离院的患者后，应当帮助患者返回精神卫生医疗机构。
阶段义务
-/
def check_2ea357cf28ea_25 : Clause := .duty "精神障碍患者的监护人、近亲属或者公安机关发现擅自离院的患者后" "" "帮助患者返回精神卫生医疗机构"
theorem rule_2ea357cf28ea_25 (f : Key → Fact) :
    evaluate check_2ea357cf28ea_25 f = .opposed ↔ Opposed check_2ea357cf28ea_25 f :=
  opposed_iff _ _
example : probes check_2ea357cf28ea_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第二十四条（节选）　未经授权，红十字会基层组织不得以红十字会名义开展募捐或者接受捐赠。
批准或同意等前提
-/
def check_4a2b9f1a077d_24 : Clause := .ban "未经授权" "红十字会基层组织" "以红十字会名义开展募捐或者接受捐赠"
theorem rule_4a2b9f1a077d_24 (f : Key → Fact) :
    evaluate check_4a2b9f1a077d_24 f = .opposed ↔ Opposed check_4a2b9f1a077d_24 f :=
  opposed_iff _ _
example : probes check_4a2b9f1a077d_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第二十一条（节选）　劳动者调离有害作业岗位时，用人单位应当对其组织离岗职业性健康检查。
阶段义务
-/
def check_35c975c35eb8_21 : Clause := .duty "劳动者调离有害作业岗位时" "用人单位" "对其组织离岗职业性健康检查"
theorem rule_35c975c35eb8_21 (f : Key → Fact) :
    evaluate check_35c975c35eb8_21 f = .opposed ↔ Opposed check_35c975c35eb8_21 f :=
  opposed_iff _ _
example : probes check_35c975c35eb8_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第二十七条（节选）　在核定年基本水费和计量水价时，应当按规定履行成本监审、征求意见、集体决策等定价程序。
阶段义务
-/
def check_9575b7730ced_27 : Clause := .duty "在核定年基本水费和计量水价时" "" "按规定履行成本监审、征求意见、集体决策等定价程序"
theorem rule_9575b7730ced_27 (f : Key → Fact) :
    evaluate check_9575b7730ced_27 f = .opposed ↔ Opposed check_9575b7730ced_27 f :=
  opposed_iff _ _
example : probes check_9575b7730ced_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第三十九条（节选）　赔偿义务机关赔偿损失后，应当责令有故意或者重大过失的行政执法人员承担部分或者全部赔偿费用。
阶段义务
-/
def check_127d0f78f220_39 : Clause := .duty "赔偿义务机关赔偿损失后" "" "责令有故意或者重大过失的行政执法人员承担部分或者全部赔偿费用"
theorem rule_127d0f78f220_39 (f : Key → Fact) :
    evaluate check_127d0f78f220_39 f = .opposed ↔ Opposed check_127d0f78f220_39 f :=
  opposed_iff _ _
example : probes check_127d0f78f220_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第十九条（节选）　建筑设计单位在工程设计时，应当优先选用资源综合利用建材产品。
阶段义务
-/
def check_6f95209abc2d_19 : Clause := .duty "建筑设计单位在工程设计时" "" "优先选用资源综合利用建材产品"
theorem rule_6f95209abc2d_19 (f : Key → Fact) :
    evaluate check_6f95209abc2d_19 f = .opposed ↔ Opposed check_6f95209abc2d_19 f :=
  opposed_iff _ _
example : probes check_6f95209abc2d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第四十五条（节选）　安置地人民政府在接收退役军人时，应当举行迎接仪式。
阶段义务
-/
def check_264d51e8f2ad_45 : Clause := .duty "安置地人民政府在接收退役军人时" "" "举行迎接仪式"
theorem rule_264d51e8f2ad_45 (f : Key → Fact) :
    evaluate check_264d51e8f2ad_45 f = .opposed ↔ Opposed check_264d51e8f2ad_45 f :=
  opposed_iff _ _
example : probes check_264d51e8f2ad_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第三十二条（节选）　县级以上人民政府在制定重大自然灾害应急预案时，应当统筹考虑应急通信保障。
阶段义务
-/
def check_4df7a8190f50_32 : Clause := .duty "县级以上人民政府在制定重大自然灾害应急预案时" "" "统筹考虑应急通信保障"
theorem rule_4df7a8190f50_32 (f : Key → Fact) :
    evaluate check_4df7a8190f50_32 f = .opposed ↔ Opposed check_4df7a8190f50_32 f :=
  opposed_iff _ _
example : probes check_4df7a8190f50_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第四十八条（节选）　危险货物托运人在交付危险货物前，应当登记查验运输经营者、车辆和人员的资格证件。
阶段义务
-/
def check_9086c9792e3b_48 : Clause := .duty "危险货物托运人在交付危险货物前" "" "登记查验运输经营者、车辆和人员的资格证件"
theorem rule_9086c9792e3b_48 (f : Key → Fact) :
    evaluate check_9086c9792e3b_48 f = .opposed ↔ Opposed check_9086c9792e3b_48 f :=
  opposed_iff _ _
example : probes check_9086c9792e3b_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第十九条（节选）　在接受、运送捐献遗体或者遗体组织时，公安、交通、民政等有关部门应当提供方便。
阶段义务
-/
def check_f5adfa62d31a_19 : Clause := .duty "在接受、运送捐献遗体或者遗体组织时" "公安、交通、民政等有关部门" "提供方便"
theorem rule_f5adfa62d31a_19 (f : Key → Fact) :
    evaluate check_f5adfa62d31a_19 f = .opposed ↔ Opposed check_f5adfa62d31a_19 f :=
  opposed_iff _ _
example : probes check_f5adfa62d31a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第四十三条（节选）　地震灾害发生后，所在地的各级人民政府应当立即启动地震应急预案。
阶段义务
-/
def check_b9015641e74c_43 : Clause := .duty "地震灾害发生后" "所在地的各级人民政府" "立即启动地震应急预案"
theorem rule_b9015641e74c_43 (f : Key → Fact) :
    evaluate check_b9015641e74c_43 f = .opposed ↔ Opposed check_b9015641e74c_43 f :=
  opposed_iff _ _
example : probes check_b9015641e74c_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第四十七条（节选）　地震灾害发生后，省人民政府应当及时组织地震、财政、发展改革、住房城乡建设、国土资源、水利、民政、价格等有关部门开展地震灾害损失调查评估工作。
阶段义务
-/
def check_b9015641e74c_47 : Clause := .duty "地震灾害发生后" "省人民政府" "及时组织地震、财政、发展改革、住房城乡建设、国土资源、水利、民政、价格等有关部门开展地震灾害损失调查评估工作"
theorem rule_b9015641e74c_47 (f : Key → Fact) :
    evaluate check_b9015641e74c_47 f = .opposed ↔ Opposed check_b9015641e74c_47 f :=
  opposed_iff _ _
example : probes check_b9015641e74c_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第三十一条（节选）　西海岸新区在规划建设铁路、公路、水利、电力、通信和市政基础设施等涉及军事需求时，应当就其国防功能进行军地联合论证。
阶段义务
-/
def check_6408202c07ad_31 : Clause := .duty "西海岸新区在规划建设铁路、公路、水利、电力、通信和市政基础设施等涉及军事需求时" "" "就其国防功能进行军地联合论证"
theorem rule_6408202c07ad_31 (f : Key → Fact) :
    evaluate check_6408202c07ad_31 f = .opposed ↔ Opposed check_6408202c07ad_31 f :=
  opposed_iff _ _
example : probes check_6408202c07ad_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第四十七条（节选）　省人民政府在安排科技创新、实体经济和服务业发展、新旧动能转换等方面资金时，应当对西海岸新区予以重点支持。
阶段义务
-/
def check_6408202c07ad_47 : Clause := .duty "省人民政府在安排科技创新、实体经济和服务业发展、新旧动能转换等方面资金时" "" "对西海岸新区予以重点支持"
theorem rule_6408202c07ad_47 (f : Key → Fact) :
    evaluate check_6408202c07ad_47 f = .opposed ↔ Opposed check_6408202c07ad_47 f :=
  opposed_iff _ _
example : probes check_6408202c07ad_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第二十五条（节选）　占用、挖掘后，建设单位应当按照不低于原公路工程技术标准予以修复或者给予相应的经济补偿。
阶段义务
-/
def check_f7c97ebb36e0_25 : Clause := .duty "占用、挖掘后" "建设单位" "按照不低于原公路工程技术标准予以修复或者给予相应的经济补偿"
theorem rule_f7c97ebb36e0_25 (f : Key → Fact) :
    evaluate check_f7c97ebb36e0_25 f = .opposed ↔ Opposed check_f7c97ebb36e0_25 f :=
  opposed_iff _ _
example : probes check_f7c97ebb36e0_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第三十七条（节选）　黄河河口的范围随着黄河河势变化需要调整时，省人民政府应当配合国家有关部门科学划定并予以公告。
阶段义务
-/
def check_538932b88f87_37 : Clause := .duty "黄河河口的范围随着黄河河势变化需要调整时" "省人民政府" "配合国家有关部门科学划定并予以公告"
theorem rule_538932b88f87_37 (f : Key → Fact) :
    evaluate check_538932b88f87_37 f = .opposed ↔ Opposed check_538932b88f87_37 f :=
  opposed_iff _ _
example : probes check_538932b88f87_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第四十二条（节选）　未经黄河河道主管机关批准，任何单位和个人不得在黄河入海河道内从事河道整治、拦河、挖河、开渠、疏浚、堵复河汊、筑堤围地、修建海堤和水库以及其他影响防洪、防凌安全的活动。
批准或同意等前提
-/
def check_538932b88f87_42 : Clause := .ban "未经黄河河道主管机关批准" "任何单位和个人" "在黄河入海河道内从事河道整治、拦河、挖河、开渠、疏浚、堵复河汊、筑堤围地、修建海堤和水库以及其他影响防洪、防凌安全的活动"
theorem rule_538932b88f87_42 (f : Key → Fact) :
    evaluate check_538932b88f87_42 f = .opposed ↔ Opposed check_538932b88f87_42 f :=
  opposed_iff _ _
example : probes check_538932b88f87_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第三十二条（节选）　黄河防汛确需启用蓄滞洪区时，应当按照规定的程序和批准权限决定。
阶段义务
-/
def check_cf0311615987_32 : Clause := .duty "黄河防汛确需启用蓄滞洪区时" "" "按照规定的程序和批准权限决定"
theorem rule_cf0311615987_32 (f : Key → Fact) :
    evaluate check_cf0311615987_32 f = .opposed ↔ Opposed check_cf0311615987_32 f :=
  opposed_iff _ _
example : probes check_cf0311615987_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
