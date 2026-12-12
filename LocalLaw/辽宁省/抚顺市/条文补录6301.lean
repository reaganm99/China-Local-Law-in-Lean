import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第十一条（节选）　新建建筑应当按照规定安装供热计量和室温调控装置。
明示办理依据核对
-/
def check_8169b94bbb00_11 : Rule :=
  ⟨"新建建筑应当", false, "按照规定", "安装供热计量和室温调控装置", .rules, false⟩
theorem rule_8169b94bbb00_11 (e : Evidence) :
    review check_8169b94bbb00_11 e = .met ↔ observed check_8169b94bbb00_11 e :=
  met_iff check_8169b94bbb00_11 e
example : tests check_8169b94bbb00_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第二十九条（节选）　冰雪应当按照规定堆放，
明示办理依据核对
-/
def check_06e405dce61d_29 : Rule :=
  ⟨"冰雪应当", false, "按照规定", "堆放", .rules, false⟩
theorem rule_06e405dce61d_29 (e : Evidence) :
    review check_06e405dce61d_29 e = .met ↔ observed check_06e405dce61d_29 e :=
  met_iff check_06e405dce61d_29 e
example : tests check_06e405dce61d_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
