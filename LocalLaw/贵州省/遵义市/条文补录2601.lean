import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第二十条（节选）　餐饮服务经营者违反本办法第九条规定，未在餐饮服务场所醒目位置张贴或者摆放制止餐饮浪费标识标牌的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_ae4a7c487d4c_20 : Rule := ⟨"餐饮服务经营者违反本办法第九条规定，未在餐饮服务场所醒目位置张贴或者摆放制止餐饮浪费标识标牌的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_ae4a7c487d4c_20 (e : Evidence) :
    review check_ae4a7c487d4c_20 e = .matched ↔ matched check_ae4a7c487d4c_20 e :=
  matched_iff check_ae4a7c487d4c_20 e
example : tests check_ae4a7c487d4c_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
