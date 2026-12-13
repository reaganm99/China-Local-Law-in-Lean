import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《揭阳市练江流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ab63d43c343b
原文节选
第十二条（节选）　市人民代表大会常务委员会与汕头市人民代表大会常务委员会共同建立监督协同机制，
制度建设动作核对
-/
def check_7b6eb2075263_12 : Rule :=
  ⟨"市人民代表大会常务委员会与汕头市人民代表大会常务委员会", .stated, "共同", .establish, none, "监督协同机制"⟩
theorem rule_7b6eb2075263_12 (e : Evidence) :
    review check_7b6eb2075263_12 e = .matched ↔ confirmed check_7b6eb2075263_12 e :=
  matched_iff check_7b6eb2075263_12 e
example : tests check_7b6eb2075263_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
