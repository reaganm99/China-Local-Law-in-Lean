import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第二十八条（节选）　未获得城市建筑垃圾处理相关核准从事相应活动的，由市、县（市、区）人民政府环境卫生主管部门依法予以处罚。
依法办理主体核对
-/
def check_0896c1ab7523_28 : Rule := ⟨"未获得城市建筑垃圾处理相关核准从事相应活动的，", "市、县（市、区）人民政府环境卫生主管部门", .assigned, "予以处罚"⟩
theorem rule_0896c1ab7523_28 (e : Evidence) :
    review check_0896c1ab7523_28 e = .confirmed ↔ verified check_0896c1ab7523_28 e :=
  verified_iff check_0896c1ab7523_28 e
example : tests check_0896c1ab7523_28 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
