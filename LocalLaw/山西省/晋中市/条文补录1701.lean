import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对养犬管理工作的组织领导，
加强工作
-/
def check_f11c667e11e8_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对养犬管理工作的组织领导"⟩
theorem rule_f11c667e11e8_5 (e : Evidence) :
    review check_f11c667e11e8_5 e = .missing ↔ gap check_f11c667e11e8_5 e :=
  gap_iff check_f11c667e11e8_5 e
example : tests check_f11c667e11e8_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第八条（节选）　市、县（市、区）人民政府及相关部门应当开展依法养犬、文明养犬、狂犬病防治等宣传教育。
开展活动
-/
def check_f11c667e11e8_8 : Rule := ⟨"市、县（市、区）人民政府及相关部门", .conduct, "依法养犬、文明养犬、狂犬病防治等宣传教育"⟩
theorem rule_f11c667e11e8_8 (e : Evidence) :
    review check_f11c667e11e8_8 e = .missing ↔ gap check_f11c667e11e8_8 e :=
  gap_iff check_f11c667e11e8_8 e
example : tests check_f11c667e11e8_8 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第二十六条（节选）　县（市、区）、乡（镇）人民政府和村民委员会应当开展农村自建房屋质量安全等方面的宣传教育。
开展活动
-/
def check_866070201625_26 : Rule := ⟨"县（市、区）、乡（镇）人民政府和村民委员会", .conduct, "农村自建房屋质量安全等方面的宣传教育"⟩
theorem rule_866070201625_26 (e : Evidence) :
    review check_866070201625_26 e = .missing ↔ gap check_866070201625_26 e :=
  gap_iff check_866070201625_26 e
example : tests check_866070201625_26 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第三条（节选）　市、平遥县（以下简称县）人民政府应当加强对平遥牛肉保护和发展工作的领导，
加强工作
-/
def check_57375bba726f_3 : Rule := ⟨"市、平遥县（以下简称县）人民政府", .strengthen, "对平遥牛肉保护和发展工作的领导"⟩
theorem rule_57375bba726f_3 (e : Evidence) :
    review check_57375bba726f_3 e = .missing ↔ gap check_57375bba726f_3 e :=
  gap_iff check_57375bba726f_3 e
example : tests check_57375bba726f_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第十六条（节选）　市、县人民政府市场监督管理主管部门应当加强知识产权信息公共服务和维权援助工作站建设，
加强工作
-/
def check_57375bba726f_16 : Rule := ⟨"市、县人民政府市场监督管理主管部门", .strengthen, "知识产权信息公共服务和维权援助工作站建设"⟩
theorem rule_57375bba726f_16 (e : Evidence) :
    review check_57375bba726f_16 e = .missing ↔ gap check_57375bba726f_16 e :=
  gap_iff check_57375bba726f_16 e
example : tests check_57375bba726f_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第二十一条（节选）　市、县人民政府发展改革、市场监督管理、工业和信息化等主管部门应当加强平遥牛肉生产经营者诚信体系建设，
加强工作
-/
def check_57375bba726f_21 : Rule := ⟨"市、县人民政府发展改革、市场监督管理、工业和信息化等主管部门", .strengthen, "平遥牛肉生产经营者诚信体系建设"⟩
theorem rule_57375bba726f_21 (e : Evidence) :
    review check_57375bba726f_21 e = .missing ↔ gap check_57375bba726f_21 e :=
  gap_iff check_57375bba726f_21 e
example : tests check_57375bba726f_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第八条（节选）　市、县（市、区）人民政府市场监督管理部门应当加强电梯安全宣传教育，
加强工作
-/
def check_8d97717d95e4_8 : Rule := ⟨"市、县（市、区）人民政府市场监督管理部门", .strengthen, "电梯安全宣传教育"⟩
theorem rule_8d97717d95e4_8 (e : Evidence) :
    review check_8d97717d95e4_8 e = .missing ↔ gap check_8d97717d95e4_8 e :=
  gap_iff check_8d97717d95e4_8 e
example : tests check_8d97717d95e4_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强本行政区域内集中式饮用水水源地保护工作的领导，
加强工作
-/
def check_a0f77e9bab36_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "本行政区域内集中式饮用水水源地保护工作的领导"⟩
theorem rule_a0f77e9bab36_4 (e : Evidence) :
    review check_a0f77e9bab36_4 e = .missing ↔ gap check_a0f77e9bab36_4 e :=
  gap_iff check_a0f77e9bab36_4 e
example : tests check_a0f77e9bab36_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加强水质监测监控和预警能力建设，
加强工作
-/
def check_a0f77e9bab36_21 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "水质监测监控和预警能力建设"⟩
theorem rule_a0f77e9bab36_21 (e : Evidence) :
    review check_a0f77e9bab36_21 e = .missing ↔ gap check_a0f77e9bab36_21 e :=
  gap_iff check_a0f77e9bab36_21 e
example : tests check_a0f77e9bab36_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
