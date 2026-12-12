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

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第三十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_ef6133525b40_37 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_ef6133525b40_37 (f : Key → Fact) :
    evaluate check_ef6133525b40_37 f = .opposed ↔ Opposed check_ef6133525b40_37 f :=
  opposed_iff _ _
example : probes check_ef6133525b40_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第六十条（节选）　地方性法规部分条文被修改的，应当公布新的法规文本。
条件义务
-/
def check_ef6133525b40_60 : Clause := .duty "地方性法规部分条文被修改的" "" "公布新的法规文本"
theorem rule_ef6133525b40_60 (f : Key → Fact) :
    evaluate check_ef6133525b40_60 f = .opposed ↔ Opposed check_ef6133525b40_60 f :=
  opposed_iff _ _
example : probes check_ef6133525b40_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第七十二条（节选）　有关机关未能在期限内作出配套的具体规定的，应当向常务委员会说明。
条件义务
-/
def check_ef6133525b40_72 : Clause := .duty "有关机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明"
theorem rule_ef6133525b40_72 (f : Key → Fact) :
    evaluate check_ef6133525b40_72 f = .opposed ↔ Opposed check_ef6133525b40_72 f :=
  opposed_iff _ _
example : probes check_ef6133525b40_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文节选
第二十五条（节选）　不符合规定的，不得装卸。
条件禁止
-/
def check_b4388f7cdf3e_25 : Clause := .ban "不符合规定的" "" "装卸"
theorem rule_b4388f7cdf3e_25 (f : Key → Fact) :
    evaluate check_b4388f7cdf3e_25 f = .opposed ↔ Opposed check_b4388f7cdf3e_25 f :=
  opposed_iff _ _
example : probes check_b4388f7cdf3e_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文节选
第二十七条（节选）　运输过程中因发生自然灾害、车辆故障以及其他突发事件导致专用车辆处于危险状态的，驾驶人员、押运人员应当及时向当地公安机关、交通运输主管部门和本运输企业报告。
条件义务
-/
def check_b4388f7cdf3e_27 : Clause := .duty "运输过程中因发生自然灾害、车辆故障以及其他突发事件导致专用车辆处于危险状态的" "驾驶人员、押运人员" "及时向当地公安机关、交通运输主管部门和本运输企业报告"
theorem rule_b4388f7cdf3e_27 (f : Key → Fact) :
    evaluate check_b4388f7cdf3e_27 f = .opposed ↔ Opposed check_b4388f7cdf3e_27 f :=
  opposed_iff _ _
example : probes check_b4388f7cdf3e_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文节选
第三十三条（节选）　专用车辆所在企业不自行卸载的，公安机关和交通运输主管部门应当强制卸载。
条件义务
-/
def check_b4388f7cdf3e_33 : Clause := .duty "专用车辆所在企业不自行卸载的" "公安机关和交通运输主管部门" "强制卸载"
theorem rule_b4388f7cdf3e_33 (f : Key → Fact) :
    evaluate check_b4388f7cdf3e_33 f = .opposed ↔ Opposed check_b4388f7cdf3e_33 f :=
  opposed_iff _ _
example : probes check_b4388f7cdf3e_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文节选
第三十九条（节选）　营业范围发生重大变更的，应当重新备案。
条件义务
-/
def check_b4388f7cdf3e_39 : Clause := .duty "营业范围发生重大变更的" "" "重新备案"
theorem rule_b4388f7cdf3e_39 (f : Key → Fact) :
    evaluate check_b4388f7cdf3e_39 f = .opposed ↔ Opposed check_b4388f7cdf3e_39 f :=
  opposed_iff _ _
example : probes check_b4388f7cdf3e_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第二十九条（节选）　在古荔枝树群保护范围内单棵古荔枝树保护范围以外的区域新种植树木或者其他植物的，应当经古荔枝树主管部门论证。
条件义务
-/
def check_d84363101a41_29 : Clause := .duty "在古荔枝树群保护范围内单棵古荔枝树保护范围以外的区域新种植树木或者其他植物的" "" "经古荔枝树主管部门论证"
theorem rule_d84363101a41_29 (f : Key → Fact) :
    evaluate check_d84363101a41_29 f = .opposed ↔ Opposed check_d84363101a41_29 f :=
  opposed_iff _ _
example : probes check_d84363101a41_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第八条（节选）　区（县级市）市容和环境卫生主管部门应当及时依法对投诉、举报事项进行处理，并为投诉人、举报人保密。
并列义务
-/
def check_7b314c82ae9d_8 : Clause := .both "区（县级市）市容和环境卫生主管部门" "及时依法对投诉、举报事项进行处理" "为投诉人、举报人保密"
theorem rule_7b314c82ae9d_8 (f : Key → Fact) :
    evaluate check_7b314c82ae9d_8 f = .opposed ↔ Opposed check_7b314c82ae9d_8 f :=
  opposed_iff _ _
example : probes check_7b314c82ae9d_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第二十条（节选）　临街建筑物因安全防护需要安装防盗网的，应当按照统一规范设置。
条件义务
-/
def check_7b314c82ae9d_20 : Clause := .duty "临街建筑物因安全防护需要安装防盗网的" "" "按照统一规范设置"
theorem rule_7b314c82ae9d_20 (f : Key → Fact) :
    evaluate check_7b314c82ae9d_20 f = .opposed ↔ Opposed check_7b314c82ae9d_20 f :=
  opposed_iff _ _
example : probes check_7b314c82ae9d_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第三十七条（节选）　照明设施出现污损、残缺、断亮的，应当及时进行清洗、修复或者更换。
条件义务
-/
def check_7b314c82ae9d_37 : Clause := .duty "照明设施出现污损、残缺、断亮的" "" "及时进行清洗、修复或者更换"
theorem rule_7b314c82ae9d_37 (f : Key → Fact) :
    evaluate check_7b314c82ae9d_37 f = .opposed ↔ Opposed check_7b314c82ae9d_37 f :=
  opposed_iff _ _
example : probes check_7b314c82ae9d_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第四十五条（节选）　市、区（县级市）市容和环境卫生主管部门应当制作居民家庭垃圾投放指引，并向社会发放。
并列义务
-/
def check_7b314c82ae9d_45 : Clause := .both "市、区（县级市）市容和环境卫生主管部门" "制作居民家庭垃圾投放指引" "向社会发放"
theorem rule_7b314c82ae9d_45 (f : Key → Fact) :
    evaluate check_7b314c82ae9d_45 f = .opposed ↔ Opposed check_7b314c82ae9d_45 f :=
  opposed_iff _ _
example : probes check_7b314c82ae9d_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第四十六条（节选）　市、区（县级市）人民政府应当设置大件垃圾投放处理场所，并向社会公布。
并列义务
-/
def check_7b314c82ae9d_46 : Clause := .both "市、区（县级市）人民政府" "设置大件垃圾投放处理场所" "向社会公布"
theorem rule_7b314c82ae9d_46 (f : Key → Fact) :
    evaluate check_7b314c82ae9d_46 f = .opposed ↔ Opposed check_7b314c82ae9d_46 f :=
  opposed_iff _ _
example : probes check_7b314c82ae9d_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第四十八条（节选）　厨余垃圾管理部门应当制定餐厨垃圾产生、收集、运输、处置等过程的联单制度，并进行实时督查和定期检查。
并列义务
-/
def check_7b314c82ae9d_48 : Clause := .both "厨余垃圾管理部门" "制定餐厨垃圾产生、收集、运输、处置等过程的联单制度" "进行实时督查和定期检查"
theorem rule_7b314c82ae9d_48 (f : Key → Fact) :
    evaluate check_7b314c82ae9d_48 f = .opposed ↔ Opposed check_7b314c82ae9d_48 f :=
  opposed_iff _ _
example : probes check_7b314c82ae9d_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第四十九条（节选）　集贸市场的开办者、经营管理者应当配置统一的密闭式垃圾收集容器，并设置集中、规范的密闭式垃圾房。
并列义务
-/
def check_7b314c82ae9d_49 : Clause := .both "集贸市场的开办者、经营管理者" "配置统一的密闭式垃圾收集容器" "设置集中、规范的密闭式垃圾房"
theorem rule_7b314c82ae9d_49 (f : Key → Fact) :
    evaluate check_7b314c82ae9d_49 f = .opposed ↔ Opposed check_7b314c82ae9d_49 f :=
  opposed_iff _ _
example : probes check_7b314c82ae9d_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第五十一条（节选）　携带宠物在其它场所或者地段活动的，应当有效约束宠物。
条件义务
-/
def check_7b314c82ae9d_51 : Clause := .duty "携带宠物在其它场所或者地段活动的" "" "有效约束宠物"
theorem rule_7b314c82ae9d_51 (f : Key → Fact) :
    evaluate check_7b314c82ae9d_51 f = .opposed ↔ Opposed check_7b314c82ae9d_51 f :=
  opposed_iff _ _
example : probes check_7b314c82ae9d_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第二十一条（节选）　市、区（县级市）人民政府应当每年向本级人民代表大会常务委员会报告上一年度村庄规划的实施情况，并接受监督。
并列义务
-/
def check_666a5303770d_21 : Clause := .both "市、区（县级市）人民政府" "每年向本级人民代表大会常务委员会报告上一年度村庄规划的实施情况" "接受监督"
theorem rule_666a5303770d_21 (f : Key → Fact) :
    evaluate check_666a5303770d_21 f = .opposed ↔ Opposed check_666a5303770d_21 f :=
  opposed_iff _ _
example : probes check_666a5303770d_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第四十一条（节选）　经过批准易地新建住宅的，村民应当在建成新住宅后六个月内拆除原有建筑物并退出原宅基地。
条件义务
-/
def check_666a5303770d_41 : Clause := .duty "经过批准易地新建住宅的" "村民" "在建成新住宅后六个月内拆除原有建筑物并退出原宅基地"
theorem rule_666a5303770d_41 (f : Key → Fact) :
    evaluate check_666a5303770d_41 f = .opposed ↔ Opposed check_666a5303770d_41 f :=
  opposed_iff _ _
example : probes check_666a5303770d_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第十六条（节选）　被确定为气象灾害防御重点单位的，应当按照国家、省有关规定履行气象灾害防御职责。
条件义务
-/
def check_ed55f0012df8_16 : Clause := .duty "被确定为气象灾害防御重点单位的" "" "按照国家、省有关规定履行气象灾害防御职责"
theorem rule_ed55f0012df8_16 (f : Key → Fact) :
    evaluate check_ed55f0012df8_16 f = .opposed ↔ Opposed check_ed55f0012df8_16 f :=
  opposed_iff _ _
example : probes check_ed55f0012df8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第二十一条（节选）　发现存在气象灾害隐患的，应当及时向有关部门报告。
条件义务
-/
def check_ed55f0012df8_21 : Clause := .duty "发现存在气象灾害隐患的" "" "及时向有关部门报告"
theorem rule_ed55f0012df8_21 (f : Key → Fact) :
    evaluate check_ed55f0012df8_21 f = .opposed ↔ Opposed check_ed55f0012df8_21 f :=
  opposed_iff _ _
example : probes check_ed55f0012df8_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文节选
第六条（节选）　市、区（县级市）人民政府及有关部门应当定期开展烟花爆竹安全管理的宣传、教育活动，并在春节、元宵节、清明节、重阳节等重大节日和年例活动期间加大宣传、教育力度。
并列义务
-/
def check_e8afcb552413_6 : Clause := .both "市、区（县级市）人民政府及有关部门" "定期开展烟花爆竹安全管理的宣传、教育活动" "在春节、元宵节、清明节、重阳节等重大节日和年例活动期间加大宣传、教育力度"
theorem rule_e8afcb552413_6 (f : Key → Fact) :
    evaluate check_e8afcb552413_6 f = .opposed ↔ Opposed check_e8afcb552413_6 f :=
  opposed_iff _ _
example : probes check_e8afcb552413_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文节选
第二十二条（节选）　公安部门作出准予许可的，应当将批准燃放的时间、地点、烟花爆竹种类、规格、数量等信息向社会公告。
条件义务
-/
def check_e8afcb552413_22 : Clause := .duty "公安部门作出准予许可的" "" "将批准燃放的时间、地点、烟花爆竹种类、规格、数量等信息向社会公告"
theorem rule_e8afcb552413_22 (f : Key → Fact) :
    evaluate check_e8afcb552413_22 f = .opposed ↔ Opposed check_e8afcb552413_22 f :=
  opposed_iff _ _
example : probes check_e8afcb552413_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文节选
第二十六条（节选）　未成年人购买和燃放烟花爆竹的，应当由监护人或者其他成年人陪同。
条件义务
-/
def check_e8afcb552413_26 : Clause := .duty "未成年人购买和燃放烟花爆竹的" "" "由监护人或者其他成年人陪同"
theorem rule_e8afcb552413_26 (f : Key → Fact) :
    evaluate check_e8afcb552413_26 f = .opposed ↔ Opposed check_e8afcb552413_26 f :=
  opposed_iff _ _
example : probes check_e8afcb552413_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第十一条（节选）　已有的生活垃圾收集、转运和处理设施不符合分类管理要求的，应当由所在地的区（县级市）人民政府组织进行改造。
条件义务
-/
def check_c7d9b1925f80_11 : Clause := .duty "已有的生活垃圾收集、转运和处理设施不符合分类管理要求的" "" "由所在地的区（县级市）人民政府组织进行改造"
theorem rule_c7d9b1925f80_11 (f : Key → Fact) :
    evaluate check_c7d9b1925f80_11 f = .opposed ↔ Opposed check_c7d9b1925f80_11 f :=
  opposed_iff _ _
example : probes check_c7d9b1925f80_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第二十五条（节选）　从事可回收物、厨余垃圾、其他垃圾处理的单位发现接收的垃圾有数量较大的有害垃圾的，应当及时向城市管理和综合执法部门报告。
条件义务
-/
def check_c7d9b1925f80_25 : Clause := .duty "从事可回收物、厨余垃圾、其他垃圾处理的单位发现接收的垃圾有数量较大的有害垃圾的" "" "及时向城市管理和综合执法部门报告"
theorem rule_c7d9b1925f80_25 (f : Key → Fact) :
    evaluate check_c7d9b1925f80_25 f = .opposed ↔ Opposed check_c7d9b1925f80_25 f :=
  opposed_iff _ _
example : probes check_c7d9b1925f80_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第二十九条（节选）　市、区（县级市）城市管理和综合执法、住房城乡建设主管部门应当对城乡生活垃圾的组成、性质、产量等进行常规性调查，并对生活垃圾分类情况进行定期评估。
并列义务
-/
def check_c7d9b1925f80_29 : Clause := .both "市、区（县级市）城市管理和综合执法、住房城乡建设主管部门" "对城乡生活垃圾的组成、性质、产量等进行常规性调查" "对生活垃圾分类情况进行定期评估"
theorem rule_c7d9b1925f80_29 (f : Key → Fact) :
    evaluate check_c7d9b1925f80_29 f = .opposed ↔ Opposed check_c7d9b1925f80_29 f :=
  opposed_iff _ _
example : probes check_c7d9b1925f80_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第二十一条（节选）　养殖专业户新建、改建和扩建养殖场所的，应当到所在地生态环境主管部门登记并接受畜禽养殖污染防治的指导。
条件义务
-/
def check_4f70fd66c3ac_21 : Clause := .duty "养殖专业户新建、改建和扩建养殖场所的" "" "到所在地生态环境主管部门登记并接受畜禽养殖污染防治的指导"
theorem rule_4f70fd66c3ac_21 (f : Key → Fact) :
    evaluate check_4f70fd66c3ac_21 f = .opposed ↔ Opposed check_4f70fd66c3ac_21 f :=
  opposed_iff _ _
example : probes check_4f70fd66c3ac_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第二十三条（节选）　畜禽养殖场、养殖专业户、散养户自行建设污染防治配套设施的，应当确保其正常运行并建立相关设施运行管理台帐。
条件义务
-/
def check_4f70fd66c3ac_23 : Clause := .duty "畜禽养殖场、养殖专业户、散养户自行建设污染防治配套设施的" "" "确保其正常运行并建立相关设施运行管理台帐"
theorem rule_4f70fd66c3ac_23 (f : Key → Fact) :
    evaluate check_4f70fd66c3ac_23 f = .opposed ↔ Opposed check_4f70fd66c3ac_23 f :=
  opposed_iff _ _
example : probes check_4f70fd66c3ac_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第二十八条（节选）　畜禽养殖废弃物经处理后向环境排放的，应当符合省规定的污染物排放标准和本市的重点污染物排放总量控制指标。
条件义务
-/
def check_4f70fd66c3ac_28 : Clause := .duty "畜禽养殖废弃物经处理后向环境排放的" "" "符合省规定的污染物排放标准和本市的重点污染物排放总量控制指标"
theorem rule_4f70fd66c3ac_28 (f : Key → Fact) :
    evaluate check_4f70fd66c3ac_28 f = .opposed ↔ Opposed check_4f70fd66c3ac_28 f :=
  opposed_iff _ _
example : probes check_4f70fd66c3ac_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第二十九条（节选）　采取公司与农户合作模式进行养殖的，公司应当协助农户对畜禽养殖废弃物进行资源化利用和无害化处理。
条件义务
-/
def check_4f70fd66c3ac_29 : Clause := .duty "采取公司与农户合作模式进行养殖的" "公司" "协助农户对畜禽养殖废弃物进行资源化利用和无害化处理"
theorem rule_4f70fd66c3ac_29 (f : Key → Fact) :
    evaluate check_4f70fd66c3ac_29 f = .opposed ↔ Opposed check_4f70fd66c3ac_29 f :=
  opposed_iff _ _
example : probes check_4f70fd66c3ac_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第二十条（节选）　生态公园管理机构应当对生态公园的保护对象进行调查，并登记在册。
并列义务
-/
def check_1bec510dfbeb_20 : Clause := .both "生态公园管理机构" "对生态公园的保护对象进行调查" "登记在册"
theorem rule_1bec510dfbeb_20 (f : Key → Fact) :
    evaluate check_1bec510dfbeb_20 f = .opposed ↔ Opposed check_1bec510dfbeb_20 f :=
  opposed_iff _ _
example : probes check_1bec510dfbeb_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第二十三条（节选）　污水管网运营单位或者污水处理设施运营单位发现排污单位超标排放废水的，应当及时向生态环境主管部门报告。
条件义务
-/
def check_a7ad57ee3bcb_23 : Clause := .duty "污水管网运营单位或者污水处理设施运营单位发现排污单位超标排放废水的" "" "及时向生态环境主管部门报告"
theorem rule_a7ad57ee3bcb_23 (f : Key → Fact) :
    evaluate check_a7ad57ee3bcb_23 f = .opposed ↔ Opposed check_a7ad57ee3bcb_23 f :=
  opposed_iff _ _
example : probes check_a7ad57ee3bcb_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第三十条（节选）　市人民政府、高州市人民政府应当对水库保护区内的水体进行排查，并通过标示牌、政府网站、报刊、广播、电视等载体公布受污染水体区域、责任人及治理达标期限。
并列义务
-/
def check_a7ad57ee3bcb_30 : Clause := .both "市人民政府、高州市人民政府" "对水库保护区内的水体进行排查" "通过标示牌、政府网站、报刊、广播、电视等载体公布受污染水体区域、责任人及治理达标期限"
theorem rule_a7ad57ee3bcb_30 (f : Key → Fact) :
    evaluate check_a7ad57ee3bcb_30 f = .opposed ↔ Opposed check_a7ad57ee3bcb_30 f :=
  opposed_iff _ _
example : probes check_a7ad57ee3bcb_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
