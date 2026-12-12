import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文节选
第十九条（节选）　部分修改的法规案和废止法规案，审议意见比较一致的，由法制委员会提请主任会议决定，
明示承办与办理环节
-/
def check_abaac634bcf3_19 : Rule :=
  ⟨"部分修改的法规案和废止法规案，审议意见比较一致的，", false, .committee, "法制委员会", .submission, "提请主任会议决定"⟩
theorem rule_abaac634bcf3_19 (e : Evidence) :
    review check_abaac634bcf3_19 e = .matched ↔ confirmed check_abaac634bcf3_19 e :=
  matched_iff check_abaac634bcf3_19 e
example : tests check_abaac634bcf3_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第三十五条（节选）　违反本条例第二十四条第一款规定，停放非机动车妨碍其他车辆和行人通行的，由城市管理部门责令改正，
明示承办与办理环节
-/
def check_f4b7ae0af577_35 : Rule :=
  ⟨"违反本条例第二十四条第一款规定，停放非机动车妨碍其他车辆和行人通行的，", false, .department, "城市管理部门", .order, "责令改正"⟩
theorem rule_f4b7ae0af577_35 (e : Evidence) :
    review check_f4b7ae0af577_35 e = .matched ↔ confirmed check_f4b7ae0af577_35 e :=
  matched_iff check_f4b7ae0af577_35 e
example : tests check_f4b7ae0af577_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第十二条（节选）　对长期从事芜湖铁画制作且技艺精湛、成就显著的人员，由芜湖铁画行业促进机构组织评审，
明示承办与办理环节
-/
def check_6c5f913967a1_12 : Rule :=
  ⟨"对长期从事芜湖铁画制作且技艺精湛、成就显著的人员，", false, .agency, "芜湖铁画行业促进机构", .operation, "组织评审"⟩
theorem rule_6c5f913967a1_12 (e : Evidence) :
    review check_6c5f913967a1_12 e = .matched ↔ confirmed check_6c5f913967a1_12 e :=
  matched_iff check_6c5f913967a1_12 e
example : tests check_6c5f913967a1_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第三十四条（节选）　芜湖铁画制作人员在申报市级或者县级芜湖铁画锻制技艺代表性传承人过程中弄虚作假的，由认定机关撤销对代表性传承人的认定，
明示承办与办理环节
-/
def check_6c5f913967a1_34 : Rule :=
  ⟨"芜湖铁画制作人员在申报市级或者县级芜湖铁画锻制技艺代表性传承人过程中弄虚作假的，", false, .body, "认定机关", .response, "撤销对代表性传承人的认定"⟩
theorem rule_6c5f913967a1_34 (e : Evidence) :
    review check_6c5f913967a1_34 e = .matched ↔ confirmed check_6c5f913967a1_34 e :=
  matched_iff check_6c5f913967a1_34 e
example : tests check_6c5f913967a1_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
