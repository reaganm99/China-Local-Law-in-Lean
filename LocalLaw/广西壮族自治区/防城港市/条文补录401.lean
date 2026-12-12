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

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第十二条（节选）　因特殊情况需要占用或者改变使用性质的，应当按照法定程序报批。
条件义务
-/
def check_3ef4a50c3a1c_12 : Clause := .duty "因特殊情况需要占用或者改变使用性质的" "" "按照法定程序报批"
theorem rule_3ef4a50c3a1c_12 (f : Key → Fact) :
    evaluate check_3ef4a50c3a1c_12 f = .opposed ↔ Opposed check_3ef4a50c3a1c_12 f :=
  opposed_iff _ _
example : probes check_3ef4a50c3a1c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第十一条（节选）　擅自将农贸市场土地使用权分割转让或者改变用途的，自然资源、住房城乡建设等部门不得办理权属登记。
条件禁止
-/
def check_46ffe9ea3ee1_11 : Clause := .ban "擅自将农贸市场土地使用权分割转让或者改变用途的" "自然资源、住房城乡建设等部门" "办理权属登记"
theorem rule_46ffe9ea3ee1_11 (f : Key → Fact) :
    evaluate check_46ffe9ea3ee1_11 f = .opposed ↔ Opposed check_46ffe9ea3ee1_11 f :=
  opposed_iff _ _
example : probes check_46ffe9ea3ee1_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第十七条（节选）　农贸市场因迁移、合并、分立、扩建、转让、负责人变更等原因变更营业执照登记注册事项的，应当依法办理变更登记。
条件义务
-/
def check_46ffe9ea3ee1_17 : Clause := .duty "农贸市场因迁移、合并、分立、扩建、转让、负责人变更等原因变更营业执照登记注册事项的" "" "依法办理变更登记"
theorem rule_46ffe9ea3ee1_17 (f : Key → Fact) :
    evaluate check_46ffe9ea3ee1_17 f = .opposed ↔ Opposed check_46ffe9ea3ee1_17 f :=
  opposed_iff _ _
example : probes check_46ffe9ea3ee1_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第二十二条（节选）　农贸市场经营活禽的，应当设立隔油池、毛发收集池、沉沙池等设施。
条件义务
-/
def check_46ffe9ea3ee1_22 : Clause := .duty "农贸市场经营活禽的" "" "设立隔油池、毛发收集池、沉沙池等设施"
theorem rule_46ffe9ea3ee1_22 (f : Key → Fact) :
    evaluate check_46ffe9ea3ee1_22 f = .opposed ↔ Opposed check_46ffe9ea3ee1_22 f :=
  opposed_iff _ _
example : probes check_46ffe9ea3ee1_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第二十条（节选）　因技术原因或者地下管位限制等其他特殊原因无法埋地敷设的，应当隐蔽设置并注有明显标识。
条件义务
-/
def check_4ea739918036_20 : Clause := .duty "因技术原因或者地下管位限制等其他特殊原因无法埋地敷设的" "" "隐蔽设置并注有明显标识"
theorem rule_4ea739918036_20 (f : Key → Fact) :
    evaluate check_4ea739918036_20 f = .opposed ↔ Opposed check_4ea739918036_20 f :=
  opposed_iff _ _
example : probes check_4ea739918036_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第三十六条（节选）　宠物在城市道路以及其他公共场所排泄粪便的，饲养人或者管理人应当立即清除。
条件义务
-/
def check_4ea739918036_36 : Clause := .duty "宠物在城市道路以及其他公共场所排泄粪便的" "饲养人或者管理人" "立即清除"
theorem rule_4ea739918036_36 (f : Key → Fact) :
    evaluate check_4ea739918036_36 f = .opposed ↔ Opposed check_4ea739918036_36 f :=
  opposed_iff _ _
example : probes check_4ea739918036_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第三十七条（节选）　从事海洋航运的船舶进入内河和港口的，应当遵守内河的船舶污染物排放标准。
条件义务
-/
def check_4ea739918036_37 : Clause := .duty "从事海洋航运的船舶进入内河和港口的" "" "遵守内河的船舶污染物排放标准"
theorem rule_4ea739918036_37 (f : Key → Fact) :
    evaluate check_4ea739918036_37 f = .opposed ↔ Opposed check_4ea739918036_37 f :=
  opposed_iff _ _
example : probes check_4ea739918036_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第三十一条（节选）　建设工程不具备就地处置、就地资源综合利用条件的，应当及时对建筑垃圾进行转运。
条件义务
-/
def check_896600d8b3fc_31 : Clause := .duty "建设工程不具备就地处置、就地资源综合利用条件的" "" "及时对建筑垃圾进行转运"
theorem rule_896600d8b3fc_31 (f : Key → Fact) :
    evaluate check_896600d8b3fc_31 f = .opposed ↔ Opposed check_896600d8b3fc_31 f :=
  opposed_iff _ _
example : probes check_896600d8b3fc_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市小广告发布管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
原文节选
第七条（节选）　有关主管部门办理、查处小广告违法案件时需要协助的，其他部门应当依法提供协助。
条件义务
-/
def check_f2f61df2a5ee_7 : Clause := .duty "有关主管部门办理、查处小广告违法案件时需要协助的" "其他部门" "依法提供协助"
theorem rule_f2f61df2a5ee_7 (f : Key → Fact) :
    evaluate check_f2f61df2a5ee_7 f = .opposed ↔ Opposed check_f2f61df2a5ee_7 f :=
  opposed_iff _ _
example : probes check_f2f61df2a5ee_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市小广告发布管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
原文节选
第九条（节选）　接到举报的机关应当依法作出处理，并将处理结果及时告知举报人。
并列义务
-/
def check_f2f61df2a5ee_9 : Clause := .both "接到举报的机关" "依法作出处理" "将处理结果及时告知举报人"
theorem rule_f2f61df2a5ee_9 (f : Key → Fact) :
    evaluate check_f2f61df2a5ee_9 f = .opposed ↔ Opposed check_f2f61df2a5ee_9 f :=
  opposed_iff _ _
example : probes check_f2f61df2a5ee_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第八条（节选）　新建停车场项目涉及使用新增建设用地的，应当在土地利用年度计划指标中优先予以安排。
条件义务
-/
def check_834900aadf97_8 : Clause := .duty "新建停车场项目涉及使用新增建设用地的" "" "在土地利用年度计划指标中优先予以安排"
theorem rule_834900aadf97_8 (f : Key → Fact) :
    evaluate check_834900aadf97_8 f = .opposed ↔ Opposed check_834900aadf97_8 f :=
  opposed_iff _ _
example : probes check_834900aadf97_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第十三条（节选）　增设停车设施涉及规划变更的，应当取得所在地县级人民政府自然资源主管部门批准。
条件义务
-/
def check_834900aadf97_13 : Clause := .duty "增设停车设施涉及规划变更的" "" "取得所在地县级人民政府自然资源主管部门批准"
theorem rule_834900aadf97_13 (f : Key → Fact) :
    evaluate check_834900aadf97_13 f = .opposed ↔ Opposed check_834900aadf97_13 f :=
  opposed_iff _ _
example : probes check_834900aadf97_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第十四条（节选）　建设单位或者业主大会（业主委员会）在城市道路规划红线与建筑物之间属于建设单位所有或者业主共有的开放式场地增设停车设施的，应当向所在地县级人民政府城市管理主管部门报告。
条件义务
-/
def check_834900aadf97_14 : Clause := .duty "建设单位或者业主大会（业主委员会）在城市道路规划红线与建筑物之间属于建设单位所有或者业主共有的开放式场地增设停车设施的" "" "向所在地县级人民政府城市管理主管部门报告"
theorem rule_834900aadf97_14 (f : Key → Fact) :
    evaluate check_834900aadf97_14 f = .opposed ↔ Opposed check_834900aadf97_14 f :=
  opposed_iff _ _
example : probes check_834900aadf97_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第二十条（节选）　利用人民防空工程建设停车场的，应当遵守人民防空工程管理法律、法规规定。
条件义务
-/
def check_834900aadf97_20 : Clause := .duty "利用人民防空工程建设停车场的" "" "遵守人民防空工程管理法律、法规规定"
theorem rule_834900aadf97_20 (f : Key → Fact) :
    evaluate check_834900aadf97_20 f = .opposed ↔ Opposed check_834900aadf97_20 f :=
  opposed_iff _ _
example : probes check_834900aadf97_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第二十三条（节选）　政府全额投资建设的公共停车场、道路停车泊位用于经营的，应当采取公开招标等公平竞争方式确定经营者。
条件义务
-/
def check_834900aadf97_23 : Clause := .duty "政府全额投资建设的公共停车场、道路停车泊位用于经营的" "" "采取公开招标等公平竞争方式确定经营者"
theorem rule_834900aadf97_23 (f : Key → Fact) :
    evaluate check_834900aadf97_23 f = .opposed ↔ Opposed check_834900aadf97_23 f :=
  opposed_iff _ _
example : probes check_834900aadf97_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第三十二条（节选）　在指定区域以外停放的，不得有影响市容环境卫生、损毁市政设施、私接水电等行为。
条件禁止
-/
def check_834900aadf97_32 : Clause := .ban "在指定区域以外停放的" "" "有影响市容环境卫生、损毁市政设施、私接水电等行为"
theorem rule_834900aadf97_32 (f : Key → Fact) :
    evaluate check_834900aadf97_32 f = .opposed ↔ Opposed check_834900aadf97_32 f :=
  opposed_iff _ _
example : probes check_834900aadf97_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
原文节选
第五条（节选）　发现排水单位和个人将雨水管道和污水管道相互混接、混排的，应当要求整改。
条件义务
-/
def check_0afc9aad1b2a_5 : Clause := .duty "发现排水单位和个人将雨水管道和污水管道相互混接、混排的" "" "要求整改"
theorem rule_0afc9aad1b2a_5 (f : Key → Fact) :
    evaluate check_0afc9aad1b2a_5 f = .opposed ↔ Opposed check_0afc9aad1b2a_5 f :=
  opposed_iff _ _
example : probes check_0afc9aad1b2a_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第十四条（节选）　报送的相关材料不符合前三款规定的，应当补充完善。
条件义务
-/
def check_738e59bdae18_14 : Clause := .duty "报送的相关材料不符合前三款规定的" "" "补充完善"
theorem rule_738e59bdae18_14 (f : Key → Fact) :
    evaluate check_738e59bdae18_14 f = .opposed ↔ Opposed check_738e59bdae18_14 f :=
  opposed_iff _ _
example : probes check_738e59bdae18_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第十九条（节选）　不能按照立法计划要求的时间提请审议的，应当书面向主任会议说明理由。
条件义务
-/
def check_738e59bdae18_19 : Clause := .duty "不能按照立法计划要求的时间提请审议的" "" "书面向主任会议说明理由"
theorem rule_738e59bdae18_19 (f : Key → Fact) :
    evaluate check_738e59bdae18_19 f = .opposed ↔ Opposed check_738e59bdae18_19 f :=
  opposed_iff _ _
example : probes check_738e59bdae18_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第三十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_738e59bdae18_33 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_738e59bdae18_33 (f : Key → Fact) :
    evaluate check_738e59bdae18_33 f = .opposed ↔ Opposed check_738e59bdae18_33 f :=
  opposed_iff _ _
example : probes check_738e59bdae18_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第四十四条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_738e59bdae18_44 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_738e59bdae18_44 (f : Key → Fact) :
    evaluate check_738e59bdae18_44 f = .opposed ↔ Opposed check_738e59bdae18_44 f :=
  opposed_iff _ _
example : probes check_738e59bdae18_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第五十二条（节选）　决定对市人民代表大会通过的地方性法规不再报请批准的，应当向下一次市人民代表大会会议报告。
条件义务
-/
def check_738e59bdae18_52 : Clause := .duty "决定对市人民代表大会通过的地方性法规不再报请批准的" "" "向下一次市人民代表大会会议报告"
theorem rule_738e59bdae18_52 (f : Key → Fact) :
    evaluate check_738e59bdae18_52 f = .opposed ↔ Opposed check_738e59bdae18_52 f :=
  opposed_iff _ _
example : probes check_738e59bdae18_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第六十五条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会报告并说明情况。
条件义务
-/
def check_738e59bdae18_65 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会报告并说明情况"
theorem rule_738e59bdae18_65 (f : Key → Fact) :
    evaluate check_738e59bdae18_65 f = .opposed ↔ Opposed check_738e59bdae18_65 f :=
  opposed_iff _ _
example : probes check_738e59bdae18_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第十一条（节选）　有关单位应当及时处理举报信息，并对举报人的信息予以保密。
并列义务
-/
def check_dd01acd33b9b_11 : Clause := .both "有关单位" "及时处理举报信息" "对举报人的信息予以保密"
theorem rule_dd01acd33b9b_11 (f : Key → Fact) :
    evaluate check_dd01acd33b9b_11 f = .opposed ↔ Opposed check_dd01acd33b9b_11 f :=
  opposed_iff _ _
example : probes check_dd01acd33b9b_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第三十三条（节选）　农村居民自建房屋需要采砂的，应当严格按照河道采砂管理规定开采。
条件义务
-/
def check_dd01acd33b9b_33 : Clause := .duty "农村居民自建房屋需要采砂的" "" "严格按照河道采砂管理规定开采"
theorem rule_dd01acd33b9b_33 (f : Key → Fact) :
    evaluate check_dd01acd33b9b_33 f = .opposed ↔ Opposed check_dd01acd33b9b_33 f :=
  opposed_iff _ _
example : probes check_dd01acd33b9b_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
