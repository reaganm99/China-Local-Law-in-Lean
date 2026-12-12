import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第六条（节选）　鼓励单位和个人以投资、捐资、认养等形式参与城市园林绿化建设，投资、捐资、认养的单位或者个人可以依法根据其意愿命名或者设置标志牌。
依法许可事项核对
-/
def check_76e0923632b9_6 : Rule := ⟨"鼓励单位和个人以投资、捐资、认养等形式参与城市园林绿化建设，", "投资、捐资、认养的单位或者个人", .permission, "根据其意愿命名或者设置标志牌"⟩
theorem rule_76e0923632b9_6 (e : Evidence) :
    review check_76e0923632b9_6 e = .confirmed ↔ verified check_76e0923632b9_6 e :=
  verified_iff check_76e0923632b9_6 e
example : tests check_76e0923632b9_6 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
