import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第三十三条（节选）　建设单位违反约定未将以划拨方式获得土地配建的居民住宅小区幼儿园的校舍、场地及相关建设资料在规定期限内无偿移交的，由教育行政部门作出限期移交决定。
明示承办与办理环节
-/
def check_0515e26b9ec8_33 : Rule :=
  ⟨"建设单位违反约定未将以划拨方式获得土地配建的居民住宅小区幼儿园的校舍、场地及相关建设资料在规定期限内无偿移交的，", false, .department, "教育行政部门", .decision, "作出限期移交决定"⟩
theorem rule_0515e26b9ec8_33 (e : Evidence) :
    review check_0515e26b9ec8_33 e = .matched ↔ confirmed check_0515e26b9ec8_33 e :=
  matched_iff check_0515e26b9ec8_33 e
example : tests check_0515e26b9ec8_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第三十八条（节选）　违反本条例第二十三条第八项规定，养犬人未即时清理犬只排泄的粪便影响环境卫生的，由城市管理部门责令清除；
明示承办与办理环节
-/
def check_f11c667e11e8_38 : Rule :=
  ⟨"违反本条例第二十三条第八项规定，养犬人未即时清理犬只排泄的粪便影响环境卫生的，", false, .department, "城市管理部门", .order, "责令清除"⟩
theorem rule_f11c667e11e8_38 (e : Evidence) :
    review check_f11c667e11e8_38 e = .matched ↔ confirmed check_f11c667e11e8_38 e :=
  matched_iff check_f11c667e11e8_38 e
example : tests check_f11c667e11e8_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第二十八条（节选）　建房人未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行农村自建房屋建设的，由乡（镇）人民政府责令停止建设、限期改正；
明示承办与办理环节
-/
def check_866070201625_28 : Rule :=
  ⟨"建房人未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行农村自建房屋建设的，", false, .government, "乡（镇）人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_866070201625_28 (e : Evidence) :
    review check_866070201625_28 e = .matched ↔ confirmed check_866070201625_28 e :=
  matched_iff check_866070201625_28 e
example : tests check_866070201625_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第二十一条（节选）　修复国家湿地公园应当由其管理机构编制修复方案，
明示承办与办理环节
-/
def check_fab9b548bbe1_21 : Rule :=
  ⟨"修复国家湿地公园应当", false, .agency, "其管理机构", .drafting, "编制修复方案"⟩
theorem rule_fab9b548bbe1_21 (e : Evidence) :
    review check_fab9b548bbe1_21 e = .matched ↔ confirmed check_fab9b548bbe1_21 e :=
  matched_iff check_fab9b548bbe1_21 e
example : tests check_fab9b548bbe1_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
