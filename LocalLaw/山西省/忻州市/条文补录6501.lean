import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第五十五条（节选）　常务委员会制定和修改的地方性法规及其法规解释，通过的决议、决定、人事任免事项，关于市人民代表大会代表选举、补选、辞职、罢免等事项，由常务委员会发布公告予以公布，
明示承办与办理环节
-/
def check_8c9aadab148a_55 : Rule :=
  ⟨"常务委员会制定和修改的地方性法规及其法规解释，通过的决议、决定、人事任免事项，关于市人民代表大会代表选举、补选、辞职、罢免等事项，", false, .standing, "常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_8c9aadab148a_55 (e : Evidence) :
    review check_8c9aadab148a_55 e = .matched ↔ confirmed check_8c9aadab148a_55 e :=
  matched_iff check_8c9aadab148a_55 e
example : tests check_8c9aadab148a_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第七条（节选）　代表大会会议由常务委员会召集。
明示承办与办理环节
-/
def check_7984eee300de_7 : Rule :=
  ⟨"代表大会会议", false, .standing, "常务委员会", .operation, "召集"⟩
theorem rule_7984eee300de_7 (e : Evidence) :
    review check_7984eee300de_7 e = .matched ↔ confirmed check_7984eee300de_7 e :=
  matched_iff check_7984eee300de_7 e
example : tests check_7984eee300de_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第十三条（节选）　预备会议由常务委员会主持。
明示承办与办理环节
-/
def check_7984eee300de_13 : Rule :=
  ⟨"预备会议", false, .standing, "常务委员会", .operation, "主持"⟩
theorem rule_7984eee300de_13 (e : Evidence) :
    review check_7984eee300de_13 e = .matched ↔ confirmed check_7984eee300de_13 e :=
  matched_iff check_7984eee300de_13 e
example : tests check_7984eee300de_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第四十二条（节选）　如果提名的候选人人数符合选举办法规定的差额数，由主席团提交代表酝酿、讨论后进行选举。
明示承办与办理环节
-/
def check_7984eee300de_42 : Rule :=
  ⟨"如果提名的候选人人数符合选举办法规定的差额数，", false, .presidium, "主席团", .submission, "提交代表酝酿、讨论后进行选举"⟩
theorem rule_7984eee300de_42 (e : Evidence) :
    review check_7984eee300de_42 e = .matched ↔ confirmed check_7984eee300de_42 e :=
  matched_iff check_7984eee300de_42 e
example : tests check_7984eee300de_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第四十七条（节选）　选举结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_7984eee300de_47 : Rule :=
  ⟨"选举结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_7984eee300de_47 (e : Evidence) :
    review check_7984eee300de_47 e = .matched ↔ confirmed check_7984eee300de_47 e :=
  matched_iff check_7984eee300de_47 e
example : tests check_7984eee300de_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第六十七条（节选）　表决结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_7984eee300de_67 : Rule :=
  ⟨"表决结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_7984eee300de_67 (e : Evidence) :
    review check_7984eee300de_67 e = .matched ↔ confirmed check_7984eee300de_67 e :=
  matched_iff check_7984eee300de_67 e
example : tests check_7984eee300de_67 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文节选
第十条（节选）　未核定公布为文物保护单位的不可移动文物应当由五台县文物主管部门登记公布，
明示承办与办理环节
-/
def check_77e73790b1e4_10 : Rule :=
  ⟨"未核定公布为文物保护单位的不可移动文物应当", false, .department, "五台县文物主管部门", .operation, "登记公布"⟩
theorem rule_77e73790b1e4_10 (e : Evidence) :
    review check_77e73790b1e4_10 e = .matched ↔ confirmed check_77e73790b1e4_10 e :=
  matched_iff check_77e73790b1e4_10 e
example : tests check_77e73790b1e4_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第十四条（节选）　立法规划和年度立法计划由主任会议通过，
明示承办与办理环节
-/
def check_d7404f1a78c8_14 : Rule :=
  ⟨"立法规划和年度立法计划", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_d7404f1a78c8_14 (e : Evidence) :
    review check_d7404f1a78c8_14 e = .matched ↔ confirmed check_d7404f1a78c8_14 e :=
  matched_iff check_d7404f1a78c8_14 e
example : tests check_d7404f1a78c8_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第二十条（节选）　本条例施行之前购买的不符合国家标准的电动车实行过渡期管理，具体办法由市人民政府相关部门制定。
明示承办与办理环节
-/
def check_b9a31a5a3abc_20 : Rule :=
  ⟨"本条例施行之前购买的不符合国家标准的电动车实行过渡期管理，具体办法", false, .department, "市人民政府相关部门", .drafting, "制定"⟩
theorem rule_b9a31a5a3abc_20 (e : Evidence) :
    review check_b9a31a5a3abc_20 e = .matched ↔ confirmed check_b9a31a5a3abc_20 e :=
  matched_iff check_b9a31a5a3abc_20 e
example : tests check_b9a31a5a3abc_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
