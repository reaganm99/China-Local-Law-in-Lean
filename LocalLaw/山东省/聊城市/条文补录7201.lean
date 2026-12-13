import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第十三条（节选）　重点管理区实行犬只信息登记制度。
制度运行与推行核对
-/
def check_9ff6b7dfdd39_13 : Rule :=
  ⟨"重点管理区", .stated, "", .operate, none, "犬只信息登记制度"⟩
theorem rule_9ff6b7dfdd39_13 (e : Evidence) :
    review check_9ff6b7dfdd39_13 e = .matched ↔ confirmed check_9ff6b7dfdd39_13 e :=
  matched_iff check_9ff6b7dfdd39_13 e
example : tests check_9ff6b7dfdd39_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第六条（节选）　市人民政府生态环境主管部门对大气污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_f51297b3b9c9_6 : Rule :=
  ⟨"市人民政府生态环境主管部门对大气污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_f51297b3b9c9_6 (e : Evidence) :
    review check_f51297b3b9c9_6 e = .matched ↔ confirmed check_f51297b3b9c9_6 e :=
  matched_iff check_f51297b3b9c9_6 e
example : tests check_f51297b3b9c9_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
