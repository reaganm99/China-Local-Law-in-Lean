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

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第九条（节选）　确需变更或者调整的，应当报原审批机关批准。
条件义务
-/
def check_af72032b615f_9 : Clause := .duty "确需变更或者调整的" "" "报原审批机关批准"
theorem rule_af72032b615f_9 (f : Key → Fact) :
    evaluate check_af72032b615f_9 f = .opposed ↔ Opposed check_af72032b615f_9 f :=
  opposed_iff _ _
example : probes check_af72032b615f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第十一条（节选）　市人民政府应当组织净月区管委会、二道区人民政府、双阳区人民政府和市人民政府有关部门对规划控制区内的规划建设进行衔接，并对污染源、林业有害生物灾害、水土流失等隐患的排查、治理实行联防联控。
并列义务
-/
def check_af72032b615f_11 : Clause := .both "市人民政府" "组织净月区管委会、二道区人民政府、双阳区人民政府和市人民政府有关部门对规划控制区内的规划建设进行衔接" "对污染源、林业有害生物灾害、水土流失等隐患的排查、治理实行联防联控"
theorem rule_af72032b615f_11 (f : Key → Fact) :
    evaluate check_af72032b615f_11 f = .opposed ↔ Opposed check_af72032b615f_11 f :=
  opposed_iff _ _
example : probes check_af72032b615f_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第十二条（节选）　确需临时改变的，应当在建设完成后恢复原状。
条件义务
-/
def check_af72032b615f_12 : Clause := .duty "确需临时改变的" "" "在建设完成后恢复原状"
theorem rule_af72032b615f_12 (f : Key → Fact) :
    evaluate check_af72032b615f_12 f = .opposed ↔ Opposed check_af72032b615f_12 f :=
  opposed_iff _ _
example : probes check_af72032b615f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第十五条（节选）　对外贸易经营者进口货物或者接受委托从事来料加工、进料加工进口有关原材料、零部件涉及专利权的，应当要求对方提供该专利权有效并且合法拥有或者合法被许可实施的相关证明。
条件义务
-/
def check_d78400280e99_15 : Clause := .duty "对外贸易经营者进口货物或者接受委托从事来料加工、进料加工进口有关原材料、零部件涉及专利权的" "" "要求对方提供该专利权有效并且合法拥有或者合法被许可实施的相关证明"
theorem rule_d78400280e99_15 (f : Key → Fact) :
    evaluate check_d78400280e99_15 f = .opposed ↔ Opposed check_d78400280e99_15 f :=
  opposed_iff _ _
example : probes check_d78400280e99_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第十六条（节选）　对外贸易经营者出口货物涉及新技术新发明的和出口技术设备的，应当就所涉技术领域检索进口方所在国家和地区的专利文献。
条件义务
-/
def check_d78400280e99_16 : Clause := .duty "对外贸易经营者出口货物涉及新技术新发明的和出口技术设备的" "" "就所涉技术领域检索进口方所在国家和地区的专利文献"
theorem rule_d78400280e99_16 (f : Key → Fact) :
    evaluate check_d78400280e99_16 f = .opposed ↔ Opposed check_d78400280e99_16 f :=
  opposed_iff _ _
example : probes check_d78400280e99_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第十四条（节选）　因病或者其他特殊原因不能出席会议的，应当在会议举行前通过常务委员会办事机构向常务委员会主任书面请假。
条件义务
-/
def check_9873515ea450_14 : Clause := .duty "因病或者其他特殊原因不能出席会议的" "" "在会议举行前通过常务委员会办事机构向常务委员会主任书面请假"
theorem rule_9873515ea450_14 (f : Key → Fact) :
    evaluate check_9873515ea450_14 f = .opposed ↔ Opposed check_9873515ea450_14 f :=
  opposed_iff _ _
example : probes check_9873515ea450_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第二十一条（节选）　因病或者特殊原因不能出席的，应当向大会秘书处书面请假。
条件义务
-/
def check_ba56b5dabdff_21 : Clause := .duty "因病或者特殊原因不能出席的" "" "向大会秘书处书面请假"
theorem rule_ba56b5dabdff_21 (f : Key → Fact) :
    evaluate check_ba56b5dabdff_21 f = .opposed ↔ Opposed check_ba56b5dabdff_21 f :=
  opposed_iff _ _
example : probes check_ba56b5dabdff_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第六十六条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_ba56b5dabdff_66 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_ba56b5dabdff_66 (f : Key → Fact) :
    evaluate check_ba56b5dabdff_66 f = .opposed ↔ Opposed check_ba56b5dabdff_66 f :=
  opposed_iff _ _
example : probes check_ba56b5dabdff_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第十条（节选）　行政机关及其执法人员当场向企业收缴罚款的，应当出示行政执法证件和出具省财政部门统一印制的罚款票据。
条件义务
-/
def check_b9d7096a1780_10 : Clause := .duty "行政机关及其执法人员当场向企业收缴罚款的" "" "出示行政执法证件和出具省财政部门统一印制的罚款票据"
theorem rule_b9d7096a1780_10 (f : Key → Fact) :
    evaluate check_b9d7096a1780_10 f = .opposed ↔ Opposed check_b9d7096a1780_10 f :=
  opposed_iff _ _
example : probes check_b9d7096a1780_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第十一条（节选）　因建设工程临时占用河道用地的，占用单位应当向伊通河管理机构提交恢复原状保证书。
条件义务
-/
def check_e9fe6c53d35b_11 : Clause := .duty "因建设工程临时占用河道用地的" "占用单位" "向伊通河管理机构提交恢复原状保证书"
theorem rule_e9fe6c53d35b_11 (f : Key → Fact) :
    evaluate check_e9fe6c53d35b_11 f = .opposed ↔ Opposed check_e9fe6c53d35b_11 f :=
  opposed_iff _ _
example : probes check_e9fe6c53d35b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第十七条（节选）　单位合并、分立存在欠缴住房公积金情况的，应当为职工补缴。
条件义务
-/
def check_d5befb561a8b_17 : Clause := .duty "单位合并、分立存在欠缴住房公积金情况的" "" "为职工补缴"
theorem rule_d5befb561a8b_17 (f : Key → Fact) :
    evaluate check_d5befb561a8b_17 f = .opposed ↔ Opposed check_d5befb561a8b_17 f :=
  opposed_iff _ _
example : probes check_d5befb561a8b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第二十九条（节选）　职工提前偿还全部或者部分住房公积金贷款本息的，不得收取违约金。
条件禁止
-/
def check_d5befb561a8b_29 : Clause := .ban "职工提前偿还全部或者部分住房公积金贷款本息的" "" "收取违约金"
theorem rule_d5befb561a8b_29 (f : Key → Fact) :
    evaluate check_d5befb561a8b_29 f = .opposed ↔ Opposed check_d5befb561a8b_29 f :=
  opposed_iff _ _
example : probes check_d5befb561a8b_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第三十六条（节选）　单位欠缴住房公积金的，应当按照单位或者职工提供的相关证明材料确定补缴的住房公积金数额。
条件义务
-/
def check_d5befb561a8b_36 : Clause := .duty "单位欠缴住房公积金的" "" "按照单位或者职工提供的相关证明材料确定补缴的住房公积金数额"
theorem rule_d5befb561a8b_36 (f : Key → Fact) :
    evaluate check_d5befb561a8b_36 f = .opposed ↔ Opposed check_d5befb561a8b_36 f :=
  opposed_iff _ _
example : probes check_d5befb561a8b_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第十四条（节选）　城市公共供水管网正常压力不能满足用户用水需要的，应当由建设单位投资建设相应的二次供水设施。
条件义务
-/
def check_7b8391d0e3f8_14 : Clause := .duty "城市公共供水管网正常压力不能满足用户用水需要的" "" "由建设单位投资建设相应的二次供水设施"
theorem rule_7b8391d0e3f8_14 (f : Key → Fact) :
    evaluate check_7b8391d0e3f8_14 f = .opposed ↔ Opposed check_7b8391d0e3f8_14 f :=
  opposed_iff _ _
example : probes check_7b8391d0e3f8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第四十一条（节选）　用户改变用水类别、扩大用水范围、变更户名、停止（含暂停）或者恢复用水的，应当到城市供水企业办理有关手续。
条件义务
-/
def check_7b8391d0e3f8_41 : Clause := .duty "用户改变用水类别、扩大用水范围、变更户名、停止（含暂停）或者恢复用水的" "" "到城市供水企业办理有关手续"
theorem rule_7b8391d0e3f8_41 (f : Key → Fact) :
    evaluate check_7b8391d0e3f8_41 f = .opposed ↔ Opposed check_7b8391d0e3f8_41 f :=
  opposed_iff _ _
example : probes check_7b8391d0e3f8_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第四十六条（节选）　用户未按照合同约定交纳水费的，城市供水企业应当予以催告。
条件义务
-/
def check_7b8391d0e3f8_46 : Clause := .duty "用户未按照合同约定交纳水费的" "城市供水企业" "予以催告"
theorem rule_7b8391d0e3f8_46 (f : Key → Fact) :
    evaluate check_7b8391d0e3f8_46 f = .opposed ↔ Opposed check_7b8391d0e3f8_46 f :=
  opposed_iff _ _
example : probes check_7b8391d0e3f8_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第十二条（节选）　市、县（市）区人民政府应当推动政府性融资担保机构扩大中小企业融资担保业务规模，并保持较低的费率水平。
并列义务
-/
def check_4fb0b796d6ac_12 : Clause := .both "市、县（市）区人民政府" "推动政府性融资担保机构扩大中小企业融资担保业务规模" "保持较低的费率水平"
theorem rule_4fb0b796d6ac_12 (f : Key → Fact) :
    evaluate check_4fb0b796d6ac_12 f = .opposed ↔ Opposed check_4fb0b796d6ac_12 f :=
  opposed_iff _ _
example : probes check_4fb0b796d6ac_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第三十条（节选）　市、县（市）区人民政府及其有关部门应当对中小企业到境外投资、产品和服务出口提供法律咨询、知识产权保护、技术性贸易措施、产品认证、商标注册、营销机构建立等方面的指导和帮助，并为其在用汇、人员出入境等方面提供便利。
并列义务
-/
def check_4fb0b796d6ac_30 : Clause := .both "市、县（市）区人民政府及其有关部门" "对中小企业到境外投资、产品和服务出口提供法律咨询、知识产权保护、技术性贸易措施、产品认证、商标注册、营销机构建立等方面的指导和帮助" "为其在用汇、人员出入境等方面提供便利"
theorem rule_4fb0b796d6ac_30 (f : Key → Fact) :
    evaluate check_4fb0b796d6ac_30 f = .opposed ↔ Opposed check_4fb0b796d6ac_30 f :=
  opposed_iff _ _
example : probes check_4fb0b796d6ac_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a
原文节选
第二十二条（节选）　在城市轨道交通车站、汽车客运站内进行经营活动的，应当遵守治安管理有关规定。
条件义务
-/
def check_9f34d4ba9c4c_22 : Clause := .duty "在城市轨道交通车站、汽车客运站内进行经营活动的" "" "遵守治安管理有关规定"
theorem rule_9f34d4ba9c4c_22 (f : Key → Fact) :
    evaluate check_9f34d4ba9c4c_22 f = .opposed ↔ Opposed check_9f34d4ba9c4c_22 f :=
  opposed_iff _ _
example : probes check_9f34d4ba9c4c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a
原文节选
第三十三条（节选）　交通运输等部门在行业监管中发现有涉嫌违反治安管理行为或者涉嫌犯罪行为的，应当依法移送公安机关处理。
条件义务
-/
def check_9f34d4ba9c4c_33 : Clause := .duty "交通运输等部门在行业监管中发现有涉嫌违反治安管理行为或者涉嫌犯罪行为的" "" "依法移送公安机关处理"
theorem rule_9f34d4ba9c4c_33 (f : Key → Fact) :
    evaluate check_9f34d4ba9c4c_33 f = .opposed ↔ Opposed check_9f34d4ba9c4c_33 f :=
  opposed_iff _ _
example : probes check_9f34d4ba9c4c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第十九条（节选）　不符合规定设置的，应当改建。
条件义务
-/
def check_5dd8178d2b35_19 : Clause := .duty "不符合规定设置的" "" "改建"
theorem rule_5dd8178d2b35_19 (f : Key → Fact) :
    evaluate check_5dd8178d2b35_19 f = .opposed ↔ Opposed check_5dd8178d2b35_19 f :=
  opposed_iff _ _
example : probes check_5dd8178d2b35_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第二十二条（节选）　对公园环境、设施造成损坏的，应当予以赔偿。
条件义务
-/
def check_5dd8178d2b35_22 : Clause := .duty "对公园环境、设施造成损坏的" "" "予以赔偿"
theorem rule_5dd8178d2b35_22 (f : Key → Fact) :
    evaluate check_5dd8178d2b35_22 f = .opposed ↔ Opposed check_5dd8178d2b35_22 f :=
  opposed_iff _ _
example : probes check_5dd8178d2b35_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第三十六条（节选）　发生重大自然灾害等突发公共事件需要进入公园避险的，园林绿化主管部门应当按照应急预案及时开放应急避难场所。
条件义务
-/
def check_5dd8178d2b35_36 : Clause := .duty "发生重大自然灾害等突发公共事件需要进入公园避险的" "园林绿化主管部门" "按照应急预案及时开放应急避难场所"
theorem rule_5dd8178d2b35_36 (f : Key → Fact) :
    evaluate check_5dd8178d2b35_36 f = .opposed ↔ Opposed check_5dd8178d2b35_36 f :=
  opposed_iff _ _
example : probes check_5dd8178d2b35_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第九条（节选）　有关部门应当及时处理投诉、举报，并将处理结果告知投诉人、举报人。
并列义务
-/
def check_f608e370159b_9 : Clause := .both "有关部门" "及时处理投诉、举报" "将处理结果告知投诉人、举报人"
theorem rule_f608e370159b_9 (f : Key → Fact) :
    evaluate check_f608e370159b_9 f = .opposed ↔ Opposed check_f608e370159b_9 f :=
  opposed_iff _ _
example : probes check_f608e370159b_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第二十七条（节选）　其他单位和个人发现犬只染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_f608e370159b_27 : Clause := .duty "其他单位和个人发现犬只染疫或者疑似染疫的" "" "及时报告"
theorem rule_f608e370159b_27 (f : Key → Fact) :
    evaluate check_f608e370159b_27 f = .opposed ↔ Opposed check_f608e370159b_27 f :=
  opposed_iff _ _
example : probes check_f608e370159b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第三十七条（节选）　从事犬只诊疗、美容、寄养、训练等经营活动的，应当符合有关法律、法规的规定。
条件义务
-/
def check_f608e370159b_37 : Clause := .duty "从事犬只诊疗、美容、寄养、训练等经营活动的" "" "符合有关法律、法规的规定"
theorem rule_f608e370159b_37 (f : Key → Fact) :
    evaluate check_f608e370159b_37 f = .opposed ↔ Opposed check_f608e370159b_37 f :=
  opposed_iff _ _
example : probes check_f608e370159b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第十六条（节选）　已建住宅区无养老服务设施或者现有养老服务设施未达到规划和建设标准要求的，县（市）区人民政府应当通过就近新建、改建、购置、置换、租赁等方式配置。
条件义务
-/
def check_1f7058b70cb9_16 : Clause := .duty "已建住宅区无养老服务设施或者现有养老服务设施未达到规划和建设标准要求的" "县（市）区人民政府" "通过就近新建、改建、购置、置换、租赁等方式配置"
theorem rule_1f7058b70cb9_16 (f : Key → Fact) :
    evaluate check_1f7058b70cb9_16 f = .opposed ↔ Opposed check_1f7058b70cb9_16 f :=
  opposed_iff _ _
example : probes check_1f7058b70cb9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第二十七条（节选）　不符合工程建设标准的，县（市）区人民政府应当制定改造计划或者将其纳入老旧小区改造计划并组织实施。
条件义务
-/
def check_1f7058b70cb9_27 : Clause := .duty "不符合工程建设标准的" "县（市）区人民政府" "制定改造计划或者将其纳入老旧小区改造计划并组织实施"
theorem rule_1f7058b70cb9_27 (f : Key → Fact) :
    evaluate check_1f7058b70cb9_27 f = .opposed ↔ Opposed check_1f7058b70cb9_27 f :=
  opposed_iff _ _
example : probes check_1f7058b70cb9_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第四十四条（节选）　养老机构发现入住的老年人为疑似精神障碍患者的，应当依照精神卫生相关法律、法规的规定处理。
条件义务
-/
def check_1f7058b70cb9_44 : Clause := .duty "养老机构发现入住的老年人为疑似精神障碍患者的" "" "依照精神卫生相关法律、法规的规定处理"
theorem rule_1f7058b70cb9_44 (f : Key → Fact) :
    evaluate check_1f7058b70cb9_44 f = .opposed ↔ Opposed check_1f7058b70cb9_44 f :=
  opposed_iff _ _
example : probes check_1f7058b70cb9_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第六十二条（节选）　相关部门应当对养老服务志愿者进行专业培训，并提供相关便利。
并列义务
-/
def check_1f7058b70cb9_62 : Clause := .both "相关部门" "对养老服务志愿者进行专业培训" "提供相关便利"
theorem rule_1f7058b70cb9_62 (f : Key → Fact) :
    evaluate check_1f7058b70cb9_62 f = .opposed ↔ Opposed check_1f7058b70cb9_62 f :=
  opposed_iff _ _
example : probes check_1f7058b70cb9_62 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第六十六条（节选）　市、县（市）区人民政府应当设立养老服务专项资金，并根据经济发展水平和老年人服务需求逐步增加对养老服务的投入。
并列义务
-/
def check_1f7058b70cb9_66 : Clause := .both "市、县（市）区人民政府" "设立养老服务专项资金" "根据经济发展水平和老年人服务需求逐步增加对养老服务的投入"
theorem rule_1f7058b70cb9_66 (f : Key → Fact) :
    evaluate check_1f7058b70cb9_66 f = .opposed ↔ Opposed check_1f7058b70cb9_66 f :=
  opposed_iff _ _
example : probes check_1f7058b70cb9_66 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第四条（节选）　村民委员会应当组织制定和完善农村环境治理方面的村规民约，并组织村民开展农村环境治理工作。
并列义务
-/
def check_b66879de6dcf_4 : Clause := .both "村民委员会" "组织制定和完善农村环境治理方面的村规民约" "组织村民开展农村环境治理工作"
theorem rule_b66879de6dcf_4 (f : Key → Fact) :
    evaluate check_b66879de6dcf_4 f = .opposed ↔ Opposed check_b66879de6dcf_4 f :=
  opposed_iff _ _
example : probes check_b66879de6dcf_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第十八条（节选）　市、县（市）区生态环境、农业农村、林业和园林、水务等部门应当按照职责对农村环境质量和污染源进行动态监测，并定期向社会公开监测信息。
并列义务
-/
def check_b66879de6dcf_18 : Clause := .both "市、县（市）区生态环境、农业农村、林业和园林、水务等部门" "按照职责对农村环境质量和污染源进行动态监测" "定期向社会公开监测信息"
theorem rule_b66879de6dcf_18 (f : Key → Fact) :
    evaluate check_b66879de6dcf_18 f = .opposed ↔ Opposed check_b66879de6dcf_18 f :=
  opposed_iff _ _
example : probes check_b66879de6dcf_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第二十条（节选）　农村环境监督员发现有危害农村环境治理行为的，应当及时向乡(镇)人民政府、街道办事处、村民委员会报告。
条件义务
-/
def check_b66879de6dcf_20 : Clause := .duty "农村环境监督员发现有危害农村环境治理行为的" "" "及时向乡(镇)人民政府、街道办事处、村民委员会报告"
theorem rule_b66879de6dcf_20 (f : Key → Fact) :
    evaluate check_b66879de6dcf_20 f = .opposed ↔ Opposed check_b66879de6dcf_20 f :=
  opposed_iff _ _
example : probes check_b66879de6dcf_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第二十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_3808b0159140_24 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_3808b0159140_24 (f : Key → Fact) :
    evaluate check_3808b0159140_24 f = .opposed ↔ Opposed check_3808b0159140_24 f :=
  opposed_iff _ _
example : probes check_3808b0159140_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第三十条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_3808b0159140_30 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_3808b0159140_30 (f : Key → Fact) :
    evaluate check_3808b0159140_30 f = .opposed ↔ Opposed check_3808b0159140_30 f :=
  opposed_iff _ _
example : probes check_3808b0159140_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第五十四条（节选）　法规部分条文被修改或者废止的，应当公布新的法规文本。
条件义务
-/
def check_3808b0159140_54 : Clause := .duty "法规部分条文被修改或者废止的" "" "公布新的法规文本"
theorem rule_3808b0159140_54 (f : Key → Fact) :
    evaluate check_3808b0159140_54 f = .opposed ↔ Opposed check_3808b0159140_54 f :=
  opposed_iff _ _
example : probes check_3808b0159140_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文节选
第八条（节选）　申请材料不齐全或者不符合规定条件的，畜牧兽医主管部门应当当场告知申请人需补正的内容。
条件义务
-/
def check_05eda03d566b_8 : Clause := .duty "申请材料不齐全或者不符合规定条件的" "畜牧兽医主管部门" "当场告知申请人需补正的内容"
theorem rule_05eda03d566b_8 (f : Key → Fact) :
    evaluate check_05eda03d566b_8 f = .opposed ↔ Opposed check_05eda03d566b_8 f :=
  opposed_iff _ _
example : probes check_05eda03d566b_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文节选
第十条（节选）　动物诊疗机构变更名称或者法定代表人（负责人）的，应当向所在地畜牧兽医主管部门申请办理变更手续。
条件义务
-/
def check_05eda03d566b_10 : Clause := .duty "动物诊疗机构变更名称或者法定代表人（负责人）的" "" "向所在地畜牧兽医主管部门申请办理变更手续"
theorem rule_05eda03d566b_10 (f : Key → Fact) :
    evaluate check_05eda03d566b_10 f = .opposed ↔ Opposed check_05eda03d566b_10 f :=
  opposed_iff _ _
example : probes check_05eda03d566b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文节选
第二十条（节选）　动物诊疗许可证遗失、损毁或者灭失的，应当及时向原发证机关申明、补办。
条件义务
-/
def check_05eda03d566b_20 : Clause := .duty "动物诊疗许可证遗失、损毁或者灭失的" "" "及时向原发证机关申明、补办"
theorem rule_05eda03d566b_20 (f : Key → Fact) :
    evaluate check_05eda03d566b_20 f = .opposed ↔ Opposed check_05eda03d566b_20 f :=
  opposed_iff _ _
example : probes check_05eda03d566b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第三十三条（节选）　历史文化名镇、历史文化名村、传统村落、历史文化街区、历史地段保护范围内历史建筑以外的建（构）筑物涉及维护和修缮活动的，居民应当按照有关保护规划和修缮技术标准进行维护和修缮。
条件义务
-/
def check_f7ea3c4dc2b8_33 : Clause := .duty "历史文化名镇、历史文化名村、传统村落、历史文化街区、历史地段保护范围内历史建筑以外的建（构）筑物涉及维护和修缮活动的" "居民" "按照有关保护规划和修缮技术标准进行维护和修缮"
theorem rule_f7ea3c4dc2b8_33 (f : Key → Fact) :
    evaluate check_f7ea3c4dc2b8_33 f = .opposed ↔ Opposed check_f7ea3c4dc2b8_33 f :=
  opposed_iff _ _
example : probes check_f7ea3c4dc2b8_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第三十六条（节选）　建设施工对历史文化名镇、历史文化名村、传统村落、历史文化街区核心保护范围和历史建筑保护范围内的建（构）筑物可能造成损害的，施工单位或者建设单位应当采取安全防护措施。
条件义务
-/
def check_f7ea3c4dc2b8_36 : Clause := .duty "建设施工对历史文化名镇、历史文化名村、传统村落、历史文化街区核心保护范围和历史建筑保护范围内的建（构）筑物可能造成损害的" "施工单位或者建设单位" "采取安全防护措施"
theorem rule_f7ea3c4dc2b8_36 (f : Key → Fact) :
    evaluate check_f7ea3c4dc2b8_36 f = .opposed ↔ Opposed check_f7ea3c4dc2b8_36 f :=
  opposed_iff _ _
example : probes check_f7ea3c4dc2b8_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第三十七条（节选）　保护责任主体未及时进行维护和修缮治理、不具备维护和修缮治理能力的，所在地县（市）区人民政府应当视情况进行维护和修缮治理。
条件义务
-/
def check_f7ea3c4dc2b8_37 : Clause := .duty "保护责任主体未及时进行维护和修缮治理、不具备维护和修缮治理能力的" "所在地县（市）区人民政府" "视情况进行维护和修缮治理"
theorem rule_f7ea3c4dc2b8_37 (f : Key → Fact) :
    evaluate check_f7ea3c4dc2b8_37 f = .opposed ↔ Opposed check_f7ea3c4dc2b8_37 f :=
  opposed_iff _ _
example : probes check_f7ea3c4dc2b8_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第十七条（节选）　未经社会稳定风险评估或者评估结论为不可实施的，不得作出房屋征收决定。
条件禁止
-/
def check_71d2fef7b361_17 : Clause := .ban "未经社会稳定风险评估或者评估结论为不可实施的" "" "作出房屋征收决定"
theorem rule_71d2fef7b361_17 (f : Key → Fact) :
    evaluate check_71d2fef7b361_17 f = .opposed ↔ Opposed check_71d2fef7b361_17 f :=
  opposed_iff _ _
example : probes check_71d2fef7b361_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第二十五条（节选）　与房屋征收当事人有利害关系的，应当回避。
条件义务
-/
def check_71d2fef7b361_25 : Clause := .duty "与房屋征收当事人有利害关系的" "" "回避"
theorem rule_71d2fef7b361_25 (f : Key → Fact) :
    evaluate check_71d2fef7b361_25 f = .opposed ↔ Opposed check_71d2fef7b361_25 f :=
  opposed_iff _ _
example : probes check_71d2fef7b361_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第三十条（节选）　被征收人选择房屋产权调换的，市、县（市）区人民政府应当提供房屋征收范围内或者就近地段用于产权调换的房屋。
条件义务
-/
def check_71d2fef7b361_30 : Clause := .duty "被征收人选择房屋产权调换的" "市、县（市）区人民政府" "提供房屋征收范围内或者就近地段用于产权调换的房屋"
theorem rule_71d2fef7b361_30 (f : Key → Fact) :
    evaluate check_71d2fef7b361_30 f = .opposed ↔ Opposed check_71d2fef7b361_30 f :=
  opposed_iff _ _
example : probes check_71d2fef7b361_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文节选
第十一条（节选）　设计单位应当按照抗震设防要求和工程建设强制性标准进行抗震设计，并对抗震设计的质量以及出具的施工图设计文件的准确性负责。
并列义务
-/
def check_2a6b89065aaa_11 : Clause := .both "设计单位" "按照抗震设防要求和工程建设强制性标准进行抗震设计" "对抗震设计的质量以及出具的施工图设计文件的准确性负责"
theorem rule_2a6b89065aaa_11 (f : Key → Fact) :
    evaluate check_2a6b89065aaa_11 f = .opposed ↔ Opposed check_2a6b89065aaa_11 f :=
  opposed_iff _ _
example : probes check_2a6b89065aaa_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第三十二条（节选）　以出让方式获得国有土地使用权的建设项目因公共安全、历史、自然文化遗产或者生态环境保护、地质灾害或者国家、省、市重点工程实施等原因确需修改规划条件的，建设单位应当向城乡规划主管部门提出申请。
条件义务
-/
def check_5152916e18a2_32 : Clause := .duty "以出让方式获得国有土地使用权的建设项目因公共安全、历史、自然文化遗产或者生态环境保护、地质灾害或者国家、省、市重点工程实施等原因确需修改规划条件的" "建设单位" "向城乡规划主管部门提出申请"
theorem rule_5152916e18a2_32 (f : Key → Fact) :
    evaluate check_5152916e18a2_32 f = .opposed ↔ Opposed check_5152916e18a2_32 f :=
  opposed_iff _ _
example : probes check_5152916e18a2_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第三十七条（节选）　临时建设影响近期建设规划或者控制性详细规划的实施以及交通、市容、安全等的，城乡规划主管部门不得批准。
条件禁止
-/
def check_5152916e18a2_37 : Clause := .ban "临时建设影响近期建设规划或者控制性详细规划的实施以及交通、市容、安全等的" "城乡规划主管部门" "批准"
theorem rule_5152916e18a2_37 (f : Key → Fact) :
    evaluate check_5152916e18a2_37 f = .opposed ↔ Opposed check_5152916e18a2_37 f :=
  opposed_iff _ _
example : probes check_5152916e18a2_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第四十六条（节选）　新建、扩建、改建建筑物、构筑物毗邻各类规划控制线的，应当按照法律、法规和国家标准、技术规范的规定退让规划控制线。
条件义务
-/
def check_5152916e18a2_46 : Clause := .duty "新建、扩建、改建建筑物、构筑物毗邻各类规划控制线的" "" "按照法律、法规和国家标准、技术规范的规定退让规划控制线"
theorem rule_5152916e18a2_46 (f : Key → Fact) :
    evaluate check_5152916e18a2_46 f = .opposed ↔ Opposed check_5152916e18a2_46 f :=
  opposed_iff _ _
example : probes check_5152916e18a2_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第四十九条（节选）　附着地面建筑进行地下工程建设的，应当随地面建筑一并向城乡规划主管部门申请办理规划许可手续。
条件义务
-/
def check_5152916e18a2_49 : Clause := .duty "附着地面建筑进行地下工程建设的" "" "随地面建筑一并向城乡规划主管部门申请办理规划许可手续"
theorem rule_5152916e18a2_49 (f : Key → Fact) :
    evaluate check_5152916e18a2_49 f = .opposed ↔ Opposed check_5152916e18a2_49 f :=
  opposed_iff _ _
example : probes check_5152916e18a2_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第六条（节选）　热源生产企业、供热经营企业应当建立供热信息系统，并与城市供热监管和服务信息平台对接。
并列义务
-/
def check_50454684dd2d_6 : Clause := .both "热源生产企业、供热经营企业" "建立供热信息系统" "与城市供热监管和服务信息平台对接"
theorem rule_50454684dd2d_6 (f : Key → Fact) :
    evaluate check_50454684dd2d_6 f = .opposed ↔ Opposed check_50454684dd2d_6 f :=
  opposed_iff _ _
example : probes check_50454684dd2d_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第二十六条（节选）　供热经营企业发生名称变更、法定代表人变更、分立、合并等情形的，应当到城市供热主管部门办理供热经营许可证变更手续。
条件义务
-/
def check_50454684dd2d_26 : Clause := .duty "供热经营企业发生名称变更、法定代表人变更、分立、合并等情形的" "" "到城市供热主管部门办理供热经营许可证变更手续"
theorem rule_50454684dd2d_26 (f : Key → Fact) :
    evaluate check_50454684dd2d_26 f = .opposed ↔ Opposed check_50454684dd2d_26 f :=
  opposed_iff _ _
example : probes check_50454684dd2d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第三十一条（节选）　供热经营企业按照市人民政府的决定提前供热或者延期停热的，市、区人民政府应当给予适当补偿。
条件义务
-/
def check_50454684dd2d_31 : Clause := .duty "供热经营企业按照市人民政府的决定提前供热或者延期停热的" "市、区人民政府" "给予适当补偿"
theorem rule_50454684dd2d_31 (f : Key → Fact) :
    evaluate check_50454684dd2d_31 f = .opposed ↔ Opposed check_50454684dd2d_31 f :=
  opposed_iff _ _
example : probes check_50454684dd2d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第三十五条（节选）　居民热用户室内供热温度低于十八摄氏度的，供热经营企业应当退还相应的热费。
条件义务
-/
def check_50454684dd2d_35 : Clause := .duty "居民热用户室内供热温度低于十八摄氏度的" "供热经营企业" "退还相应的热费"
theorem rule_50454684dd2d_35 (f : Key → Fact) :
    evaluate check_50454684dd2d_35 f = .opposed ↔ Opposed check_50454684dd2d_35 f :=
  opposed_iff _ _
example : probes check_50454684dd2d_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第三十六条（节选）　双方对测温结果没有异议的，应当共同签字确认。
条件义务
-/
def check_50454684dd2d_36 : Clause := .duty "双方对测温结果没有异议的" "" "共同签字确认"
theorem rule_50454684dd2d_36 (f : Key → Fact) :
    evaluate check_50454684dd2d_36 f = .opposed ↔ Opposed check_50454684dd2d_36 f :=
  opposed_iff _ _
example : probes check_50454684dd2d_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第三十八条（节选）　供热经营企业提前收取热费的，应当扣除相当于同期银行活期存款利息的钱款。
条件义务
-/
def check_50454684dd2d_38 : Clause := .duty "供热经营企业提前收取热费的" "" "扣除相当于同期银行活期存款利息的钱款"
theorem rule_50454684dd2d_38 (f : Key → Fact) :
    evaluate check_50454684dd2d_38 f = .opposed ↔ Opposed check_50454684dd2d_38 f :=
  opposed_iff _ _
example : probes check_50454684dd2d_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第六条（节选）　法人或者非法人组织委托代理的，应当提交有法定代表人或者负责人签字并加盖公章的授权委托书、受托人的法定身份证明和复印件。
条件义务
-/
def check_264a0976f5e9_6 : Clause := .duty "法人或者非法人组织委托代理的" "" "提交有法定代表人或者负责人签字并加盖公章的授权委托书、受托人的法定身份证明和复印件"
theorem rule_264a0976f5e9_6 (f : Key → Fact) :
    evaluate check_264a0976f5e9_6 f = .opposed ↔ Opposed check_264a0976f5e9_6 f :=
  opposed_iff _ _
example : probes check_264a0976f5e9_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第十八条（节选）　未取得商品房预售许可证明的，不得进行商品房预售。
条件禁止
-/
def check_264a0976f5e9_18 : Clause := .ban "未取得商品房预售许可证明的" "" "进行商品房预售"
theorem rule_264a0976f5e9_18 (f : Key → Fact) :
    evaluate check_264a0976f5e9_18 f = .opposed ↔ Opposed check_264a0976f5e9_18 f :=
  opposed_iff _ _
example : probes check_264a0976f5e9_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第三十五条（节选）　以预购商品房或者在建工程抵押的，房地产交易机构应当将抵押信息记载在楼盘表中。
条件义务
-/
def check_264a0976f5e9_35 : Clause := .duty "以预购商品房或者在建工程抵押的" "房地产交易机构" "将抵押信息记载在楼盘表中"
theorem rule_264a0976f5e9_35 (f : Key → Fact) :
    evaluate check_264a0976f5e9_35 f = .opposed ↔ Opposed check_264a0976f5e9_35 f :=
  opposed_iff _ _
example : probes check_264a0976f5e9_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第十七条（节选）　开发企业应当将房地产开发项目建设过程中的主要事项记录在《房地产开发项目手册》中，并定期送市住房保障和房屋管理主管部门备案。
并列义务
-/
def check_f1305c0c50b3_17 : Clause := .both "开发企业" "将房地产开发项目建设过程中的主要事项记录在《房地产开发项目手册》中" "定期送市住房保障和房屋管理主管部门备案"
theorem rule_f1305c0c50b3_17 (f : Key → Fact) :
    evaluate check_f1305c0c50b3_17 f = .opposed ↔ Opposed check_f1305c0c50b3_17 f :=
  opposed_iff _ _
example : probes check_f1305c0c50b3_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第二十一条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_f1305c0c50b3_21 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_f1305c0c50b3_21 (f : Key → Fact) :
    evaluate check_f1305c0c50b3_21 f = .opposed ↔ Opposed check_f1305c0c50b3_21 f :=
  opposed_iff _ _
example : probes check_f1305c0c50b3_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第十五条（节选）　未按规定易地绿化的，应当按照规定向市园林绿化主管部门缴纳城市易地绿化补偿费。
条件义务
-/
def check_6bf7c35e6774_15 : Clause := .duty "未按规定易地绿化的" "" "按照规定向市园林绿化主管部门缴纳城市易地绿化补偿费"
theorem rule_6bf7c35e6774_15 (f : Key → Fact) :
    evaluate check_6bf7c35e6774_15 f = .opposed ↔ Opposed check_6bf7c35e6774_15 f :=
  opposed_iff _ _
example : probes check_6bf7c35e6774_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第二十七条（节选）　需要临时占用城市绿地设置公益性广告设施的，应当经市园林绿化主管部门同意。
条件义务
-/
def check_6bf7c35e6774_27 : Clause := .duty "需要临时占用城市绿地设置公益性广告设施的" "" "经市园林绿化主管部门同意"
theorem rule_6bf7c35e6774_27 (f : Key → Fact) :
    evaluate check_6bf7c35e6774_27 f = .opposed ↔ Opposed check_6bf7c35e6774_27 f :=
  opposed_iff _ _
example : probes check_6bf7c35e6774_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第十四条（节选）　因基本建设等需要临时用水的，应当到市节约用水管理部门申请临时用水计划指标。
条件义务
-/
def check_fcab172d4a99_14 : Clause := .duty "因基本建设等需要临时用水的" "" "到市节约用水管理部门申请临时用水计划指标"
theorem rule_fcab172d4a99_14 (f : Key → Fact) :
    evaluate check_fcab172d4a99_14 f = .opposed ↔ Opposed check_fcab172d4a99_14 f :=
  opposed_iff _ _
example : probes check_fcab172d4a99_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第二十二条（节选）　重复利用率达不到50%的，不得新增加用水量。
条件禁止
-/
def check_fcab172d4a99_22 : Clause := .ban "重复利用率达不到50%的" "" "新增加用水量"
theorem rule_fcab172d4a99_22 (f : Key → Fact) :
    evaluate check_fcab172d4a99_22 f = .opposed ↔ Opposed check_fcab172d4a99_22 f :=
  opposed_iff _ _
example : probes check_fcab172d4a99_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第十七条（节选）　幼儿园变更许可、登记事项或者终止的，应当依法办理变更或者注销手续。
条件义务
-/
def check_d9106782bc39_17 : Clause := .duty "幼儿园变更许可、登记事项或者终止的" "" "依法办理变更或者注销手续"
theorem rule_d9106782bc39_17 (f : Key → Fact) :
    evaluate check_d9106782bc39_17 f = .opposed ↔ Opposed check_d9106782bc39_17 f :=
  opposed_iff _ _
example : probes check_d9106782bc39_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第二十一条（节选）　儿童有特异体质、特定疾病或者其他生理、心理异常状况的，监护人应当在入园前书面告知幼儿园。
条件义务
-/
def check_d9106782bc39_21 : Clause := .duty "儿童有特异体质、特定疾病或者其他生理、心理异常状况的" "监护人" "在入园前书面告知幼儿园"
theorem rule_d9106782bc39_21 (f : Key → Fact) :
    evaluate check_d9106782bc39_21 f = .opposed ↔ Opposed check_d9106782bc39_21 f :=
  opposed_iff _ _
example : probes check_d9106782bc39_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第五十五条（节选）　依托生产经营单位、社会组织建立的，市、县（市）区人民政府应当给予相应补助。
条件义务
-/
def check_df78ac8642fc_55 : Clause := .duty "依托生产经营单位、社会组织建立的" "市、县（市）区人民政府" "给予相应补助"
theorem rule_df78ac8642fc_55 (f : Key → Fact) :
    evaluate check_df78ac8642fc_55 f = .opposed ↔ Opposed check_df78ac8642fc_55 f :=
  opposed_iff _ _
example : probes check_df78ac8642fc_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第五十六条（节选）　需要组织保护事故现场、保全现场物品的，生产经营单位应当妥善保管有关物证。
条件义务
-/
def check_df78ac8642fc_56 : Clause := .duty "需要组织保护事故现场、保全现场物品的" "生产经营单位" "妥善保管有关物证"
theorem rule_df78ac8642fc_56 (f : Key → Fact) :
    evaluate check_df78ac8642fc_56 f = .opposed ↔ Opposed check_df78ac8642fc_56 f :=
  opposed_iff _ _
example : probes check_df78ac8642fc_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第十四条（节选）　网约车平台公司在本市行政区域内从事网络预约出租汽车经营的，应当取得网络预约出租汽车经营许可。
条件义务
-/
def check_b03e8c085231_14 : Clause := .duty "网约车平台公司在本市行政区域内从事网络预约出租汽车经营的" "" "取得网络预约出租汽车经营许可"
theorem rule_b03e8c085231_14 (f : Key → Fact) :
    evaluate check_b03e8c085231_14 f = .opposed ↔ Opposed check_b03e8c085231_14 f :=
  opposed_iff _ _
example : probes check_b03e8c085231_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第十九条（节选）　车辆所有人为企业的，企业应当与网约车平台公司签订合作协议。
条件义务
-/
def check_b03e8c085231_19 : Clause := .duty "车辆所有人为企业的" "企业" "与网约车平台公司签订合作协议"
theorem rule_b03e8c085231_19 (f : Key → Fact) :
    evaluate check_b03e8c085231_19 f = .opposed ↔ Opposed check_b03e8c085231_19 f :=
  opposed_iff _ _
example : probes check_b03e8c085231_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第五条（节选）　市、县（市）、区人民政府应当将适应本地少数民族特点和需要的经济及各项社会事业列入国民经济和社会发展计划，并根据财力给予适当照顾。
并列义务
-/
def check_0f14257b68c7_5 : Clause := .both "市、县（市）、区人民政府" "将适应本地少数民族特点和需要的经济及各项社会事业列入国民经济和社会发展计划" "根据财力给予适当照顾"
theorem rule_0f14257b68c7_5 (f : Key → Fact) :
    evaluate check_0f14257b68c7_5 f = .opposed ↔ Opposed check_0f14257b68c7_5 f :=
  opposed_iff _ _
example : probes check_0f14257b68c7_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第十八条（节选）　出现破旧、污损的，责任人应当及时修复、粉刷。
条件义务
-/
def check_19bd959a2791_18 : Clause := .duty "出现破旧、污损的" "责任人" "及时修复、粉刷"
theorem rule_19bd959a2791_18 (f : Key → Fact) :
    evaluate check_19bd959a2791_18 f = .opposed ↔ Opposed check_19bd959a2791_18 f :=
  opposed_iff _ _
example : probes check_19bd959a2791_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第二十条（节选）　出现破旧、污损的，责任人应当及时维修、更换、清洗。
条件义务
-/
def check_19bd959a2791_20 : Clause := .duty "出现破旧、污损的" "责任人" "及时维修、更换、清洗"
theorem rule_19bd959a2791_20 (f : Key → Fact) :
    evaluate check_19bd959a2791_20 f = .opposed ↔ Opposed check_19bd959a2791_20 f :=
  opposed_iff _ _
example : probes check_19bd959a2791_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第三十四条（节选）　景观照明设施损坏的，应当及时维修或者更换。
条件义务
-/
def check_19bd959a2791_34 : Clause := .duty "景观照明设施损坏的" "" "及时维修或者更换"
theorem rule_19bd959a2791_34 (f : Key → Fact) :
    evaluate check_19bd959a2791_34 f = .opposed ↔ Opposed check_19bd959a2791_34 f :=
  opposed_iff _ _
example : probes check_19bd959a2791_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第二十四条（节选）　挖掘沥青混凝土路面、水泥混凝土路面的，应当使用路面切割机械切割沟槽边线。
条件义务
-/
def check_232aed0c9b24_24 : Clause := .duty "挖掘沥青混凝土路面、水泥混凝土路面的" "" "使用路面切割机械切割沟槽边线"
theorem rule_232aed0c9b24_24 (f : Key → Fact) :
    evaluate check_232aed0c9b24_24 f = .opposed ↔ Opposed check_232aed0c9b24_24 f :=
  opposed_iff _ _
example : probes check_232aed0c9b24_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第二十七条（节选）　城市地下管线附属设施需要露出地面的，不得影响交通和公共安全。
条件禁止
-/
def check_232aed0c9b24_27 : Clause := .ban "城市地下管线附属设施需要露出地面的" "" "影响交通和公共安全"
theorem rule_232aed0c9b24_27 (f : Key → Fact) :
    evaluate check_232aed0c9b24_27 f = .opposed ↔ Opposed check_232aed0c9b24_27 f :=
  opposed_iff _ _
example : probes check_232aed0c9b24_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第三十四条（节选）　市政设施主管部门应当会同公安交通主管部门建立城市桥梁超载违法监控系统，并纳入公安交通管理综合应用平台。
并列义务
-/
def check_232aed0c9b24_34 : Clause := .both "市政设施主管部门" "会同公安交通主管部门建立城市桥梁超载违法监控系统" "纳入公安交通管理综合应用平台"
theorem rule_232aed0c9b24_34 (f : Key → Fact) :
    evaluate check_232aed0c9b24_34 f = .opposed ↔ Opposed check_232aed0c9b24_34 f :=
  opposed_iff _ _
example : probes check_232aed0c9b24_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第三十六条（节选）　需要临时占用城市桥涵及其净空施工作业的，应当经市政设施主管部门同意。
条件义务
-/
def check_232aed0c9b24_36 : Clause := .duty "需要临时占用城市桥涵及其净空施工作业的" "" "经市政设施主管部门同意"
theorem rule_232aed0c9b24_36 (f : Key → Fact) :
    evaluate check_232aed0c9b24_36 f = .opposed ↔ Opposed check_232aed0c9b24_36 f :=
  opposed_iff _ _
example : probes check_232aed0c9b24_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第六十四条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户(以下称排水户)向城市排水设施排放污水的，应当向市政设施主管部门申请领取污水排入排水管网许可证。
条件义务
-/
def check_232aed0c9b24_64 : Clause := .duty "从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户(以下称排水户)向城市排水设施排放污水的" "" "向市政设施主管部门申请领取污水排入排水管网许可证"
theorem rule_232aed0c9b24_64 (f : Key → Fact) :
    evaluate check_232aed0c9b24_64 f = .opposed ↔ Opposed check_232aed0c9b24_64 f :=
  opposed_iff _ _
example : probes check_232aed0c9b24_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第十条（节选）　监护人代为申请的，应当提交证明监护人身份的材料。
条件义务
-/
def check_d00e61dcbfa1_10 : Clause := .duty "监护人代为申请的" "" "提交证明监护人身份的材料"
theorem rule_d00e61dcbfa1_10 (f : Key → Fact) :
    evaluate check_d00e61dcbfa1_10 f = .opposed ↔ Opposed check_d00e61dcbfa1_10 f :=
  opposed_iff _ _
example : probes check_d00e61dcbfa1_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第十一条（节选）　申请人提交的证明原件是外文的，应当提供中文译本。
条件义务
-/
def check_d00e61dcbfa1_11 : Clause := .duty "申请人提交的证明原件是外文的" "" "提供中文译本"
theorem rule_d00e61dcbfa1_11 (f : Key → Fact) :
    evaluate check_d00e61dcbfa1_11 f = .opposed ↔ Opposed check_d00e61dcbfa1_11 f :=
  opposed_iff _ _
example : probes check_d00e61dcbfa1_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第十二条（节选）　不能提供原件的，应当提交经有关单位确认与原件一致的复印件。
条件义务
-/
def check_d00e61dcbfa1_12 : Clause := .duty "不能提供原件的" "" "提交经有关单位确认与原件一致的复印件"
theorem rule_d00e61dcbfa1_12 (f : Key → Fact) :
    evaluate check_d00e61dcbfa1_12 f = .opposed ↔ Opposed check_d00e61dcbfa1_12 f :=
  opposed_iff _ _
example : probes check_d00e61dcbfa1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第二十五条（节选）　申请房屋登记的，申请人应当按照国家有关规定缴纳登记费。
条件义务
-/
def check_d00e61dcbfa1_25 : Clause := .duty "申请房屋登记的" "申请人" "按照国家有关规定缴纳登记费"
theorem rule_d00e61dcbfa1_25 (f : Key → Fact) :
    evaluate check_d00e61dcbfa1_25 f = .opposed ↔ Opposed check_d00e61dcbfa1_25 f :=
  opposed_iff _ _
example : probes check_d00e61dcbfa1_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第七十条（节选）　解除查封、预查封或者查封、预查封期限届满、轮候查封效力消灭的，登记机构应当注销查封、预查封登记。
条件义务
-/
def check_d00e61dcbfa1_70 : Clause := .duty "解除查封、预查封或者查封、预查封期限届满、轮候查封效力消灭的" "登记机构" "注销查封、预查封登记"
theorem rule_d00e61dcbfa1_70 (f : Key → Fact) :
    evaluate check_d00e61dcbfa1_70 f = .opposed ↔ Opposed check_d00e61dcbfa1_70 f :=
  opposed_iff _ _
example : probes check_d00e61dcbfa1_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第十二条（节选）　建设工程项目需要使用普通干混砂浆的，应当使用散装普通干混砂浆。
条件义务
-/
def check_5123af847c24_12 : Clause := .duty "建设工程项目需要使用普通干混砂浆的" "" "使用散装普通干混砂浆"
theorem rule_5123af847c24_12 (f : Key → Fact) :
    evaluate check_5123af847c24_12 f = .opposed ↔ Opposed check_5123af847c24_12 f :=
  opposed_iff _ _
example : probes check_5123af847c24_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第十三条（节选）　市散装水泥主管部门应当向社会公布预拌混凝土、预拌砂浆生产企业名录，并实现动态管理。
并列义务
-/
def check_5123af847c24_13 : Clause := .both "市散装水泥主管部门" "向社会公布预拌混凝土、预拌砂浆生产企业名录" "实现动态管理"
theorem rule_5123af847c24_13 (f : Key → Fact) :
    evaluate check_5123af847c24_13 f = .opposed ↔ Opposed check_5123af847c24_13 f :=
  opposed_iff _ _
example : probes check_5123af847c24_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第十条（节选）　需要确定为全国重点文物保护单位、省级文物保护单位的，市、县（市）文物主管部门应当按照国家有关规定程序上报。
条件义务
-/
def check_5308d29a92f2_10 : Clause := .duty "需要确定为全国重点文物保护单位、省级文物保护单位的" "市、县（市）文物主管部门" "按照国家有关规定程序上报"
theorem rule_5308d29a92f2_10 (f : Key → Fact) :
    evaluate check_5308d29a92f2_10 f = .opposed ↔ Opposed check_5308d29a92f2_10 f :=
  opposed_iff _ _
example : probes check_5308d29a92f2_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第十五条（节选）　历史文化街区、村镇所在地人民政府应当组织编制专门的历史文化街区、村镇保护规划，并纳入城市总体规划。
并列义务
-/
def check_5308d29a92f2_15 : Clause := .both "历史文化街区、村镇所在地人民政府" "组织编制专门的历史文化街区、村镇保护规划" "纳入城市总体规划"
theorem rule_5308d29a92f2_15 (f : Key → Fact) :
    evaluate check_5308d29a92f2_15 f = .opposed ↔ Opposed check_5308d29a92f2_15 f :=
  opposed_iff _ _
example : probes check_5308d29a92f2_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第十九条（节选）　施工单位应当按照修缮方案施工，并接受当地及上级文物主管部门的监督。
并列义务
-/
def check_5308d29a92f2_19 : Clause := .both "施工单位" "按照修缮方案施工" "接受当地及上级文物主管部门的监督"
theorem rule_5308d29a92f2_19 (f : Key → Fact) :
    evaluate check_5308d29a92f2_19 f = .opposed ↔ Opposed check_5308d29a92f2_19 f :=
  opposed_iff _ _
example : probes check_5308d29a92f2_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第四十七条（节选）　以赠送形式向消费者提供包价旅游服务的，应当向依法设立的旅行社采购。
条件义务
-/
def check_a355a167776d_47 : Clause := .duty "以赠送形式向消费者提供包价旅游服务的" "" "向依法设立的旅行社采购"
theorem rule_a355a167776d_47 (f : Key → Fact) :
    evaluate check_a355a167776d_47 f = .opposed ↔ Opposed check_a355a167776d_47 f :=
  opposed_iff _ _
example : probes check_a355a167776d_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文节选
第十六条（节选）　实施补充免疫接种后仍不符合免疫质量要求的，有关单位和个人应当按照国家有关规定处理。
条件义务
-/
def check_415d0b1a74dd_16 : Clause := .duty "实施补充免疫接种后仍不符合免疫质量要求的" "有关单位和个人" "按照国家有关规定处理"
theorem rule_415d0b1a74dd_16 (f : Key → Fact) :
    evaluate check_415d0b1a74dd_16 f = .opposed ↔ Opposed check_415d0b1a74dd_16 f :=
  opposed_iff _ _
example : probes check_415d0b1a74dd_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文节选
第二十六条（节选）　其他单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_415d0b1a74dd_26 : Clause := .duty "其他单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_415d0b1a74dd_26 (f : Key → Fact) :
    evaluate check_415d0b1a74dd_26 f = .opposed ↔ Opposed check_415d0b1a74dd_26 f :=
  opposed_iff _ _
example : probes check_415d0b1a74dd_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文节选
第三十一条（节选）　屠宰动物、出售或者运输动物以及动物产品的，应当按照国家规定提前申报检疫。
条件义务
-/
def check_415d0b1a74dd_31 : Clause := .duty "屠宰动物、出售或者运输动物以及动物产品的" "" "按照国家规定提前申报检疫"
theorem rule_415d0b1a74dd_31 (f : Key → Fact) :
    evaluate check_415d0b1a74dd_31 f = .opposed ↔ Opposed check_415d0b1a74dd_31 f :=
  opposed_iff _ _
example : probes check_415d0b1a74dd_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第二十三条（节选）　专用停车场实行错时停车的，机动车驾驶人应当按照约定的时段停车。
条件义务
-/
def check_a13915b9f595_23 : Clause := .duty "专用停车场实行错时停车的" "机动车驾驶人" "按照约定的时段停车"
theorem rule_a13915b9f595_23 (f : Key → Fact) :
    evaluate check_a13915b9f595_23 f = .opposed ↔ Opposed check_a13915b9f595_23 f :=
  opposed_iff _ _
example : probes check_a13915b9f595_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第三十条（节选）　设置时段性机动车停放区域和机动车临停快走区域的，公安机关交通管理部门应当在现场公示停放时段、停放范围、违法停放处理等内容。
条件义务
-/
def check_a13915b9f595_30 : Clause := .duty "设置时段性机动车停放区域和机动车临停快走区域的" "公安机关交通管理部门" "在现场公示停放时段、停放范围、违法停放处理等内容"
theorem rule_a13915b9f595_30 (f : Key → Fact) :
    evaluate check_a13915b9f595_30 f = .opposed ↔ Opposed check_a13915b9f595_30 f :=
  opposed_iff _ _
example : probes check_a13915b9f595_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第二十七条（节选）　发现档案破损、褪变的，应当及时修复或者复制。
条件义务
-/
def check_9ee2f44c6a15_27 : Clause := .duty "发现档案破损、褪变的" "" "及时修复或者复制"
theorem rule_9ee2f44c6a15_27 (f : Key → Fact) :
    evaluate check_9ee2f44c6a15_27 f = .opposed ↔ Opposed check_9ee2f44c6a15_27 f :=
  opposed_iff _ _
example : probes check_9ee2f44c6a15_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第十一条（节选）　用人单位应当按照不低于本单位在职职工总数百分之一点六的比例安排残疾人就业，并为其提供适当的工种和岗位。
并列义务
-/
def check_173809891173_11 : Clause := .both "用人单位" "按照不低于本单位在职职工总数百分之一点六的比例安排残疾人就业" "为其提供适当的工种和岗位"
theorem rule_173809891173_11 (f : Key → Fact) :
    evaluate check_173809891173_11 f = .opposed ↔ Opposed check_173809891173_11 f :=
  opposed_iff _ _
example : probes check_173809891173_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第十二条（节选）　用人单位安排残疾人就业未达到规定比例的，应当缴纳残疾人就业保障金。
条件义务
-/
def check_173809891173_12 : Clause := .duty "用人单位安排残疾人就业未达到规定比例的" "" "缴纳残疾人就业保障金"
theorem rule_173809891173_12 (f : Key → Fact) :
    evaluate check_173809891173_12 f = .opposed ↔ Opposed check_173809891173_12 f :=
  opposed_iff _ _
example : probes check_173809891173_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第二十条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当及时进行治理。
条件义务
-/
def check_1bdda1a1df97_20 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "及时进行治理"
theorem rule_1bdda1a1df97_20 (f : Key → Fact) :
    evaluate check_1bdda1a1df97_20 f = .opposed ↔ Opposed check_1bdda1a1df97_20 f :=
  opposed_iff _ _
example : probes check_1bdda1a1df97_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第二十四条（节选）　不具备监测条件和能力的，应当委托具备相应水土保持监测资质的水土保持监测机构进行监测。
条件义务
-/
def check_1bdda1a1df97_24 : Clause := .duty "不具备监测条件和能力的" "" "委托具备相应水土保持监测资质的水土保持监测机构进行监测"
theorem rule_1bdda1a1df97_24 (f : Key → Fact) :
    evaluate check_1bdda1a1df97_24 f = .opposed ↔ Opposed check_1bdda1a1df97_24 f :=
  opposed_iff _ _
example : probes check_1bdda1a1df97_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第二十条（节选）　需要增加取水量的，应当经水行政主管部门批准。
条件义务
-/
def check_16ca5008cc00_20 : Clause := .duty "需要增加取水量的" "" "经水行政主管部门批准"
theorem rule_16ca5008cc00_20 (f : Key → Fact) :
    evaluate check_16ca5008cc00_20 f = .opposed ↔ Opposed check_16ca5008cc00_20 f :=
  opposed_iff _ _
example : probes check_16ca5008cc00_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第九条（节选）　经批准的永久基本农田规划需要调整的，必须经原审批机关批准。
条件义务
-/
def check_ed6aa9107147_9 : Clause := .duty "经批准的永久基本农田规划需要调整的" "" "经原审批机关批准"
theorem rule_ed6aa9107147_9 (f : Key → Fact) :
    evaluate check_ed6aa9107147_9 f = .opposed ↔ Opposed check_ed6aa9107147_9 f :=
  opposed_iff _ _
example : probes check_ed6aa9107147_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第二十四条（节选）　市、县级人民政府农业、蔬菜行政主管部门应当会同同级环境保护行政主管部门对永久基本农田内耕地环境污染进行监测与评价，并定期向同级人民政府提出环境质量与发展趋势的报告。
并列义务
-/
def check_ed6aa9107147_24 : Clause := .both "市、县级人民政府农业、蔬菜行政主管部门" "会同同级环境保护行政主管部门对永久基本农田内耕地环境污染进行监测与评价" "定期向同级人民政府提出环境质量与发展趋势的报告"
theorem rule_ed6aa9107147_24 (f : Key → Fact) :
    evaluate check_ed6aa9107147_24 f = .opposed ↔ Opposed check_ed6aa9107147_24 f :=
  opposed_iff _ _
example : probes check_ed6aa9107147_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第二十五条（节选）　因特殊情况确需占用永久基本农田内耕地兴建国家重点建设项目的，必须遵守国家有关建设项目环境保护管理的规定。
条件义务
-/
def check_ed6aa9107147_25 : Clause := .duty "因特殊情况确需占用永久基本农田内耕地兴建国家重点建设项目的" "" "遵守国家有关建设项目环境保护管理的规定"
theorem rule_ed6aa9107147_25 (f : Key → Fact) :
    evaluate check_ed6aa9107147_25 f = .opposed ↔ Opposed check_ed6aa9107147_25 f :=
  opposed_iff _ _
example : probes check_ed6aa9107147_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第十五条（节选）　建设单位应当在工程竣工验收报告中写明海绵城市相关工程措施落实情况，并提交备案机关。
并列义务
-/
def check_8538a111b5d9_15 : Clause := .both "建设单位" "在工程竣工验收报告中写明海绵城市相关工程措施落实情况" "提交备案机关"
theorem rule_8538a111b5d9_15 (f : Key → Fact) :
    evaluate check_8538a111b5d9_15 f = .opposed ↔ Opposed check_8538a111b5d9_15 f :=
  opposed_iff _ _
example : probes check_8538a111b5d9_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第二十三条（节选）　燃气经营企业变更法定代表人或者经营场所的，应当依法办理变更登记手续。
条件义务
-/
def check_efdbfeede6b7_23 : Clause := .duty "燃气经营企业变更法定代表人或者经营场所的" "" "依法办理变更登记手续"
theorem rule_efdbfeede6b7_23 (f : Key → Fact) :
    evaluate check_efdbfeede6b7_23 f = .opposed ↔ Opposed check_efdbfeede6b7_23 f :=
  opposed_iff _ _
example : probes check_efdbfeede6b7_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第二十六条（节选）　燃气计量装置超过法定误差范围的，燃气经营企业应当按照用户申请日与上次检定日期间的用气量重新核算燃气费用。
条件义务
-/
def check_efdbfeede6b7_26 : Clause := .duty "燃气计量装置超过法定误差范围的" "燃气经营企业" "按照用户申请日与上次检定日期间的用气量重新核算燃气费用"
theorem rule_efdbfeede6b7_26 (f : Key → Fact) :
    evaluate check_efdbfeede6b7_26 f = .opposed ↔ Opposed check_efdbfeede6b7_26 f :=
  opposed_iff _ _
example : probes check_efdbfeede6b7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第二十九条（节选）　燃气经营企业应当对其从事瓶装燃气送气服务的人员和车辆加强培训管理，并承担相应的责任。
并列义务
-/
def check_efdbfeede6b7_29 : Clause := .both "燃气经营企业" "对其从事瓶装燃气送气服务的人员和车辆加强培训管理" "承担相应的责任"
theorem rule_efdbfeede6b7_29 (f : Key → Fact) :
    evaluate check_efdbfeede6b7_29 f = .opposed ↔ Opposed check_efdbfeede6b7_29 f :=
  opposed_iff _ _
example : probes check_efdbfeede6b7_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第三十三条（节选）　市和双阳区、九台区燃气主管部门应当会同规划和自然资源等有关部门按照国家有关规定划定燃气设施保护范围，并向社会公布。
并列义务
-/
def check_efdbfeede6b7_33 : Clause := .both "市和双阳区、九台区燃气主管部门" "会同规划和自然资源等有关部门按照国家有关规定划定燃气设施保护范围" "向社会公布"
theorem rule_efdbfeede6b7_33 (f : Key → Fact) :
    evaluate check_efdbfeede6b7_33 f = .opposed ↔ Opposed check_efdbfeede6b7_33 f :=
  opposed_iff _ _
example : probes check_efdbfeede6b7_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第三十九条（节选）　确需改装、迁移、拆除的，应当由管道燃气经营企业确认是否符合规范要求。
条件义务
-/
def check_efdbfeede6b7_39 : Clause := .duty "确需改装、迁移、拆除的" "" "由管道燃气经营企业确认是否符合规范要求"
theorem rule_efdbfeede6b7_39 (f : Key → Fact) :
    evaluate check_efdbfeede6b7_39 f = .opposed ↔ Opposed check_efdbfeede6b7_39 f :=
  opposed_iff _ _
example : probes check_efdbfeede6b7_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第四十条（节选）　建设工程施工范围内有地下管线等重要燃气设施的，建设单位应当会同施工单位与管道燃气经营企业共同制定燃气设施保护方案。
条件义务
-/
def check_efdbfeede6b7_40 : Clause := .duty "建设工程施工范围内有地下管线等重要燃气设施的" "建设单位" "会同施工单位与管道燃气经营企业共同制定燃气设施保护方案"
theorem rule_efdbfeede6b7_40 (f : Key → Fact) :
    evaluate check_efdbfeede6b7_40 f = .opposed ↔ Opposed check_efdbfeede6b7_40 f :=
  opposed_iff _ _
example : probes check_efdbfeede6b7_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第四十一条（节选）　需要在地下室、半地下室、设备层等区域或者人员密集的公共场所安装燃气设施的，产权单位或者管理单位应当委托具有相应资质的专业机构安装燃气气体浓度报警装置和紧急切断装置。
条件义务
-/
def check_efdbfeede6b7_41 : Clause := .duty "需要在地下室、半地下室、设备层等区域或者人员密集的公共场所安装燃气设施的" "产权单位或者管理单位" "委托具有相应资质的专业机构安装燃气气体浓度报警装置和紧急切断装置"
theorem rule_efdbfeede6b7_41 (f : Key → Fact) :
    evaluate check_efdbfeede6b7_41 f = .opposed ↔ Opposed check_efdbfeede6b7_41 f :=
  opposed_iff _ _
example : probes check_efdbfeede6b7_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第五十条（节选）　用户整改到位后向管道燃气经营企业申请恢复用气的，管道燃气经营企业应当按照规定及时恢复供气。
条件义务
-/
def check_efdbfeede6b7_50 : Clause := .duty "用户整改到位后向管道燃气经营企业申请恢复用气的" "管道燃气经营企业" "按照规定及时恢复供气"
theorem rule_efdbfeede6b7_50 (f : Key → Fact) :
    evaluate check_efdbfeede6b7_50 f = .opposed ↔ Opposed check_efdbfeede6b7_50 f :=
  opposed_iff _ _
example : probes check_efdbfeede6b7_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第六十三条（节选）　发现安全事故隐患的，应当责令立即排除。
条件义务
-/
def check_efdbfeede6b7_63 : Clause := .duty "发现安全事故隐患的" "" "责令立即排除"
theorem rule_efdbfeede6b7_63 (f : Key → Fact) :
    evaluate check_efdbfeede6b7_63 f = .opposed ↔ Opposed check_efdbfeede6b7_63 f :=
  opposed_iff _ _
example : probes check_efdbfeede6b7_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第二十六条（节选）　生活垃圾分类投放管理责任人发现生活垃圾投放不符合分类管理规定的，应当要求投放人按照分类管理规定改正。
条件义务
-/
def check_37a5d2476fb6_26 : Clause := .duty "生活垃圾分类投放管理责任人发现生活垃圾投放不符合分类管理规定的" "" "要求投放人按照分类管理规定改正"
theorem rule_37a5d2476fb6_26 (f : Key → Fact) :
    evaluate check_37a5d2476fb6_26 f = .opposed ↔ Opposed check_37a5d2476fb6_26 f :=
  opposed_iff _ _
example : probes check_37a5d2476fb6_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第四十一条（节选）　市、县（市）区人民政府应当建立和完善生活垃圾源头减量与分类的综合考核制度，并纳入对各职能部门、下级政府的绩效考评体系。
并列义务
-/
def check_37a5d2476fb6_41 : Clause := .both "市、县（市）区人民政府" "建立和完善生活垃圾源头减量与分类的综合考核制度" "纳入对各职能部门、下级政府的绩效考评体系"
theorem rule_37a5d2476fb6_41 (f : Key → Fact) :
    evaluate check_37a5d2476fb6_41 f = .opposed ↔ Opposed check_37a5d2476fb6_41 f :=
  opposed_iff _ _
example : probes check_37a5d2476fb6_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第四十三条（节选）　市、县（市）区城市管理主管部门应当建立生活垃圾分类投放、收集、运输、处置作业监管信息系统，并与有关部门的管理信息系统和相关企业运行的信息系统实现互联互通。
并列义务
-/
def check_37a5d2476fb6_43 : Clause := .both "市、县（市）区城市管理主管部门" "建立生活垃圾分类投放、收集、运输、处置作业监管信息系统" "与有关部门的管理信息系统和相关企业运行的信息系统实现互联互通"
theorem rule_37a5d2476fb6_43 (f : Key → Fact) :
    evaluate check_37a5d2476fb6_43 f = .opposed ↔ Opposed check_37a5d2476fb6_43 f :=
  opposed_iff _ _
example : probes check_37a5d2476fb6_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第二十四条（节选）　住宅电梯需要修理、改造、更新的，物业服务企业和业主委员会应当及时组织实施。
条件义务
-/
def check_e17ad2032e30_24 : Clause := .duty "住宅电梯需要修理、改造、更新的" "物业服务企业和业主委员会" "及时组织实施"
theorem rule_e17ad2032e30_24 (f : Key → Fact) :
    evaluate check_e17ad2032e30_24 f = .opposed ↔ Opposed check_e17ad2032e30_24 f :=
  opposed_iff _ _
example : probes check_e17ad2032e30_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第五条（节选）　市、县（市）区人民政府应当制定科技创新发展专项规划，并按照规划制定年度科技创新计划。
并列义务
-/
def check_61cff7ee9619_5 : Clause := .both "市、县（市）区人民政府" "制定科技创新发展专项规划" "按照规划制定年度科技创新计划"
theorem rule_61cff7ee9619_5 (f : Key → Fact) :
    evaluate check_61cff7ee9619_5 f = .opposed ↔ Opposed check_61cff7ee9619_5 f :=
  opposed_iff _ _
example : probes check_61cff7ee9619_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第六十九条（节选）　市、县（市）区人民政府应当对科技创新用地需求优先予以保障，并统筹保障基础设施、公共设施以及其他配套设施用地。
并列义务
-/
def check_61cff7ee9619_69 : Clause := .both "市、县（市）区人民政府" "对科技创新用地需求优先予以保障" "统筹保障基础设施、公共设施以及其他配套设施用地"
theorem rule_61cff7ee9619_69 (f : Key → Fact) :
    evaluate check_61cff7ee9619_69 f = .opposed ↔ Opposed check_61cff7ee9619_69 f :=
  opposed_iff _ _
example : probes check_61cff7ee9619_69 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第三十五条（节选）　承担精神障碍预防控制的机构和基层卫生服务机构应当对辖区内的严重精神障碍患者进行定期随访、评估，并指导其家庭及其社区居民委员会、村民委员会进行精神康复。
并列义务
-/
def check_8107e6000256_35 : Clause := .both "承担精神障碍预防控制的机构和基层卫生服务机构" "对辖区内的严重精神障碍患者进行定期随访、评估" "指导其家庭及其社区居民委员会、村民委员会进行精神康复"
theorem rule_8107e6000256_35 (f : Key → Fact) :
    evaluate check_8107e6000256_35 f = .opposed ↔ Opposed check_8107e6000256_35 f :=
  opposed_iff _ _
example : probes check_8107e6000256_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第二十一条（节选）　变更地方统计调查制度内容的，应当报经原审批机关批准。
条件义务
-/
def check_b878de13e74a_21 : Clause := .duty "变更地方统计调查制度内容的" "" "报经原审批机关批准"
theorem rule_b878de13e74a_21 (f : Key → Fact) :
    evaluate check_b878de13e74a_21 f = .opposed ↔ Opposed check_b878de13e74a_21 f :=
  opposed_iff _ _
example : probes check_b878de13e74a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第二十四条（节选）　统计资料不完整或者存在明显错误的，应当由统计调查对象依法予以补充或者改正。
条件义务
-/
def check_b878de13e74a_24 : Clause := .duty "统计资料不完整或者存在明显错误的" "" "由统计调查对象依法予以补充或者改正"
theorem rule_b878de13e74a_24 (f : Key → Fact) :
    evaluate check_b878de13e74a_24 f = .opposed ↔ Opposed check_b878de13e74a_24 f :=
  opposed_iff _ _
example : probes check_b878de13e74a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第三十二条（节选）　因不可抗力不能按期公布的，应当及时向公众告知并说明理由。
条件义务
-/
def check_b878de13e74a_32 : Clause := .duty "因不可抗力不能按期公布的" "" "及时向公众告知并说明理由"
theorem rule_b878de13e74a_32 (f : Key → Fact) :
    evaluate check_b878de13e74a_32 f = .opposed ↔ Opposed check_b878de13e74a_32 f :=
  opposed_iff _ _
example : probes check_b878de13e74a_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第三条（节选）　市、县（市）区人民政府应当将老龄事业纳入国民经济和社会发展规划，并将老龄工作纳入政府部门考核机制。
并列义务
-/
def check_9463d9cc8fa7_3 : Clause := .both "市、县（市）区人民政府" "将老龄事业纳入国民经济和社会发展规划" "将老龄工作纳入政府部门考核机制"
theorem rule_9463d9cc8fa7_3 (f : Key → Fact) :
    evaluate check_9463d9cc8fa7_3 f = .opposed ↔ Opposed check_9463d9cc8fa7_3 f :=
  opposed_iff _ _
example : probes check_9463d9cc8fa7_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第四十五条（节选）　享受最低生活保障的老年人、属于特困供养的老年人进入老年大学（学校）学习的，应当减免学费。
条件义务
-/
def check_9463d9cc8fa7_45 : Clause := .duty "享受最低生活保障的老年人、属于特困供养的老年人进入老年大学（学校）学习的" "" "减免学费"
theorem rule_9463d9cc8fa7_45 (f : Key → Fact) :
    evaluate check_9463d9cc8fa7_45 f = .opposed ↔ Opposed check_9463d9cc8fa7_45 f :=
  opposed_iff _ _
example : probes check_9463d9cc8fa7_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第二十四条（节选）　企业、经营业主、饭店、宾馆、集体用餐组织加工对外销售熟肉制品的，应当在摊位（柜台）明显位置如实明示肉品名称、产地、生产者（销售者）名称或者姓名等信息。
条件义务
-/
def check_d77b6c85b624_24 : Clause := .duty "企业、经营业主、饭店、宾馆、集体用餐组织加工对外销售熟肉制品的" "" "在摊位（柜台）明显位置如实明示肉品名称、产地、生产者（销售者）名称或者姓名等信息"
theorem rule_d77b6c85b624_24 (f : Key → Fact) :
    evaluate check_d77b6c85b624_24 f = .opposed ↔ Opposed check_d77b6c85b624_24 f :=
  opposed_iff _ _
example : probes check_d77b6c85b624_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第十七条（节选）　计划用水户因建设、生产、经营等原因需要调整年度用水计划的，应当经原批准机关同意。
条件义务
-/
def check_3cc866b87cd9_17 : Clause := .duty "计划用水户因建设、生产、经营等原因需要调整年度用水计划的" "" "经原批准机关同意"
theorem rule_3cc866b87cd9_17 (f : Key → Fact) :
    evaluate check_3cc866b87cd9_17 f = .opposed ↔ Opposed check_3cc866b87cd9_17 f :=
  opposed_iff _ _
example : probes check_3cc866b87cd9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第十八条（节选）　计划用水户有两个以上不同水源或者两类以上不同性质用水的，应当分别安装用水计量设施。
条件义务
-/
def check_3cc866b87cd9_18 : Clause := .duty "计划用水户有两个以上不同水源或者两类以上不同性质用水的" "" "分别安装用水计量设施"
theorem rule_3cc866b87cd9_18 (f : Key → Fact) :
    evaluate check_3cc866b87cd9_18 f = .opposed ↔ Opposed check_3cc866b87cd9_18 f :=
  opposed_iff _ _
example : probes check_3cc866b87cd9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第二十六条（节选）　水行政主管部门或者城市节约用水主管部门在检查和考核工作中发现计划用水户出现用水量异常增加或者可能超出年度用水计划的，应当给予提示和指导。
条件义务
-/
def check_3cc866b87cd9_26 : Clause := .duty "水行政主管部门或者城市节约用水主管部门在检查和考核工作中发现计划用水户出现用水量异常增加或者可能超出年度用水计划的" "" "给予提示和指导"
theorem rule_3cc866b87cd9_26 (f : Key → Fact) :
    evaluate check_3cc866b87cd9_26 f = .opposed ↔ Opposed check_3cc866b87cd9_26 f :=
  opposed_iff _ _
example : probes check_3cc866b87cd9_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第三十一条（节选）　已建成的农业灌溉设施不符合节水灌溉标准的，应当逐步进行更新改造。
条件义务
-/
def check_3cc866b87cd9_31 : Clause := .duty "已建成的农业灌溉设施不符合节水灌溉标准的" "" "逐步进行更新改造"
theorem rule_3cc866b87cd9_31 (f : Key → Fact) :
    evaluate check_3cc866b87cd9_31 f = .opposed ↔ Opposed check_3cc866b87cd9_31 f :=
  opposed_iff _ _
example : probes check_3cc866b87cd9_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第三十六条（节选）　符合再生水利用条件的，应当优先使用再生水。
条件义务
-/
def check_3cc866b87cd9_36 : Clause := .duty "符合再生水利用条件的" "" "优先使用再生水"
theorem rule_3cc866b87cd9_36 (f : Key → Fact) :
    evaluate check_3cc866b87cd9_36 f = .opposed ↔ Opposed check_3cc866b87cd9_36 f :=
  opposed_iff _ _
example : probes check_3cc866b87cd9_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第四十六条（节选）　服务企业存在问题的，应当及时整改。
条件义务
-/
def check_f05c7bb461dc_46 : Clause := .duty "服务企业存在问题的" "" "及时整改"
theorem rule_f05c7bb461dc_46 (f : Key → Fact) :
    evaluate check_f05c7bb461dc_46 f = .opposed ↔ Opposed check_f05c7bb461dc_46 f :=
  opposed_iff _ _
example : probes check_f05c7bb461dc_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第六条（节选）　轨道交通运营单位应当设立专门机构负责行政执法，并依照《吉林省行政执法责任制规定》配备执法人员。
并列义务
-/
def check_2ed894ca30c5_6 : Clause := .both "轨道交通运营单位" "设立专门机构负责行政执法" "依照《吉林省行政执法责任制规定》配备执法人员"
theorem rule_2ed894ca30c5_6 (f : Key → Fact) :
    evaluate check_2ed894ca30c5_6 f = .opposed ↔ Opposed check_2ed894ca30c5_6 f :=
  opposed_iff _ _
example : probes check_2ed894ca30c5_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第十三条（节选）　市城乡规划、国土资源主管部门应当按照轨道交通规划做好轨道交通设施用地的控制管理，并优先安排相关用地。
并列义务
-/
def check_2ed894ca30c5_13 : Clause := .both "市城乡规划、国土资源主管部门" "按照轨道交通规划做好轨道交通设施用地的控制管理" "优先安排相关用地"
theorem rule_2ed894ca30c5_13 (f : Key → Fact) :
    evaluate check_2ed894ca30c5_13 f = .opposed ↔ Opposed check_2ed894ca30c5_13 f :=
  opposed_iff _ _
example : probes check_2ed894ca30c5_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第十九条（节选）　轨道交通建设需要临时占用地下、地表、地上空间的，有关单位和个人应当提供必要的便利。
条件义务
-/
def check_2ed894ca30c5_19 : Clause := .duty "轨道交通建设需要临时占用地下、地表、地上空间的" "有关单位和个人" "提供必要的便利"
theorem rule_2ed894ca30c5_19 (f : Key → Fact) :
    evaluate check_2ed894ca30c5_19 f = .opposed ↔ Opposed check_2ed894ca30c5_19 f :=
  opposed_iff _ _
example : probes check_2ed894ca30c5_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第二十条（节选）　轨道交通建设需要迁改相应设施的，设施产权单位应当按照轨道交通工程建设要求配合迁改。
条件义务
-/
def check_2ed894ca30c5_20 : Clause := .duty "轨道交通建设需要迁改相应设施的" "设施产权单位" "按照轨道交通工程建设要求配合迁改"
theorem rule_2ed894ca30c5_20 (f : Key → Fact) :
    evaluate check_2ed894ca30c5_20 f = .opposed ↔ Opposed check_2ed894ca30c5_20 f :=
  opposed_iff _ _
example : probes check_2ed894ca30c5_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第十六条（节选）　城镇污水管网能够延伸到农村区域的，应当将农村污水接入城镇污水管网集中处理。
条件义务
-/
def check_a5f58f2ad871_16 : Clause := .duty "城镇污水管网能够延伸到农村区域的" "" "将农村污水接入城镇污水管网集中处理"
theorem rule_a5f58f2ad871_16 (f : Key → Fact) :
    evaluate check_a5f58f2ad871_16 f = .opposed ↔ Opposed check_a5f58f2ad871_16 f :=
  opposed_iff _ _
example : probes check_a5f58f2ad871_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
