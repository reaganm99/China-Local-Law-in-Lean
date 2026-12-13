import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第十六条（节选）　因特殊情况设置室内吸烟区的具体要求，由市人民政府作出规定。
办理事项与权限核对
-/
def check_c7120acc21f7_16 : Rule :=
  ⟨"因特殊情况设置室内吸烟区的具体要求，", "市人民政府", none, "作出规定", false⟩
theorem rule_c7120acc21f7_16 (e : Evidence) :
    review check_c7120acc21f7_16 e = seen check_c7120acc21f7_16 ↔
    e.scope check_c7120acc21f7_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c7120acc21f7_16.principal = .yes ∧ e.competent check_c7120acc21f7_16.principal check_c7120acc21f7_16.act = .yes ∧
    partnerStatus check_c7120acc21f7_16 e = .yes ∧ e.recorded check_c7120acc21f7_16.act = .yes :=
  seen_iff check_c7120acc21f7_16 e
example : tests check_c7120acc21f7_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第五十六条（节选）　本市与其他城市之间需要开通公共汽车客运线路的，由市人民政府与相关城市人民政府协商确定。
办理事项与权限核对
-/
def check_30f08d120002_56 : Rule :=
  ⟨"本市与其他城市之间需要开通公共汽车客运线路的，", "市人民政府与相关城市人民政府", none, "协商确定", false⟩
theorem rule_30f08d120002_56 (e : Evidence) :
    review check_30f08d120002_56 e = seen check_30f08d120002_56 ↔
    e.scope check_30f08d120002_56.context = .yes ∧ e.linked = .yes ∧
    e.actor check_30f08d120002_56.principal = .yes ∧ e.competent check_30f08d120002_56.principal check_30f08d120002_56.act = .yes ∧
    partnerStatus check_30f08d120002_56 e = .yes ∧ e.recorded check_30f08d120002_56.act = .yes :=
  seen_iff check_30f08d120002_56 e
example : tests check_30f08d120002_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第四十三条（节选）　因承租人人为或使用不当造成损坏的，由承租人承担修缮责任。
办理事项与权限核对
-/
def check_412aa4014a8c_43 : Rule :=
  ⟨"因承租人人为或使用不当造成损坏的，", "承租人", none, "承担修缮责任", false⟩
theorem rule_412aa4014a8c_43 (e : Evidence) :
    review check_412aa4014a8c_43 e = seen check_412aa4014a8c_43 ↔
    e.scope check_412aa4014a8c_43.context = .yes ∧ e.linked = .yes ∧
    e.actor check_412aa4014a8c_43.principal = .yes ∧ e.competent check_412aa4014a8c_43.principal check_412aa4014a8c_43.act = .yes ∧
    partnerStatus check_412aa4014a8c_43 e = .yes ∧ e.recorded check_412aa4014a8c_43.act = .yes :=
  seen_iff check_412aa4014a8c_43 e
example : tests check_412aa4014a8c_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
