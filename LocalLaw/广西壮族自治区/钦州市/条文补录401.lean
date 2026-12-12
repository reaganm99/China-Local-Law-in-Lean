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

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第十五条（节选）　因公共利益确需更换的，绿化主管部门应当组织论证或者向社会公开征求意见。
条件义务
-/
def check_e36e2f459f74_15 : Clause := .duty "因公共利益确需更换的" "绿化主管部门" "组织论证或者向社会公开征求意见"
theorem rule_e36e2f459f74_15 (f : Key → Fact) :
    evaluate check_e36e2f459f74_15 f = .opposed ↔ Opposed check_e36e2f459f74_15 f :=
  opposed_iff _ _
example : probes check_e36e2f459f74_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第二十四条（节选）　因树木生长影响原有管线、交通设施、照明设施等公共设施或者居民房屋等建筑物使用和安全需要修剪的，绿化管理责任人应当及时修剪。
条件义务
-/
def check_e36e2f459f74_24 : Clause := .duty "因树木生长影响原有管线、交通设施、照明设施等公共设施或者居民房屋等建筑物使用和安全需要修剪的" "绿化管理责任人" "及时修剪"
theorem rule_e36e2f459f74_24 (f : Key → Fact) :
    evaluate check_e36e2f459f74_24 f = .opposed ↔ Opposed check_e36e2f459f74_24 f :=
  opposed_iff _ _
example : probes check_e36e2f459f74_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第九条（节选）　因公共利益等确需修改的，应当报原批准机关批准。
条件义务
-/
def check_4110ab6fce75_9 : Clause := .duty "因公共利益等确需修改的" "" "报原批准机关批准"
theorem rule_4110ab6fce75_9 (f : Key → Fact) :
    evaluate check_4110ab6fce75_9 f = .opposed ↔ Opposed check_4110ab6fce75_9 f :=
  opposed_iff _ _
example : probes check_4110ab6fce75_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第十三条（节选）　利用政府储备土地、存量建设用地建设临时公共停车场的，不得影响正常土地供应。
条件禁止
-/
def check_4110ab6fce75_13 : Clause := .ban "利用政府储备土地、存量建设用地建设临时公共停车场的" "" "影响正常土地供应"
theorem rule_4110ab6fce75_13 (f : Key → Fact) :
    evaluate check_4110ab6fce75_13 f = .opposed ↔ Opposed check_4110ab6fce75_13 f :=
  opposed_iff _ _
example : probes check_4110ab6fce75_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第十五条（节选）　配建、增建停车场的，应当按照规划条件和建设项目停车泊位配建标准进行规划建设。
条件义务
-/
def check_4110ab6fce75_15 : Clause := .duty "配建、增建停车场的" "" "按照规划条件和建设项目停车泊位配建标准进行规划建设"
theorem rule_4110ab6fce75_15 (f : Key → Fact) :
    evaluate check_4110ab6fce75_15 f = .opposed ↔ Opposed check_4110ab6fce75_15 f :=
  opposed_iff _ _
example : probes check_4110ab6fce75_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第十八条（节选）　对于改造新能源专用充能停车泊位、充能设施的，发展改革、住房城乡建设、消防救援、供电等单位应当加强服务指导。
条件义务
-/
def check_4110ab6fce75_18 : Clause := .duty "对于改造新能源专用充能停车泊位、充能设施的" "发展改革、住房城乡建设、消防救援、供电等单位" "加强服务指导"
theorem rule_4110ab6fce75_18 (f : Key → Fact) :
    evaluate check_4110ab6fce75_18 f = .opposed ↔ Opposed check_4110ab6fce75_18 f :=
  opposed_iff _ _
example : probes check_4110ab6fce75_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第十九条（节选）　确需改变的，应当报原批准机关批准。
条件义务
-/
def check_4110ab6fce75_19 : Clause := .duty "确需改变的" "" "报原批准机关批准"
theorem rule_4110ab6fce75_19 (f : Key → Fact) :
    evaluate check_4110ab6fce75_19 f = .opposed ↔ Opposed check_4110ab6fce75_19 f :=
  opposed_iff _ _
example : probes check_4110ab6fce75_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第三十一条（节选）　设置限时段道路车行道停车泊位的，应当在现场公示停车时段、允许停放的范围、违规停车处理方式等内容。
条件义务
-/
def check_4110ab6fce75_31 : Clause := .duty "设置限时段道路车行道停车泊位的" "" "在现场公示停车时段、允许停放的范围、违规停车处理方式等内容"
theorem rule_4110ab6fce75_31 (f : Key → Fact) :
    evaluate check_4110ab6fce75_31 f = .opposed ↔ Opposed check_4110ab6fce75_31 f :=
  opposed_iff _ _
example : probes check_4110ab6fce75_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第二十五条（节选）　由市、区人民政府组织实施示范性整治改造的，保护责任人应当予以配合。
条件义务
-/
def check_c2d1111a3d47_25 : Clause := .duty "由市、区人民政府组织实施示范性整治改造的" "保护责任人" "予以配合"
theorem rule_c2d1111a3d47_25 (f : Key → Fact) :
    evaluate check_c2d1111a3d47_25 f = .opposed ↔ Opposed check_c2d1111a3d47_25 f :=
  opposed_iff _ _
example : probes check_c2d1111a3d47_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第三十四条（节选）　在历史文化街区内开展经营活动的，应当符合历史文化街区保护规划确定的业态布局要求。
条件义务
-/
def check_c2d1111a3d47_34 : Clause := .duty "在历史文化街区内开展经营活动的" "" "符合历史文化街区保护规划确定的业态布局要求"
theorem rule_c2d1111a3d47_34 (f : Key → Fact) :
    evaluate check_c2d1111a3d47_34 f = .opposed ↔ Opposed check_c2d1111a3d47_34 f :=
  opposed_iff _ _
example : probes check_c2d1111a3d47_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第五条（节选）　市、县（区）人民政府应当将坭兴陶土资源保护工作纳入本级国民经济和社会发展规划，并将坭兴陶土资源保护工作经费纳入本级预算。
并列义务
-/
def check_5dae1cc927b7_5 : Clause := .both "市、县（区）人民政府" "将坭兴陶土资源保护工作纳入本级国民经济和社会发展规划" "将坭兴陶土资源保护工作经费纳入本级预算"
theorem rule_5dae1cc927b7_5 (f : Key → Fact) :
    evaluate check_5dae1cc927b7_5 f = .opposed ↔ Opposed check_5dae1cc927b7_5 f :=
  opposed_iff _ _
example : probes check_5dae1cc927b7_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第十六条（节选）　依法转让坭兴陶土采矿权的，应当依照《中华人民共和国矿产资源法》《探矿权采矿权转让管理办法》《广西壮族自治区矿产资源管理条例》等法律、法规的规定办理相关手续。
条件义务
-/
def check_5dae1cc927b7_16 : Clause := .duty "依法转让坭兴陶土采矿权的" "" "依照《中华人民共和国矿产资源法》《探矿权采矿权转让管理办法》《广西壮族自治区矿产资源管理条例》等法律、法规的规定办理相关手续"
theorem rule_5dae1cc927b7_16 (f : Key → Fact) :
    evaluate check_5dae1cc927b7_16 f = .opposed ↔ Opposed check_5dae1cc927b7_16 f :=
  opposed_iff _ _
example : probes check_5dae1cc927b7_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第二十三条（节选）　建设单位在施工中采挖出坭兴陶土的，应当向项目所在地的市、县（区）人民政府国土资源主管部门报告。
条件义务
-/
def check_5dae1cc927b7_23 : Clause := .duty "建设单位在施工中采挖出坭兴陶土的" "" "向项目所在地的市、县（区）人民政府国土资源主管部门报告"
theorem rule_5dae1cc927b7_23 (f : Key → Fact) :
    evaluate check_5dae1cc927b7_23 f = .opposed ↔ Opposed check_5dae1cc927b7_23 f :=
  opposed_iff _ _
example : probes check_5dae1cc927b7_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第十三条（节选）　报送的相关材料不符合前两款规定的，应当要求提案人补充完善。
条件义务
-/
def check_43791976b6d3_13 : Clause := .duty "报送的相关材料不符合前两款规定的" "" "要求提案人补充完善"
theorem rule_43791976b6d3_13 (f : Key → Fact) :
    evaluate check_43791976b6d3_13 f = .opposed ↔ Opposed check_43791976b6d3_13 f :=
  opposed_iff _ _
example : probes check_43791976b6d3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第十四条（节选）　起草单位应当制定起草工作方案，并报送有关的专门委员会及常务委员会法制工作机构。
并列义务
-/
def check_43791976b6d3_14 : Clause := .both "起草单位" "制定起草工作方案" "报送有关的专门委员会及常务委员会法制工作机构"
theorem rule_43791976b6d3_14 (f : Key → Fact) :
    evaluate check_43791976b6d3_14 f = .opposed ↔ Opposed check_43791976b6d3_14 f :=
  opposed_iff _ _
example : probes check_43791976b6d3_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第三十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_43791976b6d3_33 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_43791976b6d3_33 (f : Key → Fact) :
    evaluate check_43791976b6d3_33 f = .opposed ↔ Opposed check_43791976b6d3_33 f :=
  opposed_iff _ _
example : probes check_43791976b6d3_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第四十三条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_43791976b6d3_43 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_43791976b6d3_43 (f : Key → Fact) :
    evaluate check_43791976b6d3_43 f = .opposed ↔ Opposed check_43791976b6d3_43 f :=
  opposed_iff _ _
example : probes check_43791976b6d3_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第五十二条（节选）　决定对市人民代表大会通过的地方性法规不再报请批准的，应当向下一次市人民代表大会会议报告。
条件义务
-/
def check_43791976b6d3_52 : Clause := .duty "决定对市人民代表大会通过的地方性法规不再报请批准的" "" "向下一次市人民代表大会会议报告"
theorem rule_43791976b6d3_52 (f : Key → Fact) :
    evaluate check_43791976b6d3_52 f = .opposed ↔ Opposed check_43791976b6d3_52 f :=
  opposed_iff _ _
example : probes check_43791976b6d3_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第二十一条（节选）　责任单位创先争优工作符合绩效加分情形的，应当予以加分。
条件义务
-/
def check_92d9d18e5196_21 : Clause := .duty "责任单位创先争优工作符合绩效加分情形的" "" "予以加分"
theorem rule_92d9d18e5196_21 (f : Key → Fact) :
    evaluate check_92d9d18e5196_21 f = .opposed ↔ Opposed check_92d9d18e5196_21 f :=
  opposed_iff _ _
example : probes check_92d9d18e5196_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第十一条（节选）　确需变更的，应当依照原编制和批准程序进行。
条件义务
-/
def check_47ceeebc13d5_11 : Clause := .duty "确需变更的" "" "依照原编制和批准程序进行"
theorem rule_47ceeebc13d5_11 (f : Key → Fact) :
    evaluate check_47ceeebc13d5_11 f = .opposed ↔ Opposed check_47ceeebc13d5_11 f :=
  opposed_iff _ _
example : probes check_47ceeebc13d5_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第十六条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_47ceeebc13d5_16 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_47ceeebc13d5_16 (f : Key → Fact) :
    evaluate check_47ceeebc13d5_16 f = .opposed ↔ Opposed check_47ceeebc13d5_16 f :=
  opposed_iff _ _
example : probes check_47ceeebc13d5_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第二十二条（节选）　因饮用水水源保护采取的措施给公民、法人或者非法人组织的合法权益造成损害的，应当依法给予补偿。
条件义务
-/
def check_6f5d7de4f754_22 : Clause := .duty "因饮用水水源保护采取的措施给公民、法人或者非法人组织的合法权益造成损害的" "" "依法给予补偿"
theorem rule_6f5d7de4f754_22 (f : Key → Fact) :
    evaluate check_6f5d7de4f754_22 f = .opposed ↔ Opposed check_6f5d7de4f754_22 f :=
  opposed_iff _ _
example : probes check_6f5d7de4f754_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
