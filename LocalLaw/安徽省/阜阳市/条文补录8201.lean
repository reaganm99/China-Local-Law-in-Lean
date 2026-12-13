import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第八条（节选）　城管执法部门的执法人员在执行公务时，应当着装规范、佩戴标志，
参照事件与行动次序核对
-/
def check_9747cfaed074_8 : Rule :=
  ⟨"城管执法部门的执法人员在执行公务", .during, .duty, "着装规范、佩戴标志"⟩
theorem rule_9747cfaed074_8 (e : Evidence) :
    review check_9747cfaed074_8 e = present check_9747cfaed074_8.mode ↔ matched check_9747cfaed074_8 e :=
  present_iff check_9747cfaed074_8 e
example : tests check_9747cfaed074_8 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《阜阳市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f6f03911ebe
原文节选
第三条（节选）　餐饮服务从业人员从事切菜、配菜、烹饪、制作、传菜、用餐服务等直接接触入口食品的工作时，应当佩戴清洁的口罩，
参照事件与行动次序核对
-/
def check_b8af5bcee49b_3 : Rule :=
  ⟨"餐饮服务从业人员从事切菜、配菜、烹饪、制作、传菜、用餐服务等直接接触入口食品的工作", .during, .duty, "佩戴清洁的口罩"⟩
theorem rule_b8af5bcee49b_3 (e : Evidence) :
    review check_b8af5bcee49b_3 e = present check_b8af5bcee49b_3.mode ↔ matched check_b8af5bcee49b_3 e :=
  present_iff check_b8af5bcee49b_3 e
example : tests check_b8af5bcee49b_3 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
