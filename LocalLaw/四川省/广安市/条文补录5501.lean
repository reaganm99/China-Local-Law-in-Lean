import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第二十四条（节选）　建设控制区范围内，现有不符合保护规划对建筑高度、建筑形态、景观视廊要求或者严重影响居住安全的建（构）筑物、其他设施，所在地县级人民政府或者产权单位可以依法通过申请式退租、房屋置换、房屋征收等方式组织实施腾退或者改造。
依法许可事项核对
-/
def check_23d23624f703_24 : Rule := ⟨"建设控制区范围内，现有不符合保护规划对建筑高度、建筑形态、景观视廊要求或者严重影响居住安全的建（构）筑物、其他设施，", "所在地县级人民政府或者产权单位", .permission, "通过申请式退租、房屋置换、房屋征收等方式组织实施腾退或者改造"⟩
theorem rule_23d23624f703_24 (e : Evidence) :
    review check_23d23624f703_24 e = .confirmed ↔ verified check_23d23624f703_24 e :=
  verified_iff check_23d23624f703_24 e
example : tests check_23d23624f703_24 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
