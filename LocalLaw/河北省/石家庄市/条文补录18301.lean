import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第二十五条（节选）　在顶灯设置广告、车内安装无线电对讲机及其他装置的，应经所在地道路运输管理机构审核同意，再到有关部门办理相关手续。
单字义务词与前件与履行记录
-/
def check_4f130a964b2d_25 : Rule :=
  ⟨"在顶灯设置广告、车内安装无线电对讲机及其他装置的，", .condition, "应经所在地道路运输管理机构审核同意，再到有关部门办理相关手续"⟩
theorem rule_4f130a964b2d_25 (e : Evidence) :
    review check_4f130a964b2d_25 e = .supports ↔ e.scope check_4f130a964b2d_25.lead = .yes ∧
      e.subject check_4f130a964b2d_25.lead = .yes ∧ frameMatches check_4f130a964b2d_25 e = .yes ∧ e.excepted = .no ∧
      found check_4f130a964b2d_25 e true = true ∧ found check_4f130a964b2d_25 e false = false :=
  support_iff check_4f130a964b2d_25 e
example : tests check_4f130a964b2d_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第四十五条（节选）　道路运输管理机构应建立健全出租汽车客运经营、租赁经营、经营者资质和从业人员资格等监督检查制度，对监督检查情况定期予以公示。
单字义务词与主语或事项与履行记录
-/
def check_4f130a964b2d_45 : Rule :=
  ⟨"道路运输管理机构", .subject, "应建立健全出租汽车客运经营、租赁经营、经营者资质和从业人员资格等监督检查制度，对监督检查情况定期予以公示"⟩
theorem rule_4f130a964b2d_45 (e : Evidence) :
    review check_4f130a964b2d_45 e = .supports ↔ e.scope check_4f130a964b2d_45.lead = .yes ∧
      e.subject check_4f130a964b2d_45.lead = .yes ∧ frameMatches check_4f130a964b2d_45 e = .yes ∧ e.excepted = .no ∧
      found check_4f130a964b2d_45 e true = true ∧ found check_4f130a964b2d_45 e false = false :=
  support_iff check_4f130a964b2d_45 e
example : tests check_4f130a964b2d_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第二十六条（节选）　沿规划城市道路、河渠、绿化带等公共用地安排的建设工程，建设单位须同时按照规划要求代征相邻的公共设施用地，并拆除该土地上与规划不符的建筑物和构筑物。
单字义务词与主语或事项与履行记录
-/
def check_c9f8eb2faa87_26 : Rule :=
  ⟨"沿规划城市道路、河渠、绿化带等公共用地安排的建设工程，建设单位", .subject, "须同时按照规划要求代征相邻的公共设施用地，并拆除该土地上与规划不符的建筑物和构筑物"⟩
theorem rule_c9f8eb2faa87_26 (e : Evidence) :
    review check_c9f8eb2faa87_26 e = .supports ↔ e.scope check_c9f8eb2faa87_26.lead = .yes ∧
      e.subject check_c9f8eb2faa87_26.lead = .yes ∧ frameMatches check_c9f8eb2faa87_26 e = .yes ∧ e.excepted = .no ∧
      found check_c9f8eb2faa87_26 e true = true ∧ found check_c9f8eb2faa87_26 e false = false :=
  support_iff check_c9f8eb2faa87_26 e
example : tests check_c9f8eb2faa87_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第四十一条（节选）　在市、县（市）、镇规划区内进行建筑物、构筑物、市政工程和其他工程建设的，建设单位或者个人应向城乡规划主管部门申请办理建设工程规划许可证。
单字义务词与前件与履行记录
-/
def check_c9f8eb2faa87_41 : Rule :=
  ⟨"在市、县（市）、镇规划区内进行建筑物、构筑物、市政工程和其他工程建设的，建设单位或者个人", .condition, "应向城乡规划主管部门申请办理建设工程规划许可证"⟩
theorem rule_c9f8eb2faa87_41 (e : Evidence) :
    review check_c9f8eb2faa87_41 e = .supports ↔ e.scope check_c9f8eb2faa87_41.lead = .yes ∧
      e.subject check_c9f8eb2faa87_41.lead = .yes ∧ frameMatches check_c9f8eb2faa87_41 e = .yes ∧ e.excepted = .no ∧
      found check_c9f8eb2faa87_41 e true = true ∧ found check_c9f8eb2faa87_41 e false = false :=
  support_iff check_c9f8eb2faa87_41 e
example : tests check_c9f8eb2faa87_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第三条（节选）　各级人民政府应制定推行火葬的具体规划，将殡葬设施建设列入城乡建设发展计划，使殡葬管理与社会发展相适应。
单字义务词与主语或事项与履行记录
-/
def check_dca72305f2b7_3 : Rule :=
  ⟨"各级人民政府", .subject, "应制定推行火葬的具体规划，将殡葬设施建设列入城乡建设发展计划，使殡葬管理与社会发展相适应"⟩
theorem rule_dca72305f2b7_3 (e : Evidence) :
    review check_dca72305f2b7_3 e = .supports ↔ e.scope check_dca72305f2b7_3.lead = .yes ∧
      e.subject check_dca72305f2b7_3.lead = .yes ∧ frameMatches check_dca72305f2b7_3 e = .yes ∧ e.excepted = .no ∧
      found check_dca72305f2b7_3 e true = true ∧ found check_dca72305f2b7_3 e false = false :=
  support_iff check_dca72305f2b7_3 e
example : tests check_dca72305f2b7_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第十四条（节选）　火葬区域内实行土葬的少数民族公民死亡后，应在当地民政部门和民族宗教部门共同指定的地点深埋。
单字义务词与办理场合与履行记录
-/
def check_dca72305f2b7_14 : Rule :=
  ⟨"火葬区域内实行土葬的少数民族公民死亡后，", .event, "应在当地民政部门和民族宗教部门共同指定的地点深埋"⟩
theorem rule_dca72305f2b7_14 (e : Evidence) :
    review check_dca72305f2b7_14 e = .supports ↔ e.scope check_dca72305f2b7_14.lead = .yes ∧
      e.subject check_dca72305f2b7_14.lead = .yes ∧ frameMatches check_dca72305f2b7_14 e = .yes ∧ e.excepted = .no ∧
      found check_dca72305f2b7_14 e true = true ∧ found check_dca72305f2b7_14 e false = false :=
  support_iff check_dca72305f2b7_14 e
example : tests check_dca72305f2b7_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
