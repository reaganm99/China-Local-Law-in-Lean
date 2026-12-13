import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第二十七条（节选）　市人民政府在北之江流域建立生态补偿机制，
制度建设动作核对
-/
def check_657404751534_27 : Rule :=
  ⟨"市人民政府在北之江流域", .stated, "", .establish, none, "生态补偿机制"⟩
theorem rule_657404751534_27 (e : Evidence) :
    review check_657404751534_27 e = .matched ↔ confirmed check_657404751534_27 e :=
  matched_iff check_657404751534_27 e
example : tests check_657404751534_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
