import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第三条（节选）　防治大气污染应当以改善大气环境质量为目标，坚持源头治理、规划先行，突出重点、防治结合，政府主导、企业主体，公众参与、全民共治的原则。
主语或事项与履行记录
-/
def check_6f8457095d3f_3 : Rule :=
  ⟨"防治大气污染", .subject, "应当以改善大气环境质量为目标，坚持源头治理、规划先行，突出重点、防治结合，政府主导、企业主体，公众参与、全民共治的原则"⟩
theorem rule_6f8457095d3f_3 (e : Evidence) :
    review check_6f8457095d3f_3 e = .supports ↔ e.scope check_6f8457095d3f_3.lead = .yes ∧
      e.subject check_6f8457095d3f_3.lead = .yes ∧ frameMatches check_6f8457095d3f_3 e = .yes ∧ e.excepted = .no ∧
      found check_6f8457095d3f_3 e true = true ∧ found check_6f8457095d3f_3 e false = false :=
  support_iff check_6f8457095d3f_3 e
example : tests check_6f8457095d3f_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第二十八条（节选）　城市建成区范围内的裸露土地，应当由相关责任单位和责任人组织实施绿化、硬化或者覆盖。
主语或事项与履行记录
-/
def check_6f8457095d3f_28 : Rule :=
  ⟨"城市建成区范围内的裸露土地，", .subject, "应当由相关责任单位和责任人组织实施绿化、硬化或者覆盖"⟩
theorem rule_6f8457095d3f_28 (e : Evidence) :
    review check_6f8457095d3f_28 e = .supports ↔ e.scope check_6f8457095d3f_28.lead = .yes ∧
      e.subject check_6f8457095d3f_28.lead = .yes ∧ frameMatches check_6f8457095d3f_28 e = .yes ∧ e.excepted = .no ∧
      found check_6f8457095d3f_28 e true = true ∧ found check_6f8457095d3f_28 e false = false :=
  support_iff check_6f8457095d3f_28 e
example : tests check_6f8457095d3f_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第八条（节选）　社会各方应当弘扬诚信文化，积极参与社会诚信建设，提高公共服务质量，提升社会治理水平。
主语或事项与履行记录
-/
def check_409d5a319aa2_8 : Rule :=
  ⟨"社会各方", .subject, "应当弘扬诚信文化，积极参与社会诚信建设，提高公共服务质量，提升社会治理水平"⟩
theorem rule_409d5a319aa2_8 (e : Evidence) :
    review check_409d5a319aa2_8 e = .supports ↔ e.scope check_409d5a319aa2_8.lead = .yes ∧
      e.subject check_409d5a319aa2_8.lead = .yes ∧ frameMatches check_409d5a319aa2_8 e = .yes ∧ e.excepted = .no ∧
      found check_409d5a319aa2_8 e true = true ∧ found check_409d5a319aa2_8 e false = false :=
  support_iff check_409d5a319aa2_8 e
example : tests check_409d5a319aa2_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第二十四条（节选）　市、县（区）其他行业主管部门应当按照行业发展要求，结合行业特点，建立完善本行业、本领域信用配套管理制度体系，加强信用信息基础设施建设和管理，履行本行业、本领域信用监管主体责任，依法依规推进行业信用建设。
主语或事项与履行记录
-/
def check_409d5a319aa2_24 : Rule :=
  ⟨"市、县（区）其他行业主管部门", .subject, "应当按照行业发展要求，结合行业特点，建立完善本行业、本领域信用配套管理制度体系，加强信用信息基础设施建设和管理，履行本行业、本领域信用监管主体责任，依法依规推进行业信用建设"⟩
theorem rule_409d5a319aa2_24 (e : Evidence) :
    review check_409d5a319aa2_24 e = .supports ↔ e.scope check_409d5a319aa2_24.lead = .yes ∧
      e.subject check_409d5a319aa2_24.lead = .yes ∧ frameMatches check_409d5a319aa2_24 e = .yes ∧ e.excepted = .no ∧
      found check_409d5a319aa2_24 e true = true ∧ found check_409d5a319aa2_24 e false = false :=
  support_iff check_409d5a319aa2_24 e
example : tests check_409d5a319aa2_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第四十一条（节选）　严重失信行为的认定，应当按照国家制定并公布的严重失信行为认定办法确定的条件、程序和标准进行。
主语或事项与履行记录
-/
def check_409d5a319aa2_41 : Rule :=
  ⟨"严重失信行为的认定，", .subject, "应当按照国家制定并公布的严重失信行为认定办法确定的条件、程序和标准进行"⟩
theorem rule_409d5a319aa2_41 (e : Evidence) :
    review check_409d5a319aa2_41 e = .supports ↔ e.scope check_409d5a319aa2_41.lead = .yes ∧
      e.subject check_409d5a319aa2_41.lead = .yes ∧ frameMatches check_409d5a319aa2_41 e = .yes ∧ e.excepted = .no ∧
      found check_409d5a319aa2_41 e true = true ∧ found check_409d5a319aa2_41 e false = false :=
  support_iff check_409d5a319aa2_41 e
example : tests check_409d5a319aa2_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第十九条（节选）　以常务委员会、常务委员会主任会议、市人民代表大会专门委员会的名义提出的法规案，应当分别经常务委员会会议、常务委员会主任会议、市人民代表大会专门委员会会议讨论通过。
主语或事项与履行记录
-/
def check_0c81645cd16c_19 : Rule :=
  ⟨"以常务委员会、常务委员会主任会议、市人民代表大会专门委员会的名义提出的法规案，", .subject, "应当分别经常务委员会会议、常务委员会主任会议、市人民代表大会专门委员会会议讨论通过"⟩
theorem rule_0c81645cd16c_19 (e : Evidence) :
    review check_0c81645cd16c_19 e = .supports ↔ e.scope check_0c81645cd16c_19.lead = .yes ∧
      e.subject check_0c81645cd16c_19.lead = .yes ∧ frameMatches check_0c81645cd16c_19 e = .yes ∧ e.excepted = .no ∧
      found check_0c81645cd16c_19 e true = true ∧ found check_0c81645cd16c_19 e false = false :=
  support_iff check_0c81645cd16c_19 e
example : tests check_0c81645cd16c_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第二十条（节选）　市人民政府有关部门起草的法规草案中，涉及两个以上部门行政管理权限或者其他重大问题有分歧意见的，市人民政府在提出法规草案前应当做好协调工作。
前件与履行记录
-/
def check_0c81645cd16c_20 : Rule :=
  ⟨"市人民政府有关部门起草的法规草案中，涉及两个以上部门行政管理权限或者其他重大问题有分歧意见的，市人民政府在提出法规草案前", .condition, "应当做好协调工作"⟩
theorem rule_0c81645cd16c_20 (e : Evidence) :
    review check_0c81645cd16c_20 e = .supports ↔ e.scope check_0c81645cd16c_20.lead = .yes ∧
      e.subject check_0c81645cd16c_20.lead = .yes ∧ frameMatches check_0c81645cd16c_20 e = .yes ∧ e.excepted = .no ∧
      found check_0c81645cd16c_20 e true = true ∧ found check_0c81645cd16c_20 e false = false :=
  support_iff check_0c81645cd16c_20 e
example : tests check_0c81645cd16c_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
