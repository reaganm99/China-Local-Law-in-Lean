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

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第六条（节选）　市、区人民政府应当将历史文化名城保护工作纳入国民经济和社会发展规划，并将历史文化名城保护专项资金列入本级财政预算。
并列义务
-/
def check_58af7047817d_6 : Clause := .both "市、区人民政府" "将历史文化名城保护工作纳入国民经济和社会发展规划" "将历史文化名城保护专项资金列入本级财政预算"
theorem rule_58af7047817d_6 (f : Key → Fact) :
    evaluate check_58af7047817d_6 f = .opposed ↔ Opposed check_58af7047817d_6 f :=
  opposed_iff _ _
example : probes check_58af7047817d_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文节选
第八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_e7a6107746f6_8 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_e7a6107746f6_8 (f : Key → Fact) :
    evaluate check_e7a6107746f6_8 f = .opposed ↔ Opposed check_e7a6107746f6_8 f :=
  opposed_iff _ _
example : probes check_e7a6107746f6_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文节选
第十七条（节选）　对有关专门委员会或者常务委员会有关工作机构的重要的审查意见没有采纳的，应当向有关专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_e7a6107746f6_17 : Clause := .duty "对有关专门委员会或者常务委员会有关工作机构的重要的审查意见没有采纳的" "" "向有关专门委员会或者常务委员会有关工作机构反馈"
theorem rule_e7a6107746f6_17 (f : Key → Fact) :
    evaluate check_e7a6107746f6_17 f = .opposed ↔ Opposed check_e7a6107746f6_17 f :=
  opposed_iff _ _
example : probes check_e7a6107746f6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第十五条（节选）　建设单位应当按照法律、法规规定的方式选聘物业服务企业，并与其签订前期物业服务合同。
并列义务
-/
def check_fc821af5943a_15 : Clause := .both "建设单位" "按照法律、法规规定的方式选聘物业服务企业" "与其签订前期物业服务合同"
theorem rule_fc821af5943a_15 (f : Key → Fact) :
    evaluate check_fc821af5943a_15 f = .opposed ↔ Opposed check_fc821af5943a_15 f :=
  opposed_iff _ _
example : probes check_fc821af5943a_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第十四条（节选）　封闭阳台、安装晾衣架的，应当符合城市容貌标准和城市管理行政主管部门的规定。
条件义务
-/
def check_ba2e2f132241_14 : Clause := .duty "封闭阳台、安装晾衣架的" "" "符合城市容貌标准和城市管理行政主管部门的规定"
theorem rule_ba2e2f132241_14 (f : Key → Fact) :
    evaluate check_ba2e2f132241_14 f = .opposed ↔ Opposed check_ba2e2f132241_14 f :=
  opposed_iff _ _
example : probes check_ba2e2f132241_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第十七条（节选）　出现残缺污损、色彩剥蚀等情形的，产权所有者或者管理者应当及时修复、更新或者拆除。
条件义务
-/
def check_ba2e2f132241_17 : Clause := .duty "出现残缺污损、色彩剥蚀等情形的" "产权所有者或者管理者" "及时修复、更新或者拆除"
theorem rule_ba2e2f132241_17 (f : Key → Fact) :
    evaluate check_ba2e2f132241_17 f = .opposed ↔ Opposed check_ba2e2f132241_17 f :=
  opposed_iff _ _
example : probes check_ba2e2f132241_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第九条（节选）　因改变城市绿线而减少规划绿地的，应当就近落实相同等级、面积的规划绿地。
条件义务
-/
def check_cf94f0279985_9 : Clause := .duty "因改变城市绿线而减少规划绿地的" "" "就近落实相同等级、面积的规划绿地"
theorem rule_cf94f0279985_9 (f : Key → Fact) :
    evaluate check_cf94f0279985_9 f = .opposed ↔ Opposed check_cf94f0279985_9 f :=
  opposed_iff _ _
example : probes check_cf94f0279985_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第二十四条（节选）　树木生长影响市政管线、交通安全以及居民采光、通风和居住安全的，绿化养护管理责任人应当及时组织修剪。
条件义务
-/
def check_cf94f0279985_24 : Clause := .duty "树木生长影响市政管线、交通安全以及居民采光、通风和居住安全的" "绿化养护管理责任人" "及时组织修剪"
theorem rule_cf94f0279985_24 (f : Key → Fact) :
    evaluate check_cf94f0279985_24 f = .opposed ↔ Opposed check_cf94f0279985_24 f :=
  opposed_iff _ _
example : probes check_cf94f0279985_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第十条（节选）　市、县（区）人民政府应当分区分级合理规划设置居家养老服务设施，并按照国家、省规定的建设标准和技术规范建设。
并列义务
-/
def check_6008dd937911_10 : Clause := .both "市、县（区）人民政府" "分区分级合理规划设置居家养老服务设施" "按照国家、省规定的建设标准和技术规范建设"
theorem rule_6008dd937911_10 (f : Key → Fact) :
    evaluate check_6008dd937911_10 f = .opposed ↔ Opposed check_6008dd937911_10 f :=
  opposed_iff _ _
example : probes check_6008dd937911_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第十一条（节选）　未达到配置标准的，所在地县（区）人民政府应当按照规定期限通过新建、改建、购置、置换、租赁等方式配置。
条件义务
-/
def check_6008dd937911_11 : Clause := .duty "未达到配置标准的" "所在地县（区）人民政府" "按照规定期限通过新建、改建、购置、置换、租赁等方式配置"
theorem rule_6008dd937911_11 (f : Key → Fact) :
    evaluate check_6008dd937911_11 f = .opposed ↔ Opposed check_6008dd937911_11 f :=
  opposed_iff _ _
example : probes check_6008dd937911_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第六条（节选）　有关部门编制其他专项规划涉及湿地的，应当征求同级林业主管部门的意见。
条件义务
-/
def check_3268dfc660fc_6 : Clause := .duty "有关部门编制其他专项规划涉及湿地的" "" "征求同级林业主管部门的意见"
theorem rule_3268dfc660fc_6 (f : Key → Fact) :
    evaluate check_3268dfc660fc_6 f = .opposed ↔ Opposed check_3268dfc660fc_6 f :=
  opposed_iff _ _
example : probes check_3268dfc660fc_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第七条（节选）　因湿地保护致使相关权利人的合法权益受到损害的，应当依法给予补偿。
条件义务
-/
def check_3268dfc660fc_7 : Clause := .duty "因湿地保护致使相关权利人的合法权益受到损害的" "" "依法给予补偿"
theorem rule_3268dfc660fc_7 (f : Key → Fact) :
    evaluate check_3268dfc660fc_7 f = .opposed ↔ Opposed check_3268dfc660fc_7 f :=
  opposed_iff _ _
example : probes check_3268dfc660fc_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第九条（节选）　在湿地范围内依法新建、改建建筑物、构筑物的，应当符合有关规划要求。
条件义务
-/
def check_3268dfc660fc_9 : Clause := .duty "在湿地范围内依法新建、改建建筑物、构筑物的" "" "符合有关规划要求"
theorem rule_3268dfc660fc_9 (f : Key → Fact) :
    evaluate check_3268dfc660fc_9 f = .opposed ↔ Opposed check_3268dfc660fc_9 f :=
  opposed_iff _ _
example : probes check_3268dfc660fc_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08508593b2aee
原文节选
第十五条（节选）　各级人民政府未履行爱国卫生工作相关职责的，上级人民政府应当对其主要负责人进行约谈。
条件义务
-/
def check_10f7a59474f3_15 : Clause := .duty "各级人民政府未履行爱国卫生工作相关职责的" "上级人民政府" "对其主要负责人进行约谈"
theorem rule_10f7a59474f3_15 (f : Key → Fact) :
    evaluate check_10f7a59474f3_15 f = .opposed ↔ Opposed check_10f7a59474f3_15 f :=
  opposed_iff _ _
example : probes check_10f7a59474f3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
