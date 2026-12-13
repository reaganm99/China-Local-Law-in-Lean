import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第五条（节选）　平安建设实行领导责任制。
制度运行与推行核对
-/
def check_f6c8d4063a37_5 : Rule :=
  ⟨"平安建设", .stated, "", .operate, none, "领导责任制"⟩
theorem rule_f6c8d4063a37_5 (e : Evidence) :
    review check_f6c8d4063a37_5 e = .matched ↔ confirmed check_f6c8d4063a37_5 e :=
  matched_iff check_f6c8d4063a37_5 e
example : tests check_f6c8d4063a37_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第四十三条（节选）　自治州、县（市）建立健全平安建设考核制度，
制度建立和完善分项核对
-/
def check_f6c8d4063a37_43 : Rule :=
  ⟨"自治州、县（市）", .stated, "", .establish, (some .strengthen), "平安建设考核制度"⟩
theorem rule_f6c8d4063a37_43 (e : Evidence) :
    review check_f6c8d4063a37_43 e = .matched ↔ confirmed check_f6c8d4063a37_43 e :=
  matched_iff check_f6c8d4063a37_43 e
example : tests check_f6c8d4063a37_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
