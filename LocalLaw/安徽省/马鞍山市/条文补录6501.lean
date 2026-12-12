import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第十九条（节选）　部分修改的法规案和废止法规案，审议意见比较一致的，由法制委员会提请主任会议决定，
明示承办与办理环节
-/
def check_314279e63fed_19 : Rule :=
  ⟨"部分修改的法规案和废止法规案，审议意见比较一致的，", false, .committee, "法制委员会", .submission, "提请主任会议决定"⟩
theorem rule_314279e63fed_19 (e : Evidence) :
    review check_314279e63fed_19 e = .matched ↔ confirmed check_314279e63fed_19 e :=
  matched_iff check_314279e63fed_19 e
example : tests check_314279e63fed_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第五十七条（节选）　县级以上人民政府有关部门在各自职责范围内对养老服务组织申请补助、补贴、奖励情况进行监督检查，对弄虚作假、骗取奖补的，由县级以上人民政府民政部门责令退回，
明示承办与办理环节
-/
def check_9fdd23174186_57 : Rule :=
  ⟨"县级以上人民政府有关部门在各自职责范围内对养老服务组织申请补助、补贴、奖励情况进行监督检查，对弄虚作假、骗取奖补的，", false, .department, "县级以上人民政府民政部门", .order, "责令退回"⟩
theorem rule_9fdd23174186_57 (e : Evidence) :
    review check_9fdd23174186_57 e = .matched ↔ confirmed check_9fdd23174186_57 e :=
  matched_iff check_9fdd23174186_57 e
example : tests check_9fdd23174186_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第十五条（节选）　具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_3c89a3d34a41_15 : Rule :=
  ⟨"具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_3c89a3d34a41_15 (e : Evidence) :
    review check_3c89a3d34a41_15 e = .matched ↔ confirmed check_3c89a3d34a41_15 e :=
  matched_iff check_3c89a3d34a41_15 e
example : tests check_3c89a3d34a41_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第三十八条（节选）　违反本条例第十六条第二款规定，在城市道路或者公共场地喷涂广告的，由城市管理部门责令其纠正违法行为、采取补救措施外，
明示承办与办理环节
-/
def check_7a374cbff06e_38 : Rule :=
  ⟨"违反本条例第十六条第二款规定，在城市道路或者公共场地喷涂广告的，", false, .department, "城市管理部门", .order, "责令其纠正违法行为、采取补救措施外"⟩
theorem rule_7a374cbff06e_38 (e : Evidence) :
    review check_7a374cbff06e_38 e = .matched ↔ confirmed check_7a374cbff06e_38 e :=
  matched_iff check_7a374cbff06e_38 e
example : tests check_7a374cbff06e_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第二十七条（节选）　有关行政管理部门及其工作人员违反本条例规定，在海绵城市建设管理中不履行职责的，由有权机关责令改正；
明示承办与办理环节
-/
def check_b3a2da714978_27 : Rule :=
  ⟨"有关行政管理部门及其工作人员违反本条例规定，在海绵城市建设管理中不履行职责的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_b3a2da714978_27 (e : Evidence) :
    review check_b3a2da714978_27 e = .matched ↔ confirmed check_b3a2da714978_27 e :=
  matched_iff check_b3a2da714978_27 e
example : tests check_b3a2da714978_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第三十条（节选）　公民、法人或者其他组织在申报代表性项目过程中弄虚作假的，由认定机关撤销已认定的代表性项目，
明示承办与办理环节
-/
def check_db93bfc20414_30 : Rule :=
  ⟨"公民、法人或者其他组织在申报代表性项目过程中弄虚作假的，", false, .body, "认定机关", .response, "撤销已认定的代表性项目"⟩
theorem rule_db93bfc20414_30 (e : Evidence) :
    review check_db93bfc20414_30 e = .matched ↔ confirmed check_db93bfc20414_30 e :=
  matched_iff check_db93bfc20414_30 e
example : tests check_db93bfc20414_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第三十一条（节选）　公民、法人或者其他组织在申报传承人的过程中弄虚作假，或者滥用和过度开发代表性项目的，由认定机关撤销对传承人的认定，
明示承办与办理环节
-/
def check_db93bfc20414_31 : Rule :=
  ⟨"公民、法人或者其他组织在申报传承人的过程中弄虚作假，或者滥用和过度开发代表性项目的，", false, .body, "认定机关", .response, "撤销对传承人的认定"⟩
theorem rule_db93bfc20414_31 (e : Evidence) :
    review check_db93bfc20414_31 e = .matched ↔ confirmed check_db93bfc20414_31 e :=
  matched_iff check_db93bfc20414_31 e
example : tests check_db93bfc20414_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
