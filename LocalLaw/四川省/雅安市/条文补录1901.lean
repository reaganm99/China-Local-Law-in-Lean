import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文节选
第九条（节选）　鼓励村（社区）按照第八条规定的可回收物、有害垃圾、易腐烂垃圾和其他垃圾的分类标准，实施源头四类投放。
政策表述与事项
-/
def check_e2921eecb814_9 : Rule := ⟨"", [.encourage], .none, "村（社区）按照第八条规定的可回收物、有害垃圾、易腐烂垃圾和其他垃圾的分类标准，实施源头四类投放"⟩
theorem rule_e2921eecb814_9 (e : Evidence) (cs : List Claim) :
    review check_e2921eecb814_9 e cs = .matchesText ↔ applies check_e2921eecb814_9 e cs :=
  matches_iff check_e2921eecb814_9 e cs
example : tests check_e2921eecb814_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第十六条（节选）　鼓励国家机关、企业事业单位、社会组织将文明行为规范纳入职业规范要求，将文明行为培训纳入入职培训、任职培训和岗位培训内容。
政策表述与事项
-/
def check_b9cd9e1204d7_16 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、社会组织将文明行为规范纳入职业规范要求，将文明行为培训纳入入职培训、任职培训和岗位培训内容"⟩
theorem rule_b9cd9e1204d7_16 (e : Evidence) (cs : List Claim) :
    review check_b9cd9e1204d7_16 e cs = .matchesText ↔ applies check_b9cd9e1204d7_16 e cs :=
  matches_iff check_b9cd9e1204d7_16 e cs
example : tests check_b9cd9e1204d7_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第十七条（节选）　鼓励单位和个人创新文明行为宣传方式，积极参与文明行为公益宣传。
政策表述与事项
-/
def check_b9cd9e1204d7_17 : Rule := ⟨"", [.encourage], .none, "单位和个人创新文明行为宣传方式，积极参与文明行为公益宣传"⟩
theorem rule_b9cd9e1204d7_17 (e : Evidence) (cs : List Claim) :
    review check_b9cd9e1204d7_17 e cs = .matchesText ↔ applies check_b9cd9e1204d7_17 e cs :=
  matches_iff check_b9cd9e1204d7_17 e cs
example : tests check_b9cd9e1204d7_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第四条（节选）　鼓励和引导社会资本参与基地建设和保护，建立和完善长效、稳定、多元的基地保护投入机制。
政策表述与事项
-/
def check_93b4615cd526_4 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与基地建设和保护，建立和完善长效、稳定、多元的基地保护投入机制"⟩
theorem rule_93b4615cd526_4 (e : Evidence) (cs : List Claim) :
    review check_93b4615cd526_4 e cs = .matchesText ↔ applies check_93b4615cd526_4 e cs :=
  matches_iff check_93b4615cd526_4 e cs
example : tests check_93b4615cd526_4 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
