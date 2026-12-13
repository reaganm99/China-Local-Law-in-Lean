import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第五十五条（节选）　本条例所称养犬人，是指饲养犬只的单位或者个人。
定义的列明主体择一核对
-/
def check_f5c7de060190_55 : Rule :=
  ⟨"养犬人", "饲养犬只", "单位", ["个人"]⟩
theorem rule_f5c7de060190_55 (e : Evidence) :
    review check_f5c7de060190_55 e = .matched ↔ fits check_f5c7de060190_55 e :=
  matched_iff check_f5c7de060190_55 e
example : tests check_f5c7de060190_55 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第三十条（节选）　本条例所称治超系统前端设备，是指自动检测、拍摄和记录行驶中货物运输车辆的车货总质量、车辆图像等信息的设备。
定义的属类与限定语核对
-/
def check_55ea5c3b1fac_30 : Rule :=
  ⟨"治超系统前端设备", "自动检测、拍摄和记录行驶中货物运输车辆的车货总质量、车辆图像等信息", "设备", []⟩
theorem rule_55ea5c3b1fac_30 (e : Evidence) :
    review check_55ea5c3b1fac_30 e = .matched ↔ fits check_55ea5c3b1fac_30 e :=
  matched_iff check_55ea5c3b1fac_30 e
example : tests check_55ea5c3b1fac_30 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
