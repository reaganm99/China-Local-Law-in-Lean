import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第二十一条（节选）　部分修改的法规案和废止法规案，审议意见比较一致的，由法制委员会提请主任会议决定，
明示承办与办理环节
-/
def check_a743fc9b5b9e_21 : Rule :=
  ⟨"部分修改的法规案和废止法规案，审议意见比较一致的，", false, .committee, "法制委员会", .submission, "提请主任会议决定"⟩
theorem rule_a743fc9b5b9e_21 (e : Evidence) :
    review check_a743fc9b5b9e_21 e = .matched ↔ confirmed check_a743fc9b5b9e_21 e :=
  matched_iff check_a743fc9b5b9e_21 e
example : tests check_a743fc9b5b9e_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第二十五条（节选）　国家机关、人民团体、国有企事业单位公务活动用餐违反本条例规定造成浪费的，由有关机关依法予以处理。
明示承办与办理环节
-/
def check_a359bb679691_25 : Rule :=
  ⟨"国家机关、人民团体、国有企事业单位公务活动用餐违反本条例规定造成浪费的，", false, .body, "有关机关", .response, "依法予以处理"⟩
theorem rule_a359bb679691_25 (e : Evidence) :
    review check_a359bb679691_25 e = .matched ↔ confirmed check_a359bb679691_25 e :=
  matched_iff check_a359bb679691_25 e
example : tests check_a359bb679691_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第十条（节选）　经依法批准关闭的采石场，仍需要修复的，由所在地县（区）人民政府负责修复。
明示承办与办理环节
-/
def check_5c8d379578ef_10 : Rule :=
  ⟨"经依法批准关闭的采石场，仍需要修复的，", false, .government, "所在地县（区）人民政府", .operation, "负责修复"⟩
theorem rule_5c8d379578ef_10 (e : Evidence) :
    review check_5c8d379578ef_10 e = .matched ↔ confirmed check_5c8d379578ef_10 e :=
  matched_iff check_5c8d379578ef_10 e
example : tests check_5c8d379578ef_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第十一条（节选）　开采行为人逾期不履行修复义务的，由所在地县（区）人民政府国土资源行政主管部门组织修复。
明示承办与办理环节
-/
def check_5c8d379578ef_11 : Rule :=
  ⟨"开采行为人逾期不履行修复义务的，", false, .department, "所在地县（区）人民政府国土资源行政主管部门", .operation, "组织修复"⟩
theorem rule_5c8d379578ef_11 (e : Evidence) :
    review check_5c8d379578ef_11 e = .matched ↔ confirmed check_5c8d379578ef_11 e :=
  matched_iff check_5c8d379578ef_11 e
example : tests check_5c8d379578ef_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第十二条（节选）　采矿权人、开采行为人灭失或者无法确定开采行为人的采石场，由所在地县（区）人民政府负责修复。
明示承办与办理环节
-/
def check_5c8d379578ef_12 : Rule :=
  ⟨"采矿权人、开采行为人灭失或者无法确定开采行为人的采石场，", false, .government, "所在地县（区）人民政府", .operation, "负责修复"⟩
theorem rule_5c8d379578ef_12 (e : Evidence) :
    review check_5c8d379578ef_12 e = .matched ↔ confirmed check_5c8d379578ef_12 e :=
  matched_iff check_5c8d379578ef_12 e
example : tests check_5c8d379578ef_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第二十二条（节选）　违反本条例第十条第一款、第四款和第十二条规定，负责采石场修复的县（区）人民政府不履行修复义务的，由市人民政府责令限期履行，
明示承办与办理环节
-/
def check_5c8d379578ef_22 : Rule :=
  ⟨"违反本条例第十条第一款、第四款和第十二条规定，负责采石场修复的县（区）人民政府不履行修复义务的，", false, .government, "市人民政府", .order, "责令限期履行"⟩
theorem rule_5c8d379578ef_22 (e : Evidence) :
    review check_5c8d379578ef_22 e = .matched ↔ confirmed check_5c8d379578ef_22 e :=
  matched_iff check_5c8d379578ef_22 e
example : tests check_5c8d379578ef_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
