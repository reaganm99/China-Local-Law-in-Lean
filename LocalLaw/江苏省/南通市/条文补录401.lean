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

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第五十八条（节选）　因形势变化或者公共利益需要调整的，应当根据实际设置合理过渡期。
条件义务
-/
def check_2def7840c361_58 : Clause := .duty "因形势变化或者公共利益需要调整的" "" "根据实际设置合理过渡期"
theorem rule_2def7840c361_58 (f : Key → Fact) :
    evaluate check_2def7840c361_58 f = .opposed ↔ Opposed check_2def7840c361_58 f :=
  opposed_iff _ _
example : probes check_2def7840c361_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第二十八条（节选）　住宅小区分期建设的，应当根据分期建设的面积和进度按比例合理配建物业服务用房或者提供满足物业服务活动的临时用房。
条件义务
-/
def check_2af68e9d832a_28 : Clause := .duty "住宅小区分期建设的" "" "根据分期建设的面积和进度按比例合理配建物业服务用房或者提供满足物业服务活动的临时用房"
theorem rule_2af68e9d832a_28 (f : Key → Fact) :
    evaluate check_2af68e9d832a_28 f = .opposed ↔ Opposed check_2af68e9d832a_28 f :=
  opposed_iff _ _
example : probes check_2af68e9d832a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第四十三条（节选）　物业服务企业与业主委员会或者其委托的新选聘的物业服务企业办理交接的，应当在县级物业管理主管部门、街道办事处（镇人民政府）的指导、监督下对物业共用部位、电梯、消防、监控等共用设施设备和相关场地的使用维护现状予以确认。
条件义务
-/
def check_2af68e9d832a_43 : Clause := .duty "物业服务企业与业主委员会或者其委托的新选聘的物业服务企业办理交接的" "" "在县级物业管理主管部门、街道办事处（镇人民政府）的指导、监督下对物业共用部位、电梯、消防、监控等共用设施设备和相关场地的使用维护现状予以确认"
theorem rule_2af68e9d832a_43 (f : Key → Fact) :
    evaluate check_2af68e9d832a_43 f = .opposed ↔ Opposed check_2af68e9d832a_43 f :=
  opposed_iff _ _
example : probes check_2af68e9d832a_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第十一条（节选）　已建成的住宅区未达到养老服务用房配建标准的，所在地县级人民政府应当按照每百户不少于二十平方米的标准通过改建、购买、置换或者租赁等方式调剂解决。
条件义务
-/
def check_0b0128ef2a8e_11 : Clause := .duty "已建成的住宅区未达到养老服务用房配建标准的" "所在地县级人民政府" "按照每百户不少于二十平方米的标准通过改建、购买、置换或者租赁等方式调剂解决"
theorem rule_0b0128ef2a8e_11 (f : Key → Fact) :
    evaluate check_0b0128ef2a8e_11 f = .opposed ↔ Opposed check_0b0128ef2a8e_11 f :=
  opposed_iff _ _
example : probes check_0b0128ef2a8e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第三十二条（节选）　不列入会议议程的，应当在两个月内向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_87603b381bc0_32 : Clause := .duty "不列入会议议程的" "" "在两个月内向常务委员会会议报告或者向提案人说明"
theorem rule_87603b381bc0_32 (f : Key → Fact) :
    evaluate check_87603b381bc0_32 f = .opposed ↔ Opposed check_87603b381bc0_32 f :=
  opposed_iff _ _
example : probes check_87603b381bc0_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第四十一条（节选）　对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的，应当向有关专门委员会或者常务委员会工作机构及时反馈。
条件义务
-/
def check_87603b381bc0_41 : Clause := .duty "对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的" "" "向有关专门委员会或者常务委员会工作机构及时反馈"
theorem rule_87603b381bc0_41 (f : Key → Fact) :
    evaluate check_87603b381bc0_41 f = .opposed ↔ Opposed check_87603b381bc0_41 f :=
  opposed_iff _ _
example : probes check_87603b381bc0_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第四十三条（节选）　涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的，应当专门听取有关群体和组织的意见。
条件义务
-/
def check_87603b381bc0_43 : Clause := .duty "涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的" "" "专门听取有关群体和组织的意见"
theorem rule_87603b381bc0_43 (f : Key → Fact) :
    evaluate check_87603b381bc0_43 f = .opposed ↔ Opposed check_87603b381bc0_43 f :=
  opposed_iff _ _
example : probes check_87603b381bc0_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第六十四条（节选）　未在期限内作出规定的，应当向常务委员会说明情况。
条件义务
-/
def check_87603b381bc0_64 : Clause := .duty "未在期限内作出规定的" "" "向常务委员会说明情况"
theorem rule_87603b381bc0_64 (f : Key → Fact) :
    evaluate check_87603b381bc0_64 f = .opposed ↔ Opposed check_87603b381bc0_64 f :=
  opposed_iff _ _
example : probes check_87603b381bc0_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第十一条（节选）　未取得建筑垃圾处置核准的，施工单位不得将建筑垃圾交由运输单位运输。
条件禁止
-/
def check_3024b1473153_11 : Clause := .ban "未取得建筑垃圾处置核准的" "施工单位" "将建筑垃圾交由运输单位运输"
theorem rule_3024b1473153_11 (f : Key → Fact) :
    evaluate check_3024b1473153_11 f = .opposed ↔ Opposed check_3024b1473153_11 f :=
  opposed_iff _ _
example : probes check_3024b1473153_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第十七条（节选）　未取得建筑垃圾处置（运输）核准的，不得从事建筑垃圾运输活动。
条件禁止
-/
def check_3024b1473153_17 : Clause := .ban "未取得建筑垃圾处置（运输）核准的" "" "从事建筑垃圾运输活动"
theorem rule_3024b1473153_17 (f : Key → Fact) :
    evaluate check_3024b1473153_17 f = .opposed ↔ Opposed check_3024b1473153_17 f :=
  opposed_iff _ _
example : probes check_3024b1473153_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第四十一条（节选）　产生、收集、贮存、运输、利用、处置建筑垃圾造成环境污染的，责任人应当立即清除污染。
条件义务
-/
def check_3024b1473153_41 : Clause := .duty "产生、收集、贮存、运输、利用、处置建筑垃圾造成环境污染的" "责任人" "立即清除污染"
theorem rule_3024b1473153_41 (f : Key → Fact) :
    evaluate check_3024b1473153_41 f = .opposed ↔ Opposed check_3024b1473153_41 f :=
  opposed_iff _ _
example : probes check_3024b1473153_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第二十一条（节选）　对危险房屋实施维修加固的，房屋使用安全责任人应当委托原设计单位或者具有相应资质等级的设计单位出具设计方案。
条件义务
-/
def check_e2a012d66b7d_21 : Clause := .duty "对危险房屋实施维修加固的" "房屋使用安全责任人" "委托原设计单位或者具有相应资质等级的设计单位出具设计方案"
theorem rule_e2a012d66b7d_21 (f : Key → Fact) :
    evaluate check_e2a012d66b7d_21 f = .opposed ↔ Opposed check_e2a012d66b7d_21 f :=
  opposed_iff _ _
example : probes check_e2a012d66b7d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第十二条（节选）　确需变更的，应当按照规定程序报请批准。
条件义务
-/
def check_ce0b4a0c23b1_12 : Clause := .duty "确需变更的" "" "按照规定程序报请批准"
theorem rule_ce0b4a0c23b1_12 (f : Key → Fact) :
    evaluate check_ce0b4a0c23b1_12 f = .opposed ↔ Opposed check_ce0b4a0c23b1_12 f :=
  opposed_iff _ _
example : probes check_ce0b4a0c23b1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第十四条（节选）　物业管理区域内依法配建的人防工程平时用作停车位的，应当向业主开放。
条件义务
-/
def check_ce0b4a0c23b1_14 : Clause := .duty "物业管理区域内依法配建的人防工程平时用作停车位的" "" "向业主开放"
theorem rule_ce0b4a0c23b1_14 (f : Key → Fact) :
    evaluate check_ce0b4a0c23b1_14 f = .opposed ↔ Opposed check_ce0b4a0c23b1_14 f :=
  opposed_iff _ _
example : probes check_ce0b4a0c23b1_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第二十条（节选）　自然资源和规划、生态环境、住房和城乡建设、城市管理、交通运输、农业农村、海洋发展、海事、电力管理等部门编制规划涉及水利工程及其管理范围的，应当事先征求水行政主管部门的意见。
条件义务
-/
def check_39f3af7ad3ce_20 : Clause := .duty "自然资源和规划、生态环境、住房和城乡建设、城市管理、交通运输、农业农村、海洋发展、海事、电力管理等部门编制规划涉及水利工程及其管理范围的" "" "事先征求水行政主管部门的意见"
theorem rule_39f3af7ad3ce_20 (f : Key → Fact) :
    evaluate check_39f3af7ad3ce_20 f = .opposed ↔ Opposed check_39f3af7ad3ce_20 f :=
  opposed_iff _ _
example : probes check_39f3af7ad3ce_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第三十条（节选）　火灾现场需要临时加压供水的，供水单位应当予以配合。
条件义务
-/
def check_499aab650e6e_30 : Clause := .duty "火灾现场需要临时加压供水的" "供水单位" "予以配合"
theorem rule_499aab650e6e_30 (f : Key → Fact) :
    evaluate check_499aab650e6e_30 f = .opposed ↔ Opposed check_499aab650e6e_30 f :=
  opposed_iff _ _
example : probes check_499aab650e6e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文节选
第十三条（节选）　协议涉及生态环境损害修复的，赔偿权利人指定的部门或者机构应当进行修复过程监督和效果评估。
条件义务
-/
def check_7e454b7ad512_13 : Clause := .duty "协议涉及生态环境损害修复的" "赔偿权利人指定的部门或者机构" "进行修复过程监督和效果评估"
theorem rule_7e454b7ad512_13 (f : Key → Fact) :
    evaluate check_7e454b7ad512_13 f = .opposed ↔ Opposed check_7e454b7ad512_13 f :=
  opposed_iff _ _
example : probes check_7e454b7ad512_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文节选
第十一条（节选）　食品安全监督管理部门发现入网餐饮服务提供者存在食品安全违法行为的，应当依法要求第三方平台提供者采取措施及时制止。
条件义务
-/
def check_c4a38278fade_11 : Clause := .duty "食品安全监督管理部门发现入网餐饮服务提供者存在食品安全违法行为的" "" "依法要求第三方平台提供者采取措施及时制止"
theorem rule_c4a38278fade_11 (f : Key → Fact) :
    evaluate check_c4a38278fade_11 f = .opposed ↔ Opposed check_c4a38278fade_11 f :=
  opposed_iff _ _
example : probes check_c4a38278fade_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第二十三条（节选）　出让、划拨土地涉及轨道交通控制保护区的，自然资源和规划部门应当在土地出让、划拨前征求轨道交通经营单位的意见。
条件义务
-/
def check_512384e65fdf_23 : Clause := .duty "出让、划拨土地涉及轨道交通控制保护区的" "自然资源和规划部门" "在土地出让、划拨前征求轨道交通经营单位的意见"
theorem rule_512384e65fdf_23 (f : Key → Fact) :
    evaluate check_512384e65fdf_23 f = .opposed ↔ Opposed check_512384e65fdf_23 f :=
  opposed_iff _ _
example : probes check_512384e65fdf_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第三十二条（节选）　轨道交通经营单位应当执行批准的票价，并明码标价。
并列义务
-/
def check_512384e65fdf_32 : Clause := .both "轨道交通经营单位" "执行批准的票价" "明码标价"
theorem rule_512384e65fdf_32 (f : Key → Fact) :
    evaluate check_512384e65fdf_32 f = .opposed ↔ Opposed check_512384e65fdf_32 f :=
  opposed_iff _ _
example : probes check_512384e65fdf_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第三十三条（节选）　乘客超程乘车的，应当补交超过部分的票款。
条件义务
-/
def check_512384e65fdf_33 : Clause := .duty "乘客超程乘车的" "" "补交超过部分的票款"
theorem rule_512384e65fdf_33 (f : Key → Fact) :
    evaluate check_512384e65fdf_33 f = .opposed ↔ Opposed check_512384e65fdf_33 f :=
  opposed_iff _ _
example : probes check_512384e65fdf_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第四十五条（节选）　沿线建（构）筑物、植物可能妨碍行车瞭望或者侵入线路限界的，责任人应当及时采取措施排除妨碍、消除危险。
条件义务
-/
def check_512384e65fdf_45 : Clause := .duty "沿线建（构）筑物、植物可能妨碍行车瞭望或者侵入线路限界的" "责任人" "及时采取措施排除妨碍、消除危险"
theorem rule_512384e65fdf_45 (f : Key → Fact) :
    evaluate check_512384e65fdf_45 f = .opposed ↔ Opposed check_512384e65fdf_45 f :=
  opposed_iff _ _
example : probes check_512384e65fdf_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第四十六条（节选）　乘客强行进站、乘车或者扰乱安全检查现场秩序的，轨道交通经营单位应当制止并报告公安机关。
条件义务
-/
def check_512384e65fdf_46 : Clause := .duty "乘客强行进站、乘车或者扰乱安全检查现场秩序的" "轨道交通经营单位" "制止并报告公安机关"
theorem rule_512384e65fdf_46 (f : Key → Fact) :
    evaluate check_512384e65fdf_46 f = .opposed ↔ Opposed check_512384e65fdf_46 f :=
  opposed_iff _ _
example : probes check_512384e65fdf_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
