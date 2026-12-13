import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第十四条（节选）　继续教育施教机构开展继续教育活动时，应当突出教学内容的针对性、实用性和先进性，
参照事件与行动次序核对
-/
def check_b2caf5d37421_14 : Rule :=
  ⟨"继续教育施教机构开展继续教育活动", .during, .duty, "突出教学内容的针对性、实用性和先进性"⟩
theorem rule_b2caf5d37421_14 (e : Evidence) :
    review check_b2caf5d37421_14 e = present check_b2caf5d37421_14.mode ↔ matched check_b2caf5d37421_14 e :=
  present_iff check_b2caf5d37421_14 e
example : tests check_b2caf5d37421_14 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第十九条（节选）　人力资源服务机构开展岗前或者能力提高等人力资源培训的，应当注重提高劳动者的职业素质和职业技能，
条件与行为同案核对
-/
def check_f5bceec54f28_19 : Rule :=
  ⟨"人力资源服务机构开展岗前或者能力提高等人力资源培训", .condition, .duty, "注重提高劳动者的职业素质和职业技能"⟩
theorem rule_f5bceec54f28_19 (e : Evidence) :
    review check_f5bceec54f28_19 e = present check_f5bceec54f28_19.mode ↔ matched check_f5bceec54f28_19 e :=
  present_iff check_f5bceec54f28_19 e
example : tests check_f5bceec54f28_19 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第十九条（节选）　未成年人的父母或者其他监护人依法委托他人代为照护未成年人的，应当与被委托人、未成年人保持联系，
条件与行为同案核对
-/
def check_472da91e071c_19 : Rule :=
  ⟨"未成年人的父母或者其他监护人依法委托他人代为照护未成年人", .condition, .duty, "与被委托人、未成年人保持联系"⟩
theorem rule_472da91e071c_19 (e : Evidence) :
    review check_472da91e071c_19 e = present check_472da91e071c_19.mode ↔ matched check_472da91e071c_19 e :=
  present_iff check_472da91e071c_19 e
example : tests check_472da91e071c_19 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第三十八条（节选）　通信主管部门进行监督检查时，可以进入设置通信基础设施的场所进行现场检查，
参照事件与行动次序核对
-/
def check_4df7a8190f50_38 : Rule :=
  ⟨"通信主管部门进行监督检查", .during, .option, "进入设置通信基础设施的场所进行现场检查"⟩
theorem rule_4df7a8190f50_38 (e : Evidence) :
    review check_4df7a8190f50_38 e = present check_4df7a8190f50_38.mode ↔ matched check_4df7a8190f50_38 e :=
  present_iff check_4df7a8190f50_38 e
example : tests check_4df7a8190f50_38 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .pending, .pending,
     .wrongOccasion, .exercised, .wrongOccasion] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第八条（节选）　监督检查人员执行公务时，应当着装整齐，
参照事件与行动次序核对
-/
def check_f7c97ebb36e0_8 : Rule :=
  ⟨"监督检查人员执行公务", .during, .duty, "着装整齐"⟩
theorem rule_f7c97ebb36e0_8 (e : Evidence) :
    review check_f7c97ebb36e0_8 e = present check_f7c97ebb36e0_8.mode ↔ matched check_f7c97ebb36e0_8 e :=
  present_iff check_f7c97ebb36e0_8 e
example : tests check_f7c97ebb36e0_8 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
