import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第三十七条（节选）　违反本条例第十八条第八项规定，在历史建筑上刻划、涂污的，由城市管理部门责令恢复原状或者采取其他补救措施，
明示承办与办理环节
-/
def check_58af7047817d_37 : Rule :=
  ⟨"违反本条例第十八条第八项规定，在历史建筑上刻划、涂污的，", false, .department, "城市管理部门", .order, "责令恢复原状或者采取其他补救措施"⟩
theorem rule_58af7047817d_37 (e : Evidence) :
    review check_58af7047817d_37 e = .matched ↔ confirmed check_58af7047817d_37 e :=
  matched_iff check_58af7047817d_37 e
example : tests check_58af7047817d_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文节选
第十九条（节选）　部分修改的法规案和废止法规案，审议意见比较一致的，由法制委员会提请主任会议决定，
明示承办与办理环节
-/
def check_e7a6107746f6_19 : Rule :=
  ⟨"部分修改的法规案和废止法规案，审议意见比较一致的，", false, .committee, "法制委员会", .submission, "提请主任会议决定"⟩
theorem rule_e7a6107746f6_19 (e : Evidence) :
    review check_e7a6107746f6_19 e = .matched ↔ confirmed check_e7a6107746f6_19 e :=
  matched_iff check_e7a6107746f6_19 e
example : tests check_e7a6107746f6_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第三十七条（节选）　违反本条例第二十九条第一款规定，饲养家禽家畜影响市容和环境卫生的，由城市管理行政主管部门责令其限期处理或者予以没收，
明示承办与办理环节
-/
def check_ba2e2f132241_37 : Rule :=
  ⟨"违反本条例第二十九条第一款规定，饲养家禽家畜影响市容和环境卫生的，", false, .department, "城市管理行政主管部门", .order, "责令其限期处理或者予以没收"⟩
theorem rule_ba2e2f132241_37 (e : Evidence) :
    review check_ba2e2f132241_37 e = .matched ↔ confirmed check_ba2e2f132241_37 e :=
  matched_iff check_ba2e2f132241_37 e
example : tests check_ba2e2f132241_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第十七条（节选）　违法行为人因被宣告破产等原因丧失修复能力的，由县级以上人民政府组织实施修复。
明示承办与办理环节
-/
def check_3268dfc660fc_17 : Rule :=
  ⟨"违法行为人因被宣告破产等原因丧失修复能力的，", false, .government, "县级以上人民政府", .operation, "组织实施修复"⟩
theorem rule_3268dfc660fc_17 (e : Evidence) :
    review check_3268dfc660fc_17 e = .matched ↔ confirmed check_3268dfc660fc_17 e :=
  matched_iff check_3268dfc660fc_17 e
example : tests check_3268dfc660fc_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
