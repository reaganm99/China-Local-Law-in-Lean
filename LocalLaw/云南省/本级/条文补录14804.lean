import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第四十一条（节选）　对涉嫌犯罪但无羁押必要的未成年人、附条件不起诉的未成年人、被判处非监禁刑的未成年人，可以实施符合其身心特点的观察保护措施，
同一记录可选事项核对
-/
def check_ad2cf94bfbcd_41 : Rule :=
  ⟨"对涉嫌犯罪但无羁押必要的未成年人、附条件不起诉的未成年人、被判处非监禁刑的未成年人，可以", true, .actApply, "符合其身心特点的观察保护措施"⟩
theorem rule_ad2cf94bfbcd_41 (e : Evidence) :
    review check_ad2cf94bfbcd_41 e = .matched ↔ backed check_ad2cf94bfbcd_41 e :=
  matched_iff check_ad2cf94bfbcd_41 e
example : tests check_ad2cf94bfbcd_41 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
