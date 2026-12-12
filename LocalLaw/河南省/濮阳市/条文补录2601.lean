import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第三十六条（节选）　违反本条例第二十九条第二款规定的，由本级人民政府确定的有关执法部门责令限期改正；
限期指令核对
-/
def check_27540e950a77_36 : Rule := ⟨"违反本条例第二十九条第二款规定的", "本级人民政府确定的有关执法部门", "", .deadline, "改正"⟩
theorem rule_27540e950a77_36 (e : Evidence) :
    review check_27540e950a77_36 e = .matched ↔ matched check_27540e950a77_36 e :=
  matched_iff check_27540e950a77_36 e
example : tests check_27540e950a77_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第二十九条（节选）　村民委员会不履行本条例规定职责的，由乡（镇）人民政府责令改正。
责令事项核对
-/
def check_409e03e541f8_29 : Rule := ⟨"村民委员会不履行本条例规定职责的", "乡（镇）人民政府", "", .unmarked, "改正"⟩
theorem rule_409e03e541f8_29 (e : Evidence) :
    review check_409e03e541f8_29 e = .matched ↔ matched check_409e03e541f8_29 e :=
  matched_iff check_409e03e541f8_29 e
example : tests check_409e03e541f8_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第十二条（节选）　违反本条例第九条第二款规定，在禁煤区内销售散煤的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_e4025a4eb01d_12 : Rule := ⟨"违反本条例第九条第二款规定，在禁煤区内销售散煤的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_e4025a4eb01d_12 (e : Evidence) :
    review check_e4025a4eb01d_12 e = .matched ↔ matched check_e4025a4eb01d_12 e :=
  matched_iff check_e4025a4eb01d_12 e
example : tests check_e4025a4eb01d_12 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
