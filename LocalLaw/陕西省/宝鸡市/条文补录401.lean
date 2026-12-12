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

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第八条（节选）　通过备案审查电子信息系统报送备案的，应当按照本办法和系统要求上传备案文件电子文本。
条件义务
-/
def check_f87f02e04862_8 : Clause := .duty "通过备案审查电子信息系统报送备案的" "" "按照本办法和系统要求上传备案文件电子文本"
theorem rule_f87f02e04862_8 (f : Key → Fact) :
    evaluate check_f87f02e04862_8 f = .opposed ↔ Opposed check_f87f02e04862_8 f :=
  opposed_iff _ _
example : probes check_f87f02e04862_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第二十八条（节选）　从事犬只交易活动的，应当在市、县（区）人民政府统一规划的犬只交易场所进行。
条件义务
-/
def check_15b3136bd09d_28 : Clause := .duty "从事犬只交易活动的" "" "在市、县（区）人民政府统一规划的犬只交易场所进行"
theorem rule_15b3136bd09d_28 (f : Key → Fact) :
    evaluate check_15b3136bd09d_28 f = .opposed ↔ Opposed check_15b3136bd09d_28 f :=
  opposed_iff _ _
example : probes check_15b3136bd09d_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第十五条（节选）　对周原遗址保护范围和建设控制地带内不可移动文物进行保护工程的，应当依法履行报批手续。
条件义务
-/
def check_9abb529e6cd5_15 : Clause := .duty "对周原遗址保护范围和建设控制地带内不可移动文物进行保护工程的" "" "依法履行报批手续"
theorem rule_9abb529e6cd5_15 (f : Key → Fact) :
    evaluate check_9abb529e6cd5_15 f = .opposed ↔ Opposed check_9abb529e6cd5_15 f :=
  opposed_iff _ _
example : probes check_9abb529e6cd5_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第二十九条（节选）　在周原遗址保护范围和建设控制地带内从事旅游开发或者其他经营活动的，应当遵守周原遗址保护管理的相关规定。
条件义务
-/
def check_9abb529e6cd5_29 : Clause := .duty "在周原遗址保护范围和建设控制地带内从事旅游开发或者其他经营活动的" "" "遵守周原遗址保护管理的相关规定"
theorem rule_9abb529e6cd5_29 (f : Key → Fact) :
    evaluate check_9abb529e6cd5_29 f = .opposed ↔ Opposed check_9abb529e6cd5_29 f :=
  opposed_iff _ _
example : probes check_9abb529e6cd5_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第二十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_b74a5cc24ea3_23 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_b74a5cc24ea3_23 (f : Key → Fact) :
    evaluate check_b74a5cc24ea3_23 f = .opposed ↔ Opposed check_b74a5cc24ea3_23 f :=
  opposed_iff _ _
example : probes check_b74a5cc24ea3_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第二十九条（节选）　对意见没有采纳的，应当向常务委员会组成人员和有关方面作出说明。
条件义务
-/
def check_b74a5cc24ea3_29 : Clause := .duty "对意见没有采纳的" "" "向常务委员会组成人员和有关方面作出说明"
theorem rule_b74a5cc24ea3_29 (f : Key → Fact) :
    evaluate check_b74a5cc24ea3_29 f = .opposed ↔ Opposed check_b74a5cc24ea3_29 f :=
  opposed_iff _ _
example : probes check_b74a5cc24ea3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第四十条（节选）　市人民代表大会常务委员会报请批准的地方性法规与省人民政府规章相关规定不一致的，应当予以说明。
条件义务
-/
def check_b74a5cc24ea3_40 : Clause := .duty "市人民代表大会常务委员会报请批准的地方性法规与省人民政府规章相关规定不一致的" "" "予以说明"
theorem rule_b74a5cc24ea3_40 (f : Key → Fact) :
    evaluate check_b74a5cc24ea3_40 f = .opposed ↔ Opposed check_b74a5cc24ea3_40 f :=
  opposed_iff _ _
example : probes check_b74a5cc24ea3_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第六十二条（节选）　市人民政府或者有关部门未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_b74a5cc24ea3_62 : Clause := .duty "市人民政府或者有关部门未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_b74a5cc24ea3_62 (f : Key → Fact) :
    evaluate check_b74a5cc24ea3_62 f = .opposed ↔ Opposed check_b74a5cc24ea3_62 f :=
  opposed_iff _ _
example : probes check_b74a5cc24ea3_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第三十条（节选）　单位和个人在城市的建筑物、构筑物、公共设施等处张贴、悬挂商业性宣传品的，应当经市容环卫行政主管部门批准。
条件义务
-/
def check_17caea9dfeb5_30 : Clause := .duty "单位和个人在城市的建筑物、构筑物、公共设施等处张贴、悬挂商业性宣传品的" "" "经市容环卫行政主管部门批准"
theorem rule_17caea9dfeb5_30 (f : Key → Fact) :
    evaluate check_17caea9dfeb5_30 f = .opposed ↔ Opposed check_17caea9dfeb5_30 f :=
  opposed_iff _ _
example : probes check_17caea9dfeb5_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第十七条（节选）　企业事业单位和其他生产经营者向大气排放污染物的，应当依照法律法规和国务院生态环境主管部门的规定设置大气污染物排放口。
条件义务
-/
def check_0af3265117b0_17 : Clause := .duty "企业事业单位和其他生产经营者向大气排放污染物的" "" "依照法律法规和国务院生态环境主管部门的规定设置大气污染物排放口"
theorem rule_0af3265117b0_17 (f : Key → Fact) :
    evaluate check_0af3265117b0_17 f = .opposed ↔ Opposed check_0af3265117b0_17 f :=
  opposed_iff _ _
example : probes check_0af3265117b0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第二十二条（节选）　已建成的，应当在市人民政府规定的期限内改用天然气、页岩气、液化石油气、电或者其他清洁低碳能源。
条件义务
-/
def check_0af3265117b0_22 : Clause := .duty "已建成的" "" "在市人民政府规定的期限内改用天然气、页岩气、液化石油气、电或者其他清洁低碳能源"
theorem rule_0af3265117b0_22 (f : Key → Fact) :
    evaluate check_0af3265117b0_22 f = .opposed ↔ Opposed check_0af3265117b0_22 f :=
  opposed_iff _ _
example : probes check_0af3265117b0_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第二十九条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_0af3265117b0_29 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_0af3265117b0_29 (f : Key → Fact) :
    evaluate check_0af3265117b0_29 f = .opposed ↔ Opposed check_0af3265117b0_29 f :=
  opposed_iff _ _
example : probes check_0af3265117b0_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第五十条（节选）　可能发生重污染天气的，应当及时向市人民政府报告。
条件义务
-/
def check_0af3265117b0_50 : Clause := .duty "可能发生重污染天气的" "" "及时向市人民政府报告"
theorem rule_0af3265117b0_50 (f : Key → Fact) :
    evaluate check_0af3265117b0_50 f = .opposed ↔ Opposed check_0af3265117b0_50 f :=
  opposed_iff _ _
example : probes check_0af3265117b0_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第十条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_61bfda2ad365_10 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_61bfda2ad365_10 (f : Key → Fact) :
    evaluate check_61bfda2ad365_10 f = .opposed ↔ Opposed check_61bfda2ad365_10 f :=
  opposed_iff _ _
example : probes check_61bfda2ad365_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第二十四条（节选）　准予延续的，市城市管理执法主管部门应当向餐厨废弃物收集、运输和处置单位重新核发特许经营许可证。
条件义务
-/
def check_61bfda2ad365_24 : Clause := .duty "准予延续的" "市城市管理执法主管部门" "向餐厨废弃物收集、运输和处置单位重新核发特许经营许可证"
theorem rule_61bfda2ad365_24 (f : Key → Fact) :
    evaluate check_61bfda2ad365_24 f = .opposed ↔ Opposed check_61bfda2ad365_24 f :=
  opposed_iff _ _
example : probes check_61bfda2ad365_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第十一条（节选）　公民、法人和其他组织建议或者申请列入非物质文化遗产代表性项目名录的，应当向项目所在地的县（区）文化和旅游主管部门提出。
条件义务
-/
def check_9ccd462ab41d_11 : Clause := .duty "公民、法人和其他组织建议或者申请列入非物质文化遗产代表性项目名录的" "" "向项目所在地的县（区）文化和旅游主管部门提出"
theorem rule_9ccd462ab41d_11 (f : Key → Fact) :
    evaluate check_9ccd462ab41d_11 f = .opposed ↔ Opposed check_9ccd462ab41d_11 f :=
  opposed_iff _ _
example : probes check_9ccd462ab41d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第十五条（节选）　对列入国家级、省级、市级、县级非物质文化遗产代表性项目名录的，应当按照项目保护规划要求实行严格保护。
条件义务
-/
def check_9ccd462ab41d_15 : Clause := .duty "对列入国家级、省级、市级、县级非物质文化遗产代表性项目名录的" "" "按照项目保护规划要求实行严格保护"
theorem rule_9ccd462ab41d_15 (f : Key → Fact) :
    evaluate check_9ccd462ab41d_15 f = .opposed ↔ Opposed check_9ccd462ab41d_15 f :=
  opposed_iff _ _
example : probes check_9ccd462ab41d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第十八条（节选）　市、县（区）文化和旅游主管部门应当利用大数据、人工智能等技术建立非物质文化遗产档案及相关数据库，并依法向社会公开。
并列义务
-/
def check_9ccd462ab41d_18 : Clause := .both "市、县（区）文化和旅游主管部门" "利用大数据、人工智能等技术建立非物质文化遗产档案及相关数据库" "依法向社会公开"
theorem rule_9ccd462ab41d_18 (f : Key → Fact) :
    evaluate check_9ccd462ab41d_18 f = .opposed ↔ Opposed check_9ccd462ab41d_18 f :=
  opposed_iff _ _
example : probes check_9ccd462ab41d_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
