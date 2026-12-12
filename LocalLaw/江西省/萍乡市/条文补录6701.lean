import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第二十条（节选）　车辆维修、清洗场所内应当设置符合规定的污水、废液、废气等排放处理设施，
同一记录办理事项核对
-/
def check_8af785fc3947_20 : Rule :=
  ⟨"车辆维修、清洗场所内应当", false, .actSetUp, "符合规定的污水、废液、废气等排放处理设施"⟩
theorem rule_8af785fc3947_20 (e : Evidence) :
    review check_8af785fc3947_20 e = .matched ↔ backed check_8af785fc3947_20 e :=
  matched_iff check_8af785fc3947_20 e
example : tests check_8af785fc3947_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第二十四条（节选）　燃气经营者在抢修室内燃气设施时，用户应当配合抢修人员拆除影响抢修作业的装饰、装修物和其他构筑物。
同一记录办理事项核对
-/
def check_481862debaf4_24 : Rule :=
  ⟨"燃气经营者在抢修室内燃气设施时，用户应当", false, .actAssist, "抢修人员拆除影响抢修作业的装饰、装修物和其他构筑物"⟩
theorem rule_481862debaf4_24 (e : Evidence) :
    review check_481862debaf4_24 e = .matched ↔ backed check_481862debaf4_24 e :=
  matched_iff check_481862debaf4_24 e
example : tests check_481862debaf4_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
