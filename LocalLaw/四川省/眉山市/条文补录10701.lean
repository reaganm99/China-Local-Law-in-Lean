import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第九条（节选）　新增补为文物保护单位的三苏遗址遗迹保护区域，应当依法及时划定并公布。
主语或事项与履行记录
-/
def check_75ab04cb9e41_9 : Rule :=
  ⟨"新增补为文物保护单位的三苏遗址遗迹保护区域，", .subject, "应当依法及时划定并公布"⟩
theorem rule_75ab04cb9e41_9 (e : Evidence) :
    review check_75ab04cb9e41_9 e = .supports ↔ e.scope check_75ab04cb9e41_9.lead = .yes ∧
      e.subject check_75ab04cb9e41_9.lead = .yes ∧ frameMatches check_75ab04cb9e41_9 e = .yes ∧ e.excepted = .no ∧
      found check_75ab04cb9e41_9 e true = true ∧ found check_75ab04cb9e41_9 e false = false :=
  support_iff check_75ab04cb9e41_9 e
example : tests check_75ab04cb9e41_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第五十七条（节选）　本市应当加强与成都市、德阳市、资阳市交流合作，协同推进其他协商确定的合作事项。
主语或事项与履行记录
-/
def check_3d593e3ad18e_57 : Rule :=
  ⟨"本市", .subject, "应当加强与成都市、德阳市、资阳市交流合作，协同推进其他协商确定的合作事项"⟩
theorem rule_3d593e3ad18e_57 (e : Evidence) :
    review check_3d593e3ad18e_57 e = .supports ↔ e.scope check_3d593e3ad18e_57.lead = .yes ∧
      e.subject check_3d593e3ad18e_57.lead = .yes ∧ frameMatches check_3d593e3ad18e_57 e = .yes ∧ e.excepted = .no ∧
      found check_3d593e3ad18e_57 e true = true ∧ found check_3d593e3ad18e_57 e false = false :=
  support_iff check_3d593e3ad18e_57 e
example : tests check_3d593e3ad18e_57 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第五条（节选）　地方性法规应当明确、具体，具有针对性和可执行性。
主语或事项与履行记录
-/
def check_6fd0924362eb_5 : Rule :=
  ⟨"地方性法规", .subject, "应当明确、具体，具有针对性和可执行性"⟩
theorem rule_6fd0924362eb_5 (e : Evidence) :
    review check_6fd0924362eb_5 e = .supports ↔ e.scope check_6fd0924362eb_5.lead = .yes ∧
      e.subject check_6fd0924362eb_5.lead = .yes ∧ frameMatches check_6fd0924362eb_5 e = .yes ∧ e.excepted = .no ∧
      found check_6fd0924362eb_5 e true = true ∧ found check_6fd0924362eb_5 e false = false :=
  support_iff check_6fd0924362eb_5 e
example : tests check_6fd0924362eb_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第十七条（节选）　机动车和非机动车应当分别顺向、有序停放在相应的停车泊位、停放点或者其他准许停放车辆的区域。
主语或事项与履行记录
-/
def check_97d3876da6a5_17 : Rule :=
  ⟨"机动车和非机动车", .subject, "应当分别顺向、有序停放在相应的停车泊位、停放点或者其他准许停放车辆的区域"⟩
theorem rule_97d3876da6a5_17 (e : Evidence) :
    review check_97d3876da6a5_17 e = .supports ↔ e.scope check_97d3876da6a5_17.lead = .yes ∧
      e.subject check_97d3876da6a5_17.lead = .yes ∧ frameMatches check_97d3876da6a5_17 e = .yes ∧ e.excepted = .no ∧
      found check_97d3876da6a5_17 e true = true ∧ found check_97d3876da6a5_17 e false = false :=
  support_iff check_97d3876da6a5_17 e
example : tests check_97d3876da6a5_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第三十七条（节选）　新建、改建、扩建具有餐饮功能的建筑物，应当合理设计餐饮场所专用烟道。
主语或事项与履行记录
-/
def check_97d3876da6a5_37 : Rule :=
  ⟨"新建、改建、扩建具有餐饮功能的建筑物，", .subject, "应当合理设计餐饮场所专用烟道"⟩
theorem rule_97d3876da6a5_37 (e : Evidence) :
    review check_97d3876da6a5_37 e = .supports ↔ e.scope check_97d3876da6a5_37.lead = .yes ∧
      e.subject check_97d3876da6a5_37.lead = .yes ∧ frameMatches check_97d3876da6a5_37 e = .yes ∧ e.excepted = .no ∧
      found check_97d3876da6a5_37 e true = true ∧ found check_97d3876da6a5_37 e false = false :=
  support_iff check_97d3876da6a5_37 e
example : tests check_97d3876da6a5_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第十条（节选）　乘坐公共交通工具应当依次排队、有序上下，主动为老弱病残孕以及携带婴幼儿的乘客让座。
主语或事项与履行记录
-/
def check_35ace803d647_10 : Rule :=
  ⟨"乘坐公共交通工具", .subject, "应当依次排队、有序上下，主动为老弱病残孕以及携带婴幼儿的乘客让座"⟩
theorem rule_35ace803d647_10 (e : Evidence) :
    review check_35ace803d647_10 e = .supports ↔ e.scope check_35ace803d647_10.lead = .yes ∧
      e.subject check_35ace803d647_10.lead = .yes ∧ frameMatches check_35ace803d647_10 e = .yes ∧ e.excepted = .no ∧
      found check_35ace803d647_10 e true = true ∧ found check_35ace803d647_10 e false = false :=
  support_iff check_35ace803d647_10 e
example : tests check_35ace803d647_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第十五条（节选）　在城市、集镇建成区内携带犬只出户应当束犬链（绳）或者装入犬袋、犬笼，采取措施清除犬只排泄物，维护公共环境卫生。
主语或事项与履行记录
-/
def check_35ace803d647_15 : Rule :=
  ⟨"在城市、集镇建成区内携带犬只出户", .subject, "应当束犬链（绳）或者装入犬袋、犬笼，采取措施清除犬只排泄物，维护公共环境卫生"⟩
theorem rule_35ace803d647_15 (e : Evidence) :
    review check_35ace803d647_15 e = .supports ↔ e.scope check_35ace803d647_15.lead = .yes ∧
      e.subject check_35ace803d647_15.lead = .yes ∧ frameMatches check_35ace803d647_15 e = .yes ∧ e.excepted = .no ∧
      found check_35ace803d647_15 e true = true ∧ found check_35ace803d647_15 e false = false :=
  support_iff check_35ace803d647_15 e
example : tests check_35ace803d647_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
