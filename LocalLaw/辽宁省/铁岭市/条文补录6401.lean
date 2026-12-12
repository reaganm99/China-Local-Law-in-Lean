import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第三十七条（节选）　鼓励金融机构对符合条件的新能源开发利用项目提供信贷、债券、保险、担保等绿色金融服务。
单项政策用词核对
-/
def check_4799a4c8793f_37 : Rule :=
  ⟨"", "金融机构对符合条件的新能源开发利用项目提供信贷、债券、保险、担保等绿色金融服务", .encourage, none⟩
theorem rule_4799a4c8793f_37 (e : Evidence) (t : Term) :
    review check_4799a4c8793f_37 e t = .stated ↔
    e.applies check_4799a4c8793f_37 = .yes ∧ e.matchesTopic check_4799a4c8793f_37 = .yes ∧
    (t = check_4799a4c8793f_37.main ∨ check_4799a4c8793f_37.paired = some t) :=
  stated_iff check_4799a4c8793f_37 e t
example : tests check_4799a4c8793f_37 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
