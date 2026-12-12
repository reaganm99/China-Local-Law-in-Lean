import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第十七条（节选）　跨地区、跨单位的民间纠纷，由相关的人民调解委员会共同调解。
明示承办与办理环节
-/
def check_619a5241e8c3_17 : Rule :=
  ⟨"跨地区、跨单位的民间纠纷，", false, .committee, "相关的人民调解委员会", .response, "共同调解"⟩
theorem rule_619a5241e8c3_17 (e : Evidence) :
    review check_619a5241e8c3_17 e = .matched ↔ confirmed check_619a5241e8c3_17 e :=
  matched_iff check_619a5241e8c3_17 e
example : tests check_619a5241e8c3_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文节选
第十四条（节选）　景区景点门票价格的制定和调整由有权定价的价格主管部门依法核定，
明示承办与办理环节
-/
def check_fbcf66140d21_14 : Rule :=
  ⟨"景区景点门票价格的制定和调整", false, .department, "有权定价的价格主管部门", .decision, "依法核定"⟩
theorem rule_fbcf66140d21_14 (e : Evidence) :
    review check_fbcf66140d21_14 e = .matched ↔ confirmed check_fbcf66140d21_14 e :=
  matched_iff check_fbcf66140d21_14 e
example : tests check_fbcf66140d21_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第三十四条（节选）　推行工资保证金制度的用人单位未按照规定交纳工资保证金的，由劳动保障主管部门责令限期交纳，
明示承办与办理环节
-/
def check_5978dd261ea6_34 : Rule :=
  ⟨"推行工资保证金制度的用人单位未按照规定交纳工资保证金的，", false, .department, "劳动保障主管部门", .order, "责令限期交纳"⟩
theorem rule_5978dd261ea6_34 (e : Evidence) :
    review check_5978dd261ea6_34 e = .matched ↔ confirmed check_5978dd261ea6_34 e :=
  matched_iff check_5978dd261ea6_34 e
example : tests check_5978dd261ea6_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第二十六条（节选）　建设工程施工危害城市公共供水设施的，由城市供水主管部门责令停止危害活动；
明示承办与办理环节
-/
def check_22bbf3183a68_26 : Rule :=
  ⟨"建设工程施工危害城市公共供水设施的，", false, .department, "城市供水主管部门", .order, "责令停止危害活动"⟩
theorem rule_22bbf3183a68_26 (e : Evidence) :
    review check_22bbf3183a68_26 e = .matched ↔ confirmed check_22bbf3183a68_26 e :=
  matched_iff check_22bbf3183a68_26 e
example : tests check_22bbf3183a68_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第十六条（节选）　城市轨道交通建设需要迁移管线、管道及其构筑物的，由所有权人组织实施，
明示承办与办理环节
-/
def check_eb030e4753ed_16 : Rule :=
  ⟨"城市轨道交通建设需要迁移管线、管道及其构筑物的，", false, .organization, "所有权人组织", .operation, "实施"⟩
theorem rule_eb030e4753ed_16 (e : Evidence) :
    review check_eb030e4753ed_16 e = .matched ↔ confirmed check_eb030e4753ed_16 e :=
  matched_iff check_eb030e4753ed_16 e
example : tests check_eb030e4753ed_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵阳市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b
原文节选
第十一条（节选）　有关各类人员应当达到的普通话等级标准，由市人民政府语言文字工作部门公布。
明示承办与办理环节
-/
def check_85adbc4b9672_11 : Rule :=
  ⟨"有关各类人员应当达到的普通话等级标准，", false, .department, "市人民政府语言文字工作部门", .publication, "公布"⟩
theorem rule_85adbc4b9672_11 (e : Evidence) :
    review check_85adbc4b9672_11 e = .matched ↔ confirmed check_85adbc4b9672_11 e :=
  matched_iff check_85adbc4b9672_11 e
example : tests check_85adbc4b9672_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第三十四条（节选）　违反本办法第十七条第一款、第二十一条第三款的规定，将应当火化的遗体土葬，或者将骨灰装棺埋葬、乱埋乱葬的，由民政部门责令当事人限期改正；
明示承办与办理环节
-/
def check_db227fe0cec8_34 : Rule :=
  ⟨"违反本办法第十七条第一款、第二十一条第三款的规定，将应当火化的遗体土葬，或者将骨灰装棺埋葬、乱埋乱葬的，", false, .department, "民政部门", .order, "责令当事人限期改正"⟩
theorem rule_db227fe0cec8_34 (e : Evidence) :
    review check_db227fe0cec8_34 e = .matched ↔ confirmed check_db227fe0cec8_34 e :=
  matched_iff check_db227fe0cec8_34 e
example : tests check_db227fe0cec8_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第二十三条（节选）　阿哈水库流域内已关闭或者废弃的煤窑及其产生的煤矸石、矿坑废水等由所在区县人民政府组织开展治理工作，
明示承办与办理环节
-/
def check_97601d8be6a2_23 : Rule :=
  ⟨"阿哈水库流域内已关闭或者废弃的煤窑及其产生的煤矸石、矿坑废水等", false, .government, "所在区县人民政府", .operation, "组织开展治理工作"⟩
theorem rule_97601d8be6a2_23 (e : Evidence) :
    review check_97601d8be6a2_23 e = .matched ↔ confirmed check_97601d8be6a2_23 e :=
  matched_iff check_97601d8be6a2_23 e
example : tests check_97601d8be6a2_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第四十二条（节选）　古镇管理机构、相关行政部门及工作人员违反本条例规定，不履行保护管理职责或者滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，由有关机关依法处理。
明示承办与办理环节
-/
def check_d95d3177fdf7_42 : Rule :=
  ⟨"古镇管理机构、相关行政部门及工作人员违反本条例规定，不履行保护管理职责或者滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，", false, .body, "有关机关", .response, "依法处理"⟩
theorem rule_d95d3177fdf7_42 (e : Evidence) :
    review check_d95d3177fdf7_42 e = .matched ↔ confirmed check_d95d3177fdf7_42 e :=
  matched_iff check_d95d3177fdf7_42 e
example : tests check_d95d3177fdf7_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
