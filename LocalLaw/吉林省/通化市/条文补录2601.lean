import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第七十一条（节选）　违反本条例第四十二条第三款规定，物业服务人将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人的，由县级人民政府物业主管部门责令限期改正，
限期指令核对
-/
def check_60b93c32470a_71 : Rule := ⟨"违反本条例第四十二条第三款规定，物业服务人将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人的", "县级人民政府物业主管部门", "", .deadline, "改正"⟩
theorem rule_60b93c32470a_71 (e : Evidence) :
    review check_60b93c32470a_71 e = .matched ↔ matched check_60b93c32470a_71 e :=
  matched_iff check_60b93c32470a_71 e
example : tests check_60b93c32470a_71 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第四十一条（节选）　对依法应当编制城乡规划而未编制，或者未按法定程序编制、审批、修改城乡规划的，由上级人民政府责令改正，
责令事项核对
-/
def check_b6e1b55a61ba_41 : Rule := ⟨"对依法应当编制城乡规划而未编制，或者未按法定程序编制、审批、修改城乡规划的", "上级人民政府", "", .unmarked, "改正"⟩
theorem rule_b6e1b55a61ba_41 (e : Evidence) :
    review check_b6e1b55a61ba_41 e = .matched ↔ matched check_b6e1b55a61ba_41 e :=
  matched_iff check_b6e1b55a61ba_41 e
example : tests check_b6e1b55a61ba_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第四十四条（节选）　在市、镇规划区内，未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，由县级以上人民政府城乡规划主管部门责令停止建设。
责令事项核对
-/
def check_b6e1b55a61ba_44 : Rule := ⟨"在市、镇规划区内，未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的", "县级以上人民政府城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_b6e1b55a61ba_44 (e : Evidence) :
    review check_b6e1b55a61ba_44 e = .matched ↔ matched check_b6e1b55a61ba_44 e :=
  matched_iff check_b6e1b55a61ba_44 e
example : tests check_b6e1b55a61ba_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第四十五条（节选）　在乡、村庄规划区内未取得乡村建设规划许可证或者未按照乡村建设规划许可证规定进行建设的，由乡、镇人民政府责令停止建设，
责令事项核对
-/
def check_b6e1b55a61ba_45 : Rule := ⟨"在乡、村庄规划区内未取得乡村建设规划许可证或者未按照乡村建设规划许可证规定进行建设的", "乡、镇人民政府", "", .unmarked, "停止建设"⟩
theorem rule_b6e1b55a61ba_45 (e : Evidence) :
    review check_b6e1b55a61ba_45 e = .matched ↔ matched check_b6e1b55a61ba_45 e :=
  matched_iff check_b6e1b55a61ba_45 e
example : tests check_b6e1b55a61ba_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
