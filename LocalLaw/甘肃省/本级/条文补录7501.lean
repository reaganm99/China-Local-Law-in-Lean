import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第二十条（节选）　省级审批的行政事业性收费，立项由省财政部门会同价格主管部门审批；
会同机构与办理环节
-/
def check_1773282985a8_20 : Rule :=
  ⟨"省级审批的行政事业性收费，立项由省财政部门", "价格主管部门", "审批", false⟩
theorem rule_1773282985a8_20 (e : Evidence) :
    review check_1773282985a8_20 e = .matched ↔ confirmed check_1773282985a8_20 e :=
  matched_iff check_1773282985a8_20 e
example : tests check_1773282985a8_20 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第八十五条（节选）　违反本条例规定修建大型露天宗教造像的，由宗教事务部门会同相关部门责令停止施工，
会同机构与办理环节
-/
def check_4bc68c1b298e_85 : Rule :=
  ⟨"违反本条例规定修建大型露天宗教造像的，由宗教事务部门", "相关部门", "责令停止施工", false⟩
theorem rule_4bc68c1b298e_85 (e : Evidence) :
    review check_4bc68c1b298e_85 e = .matched ↔ confirmed check_4bc68c1b298e_85 e :=
  matched_iff check_4bc68c1b298e_85 e
example : tests check_4bc68c1b298e_85 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第十五条（节选）　其具体标准和办法由省人民政府教育行政主管部门会同有关单位制定。
会同机构与办理环节
-/
def check_8ea3a0226edc_15 : Rule :=
  ⟨"其具体标准和办法由省人民政府教育行政主管部门", "有关单位", "制定", false⟩
theorem rule_8ea3a0226edc_15 (e : Evidence) :
    review check_8ea3a0226edc_15 e = .matched ↔ confirmed check_8ea3a0226edc_15 e :=
  matched_iff check_8ea3a0226edc_15 e
example : tests check_8ea3a0226edc_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第三十二条（节选）　工会会同用人单位加强对职工的思想政治引领，
会同机构与办理环节
-/
def check_78619d819541_32 : Rule :=
  ⟨"工会", "用人单位", "加强对职工的思想政治引领", false⟩
theorem rule_78619d819541_32 (e : Evidence) :
    review check_78619d819541_32 e = .matched ↔ confirmed check_78619d819541_32 e :=
  matched_iff check_78619d819541_32 e
example : tests check_78619d819541_32 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第七条（节选）　县级以上人民政府水行政主管部门会同相关部门制定水资源规划、水量分配方案、用水定额，
会同机构与办理环节
-/
def check_0c3c655e3f95_7 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "相关部门", "制定水资源规划、水量分配方案、用水定额", false⟩
theorem rule_0c3c655e3f95_7 (e : Evidence) :
    review check_0c3c655e3f95_7 e = .matched ↔ confirmed check_0c3c655e3f95_7 e :=
  matched_iff check_0c3c655e3f95_7 e
example : tests check_0c3c655e3f95_7 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第九条（节选）　全省水资源综合规划由省人民政府水行政主管部门会同同级有关部门编制，
会同机构与办理环节
-/
def check_0c3c655e3f95_9 : Rule :=
  ⟨"全省水资源综合规划由省人民政府水行政主管部门", "同级有关部门", "编制", false⟩
theorem rule_0c3c655e3f95_9 (e : Evidence) :
    review check_0c3c655e3f95_9 e = .matched ↔ confirmed check_0c3c655e3f95_9 e :=
  matched_iff check_0c3c655e3f95_9 e
example : tests check_0c3c655e3f95_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第四十四条（节选）　省级负有知识产权管理职责的部门会同有关部门建立健全知识产权领域信用分类分级监督管理机制，
会同机构与办理环节
-/
def check_564b468649c5_44 : Rule :=
  ⟨"省级负有知识产权管理职责的部门", "有关部门", "建立健全知识产权领域信用分类分级监督管理机制", false⟩
theorem rule_564b468649c5_44 (e : Evidence) :
    review check_564b468649c5_44 e = .matched ↔ confirmed check_564b468649c5_44 e :=
  matched_iff check_564b468649c5_44 e
example : tests check_564b468649c5_44 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第二十一条（节选）　省人民政府自然资源主管部门会同有关部门编制本省黄河流域国土空间生态修复规划或者专项实施方案，
会同机构与办理环节
-/
def check_480693c61ae8_21 : Rule :=
  ⟨"省人民政府自然资源主管部门", "有关部门", "编制本省黄河流域国土空间生态修复规划或者专项实施方案", false⟩
theorem rule_480693c61ae8_21 (e : Evidence) :
    review check_480693c61ae8_21 e = .matched ↔ confirmed check_480693c61ae8_21 e :=
  matched_iff check_480693c61ae8_21 e
example : tests check_480693c61ae8_21 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
