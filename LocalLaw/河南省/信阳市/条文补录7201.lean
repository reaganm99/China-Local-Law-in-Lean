import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第十条（节选）　城乡人居环境综合治理实行责任区制度。
制度运行与推行核对
-/
def check_37343e54f7f2_10 : Rule :=
  ⟨"城乡人居环境综合治理", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_37343e54f7f2_10 (e : Evidence) :
    review check_37343e54f7f2_10 e = .matched ↔ confirmed check_37343e54f7f2_10 e :=
  matched_iff check_37343e54f7f2_10 e
example : tests check_37343e54f7f2_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第十四条（节选）　红色资源保护名录实施动态管理。
制度运行与推行核对
-/
def check_9d14e8868137_14 : Rule :=
  ⟨"红色资源保护名录", .stated, "", .implement, none, "动态管理"⟩
theorem rule_9d14e8868137_14 (e : Evidence) :
    review check_9d14e8868137_14 e = .matched ↔ confirmed check_9d14e8868137_14 e :=
  matched_iff check_9d14e8868137_14 e
example : tests check_9d14e8868137_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
