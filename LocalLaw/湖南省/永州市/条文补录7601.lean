import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文节选
第二十九条（节选）　城市管理主管部门可以委托符合《中华人民共和国行政处罚法》规定条件的公园和广场管理机构，
可选行为及其限定核对
-/
def check_d0707bcd21d7_29 : Rule :=
  ⟨"城市管理主管部门", .option, none, "委托", "符合《中华人民共和国行政处罚法》规定条件的公园和广场管理机构"⟩
theorem rule_d0707bcd21d7_29 (e : Evidence) :
    review check_d0707bcd21d7_29 e = .fulfilled ∨ review check_d0707bcd21d7_29 e = .exercised ∨
      review check_d0707bcd21d7_29 e = .prohibited ↔ occurred check_d0707bcd21d7_29 e :=
  event_iff check_d0707bcd21d7_29 e
example : tests check_d0707bcd21d7_29 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
