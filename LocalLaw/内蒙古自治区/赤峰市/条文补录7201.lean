import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第十一条（节选）　居民生活用水实行阶梯式水价制度，
制度运行与推行核对
-/
def check_793c0398bb33_11 : Rule :=
  ⟨"居民生活用水", .stated, "", .operate, none, "阶梯式水价制度"⟩
theorem rule_793c0398bb33_11 (e : Evidence) :
    review check_793c0398bb33_11 e = .matched ↔ confirmed check_793c0398bb33_11 e :=
  matched_iff check_793c0398bb33_11 e
example : tests check_793c0398bb33_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第十四条（节选）　红山文化遗址群的保护工作应当实行重大事项专家咨询论证制度。
制度运行与推行核对
-/
def check_5bf3dd6a2f04_14 : Rule :=
  ⟨"红山文化遗址群的保护工作", .duty, "", .operate, none, "重大事项专家咨询论证制度"⟩
theorem rule_5bf3dd6a2f04_14 (e : Evidence) :
    review check_5bf3dd6a2f04_14 e = .matched ↔ confirmed check_5bf3dd6a2f04_14 e :=
  matched_iff check_5bf3dd6a2f04_14 e
example : tests check_5bf3dd6a2f04_14 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

end LocalLaw.Supplement
