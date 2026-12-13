import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第十二条（节选）　对部分非主要农作物实行品种登记制度。
制度运行与推行核对
-/
def check_13d312b14424_12 : Rule :=
  ⟨"对部分非主要农作物", .stated, "", .operate, none, "品种登记制度"⟩
theorem rule_13d312b14424_12 (e : Evidence) :
    review check_13d312b14424_12 e = .matched ↔ confirmed check_13d312b14424_12 e :=
  matched_iff check_13d312b14424_12 e
example : tests check_13d312b14424_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第二十二条（节选）　水文监测资料实行统一汇交制度。
制度运行与推行核对
-/
def check_bca1ff00ceb9_22 : Rule :=
  ⟨"水文监测资料", .stated, "", .operate, none, "统一汇交制度"⟩
theorem rule_bca1ff00ceb9_22 (e : Evidence) :
    review check_bca1ff00ceb9_22 e = .matched ↔ confirmed check_bca1ff00ceb9_22 e :=
  matched_iff check_bca1ff00ceb9_22 e
example : tests check_bca1ff00ceb9_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
