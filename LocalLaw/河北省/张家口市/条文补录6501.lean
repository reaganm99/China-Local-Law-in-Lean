import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第二十五条（节选）　张家口堡日常保护管理工作由所属街道办事处负责。
明示承办与办理环节
-/
def check_31bb5a12b321_25 : Rule :=
  ⟨"张家口堡日常保护管理工作", false, .office, "所属街道办事处", .operation, "负责"⟩
theorem rule_31bb5a12b321_25 (e : Evidence) :
    review check_31bb5a12b321_25 e = .matched ↔ confirmed check_31bb5a12b321_25 e :=
  matched_iff check_31bb5a12b321_25 e
example : tests check_31bb5a12b321_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第二十七条（节选）　违反本条例规定,取用地下水的单位和个人未如实向县级人民政府水行政主管部门提供取水、用水、排水、节水等方面的信息资料，由县级水行政主管部门责令限期改正，
明示承办与办理环节
-/
def check_cbef9b900c60_27 : Rule :=
  ⟨"违反本条例规定,取用地下水的单位和个人未如实向县级人民政府水行政主管部门提供取水、用水、排水、节水等方面的信息资料，", false, .department, "县级水行政主管部门", .order, "责令限期改正"⟩
theorem rule_cbef9b900c60_27 (e : Evidence) :
    review check_cbef9b900c60_27 e = .matched ↔ confirmed check_cbef9b900c60_27 e :=
  matched_iff check_cbef9b900c60_27 e
example : tests check_cbef9b900c60_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第三十三条（节选）　违反本条例规定，擅自在城市绿地内搭建建筑物、构筑物的，由县级以上人民政府城市管理综合行政执法部门责令停止违法建设，
明示承办与办理环节
-/
def check_61063d1d4b35_33 : Rule :=
  ⟨"违反本条例规定，擅自在城市绿地内搭建建筑物、构筑物的，", false, .department, "县级以上人民政府城市管理综合行政执法部门", .order, "责令停止违法建设"⟩
theorem rule_61063d1d4b35_33 (e : Evidence) :
    review check_61063d1d4b35_33 e = .matched ↔ confirmed check_61063d1d4b35_33 e :=
  matched_iff check_61063d1d4b35_33 e
example : tests check_61063d1d4b35_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第十八条（节选）　违反本条例第十条和第十一条规定的，由有关主管部门责令限期改正或者采取补救措施。
明示承办与办理环节
-/
def check_6d97ed1f1c34_18 : Rule :=
  ⟨"违反本条例第十条和第十一条规定的，", false, .department, "有关主管部门", .order, "责令限期改正或者采取补救措施"⟩
theorem rule_6d97ed1f1c34_18 (e : Evidence) :
    review check_6d97ed1f1c34_18 e = .matched ↔ confirmed check_6d97ed1f1c34_18 e :=
  matched_iff check_6d97ed1f1c34_18 e
example : tests check_6d97ed1f1c34_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第六十九条（节选）　违反本条例第五十七条规定，物业服务人挪用、侵占公共收益的，由县级住房和城乡建设主管部门责令退还，
明示承办与办理环节
-/
def check_499e39475d2a_69 : Rule :=
  ⟨"违反本条例第五十七条规定，物业服务人挪用、侵占公共收益的，", false, .department, "县级住房和城乡建设主管部门", .order, "责令退还"⟩
theorem rule_499e39475d2a_69 (e : Evidence) :
    review check_499e39475d2a_69 e = .matched ↔ confirmed check_499e39475d2a_69 e :=
  matched_iff check_499e39475d2a_69 e
example : tests check_499e39475d2a_69 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第二十一条（节选）　文物保护单位的修缮、迁移、重建，应当由取得文物保护工程资质证书的单位承担。
明示承办与办理环节
-/
def check_87f7cfd59687_21 : Rule :=
  ⟨"文物保护单位的修缮、迁移、重建，应当", false, .unit, "取得文物保护工程资质证书的单位", .operation, "承担"⟩
theorem rule_87f7cfd59687_21 (e : Evidence) :
    review check_87f7cfd59687_21 e = .matched ↔ confirmed check_87f7cfd59687_21 e :=
  matched_iff check_87f7cfd59687_21 e
example : tests check_87f7cfd59687_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
