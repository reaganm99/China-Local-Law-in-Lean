import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第六条（节选）　卫河流域各级河长应当分级分段组织领导卫河干流及其淇河、共产主义渠等支流的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作，督导协调政府相关部门履行法定职责。
主语或事项与履行记录
-/
def check_856b8d6d6417_6 : Rule :=
  ⟨"卫河流域各级河长", .subject, "应当分级分段组织领导卫河干流及其淇河、共产主义渠等支流的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作，督导协调政府相关部门履行法定职责"⟩
theorem rule_856b8d6d6417_6 (e : Evidence) :
    review check_856b8d6d6417_6 e = .supports ↔ e.scope check_856b8d6d6417_6.lead = .yes ∧
      e.subject check_856b8d6d6417_6.lead = .yes ∧ frameMatches check_856b8d6d6417_6 e = .yes ∧ e.excepted = .no ∧
      found check_856b8d6d6417_6 e true = true ∧ found check_856b8d6d6417_6 e false = false :=
  support_iff check_856b8d6d6417_6 e
example : tests check_856b8d6d6417_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第三十二条（节选）　城市建成区内河流沿线、道路沿线、公共区域、临时闲置土地、建设工地中的裸露地面及其他城镇裸露地面，应当采取绿化、硬化、遮盖或者透水铺装等方法减轻扬尘污染。
主语或事项与履行记录
-/
def check_1b642e31db52_32 : Rule :=
  ⟨"城市建成区内河流沿线、道路沿线、公共区域、临时闲置土地、建设工地中的裸露地面及其他城镇裸露地面，", .subject, "应当采取绿化、硬化、遮盖或者透水铺装等方法减轻扬尘污染"⟩
theorem rule_1b642e31db52_32 (e : Evidence) :
    review check_1b642e31db52_32 e = .supports ↔ e.scope check_1b642e31db52_32.lead = .yes ∧
      e.subject check_1b642e31db52_32.lead = .yes ∧ frameMatches check_1b642e31db52_32 e = .yes ∧ e.excepted = .no ∧
      found check_1b642e31db52_32 e true = true ∧ found check_1b642e31db52_32 e false = false :=
  support_iff check_1b642e31db52_32 e
example : tests check_1b642e31db52_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第八条（节选）　广播电视、报刊、网络等媒体应当积极宣传文明行为，传播文明理念，营造全社会促进文明行为的氛围。
主语或事项与履行记录
-/
def check_7ba15b4c85b7_8 : Rule :=
  ⟨"广播电视、报刊、网络等媒体", .subject, "应当积极宣传文明行为，传播文明理念，营造全社会促进文明行为的氛围"⟩
theorem rule_7ba15b4c85b7_8 (e : Evidence) :
    review check_7ba15b4c85b7_8 e = .supports ↔ e.scope check_7ba15b4c85b7_8.lead = .yes ∧
      e.subject check_7ba15b4c85b7_8.lead = .yes ∧ frameMatches check_7ba15b4c85b7_8 e = .yes ∧ e.excepted = .no ∧
      found check_7ba15b4c85b7_8 e true = true ∧ found check_7ba15b4c85b7_8 e false = false :=
  support_iff check_7ba15b4c85b7_8 e
example : tests check_7ba15b4c85b7_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第十八条（节选）　家庭成员之间应当相互尊重，和睦相处，孝老爱亲，勤俭持家，培育和传承良好家风。
主语或事项与履行记录
-/
def check_7ba15b4c85b7_18 : Rule :=
  ⟨"家庭成员之间", .subject, "应当相互尊重，和睦相处，孝老爱亲，勤俭持家，培育和传承良好家风"⟩
theorem rule_7ba15b4c85b7_18 (e : Evidence) :
    review check_7ba15b4c85b7_18 e = .supports ↔ e.scope check_7ba15b4c85b7_18.lead = .yes ∧
      e.subject check_7ba15b4c85b7_18.lead = .yes ∧ frameMatches check_7ba15b4c85b7_18 e = .yes ∧ e.excepted = .no ∧
      found check_7ba15b4c85b7_18 e true = true ∧ found check_7ba15b4c85b7_18 e false = false :=
  support_iff check_7ba15b4c85b7_18 e
example : tests check_7ba15b4c85b7_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第十九条（节选）　邻里之间应当友善和睦，宽容礼让，互帮互助。
主语或事项与履行记录
-/
def check_7ba15b4c85b7_19 : Rule :=
  ⟨"邻里之间", .subject, "应当友善和睦，宽容礼让，互帮互助"⟩
theorem rule_7ba15b4c85b7_19 (e : Evidence) :
    review check_7ba15b4c85b7_19 e = .supports ↔ e.scope check_7ba15b4c85b7_19.lead = .yes ∧
      e.subject check_7ba15b4c85b7_19.lead = .yes ∧ frameMatches check_7ba15b4c85b7_19 e = .yes ∧ e.excepted = .no ∧
      found check_7ba15b4c85b7_19 e true = true ∧ found check_7ba15b4c85b7_19 e false = false :=
  support_iff check_7ba15b4c85b7_19 e
example : tests check_7ba15b4c85b7_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第五条（节选）　工商业联合会应当发挥政府和民营企业之间的桥梁纽带作用，协助政府开展联系、服务、指导工作，引导民营企业依法经营，反映民营企业合理诉求，维护民营企业合法权益。
主语或事项与履行记录
-/
def check_ca5b4197d59e_5 : Rule :=
  ⟨"工商业联合会", .subject, "应当发挥政府和民营企业之间的桥梁纽带作用，协助政府开展联系、服务、指导工作，引导民营企业依法经营，反映民营企业合理诉求，维护民营企业合法权益"⟩
theorem rule_ca5b4197d59e_5 (e : Evidence) :
    review check_ca5b4197d59e_5 e = .supports ↔ e.scope check_ca5b4197d59e_5.lead = .yes ∧
      e.subject check_ca5b4197d59e_5.lead = .yes ∧ frameMatches check_ca5b4197d59e_5 e = .yes ∧ e.excepted = .no ∧
      found check_ca5b4197d59e_5 e true = true ∧ found check_ca5b4197d59e_5 e false = false :=
  support_iff check_ca5b4197d59e_5 e
example : tests check_ca5b4197d59e_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文节选
第十二条（节选）　电动自行车驾驶员、乘坐人应当佩戴安全头盔。
主语或事项与履行记录
-/
def check_9360361b7127_12 : Rule :=
  ⟨"电动自行车驾驶员、乘坐人", .subject, "应当佩戴安全头盔"⟩
theorem rule_9360361b7127_12 (e : Evidence) :
    review check_9360361b7127_12 e = .supports ↔ e.scope check_9360361b7127_12.lead = .yes ∧
      e.subject check_9360361b7127_12.lead = .yes ∧ frameMatches check_9360361b7127_12 e = .yes ∧ e.excepted = .no ∧
      found check_9360361b7127_12 e true = true ∧ found check_9360361b7127_12 e false = false :=
  support_iff check_9360361b7127_12 e
example : tests check_9360361b7127_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
