import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文节选
第十一条（节选）　每日二十一时三十分至次日七时，禁止在公园和广场内从事打陀螺、歌唱或者播放音乐等干扰周围生活环境的活动。经批准开展的大型公益性活动除外。
禁止事项明示除外核对
-/
def check_d0707bcd21d7_11 : Rule :=
  ⟨"每日二十一时三十分至次日七时，", .ban, "在公园和广场内从事打陀螺、歌唱或者播放音乐等干扰周围生活环境的活动", "经批准开展的大型公益性活动"⟩
theorem rule_d0707bcd21d7_11 (e : Evidence) :
    (review check_d0707bcd21d7_11 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d0707bcd21d7_11.exception = .yes) ∧
    (review check_d0707bcd21d7_11 e = ordinary check_d0707bcd21d7_11.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d0707bcd21d7_11.exception = .no ∧ e.happened check_d0707bcd21d7_11.action = .yes) :=
  ⟨exception_iff check_d0707bcd21d7_11 e, main_iff check_d0707bcd21d7_11 e⟩
example : tests check_d0707bcd21d7_11 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
