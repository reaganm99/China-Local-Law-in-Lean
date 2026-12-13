import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第十四条（节选）　自治州实行河道资源有偿使用制度和生态补偿制度。
制度运行与推行核对
-/
def check_9f296c1890c0_14 : Rule :=
  ⟨"自治州", .stated, "", .operate, none, "河道资源有偿使用制度和生态补偿制度"⟩
theorem rule_9f296c1890c0_14 (e : Evidence) :
    review check_9f296c1890c0_14 e = .matched ↔ confirmed check_9f296c1890c0_14 e :=
  matched_iff check_9f296c1890c0_14 e
example : tests check_9f296c1890c0_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
