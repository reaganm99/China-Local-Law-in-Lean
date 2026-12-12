import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第三十二条（节选）　未按照规定进行备案的，由城市管理主管部门责令限期改正；
限期指令核对
-/
def check_526414e6e088_32 : Rule := ⟨"未按照规定进行备案的", "城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_526414e6e088_32 (e : Evidence) :
    review check_526414e6e088_32 e = .matched ↔ matched check_526414e6e088_32 e :=
  matched_iff check_526414e6e088_32 e
example : tests check_526414e6e088_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第二十七条（节选）　违反本条例第七条、第九条、第十一条规定，对依法应当编制商业网点专项规划而未组织编制，或者未按法定程序编制、审批、变更商业网点专项规划的，由本级人民政府责令改正，
责令事项核对
-/
def check_0b16ab7dc0c1_27 : Rule := ⟨"违反本条例第七条、第九条、第十一条规定，对依法应当编制商业网点专项规划而未组织编制，或者未按法定程序编制、审批、变更商业网点专项规划的", "本级人民政府", "", .unmarked, "改正"⟩
theorem rule_0b16ab7dc0c1_27 (e : Evidence) :
    review check_0b16ab7dc0c1_27 e = .matched ↔ matched check_0b16ab7dc0c1_27 e :=
  matched_iff check_0b16ab7dc0c1_27 e
example : tests check_0b16ab7dc0c1_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第三十三条（节选）　违反本条例第二十一条第二款、第二十二条第二款、第二十四条规定的，由相应的文物行政主管部门责令限期改正。
限期指令核对
-/
def check_50efdab57984_33 : Rule := ⟨"违反本条例第二十一条第二款、第二十二条第二款、第二十四条规定的", "相应的文物行政主管部门", "", .deadline, "改正"⟩
theorem rule_50efdab57984_33 (e : Evidence) :
    review check_50efdab57984_33 e = .matched ↔ matched check_50efdab57984_33 e :=
  matched_iff check_50efdab57984_33 e
example : tests check_50efdab57984_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
