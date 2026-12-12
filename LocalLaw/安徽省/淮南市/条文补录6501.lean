import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第十八条（节选）　本条例具体应用中的问题由市教育行政部门负责解释。
明示承办与办理环节
-/
def check_e1c557807f48_18 : Rule :=
  ⟨"本条例具体应用中的问题", false, .department, "市教育行政部门", .response, "负责解释"⟩
theorem rule_e1c557807f48_18 (e : Evidence) :
    review check_e1c557807f48_18 e = .matched ↔ confirmed check_e1c557807f48_18 e :=
  matched_iff check_e1c557807f48_18 e
example : tests check_e1c557807f48_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第二十九条（节选）　部分修改的法规案和废止法规案，审议意见比较一致的，由法制委员会提请主任会议决定，
明示承办与办理环节
-/
def check_d12bfe2853d5_29 : Rule :=
  ⟨"部分修改的法规案和废止法规案，审议意见比较一致的，", false, .committee, "法制委员会", .submission, "提请主任会议决定"⟩
theorem rule_d12bfe2853d5_29 (e : Evidence) :
    review check_d12bfe2853d5_29 e = .matched ↔ confirmed check_d12bfe2853d5_29 e :=
  matched_iff check_d12bfe2853d5_29 e
example : tests check_d12bfe2853d5_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第三十七条（节选）　市人民代表大会及其常务委员会制定的法规，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_d12bfe2853d5_37 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_d12bfe2853d5_37 (e : Evidence) :
    review check_d12bfe2853d5_37 e = .matched ↔ confirmed check_d12bfe2853d5_37 e :=
  matched_iff check_d12bfe2853d5_37 e
example : tests check_d12bfe2853d5_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第二十八条（节选）　弄虚作假骗取见义勇为荣誉、奖励的，由市见义勇为工作机构撤销其荣誉称号，
明示承办与办理环节
-/
def check_9043f43d9c55_28 : Rule :=
  ⟨"弄虚作假骗取见义勇为荣誉、奖励的，", false, .agency, "市见义勇为工作机构", .response, "撤销其荣誉称号"⟩
theorem rule_9043f43d9c55_28 (e : Evidence) :
    review check_9043f43d9c55_28 e = .matched ↔ confirmed check_9043f43d9c55_28 e :=
  matched_iff check_9043f43d9c55_28 e
example : tests check_9043f43d9c55_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第四十六条（节选）　建设单位、个人以欺骗、贿赂等手段取得规划许可的，由城乡规划主管部门依法撤销规划许可，
明示承办与办理环节
-/
def check_52f23aa4c87d_46 : Rule :=
  ⟨"建设单位、个人以欺骗、贿赂等手段取得规划许可的，", false, .department, "城乡规划主管部门", .response, "依法撤销规划许可"⟩
theorem rule_52f23aa4c87d_46 (e : Evidence) :
    review check_52f23aa4c87d_46 e = .matched ↔ confirmed check_52f23aa4c87d_46 e :=
  matched_iff check_52f23aa4c87d_46 e
example : tests check_52f23aa4c87d_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第十一条（节选）　已建住宅未装分户计量水表的，由公用事业行政主管部门责令有关单位限期改造。
明示承办与办理环节
-/
def check_62594e7cd1ca_11 : Rule :=
  ⟨"已建住宅未装分户计量水表的，", false, .department, "公用事业行政主管部门", .order, "责令有关单位限期改造"⟩
theorem rule_62594e7cd1ca_11 (e : Evidence) :
    review check_62594e7cd1ca_11 e = .matched ↔ confirmed check_62594e7cd1ca_11 e :=
  matched_iff check_62594e7cd1ca_11 e
example : tests check_62594e7cd1ca_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第二十九条（节选）　保障性住房的分配房源、分配方案以及分配结果，由市房地产行政主管部门及时向社会公布，
明示承办与办理环节
-/
def check_9e2aeb89dcff_29 : Rule :=
  ⟨"保障性住房的分配房源、分配方案以及分配结果，", false, .department, "市房地产行政主管部门", .publication, "及时向社会公布"⟩
theorem rule_9e2aeb89dcff_29 (e : Evidence) :
    review check_9e2aeb89dcff_29 e = .matched ↔ confirmed check_9e2aeb89dcff_29 e :=
  matched_iff check_9e2aeb89dcff_29 e
example : tests check_9e2aeb89dcff_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第十二条（节选）　城市供热工程的设计、施工、监理，应当由具有相应专业资质的单位承担。
明示承办与办理环节
-/
def check_3915041743a0_12 : Rule :=
  ⟨"城市供热工程的设计、施工、监理，应当", false, .unit, "具有相应专业资质的单位", .operation, "承担"⟩
theorem rule_3915041743a0_12 (e : Evidence) :
    review check_3915041743a0_12 e = .matched ↔ confirmed check_3915041743a0_12 e :=
  matched_iff check_3915041743a0_12 e
example : tests check_3915041743a0_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第十二条（节选）　寿州古城历史文化街区的整治以及文物古迹、历史建筑的修缮，应当由寿州古城保护管理委员会组织文物、住建、旅游等部门进行实地踏勘。
明示承办与办理环节
-/
def check_946d9b13395d_12 : Rule :=
  ⟨"寿州古城历史文化街区的整治以及文物古迹、历史建筑的修缮，应当", false, .committee, "寿州古城保护管理委员会", .operation, "组织文物、住建、旅游等部门进行实地踏勘"⟩
theorem rule_946d9b13395d_12 (e : Evidence) :
    review check_946d9b13395d_12 e = .matched ↔ confirmed check_946d9b13395d_12 e :=
  matched_iff check_946d9b13395d_12 e
example : tests check_946d9b13395d_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第四十一条（节选）　单位和个人自建排水设施需接入城市排水管网的，应当报经市城乡建设行政主管部门批准，由有关管理机构监督实施。
明示承办与办理环节
-/
def check_060a05c4725d_41 : Rule :=
  ⟨"单位和个人自建排水设施需接入城市排水管网的，应当报经市城乡建设行政主管部门批准，", false, .agency, "有关管理机构", .supervision, "监督实施"⟩
theorem rule_060a05c4725d_41 (e : Evidence) :
    review check_060a05c4725d_41 e = .matched ↔ confirmed check_060a05c4725d_41 e :=
  matched_iff check_060a05c4725d_41 e
example : tests check_060a05c4725d_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第四十四条（节选）　城市功能照明设施和公共景观照明设施由市政设施管理机构确定统一启闭时间，
明示承办与办理环节
-/
def check_060a05c4725d_44 : Rule :=
  ⟨"城市功能照明设施和公共景观照明设施", false, .agency, "市政设施管理机构", .decision, "确定统一启闭时间"⟩
theorem rule_060a05c4725d_44 (e : Evidence) :
    review check_060a05c4725d_44 e = .matched ↔ confirmed check_060a05c4725d_44 e :=
  matched_iff check_060a05c4725d_44 e
example : tests check_060a05c4725d_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第十六条（节选）　风景区内的林木确需采伐的，应当经依法批准后，由风景区管理机构监督实施。
明示承办与办理环节
-/
def check_3b54be59c4c1_16 : Rule :=
  ⟨"风景区内的林木确需采伐的，应当经依法批准后，", false, .agency, "风景区管理机构", .supervision, "监督实施"⟩
theorem rule_3b54be59c4c1_16 (e : Evidence) :
    review check_3b54be59c4c1_16 e = .matched ↔ confirmed check_3b54be59c4c1_16 e :=
  matched_iff check_3b54be59c4c1_16 e
example : tests check_3b54be59c4c1_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
