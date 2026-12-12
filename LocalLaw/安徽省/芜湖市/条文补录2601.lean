import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第三十二条（节选）　违反本条例第十八条第一款规定，携带犬只乘坐公共交通工具的，由城市管理部门责令改正，
责令事项核对
-/
def check_4442d830991b_32 : Rule := ⟨"违反本条例第十八条第一款规定，携带犬只乘坐公共交通工具的", "城市管理部门", "", .unmarked, "改正"⟩
theorem rule_4442d830991b_32 (e : Evidence) :
    review check_4442d830991b_32 e = .matched ↔ matched check_4442d830991b_32 e :=
  matched_iff check_4442d830991b_32 e
example : tests check_4442d830991b_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第二十九条（节选）　电梯使用单位违反本条例第十四条第一款第一项、第二项规定，未保持电梯紧急报警装置有效应答，或者未将应急救援电话号码置于易为乘客注意的电梯显著位置并保持完好的，由负责特种设备安全监管执法的机构责令限期改正；
限期指令核对
-/
def check_6ff06faa899d_29 : Rule := ⟨"电梯使用单位违反本条例第十四条第一款第一项、第二项规定，未保持电梯紧急报警装置有效应答，或者未将应急救援电话号码置于易为乘客注意的电梯显著位置并保持完好的", "负责特种设备安全监管执法的机构", "", .deadline, "改正"⟩
theorem rule_6ff06faa899d_29 (e : Evidence) :
    review check_6ff06faa899d_29 e = .matched ↔ matched check_6ff06faa899d_29 e :=
  matched_iff check_6ff06faa899d_29 e
example : tests check_6ff06faa899d_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
