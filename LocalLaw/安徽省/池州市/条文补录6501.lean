import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第十七条（节选）　部分修改的法规案和废止法规案，审议意见比较一致的，由法制委员会提请主任会议决定，
明示承办与办理环节
-/
def check_1f3ec6511c3a_17 : Rule :=
  ⟨"部分修改的法规案和废止法规案，审议意见比较一致的，", false, .committee, "法制委员会", .submission, "提请主任会议决定"⟩
theorem rule_1f3ec6511c3a_17 (e : Evidence) :
    review check_1f3ec6511c3a_17 e = .matched ↔ confirmed check_1f3ec6511c3a_17 e :=
  matched_iff check_1f3ec6511c3a_17 e
example : tests check_1f3ec6511c3a_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第四十二条（节选）　对查处管辖权有争议的，由市城市管理行政主管部门指定管辖。
明示承办与办理环节
-/
def check_9ddf1a8e5ec8_42 : Rule :=
  ⟨"对查处管辖权有争议的，", false, .department, "市城市管理行政主管部门", .decision, "指定管辖"⟩
theorem rule_9ddf1a8e5ec8_42 (e : Evidence) :
    review check_9ddf1a8e5ec8_42 e = .matched ↔ confirmed check_9ddf1a8e5ec8_42 e :=
  matched_iff check_9ddf1a8e5ec8_42 e
example : tests check_9ddf1a8e5ec8_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
