import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第十一条（节选）　新建、改建、扩建建设项目，建设单位应当按照标准配套建设生活垃圾收集等环境卫生设施，并与建设项目主体工程同时设计、同时施工、同时投产使用，
明示并列义务同案核对
-/
def check_c79171b821f6_11 : Rule :=
  ⟨"新建、改建、扩建建设项目，建设单位应当", "按照标准配套建设生活垃圾收集等环境卫生设施", "与建设项目主体工程同时设计、同时施工、同时投产使用"⟩
theorem rule_c79171b821f6_11 (e : Evidence) :
    review check_c79171b821f6_11 e = .both ↔ e.scope = .yes ∧ e.record check_c79171b821f6_11.first = .yes ∧
    e.record check_c79171b821f6_11.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_c79171b821f6_11 e
example : tests check_c79171b821f6_11 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
