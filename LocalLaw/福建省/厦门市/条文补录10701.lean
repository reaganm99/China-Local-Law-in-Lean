import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第二十一条（节选）　常务委员会决定提请市人民代表大会会议审议的法规案，应当在会议举行前将法规草案及其说明、必要的资料，发给代表。
主语或事项与履行记录
-/
def check_1da5582e4105_21 : Rule :=
  ⟨"常务委员会决定提请市人民代表大会会议审议的法规案，", .subject, "应当在会议举行前将法规草案及其说明、必要的资料，发给代表"⟩
theorem rule_1da5582e4105_21 (e : Evidence) :
    review check_1da5582e4105_21 e = .supports ↔ e.scope check_1da5582e4105_21.lead = .yes ∧
      e.subject check_1da5582e4105_21.lead = .yes ∧ frameMatches check_1da5582e4105_21 e = .yes ∧ e.excepted = .no ∧
      found check_1da5582e4105_21 e true = true ∧ found check_1da5582e4105_21 e false = false :=
  support_iff check_1da5582e4105_21 e
example : tests check_1da5582e4105_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第四十七条（节选）　对环境风貌的保护，应当按照法律、法规和相关规划的要求，严格控制开发建设行为，合理控制建筑物的高度、密度和空间形态，保护城市景观视廊、景点和城市天际轮廓线，保护城市整体风貌。
主语或事项与履行记录
-/
def check_480b70ef33e5_47 : Rule :=
  ⟨"对环境风貌的保护，", .subject, "应当按照法律、法规和相关规划的要求，严格控制开发建设行为，合理控制建筑物的高度、密度和空间形态，保护城市景观视廊、景点和城市天际轮廓线，保护城市整体风貌"⟩
theorem rule_480b70ef33e5_47 (e : Evidence) :
    review check_480b70ef33e5_47 e = .supports ↔ e.scope check_480b70ef33e5_47.lead = .yes ∧
      e.subject check_480b70ef33e5_47.lead = .yes ∧ frameMatches check_480b70ef33e5_47 e = .yes ∧ e.excepted = .no ∧
      found check_480b70ef33e5_47 e true = true ∧ found check_480b70ef33e5_47 e false = false :=
  support_iff check_480b70ef33e5_47 e
example : tests check_480b70ef33e5_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第四十九条（节选）　万石山应当严格保护自然景物和人文景观，控制各类建设行为，有计划地往外迁移景区内居民。
主语或事项与履行记录
-/
def check_480b70ef33e5_49 : Rule :=
  ⟨"万石山", .subject, "应当严格保护自然景物和人文景观，控制各类建设行为，有计划地往外迁移景区内居民"⟩
theorem rule_480b70ef33e5_49 (e : Evidence) :
    review check_480b70ef33e5_49 e = .supports ↔ e.scope check_480b70ef33e5_49.lead = .yes ∧
      e.subject check_480b70ef33e5_49.lead = .yes ∧ frameMatches check_480b70ef33e5_49 e = .yes ∧ e.excepted = .no ∧
      found check_480b70ef33e5_49 e true = true ∧ found check_480b70ef33e5_49 e false = false :=
  support_iff check_480b70ef33e5_49 e
example : tests check_480b70ef33e5_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第九条（节选）　归侨、侨眷因私申请出国（境），出入境管理机关在受理时应当提供方便。
办理场合与履行记录
-/
def check_7d9ddf058f06_9 : Rule :=
  ⟨"归侨、侨眷因私申请出国（境），出入境管理机关在受理时", .event, "应当提供方便"⟩
theorem rule_7d9ddf058f06_9 (e : Evidence) :
    review check_7d9ddf058f06_9 e = .supports ↔ e.scope check_7d9ddf058f06_9.lead = .yes ∧
      e.subject check_7d9ddf058f06_9.lead = .yes ∧ frameMatches check_7d9ddf058f06_9 e = .yes ∧ e.excepted = .no ∧
      found check_7d9ddf058f06_9 e true = true ∧ found check_7d9ddf058f06_9 e false = false :=
  support_iff check_7d9ddf058f06_9 e
example : tests check_7d9ddf058f06_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第二十四条（节选）　本市开展涉外经贸活动及在国（境）外设立办事机构，有关单位应当根据工作需要优先吸收归侨、侨眷参加。
主语或事项与履行记录
-/
def check_7d9ddf058f06_24 : Rule :=
  ⟨"本市开展涉外经贸活动及在国（境）外设立办事机构，有关单位", .subject, "应当根据工作需要优先吸收归侨、侨眷参加"⟩
theorem rule_7d9ddf058f06_24 (e : Evidence) :
    review check_7d9ddf058f06_24 e = .supports ↔ e.scope check_7d9ddf058f06_24.lead = .yes ∧
      e.subject check_7d9ddf058f06_24.lead = .yes ∧ frameMatches check_7d9ddf058f06_24 e = .yes ∧ e.excepted = .no ∧
      found check_7d9ddf058f06_24 e true = true ∧ found check_7d9ddf058f06_24 e false = false :=
  support_iff check_7d9ddf058f06_24 e
example : tests check_7d9ddf058f06_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文节选
第三条（节选）　市、区人民政府每年应当划拨教育督导专项经费，用于督导工作。
主语或事项与履行记录
-/
def check_1a50c49f72fd_3 : Rule :=
  ⟨"市、区人民政府每年", .subject, "应当划拨教育督导专项经费，用于督导工作"⟩
theorem rule_1a50c49f72fd_3 (e : Evidence) :
    review check_1a50c49f72fd_3 e = .supports ↔ e.scope check_1a50c49f72fd_3.lead = .yes ∧
      e.subject check_1a50c49f72fd_3.lead = .yes ∧ frameMatches check_1a50c49f72fd_3 e = .yes ∧ e.excepted = .no ∧
      found check_1a50c49f72fd_3 e true = true ∧ found check_1a50c49f72fd_3 e false = false :=
  support_iff check_1a50c49f72fd_3 e
example : tests check_1a50c49f72fd_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第九条（节选）　家庭成员收入包括法定赡养人、抚养人或者扶养人应当给付的赡养费、抚养费或者扶养费。
主语或事项与履行记录
-/
def check_1ae0a8d58382_9 : Rule :=
  ⟨"家庭成员收入包括法定赡养人、抚养人或者扶养人", .subject, "应当给付的赡养费、抚养费或者扶养费"⟩
theorem rule_1ae0a8d58382_9 (e : Evidence) :
    review check_1ae0a8d58382_9 e = .supports ↔ e.scope check_1ae0a8d58382_9.lead = .yes ∧
      e.subject check_1ae0a8d58382_9.lead = .yes ∧ frameMatches check_1ae0a8d58382_9 e = .yes ∧ e.excepted = .no ∧
      found check_1ae0a8d58382_9 e true = true ∧ found check_1ae0a8d58382_9 e false = false :=
  support_iff check_1ae0a8d58382_9 e
example : tests check_1ae0a8d58382_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第十六条（节选）　申请家庭的收入（资产）、住房面积应当合并计算。
主语或事项与履行记录
-/
def check_8714938a5e45_16 : Rule :=
  ⟨"申请家庭的收入（资产）、住房面积", .subject, "应当合并计算"⟩
theorem rule_8714938a5e45_16 (e : Evidence) :
    review check_8714938a5e45_16 e = .supports ↔ e.scope check_8714938a5e45_16.lead = .yes ∧
      e.subject check_8714938a5e45_16.lead = .yes ∧ frameMatches check_8714938a5e45_16 e = .yes ∧ e.excepted = .no ∧
      found check_8714938a5e45_16 e true = true ∧ found check_8714938a5e45_16 e false = false :=
  support_iff check_8714938a5e45_16 e
example : tests check_8714938a5e45_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第二十四条（节选）　公共机构采购用能产品、设备，应当采购列入政府采购名录中的节能产品、设备。
主语或事项与履行记录
-/
def check_ea9fad361c4a_24 : Rule :=
  ⟨"公共机构采购用能产品、设备，", .subject, "应当采购列入政府采购名录中的节能产品、设备"⟩
theorem rule_ea9fad361c4a_24 (e : Evidence) :
    review check_ea9fad361c4a_24 e = .supports ↔ e.scope check_ea9fad361c4a_24.lead = .yes ∧
      e.subject check_ea9fad361c4a_24.lead = .yes ∧ frameMatches check_ea9fad361c4a_24 e = .yes ∧ e.excepted = .no ∧
      found check_ea9fad361c4a_24 e true = true ∧ found check_ea9fad361c4a_24 e false = false :=
  support_iff check_ea9fad361c4a_24 e
example : tests check_ea9fad361c4a_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第八条（节选）　风景名胜资源调查、评价结果，应当形成规范的调查评价报告，作为划定风景名胜资源保护范围的依据。
主语或事项与履行记录
-/
def check_7f80dd1bf002_8 : Rule :=
  ⟨"风景名胜资源调查、评价结果，", .subject, "应当形成规范的调查评价报告，作为划定风景名胜资源保护范围的依据"⟩
theorem rule_7f80dd1bf002_8 (e : Evidence) :
    review check_7f80dd1bf002_8 e = .supports ↔ e.scope check_7f80dd1bf002_8.lead = .yes ∧
      e.subject check_7f80dd1bf002_8.lead = .yes ∧ frameMatches check_7f80dd1bf002_8 e = .yes ∧ e.excepted = .no ∧
      found check_7f80dd1bf002_8 e true = true ∧ found check_7f80dd1bf002_8 e false = false :=
  support_iff check_7f80dd1bf002_8 e
example : tests check_7f80dd1bf002_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第二十一条（节选）　风景名胜资源保护范围内已建的污染环境、破坏景观和自然风貌以及严重妨碍游览活动的项目、设施和户外广告，应当限期治理或者逐步迁出。
主语或事项与履行记录
-/
def check_7f80dd1bf002_21 : Rule :=
  ⟨"风景名胜资源保护范围内已建的污染环境、破坏景观和自然风貌以及严重妨碍游览活动的项目、设施和户外广告，", .subject, "应当限期治理或者逐步迁出"⟩
theorem rule_7f80dd1bf002_21 (e : Evidence) :
    review check_7f80dd1bf002_21 e = .supports ↔ e.scope check_7f80dd1bf002_21.lead = .yes ∧
      e.subject check_7f80dd1bf002_21.lead = .yes ∧ frameMatches check_7f80dd1bf002_21 e = .yes ∧ e.excepted = .no ∧
      found check_7f80dd1bf002_21 e true = true ∧ found check_7f80dd1bf002_21 e false = false :=
  support_iff check_7f80dd1bf002_21 e
example : tests check_7f80dd1bf002_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
