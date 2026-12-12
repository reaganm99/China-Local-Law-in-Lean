import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第六十三条（节选）　市人民代表大会常务委员会通过的地方性法规解释，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_bfd4409ecff7_63 : Rule :=
  ⟨"市人民代表大会常务委员会通过的地方性法规解释，报省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_bfd4409ecff7_63 (e : Evidence) :
    review check_bfd4409ecff7_63 e = .matched ↔ confirmed check_bfd4409ecff7_63 e :=
  matched_iff check_bfd4409ecff7_63 e
example : tests check_bfd4409ecff7_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第十三条（节选）　历史城区和历史文化街区应当由资源规划部门组织调查，
明示承办与办理环节
-/
def check_826390397154_13 : Rule :=
  ⟨"历史城区和历史文化街区应当", false, .department, "资源规划部门", .operation, "组织调查"⟩
theorem rule_826390397154_13 (e : Evidence) :
    review check_826390397154_13 e = .matched ↔ confirmed check_826390397154_13 e :=
  matched_iff check_826390397154_13 e
example : tests check_826390397154_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第三十五条（节选）　违反本条例规定，在市人民政府规定期限届满后继续使用高污染燃料的，由环保部门责令拆除或者没收使用高污染燃料的设施。
明示承办与办理环节
-/
def check_bc0254bd9d34_35 : Rule :=
  ⟨"违反本条例规定，在市人民政府规定期限届满后继续使用高污染燃料的，", false, .department, "环保部门", .order, "责令拆除或者没收使用高污染燃料的设施"⟩
theorem rule_bc0254bd9d34_35 (e : Evidence) :
    review check_bc0254bd9d34_35 e = .matched ↔ confirmed check_bc0254bd9d34_35 e :=
  matched_iff check_bc0254bd9d34_35 e
example : tests check_bc0254bd9d34_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第四十六条（节选）　本条例具体应用中的问题，由市人民政府负责解释。
明示承办与办理环节
-/
def check_bc0254bd9d34_46 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_bc0254bd9d34_46 (e : Evidence) :
    review check_bc0254bd9d34_46 e = .matched ↔ confirmed check_bc0254bd9d34_46 e :=
  matched_iff check_bc0254bd9d34_46 e
example : tests check_bc0254bd9d34_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第十四条（节选）　无人管理的城市排水设施，应当由城市排水主管部门组织确认维护运营单位。
明示承办与办理环节
-/
def check_36aa82c3d685_14 : Rule :=
  ⟨"无人管理的城市排水设施，应当", false, .department, "城市排水主管部门", .operation, "组织确认维护运营单位"⟩
theorem rule_36aa82c3d685_14 (e : Evidence) :
    review check_36aa82c3d685_14 e = .matched ↔ confirmed check_36aa82c3d685_14 e :=
  matched_iff check_36aa82c3d685_14 e
example : tests check_36aa82c3d685_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第五十五条（节选）　本条例规定的行政处罚，实行相对集中行政处罚权的，由集中行使行政处罚权的部门实施；
明示承办与办理环节
-/
def check_89070957948b_55 : Rule :=
  ⟨"本条例规定的行政处罚，实行相对集中行政处罚权的，", false, .department, "集中行使行政处罚权的部门", .operation, "实施"⟩
theorem rule_89070957948b_55 (e : Evidence) :
    review check_89070957948b_55 e = .matched ↔ confirmed check_89070957948b_55 e :=
  matched_iff check_89070957948b_55 e
example : tests check_89070957948b_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第二十九条（节选）　其他城市道路的路政管理，由所在区城管部门负责。
明示承办与办理环节
-/
def check_764f5b15458f_29 : Rule :=
  ⟨"其他城市道路的路政管理，", false, .department, "所在区城管部门", .operation, "负责"⟩
theorem rule_764f5b15458f_29 (e : Evidence) :
    review check_764f5b15458f_29 e = .matched ↔ confirmed check_764f5b15458f_29 e :=
  matched_iff check_764f5b15458f_29 e
example : tests check_764f5b15458f_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第十条（节选）　县（市）建制镇内的建设工程项目，散装水泥使用比例由当地人民政府确定，
明示承办与办理环节
-/
def check_09fb2516b39b_10 : Rule :=
  ⟨"县（市）建制镇内的建设工程项目，散装水泥使用比例", false, .government, "当地人民政府", .decision, "确定"⟩
theorem rule_09fb2516b39b_10 (e : Evidence) :
    review check_09fb2516b39b_10 e = .matched ↔ confirmed check_09fb2516b39b_10 e :=
  matched_iff check_09fb2516b39b_10 e
example : tests check_09fb2516b39b_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第四十五条（节选）　本条例规定的促进措施，由市人民政府制定实施细则并公布实施。
明示承办与办理环节
-/
def check_afde33c0db01_45 : Rule :=
  ⟨"本条例规定的促进措施，", false, .government, "市人民政府", .drafting, "制定实施细则并公布实施"⟩
theorem rule_afde33c0db01_45 (e : Evidence) :
    review check_afde33c0db01_45 e = .matched ↔ confirmed check_afde33c0db01_45 e :=
  matched_iff check_afde33c0db01_45 e
example : tests check_afde33c0db01_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第三条（节选）　本条例由市水行政主管部门负责组织实施。
明示承办与办理环节
-/
def check_1011717703fe_3 : Rule :=
  ⟨"本条例", false, .department, "市水行政主管部门", .operation, "负责组织实施"⟩
theorem rule_1011717703fe_3 (e : Evidence) :
    review check_1011717703fe_3 e = .matched ↔ confirmed check_1011717703fe_3 e :=
  matched_iff check_1011717703fe_3 e
example : tests check_1011717703fe_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第十四条（节选）　有关部门在日常监管过程中发现违法建设的，应当将违法建设的相关情况及时书面告知有管辖权的防控查处机关，由防控查处机关依法处理。
明示承办与办理环节
-/
def check_348b32b5451e_14 : Rule :=
  ⟨"有关部门在日常监管过程中发现违法建设的，应当将违法建设的相关情况及时书面告知有管辖权的防控查处机关，", false, .body, "防控查处机关", .response, "依法处理"⟩
theorem rule_348b32b5451e_14 (e : Evidence) :
    review check_348b32b5451e_14 e = .matched ↔ confirmed check_348b32b5451e_14 e :=
  matched_iff check_348b32b5451e_14 e
example : tests check_348b32b5451e_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
