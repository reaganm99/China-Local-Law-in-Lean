import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第四十条（节选）　本条例所称绿线，是指城市各类绿地范围的控制线。
定义的属类与限定语核对
-/
def check_5b060620975d_40 : Rule :=
  ⟨"绿线", "城市各类绿地范围", "控制线", []⟩
theorem rule_5b060620975d_40 (e : Evidence) :
    review check_5b060620975d_40 e = .matched ↔ fits check_5b060620975d_40 e :=
  matched_iff check_5b060620975d_40 e
example : tests check_5b060620975d_40 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第三条（节选）　本条例所称建筑节能，是指在建筑物的规划、设计、建造和使用过程中，采用节能型的建筑技术、材料和产品，在保证建筑物使用功能和室内热环境质量的前提下，降低建筑能源消耗，合理、有效地利用能源的活动。
定义的属类与限定语核对
-/
def check_f8c9cf8043e2_3 : Rule :=
  ⟨"建筑节能", "在建筑物的规划、设计、建造和使用过程中，采用节能型的建筑技术、材料和产品，在保证建筑物使用功能和室内热环境质量的前提下，降低建筑能源消耗，合理、有效地利用能源", "活动", []⟩
theorem rule_f8c9cf8043e2_3 (e : Evidence) :
    review check_f8c9cf8043e2_3 e = .matched ↔ fits check_f8c9cf8043e2_3 e :=
  matched_iff check_f8c9cf8043e2_3 e
example : tests check_f8c9cf8043e2_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第三十九条（节选）　本条例所称大型公共建筑，是指单体建筑面积二万平方米以上的公共建筑。
定义的属类与限定语核对
-/
def check_f8c9cf8043e2_39 : Rule :=
  ⟨"大型公共建筑", "单体建筑面积二万平方米以上", "公共建筑", []⟩
theorem rule_f8c9cf8043e2_39 (e : Evidence) :
    review check_f8c9cf8043e2_39 e = .matched ↔ fits check_f8c9cf8043e2_39 e :=
  matched_iff check_f8c9cf8043e2_39 e
example : tests check_f8c9cf8043e2_39 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第三条（节选）　本条例所称机动车，是指以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业的轮式车辆。
定义的属类与限定语核对
-/
def check_cdff58aa8f4d_3 : Rule :=
  ⟨"机动车", "以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业", "轮式车辆", []⟩
theorem rule_cdff58aa8f4d_3 (e : Evidence) :
    review check_cdff58aa8f4d_3 e = .matched ↔ fits check_cdff58aa8f4d_3 e :=
  matched_iff check_cdff58aa8f4d_3 e
example : tests check_cdff58aa8f4d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第三十八条（节选）　本办法所称越层越界开采是指超越采矿许可证载明的矿区范围开采煤炭资源的行为。
定义的属类与限定语核对
-/
def check_a58592d3c24a_38 : Rule :=
  ⟨"越层越界开采", "超越采矿许可证载明的矿区范围开采煤炭资源", "行为", []⟩
theorem rule_a58592d3c24a_38 (e : Evidence) :
    review check_a58592d3c24a_38 e = .matched ↔ fits check_a58592d3c24a_38 e :=
  matched_iff check_a58592d3c24a_38 e
example : tests check_a58592d3c24a_38 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第八条（节选）　本条例所称集中式饮用水水源，是指通过输配水管网集中提供饮用水的给水设施的取水水体。
定义的属类与限定语核对
-/
def check_c27d2bfe9133_8 : Rule :=
  ⟨"集中式饮用水水源", "通过输配水管网集中提供饮用水的给水设施", "取水水体", []⟩
theorem rule_c27d2bfe9133_8 (e : Evidence) :
    review check_c27d2bfe9133_8 e = .matched ↔ fits check_c27d2bfe9133_8 e :=
  matched_iff check_c27d2bfe9133_8 e
example : tests check_c27d2bfe9133_8 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
