import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第十八条（节选）　历史文化名城保护规划确定的建设控制地带内新建、改建、扩建建筑物、构筑物的，应当符合保护规划确定的建设控制要求，维护传统格局，延续历史风貌，在高度、体量、色彩等方面与历史风貌相协调。
前件与履行记录
-/
def check_a2c899b65792_18 : Rule :=
  ⟨"历史文化名城保护规划确定的建设控制地带内新建、改建、扩建建筑物、构筑物的，", .condition, "应当符合保护规划确定的建设控制要求，维护传统格局，延续历史风貌，在高度、体量、色彩等方面与历史风貌相协调"⟩
theorem rule_a2c899b65792_18 (e : Evidence) :
    review check_a2c899b65792_18 e = .supports ↔ e.scope check_a2c899b65792_18.lead = .yes ∧
      e.subject check_a2c899b65792_18.lead = .yes ∧ frameMatches check_a2c899b65792_18 e = .yes ∧ e.excepted = .no ∧
      found check_a2c899b65792_18 e true = true ∧ found check_a2c899b65792_18 e false = false :=
  support_iff check_a2c899b65792_18 e
example : tests check_a2c899b65792_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第七条（节选）　广播、电视、报刊、网络等新闻媒体，应当宣传水资源保护工作，增强全社会的水资源保护意识。
主语或事项与履行记录
-/
def check_77c69c4c8cf1_7 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体，", .subject, "应当宣传水资源保护工作，增强全社会的水资源保护意识"⟩
theorem rule_77c69c4c8cf1_7 (e : Evidence) :
    review check_77c69c4c8cf1_7 e = .supports ↔ e.scope check_77c69c4c8cf1_7.lead = .yes ∧
      e.subject check_77c69c4c8cf1_7.lead = .yes ∧ frameMatches check_77c69c4c8cf1_7 e = .yes ∧ e.excepted = .no ∧
      found check_77c69c4c8cf1_7 e true = true ∧ found check_77c69c4c8cf1_7 e false = false :=
  support_iff check_77c69c4c8cf1_7 e
example : tests check_77c69c4c8cf1_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第十五条（节选）　州、县（市）人民政府水行政主管部门依法实施取水以及河道、湖泊管理范围内建设项目等行政许可事项，应当符合水功能区划。
主语或事项与履行记录
-/
def check_77c69c4c8cf1_15 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门依法实施取水以及河道、湖泊管理范围内建设项目等行政许可事项，", .subject, "应当符合水功能区划"⟩
theorem rule_77c69c4c8cf1_15 (e : Evidence) :
    review check_77c69c4c8cf1_15 e = .supports ↔ e.scope check_77c69c4c8cf1_15.lead = .yes ∧
      e.subject check_77c69c4c8cf1_15.lead = .yes ∧ frameMatches check_77c69c4c8cf1_15 e = .yes ∧ e.excepted = .no ∧
      found check_77c69c4c8cf1_15 e true = true ∧ found check_77c69c4c8cf1_15 e false = false :=
  support_iff check_77c69c4c8cf1_15 e
example : tests check_77c69c4c8cf1_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第四条（节选）　保护非物质文化遗产，应当注重其真实性、整体性和传承性，有利于增强中华文化认同，有利于维护国家统一和民族团结，有利于促进社会和谐和可持续发展，推动各民族优秀传统文化创造性转化和创新性发展。
主语或事项与履行记录
-/
def check_dd80a416f643_4 : Rule :=
  ⟨"保护非物质文化遗产，", .subject, "应当注重其真实性、整体性和传承性，有利于增强中华文化认同，有利于维护国家统一和民族团结，有利于促进社会和谐和可持续发展，推动各民族优秀传统文化创造性转化和创新性发展"⟩
theorem rule_dd80a416f643_4 (e : Evidence) :
    review check_dd80a416f643_4 e = .supports ↔ e.scope check_dd80a416f643_4.lead = .yes ∧
      e.subject check_dd80a416f643_4.lead = .yes ∧ frameMatches check_dd80a416f643_4 e = .yes ∧ e.excepted = .no ∧
      found check_dd80a416f643_4 e true = true ∧ found check_dd80a416f643_4 e false = false :=
  support_iff check_dd80a416f643_4 e
example : tests check_dd80a416f643_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第二十四条（节选）　自治州、县（市）人民政府文化和旅游主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，应当组织制定和实施保护规划。
主语或事项与履行记录
-/
def check_dd80a416f643_24 : Rule :=
  ⟨"自治州、县（市）人民政府文化和旅游主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，", .subject, "应当组织制定和实施保护规划"⟩
theorem rule_dd80a416f643_24 (e : Evidence) :
    review check_dd80a416f643_24 e = .supports ↔ e.scope check_dd80a416f643_24.lead = .yes ∧
      e.subject check_dd80a416f643_24.lead = .yes ∧ frameMatches check_dd80a416f643_24 e = .yes ∧ e.excepted = .no ∧
      found check_dd80a416f643_24 e true = true ∧ found check_dd80a416f643_24 e false = false :=
  support_iff check_dd80a416f643_24 e
example : tests check_dd80a416f643_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
