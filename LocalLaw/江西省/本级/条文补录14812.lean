import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第五条（节选）　县级以上生态环境主管部门对本行政区域内机动车排气污染防治工作实施统一监督管理。
制度运行与推行核对
-/
def check_3ba297b75882_5 : Rule :=
  ⟨"县级以上生态环境主管部门对本行政区域内机动车排气污染防治工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_3ba297b75882_5 (e : Evidence) :
    review check_3ba297b75882_5 e = .matched ↔ confirmed check_3ba297b75882_5 e :=
  matched_iff check_3ba297b75882_5 e
example : tests check_3ba297b75882_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
