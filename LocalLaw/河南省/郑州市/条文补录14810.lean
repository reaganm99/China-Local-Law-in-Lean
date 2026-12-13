import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第十九条（节选）　政府投资项目实行项目法人责任制。
制度运行与推行核对
-/
def check_e6eb2030c465_19 : Rule :=
  ⟨"政府投资项目", .stated, "", .operate, none, "项目法人责任制"⟩
theorem rule_e6eb2030c465_19 (e : Evidence) :
    review check_e6eb2030c465_19 e = .matched ↔ confirmed check_e6eb2030c465_19 e :=
  matched_iff check_e6eb2030c465_19 e
example : tests check_e6eb2030c465_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
