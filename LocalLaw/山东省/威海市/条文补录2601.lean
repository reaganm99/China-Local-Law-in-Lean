import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第五十二条（节选）　违反本条例第二十九条规定，造成林木毁坏的，由林业部门责令停止违法行为，
责令事项核对
-/
def check_aa6d0d64f364_52 : Rule := ⟨"违反本条例第二十九条规定，造成林木毁坏的", "林业部门", "", .unmarked, "停止违法行为"⟩
theorem rule_aa6d0d64f364_52 (e : Evidence) :
    review check_aa6d0d64f364_52 e = .matched ↔ matched check_aa6d0d64f364_52 e :=
  matched_iff check_aa6d0d64f364_52 e
example : tests check_aa6d0d64f364_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第三十九条（节选）　违反本条例规定，将报废气瓶（包括气瓶附件）修理、翻新后销售的，由市场监督管理主管部门责令改正，
责令事项核对
-/
def check_1dd54055c470_39 : Rule := ⟨"违反本条例规定，将报废气瓶（包括气瓶附件）修理、翻新后销售的", "市场监督管理主管部门", "", .unmarked, "改正"⟩
theorem rule_1dd54055c470_39 (e : Evidence) :
    review check_1dd54055c470_39 e = .matched ↔ matched check_1dd54055c470_39 e :=
  matched_iff check_1dd54055c470_39 e
example : tests check_1dd54055c470_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
