import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第十七条（节选）　有关县（市、区）人民政府建立长效的垃圾收集、中转、处置机制，
制度建设动作核对
-/
def check_a22f20a4fa58_17 : Rule :=
  ⟨"有关县（市、区）人民政府", .stated, "", .establish, none, "长效的垃圾收集、中转、处置机制"⟩
theorem rule_a22f20a4fa58_17 (e : Evidence) :
    review check_a22f20a4fa58_17 e = .matched ↔ confirmed check_a22f20a4fa58_17 e :=
  matched_iff check_a22f20a4fa58_17 e
example : tests check_a22f20a4fa58_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第二十八条（节选）　市、有关县（市、区）人民政府建立三都澳海域环境保护信息管理平台和海域环境监测体系，
制度建设动作核对
-/
def check_a22f20a4fa58_28 : Rule :=
  ⟨"市、有关县（市、区）人民政府", .stated, "", .establish, none, "三都澳海域环境保护信息管理平台和海域环境监测体系"⟩
theorem rule_a22f20a4fa58_28 (e : Evidence) :
    review check_a22f20a4fa58_28 e = .matched ↔ confirmed check_a22f20a4fa58_28 e :=
  matched_iff check_a22f20a4fa58_28 e
example : tests check_a22f20a4fa58_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第八条（节选）　市容和环境卫生维护实行责任区和责任人制度。
制度运行与推行核对
-/
def check_1afae8ff2aa6_8 : Rule :=
  ⟨"市容和环境卫生维护", .stated, "", .operate, none, "责任区和责任人制度"⟩
theorem rule_1afae8ff2aa6_8 (e : Evidence) :
    review check_1afae8ff2aa6_8 e = .matched ↔ confirmed check_1afae8ff2aa6_8 e :=
  matched_iff check_1afae8ff2aa6_8 e
example : tests check_1afae8ff2aa6_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
