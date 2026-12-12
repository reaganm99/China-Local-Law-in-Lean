import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文节选
第二十二条（节选）　村（居）民委员会未按照本办法规定履行协助、劝阻、监督、巡查等工作职责的，由乡（镇）人民政府责令改正。
责令事项核对
-/
def check_56c02e8356cb_22 : Rule := ⟨"村（居）民委员会未按照本办法规定履行协助、劝阻、监督、巡查等工作职责的", "乡（镇）人民政府", "", .unmarked, "改正"⟩
theorem rule_56c02e8356cb_22 (e : Evidence) :
    review check_56c02e8356cb_22 e = .matched ↔ matched check_56c02e8356cb_22 e :=
  matched_iff check_56c02e8356cb_22 e
example : tests check_56c02e8356cb_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第三十二条（节选）　村民委员会未按照本条例规定履行协助、劝阻、监督、巡查等工作职责的，由乡（镇）人民政府责令改正。
责令事项核对
-/
def check_ff5879871bbb_32 : Rule := ⟨"村民委员会未按照本条例规定履行协助、劝阻、监督、巡查等工作职责的", "乡（镇）人民政府", "", .unmarked, "改正"⟩
theorem rule_ff5879871bbb_32 (e : Evidence) :
    review check_ff5879871bbb_32 e = .matched ↔ matched check_ff5879871bbb_32 e :=
  matched_iff check_ff5879871bbb_32 e
example : tests check_ff5879871bbb_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
