import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第九条（节选）　本市实行城市市容和环境卫生责任区制度。
制度运行与推行核对
-/
def check_9b3e344dd748_9 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "城市市容和环境卫生责任区制度"⟩
theorem rule_9b3e344dd748_9 (e : Evidence) :
    review check_9b3e344dd748_9 e = .matched ↔ confirmed check_9b3e344dd748_9 e :=
  matched_iff check_9b3e344dd748_9 e
example : tests check_9b3e344dd748_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第三十四条（节选）　绿色矿山实施申报制度。
制度运行与推行核对
-/
def check_9440267c77ff_34 : Rule :=
  ⟨"绿色矿山", .stated, "", .implement, none, "申报制度"⟩
theorem rule_9440267c77ff_34 (e : Evidence) :
    review check_9440267c77ff_34 e = .matched ↔ confirmed check_9440267c77ff_34 e :=
  matched_iff check_9440267c77ff_34 e
example : tests check_9440267c77ff_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第十条（节选）　本市实施饮用水水源保护区制度。
制度运行与推行核对
-/
def check_0e6a442b04a8_10 : Rule :=
  ⟨"本市", .stated, "", .implement, none, "饮用水水源保护区制度"⟩
theorem rule_0e6a442b04a8_10 (e : Evidence) :
    review check_0e6a442b04a8_10 e = .matched ↔ confirmed check_0e6a442b04a8_10 e :=
  matched_iff check_0e6a442b04a8_10 e
example : tests check_0e6a442b04a8_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
