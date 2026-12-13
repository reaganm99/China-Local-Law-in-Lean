import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第十五条（节选）　起草地方性法规草案，可以通过书面或者媒体征求意见、召开座谈会、论证会、开展调查研究等方式，听取有关专家、基层群众以及其他各方面的意见和建议；涉及重大问题或者与人民群众切身利益关系密切的地方性法规草案，应当依法举行听证会、论证会。
选项和义务分句分别核对
-/
def check_ad2f08168a05_15 : Rule :=
  ⟨⟨"起草地方性法规草案，", .option, "通过书面或者媒体征求意见、召开座谈会、论证会、开展调查研究等方式，听取有关专家、基层群众以及其他各方面的意见和建议"⟩, ⟨"涉及重大问题或者与人民群众切身利益关系密切的地方性法规草案，", .duty, "依法举行听证会、论证会"⟩⟩
theorem rule_ad2f08168a05_15 (a b : Evidence) :
    verified check_ad2f08168a05_15.first a (review check_ad2f08168a05_15 a b).1 ∧
    verified check_ad2f08168a05_15.second b (review check_ad2f08168a05_15 a b).2 :=
  verified_pair check_ad2f08168a05_15 a b
example : tests check_ad2f08168a05_15 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第十条（节选）　城市规划建设用地范围内的通信和110千伏以下等级电力管线应当入地建设；现有架空通信、电力线路应当按照计划或者配合城市建设逐步入地。
义务和义务分句分别核对
-/
def check_7ada2b8e38d2_10 : Rule :=
  ⟨⟨"城市规划建设用地范围内的通信和110千伏以下等级电力管线", .duty, "入地建设"⟩, ⟨"现有架空通信、电力线路", .duty, "按照计划或者配合城市建设逐步入地"⟩⟩
theorem rule_7ada2b8e38d2_10 (a b : Evidence) :
    verified check_7ada2b8e38d2_10.first a (review check_7ada2b8e38d2_10 a b).1 ∧
    verified check_7ada2b8e38d2_10.second b (review check_7ada2b8e38d2_10 a b).2 :=
  verified_pair check_7ada2b8e38d2_10 a b
example : tests check_7ada2b8e38d2_10 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第二十二条（节选）　工程建设领域用人单位应当将用工实名制管理、工资支付工作情况向本单位工会通报并备案相关资料，工会应当适时对本单位用工实名制管理、工资支付工作情况进行监督。
义务和义务分句分别核对
-/
def check_3aa9a383fe68_22 : Rule :=
  ⟨⟨"工程建设领域用人单位", .duty, "将用工实名制管理、工资支付工作情况向本单位工会通报并备案相关资料"⟩, ⟨"工会", .duty, "适时对本单位用工实名制管理、工资支付工作情况进行监督"⟩⟩
theorem rule_3aa9a383fe68_22 (a b : Evidence) :
    verified check_3aa9a383fe68_22.first a (review check_3aa9a383fe68_22 a b).1 ∧
    verified check_3aa9a383fe68_22.second b (review check_3aa9a383fe68_22 a b).2 :=
  verified_pair check_3aa9a383fe68_22 a b
example : tests check_3aa9a383fe68_22 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第三十四条（节选）　市、县（市、区）人力资源社会保障、住房城乡建设、交通运输、水务等部门可以依法对用人单位工资支付情况进行监督检查，用人单位应当如实提供情况，并按照要求提交相关的资料和证明。
选项和义务分句分别核对
-/
def check_3aa9a383fe68_34 : Rule :=
  ⟨⟨"市、县（市、区）人力资源社会保障、住房城乡建设、交通运输、水务等部门", .option, "依法对用人单位工资支付情况进行监督检查"⟩, ⟨"用人单位", .duty, "如实提供情况，并按照要求提交相关的资料和证明"⟩⟩
theorem rule_3aa9a383fe68_34 (a b : Evidence) :
    verified check_3aa9a383fe68_34.first a (review check_3aa9a383fe68_34 a b).1 ∧
    verified check_3aa9a383fe68_34.second b (review check_3aa9a383fe68_34 a b).2 :=
  verified_pair check_3aa9a383fe68_34 a b
example : tests check_3aa9a383fe68_34 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第九条（节选）　旅游监察机构可以向旅游经营者和旅游从业人员发出《旅游监察询问通知书》《旅游监察协查通知书》《旅游投诉配合处理通知书》，接到通知书的单位和个人应当按照要求办理。
选项和义务分句分别核对
-/
def check_16951e37d460_9 : Rule :=
  ⟨⟨"旅游监察机构", .option, "向旅游经营者和旅游从业人员发出《旅游监察询问通知书》《旅游监察协查通知书》《旅游投诉配合处理通知书》"⟩, ⟨"接到通知书的单位和个人", .duty, "按照要求办理"⟩⟩
theorem rule_16951e37d460_9 (a b : Evidence) :
    verified check_16951e37d460_9.first a (review check_16951e37d460_9 a b).1 ∧
    verified check_16951e37d460_9.second b (review check_16951e37d460_9 a b).2 :=
  verified_pair check_16951e37d460_9 a b
example : tests check_16951e37d460_9 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第二十条（节选）　县（区）人民政府应当在清水海水源保护区建设城乡居民生活污水收集管网和集中处理设施，以及建设生活垃圾收集、转运和集中处理设施，市、县（区）人民政府应当按照事权和支出责任划分原则，将所需经费纳入本级政府预算。
义务和义务分句分别核对
-/
def check_09c65fb6cccb_20 : Rule :=
  ⟨⟨"县（区）人民政府", .duty, "在清水海水源保护区建设城乡居民生活污水收集管网和集中处理设施，以及建设生活垃圾收集、转运和集中处理设施"⟩, ⟨"市、县（区）人民政府", .duty, "按照事权和支出责任划分原则，将所需经费纳入本级政府预算"⟩⟩
theorem rule_09c65fb6cccb_20 (a b : Evidence) :
    verified check_09c65fb6cccb_20.first a (review check_09c65fb6cccb_20 a b).1 ∧
    verified check_09c65fb6cccb_20.second b (review check_09c65fb6cccb_20 a b).2 :=
  verified_pair check_09c65fb6cccb_20 a b
example : tests check_09c65fb6cccb_20 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第四条（节选）　涉及非物质文化遗产项目有关的管理、开发、利用、经营等活动，应当尊重非物质文化遗产的传统形式和内涵，禁止以歪曲、贬损等方式使用非物质文化遗产。
义务和禁令分句分别核对
-/
def check_7574ffbe1e09_4 : Rule :=
  ⟨⟨"涉及非物质文化遗产项目有关的管理、开发、利用、经营等活动，", .duty, "尊重非物质文化遗产的传统形式和内涵"⟩, ⟨"", .ban, "以歪曲、贬损等方式使用非物质文化遗产"⟩⟩
theorem rule_7574ffbe1e09_4 (a b : Evidence) :
    verified check_7574ffbe1e09_4.first a (review check_7574ffbe1e09_4 a b).1 ∧
    verified check_7574ffbe1e09_4.second b (review check_7574ffbe1e09_4 a b).2 :=
  verified_pair check_7574ffbe1e09_4 a b
example : tests check_7574ffbe1e09_4 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第二十八条（节选）　市人民政府应当保障高新区的建设和发展用地；高新区应当集约、高效开发利用土地。
义务和义务分句分别核对
-/
def check_6603e1f86389_28 : Rule :=
  ⟨⟨"市人民政府", .duty, "保障高新区的建设和发展用地"⟩, ⟨"高新区", .duty, "集约、高效开发利用土地"⟩⟩
theorem rule_6603e1f86389_28 (a b : Evidence) :
    verified check_6603e1f86389_28.first a (review check_6603e1f86389_28 a b).1 ∧
    verified check_6603e1f86389_28.second b (review check_6603e1f86389_28 a b).2 :=
  verified_pair check_6603e1f86389_28 a b
example : tests check_6603e1f86389_28 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
