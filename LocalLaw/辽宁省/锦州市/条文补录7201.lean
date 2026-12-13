import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第二条（节选）　公园实行名录管理。
制度运行与推行核对
-/
def check_d9fef56c45ff_2 : Rule :=
  ⟨"公园", .stated, "", .operate, none, "名录管理"⟩
theorem rule_d9fef56c45ff_2 (e : Evidence) :
    review check_d9fef56c45ff_2 e = .matched ↔ confirmed check_d9fef56c45ff_2 e :=
  matched_iff check_d9fef56c45ff_2 e
example : tests check_d9fef56c45ff_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第五条（节选）　本市实行城市市容和环境卫生责任区管理制度；
制度运行与推行核对
-/
def check_4ca2e7861668_5 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "城市市容和环境卫生责任区管理制度"⟩
theorem rule_4ca2e7861668_5 (e : Evidence) :
    review check_4ca2e7861668_5 e = .matched ↔ confirmed check_4ca2e7861668_5 e :=
  matched_iff check_4ca2e7861668_5 e
example : tests check_4ca2e7861668_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第十四条（节选）　红色资源名录实行动态管理。
制度运行与推行核对
-/
def check_5de7790272c4_14 : Rule :=
  ⟨"红色资源名录", .stated, "", .operate, none, "动态管理"⟩
theorem rule_5de7790272c4_14 (e : Evidence) :
    review check_5de7790272c4_14 e = .matched ↔ confirmed check_5de7790272c4_14 e :=
  matched_iff check_5de7790272c4_14 e
example : tests check_5de7790272c4_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
