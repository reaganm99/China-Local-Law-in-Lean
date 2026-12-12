import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第二十九条（节选）　列入会议议程的议案，提案人和市人民代表大会专门委员会、市人大常委会有关办事机构应当提供有关资料。
同一记录办理事项核对
-/
def check_6dfd6f3d15ff_29 : Rule :=
  ⟨"列入会议议程的议案，提案人和市人民代表大会专门委员会、市人大常委会有关办事机构应当", false, .actSupply, "有关资料"⟩
theorem rule_6dfd6f3d15ff_29 (e : Evidence) :
    review check_6dfd6f3d15ff_29 e = .matched ↔ backed check_6dfd6f3d15ff_29 e :=
  matched_iff check_6dfd6f3d15ff_29 e
example : tests check_6dfd6f3d15ff_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第十三条（节选）　常务委员会应当建立立法项目库，
同一记录办理事项核对
-/
def check_c616770fb9e7_13 : Rule :=
  ⟨"常务委员会应当", false, .actBuild, "立法项目库"⟩
theorem rule_c616770fb9e7_13 (e : Evidence) :
    review check_c616770fb9e7_13 e = .matched ↔ backed check_c616770fb9e7_13 e :=
  matched_iff check_c616770fb9e7_13 e
example : tests check_c616770fb9e7_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第十条（节选）　保护范围边界应当设立明显的标志。
同一记录办理事项核对
-/
def check_f3dfb5f6dd55_10 : Rule :=
  ⟨"保护范围边界应当", false, .actCreate, "明显的标志"⟩
theorem rule_f3dfb5f6dd55_10 (e : Evidence) :
    review check_f3dfb5f6dd55_10 e = .matched ↔ backed check_f3dfb5f6dd55_10 e :=
  matched_iff check_f3dfb5f6dd55_10 e
example : tests check_f3dfb5f6dd55_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第二十七条（节选）　市、县(市、区)人民政府有关部门或者社会组织应当建立文明行为记录制度。
同一记录办理事项核对
-/
def check_6584c37034c1_27 : Rule :=
  ⟨"市、县(市、区)人民政府有关部门或者社会组织应当", false, .actBuild, "文明行为记录制度"⟩
theorem rule_6584c37034c1_27 (e : Evidence) :
    review check_6584c37034c1_27 e = .matched ↔ backed check_6584c37034c1_27 e :=
  matched_iff check_6584c37034c1_27 e
example : tests check_6584c37034c1_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第十一条（节选）　湿地公园范围以经法定程序批准的湿地公园总体规划划定范围为准，并由市、县（市、区）人民政府依法向社会公示，湿地公园范围边界应当设立明显的标志。
同一记录办理事项核对
-/
def check_e0fcf0415bfe_11 : Rule :=
  ⟨"湿地公园范围以经法定程序批准的湿地公园总体规划划定范围为准，并由市、县（市、区）人民政府依法向社会公示，湿地公园范围边界应当", false, .actCreate, "明显的标志"⟩
theorem rule_e0fcf0415bfe_11 (e : Evidence) :
    review check_e0fcf0415bfe_11 e = .matched ↔ backed check_e0fcf0415bfe_11 e :=
  matched_iff check_e0fcf0415bfe_11 e
example : tests check_e0fcf0415bfe_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
