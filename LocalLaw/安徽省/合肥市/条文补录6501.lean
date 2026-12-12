import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第三条（节选）　规定属于法定立法权限范围内的特别重大事项的法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_85032ca7f8cb_3 : Rule :=
  ⟨"规定属于法定立法权限范围内的特别重大事项的法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_85032ca7f8cb_3 (e : Evidence) :
    review check_85032ca7f8cb_3 e = .matched ↔ confirmed check_85032ca7f8cb_3 e :=
  matched_iff check_85032ca7f8cb_3 e
example : tests check_85032ca7f8cb_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第五条（节选）　市人民代表大会及其常务委员会通过的法规，报经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会公布施行。
明示承办与办理环节
-/
def check_85032ca7f8cb_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的法规，报经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "公布施行"⟩
theorem rule_85032ca7f8cb_5 (e : Evidence) :
    review check_85032ca7f8cb_5 e = .matched ↔ confirmed check_85032ca7f8cb_5 e :=
  matched_iff check_85032ca7f8cb_5 e
example : tests check_85032ca7f8cb_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第二十一条（节选）　市人民代表大会常务委员会会议第一次审议时，在全体会议上听取提案人的说明，印发或者听取有关专门委员会或者工作委员会的审查意见，由分组会议审议。
明示承办与办理环节
-/
def check_85032ca7f8cb_21 : Rule :=
  ⟨"市人民代表大会常务委员会会议第一次审议时，在全体会议上听取提案人的说明，印发或者听取有关专门委员会或者工作委员会的审查意见，", false, .meeting, "分组会议", .approval, "审议"⟩
theorem rule_85032ca7f8cb_21 (e : Evidence) :
    review check_85032ca7f8cb_21 e = .matched ↔ confirmed check_85032ca7f8cb_21 e :=
  matched_iff check_85032ca7f8cb_21 e
example : tests check_85032ca7f8cb_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第二十八条（节选）　市、县（市）区人民政府应当确定联合审验的有关行政主管部门，由有关行政主管部门组织联合审验工作。
明示承办与办理环节
-/
def check_ff2f8f34ec24_28 : Rule :=
  ⟨"市、县（市）区人民政府应当确定联合审验的有关行政主管部门，", false, .department, "有关行政主管部门", .operation, "组织联合审验工作"⟩
theorem rule_ff2f8f34ec24_28 (e : Evidence) :
    review check_ff2f8f34ec24_28 e = .matched ↔ confirmed check_ff2f8f34ec24_28 e :=
  matched_iff check_ff2f8f34ec24_28 e
example : tests check_ff2f8f34ec24_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第三十七条（节选）　违反本条例第十二条第八项规定，扣押劳动者的身份证或者其他证件的，由劳动行政主管部门责令限期退还劳动者，
明示承办与办理环节
-/
def check_6b6e6808be09_37 : Rule :=
  ⟨"违反本条例第十二条第八项规定，扣押劳动者的身份证或者其他证件的，", false, .department, "劳动行政主管部门", .order, "责令限期退还劳动者"⟩
theorem rule_6b6e6808be09_37 (e : Evidence) :
    review check_6b6e6808be09_37 e = .matched ↔ confirmed check_6b6e6808be09_37 e :=
  matched_iff check_6b6e6808be09_37 e
example : tests check_6b6e6808be09_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第三十八条（节选）　违反本条例第十二条第九项规定，向劳动者收取押金的，由劳动行政主管部门责令限期退还劳动者，
明示承办与办理环节
-/
def check_6b6e6808be09_38 : Rule :=
  ⟨"违反本条例第十二条第九项规定，向劳动者收取押金的，", false, .department, "劳动行政主管部门", .order, "责令限期退还劳动者"⟩
theorem rule_6b6e6808be09_38 (e : Evidence) :
    review check_6b6e6808be09_38 e = .matched ↔ confirmed check_6b6e6808be09_38 e :=
  matched_iff check_6b6e6808be09_38 e
example : tests check_6b6e6808be09_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第四十二条（节选）　用人单位违反本条例第十六条第五项规定，扣押被录用劳动者的居民身份证或者其他证件的，由劳动行政主管部门责令限期退还劳动者本人，
明示承办与办理环节
-/
def check_6b6e6808be09_42 : Rule :=
  ⟨"用人单位违反本条例第十六条第五项规定，扣押被录用劳动者的居民身份证或者其他证件的，", false, .department, "劳动行政主管部门", .order, "责令限期退还劳动者本人"⟩
theorem rule_6b6e6808be09_42 (e : Evidence) :
    review check_6b6e6808be09_42 e = .matched ↔ confirmed check_6b6e6808be09_42 e :=
  matched_iff check_6b6e6808be09_42 e
example : tests check_6b6e6808be09_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第四十三条（节选）　用人单位违反本条例第十六条第六项规定，以担保或者其他名义向劳动者收取财物的，由劳动行政主管部门责令限期退还劳动者本人，
明示承办与办理环节
-/
def check_6b6e6808be09_43 : Rule :=
  ⟨"用人单位违反本条例第十六条第六项规定，以担保或者其他名义向劳动者收取财物的，", false, .department, "劳动行政主管部门", .order, "责令限期退还劳动者本人"⟩
theorem rule_6b6e6808be09_43 (e : Evidence) :
    review check_6b6e6808be09_43 e = .matched ↔ confirmed check_6b6e6808be09_43 e :=
  matched_iff check_6b6e6808be09_43 e
example : tests check_6b6e6808be09_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第十一条（节选）　城市的控制性详细规划由城乡规划主管部门依据城市总体规划组织编制，
明示承办与办理环节
-/
def check_17f0adbb0342_11 : Rule :=
  ⟨"城市的控制性详细规划", false, .organization, "城乡规划主管部门依据城市总体规划组织", .drafting, "编制"⟩
theorem rule_17f0adbb0342_11 (e : Evidence) :
    review check_17f0adbb0342_11 e = .matched ↔ confirmed check_17f0adbb0342_11 e :=
  matched_iff check_17f0adbb0342_11 e
example : tests check_17f0adbb0342_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第四十条（节选）　二次供水设施移交给城市供水单位统一管理维护的居民住宅区，其供水价格实行统一定价，应当包括二次供水设施的管理维护费用、维修和更新改造费用等，具体价格由价格行政主管部门依法确定。
明示承办与办理环节
-/
def check_26073ceee461_40 : Rule :=
  ⟨"二次供水设施移交给城市供水单位统一管理维护的居民住宅区，其供水价格实行统一定价，应当包括二次供水设施的管理维护费用、维修和更新改造费用等，具体价格", false, .department, "价格行政主管部门", .decision, "依法确定"⟩
theorem rule_26073ceee461_40 (e : Evidence) :
    review check_26073ceee461_40 e = .matched ↔ confirmed check_26073ceee461_40 e :=
  matched_iff check_26073ceee461_40 e
example : tests check_26073ceee461_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第四十四条（节选）　因工程建设需要改装、拆除或者迁移城市公共供水设施的，建设单位应当向市、县（市）区人民政府城市供水、自然资源和规划部门提出申请，经批准后，并采取相应的补救措施，由城市供水单位负责实施，
明示承办与办理环节
-/
def check_26073ceee461_44 : Rule :=
  ⟨"因工程建设需要改装、拆除或者迁移城市公共供水设施的，建设单位应当向市、县（市）区人民政府城市供水、自然资源和规划部门提出申请，经批准后，并采取相应的补救措施，", false, .unit, "城市供水单位", .operation, "负责实施"⟩
theorem rule_26073ceee461_44 (e : Evidence) :
    review check_26073ceee461_44 e = .matched ↔ confirmed check_26073ceee461_44 e :=
  matched_iff check_26073ceee461_44 e
example : tests check_26073ceee461_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第四十二条（节选）　本条例具体应用中的问题，由市土地行政主管部门负责解释。
明示承办与办理环节
-/
def check_3f953737490f_42 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .department, "市土地行政主管部门", .response, "负责解释"⟩
theorem rule_3f953737490f_42 (e : Evidence) :
    review check_3f953737490f_42 e = .matched ↔ confirmed check_3f953737490f_42 e :=
  matched_iff check_3f953737490f_42 e
example : tests check_3f953737490f_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第八条（节选）　市大气环境质量预报、日报、大气环境质量状况公报和其他大气质量及污染防治方面的信息由市生态环境主管部门统一发布。
明示承办与办理环节
-/
def check_efcd18cdaea5_8 : Rule :=
  ⟨"市大气环境质量预报、日报、大气环境质量状况公报和其他大气质量及污染防治方面的信息", false, .department, "市生态环境主管部门", .publication, "统一发布"⟩
theorem rule_efcd18cdaea5_8 (e : Evidence) :
    review check_efcd18cdaea5_8 e = .matched ↔ confirmed check_efcd18cdaea5_8 e :=
  matched_iff check_efcd18cdaea5_8 e
example : tests check_efcd18cdaea5_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第五十四条（节选）　违反本条例第十六条第一款规定，主要道路两侧的建筑物、构筑物和设施的所有权人、使用人或者管理者未按照规定对建筑物、构筑物和设施的外部进行清洗、粉刷和修饰，或者对影响市容的脏污、缺损未及时清除和修复的，由城市管理部门责令其限期改正。
明示承办与办理环节
-/
def check_de04d8fbddfd_54 : Rule :=
  ⟨"违反本条例第十六条第一款规定，主要道路两侧的建筑物、构筑物和设施的所有权人、使用人或者管理者未按照规定对建筑物、构筑物和设施的外部进行清洗、粉刷和修饰，或者对影响市容的脏污、缺损未及时清除和修复的，", false, .department, "城市管理部门", .order, "责令其限期改正"⟩
theorem rule_de04d8fbddfd_54 (e : Evidence) :
    review check_de04d8fbddfd_54 e = .matched ↔ confirmed check_de04d8fbddfd_54 e :=
  matched_iff check_de04d8fbddfd_54 e
example : tests check_de04d8fbddfd_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第五十七条（节选）　凡不符合城市容貌标准和环境卫生标准的建筑物、构筑物和设施，由城市管理部门责令限期改造或者拆除；
明示承办与办理环节
-/
def check_de04d8fbddfd_57 : Rule :=
  ⟨"凡不符合城市容貌标准和环境卫生标准的建筑物、构筑物和设施，", false, .department, "城市管理部门", .order, "责令限期改造或者拆除"⟩
theorem rule_de04d8fbddfd_57 (e : Evidence) :
    review check_de04d8fbddfd_57 e = .matched ↔ confirmed check_de04d8fbddfd_57 e :=
  matched_iff check_de04d8fbddfd_57 e
example : tests check_de04d8fbddfd_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第十六条（节选）　保修期内出现工程质量问题，由责任单位负责保修。
明示承办与办理环节
-/
def check_bf2c6b460b4e_16 : Rule :=
  ⟨"保修期内出现工程质量问题，", false, .unit, "责任单位", .operation, "负责保修"⟩
theorem rule_bf2c6b460b4e_16 (e : Evidence) :
    review check_bf2c6b460b4e_16 e = .matched ↔ confirmed check_bf2c6b460b4e_16 e :=
  matched_iff check_bf2c6b460b4e_16 e
example : tests check_bf2c6b460b4e_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第二十五条（节选）　采取非开挖技术穿越市政设施，造成市政设施损坏的，由施工单位负责恢复原状，
明示承办与办理环节
-/
def check_bf2c6b460b4e_25 : Rule :=
  ⟨"采取非开挖技术穿越市政设施，造成市政设施损坏的，", false, .unit, "施工单位", .operation, "负责恢复原状"⟩
theorem rule_bf2c6b460b4e_25 (e : Evidence) :
    review check_bf2c6b460b4e_25 e = .matched ↔ confirmed check_bf2c6b460b4e_25 e :=
  matched_iff check_bf2c6b460b4e_25 e
example : tests check_bf2c6b460b4e_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第三十六条（节选）　排水单位需接通或改变城市排水管网的，应当报经市政管理部门批准，所需费用由排水单位承担，
明示承办与办理环节
-/
def check_bf2c6b460b4e_36 : Rule :=
  ⟨"排水单位需接通或改变城市排水管网的，应当报经市政管理部门批准，所需费用", false, .unit, "排水单位", .operation, "承担"⟩
theorem rule_bf2c6b460b4e_36 (e : Evidence) :
    review check_bf2c6b460b4e_36 e = .matched ↔ confirmed check_bf2c6b460b4e_36 e :=
  matched_iff check_bf2c6b460b4e_36 e
example : tests check_bf2c6b460b4e_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第五十四条（节选）　本条例具体应用中的问题，由市建设行政主管部门负责解释。
明示承办与办理环节
-/
def check_bf2c6b460b4e_54 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .department, "市建设行政主管部门", .response, "负责解释"⟩
theorem rule_bf2c6b460b4e_54 (e : Evidence) :
    review check_bf2c6b460b4e_54 e = .matched ↔ confirmed check_bf2c6b460b4e_54 e :=
  matched_iff check_bf2c6b460b4e_54 e
example : tests check_bf2c6b460b4e_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第三十条（节选）　违反本条例第十五条第二款规定，利用或者变相利用志愿服务组织或者志愿服务的名义、标志进行以营利为目的的活动或者非志愿服务活动的单位和个人，由志愿服务组织提请有关行政主管部门责令其改正；
明示承办与办理环节
-/
def check_badc40058ed6_30 : Rule :=
  ⟨"违反本条例第十五条第二款规定，利用或者变相利用志愿服务组织或者志愿服务的名义、标志进行以营利为目的的活动或者非志愿服务活动的单位和个人，", false, .organization, "志愿服务组织", .submission, "提请有关行政主管部门责令其改正"⟩
theorem rule_badc40058ed6_30 (e : Evidence) :
    review check_badc40058ed6_30 e = .matched ↔ confirmed check_badc40058ed6_30 e :=
  matched_iff check_badc40058ed6_30 e
example : tests check_badc40058ed6_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第三十五条（节选）　本条例具体应用中的问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_2947e2d52673_35 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_2947e2d52673_35 (e : Evidence) :
    review check_2947e2d52673_35 e = .matched ↔ confirmed check_2947e2d52673_35 e :=
  matched_iff check_2947e2d52673_35 e
example : tests check_2947e2d52673_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第十九条（节选）　违反本规定第十一条，擅自扩大收费项目、提高收费标准的，由教育行政主管部门责令退还所收费用，
明示承办与办理环节
-/
def check_0ae5cfdd4786_19 : Rule :=
  ⟨"违反本规定第十一条，擅自扩大收费项目、提高收费标准的，", false, .department, "教育行政主管部门", .order, "责令退还所收费用"⟩
theorem rule_0ae5cfdd4786_19 (e : Evidence) :
    review check_0ae5cfdd4786_19 e = .matched ↔ confirmed check_0ae5cfdd4786_19 e :=
  matched_iff check_0ae5cfdd4786_19 e
example : tests check_0ae5cfdd4786_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第二十二条（节选）　违反本规定第十六条第二款的，由文化行政部门责令改正并依法予以处罚。
明示承办与办理环节
-/
def check_0ae5cfdd4786_22 : Rule :=
  ⟨"违反本规定第十六条第二款的，", false, .department, "文化行政部门", .order, "责令改正并依法予以处罚"⟩
theorem rule_0ae5cfdd4786_22 (e : Evidence) :
    review check_0ae5cfdd4786_22 e = .matched ↔ confirmed check_0ae5cfdd4786_22 e :=
  matched_iff check_0ae5cfdd4786_22 e
example : tests check_0ae5cfdd4786_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第二十九条（节选）　违反本条例第十一条第二款规定，献血者将本人献血享受待遇的相关凭证转借给他人使用的，由卫生健康行政主管部门取消其相关待遇并依法予以处罚。
明示承办与办理环节
-/
def check_4563cd8632d4_29 : Rule :=
  ⟨"违反本条例第十一条第二款规定，献血者将本人献血享受待遇的相关凭证转借给他人使用的，", false, .department, "卫生健康行政主管部门", .response, "取消其相关待遇并依法予以处罚"⟩
theorem rule_4563cd8632d4_29 (e : Evidence) :
    review check_4563cd8632d4_29 e = .matched ↔ confirmed check_4563cd8632d4_29 e :=
  matched_iff check_4563cd8632d4_29 e
example : tests check_4563cd8632d4_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第二十三条（节选）　本条例具体应用中的问题，由合肥市人民政府负责解释。
明示承办与办理环节
-/
def check_4938627d94e0_23 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .government, "合肥市人民政府", .response, "负责解释"⟩
theorem rule_4938627d94e0_23 (e : Evidence) :
    review check_4938627d94e0_23 e = .matched ↔ confirmed check_4938627d94e0_23 e :=
  matched_iff check_4938627d94e0_23 e
example : tests check_4938627d94e0_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第十二条（节选）　部门统计调查项目由部门拟订，
明示承办与办理环节
-/
def check_5a98621ecafb_12 : Rule :=
  ⟨"部门统计调查项目", false, .department, "部门", .drafting, "拟订"⟩
theorem rule_5a98621ecafb_12 (e : Evidence) :
    review check_5a98621ecafb_12 e = .matched ↔ confirmed check_5a98621ecafb_12 e :=
  matched_iff check_5a98621ecafb_12 e
example : tests check_5a98621ecafb_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第三十一条（节选）　本条例具体应用中的问题由市统计行政主管部门负责解释。
明示承办与办理环节
-/
def check_5a98621ecafb_31 : Rule :=
  ⟨"本条例具体应用中的问题", false, .department, "市统计行政主管部门", .response, "负责解释"⟩
theorem rule_5a98621ecafb_31 (e : Evidence) :
    review check_5a98621ecafb_31 e = .matched ↔ confirmed check_5a98621ecafb_31 e :=
  matched_iff check_5a98621ecafb_31 e
example : tests check_5a98621ecafb_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第三十七条（节选）　民用建设工程中需要采用尚无相应标准的绿色建筑新技术、新工艺、新材料、新设备的，由市人民政府城乡建设行政主管部门组织有关专家或者委托有关专业机构进行技术论证，
明示承办与办理环节
-/
def check_70211215ceab_37 : Rule :=
  ⟨"民用建设工程中需要采用尚无相应标准的绿色建筑新技术、新工艺、新材料、新设备的，", false, .department, "市人民政府城乡建设行政主管部门", .operation, "组织有关专家或者委托有关专业机构进行技术论证"⟩
theorem rule_70211215ceab_37 (e : Evidence) :
    review check_70211215ceab_37 e = .matched ↔ confirmed check_70211215ceab_37 e :=
  matched_iff check_70211215ceab_37 e
example : tests check_70211215ceab_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第三十一条（节选）　本条例由市人大常委会负责解释。
明示承办与办理环节
-/
def check_b0a200cd1d0b_31 : Rule :=
  ⟨"本条例", false, .standing, "市人大常委会", .response, "负责解释"⟩
theorem rule_b0a200cd1d0b_31 (e : Evidence) :
    review check_b0a200cd1d0b_31 e = .matched ↔ confirmed check_b0a200cd1d0b_31 e :=
  matched_iff check_b0a200cd1d0b_31 e
example : tests check_b0a200cd1d0b_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
