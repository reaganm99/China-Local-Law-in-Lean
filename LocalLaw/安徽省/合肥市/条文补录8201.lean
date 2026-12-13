import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第二十三条（节选）　因季节原因不能同时交付使用的，应当报绿化行政主管部门备案，
条件与行为同案核对
-/
def check_b01603cd0151_23 : Rule :=
  ⟨"因季节原因不能同时交付使用", .condition, .duty, "报绿化行政主管部门备案"⟩
theorem rule_b01603cd0151_23 (e : Evidence) :
    review check_b01603cd0151_23 e = present check_b01603cd0151_23.mode ↔ matched check_b01603cd0151_23 e :=
  present_iff check_b01603cd0151_23 e
example : tests check_b01603cd0151_23 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第三十四条（节选）　文物保护单位、文物保护点进行旅游开发的，应当延续原有人文生态及历史环境风貌，
条件与行为同案核对
-/
def check_c88ce677dfa7_34 : Rule :=
  ⟨"文物保护单位、文物保护点进行旅游开发", .condition, .duty, "延续原有人文生态及历史环境风貌"⟩
theorem rule_c88ce677dfa7_34 (e : Evidence) :
    review check_c88ce677dfa7_34 e = present check_c88ce677dfa7_34.mode ↔ matched check_c88ce677dfa7_34 e :=
  present_iff check_c88ce677dfa7_34 e
example : tests check_c88ce677dfa7_34 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
