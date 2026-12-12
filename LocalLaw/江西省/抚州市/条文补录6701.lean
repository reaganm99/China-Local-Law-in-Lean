import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第二十五条（节选）　市、县（区）精神文明建设工作机构应当设立不文明行为曝光平台。
同一记录办理事项核对
-/
def check_fa826f46ec5b_25 : Rule :=
  ⟨"市、县（区）精神文明建设工作机构应当", false, .actCreate, "不文明行为曝光平台"⟩
theorem rule_fa826f46ec5b_25 (e : Evidence) :
    review check_fa826f46ec5b_25 e = .matched ↔ backed check_fa826f46ec5b_25 e :=
  matched_iff check_fa826f46ec5b_25 e
example : tests check_fa826f46ec5b_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文节选
第三条（节选）　电动自行车通行管理应当遵循合法便民、教育与处罚相结合的原则，
同一记录办理事项核对
-/
def check_3508e9d211d4_3 : Rule :=
  ⟨"电动自行车通行管理应当", false, .actFollow, "合法便民、教育与处罚相结合的原则"⟩
theorem rule_3508e9d211d4_3 (e : Evidence) :
    review check_3508e9d211d4_3 e = .matched ↔ backed check_3508e9d211d4_3 e :=
  matched_iff check_3508e9d211d4_3 e
example : tests check_3508e9d211d4_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第三条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》规定的立法原则，
同一记录办理事项核对
-/
def check_69034bfeb53f_3 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "《中华人民共和国立法法》规定的立法原则"⟩
theorem rule_69034bfeb53f_3 (e : Evidence) :
    review check_69034bfeb53f_3 e = .matched ↔ backed check_69034bfeb53f_3 e :=
  matched_iff check_69034bfeb53f_3 e
example : tests check_69034bfeb53f_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
