import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第三十九条（节选）　因户外广告或者招牌倒塌、坠落、漏电等造成人身伤亡或者财产损失的，设置人应当依法承担民事责任。
依法履行事项核对
-/
def check_4cf09c1a358b_39 : Rule := ⟨"因户外广告或者招牌倒塌、坠落、漏电等造成人身伤亡或者财产损失的，", "设置人", .duty, "承担民事责任"⟩
theorem rule_4cf09c1a358b_39 (e : Evidence) :
    review check_4cf09c1a358b_39 e = .confirmed ↔ verified check_4cf09c1a358b_39 e :=
  verified_iff check_4cf09c1a358b_39 e
example : tests check_4cf09c1a358b_39 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
