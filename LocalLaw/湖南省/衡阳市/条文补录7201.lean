import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第十六条（节选）　历史文化名城保护实行保护责任人制度。
制度运行与推行核对
-/
def check_691de0cbc7a1_16 : Rule :=
  ⟨"历史文化名城保护", .stated, "", .operate, none, "保护责任人制度"⟩
theorem rule_691de0cbc7a1_16 (e : Evidence) :
    review check_691de0cbc7a1_16 e = .matched ↔ confirmed check_691de0cbc7a1_16 e :=
  matched_iff check_691de0cbc7a1_16 e
example : tests check_691de0cbc7a1_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第九条（节选）　市容环境卫生管理实行责任区制度，
制度运行与推行核对
-/
def check_756c57fa6d76_9 : Rule :=
  ⟨"市容环境卫生管理", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_756c57fa6d76_9 (e : Evidence) :
    review check_756c57fa6d76_9 e = .matched ↔ confirmed check_756c57fa6d76_9 e :=
  matched_iff check_756c57fa6d76_9 e
example : tests check_756c57fa6d76_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
