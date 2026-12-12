import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第二十九条（节选）　市人民代表大会通过的经济特区法规由主席团发布公告予以公布。
明示承办与办理环节
-/
def check_1da5582e4105_29 : Rule :=
  ⟨"市人民代表大会通过的经济特区法规", false, .presidium, "主席团", .publication, "发布公告予以公布"⟩
theorem rule_1da5582e4105_29 (e : Evidence) :
    review check_1da5582e4105_29 e = .matched ↔ confirmed check_1da5582e4105_29 e :=
  matched_iff check_1da5582e4105_29 e
example : tests check_1da5582e4105_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第二十八条（节选）　本条例的具体应用问题由厦门市人民政府负责解释。
明示承办与办理环节
-/
def check_3e68379f5f17_28 : Rule :=
  ⟨"本条例的具体应用问题", false, .government, "厦门市人民政府", .response, "负责解释"⟩
theorem rule_3e68379f5f17_28 (e : Evidence) :
    review check_3e68379f5f17_28 e = .matched ↔ confirmed check_3e68379f5f17_28 e :=
  matched_iff check_3e68379f5f17_28 e
example : tests check_3e68379f5f17_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第二十八条（节选）　受赠单位未按照规定办理备案和确认手续的，由侨务行政主管部门责令限期补办；
明示承办与办理环节
-/
def check_0d49b7259674_28 : Rule :=
  ⟨"受赠单位未按照规定办理备案和确认手续的，", false, .department, "侨务行政主管部门", .order, "责令限期补办"⟩
theorem rule_0d49b7259674_28 (e : Evidence) :
    review check_0d49b7259674_28 e = .matched ↔ confirmed check_0d49b7259674_28 e :=
  matched_iff check_0d49b7259674_28 e
example : tests check_0d49b7259674_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第三十三条（节选）　本条例的具体应用问题由厦门市人民政府负责解释。
明示承办与办理环节
-/
def check_0d49b7259674_33 : Rule :=
  ⟨"本条例的具体应用问题", false, .government, "厦门市人民政府", .response, "负责解释"⟩
theorem rule_0d49b7259674_33 (e : Evidence) :
    review check_0d49b7259674_33 e = .matched ↔ confirmed check_0d49b7259674_33 e :=
  matched_iff check_0d49b7259674_33 e
example : tests check_0d49b7259674_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第十一条（节选）　控制性详细规划由市城乡规划主管部门组织编制，
明示承办与办理环节
-/
def check_480b70ef33e5_11 : Rule :=
  ⟨"控制性详细规划", false, .department, "市城乡规划主管部门", .operation, "组织编制"⟩
theorem rule_480b70ef33e5_11 (e : Evidence) :
    review check_480b70ef33e5_11 e = .matched ↔ confirmed check_480b70ef33e5_11 e :=
  matched_iff check_480b70ef33e5_11 e
example : tests check_480b70ef33e5_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第五十七条（节选）　违反本条例规定，未取得建设工程规划许可证或者乡村建设规划许可证进行建设的，由城市管理行政执法部门责令停止建设，
明示承办与办理环节
-/
def check_480b70ef33e5_57 : Rule :=
  ⟨"违反本条例规定，未取得建设工程规划许可证或者乡村建设规划许可证进行建设的，", false, .department, "城市管理行政执法部门", .order, "责令停止建设"⟩
theorem rule_480b70ef33e5_57 (e : Evidence) :
    review check_480b70ef33e5_57 e = .matched ↔ confirmed check_480b70ef33e5_57 e :=
  matched_iff check_480b70ef33e5_57 e
example : tests check_480b70ef33e5_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第五十三条（节选）　凡不符合城市容貌标准、环境卫生标准的建筑物、构筑物和设施，由城市管理行政执法部门责令限期改造或者拆除；
明示承办与办理环节
-/
def check_d60bbb56fa37_53 : Rule :=
  ⟨"凡不符合城市容貌标准、环境卫生标准的建筑物、构筑物和设施，", false, .department, "城市管理行政执法部门", .order, "责令限期改造或者拆除"⟩
theorem rule_d60bbb56fa37_53 (e : Evidence) :
    review check_d60bbb56fa37_53 e = .matched ↔ confirmed check_d60bbb56fa37_53 e :=
  matched_iff check_d60bbb56fa37_53 e
example : tests check_d60bbb56fa37_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第五十四条（节选）　本条例规定的行政处罚由城市管理行政执法部门实施。
明示承办与办理环节
-/
def check_d60bbb56fa37_54 : Rule :=
  ⟨"本条例规定的行政处罚", false, .department, "城市管理行政执法部门", .operation, "实施"⟩
theorem rule_d60bbb56fa37_54 (e : Evidence) :
    review check_d60bbb56fa37_54 e = .matched ↔ confirmed check_d60bbb56fa37_54 e :=
  matched_iff check_d60bbb56fa37_54 e
example : tests check_d60bbb56fa37_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第四十六条（节选）　违反本规定第二十九条规定，不听劝阻的，物业服务企业应当向城市管理行政执法部门报告，由城市管理行政执法部门责令其改正，
明示承办与办理环节
-/
def check_19c266686d9d_46 : Rule :=
  ⟨"违反本规定第二十九条规定，不听劝阻的，物业服务企业应当向城市管理行政执法部门报告，", false, .department, "城市管理行政执法部门", .order, "责令其改正"⟩
theorem rule_19c266686d9d_46 (e : Evidence) :
    review check_19c266686d9d_46 e = .matched ↔ confirmed check_19c266686d9d_46 e :=
  matched_iff check_19c266686d9d_46 e
example : tests check_19c266686d9d_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第四十九条（节选）　建设单位违反本规定第三十三条第一款规定的，由建设行政主管部门责令其限期缴纳。
明示承办与办理环节
-/
def check_19c266686d9d_49 : Rule :=
  ⟨"建设单位违反本规定第三十三条第一款规定的，", false, .department, "建设行政主管部门", .order, "责令其限期缴纳"⟩
theorem rule_19c266686d9d_49 (e : Evidence) :
    review check_19c266686d9d_49 e = .matched ↔ confirmed check_19c266686d9d_49 e :=
  matched_iff check_19c266686d9d_49 e
example : tests check_19c266686d9d_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第十五条（节选）　违反第四条第一项、第二项、第三项规定的，由城市管理行政执法部门责令限期治理、赔偿损失，
明示承办与办理环节
-/
def check_ec0c86a69adf_15 : Rule :=
  ⟨"违反第四条第一项、第二项、第三项规定的，", false, .department, "城市管理行政执法部门", .order, "责令限期治理、赔偿损失"⟩
theorem rule_ec0c86a69adf_15 (e : Evidence) :
    review check_ec0c86a69adf_15 e = .matched ↔ confirmed check_ec0c86a69adf_15 e :=
  matched_iff check_ec0c86a69adf_15 e
example : tests check_ec0c86a69adf_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
