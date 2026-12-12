import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《通辽市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9
原文节选
第五条（节选）　市、旗县级人民政府农牧主管部门负责农用地膜使用、回收利用污染防治监督管理工作，并履行下列职责：（一）编制回收网点规划并监督实施；（二）指导农用地膜回收利用体系建设；
列举前两项归类核对
-/
def check_148dcd7dba67_5 : Rule :=
  ⟨"市、旗县级人民政府农牧主管部门负责农用地膜使用、回收利用污染防治监督管理工作，并履行下列职责", .member, "编制回收网点规划并监督实施", "指导农用地膜回收利用体系建设"⟩
theorem rule_148dcd7dba67_5 (e : Evidence) (i : Position) :
    review check_148dcd7dba67_5 e i = .listed ↔
    e.applies check_148dcd7dba67_5 i (words check_148dcd7dba67_5 i) = .yes ∧
    e.fact check_148dcd7dba67_5 i (words check_148dcd7dba67_5 i) = .yes :=
  positive_iff check_148dcd7dba67_5 e i
example : tests check_148dcd7dba67_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文节选
第四条（节选）　本条例的保护对象包括：（一）蒙古族潮尔音乐、四胡音乐、马头琴音乐等器乐曲；（二）蒙古族民歌、科尔沁叙事民歌等声乐曲；
列举前两项归类核对
-/
def check_66e3dd7090ab_4 : Rule :=
  ⟨"本条例的保护对象包括", .member, "蒙古族潮尔音乐、四胡音乐、马头琴音乐等器乐曲", "蒙古族民歌、科尔沁叙事民歌等声乐曲"⟩
theorem rule_66e3dd7090ab_4 (e : Evidence) (i : Position) :
    review check_66e3dd7090ab_4 e i = .listed ↔
    e.applies check_66e3dd7090ab_4 i (words check_66e3dd7090ab_4 i) = .yes ∧
    e.fact check_66e3dd7090ab_4 i (words check_66e3dd7090ab_4 i) = .yes :=
  positive_iff check_66e3dd7090ab_4 e i
example : tests check_66e3dd7090ab_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
