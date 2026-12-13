import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文节选
第十一条（节选）　省人大常委会任命的国家机关工作人员，依照《甘肃省组织实施宪法宣誓制度办法》的规定进行宪法宣誓。
按明文援引核对办理
-/
def check_ca15c11ff6fa_11 : Rule :=
  ⟨"省人大常委会任命的国家机关工作人员，", "依照", "《甘肃省组织实施宪法宣誓制度办法》的规定", "进行宪法宣誓", .direct⟩
theorem rule_ca15c11ff6fa_11 (e : Evidence) :
    review check_ca15c11ff6fa_11 e = success check_ca15c11ff6fa_11.mode ↔
    e.scope check_ca15c11ff6fa_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ca15c11ff6fa_11.authority = .yes ∧ e.version check_ca15c11ff6fa_11.authority = .yes ∧
    route check_ca15c11ff6fa_11 e = .yes ∧ e.performed check_ca15c11ff6fa_11.act = .yes ∧
    e.conformity check_ca15c11ff6fa_11.authority check_ca15c11ff6fa_11.act = .yes :=
  success_iff check_ca15c11ff6fa_11 e
example : tests check_ca15c11ff6fa_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第十六条（节选）　列席会议的人员因病或者其他特殊原因不能列席的，参照本规则第十五条第一款的规定办理请假手续。
按参照援引核对办理
-/
def check_12b985e4e692_16 : Rule :=
  ⟨"列席会议的人员因病或者其他特殊原因不能列席的，", "参照", "本规则第十五条第一款的规定", "办理请假手续", .analogous⟩
theorem rule_12b985e4e692_16 (e : Evidence) :
    review check_12b985e4e692_16 e = success check_12b985e4e692_16.mode ↔
    e.scope check_12b985e4e692_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_12b985e4e692_16.authority = .yes ∧ e.version check_12b985e4e692_16.authority = .yes ∧
    route check_12b985e4e692_16 e = .yes ∧ e.performed check_12b985e4e692_16.act = .yes ∧
    e.conformity check_12b985e4e692_16.authority check_12b985e4e692_16.act = .yes :=
  success_iff check_12b985e4e692_16 e
example : tests check_12b985e4e692_16 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第三十三条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_12b985e4e692_33 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_12b985e4e692_33 (e : Evidence) :
    review check_12b985e4e692_33 e = success check_12b985e4e692_33.mode ↔
    e.scope check_12b985e4e692_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_12b985e4e692_33.authority = .yes ∧ e.version check_12b985e4e692_33.authority = .yes ∧
    route check_12b985e4e692_33 e = .yes ∧ e.performed check_12b985e4e692_33.act = .yes ∧
    e.conformity check_12b985e4e692_33.authority check_12b985e4e692_33.act = .yes :=
  success_iff check_12b985e4e692_33 e
example : tests check_12b985e4e692_33 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第二十七条（节选）　公路建设工程完工后，建设单位应当按照有关规定组织对工程质量是否合格进行检测。
按明文援引核对办理
-/
def check_85b302223cfa_27 : Rule :=
  ⟨"公路建设工程完工后，建设单位应当", "按照", "有关规定", "组织对工程质量是否合格进行检测", .direct⟩
theorem rule_85b302223cfa_27 (e : Evidence) :
    review check_85b302223cfa_27 e = success check_85b302223cfa_27.mode ↔
    e.scope check_85b302223cfa_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_85b302223cfa_27.authority = .yes ∧ e.version check_85b302223cfa_27.authority = .yes ∧
    route check_85b302223cfa_27 e = .yes ∧ e.performed check_85b302223cfa_27.act = .yes ∧
    e.conformity check_85b302223cfa_27.authority check_85b302223cfa_27.act = .yes :=
  success_iff check_85b302223cfa_27 e
example : tests check_85b302223cfa_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第八条（节选）　县级以上人民政府对在农作物种质资源保护和良种选育、推广等工作中做出显著成绩的单位和个人，按照国家和本省有关规定给予表彰和奖励。
按明文援引核对办理
-/
def check_3f8c023d0159_8 : Rule :=
  ⟨"县级以上人民政府对在农作物种质资源保护和良种选育、推广等工作中做出显著成绩的单位和个人，", "按照", "国家和本省有关规定", "给予表彰和奖励", .direct⟩
theorem rule_3f8c023d0159_8 (e : Evidence) :
    review check_3f8c023d0159_8 e = success check_3f8c023d0159_8.mode ↔
    e.scope check_3f8c023d0159_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3f8c023d0159_8.authority = .yes ∧ e.version check_3f8c023d0159_8.authority = .yes ∧
    route check_3f8c023d0159_8 e = .yes ∧ e.performed check_3f8c023d0159_8.act = .yes ∧
    e.conformity check_3f8c023d0159_8.authority check_3f8c023d0159_8.act = .yes :=
  success_iff check_3f8c023d0159_8 e
example : tests check_3f8c023d0159_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第二十六条（节选）　通过网络交易农作物种子的，经营者应当依法取得种子生产经营许可证或者依法向当地农业农村主管部门备案，并依照本条例规定建立和保存种子生产经营档案。
按明文援引核对办理
-/
def check_3f8c023d0159_26 : Rule :=
  ⟨"通过网络交易农作物种子的，经营者应当依法取得种子生产经营许可证或者依法向当地农业农村主管部门备案，并", "依照", "本条例规定", "建立和保存种子生产经营档案", .direct⟩
theorem rule_3f8c023d0159_26 (e : Evidence) :
    review check_3f8c023d0159_26 e = success check_3f8c023d0159_26.mode ↔
    e.scope check_3f8c023d0159_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3f8c023d0159_26.authority = .yes ∧ e.version check_3f8c023d0159_26.authority = .yes ∧
    route check_3f8c023d0159_26 e = .yes ∧ e.performed check_3f8c023d0159_26.act = .yes ∧
    e.conformity check_3f8c023d0159_26.authority check_3f8c023d0159_26.act = .yes :=
  success_iff check_3f8c023d0159_26 e
example : tests check_3f8c023d0159_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第三十条（节选）　审查建议提起人对审查结论有异议，补充新的理由后再次书面提出审查建议的，经备案审查工作机构研究，认为确有必要重新审查的，依照本条例的有关规定重新启动审查程序。
按明文援引核对办理
-/
def check_d8449a05defa_30 : Rule :=
  ⟨"审查建议提起人对审查结论有异议，补充新的理由后再次书面提出审查建议的，经备案审查工作机构研究，认为确有必要重新审查的，", "依照", "本条例的有关规定", "重新启动审查程序", .direct⟩
theorem rule_d8449a05defa_30 (e : Evidence) :
    review check_d8449a05defa_30 e = success check_d8449a05defa_30.mode ↔
    e.scope check_d8449a05defa_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d8449a05defa_30.authority = .yes ∧ e.version check_d8449a05defa_30.authority = .yes ∧
    route check_d8449a05defa_30 e = .yes ∧ e.performed check_d8449a05defa_30.act = .yes ∧
    e.conformity check_d8449a05defa_30.authority check_d8449a05defa_30.act = .yes :=
  success_iff check_d8449a05defa_30 e
example : tests check_d8449a05defa_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第三条（节选）　县级以上各级人民政府的其他有关行政主管部门应当依据法律、法规的规定，在各自的职责范围内监督管理合同，督促法人和其他组织建立合同管理制度，调解合同纠纷。
按明文援引核对办理
-/
def check_997b5354c23e_3 : Rule :=
  ⟨"县级以上各级人民政府的其他有关行政主管部门应当", "依据", "法律、法规的规定", "在各自的职责范围内监督管理合同，督促法人和其他组织建立合同管理制度，调解合同纠纷", .direct⟩
theorem rule_997b5354c23e_3 (e : Evidence) :
    review check_997b5354c23e_3 e = success check_997b5354c23e_3.mode ↔
    e.scope check_997b5354c23e_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_997b5354c23e_3.authority = .yes ∧ e.version check_997b5354c23e_3.authority = .yes ∧
    route check_997b5354c23e_3 e = .yes ∧ e.performed check_997b5354c23e_3.act = .yes ∧
    e.conformity check_997b5354c23e_3.authority check_997b5354c23e_3.act = .yes :=
  success_iff check_997b5354c23e_3 e
example : tests check_997b5354c23e_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第二十八条（节选）　牺牲的见义勇为人员，符合烈士评定条件的，依照国务院《烈士褒扬条例》的有关规定办理。
按明文援引核对办理
-/
def check_17d1838a5481_28 : Rule :=
  ⟨"牺牲的见义勇为人员，符合烈士评定条件的，", "依照", "国务院《烈士褒扬条例》的有关规定", "办理", .direct⟩
theorem rule_17d1838a5481_28 (e : Evidence) :
    review check_17d1838a5481_28 e = success check_17d1838a5481_28.mode ↔
    e.scope check_17d1838a5481_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_17d1838a5481_28.authority = .yes ∧ e.version check_17d1838a5481_28.authority = .yes ∧
    route check_17d1838a5481_28 e = .yes ∧ e.performed check_17d1838a5481_28.act = .yes ∧
    e.conformity check_17d1838a5481_28.authority check_17d1838a5481_28.act = .yes :=
  success_iff check_17d1838a5481_28 e
example : tests check_17d1838a5481_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第六十二条（节选）　从事互联网宗教信息服务，应当经省级以上宗教事务部门审核同意后，按照国家互联网信息服务管理有关规定办理。
按明文援引核对办理
-/
def check_4bc68c1b298e_62 : Rule :=
  ⟨"从事互联网宗教信息服务，应当经省级以上宗教事务部门审核同意后，", "按照", "国家互联网信息服务管理有关规定", "办理", .direct⟩
theorem rule_4bc68c1b298e_62 (e : Evidence) :
    review check_4bc68c1b298e_62 e = success check_4bc68c1b298e_62.mode ↔
    e.scope check_4bc68c1b298e_62.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4bc68c1b298e_62.authority = .yes ∧ e.version check_4bc68c1b298e_62.authority = .yes ∧
    route check_4bc68c1b298e_62 e = .yes ∧ e.performed check_4bc68c1b298e_62.act = .yes ∧
    e.conformity check_4bc68c1b298e_62.authority check_4bc68c1b298e_62.act = .yes :=
  success_iff check_4bc68c1b298e_62 e
example : tests check_4bc68c1b298e_62 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第十五条（节选）　有关选举的各种表册、印章、选票、会议记录等全部档案，由选举机构分别送交本级人民代表大会常务委员会和乡镇人民代表大会主席团按照档案管理的规定保存。
按明文援引核对办理
-/
def check_c41837ddbaee_15 : Rule :=
  ⟨"有关选举的各种表册、印章、选票、会议记录等全部档案，由选举机构分别送交本级人民代表大会常务委员会和乡镇人民代表大会主席团", "按照", "档案管理的规定", "保存", .direct⟩
theorem rule_c41837ddbaee_15 (e : Evidence) :
    review check_c41837ddbaee_15 e = success check_c41837ddbaee_15.mode ↔
    e.scope check_c41837ddbaee_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c41837ddbaee_15.authority = .yes ∧ e.version check_c41837ddbaee_15.authority = .yes ∧
    route check_c41837ddbaee_15 e = .yes ∧ e.performed check_c41837ddbaee_15.act = .yes ∧
    e.conformity check_c41837ddbaee_15.authority check_c41837ddbaee_15.act = .yes :=
  success_iff check_c41837ddbaee_15 e
example : tests check_c41837ddbaee_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第四十七条（节选）　罢免各级人民代表大会代表应由原选区选民或者原选举单位依照选举法的规定提出。
按明文援引核对办理
-/
def check_c41837ddbaee_47 : Rule :=
  ⟨"罢免各级人民代表大会代表应由原选区选民或者原选举单位", "依照", "选举法的规定", "提出", .direct⟩
theorem rule_c41837ddbaee_47 (e : Evidence) :
    review check_c41837ddbaee_47 e = success check_c41837ddbaee_47.mode ↔
    e.scope check_c41837ddbaee_47.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c41837ddbaee_47.authority = .yes ∧ e.version check_c41837ddbaee_47.authority = .yes ∧
    route check_c41837ddbaee_47 e = .yes ∧ e.performed check_c41837ddbaee_47.act = .yes ∧
    e.conformity check_c41837ddbaee_47.authority check_c41837ddbaee_47.act = .yes :=
  success_iff check_c41837ddbaee_47 e
example : tests check_c41837ddbaee_47 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第五十六条（节选）　补选各级人民代表大会代表时，代表候选人的提出和选举程序，依照选举法和本实施细则有关规定办理。
按明文援引核对办理
-/
def check_c41837ddbaee_56 : Rule :=
  ⟨"补选各级人民代表大会代表时，代表候选人的提出和选举程序，", "依照", "选举法和本实施细则有关规定", "办理", .direct⟩
theorem rule_c41837ddbaee_56 (e : Evidence) :
    review check_c41837ddbaee_56 e = success check_c41837ddbaee_56.mode ↔
    e.scope check_c41837ddbaee_56.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c41837ddbaee_56.authority = .yes ∧ e.version check_c41837ddbaee_56.authority = .yes ∧
    route check_c41837ddbaee_56 e = .yes ∧ e.performed check_c41837ddbaee_56.act = .yes ∧
    e.conformity check_c41837ddbaee_56.authority check_c41837ddbaee_56.act = .yes :=
  success_iff check_c41837ddbaee_56 e
example : tests check_c41837ddbaee_56 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第二条（节选）　常务委员会依据宪法、监督法和有关法律、法规以及本办法的规定，行使监督职权。
按明文援引核对办理
-/
def check_e774851a4655_2 : Rule :=
  ⟨"常务委员会", "依据", "宪法、监督法和有关法律、法规以及本办法的规定", "行使监督职权", .direct⟩
theorem rule_e774851a4655_2 (e : Evidence) :
    review check_e774851a4655_2 e = success check_e774851a4655_2.mode ↔
    e.scope check_e774851a4655_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e774851a4655_2.authority = .yes ∧ e.version check_e774851a4655_2.authority = .yes ∧
    route check_e774851a4655_2 e = .yes ∧ e.performed check_e774851a4655_2.act = .yes ∧
    e.conformity check_e774851a4655_2.authority check_e774851a4655_2.act = .yes :=
  success_iff check_e774851a4655_2 e
example : tests check_e774851a4655_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第三十四条（节选）　集体经营性建设用地的出租，集体建设用地使用权的出让及其最高年限、转让、互换、出资、赠与、抵押等，按照国家有关规定执行。
按明文援引核对办理
-/
def check_b31370d62281_34 : Rule :=
  ⟨"集体经营性建设用地的出租，集体建设用地使用权的出让及其最高年限、转让、互换、出资、赠与、抵押等，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_b31370d62281_34 (e : Evidence) :
    review check_b31370d62281_34 e = success check_b31370d62281_34.mode ↔
    e.scope check_b31370d62281_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b31370d62281_34.authority = .yes ∧ e.version check_b31370d62281_34.authority = .yes ∧
    route check_b31370d62281_34 e = .yes ∧ e.performed check_b31370d62281_34.act = .yes ∧
    e.conformity check_b31370d62281_34.authority check_b31370d62281_34.act = .yes :=
  success_iff check_b31370d62281_34 e
example : tests check_b31370d62281_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第十四条（节选）　国有企业、集体企业以及事业单位的工会主席、副主席任职期间的待遇，按照国家和本省有关规定执行。
按明文援引核对办理
-/
def check_78619d819541_14 : Rule :=
  ⟨"国有企业、集体企业以及事业单位的工会主席、副主席任职期间的待遇，", "按照", "国家和本省有关规定", "执行", .direct⟩
theorem rule_78619d819541_14 (e : Evidence) :
    review check_78619d819541_14 e = success check_78619d819541_14.mode ↔
    e.scope check_78619d819541_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_78619d819541_14.authority = .yes ∧ e.version check_78619d819541_14.authority = .yes ∧
    route check_78619d819541_14 e = .yes ∧ e.performed check_78619d819541_14.act = .yes ∧
    e.conformity check_78619d819541_14.authority check_78619d819541_14.act = .yes :=
  success_iff check_78619d819541_14 e
example : tests check_78619d819541_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第十二条（节选）　森林资源权属的确认和登记、国有和集体林权流转以及林地、林木征收征用补偿、林地、林木所有权和使用权争议处理，依照《中华人民共和国民法典》《中华人民共和国森林法》《中华人民共和国土地管理法》及相关法律、行政法规的规定执行。
按明文援引核对办理
-/
def check_f705b04fed9c_12 : Rule :=
  ⟨"森林资源权属的确认和登记、国有和集体林权流转以及林地、林木征收征用补偿、林地、林木所有权和使用权争议处理，", "依照", "《中华人民共和国民法典》《中华人民共和国森林法》《中华人民共和国土地管理法》及相关法律、行政法规的规定", "执行", .direct⟩
theorem rule_f705b04fed9c_12 (e : Evidence) :
    review check_f705b04fed9c_12 e = success check_f705b04fed9c_12.mode ↔
    e.scope check_f705b04fed9c_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f705b04fed9c_12.authority = .yes ∧ e.version check_f705b04fed9c_12.authority = .yes ∧
    route check_f705b04fed9c_12 e = .yes ∧ e.performed check_f705b04fed9c_12.act = .yes ∧
    e.conformity check_f705b04fed9c_12.authority check_f705b04fed9c_12.act = .yes :=
  success_iff check_f705b04fed9c_12 e
example : tests check_f705b04fed9c_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第二十三条（节选）　占用林地的单位应当按规定缴纳森林植被恢复费，具体缴纳标准由省人民政府财政部门会同林业主管部门按照国家相关规定制定。
按明文援引核对办理
-/
def check_f705b04fed9c_23 : Rule :=
  ⟨"占用林地的单位应当按规定缴纳森林植被恢复费，具体缴纳标准由省人民政府财政部门会同林业主管部门", "按照", "国家相关规定", "制定", .direct⟩
theorem rule_f705b04fed9c_23 (e : Evidence) :
    review check_f705b04fed9c_23 e = success check_f705b04fed9c_23.mode ↔
    e.scope check_f705b04fed9c_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f705b04fed9c_23.authority = .yes ∧ e.version check_f705b04fed9c_23.authority = .yes ∧
    route check_f705b04fed9c_23 e = .yes ∧ e.performed check_f705b04fed9c_23.act = .yes ∧
    e.conformity check_f705b04fed9c_23.authority check_f705b04fed9c_23.act = .yes :=
  success_iff check_f705b04fed9c_23 e
example : tests check_f705b04fed9c_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第六条（节选）　矿山建设工程项目的初步设计审查和竣工验收，必须按照《实施条例》的有关规定进行。
按明文援引核对办理
-/
def check_921601252106_6 : Rule :=
  ⟨"矿山建设工程项目的初步设计审查和竣工验收，必须", "按照", "《实施条例》的有关规定", "进行", .direct⟩
theorem rule_921601252106_6 (e : Evidence) :
    review check_921601252106_6 e = success check_921601252106_6.mode ↔
    e.scope check_921601252106_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_921601252106_6.authority = .yes ∧ e.version check_921601252106_6.authority = .yes ∧
    route check_921601252106_6 e = .yes ∧ e.performed check_921601252106_6.act = .yes ∧
    e.conformity check_921601252106_6.authority check_921601252106_6.act = .yes :=
  success_iff check_921601252106_6 e
example : tests check_921601252106_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第五条（节选）　举行集会、游行、示威必须依照集会游行示威法和本办法的规定，向主管机关提出申请并获得许可。
按明文援引核对办理
-/
def check_2076942d25df_5 : Rule :=
  ⟨"举行集会、游行、示威必须", "依照", "集会游行示威法和本办法的规定", "向主管机关提出申请并获得许可", .direct⟩
theorem rule_2076942d25df_5 (e : Evidence) :
    review check_2076942d25df_5 e = success check_2076942d25df_5.mode ↔
    e.scope check_2076942d25df_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2076942d25df_5.authority = .yes ∧ e.version check_2076942d25df_5.authority = .yes ∧
    route check_2076942d25df_5 e = .yes ∧ e.performed check_2076942d25df_5.act = .yes ∧
    e.conformity check_2076942d25df_5.authority check_2076942d25df_5.act = .yes :=
  success_iff check_2076942d25df_5 e
example : tests check_2076942d25df_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第十七条（节选）　从事林木种苗生产经营的单位和个人，应当按照《中华人民共和国种子法》的规定，向县级以上林业主管部门申请核发林木种子生产经营许可证。
按明文援引核对办理
-/
def check_72699bfb0296_17 : Rule :=
  ⟨"从事林木种苗生产经营的单位和个人，应当", "按照", "《中华人民共和国种子法》的规定", "向县级以上林业主管部门申请核发林木种子生产经营许可证", .direct⟩
theorem rule_72699bfb0296_17 (e : Evidence) :
    review check_72699bfb0296_17 e = success check_72699bfb0296_17.mode ↔
    e.scope check_72699bfb0296_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_72699bfb0296_17.authority = .yes ∧ e.version check_72699bfb0296_17.authority = .yes ∧
    route check_72699bfb0296_17 e = .yes ∧ e.performed check_72699bfb0296_17.act = .yes ∧
    e.conformity check_72699bfb0296_17.authority check_72699bfb0296_17.act = .yes :=
  success_iff check_72699bfb0296_17 e
example : tests check_72699bfb0296_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第二十三条（节选）　因特殊情况需要提前或者延期向有关档案馆移交档案的，按照国家相关规定办理。
按明文援引核对办理
-/
def check_bc9a48e43f00_23 : Rule :=
  ⟨"因特殊情况需要提前或者延期向有关档案馆移交档案的，", "按照", "国家相关规定", "办理", .direct⟩
theorem rule_bc9a48e43f00_23 (e : Evidence) :
    review check_bc9a48e43f00_23 e = success check_bc9a48e43f00_23.mode ↔
    e.scope check_bc9a48e43f00_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bc9a48e43f00_23.authority = .yes ∧ e.version check_bc9a48e43f00_23.authority = .yes ∧
    route check_bc9a48e43f00_23 e = .yes ∧ e.performed check_bc9a48e43f00_23.act = .yes ∧
    e.conformity check_bc9a48e43f00_23.authority check_bc9a48e43f00_23.act = .yes :=
  success_iff check_bc9a48e43f00_23 e
example : tests check_bc9a48e43f00_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第三十二条（节选）　残疾人就业保障金的征收和管理，按照国家和本省有关规定执行。
按明文援引核对办理
-/
def check_f9605f80d088_32 : Rule :=
  ⟨"残疾人就业保障金的征收和管理，", "按照", "国家和本省有关规定", "执行", .direct⟩
theorem rule_f9605f80d088_32 (e : Evidence) :
    review check_f9605f80d088_32 e = success check_f9605f80d088_32.mode ↔
    e.scope check_f9605f80d088_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f9605f80d088_32.authority = .yes ∧ e.version check_f9605f80d088_32.authority = .yes ∧
    route check_f9605f80d088_32 e = .yes ∧ e.performed check_f9605f80d088_32.act = .yes ∧
    e.conformity check_f9605f80d088_32.authority check_f9605f80d088_32.act = .yes :=
  success_iff check_f9605f80d088_32 e
example : tests check_f9605f80d088_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第十七条（节选）　直接取用流域水资源的单位和个人，应当依照规定申请领取取水许可证，并缴纳水资源费，取得取水权。
按明文援引核对办理
-/
def check_ae6cbba6408a_17 : Rule :=
  ⟨"直接取用流域水资源的单位和个人，应当", "依照", "规定", "申请领取取水许可证，并缴纳水资源费，取得取水权", .direct⟩
theorem rule_ae6cbba6408a_17 (e : Evidence) :
    review check_ae6cbba6408a_17 e = success check_ae6cbba6408a_17.mode ↔
    e.scope check_ae6cbba6408a_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ae6cbba6408a_17.authority = .yes ∧ e.version check_ae6cbba6408a_17.authority = .yes ∧
    route check_ae6cbba6408a_17 e = .yes ∧ e.performed check_ae6cbba6408a_17.act = .yes ∧
    e.conformity check_ae6cbba6408a_17.authority check_ae6cbba6408a_17.act = .yes :=
  success_iff check_ae6cbba6408a_17 e
example : tests check_ae6cbba6408a_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第二十一条（节选）　前款规定的红色资源已被认定为可移动革命文物的，按照馆藏文物有关规定执行。
按明文援引核对办理
-/
def check_746700117999_21 : Rule :=
  ⟨"前款规定的红色资源已被认定为可移动革命文物的，", "按照", "馆藏文物有关规定", "执行", .direct⟩
theorem rule_746700117999_21 (e : Evidence) :
    review check_746700117999_21 e = success check_746700117999_21.mode ↔
    e.scope check_746700117999_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_746700117999_21.authority = .yes ∧ e.version check_746700117999_21.authority = .yes ∧
    route check_746700117999_21 e = .yes ∧ e.performed check_746700117999_21.act = .yes ∧
    e.conformity check_746700117999_21.authority check_746700117999_21.act = .yes :=
  success_iff check_746700117999_21 e
example : tests check_746700117999_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第二十条（节选）　老年人无劳动能力、无生活来源、无赡养人和扶养人，或者其赡养人和扶养人确无赡养能力或者扶养能力的，由各级人民政府依照有关规定给予供养或者救助。
按明文援引核对办理
-/
def check_7f384622ee36_20 : Rule :=
  ⟨"老年人无劳动能力、无生活来源、无赡养人和扶养人，或者其赡养人和扶养人确无赡养能力或者扶养能力的，由各级人民政府", "依照", "有关规定", "给予供养或者救助", .direct⟩
theorem rule_7f384622ee36_20 (e : Evidence) :
    review check_7f384622ee36_20 e = success check_7f384622ee36_20.mode ↔
    e.scope check_7f384622ee36_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7f384622ee36_20.authority = .yes ∧ e.version check_7f384622ee36_20.authority = .yes ∧
    route check_7f384622ee36_20 e = .yes ∧ e.performed check_7f384622ee36_20.act = .yes ∧
    e.conformity check_7f384622ee36_20.authority check_7f384622ee36_20.act = .yes :=
  success_iff check_7f384622ee36_20 e
example : tests check_7f384622ee36_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第三十四条（节选）　区域性、行业性职工代表大会的组织制度、职权、工作机构职责、职工代表的构成和人数等参照企业、事业单位、社会组织职工代表大会相关规定执行。
按参照援引核对办理
-/
def check_90463e8bf2b2_34 : Rule :=
  ⟨"区域性、行业性职工代表大会的组织制度、职权、工作机构职责、职工代表的构成和人数等", "参照", "企业、事业单位、社会组织职工代表大会相关规定", "执行", .analogous⟩
theorem rule_90463e8bf2b2_34 (e : Evidence) :
    review check_90463e8bf2b2_34 e = success check_90463e8bf2b2_34.mode ↔
    e.scope check_90463e8bf2b2_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_90463e8bf2b2_34.authority = .yes ∧ e.version check_90463e8bf2b2_34.authority = .yes ∧
    route check_90463e8bf2b2_34 e = .yes ∧ e.performed check_90463e8bf2b2_34.act = .yes ∧
    e.conformity check_90463e8bf2b2_34.authority check_90463e8bf2b2_34.act = .yes :=
  success_iff check_90463e8bf2b2_34 e
example : tests check_90463e8bf2b2_34 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第十七条（节选）　自然保护区的内部未分区的，依照本条例有关核心区和缓冲区的规定管理。
按明文援引核对办理
-/
def check_a20a495ffee9_17 : Rule :=
  ⟨"自然保护区的内部未分区的，", "依照", "本条例有关核心区和缓冲区的规定", "管理", .direct⟩
theorem rule_a20a495ffee9_17 (e : Evidence) :
    review check_a20a495ffee9_17 e = success check_a20a495ffee9_17.mode ↔
    e.scope check_a20a495ffee9_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a20a495ffee9_17.authority = .yes ∧ e.version check_a20a495ffee9_17.authority = .yes ∧
    route check_a20a495ffee9_17 e = .yes ∧ e.performed check_a20a495ffee9_17.act = .yes ∧
    e.conformity check_a20a495ffee9_17.authority check_a20a495ffee9_17.act = .yes :=
  success_iff check_a20a495ffee9_17 e
example : tests check_a20a495ffee9_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第六条（节选）　草原权属的确认和登记、草原承包经营及承包经营权的流转、草原所有权和使用权的争议处理等，依照《中华人民共和国民法典》《中华人民共和国草原法》《中华人民共和国农村土地承包法》等法律、行政法规的规定执行。
按明文援引核对办理
-/
def check_5b8b8f54d7cc_6 : Rule :=
  ⟨"草原权属的确认和登记、草原承包经营及承包经营权的流转、草原所有权和使用权的争议处理等，", "依照", "《中华人民共和国民法典》《中华人民共和国草原法》《中华人民共和国农村土地承包法》等法律、行政法规的规定", "执行", .direct⟩
theorem rule_5b8b8f54d7cc_6 (e : Evidence) :
    review check_5b8b8f54d7cc_6 e = success check_5b8b8f54d7cc_6.mode ↔
    e.scope check_5b8b8f54d7cc_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5b8b8f54d7cc_6.authority = .yes ∧ e.version check_5b8b8f54d7cc_6.authority = .yes ∧
    route check_5b8b8f54d7cc_6 e = .yes ∧ e.performed check_5b8b8f54d7cc_6.act = .yes ∧
    e.conformity check_5b8b8f54d7cc_6.authority check_5b8b8f54d7cc_6.act = .yes :=
  success_iff check_5b8b8f54d7cc_6 e
example : tests check_5b8b8f54d7cc_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第十一条（节选）　省人民政府和边境所在地市、县人民政府应当对配合、协助开展边境管理相关工作的公民和组织给予鼓励和支持，对作出突出贡献的公民和组织按照有关规定给予表彰、奖励。
按明文援引核对办理
-/
def check_1ee18854a5aa_11 : Rule :=
  ⟨"省人民政府和边境所在地市、县人民政府应当对配合、协助开展边境管理相关工作的公民和组织给予鼓励和支持，对作出突出贡献的公民和组织", "按照", "有关规定", "给予表彰、奖励", .direct⟩
theorem rule_1ee18854a5aa_11 (e : Evidence) :
    review check_1ee18854a5aa_11 e = success check_1ee18854a5aa_11.mode ↔
    e.scope check_1ee18854a5aa_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1ee18854a5aa_11.authority = .yes ∧ e.version check_1ee18854a5aa_11.authority = .yes ∧
    route check_1ee18854a5aa_11 e = .yes ∧ e.performed check_1ee18854a5aa_11.act = .yes ∧
    e.conformity check_1ee18854a5aa_11.authority check_1ee18854a5aa_11.act = .yes :=
  success_iff check_1ee18854a5aa_11 e
example : tests check_1ee18854a5aa_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第二十五条（节选）　注册登记的重型、中型货车和挂车，应当按照规定在其侧面、后下部安装防撞装置。
按明文援引核对办理
-/
def check_00d78b626194_25 : Rule :=
  ⟨"注册登记的重型、中型货车和挂车，应当", "按照", "规定", "在其侧面、后下部安装防撞装置", .direct⟩
theorem rule_00d78b626194_25 (e : Evidence) :
    review check_00d78b626194_25 e = success check_00d78b626194_25.mode ↔
    e.scope check_00d78b626194_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_00d78b626194_25.authority = .yes ∧ e.version check_00d78b626194_25.authority = .yes ∧
    route check_00d78b626194_25 e = .yes ∧ e.performed check_00d78b626194_25.act = .yes ∧
    e.conformity check_00d78b626194_25.authority check_00d78b626194_25.act = .yes :=
  success_iff check_00d78b626194_25 e
example : tests check_00d78b626194_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第三十九条（节选）　区域性、行业性集体合同协商要求的提出以及协商、订立、履行、变更、解除和终止等事项，依照本条例的有关规定执行。
按明文援引核对办理
-/
def check_b260650b176f_39 : Rule :=
  ⟨"区域性、行业性集体合同协商要求的提出以及协商、订立、履行、变更、解除和终止等事项，", "依照", "本条例的有关规定", "执行", .direct⟩
theorem rule_b260650b176f_39 (e : Evidence) :
    review check_b260650b176f_39 e = success check_b260650b176f_39.mode ↔
    e.scope check_b260650b176f_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b260650b176f_39.authority = .yes ∧ e.version check_b260650b176f_39.authority = .yes ∧
    route check_b260650b176f_39 e = .yes ∧ e.performed check_b260650b176f_39.act = .yes ∧
    e.conformity check_b260650b176f_39.authority check_b260650b176f_39.act = .yes :=
  success_iff check_b260650b176f_39 e
example : tests check_b260650b176f_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第四十五条（节选）　专项集体合同协商代表的产生、协商要求的提出以及协商、订立、履行、变更、解除和终止等事项，依照本条例的有关规定执行。
按明文援引核对办理
-/
def check_b260650b176f_45 : Rule :=
  ⟨"专项集体合同协商代表的产生、协商要求的提出以及协商、订立、履行、变更、解除和终止等事项，", "依照", "本条例的有关规定", "执行", .direct⟩
theorem rule_b260650b176f_45 (e : Evidence) :
    review check_b260650b176f_45 e = success check_b260650b176f_45.mode ↔
    e.scope check_b260650b176f_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b260650b176f_45.authority = .yes ∧ e.version check_b260650b176f_45.authority = .yes ∧
    route check_b260650b176f_45 e = .yes ∧ e.performed check_b260650b176f_45.act = .yes ∧
    e.conformity check_b260650b176f_45.authority check_b260650b176f_45.act = .yes :=
  success_iff check_b260650b176f_45 e
example : tests check_b260650b176f_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第五十三条（节选）　中小学生校外托餐场所、社区老年人日间照料餐厅等机构的监督管理参照本条例小餐饮的有关规定执行。
按参照援引核对办理
-/
def check_7331dedaea1a_53 : Rule :=
  ⟨"中小学生校外托餐场所、社区老年人日间照料餐厅等机构的监督管理", "参照", "本条例小餐饮的有关规定", "执行", .analogous⟩
theorem rule_7331dedaea1a_53 (e : Evidence) :
    review check_7331dedaea1a_53 e = success check_7331dedaea1a_53.mode ↔
    e.scope check_7331dedaea1a_53.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7331dedaea1a_53.authority = .yes ∧ e.version check_7331dedaea1a_53.authority = .yes ∧
    route check_7331dedaea1a_53 e = .yes ∧ e.performed check_7331dedaea1a_53.act = .yes ∧
    e.conformity check_7331dedaea1a_53.authority check_7331dedaea1a_53.act = .yes :=
  success_iff check_7331dedaea1a_53 e
example : tests check_7331dedaea1a_53 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
