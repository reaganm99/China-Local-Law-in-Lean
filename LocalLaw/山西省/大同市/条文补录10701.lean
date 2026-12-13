import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第二十四条（节选）　云冈石窟的利用，应当以保证云冈石窟及其附属文物安全为前提，构建以云冈石窟为核心的云冈峪历史文化长廊大景区，促进文化旅游事业发展，让人民群众共享文物保护成果。
主语或事项与履行记录
-/
def check_200a2db448db_24 : Rule :=
  ⟨"云冈石窟的利用，", .subject, "应当以保证云冈石窟及其附属文物安全为前提，构建以云冈石窟为核心的云冈峪历史文化长廊大景区，促进文化旅游事业发展，让人民群众共享文物保护成果"⟩
theorem rule_200a2db448db_24 (e : Evidence) :
    review check_200a2db448db_24 e = .supports ↔ e.scope check_200a2db448db_24.lead = .yes ∧
      e.subject check_200a2db448db_24.lead = .yes ∧ frameMatches check_200a2db448db_24 e = .yes ∧ e.excepted = .no ∧
      found check_200a2db448db_24 e true = true ∧ found check_200a2db448db_24 e false = false :=
  support_iff check_200a2db448db_24 e
example : tests check_200a2db448db_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第七十七条（节选）　市人民代表大会常务委员会听取的国民经济和社会发展计划执行情况报告，预算执行情况报告和审计工作报告及审议意见，市人民政府对审议意见研究处理情况或者执行决议情况的报告，应当向市人民代表大会代表通报并向社会公布。
主语或事项与履行记录
-/
def check_d204bd00ac2f_77 : Rule :=
  ⟨"市人民代表大会常务委员会听取的国民经济和社会发展计划执行情况报告，预算执行情况报告和审计工作报告及审议意见，市人民政府对审议意见研究处理情况或者执行决议情况的报告，", .subject, "应当向市人民代表大会代表通报并向社会公布"⟩
theorem rule_d204bd00ac2f_77 (e : Evidence) :
    review check_d204bd00ac2f_77 e = .supports ↔ e.scope check_d204bd00ac2f_77.lead = .yes ∧
      e.subject check_d204bd00ac2f_77.lead = .yes ∧ frameMatches check_d204bd00ac2f_77 e = .yes ∧ e.excepted = .no ∧
      found check_d204bd00ac2f_77 e true = true ∧ found check_d204bd00ac2f_77 e false = false :=
  support_iff check_d204bd00ac2f_77 e
example : tests check_d204bd00ac2f_77 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第七十九条（节选）　市人民代表大会常务委员会听取的专项工作报告及审议意见，市人民政府、市中级人民法院和市人民检察院对审议意见研究处理情况或者执行决议情况的报告，应当向市人民代表大会代表通报并向社会公布。
主语或事项与履行记录
-/
def check_d204bd00ac2f_79 : Rule :=
  ⟨"市人民代表大会常务委员会听取的专项工作报告及审议意见，市人民政府、市中级人民法院和市人民检察院对审议意见研究处理情况或者执行决议情况的报告，", .subject, "应当向市人民代表大会代表通报并向社会公布"⟩
theorem rule_d204bd00ac2f_79 (e : Evidence) :
    review check_d204bd00ac2f_79 e = .supports ↔ e.scope check_d204bd00ac2f_79.lead = .yes ∧
      e.subject check_d204bd00ac2f_79.lead = .yes ∧ frameMatches check_d204bd00ac2f_79 e = .yes ∧ e.excepted = .no ∧
      found check_d204bd00ac2f_79 e true = true ∧ found check_d204bd00ac2f_79 e false = false :=
  support_iff check_d204bd00ac2f_79 e
example : tests check_d204bd00ac2f_79 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第八十条（节选）　市人民代表大会常务委员会的执法检查报告及审议意见，市人民政府、市中级人民法院和市人民检察院对其研究处理情况的报告，应当向市人民代表大会代表通报并向社会公布。
主语或事项与履行记录
-/
def check_d204bd00ac2f_80 : Rule :=
  ⟨"市人民代表大会常务委员会的执法检查报告及审议意见，市人民政府、市中级人民法院和市人民检察院对其研究处理情况的报告，", .subject, "应当向市人民代表大会代表通报并向社会公布"⟩
theorem rule_d204bd00ac2f_80 (e : Evidence) :
    review check_d204bd00ac2f_80 e = .supports ↔ e.scope check_d204bd00ac2f_80.lead = .yes ∧
      e.subject check_d204bd00ac2f_80.lead = .yes ∧ frameMatches check_d204bd00ac2f_80 e = .yes ∧ e.excepted = .no ∧
      found check_d204bd00ac2f_80 e true = true ∧ found check_d204bd00ac2f_80 e false = false :=
  support_iff check_d204bd00ac2f_80 e
example : tests check_d204bd00ac2f_80 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第二十三条（节选）　市人民代表大会常务委员会审议通过的关于代表议案办理情况的报告，应当书面报市人民代表大会下次会议。
主语或事项与履行记录
-/
def check_d7a4c312e6e7_23 : Rule :=
  ⟨"市人民代表大会常务委员会审议通过的关于代表议案办理情况的报告，", .subject, "应当书面报市人民代表大会下次会议"⟩
theorem rule_d7a4c312e6e7_23 (e : Evidence) :
    review check_d7a4c312e6e7_23 e = .supports ↔ e.scope check_d7a4c312e6e7_23.lead = .yes ∧
      e.subject check_d7a4c312e6e7_23.lead = .yes ∧ frameMatches check_d7a4c312e6e7_23 e = .yes ∧ e.excepted = .no ∧
      found check_d7a4c312e6e7_23 e true = true ∧ found check_d7a4c312e6e7_23 e false = false :=
  support_iff check_d7a4c312e6e7_23 e
example : tests check_d7a4c312e6e7_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第十七条（节选）　历史文化名城、名镇、名村、街区、保护区和历史建筑的保护规划，应当保持和延续传统格局和历史风貌，体现历史文化遗产的真实性和完整性。
主语或事项与履行记录
-/
def check_f61218c63b89_17 : Rule :=
  ⟨"历史文化名城、名镇、名村、街区、保护区和历史建筑的保护规划，", .subject, "应当保持和延续传统格局和历史风貌，体现历史文化遗产的真实性和完整性"⟩
theorem rule_f61218c63b89_17 (e : Evidence) :
    review check_f61218c63b89_17 e = .supports ↔ e.scope check_f61218c63b89_17.lead = .yes ∧
      e.subject check_f61218c63b89_17.lead = .yes ∧ frameMatches check_f61218c63b89_17 e = .yes ∧ e.excepted = .no ∧
      found check_f61218c63b89_17 e true = true ∧ found check_f61218c63b89_17 e false = false :=
  support_iff check_f61218c63b89_17 e
example : tests check_f61218c63b89_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第四十条（节选）　用户变更用热面积、用热性质以及其他用热登记事项，应当向供热单位办理相关手续。
主语或事项与履行记录
-/
def check_972a537b5bc5_40 : Rule :=
  ⟨"用户变更用热面积、用热性质以及其他用热登记事项，", .subject, "应当向供热单位办理相关手续"⟩
theorem rule_972a537b5bc5_40 (e : Evidence) :
    review check_972a537b5bc5_40 e = .supports ↔ e.scope check_972a537b5bc5_40.lead = .yes ∧
      e.subject check_972a537b5bc5_40.lead = .yes ∧ frameMatches check_972a537b5bc5_40 e = .yes ∧ e.excepted = .no ∧
      found check_972a537b5bc5_40 e true = true ∧ found check_972a537b5bc5_40 e false = false :=
  support_iff check_972a537b5bc5_40 e
example : tests check_972a537b5bc5_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第二十五条（节选）　单位饲养烈性犬、大型犬应当实行拴养或者圈养。
主语或事项与履行记录
-/
def check_5432534a8641_25 : Rule :=
  ⟨"单位饲养烈性犬、大型犬", .subject, "应当实行拴养或者圈养"⟩
theorem rule_5432534a8641_25 (e : Evidence) :
    review check_5432534a8641_25 e = .supports ↔ e.scope check_5432534a8641_25.lead = .yes ∧
      e.subject check_5432534a8641_25.lead = .yes ∧ frameMatches check_5432534a8641_25 e = .yes ∧ e.excepted = .no ∧
      found check_5432534a8641_25 e true = true ∧ found check_5432534a8641_25 e false = false :=
  support_iff check_5432534a8641_25 e
example : tests check_5432534a8641_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第十九条（节选）　制定城乡规划，应当参考大气环境容量、大气污染源分布、通风廊道等因素，科学规划功能分区、用地布局等，形成有利于大气环境质量持续改善的城市空间格局。
主语或事项与履行记录
-/
def check_6937638dab03_19 : Rule :=
  ⟨"制定城乡规划，", .subject, "应当参考大气环境容量、大气污染源分布、通风廊道等因素，科学规划功能分区、用地布局等，形成有利于大气环境质量持续改善的城市空间格局"⟩
theorem rule_6937638dab03_19 (e : Evidence) :
    review check_6937638dab03_19 e = .supports ↔ e.scope check_6937638dab03_19.lead = .yes ∧
      e.subject check_6937638dab03_19.lead = .yes ∧ frameMatches check_6937638dab03_19 e = .yes ∧ e.excepted = .no ∧
      found check_6937638dab03_19 e true = true ∧ found check_6937638dab03_19 e false = false :=
  support_iff check_6937638dab03_19 e
example : tests check_6937638dab03_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第八条（节选）　规划和自然资源主管部门编制城市详细规划，应当在建筑物的布局、形状和朝向等方面综合考虑建筑节能和建筑能源利用的要求。
主语或事项与履行记录
-/
def check_f8c9cf8043e2_8 : Rule :=
  ⟨"规划和自然资源主管部门编制城市详细规划，", .subject, "应当在建筑物的布局、形状和朝向等方面综合考虑建筑节能和建筑能源利用的要求"⟩
theorem rule_f8c9cf8043e2_8 (e : Evidence) :
    review check_f8c9cf8043e2_8 e = .supports ↔ e.scope check_f8c9cf8043e2_8.lead = .yes ∧
      e.subject check_f8c9cf8043e2_8.lead = .yes ∧ frameMatches check_f8c9cf8043e2_8 e = .yes ∧ e.excepted = .no ∧
      found check_f8c9cf8043e2_8 e true = true ∧ found check_f8c9cf8043e2_8 e false = false :=
  support_iff check_f8c9cf8043e2_8 e
example : tests check_f8c9cf8043e2_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市村民讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
原文节选
第十四条（节选）　村民会议或者村民代表会议讨论决定的事项，应当记录并且存档备查。
主语或事项与履行记录
-/
def check_4fa1d4f2493f_14 : Rule :=
  ⟨"村民会议或者村民代表会议讨论决定的事项，", .subject, "应当记录并且存档备查"⟩
theorem rule_4fa1d4f2493f_14 (e : Evidence) :
    review check_4fa1d4f2493f_14 e = .supports ↔ e.scope check_4fa1d4f2493f_14.lead = .yes ∧
      e.subject check_4fa1d4f2493f_14.lead = .yes ∧ frameMatches check_4fa1d4f2493f_14 e = .yes ∧ e.excepted = .no ∧
      found check_4fa1d4f2493f_14 e true = true ∧ found check_4fa1d4f2493f_14 e false = false :=
  support_iff check_4fa1d4f2493f_14 e
example : tests check_4fa1d4f2493f_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第十六条（节选）　业主大会议事规则应当就业主大会的议事方式、表决程序、业主投票权确定办法、业主委员会的组成和成员任期等事项作出约定。
主语或事项与履行记录
-/
def check_e3545483c009_16 : Rule :=
  ⟨"业主大会议事规则", .subject, "应当就业主大会的议事方式、表决程序、业主投票权确定办法、业主委员会的组成和成员任期等事项作出约定"⟩
theorem rule_e3545483c009_16 (e : Evidence) :
    review check_e3545483c009_16 e = .supports ↔ e.scope check_e3545483c009_16.lead = .yes ∧
      e.subject check_e3545483c009_16.lead = .yes ∧ frameMatches check_e3545483c009_16 e = .yes ∧ e.excepted = .no ∧
      found check_e3545483c009_16 e true = true ∧ found check_e3545483c009_16 e false = false :=
  support_iff check_e3545483c009_16 e
example : tests check_e3545483c009_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
