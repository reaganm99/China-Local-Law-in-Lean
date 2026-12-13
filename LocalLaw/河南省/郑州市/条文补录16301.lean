import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第六条（节选）　遗址保护管理机构主要履行以下职责：（一）负责遗址及其历史风貌、自然环境的监测、维护；（二）参与遗址保护各类规划和应急预案的编制及具体实施；
按引导语核对前两项义务
-/
def check_842378fc4b13_6 : Rule :=
  ⟨"遗址保护管理机构主要履行以下职责", .must, "负责遗址及其历史风貌、自然环境的监测、维护", "参与遗址保护各类规划和应急预案的编制及具体实施"⟩
theorem rule_842378fc4b13_6 (e : Evidence) (i : Position) :
    review check_842378fc4b13_6 e i = .fulfilled ↔
    e.applies check_842378fc4b13_6 i (words check_842378fc4b13_6 i) = .yes ∧
    e.fact check_842378fc4b13_6 i (words check_842378fc4b13_6 i) = .yes :=
  positive_iff check_842378fc4b13_6 e i
example : tests check_842378fc4b13_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第十八条（节选）　财政投入的农业资金主要用于下列方面：（一）农业基础设施建设；（二）农业结构调整和特色农业发展；
按引导语核对前两项的归属
-/
def check_d4abce5eb44e_18 : Rule :=
  ⟨"财政投入的农业资金主要用于下列方面", .member, "农业基础设施建设", "农业结构调整和特色农业发展"⟩
theorem rule_d4abce5eb44e_18 (e : Evidence) (i : Position) :
    review check_d4abce5eb44e_18 e i = .listed ↔
    e.applies check_d4abce5eb44e_18 i (words check_d4abce5eb44e_18 i) = .yes ∧
    e.fact check_d4abce5eb44e_18 i (words check_d4abce5eb44e_18 i) = .yes :=
  positive_iff check_d4abce5eb44e_18 e i
example : tests check_d4abce5eb44e_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第二十三条（节选）　财政部门负责农业资金的下列管理和监督工作：（一）编制财政投入农业资金的预算；（二）及时、足额拨付本级财政投入农业的资金和有关项目的配套资金；
按引导语核对前两项的归属
-/
def check_d4abce5eb44e_23 : Rule :=
  ⟨"财政部门负责农业资金的下列管理和监督工作", .member, "编制财政投入农业资金的预算", "及时、足额拨付本级财政投入农业的资金和有关项目的配套资金"⟩
theorem rule_d4abce5eb44e_23 (e : Evidence) (i : Position) :
    review check_d4abce5eb44e_23 e i = .listed ↔
    e.applies check_d4abce5eb44e_23 i (words check_d4abce5eb44e_23 i) = .yes ∧
    e.fact check_d4abce5eb44e_23 i (words check_d4abce5eb44e_23 i) = .yes :=
  positive_iff check_d4abce5eb44e_23 e i
example : tests check_d4abce5eb44e_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第五十五条（节选）　城市公共交通主管部门和其他有关部门有下列情形之一的，由本级人民政府或者有管理权限的部门责令改正，对负有责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究其刑事责任：（一）对未按照规定规划、建设城市公共汽车客运配套设施的建设工程，办理有关审批手续的；（二）对非法侵占城市规划确定的城市公共汽车客运设施用地或者擅自改变土地用途，办理有关审批手续的；
按引导语核对前两项的归属
-/
def check_30f08d120002_55 : Rule :=
  ⟨"城市公共交通主管部门和其他有关部门有下列情形之一的，由本级人民政府或者有管理权限的部门责令改正，对负有责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究其刑事责任", .member, "对未按照规定规划、建设城市公共汽车客运配套设施的建设工程，办理有关审批手续的", "对非法侵占城市规划确定的城市公共汽车客运设施用地或者擅自改变土地用途，办理有关审批手续的"⟩
theorem rule_30f08d120002_55 (e : Evidence) (i : Position) :
    review check_30f08d120002_55 e i = .listed ↔
    e.applies check_30f08d120002_55 i (words check_30f08d120002_55 i) = .yes ∧
    e.fact check_30f08d120002_55 i (words check_30f08d120002_55 i) = .yes :=
  positive_iff check_30f08d120002_55 e i
example : tests check_30f08d120002_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第三十二条（节选）　发生交通事故，不属于依法应当保护现场并立即报警的情形，同时符合下列条件的，双方当事人应当立即撤离现场，恢复道路交通，并可自行协商处理损害赔偿事宜：（一）机动车两方之间发生的不涉及第三方的；（二）机动车能够驾驶行走的；
按引导语核对前两项的归属
-/
def check_aa2dbb1b1725_32 : Rule :=
  ⟨"发生交通事故，不属于依法应当保护现场并立即报警的情形，同时符合下列条件的，双方当事人应当立即撤离现场，恢复道路交通，并可自行协商处理损害赔偿事宜", .member, "机动车两方之间发生的不涉及第三方的", "机动车能够驾驶行走的"⟩
theorem rule_aa2dbb1b1725_32 (e : Evidence) (i : Position) :
    review check_aa2dbb1b1725_32 e i = .listed ↔
    e.applies check_aa2dbb1b1725_32 i (words check_aa2dbb1b1725_32 i) = .yes ∧
    e.fact check_aa2dbb1b1725_32 i (words check_aa2dbb1b1725_32 i) = .yes :=
  positive_iff check_aa2dbb1b1725_32 e i
example : tests check_aa2dbb1b1725_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第四十二条（节选）　交通警察有下列行为之一的，由其所在单位或有管理权限的部门依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）为不符合条件的机动车发放登记证书、行驶证、号牌、检验合格标志的；（二）举办或者参与举办收费停车场等经营活动的；
按引导语核对前两项的归属
-/
def check_aa2dbb1b1725_42 : Rule :=
  ⟨"交通警察有下列行为之一的，由其所在单位或有管理权限的部门依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "为不符合条件的机动车发放登记证书、行驶证、号牌、检验合格标志的", "举办或者参与举办收费停车场等经营活动的"⟩
theorem rule_aa2dbb1b1725_42 (e : Evidence) (i : Position) :
    review check_aa2dbb1b1725_42 e i = .listed ↔
    e.applies check_aa2dbb1b1725_42 i (words check_aa2dbb1b1725_42 i) = .yes ∧
    e.fact check_aa2dbb1b1725_42 i (words check_aa2dbb1b1725_42 i) = .yes :=
  positive_iff check_aa2dbb1b1725_42 e i
example : tests check_aa2dbb1b1725_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第二十四条（节选）　客运出租汽车驾驶员在营运中不得拒载乘客，但有下列情形之一的除外：（一）酗酒或精神病乘客无正常人陪伴的；（二）要求超员、超载行驶的；
按引导语核对前两项的归属
-/
def check_ab3eb89e0c19_24 : Rule :=
  ⟨"客运出租汽车驾驶员在营运中不得拒载乘客，但有下列情形之一的除外", .member, "酗酒或精神病乘客无正常人陪伴的", "要求超员、超载行驶的"⟩
theorem rule_ab3eb89e0c19_24 (e : Evidence) (i : Position) :
    review check_ab3eb89e0c19_24 e i = .listed ↔
    e.applies check_ab3eb89e0c19_24 i (words check_ab3eb89e0c19_24 i) = .yes ∧
    e.fact check_ab3eb89e0c19_24 i (words check_ab3eb89e0c19_24 i) = .yes :=
  positive_iff check_ab3eb89e0c19_24 e i
example : tests check_ab3eb89e0c19_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第四十六条（节选）　客运出租汽车经营者有下列行为之一的，责令限期改正，按下列规定处罚：（一）未按规定建立健全规章制度，违章案件及交通安全事故超标的，处以五千元罚款；（二）拒绝客运出租汽车管理机构查阅其营运资料的，处以一千元罚款；
按引导语核对前两项的归属
-/
def check_ab3eb89e0c19_46 : Rule :=
  ⟨"客运出租汽车经营者有下列行为之一的，责令限期改正，按下列规定处罚", .member, "未按规定建立健全规章制度，违章案件及交通安全事故超标的，处以五千元罚款", "拒绝客运出租汽车管理机构查阅其营运资料的，处以一千元罚款"⟩
theorem rule_ab3eb89e0c19_46 (e : Evidence) (i : Position) :
    review check_ab3eb89e0c19_46 e i = .listed ↔
    e.applies check_ab3eb89e0c19_46 i (words check_ab3eb89e0c19_46 i) = .yes ∧
    e.fact check_ab3eb89e0c19_46 i (words check_ab3eb89e0c19_46 i) = .yes :=
  positive_iff check_ab3eb89e0c19_46 e i
example : tests check_ab3eb89e0c19_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第十条（节选）　建设单位应当履行下列安全生产管理责任：（一）依法选定施工企业和监理单位；（二）在招标文件、施工合同中，安全生产文明施工措施费用应当单列，不得列入招标竞价项目；
按引导语核对前两项的归属
-/
def check_679eae8673c3_10 : Rule :=
  ⟨"建设单位应当履行下列安全生产管理责任", .member, "依法选定施工企业和监理单位", "在招标文件、施工合同中，安全生产文明施工措施费用应当单列，不得列入招标竞价项目"⟩
theorem rule_679eae8673c3_10 (e : Evidence) (i : Position) :
    review check_679eae8673c3_10 e i = .listed ↔
    e.applies check_679eae8673c3_10 i (words check_679eae8673c3_10 i) = .yes ∧
    e.fact check_679eae8673c3_10 i (words check_679eae8673c3_10 i) = .yes :=
  positive_iff check_679eae8673c3_10 e i
example : tests check_679eae8673c3_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第十条（节选）　房屋使用安全责任人承担下列房屋使用安全责任：（一）按照设计用途、使用性质以及房屋权属证明记载的房屋用途使用房屋；（二）对房屋建筑结构、幕墙及其附属设施承担安全使用、隐患治理等责任；
按引导语核对前两项的归属
-/
def check_46296775661d_10 : Rule :=
  ⟨"房屋使用安全责任人承担下列房屋使用安全责任", .member, "按照设计用途、使用性质以及房屋权属证明记载的房屋用途使用房屋", "对房屋建筑结构、幕墙及其附属设施承担安全使用、隐患治理等责任"⟩
theorem rule_46296775661d_10 (e : Evidence) (i : Position) :
    review check_46296775661d_10 e i = .listed ↔
    e.applies check_46296775661d_10 i (words check_46296775661d_10 i) = .yes ∧
    e.fact check_46296775661d_10 i (words check_46296775661d_10 i) = .yes :=
  positive_iff check_46296775661d_10 e i
example : tests check_46296775661d_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第二十一条（节选）　下列范围内的房屋，建设、施工单位应当在施工前委托房屋安全鉴定单位进行结构安全影响鉴定，并在施工全程进行跟踪监测：（一）挤土桩施工，距最近桩基一倍桩身长度范围内的房屋；（二）开挖深度为三米以上的基坑，距离基坑两倍基坑深度范围内的房屋；
按引导语核对前两项的归属
-/
def check_46296775661d_21 : Rule :=
  ⟨"下列范围内的房屋，建设、施工单位应当在施工前委托房屋安全鉴定单位进行结构安全影响鉴定，并在施工全程进行跟踪监测", .member, "挤土桩施工，距最近桩基一倍桩身长度范围内的房屋", "开挖深度为三米以上的基坑，距离基坑两倍基坑深度范围内的房屋"⟩
theorem rule_46296775661d_21 (e : Evidence) (i : Position) :
    review check_46296775661d_21 e i = .listed ↔
    e.applies check_46296775661d_21 i (words check_46296775661d_21 i) = .yes ∧
    e.fact check_46296775661d_21 i (words check_46296775661d_21 i) = .yes :=
  positive_iff check_46296775661d_21 e i
example : tests check_46296775661d_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第二十四条（节选）　涉案物品价格鉴证人员在价格鉴证工作中有下列行为之一的，由主管机关或监察机关给予行政处分；构成犯罪的，依法追究刑事责任：（一）滥用职权、徇私舞弊的；（二）故意出具虚假鉴证结论的；
按引导语核对前两项的归属
-/
def check_0db41c3d6b38_24 : Rule :=
  ⟨"涉案物品价格鉴证人员在价格鉴证工作中有下列行为之一的，由主管机关或监察机关给予行政处分；构成犯罪的，依法追究刑事责任", .member, "滥用职权、徇私舞弊的", "故意出具虚假鉴证结论的"⟩
theorem rule_0db41c3d6b38_24 (e : Evidence) (i : Position) :
    review check_0db41c3d6b38_24 e i = .listed ↔
    e.applies check_0db41c3d6b38_24 i (words check_0db41c3d6b38_24 i) = .yes ∧
    e.fact check_0db41c3d6b38_24 i (words check_0db41c3d6b38_24 i) = .yes :=
  positive_iff check_0db41c3d6b38_24 e i
example : tests check_0db41c3d6b38_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第十五条（节选）　设立燃气供应站（点），符合燃气企业条件的，按照燃气企业办理许可手续，不符合燃气企业条件的，应当符合下列条件，并报市、县（市、区）燃气行政主管部门备案：（一）有符合标准的固定设施；（二）有符合标准并经城乡建设部门审核合格的燃气消防、安全保护设施；
按引导语核对前两项的归属
-/
def check_c436ee3d9097_15 : Rule :=
  ⟨"设立燃气供应站（点），符合燃气企业条件的，按照燃气企业办理许可手续，不符合燃气企业条件的，应当符合下列条件，并报市、县（市、区）燃气行政主管部门备案", .member, "有符合标准的固定设施", "有符合标准并经城乡建设部门审核合格的燃气消防、安全保护设施"⟩
theorem rule_c436ee3d9097_15 (e : Evidence) (i : Position) :
    review check_c436ee3d9097_15 e i = .listed ↔
    e.applies check_c436ee3d9097_15 i (words check_c436ee3d9097_15 i) = .yes ∧
    e.fact check_c436ee3d9097_15 i (words check_c436ee3d9097_15 i) = .yes :=
  positive_iff check_c436ee3d9097_15 e i
example : tests check_c436ee3d9097_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第三十七条（节选）　物业服务人应当按照约定和物业的使用性质，妥善维修养护、清洁、绿化和经营管理业主共有部分，并履行下列义务：（一）及时向业主、物业使用人告知安全、合理使用物业的注意事项；（二）采取加强日常巡查、设置警示标志等合理措施保护业主的人身和财产安全，及时排除安全隐患或者向有关部门报告；
按引导语核对前两项的归属
-/
def check_b41c2e8766ba_37 : Rule :=
  ⟨"物业服务人应当按照约定和物业的使用性质，妥善维修养护、清洁、绿化和经营管理业主共有部分，并履行下列义务", .member, "及时向业主、物业使用人告知安全、合理使用物业的注意事项", "采取加强日常巡查、设置警示标志等合理措施保护业主的人身和财产安全，及时排除安全隐患或者向有关部门报告"⟩
theorem rule_b41c2e8766ba_37 (e : Evidence) (i : Position) :
    review check_b41c2e8766ba_37 e i = .listed ↔
    e.applies check_b41c2e8766ba_37 i (words check_b41c2e8766ba_37 i) = .yes ∧
    e.fact check_b41c2e8766ba_37 i (words check_b41c2e8766ba_37 i) = .yes :=
  positive_iff check_b41c2e8766ba_37 e i
example : tests check_b41c2e8766ba_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第四十二条（节选）　市、县（市）、区林业行政主管部门和其他有关部门的工作人员在生态林管理工作中，有下列行为之一的，由其所在单位或者有管理权限的部门，依法给予处分；构成犯罪的，依法追究其刑事责任：（一）挤占、截留、挪用生态林建设、保护资金的；（二）不按照规定发放承包土地造林补助的；
按引导语核对前两项的归属
-/
def check_ffd240a1b87f_42 : Rule :=
  ⟨"市、县（市）、区林业行政主管部门和其他有关部门的工作人员在生态林管理工作中，有下列行为之一的，由其所在单位或者有管理权限的部门，依法给予处分；构成犯罪的，依法追究其刑事责任", .member, "挤占、截留、挪用生态林建设、保护资金的", "不按照规定发放承包土地造林补助的"⟩
theorem rule_ffd240a1b87f_42 (e : Evidence) (i : Position) :
    review check_ffd240a1b87f_42 e i = .listed ↔
    e.applies check_ffd240a1b87f_42 i (words check_ffd240a1b87f_42 i) = .yes ∧
    e.fact check_ffd240a1b87f_42 i (words check_ffd240a1b87f_42 i) = .yes :=
  positive_iff check_ffd240a1b87f_42 e i
example : tests check_ffd240a1b87f_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第三十五条（节选）　紧急医疗救援机构及其工作人员有下列行为之一的，由市、县（市）、上街区卫生行政部门责令改正；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未执行二十四小时值班制度的；（二）未在规定时间内发出调度指令的；
按引导语核对前两项的归属
-/
def check_1fed1a9eb02e_35 : Rule :=
  ⟨"紧急医疗救援机构及其工作人员有下列行为之一的，由市、县（市）、上街区卫生行政部门责令改正；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未执行二十四小时值班制度的", "未在规定时间内发出调度指令的"⟩
theorem rule_1fed1a9eb02e_35 (e : Evidence) (i : Position) :
    review check_1fed1a9eb02e_35 e i = .listed ↔
    e.applies check_1fed1a9eb02e_35 i (words check_1fed1a9eb02e_35 i) = .yes ∧
    e.fact check_1fed1a9eb02e_35 i (words check_1fed1a9eb02e_35 i) = .yes :=
  positive_iff check_1fed1a9eb02e_35 e i
example : tests check_1fed1a9eb02e_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
