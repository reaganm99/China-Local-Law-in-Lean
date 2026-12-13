import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第二条（节选）　本条例所称的城市公共交通，是指利用城市公共汽车及相关设施，按照核准的线路、站点、时间和票价运营，为公众提供基本出行服务的活动。
定义的属类与限定语核对
-/
def check_85417078c8b3_2 : Rule :=
  ⟨"城市公共交通", "利用城市公共汽车及相关设施，按照核准的线路、站点、时间和票价运营，为公众提供基本出行服务", "活动", []⟩
theorem rule_85417078c8b3_2 (e : Evidence) :
    review check_85417078c8b3_2 e = .matched ↔ fits check_85417078c8b3_2 e :=
  matched_iff check_85417078c8b3_2 e
example : tests check_85417078c8b3_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第三条（节选）　本条例所称城市规划区，是指城市市区及城市行政区域内因城市建设和发展需要实行规划控制的区域。
定义的属类与限定语核对
-/
def check_2665932de1b0_3 : Rule :=
  ⟨"城市规划区", "城市市区及城市行政区域内因城市建设和发展需要实行规划控制", "区域", []⟩
theorem rule_2665932de1b0_3 (e : Evidence) :
    review check_2665932de1b0_3 e = .matched ↔ fits check_2665932de1b0_3 e :=
  matched_iff check_2665932de1b0_3 e
example : tests check_2665932de1b0_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第二条（节选）　本条例所称森林资源流转是指不改变林地用途，林权权利人将森林、林木的所有权或者林地使用权依法由一方转移给另一方的行为。
定义的属类与限定语核对
-/
def check_f68e13a011d1_2 : Rule :=
  ⟨"森林资源流转", "不改变林地用途，林权权利人将森林、林木的所有权或者林地使用权依法由一方转移给另一方", "行为", []⟩
theorem rule_f68e13a011d1_2 (e : Evidence) :
    review check_f68e13a011d1_2 e = .matched ↔ fits check_f68e13a011d1_2 e :=
  matched_iff check_f68e13a011d1_2 e
example : tests check_f68e13a011d1_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
