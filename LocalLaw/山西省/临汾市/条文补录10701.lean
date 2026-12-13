import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第二十一条（节选）　秘书处应当制定并印发会议守则，以及列席人员、旁听人员、工作人员行为准则。
主语或事项与履行记录
-/
def check_b6a7b4277352_21 : Rule :=
  ⟨"秘书处", .subject, "应当制定并印发会议守则，以及列席人员、旁听人员、工作人员行为准则"⟩
theorem rule_b6a7b4277352_21 (e : Evidence) :
    review check_b6a7b4277352_21 e = .supports ↔ e.scope check_b6a7b4277352_21.lead = .yes ∧
      e.subject check_b6a7b4277352_21.lead = .yes ∧ frameMatches check_b6a7b4277352_21 e = .yes ∧ e.excepted = .no ∧
      found check_b6a7b4277352_21 e true = true ∧ found check_b6a7b4277352_21 e false = false :=
  support_iff check_b6a7b4277352_21 e
example : tests check_b6a7b4277352_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第八条（节选）　乡（镇）人民政府应当简化农村宅基地和建房审批程序，建立完善一个窗口受理、多个机构联审联办制度，并向社会公示。
主语或事项与履行记录
-/
def check_78ea5423b7fe_8 : Rule :=
  ⟨"乡（镇）人民政府", .subject, "应当简化农村宅基地和建房审批程序，建立完善一个窗口受理、多个机构联审联办制度，并向社会公示"⟩
theorem rule_78ea5423b7fe_8 (e : Evidence) :
    review check_78ea5423b7fe_8 e = .supports ↔ e.scope check_78ea5423b7fe_8.lead = .yes ∧
      e.subject check_78ea5423b7fe_8.lead = .yes ∧ frameMatches check_78ea5423b7fe_8 e = .yes ∧ e.excepted = .no ∧
      found check_78ea5423b7fe_8 e true = true ∧ found check_78ea5423b7fe_8 e false = false :=
  support_iff check_78ea5423b7fe_8 e
example : tests check_78ea5423b7fe_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第二十三条（节选）　常务委员会向市人民代表大会、主任会议向常务委员会、专门委员会向市人民代表大会或者其常务委员会提出的法规案，应当分别经常务委员会会议、主任会议、专门委员会全体会议讨论通过。
主语或事项与履行记录
-/
def check_832ca0ef4d41_23 : Rule :=
  ⟨"常务委员会向市人民代表大会、主任会议向常务委员会、专门委员会向市人民代表大会或者其常务委员会提出的法规案，", .subject, "应当分别经常务委员会会议、主任会议、专门委员会全体会议讨论通过"⟩
theorem rule_832ca0ef4d41_23 (e : Evidence) :
    review check_832ca0ef4d41_23 e = .supports ↔ e.scope check_832ca0ef4d41_23.lead = .yes ∧
      e.subject check_832ca0ef4d41_23.lead = .yes ∧ frameMatches check_832ca0ef4d41_23 e = .yes ∧ e.excepted = .no ∧
      found check_832ca0ef4d41_23 e true = true ∧ found check_832ca0ef4d41_23 e false = false :=
  support_iff check_832ca0ef4d41_23 e
example : tests check_832ca0ef4d41_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第十六条（节选）　岩溶泉域保护范围内进行水文地质勘探，应当依法取得自然资源主管部门的勘查许可。
主语或事项与履行记录
-/
def check_d0f08edf5771_16 : Rule :=
  ⟨"岩溶泉域保护范围内进行水文地质勘探，", .subject, "应当依法取得自然资源主管部门的勘查许可"⟩
theorem rule_d0f08edf5771_16 (e : Evidence) :
    review check_d0f08edf5771_16 e = .supports ↔ e.scope check_d0f08edf5771_16.lead = .yes ∧
      e.subject check_d0f08edf5771_16.lead = .yes ∧ frameMatches check_d0f08edf5771_16 e = .yes ∧ e.excepted = .no ∧
      found check_d0f08edf5771_16 e true = true ∧ found check_d0f08edf5771_16 e false = false :=
  support_iff check_d0f08edf5771_16 e
example : tests check_d0f08edf5771_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第八条（节选）　报刊、广播、电视、网络等公共媒体应当积极宣传文明行为，传播文明理念，营造全社会鼓励和促进文明行为的良好氛围。
主语或事项与履行记录
-/
def check_f2d790909ac1_8 : Rule :=
  ⟨"报刊、广播、电视、网络等公共媒体", .subject, "应当积极宣传文明行为，传播文明理念，营造全社会鼓励和促进文明行为的良好氛围"⟩
theorem rule_f2d790909ac1_8 (e : Evidence) :
    review check_f2d790909ac1_8 e = .supports ↔ e.scope check_f2d790909ac1_8.lead = .yes ∧
      e.subject check_f2d790909ac1_8.lead = .yes ∧ frameMatches check_f2d790909ac1_8 e = .yes ∧ e.excepted = .no ∧
      found check_f2d790909ac1_8 e true = true ∧ found check_f2d790909ac1_8 e false = false :=
  support_iff check_f2d790909ac1_8 e
example : tests check_f2d790909ac1_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
