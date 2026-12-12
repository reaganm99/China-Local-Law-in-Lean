import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第九条（节选）　任何单位和个人都应当遵守维护公园环境、保护公园设施的相关法律、法规，
同一记录办理事项核对
-/
def check_e469d20e0ef2_9 : Rule :=
  ⟨"任何单位和个人都应当", false, .actObserve, "维护公园环境、保护公园设施的相关法律、法规"⟩
theorem rule_e469d20e0ef2_9 (e : Evidence) :
    review check_e469d20e0ef2_9 e = .matched ↔ backed check_e469d20e0ef2_9 e :=
  matched_iff check_e469d20e0ef2_9 e
example : tests check_e469d20e0ef2_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第二十七条（节选）　露天装卸物料应当采取密闭、围挡、喷淋等抑尘措施。
同一记录办理事项核对
-/
def check_d287388a737c_27 : Rule :=
  ⟨"露天装卸物料应当", false, .actTake, "密闭、围挡、喷淋等抑尘措施"⟩
theorem rule_d287388a737c_27 (e : Evidence) :
    review check_d287388a737c_27 e = .matched ↔ backed check_d287388a737c_27 e :=
  matched_iff check_d287388a737c_27 e
example : tests check_d287388a737c_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第二十八条（节选）　未硬化道路和城镇河流、道路沿线、公共区域、临时闲置土地及其他城镇裸露地面应当实施扬尘防治管理，
同一记录办理事项核对
-/
def check_d287388a737c_28 : Rule :=
  ⟨"未硬化道路和城镇河流、道路沿线、公共区域、临时闲置土地及其他城镇裸露地面应当", false, .actApply, "扬尘防治管理"⟩
theorem rule_d287388a737c_28 (e : Evidence) :
    review check_d287388a737c_28 e = .matched ↔ backed check_d287388a737c_28 e :=
  matched_iff check_d287388a737c_28 e
example : tests check_d287388a737c_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第七条（节选）　市、县（市、区）人民政府及其港航管理等部门应当实施淮河生态经济带、周口对接长江三角洲区域一体化等发展战略，
同一记录办理事项核对
-/
def check_d8893af754f2_7 : Rule :=
  ⟨"市、县（市、区）人民政府及其港航管理等部门应当", false, .actApply, "淮河生态经济带、周口对接长江三角洲区域一体化等发展战略"⟩
theorem rule_d8893af754f2_7 (e : Evidence) :
    review check_d8893af754f2_7 e = .matched ↔ backed check_d8893af754f2_7 e :=
  matched_iff check_d8893af754f2_7 e
example : tests check_d8893af754f2_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第四十九条（节选）　港航管理部门应当建立投诉举报制度，
同一记录办理事项核对
-/
def check_d8893af754f2_49 : Rule :=
  ⟨"港航管理部门应当", false, .actBuild, "投诉举报制度"⟩
theorem rule_d8893af754f2_49 (e : Evidence) :
    review check_d8893af754f2_49 e = .matched ↔ backed check_d8893af754f2_49 e :=
  matched_iff check_d8893af754f2_49 e
example : tests check_d8893af754f2_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第八条（节选）　市、贾鲁河流域县、区人民政府水行政、生态环境、农业农村、航运管理等主管部门应当建立投诉、举报受理制度，
同一记录办理事项核对
-/
def check_d6b620e80e3c_8 : Rule :=
  ⟨"市、贾鲁河流域县、区人民政府水行政、生态环境、农业农村、航运管理等主管部门应当", false, .actBuild, "投诉、举报受理制度"⟩
theorem rule_d6b620e80e3c_8 (e : Evidence) :
    review check_d6b620e80e3c_8 e = .matched ↔ backed check_d6b620e80e3c_8 e :=
  matched_iff check_d6b620e80e3c_8 e
example : tests check_d6b620e80e3c_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
