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

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第十七条（节选）　对不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_1085f4ddfce7_17 : Clause := .duty "对不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_1085f4ddfce7_17 (f : Key → Fact) :
    evaluate check_1085f4ddfce7_17 f = .opposed ↔ Opposed check_1085f4ddfce7_17 f :=
  opposed_iff _ _
example : probes check_1085f4ddfce7_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第五十条（节选）　地方性法规明确要求有关国家机关对专门事项作出配套规定的，有关国家机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_1085f4ddfce7_50 : Clause := .duty "地方性法规明确要求有关国家机关对专门事项作出配套规定的" "有关国家机关" "自法规施行之日起一年内作出规定"
theorem rule_1085f4ddfce7_50 (f : Key → Fact) :
    evaluate check_1085f4ddfce7_50 f = .opposed ↔ Opposed check_1085f4ddfce7_50 f :=
  opposed_iff _ _
example : probes check_1085f4ddfce7_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第七条（节选）　经依法批准占用永久基本农田以外耕地的，应当按照有关规定通过储备补充耕地指标、实施土地整理补充耕地等途径落实耕地占补平衡。
条件义务
-/
def check_200235256754_7 : Clause := .duty "经依法批准占用永久基本农田以外耕地的" "" "按照有关规定通过储备补充耕地指标、实施土地整理补充耕地等途径落实耕地占补平衡"
theorem rule_200235256754_7 (f : Key → Fact) :
    evaluate check_200235256754_7 f = .opposed ↔ Opposed check_200235256754_7 f :=
  opposed_iff _ _
example : probes check_200235256754_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第十六条（节选）　南岳区人民政府应当在风景名胜区和集中供水饮用水水源保护区范围之外划定公墓区，并对殡葬活动予以规范。
并列义务
-/
def check_9713ae27cae4_16 : Clause := .both "南岳区人民政府" "在风景名胜区和集中供水饮用水水源保护区范围之外划定公墓区" "对殡葬活动予以规范"
theorem rule_9713ae27cae4_16 (f : Key → Fact) :
    evaluate check_9713ae27cae4_16 f = .opposed ↔ Opposed check_9713ae27cae4_16 f :=
  opposed_iff _ _
example : probes check_9713ae27cae4_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第五条（节选）　市、县（市、区）人民政府应当将历史文化名城保护工作纳入国民经济和社会发展规划，并将历史文化名城保护工作所需经费列入同级财政预算。
并列义务
-/
def check_691de0cbc7a1_5 : Clause := .both "市、县（市、区）人民政府" "将历史文化名城保护工作纳入国民经济和社会发展规划" "将历史文化名城保护工作所需经费列入同级财政预算"
theorem rule_691de0cbc7a1_5 (f : Key → Fact) :
    evaluate check_691de0cbc7a1_5 f = .opposed ↔ Opposed check_691de0cbc7a1_5 f :=
  opposed_iff _ _
example : probes check_691de0cbc7a1_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第二十三条（节选）　招牌残缺污损、含有不健康内容或者存在安全隐患的，应当及时修复、更换或者拆除。
条件义务
-/
def check_756c57fa6d76_23 : Clause := .duty "招牌残缺污损、含有不健康内容或者存在安全隐患的" "" "及时修复、更换或者拆除"
theorem rule_756c57fa6d76_23 (f : Key → Fact) :
    evaluate check_756c57fa6d76_23 f = .opposed ↔ Opposed check_756c57fa6d76_23 f :=
  opposed_iff _ _
example : probes check_756c57fa6d76_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡阳市城市道路挖掘施工管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019328725d3c7fcf
原文节选
第七条（节选）　挖掘施工单位或者个人不具备道路及附属设施修复资质的，应当委托具有相应资质的施工单位进行修复。
条件义务
-/
def check_29b665f23472_7 : Clause := .duty "挖掘施工单位或者个人不具备道路及附属设施修复资质的" "" "委托具有相应资质的施工单位进行修复"
theorem rule_29b665f23472_7 (f : Key → Fact) :
    evaluate check_29b665f23472_7 f = .opposed ↔ Opposed check_29b665f23472_7 f :=
  opposed_iff _ _
example : probes check_29b665f23472_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡阳市慈善促进若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a96102b0350dc
原文节选
第六条（节选）　个人通过网络向社会公开求助的，应当在国务院民政部门指定的个人求助网络服务平台发布求助信息。
条件义务
-/
def check_972c0a77ac30_6 : Clause := .duty "个人通过网络向社会公开求助的" "" "在国务院民政部门指定的个人求助网络服务平台发布求助信息"
theorem rule_972c0a77ac30_6 (f : Key → Fact) :
    evaluate check_972c0a77ac30_6 f = .opposed ↔ Opposed check_972c0a77ac30_6 f :=
  opposed_iff _ _
example : probes check_972c0a77ac30_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第十九条（节选）　市、县（市）、南岳区人民政府公安机关交通管理部门、城市管理主管部门应当每年对道路临时停车泊位进行评估，并依据评估结果对道路临时停车泊位的施划进行调整。
并列义务
-/
def check_6354d1eb0403_19 : Clause := .both "市、县（市）、南岳区人民政府公安机关交通管理部门、城市管理主管部门" "每年对道路临时停车泊位进行评估" "依据评估结果对道路临时停车泊位的施划进行调整"
theorem rule_6354d1eb0403_19 (f : Key → Fact) :
    evaluate check_6354d1eb0403_19 f = .opposed ↔ Opposed check_6354d1eb0403_19 f :=
  opposed_iff _ _
example : probes check_6354d1eb0403_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第二十四条（节选）　业主要求以按月、按年等租期形式承租尚未处置的配建停车设施泊位的，建设单位不得以只售不租为由拒绝出租。
条件禁止
-/
def check_6354d1eb0403_24 : Clause := .ban "业主要求以按月、按年等租期形式承租尚未处置的配建停车设施泊位的" "建设单位" "以只售不租为由拒绝出租"
theorem rule_6354d1eb0403_24 (f : Key → Fact) :
    evaluate check_6354d1eb0403_24 f = .opposed ↔ Opposed check_6354d1eb0403_24 f :=
  opposed_iff _ _
example : probes check_6354d1eb0403_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文节选
第三条（节选）　各级人民政府应当建立健全森林防火责任制度，并将森林防火工作纳入绩效考核和应急管理范围。
并列义务
-/
def check_87b13c36a89b_3 : Clause := .both "各级人民政府" "建立健全森林防火责任制度" "将森林防火工作纳入绩效考核和应急管理范围"
theorem rule_87b13c36a89b_3 (f : Key → Fact) :
    evaluate check_87b13c36a89b_3 f = .opposed ↔ Opposed check_87b13c36a89b_3 f :=
  opposed_iff _ _
example : probes check_87b13c36a89b_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
