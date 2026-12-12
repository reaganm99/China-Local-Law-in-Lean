import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第四十四条（节选）　违反本条例第十八条第三款规定，共享交通工具经营者未采取有效措施规范车辆停放，影响市容市貌的，由城市市容和环境卫生行政主管部门责令改正；
责令事项核对
-/
def check_cb7414ef6d48_44 : Rule := ⟨"违反本条例第十八条第三款规定，共享交通工具经营者未采取有效措施规范车辆停放，影响市容市貌的", "城市市容和环境卫生行政主管部门", "", .unmarked, "改正"⟩
theorem rule_cb7414ef6d48_44 (e : Evidence) :
    review check_cb7414ef6d48_44 e = .matched ↔ matched check_cb7414ef6d48_44 e :=
  matched_iff check_cb7414ef6d48_44 e
example : tests check_cb7414ef6d48_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
