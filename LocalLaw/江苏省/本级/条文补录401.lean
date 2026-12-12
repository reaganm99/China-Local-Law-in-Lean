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

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第三十七条（节选）　试验区内企业申请国家高新技术企业认定的，省有关部门应当提供便利化服务。
条件义务
-/
def check_7fc69fc23cde_37 : Clause := .duty "试验区内企业申请国家高新技术企业认定的" "省有关部门" "提供便利化服务"
theorem rule_7fc69fc23cde_37 (f : Key → Fact) :
    evaluate check_7fc69fc23cde_37 f = .opposed ↔ Opposed check_7fc69fc23cde_37 f :=
  opposed_iff _ _
example : probes check_7fc69fc23cde_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第二十三条（节选）　专利权人或者被许可实施人在其产品、产品包装或者产品说明书上标注专利标记的，应当按照国家有关规定标明专利类别和专利号。
条件义务
-/
def check_7a93a91a588b_23 : Clause := .duty "专利权人或者被许可实施人在其产品、产品包装或者产品说明书上标注专利标记的" "" "按照国家有关规定标明专利类别和专利号"
theorem rule_7a93a91a588b_23 (f : Key → Fact) :
    evaluate check_7a93a91a588b_23 f = .opposed ↔ Opposed check_7a93a91a588b_23 f :=
  opposed_iff _ _
example : probes check_7a93a91a588b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第十七条（节选）　在医疗活动中采用现代科学技术方法的，应当有利于保持和发挥中医药特色优势。
条件义务
-/
def check_ce5961234a58_17 : Clause := .duty "在医疗活动中采用现代科学技术方法的" "" "有利于保持和发挥中医药特色优势"
theorem rule_ce5961234a58_17 (f : Key → Fact) :
    evaluate check_ce5961234a58_17 f = .opposed ↔ Opposed check_ce5961234a58_17 f :=
  opposed_iff _ _
example : probes check_ce5961234a58_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第二十一条（节选）　属于重大学生伤害事故的，学校应当立即向教育行政部门及有关部门报告。
条件义务
-/
def check_14effadbe613_21 : Clause := .duty "属于重大学生伤害事故的" "学校" "立即向教育行政部门及有关部门报告"
theorem rule_14effadbe613_21 (f : Key → Fact) :
    evaluate check_14effadbe613_21 f = .opposed ↔ Opposed check_14effadbe613_21 f :=
  opposed_iff _ _
example : probes check_14effadbe613_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第十六条（节选）　公路、水运建设工程施工单位应当对缺陷责任期内因其施工原因造成的质量问题进行处理，并依法承担相应的工程返工和维修费用。
并列义务
-/
def check_9b3bd28c1598_16 : Clause := .both "公路、水运建设工程施工单位" "对缺陷责任期内因其施工原因造成的质量问题进行处理" "依法承担相应的工程返工和维修费用"
theorem rule_9b3bd28c1598_16 (f : Key → Fact) :
    evaluate check_9b3bd28c1598_16 f = .opposed ↔ Opposed check_9b3bd28c1598_16 f :=
  opposed_iff _ _
example : probes check_9b3bd28c1598_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第二十五条（节选）　主要管理人员确需调整或者在其他项目兼职的，应当符合国家和省有关规定并征得建设单位书面同意。
条件义务
-/
def check_9b3bd28c1598_25 : Clause := .duty "主要管理人员确需调整或者在其他项目兼职的" "" "符合国家和省有关规定并征得建设单位书面同意"
theorem rule_9b3bd28c1598_25 (f : Key → Fact) :
    evaluate check_9b3bd28c1598_25 f = .opposed ↔ Opposed check_9b3bd28c1598_25 f :=
  opposed_iff _ _
example : probes check_9b3bd28c1598_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第十三条（节选）　代表建议、批评和意见涉及两个或者两个以上单位共同办理的，交办机关应当按照会办和分办两种形式进行交办。
条件义务
-/
def check_dc69ed600c13_13 : Clause := .duty "代表建议、批评和意见涉及两个或者两个以上单位共同办理的" "交办机关" "按照会办和分办两种形式进行交办"
theorem rule_dc69ed600c13_13 (f : Key → Fact) :
    evaluate check_dc69ed600c13_13 f = .opposed ↔ Opposed check_dc69ed600c13_13 f :=
  opposed_iff _ _
example : probes check_dc69ed600c13_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第十七条（节选）　代表建议、批评和意见涉及国家秘密的，承办单位应当做好保密工作。
条件义务
-/
def check_dc69ed600c13_17 : Clause := .duty "代表建议、批评和意见涉及国家秘密的" "承办单位" "做好保密工作"
theorem rule_dc69ed600c13_17 (f : Key → Fact) :
    evaluate check_dc69ed600c13_17 f = .opposed ↔ Opposed check_dc69ed600c13_17 f :=
  opposed_iff _ _
example : probes check_dc69ed600c13_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第十九条（节选）　承办单位应当在六个月内办理完毕，并向常务委员会报告办理情况。
并列义务
-/
def check_c1245f747905_19 : Clause := .both "承办单位" "在六个月内办理完毕" "向常务委员会报告办理情况"
theorem rule_c1245f747905_19 (f : Key → Fact) :
    evaluate check_c1245f747905_19 f = .opposed ↔ Opposed check_c1245f747905_19 f :=
  opposed_iff _ _
example : probes check_c1245f747905_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第十六条（节选）　分组会议和联组会议审议过程中有重大意见分歧或者其他重要情况的，有关专门委员会或者常务委员会工作机构应当向主任会议报告。
条件义务
-/
def check_4ed353778875_16 : Clause := .duty "分组会议和联组会议审议过程中有重大意见分歧或者其他重要情况的" "有关专门委员会或者常务委员会工作机构" "向主任会议报告"
theorem rule_4ed353778875_16 (f : Key → Fact) :
    evaluate check_4ed353778875_16 f = .opposed ↔ Opposed check_4ed353778875_16 f :=
  opposed_iff _ _
example : probes check_4ed353778875_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第四十六条（节选）　在专门委员会、工作委员会会议上答复的，有关专门委员会、工作委员会应当向常务委员会或者主任会议提出报告。
条件义务
-/
def check_4ed353778875_46 : Clause := .duty "在专门委员会、工作委员会会议上答复的" "有关专门委员会、工作委员会" "向常务委员会或者主任会议提出报告"
theorem rule_4ed353778875_46 (f : Key → Fact) :
    evaluate check_4ed353778875_46 f = .opposed ↔ Opposed check_4ed353778875_46 f :=
  opposed_iff _ _
example : probes check_4ed353778875_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第二十三条（节选）　因病或者其他特殊原因不能列席的，应当按照规定请假。
条件义务
-/
def check_294b2a91c307_23 : Clause := .duty "因病或者其他特殊原因不能列席的" "" "按照规定请假"
theorem rule_294b2a91c307_23 (f : Key → Fact) :
    evaluate check_294b2a91c307_23 f = .opposed ↔ Opposed check_294b2a91c307_23 f :=
  opposed_iff _ _
example : probes check_294b2a91c307_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第五十六条（节选）　在专门委员会会议上答复的，有关的专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_294b2a91c307_56 : Clause := .duty "在专门委员会会议上答复的" "有关的专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_294b2a91c307_56 (f : Key → Fact) :
    evaluate check_294b2a91c307_56 f = .opposed ↔ Opposed check_294b2a91c307_56 f :=
  opposed_iff _ _
example : probes check_294b2a91c307_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第五十九条（节选）　提供材料的单位和个人要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_294b2a91c307_59 : Clause := .duty "提供材料的单位和个人要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_294b2a91c307_59 (f : Key → Fact) :
    evaluate check_294b2a91c307_59 f = .opposed ↔ Opposed check_294b2a91c307_59 f :=
  opposed_iff _ _
example : probes check_294b2a91c307_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第二十九条（节选）　对责令限期整改或者同意延期整改的，公安机关应当对整改情况进行复查。
条件义务
-/
def check_dfb792b14ae0_29 : Clause := .duty "对责令限期整改或者同意延期整改的" "公安机关" "对整改情况进行复查"
theorem rule_dfb792b14ae0_29 (f : Key → Fact) :
    evaluate check_dfb792b14ae0_29 f = .opposed ↔ Opposed check_dfb792b14ae0_29 f :=
  opposed_iff _ _
example : probes check_dfb792b14ae0_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第三十条（节选）　对无正当理由整改未达到规定要求的，公安机关应当按照逾期不整改依法处理。
条件义务
-/
def check_dfb792b14ae0_30 : Clause := .duty "对无正当理由整改未达到规定要求的" "公安机关" "按照逾期不整改依法处理"
theorem rule_dfb792b14ae0_30 (f : Key → Fact) :
    evaluate check_dfb792b14ae0_30 f = .opposed ↔ Opposed check_dfb792b14ae0_30 f :=
  opposed_iff _ _
example : probes check_dfb792b14ae0_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第十九条（节选）　县级以上地方人民政府有关部门应当推广以金融机构保函替代现金缴纳涉企保证金，并在相关规范和办事指南中予以明确。
并列义务
-/
def check_db1269d466ad_19 : Clause := .both "县级以上地方人民政府有关部门" "推广以金融机构保函替代现金缴纳涉企保证金" "在相关规范和办事指南中予以明确"
theorem rule_db1269d466ad_19 (f : Key → Fact) :
    evaluate check_db1269d466ad_19 f = .opposed ↔ Opposed check_db1269d466ad_19 f :=
  opposed_iff _ _
example : probes check_db1269d466ad_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第三十三条（节选）　公告期内无异议的，登记机关应当为企业办理注销登记。
条件义务
-/
def check_db1269d466ad_33 : Clause := .duty "公告期内无异议的" "登记机关" "为企业办理注销登记"
theorem rule_db1269d466ad_33 (f : Key → Fact) :
    evaluate check_db1269d466ad_33 f = .opposed ↔ Opposed check_db1269d466ad_33 f :=
  opposed_iff _ _
example : probes check_db1269d466ad_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第十五条（节选）　申请人提交的申请材料不齐全或者不符合法定形式的，行政机关应当当场一次性书面告知需要补正的全部内容。
条件义务
-/
def check_7f9882335c0b_15 : Clause := .duty "申请人提交的申请材料不齐全或者不符合法定形式的" "行政机关" "当场一次性书面告知需要补正的全部内容"
theorem rule_7f9882335c0b_15 (f : Key → Fact) :
    evaluate check_7f9882335c0b_15 f = .opposed ↔ Opposed check_7f9882335c0b_15 f :=
  opposed_iff _ _
example : probes check_7f9882335c0b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第二十四条（节选）　行政许可权未集中由其他行政机关行使的，行政机关应当进驻本级政务服务大厅集中办理行政许可事项。
条件义务
-/
def check_7f9882335c0b_24 : Clause := .duty "行政许可权未集中由其他行政机关行使的" "行政机关" "进驻本级政务服务大厅集中办理行政许可事项"
theorem rule_7f9882335c0b_24 (f : Key → Fact) :
    evaluate check_7f9882335c0b_24 f = .opposed ↔ Opposed check_7f9882335c0b_24 f :=
  opposed_iff _ _
example : probes check_7f9882335c0b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第三十九条（节选）　行政机关应当依法规范相关经营服务性收费，并在一体化在线政务服务平台和政务服务大厅公示。
并列义务
-/
def check_7f9882335c0b_39 : Clause := .both "行政机关" "依法规范相关经营服务性收费" "在一体化在线政务服务平台和政务服务大厅公示"
theorem rule_7f9882335c0b_39 (f : Key → Fact) :
    evaluate check_7f9882335c0b_39 f = .opposed ↔ Opposed check_7f9882335c0b_39 f :=
  opposed_iff _ _
example : probes check_7f9882335c0b_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第二十六条（节选）　发现涉嫌违法犯罪线索的，应当及时移送有关国家机关处理。
条件义务
-/
def check_b6b5b679d27a_26 : Clause := .duty "发现涉嫌违法犯罪线索的" "" "及时移送有关国家机关处理"
theorem rule_b6b5b679d27a_26 (f : Key → Fact) :
    evaluate check_b6b5b679d27a_26 f = .opposed ↔ Opposed check_b6b5b679d27a_26 f :=
  opposed_iff _ _
example : probes check_b6b5b679d27a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第三十四条（节选）　国家机关工作人员与信访事项、信访人有直接利害关系的，应当回避。
条件义务
-/
def check_b6b5b679d27a_34 : Clause := .duty "国家机关工作人员与信访事项、信访人有直接利害关系的" "" "回避"
theorem rule_b6b5b679d27a_34 (f : Key → Fact) :
    evaluate check_b6b5b679d27a_34 f = .opposed ↔ Opposed check_b6b5b679d27a_34 f :=
  opposed_iff _ _
example : probes check_b6b5b679d27a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第三十六条（节选）　交通运输等部门在行业监管中发现有涉嫌违反治安管理行为或者涉嫌犯罪行为的，应当依法移送公安机关处理。
条件义务
-/
def check_fc8eb89f6135_36 : Clause := .duty "交通运输等部门在行业监管中发现有涉嫌违反治安管理行为或者涉嫌犯罪行为的" "" "依法移送公安机关处理"
theorem rule_fc8eb89f6135_36 (f : Key → Fact) :
    evaluate check_fc8eb89f6135_36 f = .opposed ↔ Opposed check_fc8eb89f6135_36 f :=
  opposed_iff _ _
example : probes check_fc8eb89f6135_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第二十六条（节选）　公共图书馆提供文献信息复制和开发、专题咨询、科技查新、知识产权信息查询、文创或者纪念品销售等服务收取费用的，应当依法报经县级以上地方人民政府有关部门批准。
条件义务
-/
def check_4e288de2f90d_26 : Clause := .duty "公共图书馆提供文献信息复制和开发、专题咨询、科技查新、知识产权信息查询、文创或者纪念品销售等服务收取费用的" "" "依法报经县级以上地方人民政府有关部门批准"
theorem rule_4e288de2f90d_26 (f : Key → Fact) :
    evaluate check_4e288de2f90d_26 f = .opposed ↔ Opposed check_4e288de2f90d_26 f :=
  opposed_iff _ _
example : probes check_4e288de2f90d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第九条（节选）　因行政区划调整需要变更执业区域的，有关公证机构应当报省人民政府司法行政部门重新核定。
条件义务
-/
def check_0b7b3c3720a4_9 : Clause := .duty "因行政区划调整需要变更执业区域的" "有关公证机构" "报省人民政府司法行政部门重新核定"
theorem rule_0b7b3c3720a4_9 (f : Key → Fact) :
    evaluate check_0b7b3c3720a4_9 f = .opposed ↔ Opposed check_0b7b3c3720a4_9 f :=
  opposed_iff _ _
example : probes check_0b7b3c3720a4_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第四十四条（节选）　因公证机构及其公证员的过错导致公证书被撤销的，公证机构应当按照规定退还公证费。
条件义务
-/
def check_0b7b3c3720a4_44 : Clause := .duty "因公证机构及其公证员的过错导致公证书被撤销的" "公证机构" "按照规定退还公证费"
theorem rule_0b7b3c3720a4_44 (f : Key → Fact) :
    evaluate check_0b7b3c3720a4_44 f = .opposed ↔ Opposed check_0b7b3c3720a4_44 f :=
  opposed_iff _ _
example : probes check_0b7b3c3720a4_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第二十八条（节选）　进行公路养护施工需要车辆绕行的，应当事先在绕行路口予以公告。
条件义务
-/
def check_e1ae4f51926f_28 : Clause := .duty "进行公路养护施工需要车辆绕行的" "" "事先在绕行路口予以公告"
theorem rule_e1ae4f51926f_28 (f : Key → Fact) :
    evaluate check_e1ae4f51926f_28 f = .opposed ↔ Opposed check_e1ae4f51926f_28 f :=
  opposed_iff _ _
example : probes check_e1ae4f51926f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第三十条（节选）　需要进行检测的，应当委托符合资质条件的机构进行检测。
条件义务
-/
def check_e1ae4f51926f_30 : Clause := .duty "需要进行检测的" "" "委托符合资质条件的机构进行检测"
theorem rule_e1ae4f51926f_30 (f : Key → Fact) :
    evaluate check_e1ae4f51926f_30 f = .opposed ↔ Opposed check_e1ae4f51926f_30 f :=
  opposed_iff _ _
example : probes check_e1ae4f51926f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第四十六条（节选）　因超限运输对公路造成损害的，应当依法承担赔偿责任。
条件义务
-/
def check_e1ae4f51926f_46 : Clause := .duty "因超限运输对公路造成损害的" "" "依法承担赔偿责任"
theorem rule_e1ae4f51926f_46 (f : Key → Fact) :
    evaluate check_e1ae4f51926f_46 f = .opposed ↔ Opposed check_e1ae4f51926f_46 f :=
  opposed_iff _ _
example : probes check_e1ae4f51926f_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第七十五条（节选）　损坏、占用、利用公路、公路附属设施或者公路用地的，应当依法给予赔偿或者补偿。
条件义务
-/
def check_e1ae4f51926f_75 : Clause := .duty "损坏、占用、利用公路、公路附属设施或者公路用地的" "" "依法给予赔偿或者补偿"
theorem rule_e1ae4f51926f_75 (f : Key → Fact) :
    evaluate check_e1ae4f51926f_75 f = .opposed ↔ Opposed check_e1ae4f51926f_75 f :=
  opposed_iff _ _
example : probes check_e1ae4f51926f_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第五十一条（节选）　卫生健康部门应当给予支持，并提供便利。
并列义务
-/
def check_56e31841522b_51 : Clause := .both "卫生健康部门" "给予支持" "提供便利"
theorem rule_56e31841522b_51 (f : Key → Fact) :
    evaluate check_56e31841522b_51 f = .opposed ↔ Opposed check_56e31841522b_51 f :=
  opposed_iff _ _
example : probes check_56e31841522b_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第六十五条（节选）　民政等相关部门应当对养老服务志愿者进行专业培训，并提供相关便利。
并列义务
-/
def check_56e31841522b_65 : Clause := .both "民政等相关部门" "对养老服务志愿者进行专业培训" "提供相关便利"
theorem rule_56e31841522b_65 (f : Key → Fact) :
    evaluate check_56e31841522b_65 f = .opposed ↔ Opposed check_56e31841522b_65 f :=
  opposed_iff _ _
example : probes check_56e31841522b_65 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第二十六条（节选）　船舶造成渔业水体污染事故的，应当立即向事故发生地的渔业渔政主管部门报告。
条件义务
-/
def check_7881c7da7e2e_26 : Clause := .duty "船舶造成渔业水体污染事故的" "" "立即向事故发生地的渔业渔政主管部门报告"
theorem rule_7881c7da7e2e_26 (f : Key → Fact) :
    evaluate check_7881c7da7e2e_26 f = .opposed ↔ Opposed check_7881c7da7e2e_26 f :=
  opposed_iff _ _
example : probes check_7881c7da7e2e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第十一条（节选）　农业机械生产者、销售者因农业机械或者零配件质量问题给使用者、他人人身财产造成损害的，应当依法赔偿。
条件义务
-/
def check_911b9463b56c_11 : Clause := .duty "农业机械生产者、销售者因农业机械或者零配件质量问题给使用者、他人人身财产造成损害的" "" "依法赔偿"
theorem rule_911b9463b56c_11 (f : Key → Fact) :
    evaluate check_911b9463b56c_11 f = .opposed ↔ Opposed check_911b9463b56c_11 f :=
  opposed_iff _ _
example : probes check_911b9463b56c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第三十条（节选）　农业机械安全监督管理执法人员在安全监督检查和安全检验中发现事故隐患的，应当告知其所有人停止使用并及时排除隐患。
条件义务
-/
def check_911b9463b56c_30 : Clause := .duty "农业机械安全监督管理执法人员在安全监督检查和安全检验中发现事故隐患的" "" "告知其所有人停止使用并及时排除隐患"
theorem rule_911b9463b56c_30 (f : Key → Fact) :
    evaluate check_911b9463b56c_30 f = .opposed ↔ Opposed check_911b9463b56c_30 f :=
  opposed_iff _ _
example : probes check_911b9463b56c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第三十五条（节选）　农业机械事故处理完毕或者农业机械事故肇事方提供担保的，农业机械化主管部门应当及时退还扣押的农业机械以及证书、牌照、操作证件。
条件义务
-/
def check_911b9463b56c_35 : Clause := .duty "农业机械事故处理完毕或者农业机械事故肇事方提供担保的" "农业机械化主管部门" "及时退还扣押的农业机械以及证书、牌照、操作证件"
theorem rule_911b9463b56c_35 (f : Key → Fact) :
    evaluate check_911b9463b56c_35 f = .opposed ↔ Opposed check_911b9463b56c_35 f :=
  opposed_iff _ _
example : probes check_911b9463b56c_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第二十七条（节选）　对农业生物生长造成有害影响的，排放单位必须采取治理措施。
条件义务
-/
def check_65d92ce3a959_27 : Clause := .duty "对农业生物生长造成有害影响的" "排放单位" "采取治理措施"
theorem rule_65d92ce3a959_27 (f : Key → Fact) :
    evaluate check_65d92ce3a959_27 f = .opposed ↔ Opposed check_65d92ce3a959_27 f :=
  opposed_iff _ _
example : probes check_65d92ce3a959_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第二条（节选）　食品安全法律、法规对食用农产品的市场销售、有关质量安全标准的制定、有关安全信息的公布和农业投入品已经作出规定的，应当遵守其规定。
条件义务
-/
def check_712c51b3bf79_2 : Clause := .duty "食品安全法律、法规对食用农产品的市场销售、有关质量安全标准的制定、有关安全信息的公布和农业投入品已经作出规定的" "" "遵守其规定"
theorem rule_712c51b3bf79_2 (f : Key → Fact) :
    evaluate check_712c51b3bf79_2 f = .opposed ↔ Opposed check_712c51b3bf79_2 f :=
  opposed_iff _ _
example : probes check_712c51b3bf79_2 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第二十四条（节选）　采取航空作业等方式施用农药的，应当采取措施防止污染周边环境和其他种植区域。
条件义务
-/
def check_712c51b3bf79_24 : Clause := .duty "采取航空作业等方式施用农药的" "" "采取措施防止污染周边环境和其他种植区域"
theorem rule_712c51b3bf79_24 (f : Key → Fact) :
    evaluate check_712c51b3bf79_24 f = .opposed ↔ Opposed check_712c51b3bf79_24 f :=
  opposed_iff _ _
example : probes check_712c51b3bf79_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第四十二条（节选）　依照市场管理规定或者与销售者签订的协议进行销毁或者无害化处理的，应当如实记录、留存相关信息资料。
条件义务
-/
def check_712c51b3bf79_42 : Clause := .duty "依照市场管理规定或者与销售者签订的协议进行销毁或者无害化处理的" "" "如实记录、留存相关信息资料"
theorem rule_712c51b3bf79_42 (f : Key → Fact) :
    evaluate check_712c51b3bf79_42 f = .opposed ↔ Opposed check_712c51b3bf79_42 f :=
  opposed_iff _ _
example : probes check_712c51b3bf79_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第二十六条（节选）　影响道路交通安全的，应当依法征得公安机关交通管理部门同意。
条件义务
-/
def check_d1053381eeca_26 : Clause := .duty "影响道路交通安全的" "" "依法征得公安机关交通管理部门同意"
theorem rule_d1053381eeca_26 (f : Key → Fact) :
    evaluate check_d1053381eeca_26 f = .opposed ↔ Opposed check_d1053381eeca_26 f :=
  opposed_iff _ _
example : probes check_d1053381eeca_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第十九条（节选）　连片承包地的土地经营权集中流转的，应当切实保护承包户的流转自主权。
条件义务
-/
def check_39d80c234802_19 : Clause := .duty "连片承包地的土地经营权集中流转的" "" "切实保护承包户的流转自主权"
theorem rule_39d80c234802_19 (f : Key → Fact) :
    evaluate check_39d80c234802_19 f = .opposed ↔ Opposed check_39d80c234802_19 f :=
  opposed_iff _ _
example : probes check_39d80c234802_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第二十七条（节选）　兴办乡镇企业经依法批准使用本集体经济组织农户承包地的，应当按照国家征用农村集体土地的安置补偿标准给予被占地承包户补偿。
条件义务
-/
def check_39d80c234802_27 : Clause := .duty "兴办乡镇企业经依法批准使用本集体经济组织农户承包地的" "" "按照国家征用农村集体土地的安置补偿标准给予被占地承包户补偿"
theorem rule_39d80c234802_27 (f : Key → Fact) :
    evaluate check_39d80c234802_27 f = .opposed ↔ Opposed check_39d80c234802_27 f :=
  opposed_iff _ _
example : probes check_39d80c234802_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第三十六条（节选）　需要更新改造的，应当纳入年度计划。
条件义务
-/
def check_f9e081984c0b_36 : Clause := .duty "需要更新改造的" "" "纳入年度计划"
theorem rule_f9e081984c0b_36 (f : Key → Fact) :
    evaluate check_f9e081984c0b_36 f = .opposed ↔ Opposed check_f9e081984c0b_36 f :=
  opposed_iff _ _
example : probes check_f9e081984c0b_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第九条（节选）　农民专业合作社法定登记事项变更的，应当依法申请变更登记。
条件义务
-/
def check_fdf7ffda665f_9 : Clause := .duty "农民专业合作社法定登记事项变更的" "" "依法申请变更登记"
theorem rule_fdf7ffda665f_9 (f : Key → Fact) :
    evaluate check_fdf7ffda665f_9 f = .opposed ↔ Opposed check_fdf7ffda665f_9 f :=
  opposed_iff _ _
example : probes check_fdf7ffda665f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第二十一条（节选）　登记机关和农业农村等有关部门发现农民专业合作社无农民成员实际参与、无实质性生产经营活动或者停止运营的，应当会同乡镇人民政府（街道办事处）引导其自主申请注销登记。
条件义务
-/
def check_fdf7ffda665f_21 : Clause := .duty "登记机关和农业农村等有关部门发现农民专业合作社无农民成员实际参与、无实质性生产经营活动或者停止运营的" "" "会同乡镇人民政府（街道办事处）引导其自主申请注销登记"
theorem rule_fdf7ffda665f_21 (f : Key → Fact) :
    evaluate check_fdf7ffda665f_21 f = .opposed ↔ Opposed check_fdf7ffda665f_21 f :=
  opposed_iff _ _
example : probes check_fdf7ffda665f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第三十九条（节选）　不列入会议议程的，应当在两个月内向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_b6c8d2f959a6_39 : Clause := .duty "不列入会议议程的" "" "在两个月内向常务委员会会议报告或者向提案人说明"
theorem rule_b6c8d2f959a6_39 (f : Key → Fact) :
    evaluate check_b6c8d2f959a6_39 f = .opposed ↔ Opposed check_b6c8d2f959a6_39 f :=
  opposed_iff _ _
example : probes check_b6c8d2f959a6_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第四十八条（节选）　对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的，应当向有关专门委员会或者常务委员会工作机构反馈。
条件义务
-/
def check_b6c8d2f959a6_48 : Clause := .duty "对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的" "" "向有关专门委员会或者常务委员会工作机构反馈"
theorem rule_b6c8d2f959a6_48 (f : Key → Fact) :
    evaluate check_b6c8d2f959a6_48 f = .opposed ↔ Opposed check_b6c8d2f959a6_48 f :=
  opposed_iff _ _
example : probes check_b6c8d2f959a6_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第八十六条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_b6c8d2f959a6_86 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_b6c8d2f959a6_86 (f : Key → Fact) :
    evaluate check_b6c8d2f959a6_86 f = .opposed ↔ Opposed check_b6c8d2f959a6_86 f :=
  opposed_iff _ _
example : probes check_b6c8d2f959a6_86 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第二十四条（节选）　用人单位安排劳动者从事经劳动行政部门批准的特殊工时工作制岗位劳动的，应当在劳动合同中约定或者事先征得劳动者的书面同意。
条件义务
-/
def check_8878110c6bcf_24 : Clause := .duty "用人单位安排劳动者从事经劳动行政部门批准的特殊工时工作制岗位劳动的" "" "在劳动合同中约定或者事先征得劳动者的书面同意"
theorem rule_8878110c6bcf_24 (f : Key → Fact) :
    evaluate check_8878110c6bcf_24 f = .opposed ↔ Opposed check_8878110c6bcf_24 f :=
  opposed_iff _ _
example : probes check_8878110c6bcf_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第三十八条（节选）　劳务派遣单位跨地区派遣劳动者的，应当为被派遣劳动者在用工单位所在地办理社会保险。
条件义务
-/
def check_8878110c6bcf_38 : Clause := .duty "劳务派遣单位跨地区派遣劳动者的" "" "为被派遣劳动者在用工单位所在地办理社会保险"
theorem rule_8878110c6bcf_38 (f : Key → Fact) :
    evaluate check_8878110c6bcf_38 f = .opposed ↔ Opposed check_8878110c6bcf_38 f :=
  opposed_iff _ _
example : probes check_8878110c6bcf_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第十三条（节选）　有关部门履行职责确需使用基本医疗保险参保信息的，医疗保障行政部门、医疗保障经办机构应当及时共享。
条件义务
-/
def check_270edf5e71bd_13 : Clause := .duty "有关部门履行职责确需使用基本医疗保险参保信息的" "医疗保障行政部门、医疗保障经办机构" "及时共享"
theorem rule_270edf5e71bd_13 (f : Key → Fact) :
    evaluate check_270edf5e71bd_13 f = .opposed ↔ Opposed check_270edf5e71bd_13 f :=
  opposed_iff _ _
example : probes check_270edf5e71bd_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第十四条（节选）　灵活就业人员参加职工基本医疗保险的，应当按时向税务机关缴纳基本医疗保险费。
条件义务
-/
def check_270edf5e71bd_14 : Clause := .duty "灵活就业人员参加职工基本医疗保险的" "" "按时向税务机关缴纳基本医疗保险费"
theorem rule_270edf5e71bd_14 (f : Key → Fact) :
    evaluate check_270edf5e71bd_14 f = .opposed ↔ Opposed check_270edf5e71bd_14 f :=
  opposed_iff _ _
example : probes check_270edf5e71bd_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第十九条（节选）　参保人员出国定居、死亡的，医疗保障经办机构应当按照规定及时终止参保关系。
条件义务
-/
def check_270edf5e71bd_19 : Clause := .duty "参保人员出国定居、死亡的" "医疗保障经办机构" "按照规定及时终止参保关系"
theorem rule_270edf5e71bd_19 (f : Key → Fact) :
    evaluate check_270edf5e71bd_19 f = .opposed ↔ Opposed check_270edf5e71bd_19 f :=
  opposed_iff _ _
example : probes check_270edf5e71bd_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第六十六条（节选）　医疗保障行政部门发现侵占、挪用医疗保障基金或者骗取医疗保障基金支出等情形的，应当及时向本级人民政府和上一级医疗保障行政部门书面报告。
条件义务
-/
def check_270edf5e71bd_66 : Clause := .duty "医疗保障行政部门发现侵占、挪用医疗保障基金或者骗取医疗保障基金支出等情形的" "" "及时向本级人民政府和上一级医疗保障行政部门书面报告"
theorem rule_270edf5e71bd_66 (f : Key → Fact) :
    evaluate check_270edf5e71bd_66 f = .opposed ↔ Opposed check_270edf5e71bd_66 f :=
  opposed_iff _ _
example : probes check_270edf5e71bd_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第二十三条（节选）　发生重大医疗纠纷的，医疗机构应当按照规定向所在地卫生健康行政部门和公安机关报告。
条件义务
-/
def check_140d761491b5_23 : Clause := .duty "发生重大医疗纠纷的" "医疗机构" "按照规定向所在地卫生健康行政部门和公安机关报告"
theorem rule_140d761491b5_23 (f : Key → Fact) :
    evaluate check_140d761491b5_23 f = .opposed ↔ Opposed check_140d761491b5_23 f :=
  opposed_iff _ _
example : probes check_140d761491b5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第三十六条（节选）　当事人一方明确拒绝调解的，不得调解。
条件禁止
-/
def check_140d761491b5_36 : Clause := .ban "当事人一方明确拒绝调解的" "" "调解"
theorem rule_140d761491b5_36 (f : Key → Fact) :
    evaluate check_140d761491b5_36 f = .opposed ↔ Opposed check_140d761491b5_36 f :=
  opposed_iff _ _
example : probes check_140d761491b5_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第五十三条（节选）　需要保险理赔的，医疗机构应当如实向承保机构提供医疗纠纷的有关情况。
条件义务
-/
def check_140d761491b5_53 : Clause := .duty "需要保险理赔的" "医疗机构" "如实向承保机构提供医疗纠纷的有关情况"
theorem rule_140d761491b5_53 (f : Key → Fact) :
    evaluate check_140d761491b5_53 f = .opposed ↔ Opposed check_140d761491b5_53 f :=
  opposed_iff _ _
example : probes check_140d761491b5_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第五条（节选）　未成年人、孕期和哺乳期的妇女、老年人、残疾人、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_dd8c7fba045f_5 : Clause := .duty "未成年人、孕期和哺乳期的妇女、老年人、残疾人、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_dd8c7fba045f_5 (f : Key → Fact) :
    evaluate check_dd8c7fba045f_5 f = .opposed ↔ Opposed check_dd8c7fba045f_5 f :=
  opposed_iff _ _
example : probes check_dd8c7fba045f_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第五条（节选）　鉴定机构不具备法人资格的，设立该鉴定机构的法人或者其他组织应当保障鉴定机构及鉴定人开展司法鉴定活动的独立性和公正性。
条件义务
-/
def check_8fa0cd95c18d_5 : Clause := .duty "鉴定机构不具备法人资格的" "设立该鉴定机构的法人或者其他组织" "保障鉴定机构及鉴定人开展司法鉴定活动的独立性和公正性"
theorem rule_8fa0cd95c18d_5 (f : Key → Fact) :
    evaluate check_8fa0cd95c18d_5 f = .opposed ↔ Opposed check_8fa0cd95c18d_5 f :=
  opposed_iff _ _
example : probes check_8fa0cd95c18d_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第十四条（节选）　有效期届满需要继续从事司法鉴定业务的，应当在届满三十日前提出延续申请。
条件义务
-/
def check_8fa0cd95c18d_14 : Clause := .duty "有效期届满需要继续从事司法鉴定业务的" "" "在届满三十日前提出延续申请"
theorem rule_8fa0cd95c18d_14 (f : Key → Fact) :
    evaluate check_8fa0cd95c18d_14 f = .opposed ↔ Opposed check_8fa0cd95c18d_14 f :=
  opposed_iff _ _
example : probes check_8fa0cd95c18d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第三十四条（节选）　当事人对司法鉴定意见有异议的，应当向办案机关提出。
条件义务
-/
def check_8fa0cd95c18d_34 : Clause := .duty "当事人对司法鉴定意见有异议的" "" "向办案机关提出"
theorem rule_8fa0cd95c18d_34 (f : Key → Fact) :
    evaluate check_8fa0cd95c18d_34 f = .opposed ↔ Opposed check_8fa0cd95c18d_34 f :=
  opposed_iff _ _
example : probes check_8fa0cd95c18d_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第三十六条（节选）　法律援助受援人交纳司法鉴定费有困难的，鉴定机构应当缓收、减收或者免收。
条件义务
-/
def check_8fa0cd95c18d_36 : Clause := .duty "法律援助受援人交纳司法鉴定费有困难的" "鉴定机构" "缓收、减收或者免收"
theorem rule_8fa0cd95c18d_36 (f : Key → Fact) :
    evaluate check_8fa0cd95c18d_36 f = .opposed ↔ Opposed check_8fa0cd95c18d_36 f :=
  opposed_iff _ _
example : probes check_8fa0cd95c18d_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第十四条（节选）　不具备法律、法规规定的任职资格的，不得提请人大常委会任命其担任相应职务。
条件禁止
-/
def check_b945cfbd49e3_14 : Clause := .ban "不具备法律、法规规定的任职资格的" "" "提请人大常委会任命其担任相应职务"
theorem rule_b945cfbd49e3_14 (f : Key → Fact) :
    evaluate check_b945cfbd49e3_14 f = .opposed ↔ Opposed check_b945cfbd49e3_14 f :=
  opposed_iff _ _
example : probes check_b945cfbd49e3_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第三十一条（节选）　相关委员会应当自分送之日起一个月内研究提出意见，并向备案审查工作机构书面反馈。
并列义务
-/
def check_9e5d8d8cfb92_31 : Clause := .both "相关委员会" "自分送之日起一个月内研究提出意见" "向备案审查工作机构书面反馈"
theorem rule_9e5d8d8cfb92_31 (f : Key → Fact) :
    evaluate check_9e5d8d8cfb92_31 f = .opposed ↔ Opposed check_9e5d8d8cfb92_31 f :=
  opposed_iff _ _
example : probes check_9e5d8d8cfb92_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第三十四条（节选）　在选民补正榜公布之前取得联系的，应当列入选民名单。
条件义务
-/
def check_85a0262c198f_34 : Clause := .duty "在选民补正榜公布之前取得联系的" "" "列入选民名单"
theorem rule_85a0262c198f_34 (f : Key → Fact) :
    evaluate check_85a0262c198f_34 f = .opposed ↔ Opposed check_85a0262c198f_34 f :=
  opposed_iff _ _
example : probes check_85a0262c198f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第三十五条（节选）　实行凭选民证参加投票选举的，应当发给选民证。
条件义务
-/
def check_85a0262c198f_35 : Clause := .duty "实行凭选民证参加投票选举的" "" "发给选民证"
theorem rule_85a0262c198f_35 (f : Key → Fact) :
    evaluate check_85a0262c198f_35 f = .opposed ↔ Opposed check_85a0262c198f_35 f :=
  opposed_iff _ _
example : probes check_85a0262c198f_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第四十一条（节选）　如果本选区对正式代表候选人不能形成较为一致意见的，应当进行预选。
条件义务
-/
def check_85a0262c198f_41 : Clause := .duty "如果本选区对正式代表候选人不能形成较为一致意见的" "" "进行预选"
theorem rule_85a0262c198f_41 (f : Key → Fact) :
    evaluate check_85a0262c198f_41 f = .opposed ↔ Opposed check_85a0262c198f_41 f :=
  opposed_iff _ _
example : probes check_85a0262c198f_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第六十条（节选）　辞职请求被接受的，应当公告原选区选民。
条件义务
-/
def check_85a0262c198f_60 : Clause := .duty "辞职请求被接受的" "" "公告原选区选民"
theorem rule_85a0262c198f_60 (f : Key → Fact) :
    evaluate check_85a0262c198f_60 f = .opposed ↔ Opposed check_85a0262c198f_60 f :=
  opposed_iff _ _
example : probes check_85a0262c198f_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第十三条（节选）　产生、收集、贮存、运输、利用、处置工业固体废物、建筑垃圾的单位和其他生产经营者转移工业固体废物、建筑垃圾的，应当按照国家和省有关规定在固体废物污染防治信息平台填写、运行电子转移联单。
条件义务
-/
def check_b3896a6eb331_13 : Clause := .duty "产生、收集、贮存、运输、利用、处置工业固体废物、建筑垃圾的单位和其他生产经营者转移工业固体废物、建筑垃圾的" "" "按照国家和省有关规定在固体废物污染防治信息平台填写、运行电子转移联单"
theorem rule_b3896a6eb331_13 (f : Key → Fact) :
    evaluate check_b3896a6eb331_13 f = .opposed ↔ Opposed check_b3896a6eb331_13 f :=
  opposed_iff _ _
example : probes check_b3896a6eb331_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第二十四条（节选）　省生态环境主管部门应当确定本行政区域尾矿库分类分级环境监督管理清单，并加强监督管理。
并列义务
-/
def check_b3896a6eb331_24 : Clause := .both "省生态环境主管部门" "确定本行政区域尾矿库分类分级环境监督管理清单" "加强监督管理"
theorem rule_b3896a6eb331_24 (f : Key → Fact) :
    evaluate check_b3896a6eb331_24 f = .opposed ↔ Opposed check_b3896a6eb331_24 f :=
  opposed_iff _ _
example : probes check_b3896a6eb331_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第四十五条（节选）　建设单位、工程施工单位应当对盾构施工过程中产生的工程渣土进行检测，并按照相关技术规程等进行处置。
并列义务
-/
def check_b3896a6eb331_45 : Clause := .both "建设单位、工程施工单位" "对盾构施工过程中产生的工程渣土进行检测" "按照相关技术规程等进行处置"
theorem rule_b3896a6eb331_45 (f : Key → Fact) :
    evaluate check_b3896a6eb331_45 f = .opposed ↔ Opposed check_b3896a6eb331_45 f :=
  opposed_iff _ _
example : probes check_b3896a6eb331_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第四十七条（节选）　无法在施工现场进行资源化利用的，应当及时清运至其他指定处置场所或者委托具备相应能力的建筑垃圾处置企业进行再生利用。
条件义务
-/
def check_b3896a6eb331_47 : Clause := .duty "无法在施工现场进行资源化利用的" "" "及时清运至其他指定处置场所或者委托具备相应能力的建筑垃圾处置企业进行再生利用"
theorem rule_b3896a6eb331_47 (f : Key → Fact) :
    evaluate check_b3896a6eb331_47 f = .opposed ↔ Opposed check_b3896a6eb331_47 f :=
  opposed_iff _ _
example : probes check_b3896a6eb331_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第六十一条（节选）　属于危险废物的，应当按照危险废物管理。
条件义务
-/
def check_b3896a6eb331_61 : Clause := .duty "属于危险废物的" "" "按照危险废物管理"
theorem rule_b3896a6eb331_61 (f : Key → Fact) :
    evaluate check_b3896a6eb331_61 f = .opposed ↔ Opposed check_b3896a6eb331_61 f :=
  opposed_iff _ _
example : probes check_b3896a6eb331_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第六十四条（节选）　利用污泥的，不得造成二次污染。
条件禁止
-/
def check_b3896a6eb331_64 : Clause := .ban "利用污泥的" "" "造成二次污染"
theorem rule_b3896a6eb331_64 (f : Key → Fact) :
    evaluate check_b3896a6eb331_64 f = .opposed ↔ Opposed check_b3896a6eb331_64 f :=
  opposed_iff _ _
example : probes check_b3896a6eb331_64 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第七十一条（节选）　转移危险废物的，应当按照国家和省有关规定在固体废物污染防治信息平台填写、运行危险废物电子转移联单。
条件义务
-/
def check_b3896a6eb331_71 : Clause := .duty "转移危险废物的" "" "按照国家和省有关规定在固体废物污染防治信息平台填写、运行危险废物电子转移联单"
theorem rule_b3896a6eb331_71 (f : Key → Fact) :
    evaluate check_b3896a6eb331_71 f = .opposed ↔ Opposed check_b3896a6eb331_71 f :=
  opposed_iff _ _
example : probes check_b3896a6eb331_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第七十四条（节选）　通过水泥窑等设施协同处置危险废物的，应当符合国家标准。
条件义务
-/
def check_b3896a6eb331_74 : Clause := .duty "通过水泥窑等设施协同处置危险废物的" "" "符合国家标准"
theorem rule_b3896a6eb331_74 (f : Key → Fact) :
    evaluate check_b3896a6eb331_74 f = .opposed ↔ Opposed check_b3896a6eb331_74 f :=
  opposed_iff _ _
example : probes check_b3896a6eb331_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第三十六条（节选）　设区的市、县（市、区）人民政府拟征收土地的，应当开展拟征收土地现状调查和社会稳定风险评估。
条件义务
-/
def check_9ab3ca9b6267_36 : Clause := .duty "设区的市、县（市、区）人民政府拟征收土地的" "" "开展拟征收土地现状调查和社会稳定风险评估"
theorem rule_9ab3ca9b6267_36 (f : Key → Fact) :
    evaluate check_9ab3ca9b6267_36 f = .opposed ↔ Opposed check_9ab3ca9b6267_36 f :=
  opposed_iff _ _
example : probes check_9ab3ca9b6267_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第三十八条（节选）　个别确实难以达成协议的，应当在申请征收土地时如实说明。
条件义务
-/
def check_9ab3ca9b6267_38 : Clause := .duty "个别确实难以达成协议的" "" "在申请征收土地时如实说明"
theorem rule_9ab3ca9b6267_38 (f : Key → Fact) :
    evaluate check_9ab3ca9b6267_38 f = .opposed ↔ Opposed check_9ab3ca9b6267_38 f :=
  opposed_iff _ _
example : probes check_9ab3ca9b6267_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第四十八条（节选）　造成农用地等级下降的，应当给予补偿。
条件义务
-/
def check_9ab3ca9b6267_48 : Clause := .duty "造成农用地等级下降的" "" "给予补偿"
theorem rule_9ab3ca9b6267_48 (f : Key → Fact) :
    evaluate check_9ab3ca9b6267_48 f = .opposed ↔ Opposed check_9ab3ca9b6267_48 f :=
  opposed_iff _ _
example : probes check_9ab3ca9b6267_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第五十九条（节选）　经批准易地建造住宅的，应当将原宅基地交还原农村集体经济组织。
条件义务
-/
def check_9ab3ca9b6267_59 : Clause := .duty "经批准易地建造住宅的" "" "将原宅基地交还原农村集体经济组织"
theorem rule_9ab3ca9b6267_59 (f : Key → Fact) :
    evaluate check_9ab3ca9b6267_59 f = .opposed ↔ Opposed check_9ab3ca9b6267_59 f :=
  opposed_iff _ _
example : probes check_9ab3ca9b6267_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第六十一条（节选）　设区的市、县（市）人民政府应当依法定期确定、公布当地城乡统一的公示地价体系，并根据公示地价和土地资产处置、配置规则制定出让最低价标准。
并列义务
-/
def check_9ab3ca9b6267_61 : Clause := .both "设区的市、县（市）人民政府" "依法定期确定、公布当地城乡统一的公示地价体系" "根据公示地价和土地资产处置、配置规则制定出让最低价标准"
theorem rule_9ab3ca9b6267_61 (f : Key → Fact) :
    evaluate check_9ab3ca9b6267_61 f = .opposed ↔ Opposed check_9ab3ca9b6267_61 f :=
  opposed_iff _ _
example : probes check_9ab3ca9b6267_61 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第二十六条（节选）　农业农村主管部门应当会同生态环境等有关部门建立农业投入品包装废弃物、农用薄膜、过期报废农药等农业废物回收、贮运、综合利用和无害化处置的网络，并加强监督管理。
并列义务
-/
def check_0a2b1f5bf235_26 : Clause := .both "农业农村主管部门" "会同生态环境等有关部门建立农业投入品包装废弃物、农用薄膜、过期报废农药等农业废物回收、贮运、综合利用和无害化处置的网络" "加强监督管理"
theorem rule_0a2b1f5bf235_26 (f : Key → Fact) :
    evaluate check_0a2b1f5bf235_26 f = .opposed ↔ Opposed check_0a2b1f5bf235_26 f :=
  opposed_iff _ _
example : probes check_0a2b1f5bf235_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第三十九条（节选）　未开展土壤污染状况调查的，不得开垦为耕地。
条件禁止
-/
def check_0a2b1f5bf235_39 : Clause := .ban "未开展土壤污染状况调查的" "" "开垦为耕地"
theorem rule_0a2b1f5bf235_39 (f : Key → Fact) :
    evaluate check_0a2b1f5bf235_39 f = .opposed ↔ Opposed check_0a2b1f5bf235_39 f :=
  opposed_iff _ _
example : probes check_0a2b1f5bf235_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第五十条（节选）　风险管控、修复活动排放废水的，应当按照规定进行处理。
条件义务
-/
def check_0a2b1f5bf235_50 : Clause := .duty "风险管控、修复活动排放废水的" "" "按照规定进行处理"
theorem rule_0a2b1f5bf235_50 (f : Key → Fact) :
    evaluate check_0a2b1f5bf235_50 f = .opposed ↔ Opposed check_0a2b1f5bf235_50 f :=
  opposed_iff _ _
example : probes check_0a2b1f5bf235_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第五十四条（节选）　对已经发放建设工程规划许可证的居住、公共管理与公共服务等用地周边存在污染地块的，应当依法在污染地块风险管控和修复达到风险管控、修复目标后再投入使用。
条件义务
-/
def check_0a2b1f5bf235_54 : Clause := .duty "对已经发放建设工程规划许可证的居住、公共管理与公共服务等用地周边存在污染地块的" "" "依法在污染地块风险管控和修复达到风险管控、修复目标后再投入使用"
theorem rule_0a2b1f5bf235_54 (f : Key → Fact) :
    evaluate check_0a2b1f5bf235_54 f = .opposed ↔ Opposed check_0a2b1f5bf235_54 f :=
  opposed_iff _ _
example : probes check_0a2b1f5bf235_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第七十条（节选）　移出建设用地土壤污染风险管控和修复名录的地块开发为商品房的，开发商应当在房产销售时公开地块土壤污染状况和治理修复信息。
条件义务
-/
def check_0a2b1f5bf235_70 : Clause := .duty "移出建设用地土壤污染风险管控和修复名录的地块开发为商品房的" "开发商" "在房产销售时公开地块土壤污染状况和治理修复信息"
theorem rule_0a2b1f5bf235_70 (f : Key → Fact) :
    evaluate check_0a2b1f5bf235_70 f = .opposed ↔ Opposed check_0a2b1f5bf235_70 f :=
  opposed_iff _ _
example : probes check_0a2b1f5bf235_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第九条（节选）　因行政区划变更、城乡建设、自然变化或者村民委员会、居民委员会调整等原因导致地名名实不符的，应当及时更名。
条件义务
-/
def check_fb58d434371f_9 : Clause := .duty "因行政区划变更、城乡建设、自然变化或者村民委员会、居民委员会调整等原因导致地名名实不符的" "" "及时更名"
theorem rule_fb58d434371f_9 (f : Key → Fact) :
    evaluate check_fb58d434371f_9 f = .opposed ↔ Opposed check_fb58d434371f_9 f :=
  opposed_iff _ _
example : probes check_fb58d434371f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第十四条（节选）　因前两款规定情形导致相关证件的地名信息变更的，有关部门应当在各自职责范围内免费提供换发证件、变更信息等服务。
条件义务
-/
def check_fb58d434371f_14 : Clause := .duty "因前两款规定情形导致相关证件的地名信息变更的" "有关部门" "在各自职责范围内免费提供换发证件、变更信息等服务"
theorem rule_fb58d434371f_14 (f : Key → Fact) :
    evaluate check_fb58d434371f_14 f = .opposed ↔ Opposed check_fb58d434371f_14 f :=
  opposed_iff _ _
example : probes check_fb58d434371f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第三十一条（节选）　确需对地名保护名录中涉及的地理实体予以拆除或者迁移的，有关部门应当会同民政部门制定相应的地名保护方案。
条件义务
-/
def check_fb58d434371f_31 : Clause := .duty "确需对地名保护名录中涉及的地理实体予以拆除或者迁移的" "有关部门" "会同民政部门制定相应的地名保护方案"
theorem rule_fb58d434371f_31 (f : Key → Fact) :
    evaluate check_fb58d434371f_31 f = .opposed ↔ Opposed check_fb58d434371f_31 f :=
  opposed_iff _ _
example : probes check_fb58d434371f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第三十二条（节选）　行业自律组织发现地方金融组织会员涉嫌违反国家和省有关金融监督管理规定的，应当及时向地方金融监督管理部门报告。
条件义务
-/
def check_76758f2bcbd7_32 : Clause := .duty "行业自律组织发现地方金融组织会员涉嫌违反国家和省有关金融监督管理规定的" "" "及时向地方金融监督管理部门报告"
theorem rule_76758f2bcbd7_32 (f : Key → Fact) :
    evaluate check_76758f2bcbd7_32 f = .opposed ↔ Opposed check_76758f2bcbd7_32 f :=
  opposed_iff _ _
example : probes check_76758f2bcbd7_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第二十二条（节选）　已在山体资源特殊保护区内开山采石、露天采矿、工程取土、设置固体废弃物堆放场所的，应当限期停止、整治。
条件义务
-/
def check_e47db444bd04_22 : Clause := .duty "已在山体资源特殊保护区内开山采石、露天采矿、工程取土、设置固体废弃物堆放场所的" "" "限期停止、整治"
theorem rule_e47db444bd04_22 (f : Key → Fact) :
    evaluate check_e47db444bd04_22 f = .opposed ↔ Opposed check_e47db444bd04_22 f :=
  opposed_iff _ _
example : probes check_e47db444bd04_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第十六条（节选）　新建、改建、扩建的建筑物对水压要求超过城乡供水管网正常服务压力的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_447d787a3cf1_16 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城乡供水管网正常服务压力的" "建设单位" "配套建设二次供水设施"
theorem rule_447d787a3cf1_16 (f : Key → Fact) :
    evaluate check_447d787a3cf1_16 f = .opposed ↔ Opposed check_447d787a3cf1_16 f :=
  opposed_iff _ _
example : probes check_447d787a3cf1_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第十八条（节选）　对已经建成的居民住宅的输配水管网、二次供水设施及户表工程需要改造的，设区的市、县（市、区）人民政府应当组织城乡供水等相关部门编制改造计划并组织实施。
条件义务
-/
def check_447d787a3cf1_18 : Clause := .duty "对已经建成的居民住宅的输配水管网、二次供水设施及户表工程需要改造的" "设区的市、县（市、区）人民政府" "组织城乡供水等相关部门编制改造计划并组织实施"
theorem rule_447d787a3cf1_18 (f : Key → Fact) :
    evaluate check_447d787a3cf1_18 f = .opposed ↔ Opposed check_447d787a3cf1_18 f :=
  opposed_iff _ _
example : probes check_447d787a3cf1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第二十一条（节选）　组织编制机关应当向本级人民代表大会常务委员会、镇人民代表大会和审批机关提出评估报告，并附具征求意见的情况。
并列义务
-/
def check_29cc7912d1b1_21 : Clause := .both "组织编制机关" "向本级人民代表大会常务委员会、镇人民代表大会和审批机关提出评估报告" "附具征求意见的情况"
theorem rule_29cc7912d1b1_21 (f : Key → Fact) :
    evaluate check_29cc7912d1b1_21 f = .opposed ↔ Opposed check_29cc7912d1b1_21 f :=
  opposed_iff _ _
example : probes check_29cc7912d1b1_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第三十四条（节选）　需要编制建设项目修建性详细规划的，城市、县城乡规划主管部门应当在核发建设用地规划许可证时告知建设单位或者个人。
条件义务
-/
def check_29cc7912d1b1_34 : Clause := .duty "需要编制建设项目修建性详细规划的" "城市、县城乡规划主管部门" "在核发建设用地规划许可证时告知建设单位或者个人"
theorem rule_29cc7912d1b1_34 (f : Key → Fact) :
    evaluate check_29cc7912d1b1_34 f = .opposed ↔ Opposed check_29cc7912d1b1_34 f :=
  opposed_iff _ _
example : probes check_29cc7912d1b1_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第三十六条（节选）　不符合控制性详细规划的，不得核发建设用地规划许可证。
条件禁止
-/
def check_29cc7912d1b1_36 : Clause := .ban "不符合控制性详细规划的" "" "核发建设用地规划许可证"
theorem rule_29cc7912d1b1_36 (f : Key → Fact) :
    evaluate check_29cc7912d1b1_36 f = .opposed ↔ Opposed check_29cc7912d1b1_36 f :=
  opposed_iff _ _
example : probes check_29cc7912d1b1_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第四十一条（节选）　在乡、村庄规划区内进行建设的，城市、县城乡规划主管部门应当向建设单位或者个人提供建设用地的有关规划要求。
条件义务
-/
def check_29cc7912d1b1_41 : Clause := .duty "在乡、村庄规划区内进行建设的" "城市、县城乡规划主管部门" "向建设单位或者个人提供建设用地的有关规划要求"
theorem rule_29cc7912d1b1_41 (f : Key → Fact) :
    evaluate check_29cc7912d1b1_41 f = .opposed ↔ Opposed check_29cc7912d1b1_41 f :=
  opposed_iff _ _
example : probes check_29cc7912d1b1_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第四十八条（节选）　未申请核实或者经核实不符合规划条件和规划许可内容的，建设单位或者个人不得组织竣工验收。
条件禁止
-/
def check_29cc7912d1b1_48 : Clause := .ban "未申请核实或者经核实不符合规划条件和规划许可内容的" "建设单位或者个人" "组织竣工验收"
theorem rule_29cc7912d1b1_48 (f : Key → Fact) :
    evaluate check_29cc7912d1b1_48 f = .opposed ↔ Opposed check_29cc7912d1b1_48 f :=
  opposed_iff _ _
example : probes check_29cc7912d1b1_48 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第五十条（节选）　涉及改变土地用途的，应当依照土地管理相关规定办理手续。
条件义务
-/
def check_29cc7912d1b1_50 : Clause := .duty "涉及改变土地用途的" "" "依照土地管理相关规定办理手续"
theorem rule_29cc7912d1b1_50 (f : Key → Fact) :
    evaluate check_29cc7912d1b1_50 f = .opposed ↔ Opposed check_29cc7912d1b1_50 f :=
  opposed_iff _ _
example : probes check_29cc7912d1b1_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第五十六条（节选）　因行政许可撤销给当事人合法权益造成损害的，应当依法给予赔偿。
条件义务
-/
def check_29cc7912d1b1_56 : Clause := .duty "因行政许可撤销给当事人合法权益造成损害的" "" "依法给予赔偿"
theorem rule_29cc7912d1b1_56 (f : Key → Fact) :
    evaluate check_29cc7912d1b1_56 f = .opposed ↔ Opposed check_29cc7912d1b1_56 f :=
  opposed_iff _ _
example : probes check_29cc7912d1b1_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第十三条（节选）　出现损毁、污染的，所有人或者管理人应当及时修复、更换、清理。
条件义务
-/
def check_1761c1f1f33c_13 : Clause := .duty "出现损毁、污染的" "所有人或者管理人" "及时修复、更换、清理"
theorem rule_1761c1f1f33c_13 (f : Key → Fact) :
    evaluate check_1761c1f1f33c_13 f = .opposed ↔ Opposed check_1761c1f1f33c_13 f :=
  opposed_iff _ _
example : probes check_1761c1f1f33c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第二十一条（节选）　车身不整洁或者破损的，应当及时清洗、维修。
条件义务
-/
def check_1761c1f1f33c_21 : Clause := .duty "车身不整洁或者破损的" "" "及时清洗、维修"
theorem rule_1761c1f1f33c_21 (f : Key → Fact) :
    evaluate check_1761c1f1f33c_21 f = .opposed ↔ Opposed check_1761c1f1f33c_21 f :=
  opposed_iff _ _
example : probes check_1761c1f1f33c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第三十八条（节选）　设区的市城市管理主管部门应当会同其他有关部门制定垃圾分类具体目录，并向社会公布。
并列义务
-/
def check_1761c1f1f33c_38 : Clause := .both "设区的市城市管理主管部门" "会同其他有关部门制定垃圾分类具体目录" "向社会公布"
theorem rule_1761c1f1f33c_38 (f : Key → Fact) :
    evaluate check_1761c1f1f33c_38 f = .opposed ↔ Opposed check_1761c1f1f33c_38 f :=
  opposed_iff _ _
example : probes check_1761c1f1f33c_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第四十一条（节选）　首次设置的，所在地人民政府应当给予补贴。
条件义务
-/
def check_1761c1f1f33c_41 : Clause := .duty "首次设置的" "所在地人民政府" "给予补贴"
theorem rule_1761c1f1f33c_41 (f : Key → Fact) :
    evaluate check_1761c1f1f33c_41 f = .opposed ↔ Opposed check_1761c1f1f33c_41 f :=
  opposed_iff _ _
example : probes check_1761c1f1f33c_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第三十七条（节选）　对不提供有关证件或者提供的证件不符合规定的，中介服务机构应当拒绝接受委托。
条件义务
-/
def check_6f9de4c4238f_37 : Clause := .duty "对不提供有关证件或者提供的证件不符合规定的" "中介服务机构" "拒绝接受委托"
theorem rule_6f9de4c4238f_37 (f : Key → Fact) :
    evaluate check_6f9de4c4238f_37 f = .opposed ↔ Opposed check_6f9de4c4238f_37 f :=
  opposed_iff _ _
example : probes check_6f9de4c4238f_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第二十二条（节选）　消防、市政公用、通讯、电力等部门和单位维护管线需要修剪城市规划区内的树木的，应当按照兼顾管线安全使用和树木正常生长的原则进行修剪。
条件义务
-/
def check_bb839f39828d_22 : Clause := .duty "消防、市政公用、通讯、电力等部门和单位维护管线需要修剪城市规划区内的树木的" "" "按照兼顾管线安全使用和树木正常生长的原则进行修剪"
theorem rule_bb839f39828d_22 (f : Key → Fact) :
    evaluate check_bb839f39828d_22 f = .opposed ↔ Opposed check_bb839f39828d_22 f :=
  opposed_iff _ _
example : probes check_bb839f39828d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第四十六条（节选）　新建住宅区按照规划要求需要设置社区卫生服务用房等设施的，应当与居民住宅同步规划、同步建设、同步验收、同步交付使用。
条件义务
-/
def check_cbe0ac9e59a3_46 : Clause := .duty "新建住宅区按照规划要求需要设置社区卫生服务用房等设施的" "" "与居民住宅同步规划、同步建设、同步验收、同步交付使用"
theorem rule_cbe0ac9e59a3_46 (f : Key → Fact) :
    evaluate check_cbe0ac9e59a3_46 f = .opposed ↔ Opposed check_cbe0ac9e59a3_46 f :=
  opposed_iff _ _
example : probes check_cbe0ac9e59a3_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第十九条（节选）　个人或集体承包基本农田的，应当在农业承包合同中载明对基本农田的保护责任。
条件义务
-/
def check_34af40edb745_19 : Clause := .duty "个人或集体承包基本农田的" "" "在农业承包合同中载明对基本农田的保护责任"
theorem rule_34af40edb745_19 (f : Key → Fact) :
    evaluate check_34af40edb745_19 f = .opposed ↔ Opposed check_34af40edb745_19 f :=
  opposed_iff _ _
example : probes check_34af40edb745_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第二十八条（节选）　集中供热管网未覆盖地区原有锅炉不能稳定达标排放的，应当进行高效除尘改造或者改用清洁燃料。
条件义务
-/
def check_30fd59594ff7_28 : Clause := .duty "集中供热管网未覆盖地区原有锅炉不能稳定达标排放的" "" "进行高效除尘改造或者改用清洁燃料"
theorem rule_30fd59594ff7_28 (f : Key → Fact) :
    evaluate check_30fd59594ff7_28 f = .opposed ↔ Opposed check_30fd59594ff7_28 f :=
  opposed_iff _ _
example : probes check_30fd59594ff7_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第三十一条（节选）　设区的市、县（市）人民政府应当组织制定现有高污染工业项目调整退出计划，并组织实施。
并列义务
-/
def check_30fd59594ff7_31 : Clause := .both "设区的市、县（市）人民政府" "组织制定现有高污染工业项目调整退出计划" "组织实施"
theorem rule_30fd59594ff7_31 (f : Key → Fact) :
    evaluate check_30fd59594ff7_31 f = .opposed ↔ Opposed check_30fd59594ff7_31 f :=
  opposed_iff _ _
example : probes check_30fd59594ff7_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第十八条（节选）　交界断面水质未达到控制目标的，责任地区人民政府应当向受害地区人民政府作出补偿。
条件义务
-/
def check_f5c26ac4078e_18 : Clause := .duty "交界断面水质未达到控制目标的" "责任地区人民政府" "向受害地区人民政府作出补偿"
theorem rule_f5c26ac4078e_18 (f : Key → Fact) :
    evaluate check_f5c26ac4078e_18 f = .opposed ↔ Opposed check_f5c26ac4078e_18 f :=
  opposed_iff _ _
example : probes check_f5c26ac4078e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第二十四条（节选）　排入城镇污水集中处理设施的，应当在厂界接管处设置采样口。
条件义务
-/
def check_f5c26ac4078e_24 : Clause := .duty "排入城镇污水集中处理设施的" "" "在厂界接管处设置采样口"
theorem rule_f5c26ac4078e_24 (f : Key → Fact) :
    evaluate check_f5c26ac4078e_24 f = .opposed ↔ Opposed check_f5c26ac4078e_24 f :=
  opposed_iff _ _
example : probes check_f5c26ac4078e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第三十五条（节选）　对太湖流域不符合国家产业政策和水环境综合治理要求的制革、酒精、淀粉、酿造等排放水污染物的现有生产项目不能实现达标排放的，应当依法关闭。
条件义务
-/
def check_f5c26ac4078e_35 : Clause := .duty "对太湖流域不符合国家产业政策和水环境综合治理要求的制革、酒精、淀粉、酿造等排放水污染物的现有生产项目不能实现达标排放的" "" "依法关闭"
theorem rule_f5c26ac4078e_35 (f : Key → Fact) :
    evaluate check_f5c26ac4078e_35 f = .opposed ↔ Opposed check_f5c26ac4078e_35 f :=
  opposed_iff _ _
example : probes check_f5c26ac4078e_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第三十八条（节选）　见义勇为人员及其亲属人身、财产安全受到加害人、责任人威胁的，公安机关、司法机关应当及时采取措施依法予以保护。
条件义务
-/
def check_2e4bcff4c1f2_38 : Clause := .duty "见义勇为人员及其亲属人身、财产安全受到加害人、责任人威胁的" "公安机关、司法机关" "及时采取措施依法予以保护"
theorem rule_2e4bcff4c1f2_38 (f : Key → Fact) :
    evaluate check_2e4bcff4c1f2_38 f = .opposed ↔ Opposed check_2e4bcff4c1f2_38 f :=
  opposed_iff _ _
example : probes check_2e4bcff4c1f2_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第二十条（节选）　接到投诉的有关单位和国家机关应当及时处理，并书面告知处理结果。
并列义务
-/
def check_d09616cdb5f5_20 : Clause := .both "接到投诉的有关单位和国家机关" "及时处理" "书面告知处理结果"
theorem rule_d09616cdb5f5_20 (f : Key → Fact) :
    evaluate check_d09616cdb5f5_20 f = .opposed ↔ Opposed check_d09616cdb5f5_20 f :=
  opposed_iff _ _
example : probes check_d09616cdb5f5_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第四十二条（节选）　夫妻一方查询夫妻关系存续期间登记在另一方名下财产状况的，有关登记机构、管理部门等单位应当依法提供相关信息。
条件义务
-/
def check_d09616cdb5f5_42 : Clause := .duty "夫妻一方查询夫妻关系存续期间登记在另一方名下财产状况的" "有关登记机构、管理部门等单位" "依法提供相关信息"
theorem rule_d09616cdb5f5_42 (f : Key → Fact) :
    evaluate check_d09616cdb5f5_42 f = .opposed ↔ Opposed check_d09616cdb5f5_42 f :=
  opposed_iff _ _
example : probes check_d09616cdb5f5_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第四十八条（节选）　女性未成年人、老龄妇女、残疾妇女和孕期、产期、哺乳期以及患重病的妇女遭受家庭暴力的，公安、民政等有关部门应当给予紧急处置和特殊保护。
条件义务
-/
def check_d09616cdb5f5_48 : Clause := .duty "女性未成年人、老龄妇女、残疾妇女和孕期、产期、哺乳期以及患重病的妇女遭受家庭暴力的" "公安、民政等有关部门" "给予紧急处置和特殊保护"
theorem rule_d09616cdb5f5_48 (f : Key → Fact) :
    evaluate check_d09616cdb5f5_48 f = .opposed ↔ Opposed check_d09616cdb5f5_48 f :=
  opposed_iff _ _
example : probes check_d09616cdb5f5_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第二十四条（节选）　设立以宗教活动场所为主要游览内容的风景名胜区或者依托宗教活动场所设立风景名胜区的，应当征求省宗教事务部门的意见。
条件义务
-/
def check_35d9f85b351c_24 : Clause := .duty "设立以宗教活动场所为主要游览内容的风景名胜区或者依托宗教活动场所设立风景名胜区的" "" "征求省宗教事务部门的意见"
theorem rule_35d9f85b351c_24 (f : Key → Fact) :
    evaluate check_35d9f85b351c_24 f = .opposed ↔ Opposed check_35d9f85b351c_24 f :=
  opposed_iff _ _
example : probes check_35d9f85b351c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第四十一条（节选）　宗教活动场所和宗教建筑及其设施、物品属于文物的，应当按照文物保护的法律、法规予以保护。
条件义务
-/
def check_35d9f85b351c_41 : Clause := .duty "宗教活动场所和宗教建筑及其设施、物品属于文物的" "" "按照文物保护的法律、法规予以保护"
theorem rule_35d9f85b351c_41 (f : Key → Fact) :
    evaluate check_35d9f85b351c_41 f = .opposed ↔ Opposed check_35d9f85b351c_41 f :=
  opposed_iff _ _
example : probes check_35d9f85b351c_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第四十二条（节选）　征收部门应当事先与该宗教团体、宗教院校、宗教活动场所协商，并征求所在地宗教事务部门的意见。
并列义务
-/
def check_35d9f85b351c_42 : Clause := .both "征收部门" "事先与该宗教团体、宗教院校、宗教活动场所协商" "征求所在地宗教事务部门的意见"
theorem rule_35d9f85b351c_42 (f : Key → Fact) :
    evaluate check_35d9f85b351c_42 f = .opposed ↔ Opposed check_35d9f85b351c_42 f :=
  opposed_iff _ _
example : probes check_35d9f85b351c_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第十三条（节选）　村民委员会、居民委员会发现适龄儿童、少年未依法接受义务教育的，应当及时向乡镇人民政府、街道办事处报告。
条件义务
-/
def check_d8eb20f487d2_13 : Clause := .duty "村民委员会、居民委员会发现适龄儿童、少年未依法接受义务教育的" "" "及时向乡镇人民政府、街道办事处报告"
theorem rule_d8eb20f487d2_13 (f : Key → Fact) :
    evaluate check_d8eb20f487d2_13 f = .opposed ↔ Opposed check_d8eb20f487d2_13 f :=
  opposed_iff _ _
example : probes check_d8eb20f487d2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第十六条（节选）　未取得教师资格的，不得从事学校教学工作。
条件禁止
-/
def check_d8eb20f487d2_16 : Clause := .ban "未取得教师资格的" "" "从事学校教学工作"
theorem rule_d8eb20f487d2_16 (f : Key → Fact) :
    evaluate check_d8eb20f487d2_16 f = .opposed ↔ Opposed check_d8eb20f487d2_16 f :=
  opposed_iff _ _
example : probes check_d8eb20f487d2_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第九条（节选）　设区的市、县（市）人民政府应当组织规划、人防等部门制定人民防空工程建设规划，并纳入国土空间总体规划。
并列义务
-/
def check_51d89eaec1fd_9 : Clause := .both "设区的市、县（市）人民政府" "组织规划、人防等部门制定人民防空工程建设规划" "纳入国土空间总体规划"
theorem rule_51d89eaec1fd_9 (f : Key → Fact) :
    evaluate check_51d89eaec1fd_9 f = .opposed ↔ Opposed check_51d89eaec1fd_9 f :=
  opposed_iff _ _
example : probes check_51d89eaec1fd_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第三十条（节选）　城市新建民用建筑项目确需减免防空地下室易地建设费的，应当按照国家有关规定执行。
条件义务
-/
def check_51d89eaec1fd_30 : Clause := .duty "城市新建民用建筑项目确需减免防空地下室易地建设费的" "" "按照国家有关规定执行"
theorem rule_51d89eaec1fd_30 (f : Key → Fact) :
    evaluate check_51d89eaec1fd_30 f = .opposed ↔ Opposed check_51d89eaec1fd_30 f :=
  opposed_iff _ _
example : probes check_51d89eaec1fd_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第七条（节选）　教育部门应当对学生进行传染病防治知识教育，并纳入健康教育计划。
并列义务
-/
def check_2393661c19f3_7 : Clause := .both "教育部门" "对学生进行传染病防治知识教育" "纳入健康教育计划"
theorem rule_2393661c19f3_7 (f : Key → Fact) :
    evaluate check_2393661c19f3_7 f = .opposed ↔ Opposed check_2393661c19f3_7 f :=
  opposed_iff _ _
example : probes check_2393661c19f3_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第十四条（节选）　未设立传染病区（房）的，不得收治传染病病人。
条件禁止
-/
def check_2393661c19f3_14 : Clause := .ban "未设立传染病区（房）的" "" "收治传染病病人"
theorem rule_2393661c19f3_14 (f : Key → Fact) :
    evaluate check_2393661c19f3_14 f = .opposed ↔ Opposed check_2393661c19f3_14 f :=
  opposed_iff _ _
example : probes check_2393661c19f3_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第二十八条（节选）　对因不正当竞争行为受到行政处罚又从事不正当竞争活动的，应当依法从重处罚。
条件义务
-/
def check_25d9b6c42f86_28 : Clause := .duty "对因不正当竞争行为受到行政处罚又从事不正当竞争活动的" "" "依法从重处罚"
theorem rule_25d9b6c42f86_28 (f : Key → Fact) :
    evaluate check_25d9b6c42f86_28 f = .opposed ↔ Opposed check_25d9b6c42f86_28 f :=
  opposed_iff _ _
example : probes check_25d9b6c42f86_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第十三条（节选）　用人单位应当研究工会的意见，并将处理结果书面通知工会。
并列义务
-/
def check_7c677d2a6b44_13 : Clause := .both "用人单位" "研究工会的意见" "将处理结果书面通知工会"
theorem rule_7c677d2a6b44_13 (f : Key → Fact) :
    evaluate check_7c677d2a6b44_13 f = .opposed ↔ Opposed check_7c677d2a6b44_13 f :=
  opposed_iff _ _
example : probes check_7c677d2a6b44_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第三十五条（节选）　欠缴工会经费的用人单位终止的，应当依法清偿欠缴的工会经费。
条件义务
-/
def check_7c677d2a6b44_35 : Clause := .duty "欠缴工会经费的用人单位终止的" "" "依法清偿欠缴的工会经费"
theorem rule_7c677d2a6b44_35 (f : Key → Fact) :
    evaluate check_7c677d2a6b44_35 f = .opposed ↔ Opposed check_7c677d2a6b44_35 f :=
  opposed_iff _ _
example : probes check_7c677d2a6b44_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第二十六条（节选）　符合法律援助条件的，法律援助机构应当提供法律援助。
条件义务
-/
def check_1b8f62231854_26 : Clause := .duty "符合法律援助条件的" "法律援助机构" "提供法律援助"
theorem rule_1b8f62231854_26 (f : Key → Fact) :
    evaluate check_1b8f62231854_26 f = .opposed ↔ Opposed check_1b8f62231854_26 f :=
  opposed_iff _ _
example : probes check_1b8f62231854_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第二十六条（节选）　村民委员会应当保证所公布事项的真实、准确和完整，并接受村民的查询和监督。
并列义务
-/
def check_390bd60ff713_26 : Clause := .both "村民委员会" "保证所公布事项的真实、准确和完整" "接受村民的查询和监督"
theorem rule_390bd60ff713_26 (f : Key → Fact) :
    evaluate check_390bd60ff713_26 f = .opposed ↔ Opposed check_390bd60ff713_26 f :=
  opposed_iff _ _
example : probes check_390bd60ff713_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第二十七条（节选）　村务监督委员会在履职过程中发现有侵害村民利益等违纪违法行为的，应当向乡镇人民政府或者县（市、区）人民政府和监察机关反映。
条件义务
-/
def check_390bd60ff713_27 : Clause := .duty "村务监督委员会在履职过程中发现有侵害村民利益等违纪违法行为的" "" "向乡镇人民政府或者县（市、区）人民政府和监察机关反映"
theorem rule_390bd60ff713_27 (f : Key → Fact) :
    evaluate check_390bd60ff713_27 f = .opposed ↔ Opposed check_390bd60ff713_27 f :=
  opposed_iff _ _
example : probes check_390bd60ff713_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第二十一条（节选）　占用林地未经林业主管部门审核同意的，自然资源主管部门不得受理建设用地申请。
条件禁止
-/
def check_00d744c7fbe9_21 : Clause := .ban "占用林地未经林业主管部门审核同意的" "自然资源主管部门" "受理建设用地申请"
theorem rule_00d744c7fbe9_21 (f : Key → Fact) :
    evaluate check_00d744c7fbe9_21 f = .opposed ↔ Opposed check_00d744c7fbe9_21 f :=
  opposed_iff _ _
example : probes check_00d744c7fbe9_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第二十三条（节选）　依法征收、征用林地、林木的，应当给予公平、合理的补偿。
条件义务
-/
def check_00d744c7fbe9_23 : Clause := .duty "依法征收、征用林地、林木的" "" "给予公平、合理的补偿"
theorem rule_00d744c7fbe9_23 (f : Key → Fact) :
    evaluate check_00d744c7fbe9_23 f = .opposed ↔ Opposed check_00d744c7fbe9_23 f :=
  opposed_iff _ _
example : probes check_00d744c7fbe9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第四十条（节选）　纳入工资支付重点监察时向社会公布的，应当在原公布范围内公示解除重点监察。
条件义务
-/
def check_3a48a7636af6_40 : Clause := .duty "纳入工资支付重点监察时向社会公布的" "" "在原公布范围内公示解除重点监察"
theorem rule_3a48a7636af6_40 (f : Key → Fact) :
    evaluate check_3a48a7636af6_40 f = .opposed ↔ Opposed check_3a48a7636af6_40 f :=
  opposed_iff _ _
example : probes check_3a48a7636af6_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第六十四条（节选）　劳动者的工资需要折算为日工资和小时工资的，应当按照国家规定计算。
条件义务
-/
def check_3a48a7636af6_64 : Clause := .duty "劳动者的工资需要折算为日工资和小时工资的" "" "按照国家规定计算"
theorem rule_3a48a7636af6_64 (f : Key → Fact) :
    evaluate check_3a48a7636af6_64 f = .opposed ↔ Opposed check_3a48a7636af6_64 f :=
  opposed_iff _ _
example : probes check_3a48a7636af6_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第二十五条（节选）　互联网广告发布者明知或者应知所发布的广告的链接页面存在违法广告的，应当断开链接。
条件义务
-/
def check_48cf6f57df5d_25 : Clause := .duty "互联网广告发布者明知或者应知所发布的广告的链接页面存在违法广告的" "" "断开链接"
theorem rule_48cf6f57df5d_25 (f : Key → Fact) :
    evaluate check_48cf6f57df5d_25 f = .opposed ↔ Opposed check_48cf6f57df5d_25 f :=
  opposed_iff _ _
example : probes check_48cf6f57df5d_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第三十条（节选）　不符合户外广告设置规划的，有关审批部门不得批准。
条件禁止
-/
def check_48cf6f57df5d_30 : Clause := .ban "不符合户外广告设置规划的" "有关审批部门" "批准"
theorem rule_48cf6f57df5d_30 (f : Key → Fact) :
    evaluate check_48cf6f57df5d_30 f = .opposed ↔ Opposed check_48cf6f57df5d_30 f :=
  opposed_iff _ _
example : probes check_48cf6f57df5d_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
