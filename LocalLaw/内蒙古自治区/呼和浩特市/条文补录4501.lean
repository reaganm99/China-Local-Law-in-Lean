import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第十条（节选）　常务委员会根据本市实际情况和需要，在不同国家宪法、法律、行政法规和自治区地方性法规相抵触的前提下，制定地方性法规，报自治区人民代表大会常务委员会批准后公布施行。
报批后两项程序核对
-/
def check_1e6d29cf4ee6_10 : Rule := ⟨"常务委员会根据本市实际情况和需要，在不同国家宪法、法律、行政法规和自治区地方性法规相抵触的前提下，制定地方性法规，", "报", "自治区人民代表大会常务委员会", .approval, .publish, some .commence⟩
theorem rule_1e6d29cf4ee6_10 (e : Evidence) : review check_1e6d29cf4ee6_10 e = .met ↔ inOrder check_1e6d29cf4ee6_10 e :=
  ordered_iff check_1e6d29cf4ee6_10 e
example : tests check_1e6d29cf4ee6_10 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第九条（节选）　市、旗县区人民政府水行政主管部门在水土流失调查结果及水土流失重点预防区和重点治理区划定的基础上，会同同级人民政府发展改革、财政、自然资源、农牧、林业和草原等有关部门，依据上一级人民政府批准的水土保持规划和水土保持技术规范，编制本辖区的水土保持规划，报同级人民政府批准后实施，
报批后单项程序核对
-/
def check_15edd20c3e19_9 : Rule := ⟨"市、旗县区人民政府水行政主管部门在水土流失调查结果及水土流失重点预防区和重点治理区划定的基础上，会同同级人民政府发展改革、财政、自然资源、农牧、林业和草原等有关部门，依据上一级人民政府批准的水土保持规划和水土保持技术规范，编制本辖区的水土保持规划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_15edd20c3e19_9 (e : Evidence) : review check_15edd20c3e19_9 e = .met ↔ inOrder check_15edd20c3e19_9 e :=
  ordered_iff check_15edd20c3e19_9 e
example : tests check_15edd20c3e19_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
