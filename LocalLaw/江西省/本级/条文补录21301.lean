import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第二条（节选）　本省行政区域内的学生人身伤害事故预防，在学校教育教学活动或者学校组织的校外活动中，以及在学校负有管理责任的校舍、场地和其他教育教学设施、生活设施内发生的学生人身伤害事故处理，适用本条例。
文内指定范围与直接适用
-/
def check_16bc05201aec_2 : Rule :=
  ⟨none, "本省行政区域内的学生人身伤害事故预防，在学校教育教学活动或者学校组织的校外活动中，以及在学校负有管理责任的校舍、场地和其他教育教学设施、生活设施内发生的学生人身伤害事故处理", .direct, "本条例", false⟩
theorem rule_16bc05201aec_2 (e : Evidence) :
    review check_16bc05201aec_2 e = expected check_16bc05201aec_2 ↔ applies check_16bc05201aec_2 e :=
  conclusion_iff check_16bc05201aec_2 e
example : tests check_16bc05201aec_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
