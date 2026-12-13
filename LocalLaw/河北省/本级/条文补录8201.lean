import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第四十一条（节选）　上级人民政府认为行政许可事项需要下放到设区的市、县（市、区）人民政府的，应当进行政策风险评估，
条件与行为同案核对
-/
def check_cf896130120c_41 : Rule :=
  ⟨"上级人民政府认为行政许可事项需要下放到设区的市、县（市、区）人民政府", .condition, .duty, "进行政策风险评估"⟩
theorem rule_cf896130120c_41 (e : Evidence) :
    review check_cf896130120c_41 e = present check_cf896130120c_41.mode ↔ matched check_cf896130120c_41 e :=
  present_iff check_cf896130120c_41 e
example : tests check_cf896130120c_41 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第五十四条（节选）　提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_8d5e0ad5b425_54 : Rule :=
  ⟨"提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_8d5e0ad5b425_54 (e : Evidence) :
    review check_8d5e0ad5b425_54 e = present check_8d5e0ad5b425_54.mode ↔ matched check_8d5e0ad5b425_54 e :=
  present_iff check_8d5e0ad5b425_54 e
example : tests check_8d5e0ad5b425_54 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第六十九条（节选）　残疾人认为其合法权益受到侵害的，可以向残疾人组织投诉，
条件与行为同案核对
-/
def check_cfdf99c13294_69 : Rule :=
  ⟨"残疾人认为其合法权益受到侵害", .condition, .option, "向残疾人组织投诉"⟩
theorem rule_cfdf99c13294_69 (e : Evidence) :
    review check_cfdf99c13294_69 e = present check_cfdf99c13294_69.mode ↔ matched check_cfdf99c13294_69 e :=
  present_iff check_cfdf99c13294_69 e
example : tests check_cfdf99c13294_69 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第四十三条（节选）　辩护律师认为办案机关及其工作人员阻碍律师依法行使诉讼权利的，可以向同级或者上一级人民检察院申诉、控告，
条件与行为同案核对
-/
def check_bc4e25ffa328_43 : Rule :=
  ⟨"辩护律师认为办案机关及其工作人员阻碍律师依法行使诉讼权利", .condition, .option, "向同级或者上一级人民检察院申诉、控告"⟩
theorem rule_bc4e25ffa328_43 (e : Evidence) :
    review check_bc4e25ffa328_43 e = present check_bc4e25ffa328_43.mode ↔ matched check_bc4e25ffa328_43 e :=
  present_iff check_bc4e25ffa328_43 e
example : tests check_bc4e25ffa328_43 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第二十五条（节选）　省电信主管部门进行监督检查时，可以进入设置电信设施的场所进行现场检查，
参照事件与行动次序核对
-/
def check_a9ba5b68939c_25 : Rule :=
  ⟨"省电信主管部门进行监督检查", .during, .option, "进入设置电信设施的场所进行现场检查"⟩
theorem rule_a9ba5b68939c_25 (e : Evidence) :
    review check_a9ba5b68939c_25 e = present check_a9ba5b68939c_25.mode ↔ matched check_a9ba5b68939c_25 e :=
  present_iff check_a9ba5b68939c_25 e
example : tests check_a9ba5b68939c_25 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .pending, .pending,
     .wrongOccasion, .exercised, .wrongOccasion] := by rfl

end LocalLaw.Supplement
