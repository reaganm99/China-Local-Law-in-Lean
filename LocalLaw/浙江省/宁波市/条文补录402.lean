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

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第十七条（节选）　因施工需要临时筑坝围堰、开挖堤坝、管道穿越堤坝、修建阻水便道便桥的，应当事先报经沿江有关区（市）水行政主管部门依法批准。
条件义务
-/
def check_786be5bc8a2a_17 : Clause := .duty "因施工需要临时筑坝围堰、开挖堤坝、管道穿越堤坝、修建阻水便道便桥的" "" "事先报经沿江有关区（市）水行政主管部门依法批准"
theorem rule_786be5bc8a2a_17 (f : Key → Fact) :
    evaluate check_786be5bc8a2a_17 f = .opposed ↔ Opposed check_786be5bc8a2a_17 f :=
  opposed_iff _ _
example : probes check_786be5bc8a2a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第二十六条（节选）　投诉、举报经查实的，相关部门应当对投诉人、举报人予以奖励。
条件义务
-/
def check_786be5bc8a2a_26 : Clause := .duty "投诉、举报经查实的" "相关部门" "对投诉人、举报人予以奖励"
theorem rule_786be5bc8a2a_26 (f : Key → Fact) :
    evaluate check_786be5bc8a2a_26 f = .opposed ↔ Opposed check_786be5bc8a2a_26 f :=
  opposed_iff _ _
example : probes check_786be5bc8a2a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第二十九条（节选）　水行政主管部门或者其他相关部门发现向三江河道管理范围内倾倒、排放渣土、泥浆、矿渣、石渣、煤灰、废砖、垃圾等废弃物的违法行为的，应当根据各自职责及时依法查处。
条件义务
-/
def check_786be5bc8a2a_29 : Clause := .duty "水行政主管部门或者其他相关部门发现向三江河道管理范围内倾倒、排放渣土、泥浆、矿渣、石渣、煤灰、废砖、垃圾等废弃物的违法行为的" "" "根据各自职责及时依法查处"
theorem rule_786be5bc8a2a_29 (f : Key → Fact) :
    evaluate check_786be5bc8a2a_29 f = .opposed ↔ Opposed check_786be5bc8a2a_29 f :=
  opposed_iff _ _
example : probes check_786be5bc8a2a_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第十四条（节选）　电梯改造、修理单位应当对其更换的电梯部件以及安全保护装置明确质量保证期，并做好更换记录。
并列义务
-/
def check_9d4dc449bf19_14 : Clause := .both "电梯改造、修理单位" "对其更换的电梯部件以及安全保护装置明确质量保证期" "做好更换记录"
theorem rule_9d4dc449bf19_14 (f : Key → Fact) :
    evaluate check_9d4dc449bf19_14 f = .opposed ↔ Opposed check_9d4dc449bf19_14 f :=
  opposed_iff _ _
example : probes check_9d4dc449bf19_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第十九条（节选）　经督促仍不能明确的，市场监督管理部门应当责令暂停使用电梯。
条件义务
-/
def check_9d4dc449bf19_19 : Clause := .duty "经督促仍不能明确的" "市场监督管理部门" "责令暂停使用电梯"
theorem rule_9d4dc449bf19_19 (f : Key → Fact) :
    evaluate check_9d4dc449bf19_19 f = .opposed ↔ Opposed check_9d4dc449bf19_19 f :=
  opposed_iff _ _
example : probes check_9d4dc449bf19_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第三十条（节选）　信用主体查询自身非公开信用信息的，应当提供有效身份证明。
条件义务
-/
def check_ad1ef6f1b9bd_30 : Clause := .duty "信用主体查询自身非公开信用信息的" "" "提供有效身份证明"
theorem rule_ad1ef6f1b9bd_30 (f : Key → Fact) :
    evaluate check_ad1ef6f1b9bd_30 f = .opposed ↔ Opposed check_ad1ef6f1b9bd_30 f :=
  opposed_iff _ _
example : probes check_ad1ef6f1b9bd_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第三十八条（节选）　信用服务机构、行业协会（商会）和其他企业事业单位等依法申请查询公共信用信息的，市信用工作机构应当依法提供便利。
条件义务
-/
def check_ad1ef6f1b9bd_38 : Clause := .duty "信用服务机构、行业协会（商会）和其他企业事业单位等依法申请查询公共信用信息的" "市信用工作机构" "依法提供便利"
theorem rule_ad1ef6f1b9bd_38 (f : Key → Fact) :
    evaluate check_ad1ef6f1b9bd_38 f = .opposed ↔ Opposed check_ad1ef6f1b9bd_38 f :=
  opposed_iff _ _
example : probes check_ad1ef6f1b9bd_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第二十三条（节选）　对首次诊断为精神障碍者有异议的，作出诊断的医疗机构应当在六个月内由副主任医师以上职称的精神科执业医师按照国家现行的医学标准或者参照国际通行的医学标准进行诊断复核。
条件义务
-/
def check_37398e1d1bef_23 : Clause := .duty "对首次诊断为精神障碍者有异议的" "作出诊断的医疗机构" "在六个月内由副主任医师以上职称的精神科执业医师按照国家现行的医学标准或者参照国际通行的医学标准进行诊断复核"
theorem rule_37398e1d1bef_23 (f : Key → Fact) :
    evaluate check_37398e1d1bef_23 f = .opposed ↔ Opposed check_37398e1d1bef_23 f :=
  opposed_iff _ _
example : probes check_37398e1d1bef_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第二十四条（节选）　对经诊断复核未能确诊或者对诊断复核结论有异议的，进行诊断复核的医疗机构应当及时组织两名以上具有副主任医师以上职称的精神科执业医师进行会诊。
条件义务
-/
def check_37398e1d1bef_24 : Clause := .duty "对经诊断复核未能确诊或者对诊断复核结论有异议的" "进行诊断复核的医疗机构" "及时组织两名以上具有副主任医师以上职称的精神科执业医师进行会诊"
theorem rule_37398e1d1bef_24 (f : Key → Fact) :
    evaluate check_37398e1d1bef_24 f = .opposed ↔ Opposed check_37398e1d1bef_24 f :=
  opposed_iff _ _
example : probes check_37398e1d1bef_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第三十一条（节选）　因学术交流等需要在一定场合公开精神障碍者病情资料的，应当隐去能够识别其身份的资料。
条件义务
-/
def check_37398e1d1bef_31 : Clause := .duty "因学术交流等需要在一定场合公开精神障碍者病情资料的" "" "隐去能够识别其身份的资料"
theorem rule_37398e1d1bef_31 (f : Key → Fact) :
    evaluate check_37398e1d1bef_31 f = .opposed ↔ Opposed check_37398e1d1bef_31 f :=
  opposed_iff _ _
example : probes check_37398e1d1bef_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第二十条（节选）　发展改革、经济和信息化、商务、文化广电旅游、科学技术、农业农村等相关行政部门应当引导和鼓励相关企业与职业院校开展职业教育校企合作，并对符合产业发展导向、促进区域经济社会发展的合作项目优先予以支持。
并列义务
-/
def check_e16403980e23_20 : Clause := .both "发展改革、经济和信息化、商务、文化广电旅游、科学技术、农业农村等相关行政部门" "引导和鼓励相关企业与职业院校开展职业教育校企合作" "对符合产业发展导向、促进区域经济社会发展的合作项目优先予以支持"
theorem rule_e16403980e23_20 (f : Key → Fact) :
    evaluate check_e16403980e23_20 f = .opposed ↔ Opposed check_e16403980e23_20 f :=
  opposed_iff _ _
example : probes check_e16403980e23_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第五条（节选）　市人民政府应当每年对县（市）区人民政府、市有关部门和重点用能单位落实节能目标责任制情况进行考核，并公布考核结果。
并列义务
-/
def check_1787aa1f89ec_5 : Clause := .both "市人民政府" "每年对县（市）区人民政府、市有关部门和重点用能单位落实节能目标责任制情况进行考核" "公布考核结果"
theorem rule_1787aa1f89ec_5 (f : Key → Fact) :
    evaluate check_1787aa1f89ec_5 f = .opposed ↔ Opposed check_1787aa1f89ec_5 f :=
  opposed_iff _ _
example : probes check_1787aa1f89ec_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第十九条（节选）　确需新建的，应当符合海洋功能区划、近岸海域环境功能区划、象山港保护规划及其他有关规定。
条件义务
-/
def check_28c97f0a803d_19 : Clause := .duty "确需新建的" "" "符合海洋功能区划、近岸海域环境功能区划、象山港保护规划及其他有关规定"
theorem rule_28c97f0a803d_19 (f : Key → Fact) :
    evaluate check_28c97f0a803d_19 f = .opposed ↔ Opposed check_28c97f0a803d_19 f :=
  opposed_iff _ _
example : probes check_28c97f0a803d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第二十三条（节选）　象山港沿岸农田、林场使用农药化肥的，应当符合国家关于农药化肥安全使用的规定和标准。
条件义务
-/
def check_28c97f0a803d_23 : Clause := .duty "象山港沿岸农田、林场使用农药化肥的" "" "符合国家关于农药化肥安全使用的规定和标准"
theorem rule_28c97f0a803d_23 (f : Key → Fact) :
    evaluate check_28c97f0a803d_23 f = .opposed ↔ Opposed check_28c97f0a803d_23 f :=
  opposed_iff _ _
example : probes check_28c97f0a803d_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第二十六条（节选）　在项目建设、运行过程中产生不符合经批准的环境影响评价文件的情形的，建设单位应当根据《中华人民共和国环境影响评价法》组织环境影响后评价。
条件义务
-/
def check_28c97f0a803d_26 : Clause := .duty "在项目建设、运行过程中产生不符合经批准的环境影响评价文件的情形的" "建设单位" "根据《中华人民共和国环境影响评价法》组织环境影响后评价"
theorem rule_28c97f0a803d_26 (f : Key → Fact) :
    evaluate check_28c97f0a803d_26 f = .opposed ↔ Opposed check_28c97f0a803d_26 f :=
  opposed_iff _ _
example : probes check_28c97f0a803d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第十三条（节选）　执行人因丧失行为能力等原因不能执行的，捐献人生前所在单位或者居住地的居（村）民委员会应当协助通知相应的接受单位。
条件义务
-/
def check_9b3b24247644_13 : Clause := .duty "执行人因丧失行为能力等原因不能执行的" "捐献人生前所在单位或者居住地的居（村）民委员会" "协助通知相应的接受单位"
theorem rule_9b3b24247644_13 (f : Key → Fact) :
    evaluate check_9b3b24247644_13 f = .opposed ↔ Opposed check_9b3b24247644_13 f :=
  opposed_iff _ _
example : probes check_9b3b24247644_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第十四条（节选）　接受单位在接受遗体过程中发现有国家规定不宜接受的情形的，应当向执行人、市或区县（市）红十字会说明情况。
条件义务
-/
def check_9b3b24247644_14 : Clause := .duty "接受单位在接受遗体过程中发现有国家规定不宜接受的情形的" "" "向执行人、市或区县（市）红十字会说明情况"
theorem rule_9b3b24247644_14 (f : Key → Fact) :
    evaluate check_9b3b24247644_14 f = .opposed ↔ Opposed check_9b3b24247644_14 f :=
  opposed_iff _ _
example : probes check_9b3b24247644_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第十八条（节选）　经批准填堵原有河道沟叉、贮水湖塘洼地或废除原有防洪围堤的，必须按防洪规划要求先行开挖新河道。
条件义务
-/
def check_80df588a594a_18 : Clause := .duty "经批准填堵原有河道沟叉、贮水湖塘洼地或废除原有防洪围堤的" "" "按防洪规划要求先行开挖新河道"
theorem rule_80df588a594a_18 (f : Key → Fact) :
    evaluate check_80df588a594a_18 f = .opposed ↔ Opposed check_80df588a594a_18 f :=
  opposed_iff _ _
example : probes check_80df588a594a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第十九条（节选）　在围垦区内设置居民点或进行重要设施建设的，应当按规定报县级以上人民政府批准。
条件义务
-/
def check_80df588a594a_19 : Clause := .duty "在围垦区内设置居民点或进行重要设施建设的" "" "按规定报县级以上人民政府批准"
theorem rule_80df588a594a_19 (f : Key → Fact) :
    evaluate check_80df588a594a_19 f = .opposed ↔ Opposed check_80df588a594a_19 f :=
  opposed_iff _ _
example : probes check_80df588a594a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第十四条（节选）　生产、储存、使用、经营、运输危险化学品的企业应当按照危险化学品管理相关规定配备现场急救用品、稀释设备、应急救援器材等设备和物资，并进行经常性维护、保养。
并列义务
-/
def check_459dbc8a5f25_14 : Clause := .both "生产、储存、使用、经营、运输危险化学品的企业" "按照危险化学品管理相关规定配备现场急救用品、稀释设备、应急救援器材等设备和物资" "进行经常性维护、保养"
theorem rule_459dbc8a5f25_14 (f : Key → Fact) :
    evaluate check_459dbc8a5f25_14 f = .opposed ↔ Opposed check_459dbc8a5f25_14 f :=
  opposed_iff _ _
example : probes check_459dbc8a5f25_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第三十条（节选）　市和区（县、市）卫生健康主管部门应当将社会公众急救培训纳入医疗卫生机构工作人员培训计划，并采取措施保障乡村医生接受急救培训。
并列义务
-/
def check_459dbc8a5f25_30 : Clause := .both "市和区（县、市）卫生健康主管部门" "将社会公众急救培训纳入医疗卫生机构工作人员培训计划" "采取措施保障乡村医生接受急救培训"
theorem rule_459dbc8a5f25_30 (f : Key → Fact) :
    evaluate check_459dbc8a5f25_30 f = .opposed ↔ Opposed check_459dbc8a5f25_30 f :=
  opposed_iff _ _
example : probes check_459dbc8a5f25_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第十七条（节选）　电动自行车搭载十二周岁以下儿童的，应当为儿童佩戴安全头盔。
条件义务
-/
def check_019cb12078a6_17 : Clause := .duty "电动自行车搭载十二周岁以下儿童的" "" "为儿童佩戴安全头盔"
theorem rule_019cb12078a6_17 (f : Key → Fact) :
    evaluate check_019cb12078a6_17 f = .opposed ↔ Opposed check_019cb12078a6_17 f :=
  opposed_iff _ _
example : probes check_019cb12078a6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第三条（节选）　未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_12ca3594e2e8_3 : Clause := .duty "未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_12ca3594e2e8_3 (f : Key → Fact) :
    evaluate check_12ca3594e2e8_3 f = .opposed ↔ Opposed check_12ca3594e2e8_3 f :=
  opposed_iff _ _
example : probes check_12ca3594e2e8_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
