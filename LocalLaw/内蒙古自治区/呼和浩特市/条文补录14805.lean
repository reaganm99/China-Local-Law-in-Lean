import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第十七条（节选）　机关、团体、企业、事业等单位及经营性场所应当加强检查和巡查，
正向行为及其限定核对
-/
def check_fd4f3347fa18_17 : Rule :=
  ⟨"机关、团体、企业、事业等单位及经营性场所", .duty, none, "加强", "检查和巡查"⟩
theorem rule_fd4f3347fa18_17 (e : Evidence) :
    review check_fd4f3347fa18_17 e = .fulfilled ∨ review check_fd4f3347fa18_17 e = .exercised ∨
      review check_fd4f3347fa18_17 e = .prohibited ↔ occurred check_fd4f3347fa18_17 e :=
  event_iff check_fd4f3347fa18_17 e
example : tests check_fd4f3347fa18_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
