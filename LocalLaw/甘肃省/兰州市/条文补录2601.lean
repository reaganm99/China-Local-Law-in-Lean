import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第二十二条（节选）　违反本条例规定，在禁止吸烟场所吸烟的，由相关监管和执法部门责令改正，
责令事项核对
-/
def check_0910a5af7287_22 : Rule := ⟨"违反本条例规定，在禁止吸烟场所吸烟的", "相关监管和执法部门", "", .unmarked, "改正"⟩
theorem rule_0910a5af7287_22 (e : Evidence) :
    review check_0910a5af7287_22 e = .matched ↔ matched check_0910a5af7287_22 e :=
  matched_iff check_0910a5af7287_22 e
example : tests check_0910a5af7287_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第五十四条（节选）　客运出租汽车经营者服务质量信誉考核不合格的，由市、县（区）交通运输主管部门责令限期整改；
限期指令核对
-/
def check_b5f79c8eeb78_54 : Rule := ⟨"客运出租汽车经营者服务质量信誉考核不合格的", "市、县（区）交通运输主管部门", "", .deadline, "整改"⟩
theorem rule_b5f79c8eeb78_54 (e : Evidence) :
    review check_b5f79c8eeb78_54 e = .matched ↔ matched check_b5f79c8eeb78_54 e :=
  matched_iff check_b5f79c8eeb78_54 e
example : tests check_b5f79c8eeb78_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
