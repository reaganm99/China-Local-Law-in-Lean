import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第十九条（节选）　部分修改的法规案和废止法规案，审议意见比较一致的，由法制委员会提请主任会议决定，
明示承办与办理环节
-/
def check_e41234da860d_19 : Rule :=
  ⟨"部分修改的法规案和废止法规案，审议意见比较一致的，", false, .committee, "法制委员会", .submission, "提请主任会议决定"⟩
theorem rule_e41234da860d_19 (e : Evidence) :
    review check_e41234da860d_19 e = .matched ↔ confirmed check_e41234da860d_19 e :=
  matched_iff check_e41234da860d_19 e
example : tests check_e41234da860d_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第三十四条（节选）　对实行联合验收的工程建设项目，由城乡建设主管部门统一受理建设单位申请，
明示承办与办理环节
-/
def check_3c6a2eefc720_34 : Rule :=
  ⟨"对实行联合验收的工程建设项目，", false, .department, "城乡建设主管部门", .operation, "统一受理建设单位申请"⟩
theorem rule_3c6a2eefc720_34 (e : Evidence) :
    review check_3c6a2eefc720_34 e = .matched ↔ confirmed check_3c6a2eefc720_34 e :=
  matched_iff check_3c6a2eefc720_34 e
example : tests check_3c6a2eefc720_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第四十二条（节选）　违反第三十七条规定，在本市市区建成区、县（市）人民政府所在地镇（街道）建成区内饲养家禽家畜，影响市容和环境卫生的，由城管执法部门责令限期处理或者予以没收，
明示承办与办理环节
-/
def check_9747cfaed074_42 : Rule :=
  ⟨"违反第三十七条规定，在本市市区建成区、县（市）人民政府所在地镇（街道）建成区内饲养家禽家畜，影响市容和环境卫生的，", false, .department, "城管执法部门", .order, "责令限期处理或者予以没收"⟩
theorem rule_9747cfaed074_42 (e : Evidence) :
    review check_9747cfaed074_42 e = .matched ↔ confirmed check_9747cfaed074_42 e :=
  matched_iff check_9747cfaed074_42 e
example : tests check_9747cfaed074_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第二十六条（节选）　责任交叉或者责任不明确的城市绿地由城市绿化行政主管部门提出意见，
明示承办与办理环节
-/
def check_a46551985046_26 : Rule :=
  ⟨"责任交叉或者责任不明确的城市绿地", false, .department, "城市绿化行政主管部门", .drafting, "提出意见"⟩
theorem rule_a46551985046_26 (e : Evidence) :
    review check_a46551985046_26 e = .matched ↔ confirmed check_a46551985046_26 e :=
  matched_iff check_a46551985046_26 e
example : tests check_a46551985046_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第四十一条（节选）　有关单位及其工作人员在文明行为促进工作中不依法履行职责或者滥用职权、徇私舞弊、玩忽职守的，由有关机关依法予以处理。
明示承办与办理环节
-/
def check_a05c95beddff_41 : Rule :=
  ⟨"有关单位及其工作人员在文明行为促进工作中不依法履行职责或者滥用职权、徇私舞弊、玩忽职守的，", false, .body, "有关机关", .response, "依法予以处理"⟩
theorem rule_a05c95beddff_41 (e : Evidence) :
    review check_a05c95beddff_41 e = .matched ↔ confirmed check_a05c95beddff_41 e :=
  matched_iff check_a05c95beddff_41 e
example : tests check_a05c95beddff_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
