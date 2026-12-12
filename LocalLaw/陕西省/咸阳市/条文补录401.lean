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

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第三条（节选）　东庄水库库区周边管理范围在东庄水库饮用水水源保护区范围内的，应当依照《中华人民共和国水污染防治法》、《陕西省饮用水水源保护条例》等相关法律法规的规定执行。
条件义务
-/
def check_02bd70752234_3 : Clause := .duty "东庄水库库区周边管理范围在东庄水库饮用水水源保护区范围内的" "" "依照《中华人民共和国水污染防治法》、《陕西省饮用水水源保护条例》等相关法律法规的规定执行"
theorem rule_02bd70752234_3 (f : Key → Fact) :
    evaluate check_02bd70752234_3 f = .opposed ↔ Opposed check_02bd70752234_3 f :=
  opposed_iff _ _
example : probes check_02bd70752234_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第八条（节选）　通过备案审查电子信息系统报送备案的，应当按照本规定和系统要求上传备案文件电子文本。
条件义务
-/
def check_3d27038124b3_8 : Clause := .duty "通过备案审查电子信息系统报送备案的" "" "按照本规定和系统要求上传备案文件电子文本"
theorem rule_3d27038124b3_8 (f : Key → Fact) :
    evaluate check_3d27038124b3_8 f = .opposed ↔ Opposed check_3d27038124b3_8 f :=
  opposed_iff _ _
example : probes check_3d27038124b3_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第十七条（节选）　法工委、有关委员会在审查研究中有较大意见分歧的，应当由法工委向市人大常委会主任会议报告。
条件义务
-/
def check_3d27038124b3_17 : Clause := .duty "法工委、有关委员会在审查研究中有较大意见分歧的" "" "由法工委向市人大常委会主任会议报告"
theorem rule_3d27038124b3_17 (f : Key → Fact) :
    evaluate check_3d27038124b3_17 f = .opposed ↔ Opposed check_3d27038124b3_17 f :=
  opposed_iff _ _
example : probes check_3d27038124b3_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第二十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_6cb0dcf265d9_23 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_6cb0dcf265d9_23 (f : Key → Fact) :
    evaluate check_6cb0dcf265d9_23 f = .opposed ↔ Opposed check_6cb0dcf265d9_23 f :=
  opposed_iff _ _
example : probes check_6cb0dcf265d9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第二十九条（节选）　对意见没有采纳的，应当向常务委员会组成人员和有关方面作出说明。
条件义务
-/
def check_6cb0dcf265d9_29 : Clause := .duty "对意见没有采纳的" "" "向常务委员会组成人员和有关方面作出说明"
theorem rule_6cb0dcf265d9_29 (f : Key → Fact) :
    evaluate check_6cb0dcf265d9_29 f = .opposed ↔ Opposed check_6cb0dcf265d9_29 f :=
  opposed_iff _ _
example : probes check_6cb0dcf265d9_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第四十条（节选）　报请批准的市地方性法规与省人民政府规章相关规定不一致的，应当予以说明。
条件义务
-/
def check_6cb0dcf265d9_40 : Clause := .duty "报请批准的市地方性法规与省人民政府规章相关规定不一致的" "" "予以说明"
theorem rule_6cb0dcf265d9_40 (f : Key → Fact) :
    evaluate check_6cb0dcf265d9_40 f = .opposed ↔ Opposed check_6cb0dcf265d9_40 f :=
  opposed_iff _ _
example : probes check_6cb0dcf265d9_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第六十二条（节选）　市人民政府或者有关部门未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_6cb0dcf265d9_62 : Clause := .duty "市人民政府或者有关部门未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_6cb0dcf265d9_62 (f : Key → Fact) :
    evaluate check_6cb0dcf265d9_62 f = .opposed ↔ Opposed check_6cb0dcf265d9_62 f :=
  opposed_iff _ _
example : probes check_6cb0dcf265d9_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第七条（节选）　劝阻、制止无效的，应当及时向有关行政管理部门报告。
条件义务
-/
def check_8c3326efec32_7 : Clause := .duty "劝阻、制止无效的" "" "及时向有关行政管理部门报告"
theorem rule_8c3326efec32_7 (f : Key → Fact) :
    evaluate check_8c3326efec32_7 f = .opposed ↔ Opposed check_8c3326efec32_7 f :=
  opposed_iff _ _
example : probes check_8c3326efec32_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第二十条（节选）　携带外来犬只进入城区超过一个月的，应当申请办理养犬登记。
条件义务
-/
def check_8c3326efec32_20 : Clause := .duty "携带外来犬只进入城区超过一个月的" "" "申请办理养犬登记"
theorem rule_8c3326efec32_20 (f : Key → Fact) :
    evaluate check_8c3326efec32_20 f = .opposed ↔ Opposed check_8c3326efec32_20 f :=
  opposed_iff _ _
example : probes check_8c3326efec32_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第三十条（节选）　其他单位和个人发现犬只疑似感染狂犬病或者其他严重人畜共患传染性疫病的，应当及时报告。
条件义务
-/
def check_8c3326efec32_30 : Clause := .duty "其他单位和个人发现犬只疑似感染狂犬病或者其他严重人畜共患传染性疫病的" "" "及时报告"
theorem rule_8c3326efec32_30 (f : Key → Fact) :
    evaluate check_8c3326efec32_30 f = .opposed ↔ Opposed check_8c3326efec32_30 f :=
  opposed_iff _ _
example : probes check_8c3326efec32_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第三十二条（节选）　从事犬只销售、诊疗、美容、寄养等经营活动的，应当符合有关法律、法规的规定。
条件义务
-/
def check_8c3326efec32_32 : Clause := .duty "从事犬只销售、诊疗、美容、寄养等经营活动的" "" "符合有关法律、法规的规定"
theorem rule_8c3326efec32_32 (f : Key → Fact) :
    evaluate check_8c3326efec32_32 f = .opposed ↔ Opposed check_8c3326efec32_32 f :=
  opposed_iff _ _
example : probes check_8c3326efec32_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第三十三条（节选）　从事犬只销售活动的，应当在专门场所进行。
条件义务
-/
def check_8c3326efec32_33 : Clause := .duty "从事犬只销售活动的" "" "在专门场所进行"
theorem rule_8c3326efec32_33 (f : Key → Fact) :
    evaluate check_8c3326efec32_33 f = .opposed ↔ Opposed check_8c3326efec32_33 f :=
  opposed_iff _ _
example : probes check_8c3326efec32_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第十七条（节选）　市、县（市、区）生态环境主管部门和其他负有大气环境监督管理职责的部门应当将排污单位的环境信息纳入公共信用信息平台，并及时向社会公布。
并列义务
-/
def check_56768805f4ca_17 : Clause := .both "市、县（市、区）生态环境主管部门和其他负有大气环境监督管理职责的部门" "将排污单位的环境信息纳入公共信用信息平台" "及时向社会公布"
theorem rule_56768805f4ca_17 (f : Key → Fact) :
    evaluate check_56768805f4ca_17 f = .opposed ↔ Opposed check_56768805f4ca_17 f :=
  opposed_iff _ _
example : probes check_56768805f4ca_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第三十四条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_56768805f4ca_34 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_56768805f4ca_34 (f : Key → Fact) :
    evaluate check_56768805f4ca_34 f = .opposed ↔ Opposed check_56768805f4ca_34 f :=
  opposed_iff _ _
example : probes check_56768805f4ca_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第十五条（节选）　跨县（市、区）行政区域使用生活垃圾处理设施的，应当支付生活垃圾处理区域环境补偿费。
条件义务
-/
def check_ae5fe15a34b6_15 : Clause := .duty "跨县（市、区）行政区域使用生活垃圾处理设施的" "" "支付生活垃圾处理区域环境补偿费"
theorem rule_ae5fe15a34b6_15 (f : Key → Fact) :
    evaluate check_ae5fe15a34b6_15 f = .opposed ↔ Opposed check_ae5fe15a34b6_15 f :=
  opposed_iff _ _
example : probes check_ae5fe15a34b6_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第二十三条（节选）　未经验收或验收不合格的，不得交付使用。
条件禁止
-/
def check_ae5fe15a34b6_23 : Clause := .ban "未经验收或验收不合格的" "" "交付使用"
theorem rule_ae5fe15a34b6_23 (f : Key → Fact) :
    evaluate check_ae5fe15a34b6_23 f = .opposed ↔ Opposed check_ae5fe15a34b6_23 f :=
  opposed_iff _ _
example : probes check_ae5fe15a34b6_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第四十八条（节选）　生活垃圾收集、运输单位发现交付的生活垃圾不符合分类规定的，应当要求分类投放管理责任人进行分类。
条件义务
-/
def check_ae5fe15a34b6_48 : Clause := .duty "生活垃圾收集、运输单位发现交付的生活垃圾不符合分类规定的" "" "要求分类投放管理责任人进行分类"
theorem rule_ae5fe15a34b6_48 (f : Key → Fact) :
    evaluate check_ae5fe15a34b6_48 f = .opposed ↔ Opposed check_ae5fe15a34b6_48 f :=
  opposed_iff _ _
example : probes check_ae5fe15a34b6_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第十二条（节选）　市、县（市、区）文化主管部门应当组织认定本级非物质文化遗产代表性项目的保护单位、代表性传承人，并向社会公布。
并列义务
-/
def check_f014826b5d4c_12 : Clause := .both "市、县（市、区）文化主管部门" "组织认定本级非物质文化遗产代表性项目的保护单位、代表性传承人" "向社会公布"
theorem rule_f014826b5d4c_12 (f : Key → Fact) :
    evaluate check_f014826b5d4c_12 f = .opposed ↔ Opposed check_f014826b5d4c_12 f :=
  opposed_iff _ _
example : probes check_f014826b5d4c_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第十六条（节选）　项目保护单位、代表性传承人将涉及知识产权的传统技艺、生产工具、艺术表现形式等申请商标注册、专利、著作权登记的，市、县（市、区）文化主管部门及有关部门应当提供支持、指导。
条件义务
-/
def check_f014826b5d4c_16 : Clause := .duty "项目保护单位、代表性传承人将涉及知识产权的传统技艺、生产工具、艺术表现形式等申请商标注册、专利、著作权登记的" "市、县（市、区）文化主管部门及有关部门" "提供支持、指导"
theorem rule_f014826b5d4c_16 (f : Key → Fact) :
    evaluate check_f014826b5d4c_16 f = .opposed ↔ Opposed check_f014826b5d4c_16 f :=
  opposed_iff _ _
example : probes check_f014826b5d4c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
