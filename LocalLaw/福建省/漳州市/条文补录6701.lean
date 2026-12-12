import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第十八条（节选）　漳州古城范围内历史建筑、传统风貌建筑的所有权人、使用权人是保护责任人，应当接受相关部门的指导和监督，
同一记录办理事项核对
-/
def check_ee2e672cd247_18 : Rule :=
  ⟨"漳州古城范围内历史建筑、传统风貌建筑的所有权人、使用权人是保护责任人，应当", false, .actUndergo, "相关部门的指导和监督"⟩
theorem rule_ee2e672cd247_18 (e : Evidence) :
    review check_ee2e672cd247_18 e = .matched ↔ backed check_ee2e672cd247_18 e :=
  matched_iff check_ee2e672cd247_18 e
example : tests check_ee2e672cd247_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第二十一条（节选）　在漳州古城范围内以电子显示装置形式设置招牌的，应当遵守国家标准光限值和噪声分贝限值，
同一记录办理事项核对
-/
def check_ee2e672cd247_21 : Rule :=
  ⟨"在漳州古城范围内以电子显示装置形式设置招牌的，应当", false, .actObserve, "国家标准光限值和噪声分贝限值"⟩
theorem rule_ee2e672cd247_21 (e : Evidence) :
    review check_ee2e672cd247_21 e = .matched ↔ backed check_ee2e672cd247_21 e :=
  matched_iff check_ee2e672cd247_21 e
example : tests check_ee2e672cd247_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文节选
第十四条（节选）　饮用水水源管理单位应当建立健全饮用水水源日常维护管理和保护制度，
同一记录办理事项核对
-/
def check_2b80cc9487a2_14 : Rule :=
  ⟨"饮用水水源管理单位应当", false, .actBuildAndImprove, "饮用水水源日常维护管理和保护制度"⟩
theorem rule_2b80cc9487a2_14 (e : Evidence) :
    review check_2b80cc9487a2_14 e = .matched ↔ backed check_2b80cc9487a2_14 e :=
  matched_iff check_2b80cc9487a2_14 e
example : tests check_2b80cc9487a2_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《漳州水仙花保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef
原文节选
第九条（节选）　市人民政府财政部门、漳州水仙花传统种植区所在地县（区）人民政府财政部门应当安排预算资金，
同一记录办理事项核对
-/
def check_711183634ab7_9 : Rule :=
  ⟨"市人民政府财政部门、漳州水仙花传统种植区所在地县（区）人民政府财政部门应当", false, .actArrange, "预算资金"⟩
theorem rule_711183634ab7_9 (e : Evidence) :
    review check_711183634ab7_9 e = .matched ↔ backed check_711183634ab7_9 e :=
  matched_iff check_711183634ab7_9 e
example : tests check_711183634ab7_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
