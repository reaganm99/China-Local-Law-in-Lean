import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第二十一条（节选）　鼓励依法通过置换、租赁、入股等方式，促进传统建筑保护利用。
单项政策用词核对
-/
def check_1e79e6de61e2_21 : Rule :=
  ⟨"", "依法通过置换、租赁、入股等方式，促进传统建筑保护利用", .encourage, none⟩
theorem rule_1e79e6de61e2_21 (e : Evidence) (t : Term) :
    review check_1e79e6de61e2_21 e t = .stated ↔
    e.applies check_1e79e6de61e2_21 = .yes ∧ e.matchesTopic check_1e79e6de61e2_21 = .yes ∧
    (t = check_1e79e6de61e2_21.main ∨ check_1e79e6de61e2_21.paired = some t) :=
  stated_iff check_1e79e6de61e2_21 e t
example : tests check_1e79e6de61e2_21 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第三十四条（节选）　鼓励国家机关、企业事业单位、基层群众性自治组织等利用本单位场所、设施设立爱心服务点、志愿服务站点，为户外工作者等有需要的人员提供便利服务。
单项政策用词核对
-/
def check_85609d084b91_34 : Rule :=
  ⟨"", "国家机关、企业事业单位、基层群众性自治组织等利用本单位场所、设施设立爱心服务点、志愿服务站点，为户外工作者等有需要的人员提供便利服务", .encourage, none⟩
theorem rule_85609d084b91_34 (e : Evidence) (t : Term) :
    review check_85609d084b91_34 e t = .stated ↔
    e.applies check_85609d084b91_34 = .yes ∧ e.matchesTopic check_85609d084b91_34 = .yes ∧
    (t = check_85609d084b91_34.main ∨ check_85609d084b91_34.paired = some t) :=
  stated_iff check_85609d084b91_34 e t
example : tests check_85609d084b91_34 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
