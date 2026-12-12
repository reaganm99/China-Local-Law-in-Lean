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

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第十八条（节选）　常务委员会各工作机构组织起草法规草案召开座谈会、论证会、听证会或者进行其他调研、起草活动的，市人民政府司法行政部门、市人民政府有关部门应当参加。
条件义务
-/
def check_e4ca6d605263_18 : Clause := .duty "常务委员会各工作机构组织起草法规草案召开座谈会、论证会、听证会或者进行其他调研、起草活动的" "市人民政府司法行政部门、市人民政府有关部门" "参加"
theorem rule_e4ca6d605263_18 (f : Key → Fact) :
    evaluate check_e4ca6d605263_18 f = .opposed ↔ Opposed check_e4ca6d605263_18 f :=
  opposed_iff _ _
example : probes check_e4ca6d605263_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第三十二条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_e4ca6d605263_32 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_e4ca6d605263_32 (f : Key → Fact) :
    evaluate check_e4ca6d605263_32 f = .opposed ↔ Opposed check_e4ca6d605263_32 f :=
  opposed_iff _ _
example : probes check_e4ca6d605263_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第三十九条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_e4ca6d605263_39 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_e4ca6d605263_39 (f : Key → Fact) :
    evaluate check_e4ca6d605263_39 f = .opposed ↔ Opposed check_e4ca6d605263_39 f :=
  opposed_iff _ _
example : probes check_e4ca6d605263_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第五十八条（节选）　有关机关在期限内未能作出配套规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_e4ca6d605263_58 : Clause := .duty "有关机关在期限内未能作出配套规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_e4ca6d605263_58 (f : Key → Fact) :
    evaluate check_e4ca6d605263_58 f = .opposed ↔ Opposed check_e4ca6d605263_58 f :=
  opposed_iff _ _
example : probes check_e4ca6d605263_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第十九条（节选）　养犬人变更住址、联系方式、饲养场所的，应当在三十日内申请办理养犬变更登记。
条件义务
-/
def check_c6cc90aee13c_19 : Clause := .duty "养犬人变更住址、联系方式、饲养场所的" "" "在三十日内申请办理养犬变更登记"
theorem rule_c6cc90aee13c_19 (f : Key → Fact) :
    evaluate check_c6cc90aee13c_19 f = .opposed ↔ Opposed check_c6cc90aee13c_19 f :=
  opposed_iff _ _
example : probes check_c6cc90aee13c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第二十九条（节选）　其他单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_c6cc90aee13c_29 : Clause := .duty "其他单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_c6cc90aee13c_29 (f : Key → Fact) :
    evaluate check_c6cc90aee13c_29 f = .opposed ↔ Opposed check_c6cc90aee13c_29 f :=
  opposed_iff _ _
example : probes check_c6cc90aee13c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第三十二条（节选）　养犬人放弃饲养的，应当将犬只送交到收容留检场所。
条件义务
-/
def check_c6cc90aee13c_32 : Clause := .duty "养犬人放弃饲养的" "" "将犬只送交到收容留检场所"
theorem rule_c6cc90aee13c_32 (f : Key → Fact) :
    evaluate check_c6cc90aee13c_32 f = .opposed ↔ Opposed check_c6cc90aee13c_32 f :=
  opposed_iff _ _
example : probes check_c6cc90aee13c_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第三十三条（节选）　养犬人认领其犬只的，应当承担犬只在留检场所发生的费用。
条件义务
-/
def check_c6cc90aee13c_33 : Clause := .duty "养犬人认领其犬只的" "" "承担犬只在留检场所发生的费用"
theorem rule_c6cc90aee13c_33 (f : Key → Fact) :
    evaluate check_c6cc90aee13c_33 f = .opposed ↔ Opposed check_c6cc90aee13c_33 f :=
  opposed_iff _ _
example : probes check_c6cc90aee13c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第三十六条（节选）　经营者从事犬只饲养、销售、诊疗、美容、寄养、训练、展览、表演等活动的，应当依法办理相关登记。
条件义务
-/
def check_c6cc90aee13c_36 : Clause := .duty "经营者从事犬只饲养、销售、诊疗、美容、寄养、训练、展览、表演等活动的" "" "依法办理相关登记"
theorem rule_c6cc90aee13c_36 (f : Key → Fact) :
    evaluate check_c6cc90aee13c_36 f = .opposed ↔ Opposed check_c6cc90aee13c_36 f :=
  opposed_iff _ _
example : probes check_c6cc90aee13c_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第十三条（节选）　建设行政管理部门或者其他行政管理部门发现管廊建设单位竣工验收违反有关规定的，应当依法责令其限期整改、组织竣工验收。
条件义务
-/
def check_f63c41f8068a_13 : Clause := .duty "建设行政管理部门或者其他行政管理部门发现管廊建设单位竣工验收违反有关规定的" "" "依法责令其限期整改、组织竣工验收"
theorem rule_f63c41f8068a_13 (f : Key → Fact) :
    evaluate check_f63c41f8068a_13 f = .opposed ↔ Opposed check_f63c41f8068a_13 f :=
  opposed_iff _ _
example : probes check_f63c41f8068a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第二十六条（节选）　符合听证条件的，应当告知当事人有要求举行听证的权利。
条件义务
-/
def check_8915c30b0427_26 : Clause := .duty "符合听证条件的" "" "告知当事人有要求举行听证的权利"
theorem rule_8915c30b0427_26 (f : Key → Fact) :
    evaluate check_8915c30b0427_26 f = .opposed ↔ Opposed check_8915c30b0427_26 f :=
  opposed_iff _ _
example : probes check_8915c30b0427_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第六条（节选）　白银市人民政府、景泰县人民政府应当将永泰城址保护工作纳入本级国民经济和社会发展规划及国土空间规划，并将保护经费列入本级财政预算。
并列义务
-/
def check_375f46d7720c_6 : Clause := .both "白银市人民政府、景泰县人民政府" "将永泰城址保护工作纳入本级国民经济和社会发展规划及国土空间规划" "将保护经费列入本级财政预算"
theorem rule_375f46d7720c_6 (f : Key → Fact) :
    evaluate check_375f46d7720c_6 f = .opposed ↔ Opposed check_375f46d7720c_6 f :=
  opposed_iff _ _
example : probes check_375f46d7720c_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第十六条（节选）　市、县（区）疾病预防控制机构应当定期开展病媒生物密度监测，并向同级卫生健康主管部门报告监测结果。
并列义务
-/
def check_e01d2490cd33_16 : Clause := .both "市、县（区）疾病预防控制机构" "定期开展病媒生物密度监测" "向同级卫生健康主管部门报告监测结果"
theorem rule_e01d2490cd33_16 (f : Key → Fact) :
    evaluate check_e01d2490cd33_16 f = .opposed ↔ Opposed check_e01d2490cd33_16 f :=
  opposed_iff _ _
example : probes check_e01d2490cd33_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第二十五条（节选）　被监督的单位和个人应当给予配合，并对存在的问题进行整改。
并列义务
-/
def check_e01d2490cd33_25 : Clause := .both "被监督的单位和个人" "给予配合" "对存在的问题进行整改"
theorem rule_e01d2490cd33_25 (f : Key → Fact) :
    evaluate check_e01d2490cd33_25 f = .opposed ↔ Opposed check_e01d2490cd33_25 f :=
  opposed_iff _ _
example : probes check_e01d2490cd33_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第二十六条（节选）　在祖厉河流域沿岸新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他涉水设施的，应当依法进行生态环境影响评价。
条件义务
-/
def check_0dfddc58cb18_26 : Clause := .duty "在祖厉河流域沿岸新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他涉水设施的" "" "依法进行生态环境影响评价"
theorem rule_0dfddc58cb18_26 (f : Key → Fact) :
    evaluate check_0dfddc58cb18_26 f = .opposed ↔ Opposed check_0dfddc58cb18_26 f :=
  opposed_iff _ _
example : probes check_0dfddc58cb18_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
