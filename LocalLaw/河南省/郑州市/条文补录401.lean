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

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第二十条（节选）　造成单位或者个人合法权益损失的，应当依法给予补偿。
条件义务
-/
def check_842378fc4b13_20 : Clause := .duty "造成单位或者个人合法权益损失的" "" "依法给予补偿"
theorem rule_842378fc4b13_20 (f : Key → Fact) :
    evaluate check_842378fc4b13_20 f = .opposed ↔ Opposed check_842378fc4b13_20 f :=
  opposed_iff _ _
example : probes check_842378fc4b13_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第七条（节选）　申请人选择线上方式申请不动产登记的，应当通过符合国家规定的身份认证系统进行实名认证。
条件义务
-/
def check_6aed884532a2_7 : Clause := .duty "申请人选择线上方式申请不动产登记的" "" "通过符合国家规定的身份认证系统进行实名认证"
theorem rule_6aed884532a2_7 (f : Key → Fact) :
    evaluate check_6aed884532a2_7 f = .opposed ↔ Opposed check_6aed884532a2_7 f :=
  opposed_iff _ _
example : probes check_6aed884532a2_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第八条（节选）　申请人选择线上申请的，应当对网络服务端口申报数据内容与本人所持纸质材料的一致性负责。
条件义务
-/
def check_6aed884532a2_8 : Clause := .duty "申请人选择线上申请的" "" "对网络服务端口申报数据内容与本人所持纸质材料的一致性负责"
theorem rule_6aed884532a2_8 (f : Key → Fact) :
    evaluate check_6aed884532a2_8 f = .opposed ↔ Opposed check_6aed884532a2_8 f :=
  opposed_iff _ _
example : probes check_6aed884532a2_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第十五条（节选）　法定机关出具嘱托文件的，不动产登记机构应当提供相应的登记服务。
条件义务
-/
def check_6aed884532a2_15 : Clause := .duty "法定机关出具嘱托文件的" "不动产登记机构" "提供相应的登记服务"
theorem rule_6aed884532a2_15 (f : Key → Fact) :
    evaluate check_6aed884532a2_15 f = .opposed ↔ Opposed check_6aed884532a2_15 f :=
  opposed_iff _ _
example : probes check_6aed884532a2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第二十六条（节选）　不动产登记机构应当建设不动产登记资料存放场所，并采取必要的防洪、防涝、防火、防盗等安全保护措施。
并列义务
-/
def check_6aed884532a2_26 : Clause := .both "不动产登记机构" "建设不动产登记资料存放场所" "采取必要的防洪、防涝、防火、防盗等安全保护措施"
theorem rule_6aed884532a2_26 (f : Key → Fact) :
    evaluate check_6aed884532a2_26 f = .opposed ↔ Opposed check_6aed884532a2_26 f :=
  opposed_iff _ _
example : probes check_6aed884532a2_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第二十六条（节选）　因学生或者其监护人的过错造成学生人身伤害事故的，学生或者其监护人应当承担相应责任。
条件义务
-/
def check_5aca8cfa0025_26 : Clause := .duty "因学生或者其监护人的过错造成学生人身伤害事故的" "学生或者其监护人" "承担相应责任"
theorem rule_5aca8cfa0025_26 (f : Key → Fact) :
    evaluate check_5aca8cfa0025_26 f = .opposed ↔ Opposed check_5aca8cfa0025_26 f :=
  opposed_iff _ _
example : probes check_5aca8cfa0025_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第二十九条（节选）　学校办理责任保险的，应当及时告知保险机构参与学生人身伤害事故的处理。
条件义务
-/
def check_5aca8cfa0025_29 : Clause := .duty "学校办理责任保险的" "" "及时告知保险机构参与学生人身伤害事故的处理"
theorem rule_5aca8cfa0025_29 (f : Key → Fact) :
    evaluate check_5aca8cfa0025_29 f = .opposed ↔ Opposed check_5aca8cfa0025_29 f :=
  opposed_iff _ _
example : probes check_5aca8cfa0025_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第三十条（节选）　属重大或群体性伤害事故的，应当立即启动应急预案。
条件义务
-/
def check_5aca8cfa0025_30 : Clause := .duty "属重大或群体性伤害事故的" "" "立即启动应急预案"
theorem rule_5aca8cfa0025_30 (f : Key → Fact) :
    evaluate check_5aca8cfa0025_30 f = .opposed ↔ Opposed check_5aca8cfa0025_30 f :=
  opposed_iff _ _
example : probes check_5aca8cfa0025_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第二十一条（节选）　住房租赁企业、房地产经纪机构通过互联网信息平台发布房源信息的，应当同时注明企业开业信息和从业人员信息。
条件义务
-/
def check_607d4feb01b4_21 : Clause := .duty "住房租赁企业、房地产经纪机构通过互联网信息平台发布房源信息的" "" "同时注明企业开业信息和从业人员信息"
theorem rule_607d4feb01b4_21 (f : Key → Fact) :
    evaluate check_607d4feb01b4_21 f = .opposed ↔ Opposed check_607d4feb01b4_21 f :=
  opposed_iff _ _
example : probes check_607d4feb01b4_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第十五条（节选）　利用人防工程设置停车场的，应当遵守人防工程管理法律、法规的规定。
条件义务
-/
def check_35b11c7e1a24_15 : Clause := .duty "利用人防工程设置停车场的" "" "遵守人防工程管理法律、法规的规定"
theorem rule_35b11c7e1a24_15 (f : Key → Fact) :
    evaluate check_35b11c7e1a24_15 f = .opposed ↔ Opposed check_35b11c7e1a24_15 f :=
  opposed_iff _ _
example : probes check_35b11c7e1a24_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第十七条（节选）　延长劳动合同期限累计超过六个月的，用人单位应当自六个月届满之日起与劳动者重新订立劳动合同。
条件义务
-/
def check_2dff372d98cb_17 : Clause := .duty "延长劳动合同期限累计超过六个月的" "用人单位" "自六个月届满之日起与劳动者重新订立劳动合同"
theorem rule_2dff372d98cb_17 (f : Key → Fact) :
    evaluate check_2dff372d98cb_17 f = .opposed ↔ Opposed check_2dff372d98cb_17 f :=
  opposed_iff _ _
example : probes check_2dff372d98cb_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第二十一条（节选）　职工在用人单位之间流动的，用人单位应当按照有关规定办理劳动关系和社会保险关系转移手续。
条件义务
-/
def check_2dff372d98cb_21 : Clause := .duty "职工在用人单位之间流动的" "用人单位" "按照有关规定办理劳动关系和社会保险关系转移手续"
theorem rule_2dff372d98cb_21 (f : Key → Fact) :
    evaluate check_2dff372d98cb_21 f = .opposed ↔ Opposed check_2dff372d98cb_21 f :=
  opposed_iff _ _
example : probes check_2dff372d98cb_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第二十四条（节选）　用工单位在劳务派遣岗位上实行不定时工作制或者综合计算工时工作制的，应当向劳务派遣单位提供人力资源社会保障行政部门的审批证明。
条件义务
-/
def check_2dff372d98cb_24 : Clause := .duty "用工单位在劳务派遣岗位上实行不定时工作制或者综合计算工时工作制的" "" "向劳务派遣单位提供人力资源社会保障行政部门的审批证明"
theorem rule_2dff372d98cb_24 (f : Key → Fact) :
    evaluate check_2dff372d98cb_24 f = .opposed ↔ Opposed check_2dff372d98cb_24 f :=
  opposed_iff _ _
example : probes check_2dff372d98cb_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第三十四条（节选）　用人单位安排非全日制劳动者每周工作时间累计超过二十四小时的，应当依法支付加班工资。
条件义务
-/
def check_2dff372d98cb_34 : Clause := .duty "用人单位安排非全日制劳动者每周工作时间累计超过二十四小时的" "" "依法支付加班工资"
theorem rule_2dff372d98cb_34 (f : Key → Fact) :
    evaluate check_2dff372d98cb_34 f = .opposed ↔ Opposed check_2dff372d98cb_34 f :=
  opposed_iff _ _
example : probes check_2dff372d98cb_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文节选
第二十四条（节选）　市和县（市）、上街区人民政府应当向本级人民代表大会常务委员会报告医疗卫生设施的规划和建设情况，并接受监督。
并列义务
-/
def check_2313719bf8cc_24 : Clause := .both "市和县（市）、上街区人民政府" "向本级人民代表大会常务委员会报告医疗卫生设施的规划和建设情况" "接受监督"
theorem rule_2313719bf8cc_24 (f : Key → Fact) :
    evaluate check_2313719bf8cc_24 f = .opposed ↔ Opposed check_2313719bf8cc_24 f :=
  opposed_iff _ _
example : probes check_2313719bf8cc_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第十七条（节选）　造成单位或者个人合法权益损失的，应当依法给予补偿。
条件义务
-/
def check_999762774db8_17 : Clause := .duty "造成单位或者个人合法权益损失的" "" "依法给予补偿"
theorem rule_999762774db8_17 (f : Key → Fact) :
    evaluate check_999762774db8_17 f = .opposed ↔ Opposed check_999762774db8_17 f :=
  opposed_iff _ _
example : probes check_999762774db8_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第三十二条（节选）　确需移植古树名木的，应当按照规定向区县（市）古树名木主管部门提出申请。
条件义务
-/
def check_c7ab1e3d7b23_32 : Clause := .duty "确需移植古树名木的" "" "按照规定向区县（市）古树名木主管部门提出申请"
theorem rule_c7ab1e3d7b23_32 (f : Key → Fact) :
    evaluate check_c7ab1e3d7b23_32 f = .opposed ↔ Opposed check_c7ab1e3d7b23_32 f :=
  opposed_iff _ _
example : probes check_c7ab1e3d7b23_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第三十六条（节选）　古树名木未经市古树名木主管部门注销登记的，任何单位和个人不得擅自处理。
条件禁止
-/
def check_c7ab1e3d7b23_36 : Clause := .ban "古树名木未经市古树名木主管部门注销登记的" "任何单位和个人" "擅自处理"
theorem rule_c7ab1e3d7b23_36 (f : Key → Fact) :
    evaluate check_c7ab1e3d7b23_36 f = .opposed ↔ Opposed check_c7ab1e3d7b23_36 f :=
  opposed_iff _ _
example : probes check_c7ab1e3d7b23_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第四条（节选）　本市地方性法规与其后颁布的上位法相抵触的，市人民代表大会及其常务委员会应当及时予以修改或者废止。
条件义务
-/
def check_c00845561029_4 : Clause := .duty "本市地方性法规与其后颁布的上位法相抵触的" "市人民代表大会及其常务委员会" "及时予以修改或者废止"
theorem rule_c00845561029_4 (f : Key → Fact) :
    evaluate check_c00845561029_4 f = .opposed ↔ Opposed check_c00845561029_4 f :=
  opposed_iff _ _
example : probes check_c00845561029_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第三十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_c00845561029_31 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_c00845561029_31 (f : Key → Fact) :
    evaluate check_c00845561029_31 f = .opposed ↔ Opposed check_c00845561029_31 f :=
  opposed_iff _ _
example : probes check_c00845561029_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第三十八条（节选）　对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_c00845561029_38 : Clause := .duty "对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_c00845561029_38 (f : Key → Fact) :
    evaluate check_c00845561029_38 f = .opposed ↔ Opposed check_c00845561029_38 f :=
  opposed_iff _ _
example : probes check_c00845561029_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第五十六条（节选）　市人民政府未能在期限内作出配套的具体规定的，应当在制定期限届满后的一个月内向常务委员会说明情况。
条件义务
-/
def check_c00845561029_56 : Clause := .duty "市人民政府未能在期限内作出配套的具体规定的" "" "在制定期限届满后的一个月内向常务委员会说明情况"
theorem rule_c00845561029_56 (f : Key → Fact) :
    evaluate check_c00845561029_56 f = .opposed ↔ Opposed check_c00845561029_56 f :=
  opposed_iff _ _
example : probes check_c00845561029_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第六十一条（节选）　地方性法规实施满一年的，市人民政府及有关地方性法规实施部门应当向常务委员会报告地方性法规实施情况。
条件义务
-/
def check_c00845561029_61 : Clause := .duty "地方性法规实施满一年的" "市人民政府及有关地方性法规实施部门" "向常务委员会报告地方性法规实施情况"
theorem rule_c00845561029_61 (f : Key → Fact) :
    evaluate check_c00845561029_61 f = .opposed ↔ Opposed check_c00845561029_61 f :=
  opposed_iff _ _
example : probes check_c00845561029_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第四十条（节选）　建设单位或者个人在城市、镇规划区内进行建筑物、构筑物、道路、各类管线及其他工程建设的，应当依法取得城乡规划主管部门核发的建设工程规划许可证。
条件义务
-/
def check_61601bbe5521_40 : Clause := .duty "建设单位或者个人在城市、镇规划区内进行建筑物、构筑物、道路、各类管线及其他工程建设的" "" "依法取得城乡规划主管部门核发的建设工程规划许可证"
theorem rule_61601bbe5521_40 (f : Key → Fact) :
    evaluate check_61601bbe5521_40 f = .opposed ↔ Opposed check_61601bbe5521_40 f :=
  opposed_iff _ _
example : probes check_61601bbe5521_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第四十五条（节选）　依法需要水利、环保、文物等有关部门出具审查意见的，应当由有关部门提出审查意见。
条件义务
-/
def check_61601bbe5521_45 : Clause := .duty "依法需要水利、环保、文物等有关部门出具审查意见的" "" "由有关部门提出审查意见"
theorem rule_61601bbe5521_45 (f : Key → Fact) :
    evaluate check_61601bbe5521_45 f = .opposed ↔ Opposed check_61601bbe5521_45 f :=
  opposed_iff _ _
example : probes check_61601bbe5521_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第四十七条（节选）　确需变更的，建设单位或者个人应当向原审批部门提出申请。
条件义务
-/
def check_61601bbe5521_47 : Clause := .duty "确需变更的" "建设单位或者个人" "向原审批部门提出申请"
theorem rule_61601bbe5521_47 (f : Key → Fact) :
    evaluate check_61601bbe5521_47 f = .opposed ↔ Opposed check_61601bbe5521_47 f :=
  opposed_iff _ _
example : probes check_61601bbe5521_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第五十四条（节选）　建设工程施工图与建设工程规划许可内容不一致的，建设行政主管部门或者其他主管部门不得为该建设工程办理施工许可手续或者开工手续。
条件禁止
-/
def check_61601bbe5521_54 : Clause := .ban "建设工程施工图与建设工程规划许可内容不一致的" "建设行政主管部门或者其他主管部门" "为该建设工程办理施工许可手续或者开工手续"
theorem rule_61601bbe5521_54 (f : Key → Fact) :
    evaluate check_61601bbe5521_54 f = .opposed ↔ Opposed check_61601bbe5521_54 f :=
  opposed_iff _ _
example : probes check_61601bbe5521_54 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第六十二条（节选）　市、县（市）、上街区人民政府应当向本级人民代表大会常务委员会报告城乡规划的实施情况，并接受监督。
并列义务
-/
def check_61601bbe5521_62 : Clause := .both "市、县（市）、上街区人民政府" "向本级人民代表大会常务委员会报告城乡规划的实施情况" "接受监督"
theorem rule_61601bbe5521_62 (f : Key → Fact) :
    evaluate check_61601bbe5521_62 f = .opposed ↔ Opposed check_61601bbe5521_62 f :=
  opposed_iff _ _
example : probes check_61601bbe5521_62 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第四条（节选）　市、县（市）、区人民政府应当将中小学校、幼儿园的规划建设纳入国民经济和社会发展规划及城市总体规划，并组织实施。
并列义务
-/
def check_8967444abba4_4 : Clause := .both "市、县（市）、区人民政府" "将中小学校、幼儿园的规划建设纳入国民经济和社会发展规划及城市总体规划" "组织实施"
theorem rule_8967444abba4_4 (f : Key → Fact) :
    evaluate check_8967444abba4_4 f = .opposed ↔ Opposed check_8967444abba4_4 f :=
  opposed_iff _ _
example : probes check_8967444abba4_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第十七条（节选）　违反前两款规定的，教育行政主管部门应当责令限期改正。
条件义务
-/
def check_8967444abba4_17 : Clause := .duty "违反前两款规定的" "教育行政主管部门" "责令限期改正"
theorem rule_8967444abba4_17 (f : Key → Fact) :
    evaluate check_8967444abba4_17 f = .opposed ↔ Opposed check_8967444abba4_17 f :=
  opposed_iff _ _
example : probes check_8967444abba4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第十二条（节选）　已建住宅未达到一户一表、计量出户要求的，市、县（市）、上街区人民政府应当有计划地进行改造。
条件义务
-/
def check_9ce0e58db64b_12 : Clause := .duty "已建住宅未达到一户一表、计量出户要求的" "市、县（市）、上街区人民政府" "有计划地进行改造"
theorem rule_9ce0e58db64b_12 (f : Key → Fact) :
    evaluate check_9ce0e58db64b_12 f = .opposed ↔ Opposed check_9ce0e58db64b_12 f :=
  opposed_iff _ _
example : probes check_9ce0e58db64b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第二十三条（节选）　城市供水设施的在用管道、附件因老化、损坏等原因致使漏损或者供水水质、水压不符合标准的，管理单位应当及时维修、更换。
条件义务
-/
def check_9ce0e58db64b_23 : Clause := .duty "城市供水设施的在用管道、附件因老化、损坏等原因致使漏损或者供水水质、水压不符合标准的" "管理单位" "及时维修、更换"
theorem rule_9ce0e58db64b_23 (f : Key → Fact) :
    evaluate check_9ce0e58db64b_23 f = .opposed ↔ Opposed check_9ce0e58db64b_23 f :=
  opposed_iff _ _
example : probes check_9ce0e58db64b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第十四条（节选）　城市公共汽车客运站务设施影响道路交通安全、畅通的，城市公共汽车客运经营者应当按照规定及时调整。
条件义务
-/
def check_30f08d120002_14 : Clause := .duty "城市公共汽车客运站务设施影响道路交通安全、畅通的" "城市公共汽车客运经营者" "按照规定及时调整"
theorem rule_30f08d120002_14 (f : Key → Fact) :
    evaluate check_30f08d120002_14 f = .opposed ↔ Opposed check_30f08d120002_14 f :=
  opposed_iff _ _
example : probes check_30f08d120002_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第十二条（节选）　科研单位、公园、动物园、演出团体等单位饲养犬只的，应当向其所在地的区城市市容环境卫生行政主管部门提出书面申请。
条件义务
-/
def check_09c82f26625d_12 : Clause := .duty "科研单位、公园、动物园、演出团体等单位饲养犬只的" "" "向其所在地的区城市市容环境卫生行政主管部门提出书面申请"
theorem rule_09c82f26625d_12 (f : Key → Fact) :
    evaluate check_09c82f26625d_12 f = .opposed ↔ Opposed check_09c82f26625d_12 f :=
  opposed_iff _ _
example : probes check_09c82f26625d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第三十三条（节选）　绿化植物妨碍公共交通的，园林绿化管养单位应当及时处理。
条件义务
-/
def check_69f5f8104f3f_33 : Clause := .duty "绿化植物妨碍公共交通的" "园林绿化管养单位" "及时处理"
theorem rule_69f5f8104f3f_33 (f : Key → Fact) :
    evaluate check_69f5f8104f3f_33 f = .opposed ↔ Opposed check_69f5f8104f3f_33 f :=
  opposed_iff _ _
example : probes check_69f5f8104f3f_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第三十七条（节选）　行道树缺株的，应当按照园林植物种植规范及时补栽。
条件义务
-/
def check_69f5f8104f3f_37 : Clause := .duty "行道树缺株的" "" "按照园林植物种植规范及时补栽"
theorem rule_69f5f8104f3f_37 (f : Key → Fact) :
    evaluate check_69f5f8104f3f_37 f = .opposed ↔ Opposed check_69f5f8104f3f_37 f :=
  opposed_iff _ _
example : probes check_69f5f8104f3f_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第四十二条（节选）　经批准砍伐树木的，应当按照有关规定进行补栽。
条件义务
-/
def check_69f5f8104f3f_42 : Clause := .duty "经批准砍伐树木的" "" "按照有关规定进行补栽"
theorem rule_69f5f8104f3f_42 (f : Key → Fact) :
    evaluate check_69f5f8104f3f_42 f = .opposed ↔ Opposed check_69f5f8104f3f_42 f :=
  opposed_iff _ _
example : probes check_69f5f8104f3f_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第二十六条（节选）　出现破损的，设置单位应当及时刷新、更换、维修或者拆除。
条件义务
-/
def check_6c397e3ba8c3_26 : Clause := .duty "出现破损的" "设置单位" "及时刷新、更换、维修或者拆除"
theorem rule_6c397e3ba8c3_26 (f : Key → Fact) :
    evaluate check_6c397e3ba8c3_26 f = .opposed ↔ Opposed check_6c397e3ba8c3_26 f :=
  opposed_iff _ _
example : probes check_6c397e3ba8c3_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第三十七条（节选）　需要使用建筑垃圾回填施工场地以外坑、洼地的，应当向市、县（市）、上街区市容和环境卫生行政主管部门备案。
条件义务
-/
def check_6c397e3ba8c3_37 : Clause := .duty "需要使用建筑垃圾回填施工场地以外坑、洼地的" "" "向市、县（市）、上街区市容和环境卫生行政主管部门备案"
theorem rule_6c397e3ba8c3_37 (f : Key → Fact) :
    evaluate check_6c397e3ba8c3_37 f = .opposed ↔ Opposed check_6c397e3ba8c3_37 f :=
  opposed_iff _ _
example : probes check_6c397e3ba8c3_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第十七条（节选）　以买卖方式转让房地产的，双方当事人应当签订书面房地产买卖合同并使用统一文本。
条件义务
-/
def check_1f60d6f30c91_17 : Clause := .duty "以买卖方式转让房地产的" "双方当事人" "签订书面房地产买卖合同并使用统一文本"
theorem rule_1f60d6f30c91_17 (f : Key → Fact) :
    evaluate check_1f60d6f30c91_17 f = .opposed ↔ Opposed check_1f60d6f30c91_17 f :=
  opposed_iff _ _
example : probes check_1f60d6f30c91_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第二十九条（节选）　未书面通知抵押权人的，不得转让。
条件禁止
-/
def check_1f60d6f30c91_29 : Clause := .ban "未书面通知抵押权人的" "" "转让"
theorem rule_1f60d6f30c91_29 (f : Key → Fact) :
    evaluate check_1f60d6f30c91_29 f = .opposed ↔ Opposed check_1f60d6f30c91_29 f :=
  opposed_iff _ _
example : probes check_1f60d6f30c91_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第四十二条（节选）　房地产转让、产权交换、抵押需要评估的，应当委托具有房地产评估资质的评估机构评估。
条件义务
-/
def check_1f60d6f30c91_42 : Clause := .duty "房地产转让、产权交换、抵押需要评估的" "" "委托具有房地产评估资质的评估机构评估"
theorem rule_1f60d6f30c91_42 (f : Key → Fact) :
    evaluate check_1f60d6f30c91_42 f = .opposed ↔ Opposed check_1f60d6f30c91_42 f :=
  opposed_iff _ _
example : probes check_1f60d6f30c91_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第十条（节选）　房地产开发企业依法将在建工程设定抵押的，应当到市、县（市）、上街区房地产行政主管部门进行登记。
条件义务
-/
def check_5ff23682b654_10 : Clause := .duty "房地产开发企业依法将在建工程设定抵押的" "" "到市、县（市）、上街区房地产行政主管部门进行登记"
theorem rule_5ff23682b654_10 (f : Key → Fact) :
    evaluate check_5ff23682b654_10 f = .opposed ↔ Opposed check_5ff23682b654_10 f :=
  opposed_iff _ _
example : probes check_5ff23682b654_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第十九条（节选）　委托中介机构代理销售的，应当与受托方签订委托销售合同。
条件义务
-/
def check_5ff23682b654_19 : Clause := .duty "委托中介机构代理销售的" "" "与受托方签订委托销售合同"
theorem rule_5ff23682b654_19 (f : Key → Fact) :
    evaluate check_5ff23682b654_19 f = .opposed ↔ Opposed check_5ff23682b654_19 f :=
  opposed_iff _ _
example : probes check_5ff23682b654_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第二十一条（节选）　未取得商品房预售许可证或者商品房初始登记证明的，不得发布包含商品房销售信息的广告。
条件禁止
-/
def check_5ff23682b654_21 : Clause := .ban "未取得商品房预售许可证或者商品房初始登记证明的" "" "发布包含商品房销售信息的广告"
theorem rule_5ff23682b654_21 (f : Key → Fact) :
    evaluate check_5ff23682b654_21 f = .opposed ↔ Opposed check_5ff23682b654_21 f :=
  opposed_iff _ _
example : probes check_5ff23682b654_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第十九条（节选）　实施主体申请将城市更新项目纳入市城市更新项目库的，应当同时报送策划方案。
条件义务
-/
def check_acfc08276f16_19 : Clause := .duty "实施主体申请将城市更新项目纳入市城市更新项目库的" "" "同时报送策划方案"
theorem rule_acfc08276f16_19 (f : Key → Fact) :
    evaluate check_acfc08276f16_19 f = .opposed ↔ Opposed check_acfc08276f16_19 f :=
  opposed_iff _ _
example : probes check_acfc08276f16_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第二十九条（节选）　符合开展特殊消防设计情形的，应当按照有关规定开展特殊消防设计专家评审。
条件义务
-/
def check_acfc08276f16_29 : Clause := .duty "符合开展特殊消防设计情形的" "" "按照有关规定开展特殊消防设计专家评审"
theorem rule_acfc08276f16_29 (f : Key → Fact) :
    evaluate check_acfc08276f16_29 f = .opposed ↔ Opposed check_acfc08276f16_29 f :=
  opposed_iff _ _
example : probes check_acfc08276f16_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第十四条（节选）　妨碍交通安全畅通的，有关单位应当根据市公安机关交通管理部门的意见及时调整。
条件义务
-/
def check_aa2dbb1b1725_14 : Clause := .duty "妨碍交通安全畅通的" "有关单位" "根据市公安机关交通管理部门的意见及时调整"
theorem rule_aa2dbb1b1725_14 (f : Key → Fact) :
    evaluate check_aa2dbb1b1725_14 f = .opposed ↔ Opposed check_aa2dbb1b1725_14 f :=
  opposed_iff _ _
example : probes check_aa2dbb1b1725_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第十七条（节选）　需要采取限制交通措施或者作出与公众的道路交通活动直接有关的决定的，市公安机关交通管理部门应当提前向社会公告。
条件义务
-/
def check_aa2dbb1b1725_17 : Clause := .duty "需要采取限制交通措施或者作出与公众的道路交通活动直接有关的决定的" "市公安机关交通管理部门" "提前向社会公告"
theorem rule_aa2dbb1b1725_17 (f : Key → Fact) :
    evaluate check_aa2dbb1b1725_17 f = .opposed ↔ Opposed check_aa2dbb1b1725_17 f :=
  opposed_iff _ _
example : probes check_aa2dbb1b1725_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第十九条（节选）　机动车进出或者穿越道路的，应当让在道路内正常行驶的车辆、行人优先通行。
条件义务
-/
def check_aa2dbb1b1725_19 : Clause := .duty "机动车进出或者穿越道路的" "" "让在道路内正常行驶的车辆、行人优先通行"
theorem rule_aa2dbb1b1725_19 (f : Key → Fact) :
    evaluate check_aa2dbb1b1725_19 f = .opposed ↔ Opposed check_aa2dbb1b1725_19 f :=
  opposed_iff _ _
example : probes check_aa2dbb1b1725_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第三十条（节选）　有人员伤亡的，应当及时通知急救、医疗、消防等有关部门。
条件义务
-/
def check_aa2dbb1b1725_30 : Clause := .duty "有人员伤亡的" "" "及时通知急救、医疗、消防等有关部门"
theorem rule_aa2dbb1b1725_30 (f : Key → Fact) :
    evaluate check_aa2dbb1b1725_30 f = .opposed ↔ Opposed check_aa2dbb1b1725_30 f :=
  opposed_iff _ _
example : probes check_aa2dbb1b1725_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第二十四条（节选）　突发大气污染事件危及或者可能危及公共安全的，市、县（市）、区人民政府应当立即启动突发公共事件总体应急预案或者专项预案。
条件义务
-/
def check_9879d3c21ec6_24 : Clause := .duty "突发大气污染事件危及或者可能危及公共安全的" "市、县（市）、区人民政府" "立即启动突发公共事件总体应急预案或者专项预案"
theorem rule_9879d3c21ec6_24 (f : Key → Fact) :
    evaluate check_9879d3c21ec6_24 f = .opposed ↔ Opposed check_9879d3c21ec6_24 f :=
  opposed_iff _ _
example : probes check_9879d3c21ec6_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第三十条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_9879d3c21ec6_30 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_9879d3c21ec6_30 (f : Key → Fact) :
    evaluate check_9879d3c21ec6_30 f = .opposed ↔ Opposed check_9879d3c21ec6_30 f :=
  opposed_iff _ _
example : probes check_9879d3c21ec6_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第三十四条（节选）　机动车、非道路移动机械排气污染检验机构应当建立检验数据传输网络，并向生态环境主管部门实时传送检验数据。
并列义务
-/
def check_9879d3c21ec6_34 : Clause := .both "机动车、非道路移动机械排气污染检验机构" "建立检验数据传输网络" "向生态环境主管部门实时传送检验数据"
theorem rule_9879d3c21ec6_34 (f : Key → Fact) :
    evaluate check_9879d3c21ec6_34 f = .opposed ↔ Opposed check_9879d3c21ec6_34 f :=
  opposed_iff _ _
example : probes check_9879d3c21ec6_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第四十五条（节选）　其他区域的建设工程在施工现场设置砂浆搅拌机的，应当配备降尘防尘装置。
条件义务
-/
def check_9879d3c21ec6_45 : Clause := .duty "其他区域的建设工程在施工现场设置砂浆搅拌机的" "" "配备降尘防尘装置"
theorem rule_9879d3c21ec6_45 (f : Key → Fact) :
    evaluate check_9879d3c21ec6_45 f = .opposed ↔ Opposed check_9879d3c21ec6_45 f :=
  opposed_iff _ _
example : probes check_9879d3c21ec6_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第三十二条（节选）　无法归还的，应当及时送交客运出租汽车管理机构。
条件义务
-/
def check_ab3eb89e0c19_32 : Clause := .duty "无法归还的" "" "及时送交客运出租汽车管理机构"
theorem rule_ab3eb89e0c19_32 (f : Key → Fact) :
    evaluate check_ab3eb89e0c19_32 f = .opposed ↔ Opposed check_ab3eb89e0c19_32 f :=
  opposed_iff _ _
example : probes check_ab3eb89e0c19_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第二十三条（节选）　借用桥涵架设各种管线及附属设施的，应当经市或者区市政行政主管部门同意。
条件义务
-/
def check_dacd27a390c5_23 : Clause := .duty "借用桥涵架设各种管线及附属设施的" "" "经市或者区市政行政主管部门同意"
theorem rule_dacd27a390c5_23 (f : Key → Fact) :
    evaluate check_dacd27a390c5_23 f = .opposed ↔ Opposed check_dacd27a390c5_23 f :=
  opposed_iff _ _
example : probes check_dacd27a390c5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第四十五条（节选）　确需接用路灯电源线路或者占用路灯线杆的，应当经市市政工程管理机构同意。
条件义务
-/
def check_dacd27a390c5_45 : Clause := .duty "确需接用路灯电源线路或者占用路灯线杆的" "" "经市市政工程管理机构同意"
theorem rule_dacd27a390c5_45 (f : Key → Fact) :
    evaluate check_dacd27a390c5_45 f = .opposed ↔ Opposed check_dacd27a390c5_45 f :=
  opposed_iff _ _
example : probes check_dacd27a390c5_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第四十六条（节选）　确需升降路灯专用线路、动迁路灯线杆及其他设施的，应当报城市规划行政主管部门、市市政行政主管部门批准。
条件义务
-/
def check_dacd27a390c5_46 : Clause := .duty "确需升降路灯专用线路、动迁路灯线杆及其他设施的" "" "报城市规划行政主管部门、市市政行政主管部门批准"
theorem rule_dacd27a390c5_46 (f : Key → Fact) :
    evaluate check_dacd27a390c5_46 f = .opposed ↔ Opposed check_dacd27a390c5_46 f :=
  opposed_iff _ _
example : probes check_dacd27a390c5_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第十条（节选）　建设单位需要将施工总承包范围外的专业工程另行发包的，应当事先与施工总承包单位书面约定施工现场管理方式。
条件义务
-/
def check_3cff60a6dfe5_10 : Clause := .duty "建设单位需要将施工总承包范围外的专业工程另行发包的" "" "事先与施工总承包单位书面约定施工现场管理方式"
theorem rule_3cff60a6dfe5_10 (f : Key → Fact) :
    evaluate check_3cff60a6dfe5_10 f = .opposed ↔ Opposed check_3cff60a6dfe5_10 f :=
  opposed_iff _ _
example : probes check_3cff60a6dfe5_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第十三条（节选）　采用工程量清单计价招标的，招标人应当按照国家和省工程计价的有关规定设定最高投标限价。
条件义务
-/
def check_3cff60a6dfe5_13 : Clause := .duty "采用工程量清单计价招标的" "招标人" "按照国家和省工程计价的有关规定设定最高投标限价"
theorem rule_3cff60a6dfe5_13 (f : Key → Fact) :
    evaluate check_3cff60a6dfe5_13 f = .opposed ↔ Opposed check_3cff60a6dfe5_13 f :=
  opposed_iff _ _
example : probes check_3cff60a6dfe5_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第十五条（节选）　需要重新申请或者变更施工许可证的，应当符合施工许可证发放所规定的条件。
条件义务
-/
def check_3cff60a6dfe5_15 : Clause := .duty "需要重新申请或者变更施工许可证的" "" "符合施工许可证发放所规定的条件"
theorem rule_3cff60a6dfe5_15 (f : Key → Fact) :
    evaluate check_3cff60a6dfe5_15 f = .opposed ↔ Opposed check_3cff60a6dfe5_15 f :=
  opposed_iff _ _
example : probes check_3cff60a6dfe5_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第十六条（节选）　建设工程未取得施工许可证擅自施工的，监理单位应当及时向城乡建设行政主管部门报告。
条件义务
-/
def check_3cff60a6dfe5_16 : Clause := .duty "建设工程未取得施工许可证擅自施工的" "监理单位" "及时向城乡建设行政主管部门报告"
theorem rule_3cff60a6dfe5_16 (f : Key → Fact) :
    evaluate check_3cff60a6dfe5_16 f = .opposed ↔ Opposed check_3cff60a6dfe5_16 f :=
  opposed_iff _ _
example : probes check_3cff60a6dfe5_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第二十七条（节选）　施工总承包单位应当在工程所在地银行开设工资专用账户，并通过专用账户向劳动者支付工资。
并列义务
-/
def check_3cff60a6dfe5_27 : Clause := .both "施工总承包单位" "在工程所在地银行开设工资专用账户" "通过专用账户向劳动者支付工资"
theorem rule_3cff60a6dfe5_27 (f : Key → Fact) :
    evaluate check_3cff60a6dfe5_27 f = .opposed ↔ Opposed check_3cff60a6dfe5_27 f :=
  opposed_iff _ _
example : probes check_3cff60a6dfe5_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第三十三条（节选）　城乡建设行政主管部门和其他有关部门应当及时完整地记载建筑市场活动中各单位、执业人员的信用信息，并向社会公布。
并列义务
-/
def check_3cff60a6dfe5_33 : Clause := .both "城乡建设行政主管部门和其他有关部门" "及时完整地记载建筑市场活动中各单位、执业人员的信用信息" "向社会公布"
theorem rule_3cff60a6dfe5_33 (f : Key → Fact) :
    evaluate check_3cff60a6dfe5_33 f = .opposed ↔ Opposed check_3cff60a6dfe5_33 f :=
  opposed_iff _ _
example : probes check_3cff60a6dfe5_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第六条（节选）　市、县（市、区）建设行政主管部门应当按照有关规定制定本行政区域内建设工程施工安全应急预案，并定期组织演练。
并列义务
-/
def check_679eae8673c3_6 : Clause := .both "市、县（市、区）建设行政主管部门" "按照有关规定制定本行政区域内建设工程施工安全应急预案" "定期组织演练"
theorem rule_679eae8673c3_6 (f : Key → Fact) :
    evaluate check_679eae8673c3_6 f = .opposed ↔ Opposed check_679eae8673c3_6 f :=
  opposed_iff _ _
example : probes check_679eae8673c3_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第九条（节选）　建设行政主管部门应当受理举报和投诉，并依法及时作出处理。
并列义务
-/
def check_679eae8673c3_9 : Clause := .both "建设行政主管部门" "受理举报和投诉" "依法及时作出处理"
theorem rule_679eae8673c3_9 (f : Key → Fact) :
    evaluate check_679eae8673c3_9 f = .opposed ↔ Opposed check_679eae8673c3_9 f :=
  opposed_iff _ _
example : probes check_679eae8673c3_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第十五条（节选）　需张贴户外广告的，应当张贴在公共信息栏等规划设置范围内。
条件义务
-/
def check_f317c6cba3f7_15 : Clause := .duty "需张贴户外广告的" "" "张贴在公共信息栏等规划设置范围内"
theorem rule_f317c6cba3f7_15 (f : Key → Fact) :
    evaluate check_f317c6cba3f7_15 f = .opposed ↔ Opposed check_f317c6cba3f7_15 f :=
  opposed_iff _ _
example : probes check_f317c6cba3f7_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第十五条（节选）　进行房屋装饰装修的，应当按照规定告知物业服务企业或者其他管理人。
条件义务
-/
def check_46296775661d_15 : Clause := .duty "进行房屋装饰装修的" "" "按照规定告知物业服务企业或者其他管理人"
theorem rule_46296775661d_15 (f : Key → Fact) :
    evaluate check_46296775661d_15 f = .opposed ↔ Opposed check_46296775661d_15 f :=
  opposed_iff _ _
example : probes check_46296775661d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第十六条（节选）　房屋及其附属设施发生蚁害的，县（市）、区房屋使用安全管理部门应当指导房屋使用安全责任人及时进行灭治。
条件义务
-/
def check_46296775661d_16 : Clause := .duty "房屋及其附属设施发生蚁害的" "县（市）、区房屋使用安全管理部门" "指导房屋使用安全责任人及时进行灭治"
theorem rule_46296775661d_16 (f : Key → Fact) :
    evaluate check_46296775661d_16 f = .opposed ↔ Opposed check_46296775661d_16 f :=
  opposed_iff _ _
example : probes check_46296775661d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第二十七条（节选）　危险房屋治理需要改变房屋原有面积、高度和结构布局的，应当依法办理有关审批手续。
条件义务
-/
def check_46296775661d_27 : Clause := .duty "危险房屋治理需要改变房屋原有面积、高度和结构布局的" "" "依法办理有关审批手续"
theorem rule_46296775661d_27 (f : Key → Fact) :
    evaluate check_46296775661d_27 f = .opposed ↔ Opposed check_46296775661d_27 f :=
  opposed_iff _ _
example : probes check_46296775661d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第三十三条（节选）　因应急抢险损害相邻建（构）筑物和有关设施的，县（市）、区人民政府应当组织修复或者给予补偿。
条件义务
-/
def check_46296775661d_33 : Clause := .duty "因应急抢险损害相邻建（构）筑物和有关设施的" "县（市）、区人民政府" "组织修复或者给予补偿"
theorem rule_46296775661d_33 (f : Key → Fact) :
    evaluate check_46296775661d_33 f = .opposed ↔ Opposed check_46296775661d_33 f :=
  opposed_iff _ _
example : probes check_46296775661d_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第三十六条（节选）　危险房屋危及公共安全的，应当及时向县（市）、区人民政府及其房屋使用安全管理部门报告。
条件义务
-/
def check_46296775661d_36 : Clause := .duty "危险房屋危及公共安全的" "" "及时向县（市）、区人民政府及其房屋使用安全管理部门报告"
theorem rule_46296775661d_36 (f : Key → Fact) :
    evaluate check_46296775661d_36 f = .opposed ↔ Opposed check_46296775661d_36 f :=
  opposed_iff _ _
example : probes check_46296775661d_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第八条（节选）　市、县（市、区）人民政府应当保证教育督导机构开展教育督导工作所需经费，并提供必要的工作条件。
并列义务
-/
def check_e4da6c259e93_8 : Clause := .both "市、县（市、区）人民政府" "保证教育督导机构开展教育督导工作所需经费" "提供必要的工作条件"
theorem rule_e4da6c259e93_8 (f : Key → Fact) :
    evaluate check_e4da6c259e93_8 f = .opposed ↔ Opposed check_e4da6c259e93_8 f :=
  opposed_iff _ _
example : probes check_e4da6c259e93_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第十二条（节选）　机动车维修经营者合并、分立、停业、歇业或者变更名称、作业场地、经营范围的，应当到原许可机关办理变更或者注销手续。
条件义务
-/
def check_cb80a7714523_12 : Clause := .duty "机动车维修经营者合并、分立、停业、歇业或者变更名称、作业场地、经营范围的" "" "到原许可机关办理变更或者注销手续"
theorem rule_cb80a7714523_12 (f : Key → Fact) :
    evaluate check_cb80a7714523_12 f = .opposed ↔ Opposed check_cb80a7714523_12 f :=
  opposed_iff _ _
example : probes check_cb80a7714523_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第十三条（节选）　市、县（市）人民政府应当组织气象主管机构和行业主管部门依法确定气象灾害防御重点单位名录，并向社会公布。
并列义务
-/
def check_9eb365395497_13 : Clause := .both "市、县（市）人民政府" "组织气象主管机构和行业主管部门依法确定气象灾害防御重点单位名录" "向社会公布"
theorem rule_9eb365395497_13 (f : Key → Fact) :
    evaluate check_9eb365395497_13 f = .opposed ↔ Opposed check_9eb365395497_13 f :=
  opposed_iff _ _
example : probes check_9eb365395497_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第十八条（节选）　多家企业合用同一建筑物的，应当确定专门人员对共用的疏散通道、安全出口、建筑消防设施和消防车通道等进行统一管理。
条件义务
-/
def check_7c90de807578_18 : Clause := .duty "多家企业合用同一建筑物的" "" "确定专门人员对共用的疏散通道、安全出口、建筑消防设施和消防车通道等进行统一管理"
theorem rule_7c90de807578_18 (f : Key → Fact) :
    evaluate check_7c90de807578_18 f = .opposed ↔ Opposed check_7c90de807578_18 f :=
  opposed_iff _ _
example : probes check_7c90de807578_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第十九条（节选）　设置安全防护网的，应当留有消防应急逃生窗口。
条件义务
-/
def check_7c90de807578_19 : Clause := .duty "设置安全防护网的" "" "留有消防应急逃生窗口"
theorem rule_7c90de807578_19 (f : Key → Fact) :
    evaluate check_7c90de807578_19 f = .opposed ↔ Opposed check_7c90de807578_19 f :=
  opposed_iff _ _
example : probes check_7c90de807578_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第二十六条（节选）　志愿消防队员所在单位应当支持志愿消防队员参加火灾扑救，并对作出突出贡献的志愿消防队员给予适当奖励。
并列义务
-/
def check_7c90de807578_26 : Clause := .both "志愿消防队员所在单位" "支持志愿消防队员参加火灾扑救" "对作出突出贡献的志愿消防队员给予适当奖励"
theorem rule_7c90de807578_26 (f : Key → Fact) :
    evaluate check_7c90de807578_26 f = .opposed ↔ Opposed check_7c90de807578_26 f :=
  opposed_iff _ _
example : probes check_7c90de807578_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第十八条（节选）　因湿地保护和管理致使相关权利人的合法权益受到损害的，应当依法给予补偿。
条件义务
-/
def check_2f7b9219ebfa_18 : Clause := .duty "因湿地保护和管理致使相关权利人的合法权益受到损害的" "" "依法给予补偿"
theorem rule_2f7b9219ebfa_18 (f : Key → Fact) :
    evaluate check_2f7b9219ebfa_18 f = .opposed ↔ Opposed check_2f7b9219ebfa_18 f :=
  opposed_iff _ _
example : probes check_2f7b9219ebfa_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第三十八条（节选）　业主、业主委员会对公示内容提出异议的，物业服务人应当及时答复。
条件义务
-/
def check_b41c2e8766ba_38 : Clause := .duty "业主、业主委员会对公示内容提出异议的" "物业服务人" "及时答复"
theorem rule_b41c2e8766ba_38 (f : Key → Fact) :
    evaluate check_b41c2e8766ba_38 f = .opposed ↔ Opposed check_b41c2e8766ba_38 f :=
  opposed_iff _ _
example : probes check_b41c2e8766ba_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第四十七条（节选）　确需改变的，应当经业主共同决定并依法办理相关审批手续。
条件义务
-/
def check_b41c2e8766ba_47 : Clause := .duty "确需改变的" "" "经业主共同决定并依法办理相关审批手续"
theorem rule_b41c2e8766ba_47 (f : Key → Fact) :
    evaluate check_b41c2e8766ba_47 f = .opposed ↔ Opposed check_b41c2e8766ba_47 f :=
  opposed_iff _ _
example : probes check_b41c2e8766ba_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第六十一条（节选）　属于其他部门和单位职责的，应当及时转交有关部门和单位并告知举报人。
条件义务
-/
def check_b41c2e8766ba_61 : Clause := .duty "属于其他部门和单位职责的" "" "及时转交有关部门和单位并告知举报人"
theorem rule_b41c2e8766ba_61 (f : Key → Fact) :
    evaluate check_b41c2e8766ba_61 f = .opposed ↔ Opposed check_b41c2e8766ba_61 f :=
  opposed_iff _ _
example : probes check_b41c2e8766ba_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第二十三条（节选）　村民委员会应当组织村民制定护林公约，并督促落实。
并列义务
-/
def check_ffd240a1b87f_23 : Clause := .both "村民委员会" "组织村民制定护林公约" "督促落实"
theorem rule_ffd240a1b87f_23 (f : Key → Fact) :
    evaluate check_ffd240a1b87f_23 f = .opposed ↔ Opposed check_ffd240a1b87f_23 f :=
  opposed_iff _ _
example : probes check_ffd240a1b87f_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第二十八条（节选）　确需占用、征收、征用林地的，应当依法办理批准手续。
条件义务
-/
def check_ffd240a1b87f_28 : Clause := .duty "确需占用、征收、征用林地的" "" "依法办理批准手续"
theorem rule_ffd240a1b87f_28 (f : Key → Fact) :
    evaluate check_ffd240a1b87f_28 f = .opposed ↔ Opposed check_ffd240a1b87f_28 f :=
  opposed_iff _ _
example : probes check_ffd240a1b87f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第三十条（节选）　采伐生态林林木的，应当按照《中华人民共和国森林法》和《中华人民共和国森林法实施条例》规定的条件和程序办理林木采伐许可证。
条件义务
-/
def check_ffd240a1b87f_30 : Clause := .duty "采伐生态林林木的" "" "按照《中华人民共和国森林法》和《中华人民共和国森林法实施条例》规定的条件和程序办理林木采伐许可证"
theorem rule_ffd240a1b87f_30 (f : Key → Fact) :
    evaluate check_ffd240a1b87f_30 f = .opposed ↔ Opposed check_ffd240a1b87f_30 f :=
  opposed_iff _ _
example : probes check_ffd240a1b87f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第二十条（节选）　急救伤病员可能存在生命危险的，急救人员应当提前通知接诊的医疗机构做好抢救准备。
条件义务
-/
def check_1fed1a9eb02e_20 : Clause := .duty "急救伤病员可能存在生命危险的" "急救人员" "提前通知接诊的医疗机构做好抢救准备"
theorem rule_1fed1a9eb02e_20 (f : Key → Fact) :
    evaluate check_1fed1a9eb02e_20 f = .opposed ↔ Opposed check_1fed1a9eb02e_20 f :=
  opposed_iff _ _
example : probes check_1fed1a9eb02e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第三十五条（节选）　市、县（市）、区人民政府应当保证科普经费的投入，并列入同级财政预算。
并列义务
-/
def check_0ed205d25778_35 : Clause := .both "市、县（市）、区人民政府" "保证科普经费的投入" "列入同级财政预算"
theorem rule_0ed205d25778_35 (f : Key → Fact) :
    evaluate check_0ed205d25778_35 f = .opposed ↔ Opposed check_0ed205d25778_35 f :=
  opposed_iff _ _
example : probes check_0ed205d25778_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第十五条（节选）　经批准取用地热水、矿泉水的，应当与自来水分设管道供水。
条件义务
-/
def check_93431f97273a_15 : Clause := .duty "经批准取用地热水、矿泉水的" "" "与自来水分设管道供水"
theorem rule_93431f97273a_15 (f : Key → Fact) :
    evaluate check_93431f97273a_15 f = .opposed ↔ Opposed check_93431f97273a_15 f :=
  opposed_iff _ _
example : probes check_93431f97273a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第三十条（节选）　具有二个以上（含二个）洗车位的，应当建立循环用水系统。
条件义务
-/
def check_93431f97273a_30 : Clause := .duty "具有二个以上（含二个）洗车位的" "" "建立循环用水系统"
theorem rule_93431f97273a_30 (f : Key → Fact) :
    evaluate check_93431f97273a_30 f = .opposed ↔ Opposed check_93431f97273a_30 f :=
  opposed_iff _ _
example : probes check_93431f97273a_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第三十七条（节选）　发现供水、用水设施损坏造成跑、冒、滴、漏的，应当及时维修。
条件义务
-/
def check_93431f97273a_37 : Clause := .duty "发现供水、用水设施损坏造成跑、冒、滴、漏的" "" "及时维修"
theorem rule_93431f97273a_37 (f : Key → Fact) :
    evaluate check_93431f97273a_37 f = .opposed ↔ Opposed check_93431f97273a_37 f :=
  opposed_iff _ _
example : probes check_93431f97273a_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文节选
第十四条（节选）　举报经查证属实的，应当给予举报人奖励。
条件义务
-/
def check_655318b15074_14 : Clause := .duty "举报经查证属实的" "" "给予举报人奖励"
theorem rule_655318b15074_14 (f : Key → Fact) :
    evaluate check_655318b15074_14 f = .opposed ↔ Opposed check_655318b15074_14 f :=
  opposed_iff _ _
example : probes check_655318b15074_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第十四条（节选）　在郑韩故城遗址保护规划区域内尚未进行考古调查、勘探的地方进行工程建设的，建设单位应当事先报请新郑市文物行政部门组织从事考古调查、勘探的单位在工程项目范围内及其取土区进行考古调查、勘探。
条件义务
-/
def check_bfe2488d6c84_14 : Clause := .duty "在郑韩故城遗址保护规划区域内尚未进行考古调查、勘探的地方进行工程建设的" "建设单位" "事先报请新郑市文物行政部门组织从事考古调查、勘探的单位在工程项目范围内及其取土区进行考古调查、勘探"
theorem rule_bfe2488d6c84_14 (f : Key → Fact) :
    evaluate check_bfe2488d6c84_14 f = .opposed ↔ Opposed check_bfe2488d6c84_14 f :=
  opposed_iff _ _
example : probes check_bfe2488d6c84_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第十一条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_7acf1d803c0b_11 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_7acf1d803c0b_11 (f : Key → Fact) :
    evaluate check_7acf1d803c0b_11 f = .opposed ↔ Opposed check_7acf1d803c0b_11 f :=
  opposed_iff _ _
example : probes check_7acf1d803c0b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第三十二条（节选）　对违反《中华人民共和国集会游行示威法》和本规定的，集会、游行、示威负责人或者直接责任人员应当承担法律责任。
条件义务
-/
def check_7acf1d803c0b_32 : Clause := .duty "对违反《中华人民共和国集会游行示威法》和本规定的" "集会、游行、示威负责人或者直接责任人员" "承担法律责任"
theorem rule_7acf1d803c0b_32 (f : Key → Fact) :
    evaluate check_7acf1d803c0b_32 f = .opposed ↔ Opposed check_7acf1d803c0b_32 f :=
  opposed_iff _ _
example : probes check_7acf1d803c0b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第二十一条（节选）　信息调整的，应当及时更新。
条件义务
-/
def check_a143e5bd4fff_21 : Clause := .duty "信息调整的" "" "及时更新"
theorem rule_a143e5bd4fff_21 (f : Key → Fact) :
    evaluate check_a143e5bd4fff_21 f = .opposed ↔ Opposed check_a143e5bd4fff_21 f :=
  opposed_iff _ _
example : probes check_a143e5bd4fff_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
