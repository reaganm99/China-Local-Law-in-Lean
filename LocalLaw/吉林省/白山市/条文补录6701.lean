import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第三条（节选）　养犬管理应当遵循政府部门监管，
同一记录办理事项核对
-/
def check_95e45d76a4ab_3 : Rule :=
  ⟨"养犬管理应当", false, .actFollow, "政府部门监管"⟩
theorem rule_95e45d76a4ab_3 (e : Evidence) :
    review check_95e45d76a4ab_3 e = .matched ↔ backed check_95e45d76a4ab_3 e :=
  matched_iff check_95e45d76a4ab_3 e
example : tests check_95e45d76a4ab_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第二十一条（节选）　禁止携带犬只进入的场所，应当设立明显标识。
同一记录办理事项核对
-/
def check_95e45d76a4ab_21 : Rule :=
  ⟨"禁止携带犬只进入的场所，应当", false, .actCreate, "明显标识"⟩
theorem rule_95e45d76a4ab_21 (e : Evidence) :
    review check_95e45d76a4ab_21 e = .matched ↔ backed check_95e45d76a4ab_21 e :=
  matched_iff check_95e45d76a4ab_21 e
example : tests check_95e45d76a4ab_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第二十六条（节选）　畜禽养殖场、养殖小区应当设置污染物处理设施，
同一记录办理事项核对
-/
def check_1b4b68a579c9_26 : Rule :=
  ⟨"畜禽养殖场、养殖小区应当", false, .actSetUp, "污染物处理设施"⟩
theorem rule_1b4b68a579c9_26 (e : Evidence) :
    review check_1b4b68a579c9_26 e = .matched ↔ backed check_1b4b68a579c9_26 e :=
  matched_iff check_1b4b68a579c9_26 e
example : tests check_1b4b68a579c9_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文节选
第三条（节选）　室外公共体育设施管理应当遵循政府引导、多方参与，
同一记录办理事项核对
-/
def check_c542d4b2f023_3 : Rule :=
  ⟨"室外公共体育设施管理应当", false, .actFollow, "政府引导、多方参与"⟩
theorem rule_c542d4b2f023_3 (e : Evidence) :
    review check_c542d4b2f023_3 e = .matched ↔ backed check_c542d4b2f023_3 e :=
  matched_iff check_c542d4b2f023_3 e
example : tests check_c542d4b2f023_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第十七条（节选）　城市雨水行泄通道、易发生内涝的路段、下沉式立交桥、城市绿地中湿塘、雨水湿地等设置海绵城市设施的区域，运营维护单位应当设置必要的警示标识、预警装置，
同一记录办理事项核对
-/
def check_521d6bdf6a3e_17 : Rule :=
  ⟨"城市雨水行泄通道、易发生内涝的路段、下沉式立交桥、城市绿地中湿塘、雨水湿地等设置海绵城市设施的区域，运营维护单位应当", false, .actSetUp, "必要的警示标识、预警装置"⟩
theorem rule_521d6bdf6a3e_17 (e : Evidence) :
    review check_521d6bdf6a3e_17 e = .matched ↔ backed check_521d6bdf6a3e_17 e :=
  matched_iff check_521d6bdf6a3e_17 e
example : tests check_521d6bdf6a3e_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第三十三条（节选）　建立生态环境损害赔偿机制，应当遵循谁污染谁治理，
同一记录办理事项核对
-/
def check_5aec7c0eed10_33 : Rule :=
  ⟨"建立生态环境损害赔偿机制，应当", false, .actFollow, "谁污染谁治理"⟩
theorem rule_5aec7c0eed10_33 (e : Evidence) :
    review check_5aec7c0eed10_33 e = .matched ↔ backed check_5aec7c0eed10_33 e :=
  matched_iff check_5aec7c0eed10_33 e
example : tests check_5aec7c0eed10_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
