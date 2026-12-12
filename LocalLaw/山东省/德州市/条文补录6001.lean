import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第十三条（节选）　换热站控制系统、供热计量系统等相关设施设备，应当符合计量和智能化监控等配置要求，并与供热系统相匹配。
同案两步履行核对
-/
def check_43aa2e61ea56_13 : Rule :=
  ⟨"换热站控制系统、供热计量系统等相关设施设备，应当", "符合计量和智能化监控等配置要求", "并", "与供热系统相匹配", .must⟩
theorem rule_43aa2e61ea56_13 (e : Evidence) :
    review check_43aa2e61ea56_13 e = .met ↔ complete check_43aa2e61ea56_13 e :=
  met_iff check_43aa2e61ea56_13 e
example : tests check_43aa2e61ea56_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第五条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，不得与宪法、法律、行政法规和省地方性法规相抵触；
同案履行及禁止核对
-/
def check_36473c9b213a_5 : Rule :=
  ⟨"制定地方性法规应当", "符合宪法的规定、原则和精神", "不得", "与宪法、法律、行政法规和省地方性法规相抵触", .mustNot⟩
theorem rule_36473c9b213a_5 (e : Evidence) :
    review check_36473c9b213a_5 e = .met ↔ complete check_36473c9b213a_5 e :=
  met_iff check_36473c9b213a_5 e
example : tests check_36473c9b213a_5 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第二十七条（节选）　用水户应当按照用水量和水价标准按时支付水费，不得拖欠或者拒付。
同案履行及禁止核对
-/
def check_85f4f6db0340_27 : Rule :=
  ⟨"用水户应当", "按照用水量和水价标准按时支付水费", "不得", "拖欠或者拒付", .mustNot⟩
theorem rule_85f4f6db0340_27 (e : Evidence) :
    review check_85f4f6db0340_27 e = .met ↔ complete check_85f4f6db0340_27 e :=
  met_iff check_85f4f6db0340_27 e
example : tests check_85f4f6db0340_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
