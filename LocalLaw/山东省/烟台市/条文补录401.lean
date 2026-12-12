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

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第三十六条（节选）　实行无人值守收费、在线缴费、ETC无感支付等功能的，应当在出口等醒目位置告知获取电子发票的途径。
条件义务
-/
def check_1bd7a1e7e2e0_36 : Clause := .duty "实行无人值守收费、在线缴费、ETC无感支付等功能的" "" "在出口等醒目位置告知获取电子发票的途径"
theorem rule_1bd7a1e7e2e0_36 (f : Key → Fact) :
    evaluate check_1bd7a1e7e2e0_36 f = .opposed ↔ Opposed check_1bd7a1e7e2e0_36 f :=
  opposed_iff _ _
example : probes check_1bd7a1e7e2e0_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文节选
第五条（节选）　物业服务企业应当对物业服务区域内违法养犬行为予以劝导、制止、记录，并向有关部门报告。
并列义务
-/
def check_65ac9a69cffc_5 : Clause := .both "物业服务企业" "对物业服务区域内违法养犬行为予以劝导、制止、记录" "向有关部门报告"
theorem rule_65ac9a69cffc_5 (f : Key → Fact) :
    evaluate check_65ac9a69cffc_5 f = .opposed ↔ Opposed check_65ac9a69cffc_5 f :=
  opposed_iff _ _
example : probes check_65ac9a69cffc_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第四十一条（节选）　市、区（市）人民政府应当设立养老服务专项资金，并根据经济发展水平和老年人服务需求逐步加大对养老服务的投入。
并列义务
-/
def check_bd1639866ec0_41 : Clause := .both "市、区（市）人民政府" "设立养老服务专项资金" "根据经济发展水平和老年人服务需求逐步加大对养老服务的投入"
theorem rule_bd1639866ec0_41 (f : Key → Fact) :
    evaluate check_bd1639866ec0_41 f = .opposed ↔ Opposed check_bd1639866ec0_41 f :=
  opposed_iff _ _
example : probes check_bd1639866ec0_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第四十八条（节选）　市、区（市）人民政府应当按照有关规定推进落实八十周岁以上老年人高龄津贴制度，并逐步提高津贴水平。
并列义务
-/
def check_bd1639866ec0_48 : Clause := .both "市、区（市）人民政府" "按照有关规定推进落实八十周岁以上老年人高龄津贴制度" "逐步提高津贴水平"
theorem rule_bd1639866ec0_48 (f : Key → Fact) :
    evaluate check_bd1639866ec0_48 f = .opposed ↔ Opposed check_bd1639866ec0_48 f :=
  opposed_iff _ _
example : probes check_bd1639866ec0_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第二十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_77fa3048e858_27 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_77fa3048e858_27 (f : Key → Fact) :
    evaluate check_77fa3048e858_27 f = .opposed ↔ Opposed check_77fa3048e858_27 f :=
  opposed_iff _ _
example : probes check_77fa3048e858_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第二十三条（节选）　需要调整城市居民生活用水价格的，价格行政主管部门应当组织听证。
条件义务
-/
def check_331ac3496683_23 : Clause := .duty "需要调整城市居民生活用水价格的" "价格行政主管部门" "组织听证"
theorem rule_331ac3496683_23 (f : Key → Fact) :
    evaluate check_331ac3496683_23 f = .opposed ↔ Opposed check_331ac3496683_23 f :=
  opposed_iff _ _
example : probes check_331ac3496683_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第三十二条（节选）　供水单位应当使用符合国家标准的净水剂、消毒剂等涉及饮用水卫生安全的产品，并按照卫生规范要求对供水设施进行清洗、消毒。
并列义务
-/
def check_331ac3496683_32 : Clause := .both "供水单位" "使用符合国家标准的净水剂、消毒剂等涉及饮用水卫生安全的产品" "按照卫生规范要求对供水设施进行清洗、消毒"
theorem rule_331ac3496683_32 (f : Key → Fact) :
    evaluate check_331ac3496683_32 f = .opposed ↔ Opposed check_331ac3496683_32 f :=
  opposed_iff _ _
example : probes check_331ac3496683_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第十二条（节选）　房屋修缮、改造或者进行室内装饰装修等依法需要办理用地、规划、施工许可手续的，应当按照规定办理。
条件义务
-/
def check_07aa9b60418a_12 : Clause := .duty "房屋修缮、改造或者进行室内装饰装修等依法需要办理用地、规划、施工许可手续的" "" "按照规定办理"
theorem rule_07aa9b60418a_12 (f : Key → Fact) :
    evaluate check_07aa9b60418a_12 f = .opposed ↔ Opposed check_07aa9b60418a_12 f :=
  opposed_iff _ _
example : probes check_07aa9b60418a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第二十八条（节选）　经鉴定机构鉴定为危险房屋的，房屋使用安全责任人应当按照房屋安全鉴定报告的意见及时采取治理措施。
条件义务
-/
def check_07aa9b60418a_28 : Clause := .duty "经鉴定机构鉴定为危险房屋的" "房屋使用安全责任人" "按照房屋安全鉴定报告的意见及时采取治理措施"
theorem rule_07aa9b60418a_28 (f : Key → Fact) :
    evaluate check_07aa9b60418a_28 f = .opposed ↔ Opposed check_07aa9b60418a_28 f :=
  opposed_iff _ _
example : probes check_07aa9b60418a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第二十一条（节选）　高等学校毕业生、退役军人、返乡创业人员、失业人员、残疾人员创办民营经济组织的，市、县（市、区）人民政府应当按照有关规定给予优先扶持。
条件义务
-/
def check_e5b0635233d0_21 : Clause := .duty "高等学校毕业生、退役军人、返乡创业人员、失业人员、残疾人员创办民营经济组织的" "市、县（市、区）人民政府" "按照有关规定给予优先扶持"
theorem rule_e5b0635233d0_21 (f : Key → Fact) :
    evaluate check_e5b0635233d0_21 f = .opposed ↔ Opposed check_e5b0635233d0_21 f :=
  opposed_iff _ _
example : probes check_e5b0635233d0_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第十二条（节选）　有关部门和机构发现疑似无船名船号、无船籍港、无船舶证书船舶的，应当报发现地的区（市）人民政府开展认定和处置工作。
条件义务
-/
def check_f8f28f0c95a6_12 : Clause := .duty "有关部门和机构发现疑似无船名船号、无船籍港、无船舶证书船舶的" "" "报发现地的区（市）人民政府开展认定和处置工作"
theorem rule_f8f28f0c95a6_12 (f : Key → Fact) :
    evaluate check_f8f28f0c95a6_12 f = .opposed ↔ Opposed check_f8f28f0c95a6_12 f :=
  opposed_iff _ _
example : probes check_f8f28f0c95a6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文节选
第九条（节选）　在海洋牧场内建设人工鱼礁的，应当依法办理人工鱼礁建设审批手续。
条件义务
-/
def check_2775d25e9fc9_9 : Clause := .duty "在海洋牧场内建设人工鱼礁的" "" "依法办理人工鱼礁建设审批手续"
theorem rule_2775d25e9fc9_9 (f : Key → Fact) :
    evaluate check_2775d25e9fc9_9 f = .opposed ↔ Opposed check_2775d25e9fc9_9 f :=
  opposed_iff _ _
example : probes check_2775d25e9fc9_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第二十五条（节选）　市、沿海区（市）人民政府应当统筹规划建设垃圾处理设施，并保障其正常运行。
并列义务
-/
def check_e4c982dcb40d_25 : Clause := .both "市、沿海区（市）人民政府" "统筹规划建设垃圾处理设施" "保障其正常运行"
theorem rule_e4c982dcb40d_25 (f : Key → Fact) :
    evaluate check_e4c982dcb40d_25 f = .opposed ↔ Opposed check_e4c982dcb40d_25 f :=
  opposed_iff _ _
example : probes check_e4c982dcb40d_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第三十八条（节选）　市、沿海区（市）人民政府应当组织有关部门和单位制定海洋环境污染事故应急预案，并做好海洋环境污染事故的风险控制、应急准备、应急处置和事后恢复等工作。
并列义务
-/
def check_e4c982dcb40d_38 : Clause := .both "市、沿海区（市）人民政府" "组织有关部门和单位制定海洋环境污染事故应急预案" "做好海洋环境污染事故的风险控制、应急准备、应急处置和事后恢复等工作"
theorem rule_e4c982dcb40d_38 (f : Key → Fact) :
    evaluate check_e4c982dcb40d_38 f = .opposed ↔ Opposed check_e4c982dcb40d_38 f :=
  opposed_iff _ _
example : probes check_e4c982dcb40d_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第三十九条（节选）　海洋环境污染事故危及人体健康和海洋生物资源的，市、区（市）人民政府应当及时将有关情况向可能受到污染损害的单位和公众通报或者公告。
条件义务
-/
def check_e4c982dcb40d_39 : Clause := .duty "海洋环境污染事故危及人体健康和海洋生物资源的" "市、区（市）人民政府" "及时将有关情况向可能受到污染损害的单位和公众通报或者公告"
theorem rule_e4c982dcb40d_39 (f : Key → Fact) :
    evaluate check_e4c982dcb40d_39 f = .opposed ↔ Opposed check_e4c982dcb40d_39 f :=
  opposed_iff _ _
example : probes check_e4c982dcb40d_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第十七条（节选）　勘察、设计单位应当按照海绵城市技术标准和规范勘察、设计，并对勘察、设计质量负责。
并列义务
-/
def check_dc5d019adc77_17 : Clause := .both "勘察、设计单位" "按照海绵城市技术标准和规范勘察、设计" "对勘察、设计质量负责"
theorem rule_dc5d019adc77_17 (f : Key → Fact) :
    evaluate check_dc5d019adc77_17 f = .opposed ↔ Opposed check_dc5d019adc77_17 f :=
  opposed_iff _ _
example : probes check_dc5d019adc77_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第二十条（节选）　单位应当按照国家、省规定的标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬，并将收入其余部分主要用于研究开发、科技成果转化、知识产权管理、人才引进等工作。
并列义务
-/
def check_fe5095ff7cc8_20 : Clause := .both "单位" "按照国家、省规定的标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬" "将收入其余部分主要用于研究开发、科技成果转化、知识产权管理、人才引进等工作"
theorem rule_fe5095ff7cc8_20 (f : Key → Fact) :
    evaluate check_fe5095ff7cc8_20 f = .opposed ↔ Opposed check_fe5095ff7cc8_20 f :=
  opposed_iff _ _
example : probes check_fe5095ff7cc8_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第十九条（节选）　市、区（市）人民政府应当加强再生水利用，并配套建设再生水输配管网和再生水利用设施。
并列义务
-/
def check_6401d47f0ce9_19 : Clause := .both "市、区（市）人民政府" "加强再生水利用" "配套建设再生水输配管网和再生水利用设施"
theorem rule_6401d47f0ce9_19 (f : Key → Fact) :
    evaluate check_6401d47f0ce9_19 f = .opposed ↔ Opposed check_6401d47f0ce9_19 f :=
  opposed_iff _ _
example : probes check_6401d47f0ce9_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
