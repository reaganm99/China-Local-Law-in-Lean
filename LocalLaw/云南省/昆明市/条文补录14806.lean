import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第九条（节选）　生产经营清真食品实行清真食品准营管理制度。
制度运行与推行核对
-/
def check_9134a8b2eaa8_9 : Rule :=
  ⟨"生产经营清真食品", .stated, "", .operate, none, "清真食品准营管理制度"⟩
theorem rule_9134a8b2eaa8_9 (e : Evidence) :
    review check_9134a8b2eaa8_9 e = .matched ↔ confirmed check_9134a8b2eaa8_9 e :=
  matched_iff check_9134a8b2eaa8_9 e
example : tests check_9134a8b2eaa8_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第六条（节选）　预防职务犯罪工作实行领导责任制，
制度运行与推行核对
-/
def check_42ecadf79dfa_6 : Rule :=
  ⟨"预防职务犯罪工作", .stated, "", .operate, none, "领导责任制"⟩
theorem rule_42ecadf79dfa_6 (e : Evidence) :
    review check_42ecadf79dfa_6 e = .matched ↔ confirmed check_42ecadf79dfa_6 e :=
  matched_iff check_42ecadf79dfa_6 e
example : tests check_42ecadf79dfa_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
