import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第三十三条（节选）　燃煤发电机组和执行火电大气污染物排放标准的锅炉应当执行超低排放限值。
同一记录办理事项核对
-/
def check_b092dfed780c_33 : Rule :=
  ⟨"燃煤发电机组和执行火电大气污染物排放标准的锅炉应当", false, .actExecute, "超低排放限值"⟩
theorem rule_b092dfed780c_33 (e : Evidence) :
    review check_b092dfed780c_33 e = .matched ↔ backed check_b092dfed780c_33 e :=
  matched_iff check_b092dfed780c_33 e
example : tests check_b092dfed780c_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态优先、自然循环，
同一记录办理事项核对
-/
def check_3c3d3079b2da_3 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "生态优先、自然循环"⟩
theorem rule_3c3d3079b2da_3 (e : Evidence) :
    review check_3c3d3079b2da_3 e = .matched ↔ backed check_3c3d3079b2da_3 e :=
  matched_iff check_3c3d3079b2da_3 e
example : tests check_3c3d3079b2da_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第三十一条（节选）　既有住宅加装电梯出资人应当履行电梯使用管理职责，
同一记录办理事项核对
-/
def check_7071c553e9c2_31 : Rule :=
  ⟨"既有住宅加装电梯出资人应当", false, .actFulfill, "电梯使用管理职责"⟩
theorem rule_7071c553e9c2_31 (e : Evidence) :
    review check_7071c553e9c2_31 e = .matched ↔ backed check_7071c553e9c2_31 e :=
  matched_iff check_7071c553e9c2_31 e
example : tests check_7071c553e9c2_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第五条（节选）　采矿权人是绿色矿山建设的责任主体，应当履行绿色矿山建设义务。
同一记录办理事项核对
-/
def check_4a2dd4f781f3_5 : Rule :=
  ⟨"采矿权人是绿色矿山建设的责任主体，应当", false, .actFulfill, "绿色矿山建设义务"⟩
theorem rule_4a2dd4f781f3_5 (e : Evidence) :
    review check_4a2dd4f781f3_5 e = .matched ↔ backed check_4a2dd4f781f3_5 e :=
  matched_iff check_4a2dd4f781f3_5 e
example : tests check_4a2dd4f781f3_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
