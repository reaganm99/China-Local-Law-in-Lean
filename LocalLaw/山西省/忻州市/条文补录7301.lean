import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第三条（节选）　本条例所称地热水资源，是指由地质作用形成的，赋存于地壳内部或者天然出露的，二十五摄氏度以上的水资源。
定义的属类与限定语核对
-/
def check_dd9d1d476297_3 : Rule :=
  ⟨"地热水资源", "由地质作用形成的，赋存于地壳内部或者天然出露的，二十五摄氏度以上", "水资源", []⟩
theorem rule_dd9d1d476297_3 (e : Evidence) :
    review check_dd9d1d476297_3 e = .matched ↔ fits check_dd9d1d476297_3 e :=
  matched_iff check_dd9d1d476297_3 e
example : tests check_dd9d1d476297_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第三条（节选）　本条例所称户外广告设施，是指利用各类户外场所、空间和设施，以安装、悬挂、张贴、绘制、放送、投映等形式设置的广告设施。
定义的属类与限定语核对
-/
def check_67704c2485db_3 : Rule :=
  ⟨"户外广告设施", "利用各类户外场所、空间和设施，以安装、悬挂、张贴、绘制、放送、投映等形式设置", "广告设施", []⟩
theorem rule_67704c2485db_3 (e : Evidence) :
    review check_67704c2485db_3 e = .matched ↔ fits check_67704c2485db_3 e :=
  matched_iff check_67704c2485db_3 e
example : tests check_67704c2485db_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
