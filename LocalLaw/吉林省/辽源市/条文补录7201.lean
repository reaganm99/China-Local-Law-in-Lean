import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第十八条（节选）　城乡社区公共事务和公益事业应当实行居（村）民自我管理、自我服务、自我教育、自我监督的居（村）民自治机制。
制度运行与推行核对
-/
def check_81363e7a7b78_18 : Rule :=
  ⟨"城乡社区公共事务和公益事业", .duty, "", .operate, none, "居（村）民自我管理、自我服务、自我教育、自我监督的居（村）民自治机制"⟩
theorem rule_81363e7a7b78_18 (e : Evidence) :
    review check_81363e7a7b78_18 e = .matched ↔ confirmed check_81363e7a7b78_18 e :=
  matched_iff check_81363e7a7b78_18 e
example : tests check_81363e7a7b78_18 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第十二条（节选）　市人民政府建立水源保护补偿机制，
制度建设动作核对
-/
def check_84ac870ae1df_12 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "水源保护补偿机制"⟩
theorem rule_84ac870ae1df_12 (e : Evidence) :
    review check_84ac870ae1df_12 e = .matched ↔ confirmed check_84ac870ae1df_12 e :=
  matched_iff check_84ac870ae1df_12 e
example : tests check_84ac870ae1df_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
