import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第二十六条（节选）　为配合基本建设或生产建设工程的文物调查、勘探和考古发掘等经费，包括调查、勘探、发掘、整理、鉴定、修复、加固及设备折旧、运输、保管、文物搬迁等费用，以及工人工资、工作人员差旅费，统由建设工程的经营管理单位支付。
明示承办与办理环节
-/
def check_12c9344db151_26 : Rule :=
  ⟨"为配合基本建设或生产建设工程的文物调查、勘探和考古发掘等经费，包括调查、勘探、发掘、整理、鉴定、修复、加固及设备折旧、运输、保管、文物搬迁等费用，以及工人工资、工作人员差旅费，统", false, .unit, "建设工程的经营管理单位", .response, "支付"⟩
theorem rule_12c9344db151_26 (e : Evidence) :
    review check_12c9344db151_26 e = .matched ↔ confirmed check_12c9344db151_26 e :=
  matched_iff check_12c9344db151_26 e
example : tests check_12c9344db151_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第五条（节选）　规定本行政区域特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_16dfab14d359_5 : Rule :=
  ⟨"规定本行政区域特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_16dfab14d359_5 (e : Evidence) :
    review check_16dfab14d359_5 e = .matched ↔ confirmed check_16dfab14d359_5 e :=
  matched_iff check_16dfab14d359_5 e
example : tests check_16dfab14d359_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第十二条（节选）　新建小区首次业主大会会议的筹备经费由建设单位承担，
明示承办与办理环节
-/
def check_f5f9713e0230_12 : Rule :=
  ⟨"新建小区首次业主大会会议的筹备经费", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_f5f9713e0230_12 (e : Evidence) :
    review check_f5f9713e0230_12 e = .matched ↔ confirmed check_f5f9713e0230_12 e :=
  matched_iff check_f5f9713e0230_12 e
example : tests check_f5f9713e0230_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第三十二条（节选）　对单位或者个人因历史文化名城保护而遭受经济损失的，应当给予合理补偿，具体补偿办法由市人民政府制定。
明示承办与办理环节
-/
def check_1729a8f7a203_32 : Rule :=
  ⟨"对单位或者个人因历史文化名城保护而遭受经济损失的，应当给予合理补偿，具体补偿办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_1729a8f7a203_32 (e : Evidence) :
    review check_1729a8f7a203_32 e = .matched ↔ confirmed check_1729a8f7a203_32 e :=
  matched_iff check_1729a8f7a203_32 e
example : tests check_1729a8f7a203_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第四十六条（节选）　历史建筑保护责任人未按照本条例第三十条规定履行保护责任，由所在地人民政府责令其限期履行保护责任，
明示承办与办理环节
-/
def check_1729a8f7a203_46 : Rule :=
  ⟨"历史建筑保护责任人未按照本条例第三十条规定履行保护责任，", false, .government, "所在地人民政府", .order, "责令其限期履行保护责任"⟩
theorem rule_1729a8f7a203_46 (e : Evidence) :
    review check_1729a8f7a203_46 e = .matched ↔ confirmed check_1729a8f7a203_46 e :=
  matched_iff check_1729a8f7a203_46 e
example : tests check_1729a8f7a203_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第八条（节选）　其他镇的总体规划由镇人民政府组织编制，
明示承办与办理环节
-/
def check_a3a759068a4b_8 : Rule :=
  ⟨"其他镇的总体规划", false, .government, "镇人民政府", .operation, "组织编制"⟩
theorem rule_a3a759068a4b_8 (e : Evidence) :
    review check_a3a759068a4b_8 e = .matched ↔ confirmed check_a3a759068a4b_8 e :=
  matched_iff check_a3a759068a4b_8 e
example : tests check_a3a759068a4b_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
