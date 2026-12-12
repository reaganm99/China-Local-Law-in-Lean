import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第四十条（节选）　丢弃犬尸的，由城市管理部门责令改正，
责令事项核对
-/
def check_12861f829f4b_40 : Rule := ⟨"丢弃犬尸的", "城市管理部门", "", .unmarked, "改正"⟩
theorem rule_12861f829f4b_40 (e : Evidence) :
    review check_12861f829f4b_40 e = .matched ↔ matched check_12861f829f4b_40 e :=
  matched_iff check_12861f829f4b_40 e
example : tests check_12861f829f4b_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第四十五条（节选）　违反本条例第三十一条第二款规定，电梯检验、检测机构在完成现场检验、检测后未当场出具是否允许电梯继续使用的检验、检测意见的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_3c3275fb22f5_45 : Rule := ⟨"违反本条例第三十一条第二款规定，电梯检验、检测机构在完成现场检验、检测后未当场出具是否允许电梯继续使用的检验、检测意见的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_3c3275fb22f5_45 (e : Evidence) :
    review check_3c3275fb22f5_45 e = .matched ↔ matched check_3c3275fb22f5_45 e :=
  matched_iff check_3c3275fb22f5_45 e
example : tests check_3c3275fb22f5_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
