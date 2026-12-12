import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第七条（节选）　市、县（区）住房和城乡建设部门应当按照国家有关规定对燃气建设项目的安全评价、安全设施设计、安全设施验收活动和验收结果进行监督管理。
依指定依据办理
-/
def check_a9765f70e928_7 : Rule := ⟨.basis, "市、县（区）住房和城乡建设部门", "按照国家有关规定", "对燃气建设项目的安全评价、安全设施设计、安全设施验收活动和验收结果进行监督管理"⟩
theorem rule_a9765f70e928_7 (e : Evidence) :
    review check_a9765f70e928_7 e = .complete ↔ fulfilled check_a9765f70e928_7 e :=
  complete_iff check_a9765f70e928_7 e
example : tests check_a9765f70e928_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第四十三条（节选）　燃气用户应当定期对软管、灶前阀、灶具等燃气设施进行自查，
周期办理
-/
def check_a9765f70e928_43 : Rule := ⟨.period, "燃气用户", "定期", "对软管、灶前阀、灶具等燃气设施进行自查"⟩
theorem rule_a9765f70e928_43 (e : Evidence) :
    review check_a9765f70e928_43 e = .complete ↔ fulfilled check_a9765f70e928_43 e :=
  complete_iff check_a9765f70e928_43 e
example : tests check_a9765f70e928_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第四十七条（节选）　任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，应当立即告知燃气经营者，
立即办理
-/
def check_a9765f70e928_47 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，", "立即", "告知燃气经营者"⟩
theorem rule_a9765f70e928_47 (e : Evidence) :
    review check_a9765f70e928_47 e = .complete ↔ fulfilled check_a9765f70e928_47 e :=
  complete_iff check_a9765f70e928_47 e
example : tests check_a9765f70e928_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
