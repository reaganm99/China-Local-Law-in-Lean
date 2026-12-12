import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第二十四条（节选）　违反本条例第九条规定，建设项目的附属绿化工程竣工后未达到批准的绿地率标准的，由城市绿化行政主管部门责令限期改正；
限期指令核对
-/
def check_0b0dd09056fd_24 : Rule := ⟨"违反本条例第九条规定，建设项目的附属绿化工程竣工后未达到批准的绿地率标准的", "城市绿化行政主管部门", "", .deadline, "改正"⟩
theorem rule_0b0dd09056fd_24 (e : Evidence) :
    review check_0b0dd09056fd_24 e = .matched ↔ matched check_0b0dd09056fd_24 e :=
  matched_iff check_0b0dd09056fd_24 e
example : tests check_0b0dd09056fd_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
原文节选
第十六条（节选）　知道或者应当知道属于本条例禁止生产、销售含磷洗涤用品而为其提供生产经营场所，或者提供运输、保管、仓储等便利的，由市、县（市、区）市场监督管理部门责令停止违法行为，
责令事项核对
-/
def check_52205bd049f5_16 : Rule := ⟨"知道或者应当知道属于本条例禁止生产、销售含磷洗涤用品而为其提供生产经营场所，或者提供运输、保管、仓储等便利的", "市、县（市、区）市场监督管理部门", "", .unmarked, "停止违法行为"⟩
theorem rule_52205bd049f5_16 (e : Evidence) :
    review check_52205bd049f5_16 e = .matched ↔ matched check_52205bd049f5_16 e :=
  matched_iff check_52205bd049f5_16 e
example : tests check_52205bd049f5_16 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
