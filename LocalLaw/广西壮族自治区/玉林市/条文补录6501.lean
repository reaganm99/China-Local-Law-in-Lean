import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第二十六条（节选）　在九洲江干流、支流新建、改建、扩建入河排污口的，应当经过有管辖权的水行政主管部门同意，由环境保护行政主管部门负责对该建设项目的环境影响评价文件进行审批。
明示承办与办理环节
-/
def check_5958eb69a7e1_26 : Rule :=
  ⟨"在九洲江干流、支流新建、改建、扩建入河排污口的，应当经过有管辖权的水行政主管部门同意，", false, .department, "环境保护行政主管部门", .operation, "负责对该建设项目的环境影响评价文件进行审批"⟩
theorem rule_5958eb69a7e1_26 (e : Evidence) :
    review check_5958eb69a7e1_26 e = .matched ↔ confirmed check_5958eb69a7e1_26 e :=
  matched_iff check_5958eb69a7e1_26 e
example : tests check_5958eb69a7e1_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第十一条（节选）　制定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_ff8c0b74d175_11 : Rule :=
  ⟨"制定本市特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_ff8c0b74d175_11 (e : Evidence) :
    review check_ff8c0b74d175_11 e = .matched ↔ confirmed check_ff8c0b74d175_11 e :=
  matched_iff check_ff8c0b74d175_11 e
example : tests check_ff8c0b74d175_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第四十五条（节选）　暂不付表决的法规案，经过修改或者协调，法规草案中的重大问题得到解决的，由主任会议决定提请常务委员会会议表决或者提请常务委员会会议继续审议。
明示承办与办理环节
-/
def check_ff8c0b74d175_45 : Rule :=
  ⟨"暂不付表决的法规案，经过修改或者协调，法规草案中的重大问题得到解决的，", false, .meeting, "主任会议", .decision, "决定提请常务委员会会议表决或者提请常务委员会会议继续审议"⟩
theorem rule_ff8c0b74d175_45 (e : Evidence) :
    review check_ff8c0b74d175_45 e = .matched ↔ confirmed check_ff8c0b74d175_45 e :=
  matched_iff check_ff8c0b74d175_45 e
example : tests check_ff8c0b74d175_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第六十条（节选）　地方性法规需要进一步明确具体含义，或者出现新的情况，需要明确适用依据的，由常务委员会负责解释。
明示承办与办理环节
-/
def check_ff8c0b74d175_60 : Rule :=
  ⟨"地方性法规需要进一步明确具体含义，或者出现新的情况，需要明确适用依据的，", false, .standing, "常务委员会", .response, "负责解释"⟩
theorem rule_ff8c0b74d175_60 (e : Evidence) :
    review check_ff8c0b74d175_60 e = .matched ↔ confirmed check_ff8c0b74d175_60 e :=
  matched_iff check_ff8c0b74d175_60 e
example : tests check_ff8c0b74d175_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
