import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第七条（节选）　村民委员会、居民委员会应当配合做好学校周边环境管理工作，引导村民、居民自觉维护学校周边环境。
村居委员会职责
-/
def check_97450335b7fc_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "配合做好学校周边环境管理工作，引导村民、居民自觉维护学校周边环境", false⟩
theorem rule_97450335b7fc_7 (xs : List Entry) :
    review check_97450335b7fc_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97450335b7fc_7 x :=
  witness _ _
example : tests check_97450335b7fc_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《枣庄市地名管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f7a8bf30dc5
原文节选
第七条（节选）　任何单位和个人不得擅自设置、拆除、移动、涂改、遮挡、损毁地名标志。
普遍禁止
-/
def check_5d1fd4a28513_7 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、拆除、移动、涂改、遮挡、损毁地名标志", true⟩
theorem rule_5d1fd4a28513_7 (xs : List Entry) :
    review check_5d1fd4a28513_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d1fd4a28513_7 x :=
  witness _ _
example : tests check_5d1fd4a28513_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第六条（节选）　村民委员会、居民委员会应当加强文明行为宣传和引导，协助相关单位开展文明行为促进工作。
村居委员会职责
-/
def check_47f0f1481999_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强文明行为宣传和引导，协助相关单位开展文明行为促进工作", false⟩
theorem rule_47f0f1481999_6 (xs : List Entry) :
    review check_47f0f1481999_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_47f0f1481999_6 x :=
  witness _ _
example : tests check_47f0f1481999_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第三十一条（节选）　任何单位和个人不得为燃气用户指定燃气燃烧器具销售单位和品牌。
普遍禁止
-/
def check_82a418a2be96_31 : Rule := ⟨.publicActors, "任何单位和个人", "为燃气用户指定燃气燃烧器具销售单位和品牌", true⟩
theorem rule_82a418a2be96_31 (xs : List Entry) :
    review check_82a418a2be96_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_82a418a2be96_31 x :=
  witness _ _
example : tests check_82a418a2be96_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第十三条（节选）　任何单位和个人不得违反有关环境保护法律、法规的规定向石榴种植区域排放或者倾倒废水、废气、固体废物或者其他有毒有害物质。
普遍禁止
-/
def check_48e95e2d42da_13 : Rule := ⟨.publicActors, "任何单位和个人", "违反有关环境保护法律、法规的规定向石榴种植区域排放或者倾倒废水、废气、固体废物或者其他有毒有害物质", true⟩
theorem rule_48e95e2d42da_13 (xs : List Entry) :
    review check_48e95e2d42da_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48e95e2d42da_13 x :=
  witness _ _
example : tests check_48e95e2d42da_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第十二条（节选）　任何单位或者个人不得对其实施恐吓、威胁、侮辱、殴打等行为。
普遍禁止
-/
def check_6cfade724379_12 : Rule := ⟨.publicActors, "任何单位或者个人", "对其实施恐吓、威胁、侮辱、殴打等行为", true⟩
theorem rule_6cfade724379_12 (xs : List Entry) :
    review check_6cfade724379_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6cfade724379_12 x :=
  witness _ _
example : tests check_6cfade724379_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
