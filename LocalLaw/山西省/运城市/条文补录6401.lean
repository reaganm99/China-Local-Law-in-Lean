import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第二十五条（节选）　鼓励其他项目采用符合标准的建筑垃圾再生产品。
单项政策用词核对
-/
def check_0896c1ab7523_25 : Rule :=
  ⟨"", "其他项目采用符合标准的建筑垃圾再生产品", .encourage, none⟩
theorem rule_0896c1ab7523_25 (e : Evidence) (t : Term) :
    review check_0896c1ab7523_25 e t = .stated ↔
    e.applies check_0896c1ab7523_25 = .yes ∧ e.matchesTopic check_0896c1ab7523_25 = .yes ∧
    (t = check_0896c1ab7523_25.main ∨ check_0896c1ab7523_25.paired = some t) :=
  stated_iff check_0896c1ab7523_25 e t
example : tests check_0896c1ab7523_25 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文节选
第八条（节选）　鼓励社会资本投资建设公共停车场；
单项政策用词核对
-/
def check_91f42dcfaf89_8 : Rule :=
  ⟨"", "社会资本投资建设公共停车场", .encourage, none⟩
theorem rule_91f42dcfaf89_8 (e : Evidence) (t : Term) :
    review check_91f42dcfaf89_8 e t = .stated ↔
    e.applies check_91f42dcfaf89_8 = .yes ∧ e.matchesTopic check_91f42dcfaf89_8 = .yes ∧
    (t = check_91f42dcfaf89_8.main ∨ check_91f42dcfaf89_8.paired = some t) :=
  stated_iff check_91f42dcfaf89_8 e t
example : tests check_91f42dcfaf89_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
