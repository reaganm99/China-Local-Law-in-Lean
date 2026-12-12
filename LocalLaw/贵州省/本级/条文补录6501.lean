import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第十九条（节选）　协商不成的，由上一级气象主管机构商相关地人民政府开展跨区域联动作业。
明示承办与办理环节
-/
def check_ee558237ce8d_19 : Rule :=
  ⟨"协商不成的，", false, .government, "上一级气象主管机构商相关地人民政府", .operation, "开展跨区域联动作业"⟩
theorem rule_ee558237ce8d_19 (e : Evidence) :
    review check_ee558237ce8d_19 e = .matched ↔ confirmed check_ee558237ce8d_19 e :=
  matched_iff check_ee558237ce8d_19 e
example : tests check_ee558237ce8d_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第十一条（节选）　议案内容不属于省人民代表大会职权范围的,由大会主席团决定作为建议处理。
明示承办与办理环节
-/
def check_50fde4d989b9_11 : Rule :=
  ⟨"议案内容不属于省人民代表大会职权范围的,", false, .presidium, "大会主席团", .decision, "决定作为建议处理"⟩
theorem rule_50fde4d989b9_11 (e : Evidence) :
    review check_50fde4d989b9_11 e = .matched ↔ confirmed check_50fde4d989b9_11 e :=
  matched_iff check_50fde4d989b9_11 e
example : tests check_50fde4d989b9_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第五条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_98c09cfc92aa_5 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_98c09cfc92aa_5 (e : Evidence) :
    review check_98c09cfc92aa_5 e = .matched ↔ confirmed check_98c09cfc92aa_5 e :=
  matched_iff check_98c09cfc92aa_5 e
example : tests check_98c09cfc92aa_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第十四条（节选）　预备会议由省人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_98c09cfc92aa_14 : Rule :=
  ⟨"预备会议", false, .standing, "省人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_98c09cfc92aa_14 (e : Evidence) :
    review check_98c09cfc92aa_14 e = .matched ↔ confirmed check_98c09cfc92aa_14 e :=
  matched_iff check_98c09cfc92aa_14 e
example : tests check_98c09cfc92aa_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第四十七条（节选）　工作报告、国民经济和社会发展计划、省级预算未获省人民代表大会全体会议表决通过的，处理办法由主席团决定。
明示承办与办理环节
-/
def check_98c09cfc92aa_47 : Rule :=
  ⟨"工作报告、国民经济和社会发展计划、省级预算未获省人民代表大会全体会议表决通过的，处理办法", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_98c09cfc92aa_47 (e : Evidence) :
    review check_98c09cfc92aa_47 e = .matched ↔ confirmed check_98c09cfc92aa_47 e :=
  matched_iff check_98c09cfc92aa_47 e
example : tests check_98c09cfc92aa_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第五十四条（节选）　省人民代表大会常务委员会组成人员、专门委员会组成人员的省人民代表大会代表资格被选举单位罢免的，其省人民代表大会常务委员会组成人员、专门委员会组成人员的职务即相应撤销，由主席团予以公告，
明示承办与办理环节
-/
def check_98c09cfc92aa_54 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会组成人员的省人民代表大会代表资格被选举单位罢免的，其省人民代表大会常务委员会组成人员、专门委员会组成人员的职务即相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_98c09cfc92aa_54 (e : Evidence) :
    review check_98c09cfc92aa_54 e = .matched ↔ confirmed check_98c09cfc92aa_54 e :=
  matched_iff check_98c09cfc92aa_54 e
example : tests check_98c09cfc92aa_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第五十九条（节选）　质询案以书面形式答复的，受质询机关的主要负责人应当签署，由主席团印发会议或者印发提质询案的代表。
明示承办与办理环节
-/
def check_98c09cfc92aa_59 : Rule :=
  ⟨"质询案以书面形式答复的，受质询机关的主要负责人应当签署，", false, .presidium, "主席团", .publication, "印发会议或者印发提质询案的代表"⟩
theorem rule_98c09cfc92aa_59 (e : Evidence) :
    review check_98c09cfc92aa_59 e = .matched ↔ confirmed check_98c09cfc92aa_59 e :=
  matched_iff check_98c09cfc92aa_59 e
example : tests check_98c09cfc92aa_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第二十六条（节选）　经营者因价格违法行为向消费者或者其他经营者多收价款的，由县级以上人民政府价格主管部门责令限期退还；
明示承办与办理环节
-/
def check_8eee5ecba6a4_26 : Rule :=
  ⟨"经营者因价格违法行为向消费者或者其他经营者多收价款的，", false, .department, "县级以上人民政府价格主管部门", .order, "责令限期退还"⟩
theorem rule_8eee5ecba6a4_26 (e : Evidence) :
    review check_8eee5ecba6a4_26 e = .matched ↔ confirmed check_8eee5ecba6a4_26 e :=
  matched_iff check_8eee5ecba6a4_26 e
example : tests check_8eee5ecba6a4_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第三十条（节选）　本条例所规定罚款的具体执行标准，由省人民政府规定。
明示承办与办理环节
-/
def check_8eee5ecba6a4_30 : Rule :=
  ⟨"本条例所规定罚款的具体执行标准，", false, .government, "省人民政府", .decision, "规定"⟩
theorem rule_8eee5ecba6a4_30 (e : Evidence) :
    review check_8eee5ecba6a4_30 e = .matched ↔ confirmed check_8eee5ecba6a4_30 e :=
  matched_iff check_8eee5ecba6a4_30 e
example : tests check_8eee5ecba6a4_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第三十六条（节选）　违反本条例第三十三条第二款规定，采取谎报、伪造等欺骗手段变更民族成份的，由有关部门依法处理，
明示承办与办理环节
-/
def check_35fdb7b54d77_36 : Rule :=
  ⟨"违反本条例第三十三条第二款规定，采取谎报、伪造等欺骗手段变更民族成份的，", false, .department, "有关部门", .response, "依法处理"⟩
theorem rule_35fdb7b54d77_36 (e : Evidence) :
    review check_35fdb7b54d77_36 e = .matched ↔ confirmed check_35fdb7b54d77_36 e :=
  matched_iff check_35fdb7b54d77_36 e
example : tests check_35fdb7b54d77_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第四十五条（节选）　财政资金资助的科技项目的承担单位未依照本条例规定提交科技报告和科技信息目录的，由组织实施项目的政府有关部门、管理机构责令其限期改正；
明示承办与办理环节
-/
def check_cbe903034ad2_45 : Rule :=
  ⟨"财政资金资助的科技项目的承担单位未依照本条例规定提交科技报告和科技信息目录的，", false, .organization, "组织", .operation, "实施项目的政府有关部门、管理机构责令其限期改正"⟩
theorem rule_cbe903034ad2_45 (e : Evidence) :
    review check_cbe903034ad2_45 e = .matched ↔ confirmed check_cbe903034ad2_45 e :=
  matched_iff check_cbe903034ad2_45 e
example : tests check_cbe903034ad2_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第四十八条（节选）　研究开发机构、高等院校的职务科技成果转化、转移后，研究开发机构、高等院校未依照本条例规定给予完成、转化职务科技成果做出重要贡献的人员奖励或者报酬的，由其主管部门责令其限期改正；
明示承办与办理环节
-/
def check_cbe903034ad2_48 : Rule :=
  ⟨"研究开发机构、高等院校的职务科技成果转化、转移后，研究开发机构、高等院校未依照本条例规定给予完成、转化职务科技成果做出重要贡献的人员奖励或者报酬的，", false, .department, "其主管部门", .order, "责令其限期改正"⟩
theorem rule_cbe903034ad2_48 (e : Evidence) :
    review check_cbe903034ad2_48 e = .matched ↔ confirmed check_cbe903034ad2_48 e :=
  matched_iff check_cbe903034ad2_48 e
example : tests check_cbe903034ad2_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第四十九条（节选）　研究开发机构、高等院校未依照本条例规定通知科技成果完成人参与科技成果转化定价协商的，由其主管部门责令其限期改正，
明示承办与办理环节
-/
def check_cbe903034ad2_49 : Rule :=
  ⟨"研究开发机构、高等院校未依照本条例规定通知科技成果完成人参与科技成果转化定价协商的，", false, .department, "其主管部门", .order, "责令其限期改正"⟩
theorem rule_cbe903034ad2_49 (e : Evidence) :
    review check_cbe903034ad2_49 e = .matched ↔ confirmed check_cbe903034ad2_49 e :=
  matched_iff check_cbe903034ad2_49 e
example : tests check_cbe903034ad2_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第十七条（节选）　公证机构之间因管辖发生争议的，由其共同的上级司法行政部门指定管辖。
明示承办与办理环节
-/
def check_a9b8c7ab3dbf_17 : Rule :=
  ⟨"公证机构之间因管辖发生争议的，", false, .department, "其共同的上级司法行政部门", .decision, "指定管辖"⟩
theorem rule_a9b8c7ab3dbf_17 (e : Evidence) :
    review check_a9b8c7ab3dbf_17 e = .matched ↔ confirmed check_a9b8c7ab3dbf_17 e :=
  matched_iff check_a9b8c7ab3dbf_17 e
example : tests check_a9b8c7ab3dbf_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第三十三条（节选）　违反本条例第二十二条规定的，由当地人民政府责令其退还并赔偿经济损失，
明示承办与办理环节
-/
def check_84fb2e1917f4_33 : Rule :=
  ⟨"违反本条例第二十二条规定的，", false, .government, "当地人民政府", .order, "责令其退还并赔偿经济损失"⟩
theorem rule_84fb2e1917f4_33 (e : Evidence) :
    review check_84fb2e1917f4_33 e = .matched ↔ confirmed check_84fb2e1917f4_33 e :=
  matched_iff check_84fb2e1917f4_33 e
example : tests check_84fb2e1917f4_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第二十八条（节选）　违反本条例第十四条规定的，由市场监管部门责令停止经销，
明示承办与办理环节
-/
def check_ab3ae86e2ad9_28 : Rule :=
  ⟨"违反本条例第十四条规定的，", false, .department, "市场监管部门", .order, "责令停止经销"⟩
theorem rule_ab3ae86e2ad9_28 (e : Evidence) :
    review check_ab3ae86e2ad9_28 e = .matched ↔ confirmed check_ab3ae86e2ad9_28 e :=
  matched_iff check_ab3ae86e2ad9_28 e
example : tests check_ab3ae86e2ad9_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第三十四条（节选）　因建设工程移植古树名木大树的，移植费用和移植后5年内的养护费用由建设单位承担。
明示承办与办理环节
-/
def check_e79eae5b1b8a_34 : Rule :=
  ⟨"因建设工程移植古树名木大树的，移植费用和移植后5年内的养护费用", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_e79eae5b1b8a_34 (e : Evidence) :
    review check_e79eae5b1b8a_34 e = .matched ↔ confirmed check_e79eae5b1b8a_34 e :=
  matched_iff check_e79eae5b1b8a_34 e
example : tests check_e79eae5b1b8a_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第六条（节选）　省、市、州人大常委会副秘书长，人大常委会办事机构和法制工作委员会、预算工作委员会、代表工作委员会等工作机构负责人，由本级人大常委会主任会议提请本级人大常委会任免。
明示承办与办理环节
-/
def check_9cd7689d1c35_6 : Rule :=
  ⟨"省、市、州人大常委会副秘书长，人大常委会办事机构和法制工作委员会、预算工作委员会、代表工作委员会等工作机构负责人，", false, .meeting, "本级人大常委会主任会议", .submission, "提请本级人大常委会任免"⟩
theorem rule_9cd7689d1c35_6 (e : Evidence) :
    review check_9cd7689d1c35_6 e = .matched ↔ confirmed check_9cd7689d1c35_6 e :=
  matched_iff check_9cd7689d1c35_6 e
example : tests check_9cd7689d1c35_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第十六条（节选）　在人民代表大会闭会期间，撤换省高级人民法院院长的职务，由省人大常委会主任会议提请省人大常委会决定，
明示承办与办理环节
-/
def check_9cd7689d1c35_16 : Rule :=
  ⟨"在人民代表大会闭会期间，撤换省高级人民法院院长的职务，", false, .meeting, "省人大常委会主任会议", .submission, "提请省人大常委会决定"⟩
theorem rule_9cd7689d1c35_16 (e : Evidence) :
    review check_9cd7689d1c35_16 e = .matched ↔ confirmed check_9cd7689d1c35_16 e :=
  matched_iff check_9cd7689d1c35_16 e
example : tests check_9cd7689d1c35_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第五十八条（节选）　违反本条例第四十一条规定的，由县级以上人民政府责令限期搬迁，
明示承办与办理环节
-/
def check_b581e6e7ef0b_58 : Rule :=
  ⟨"违反本条例第四十一条规定的，", false, .government, "县级以上人民政府", .order, "责令限期搬迁"⟩
theorem rule_b581e6e7ef0b_58 (e : Evidence) :
    review check_b581e6e7ef0b_58 e = .matched ↔ confirmed check_b581e6e7ef0b_58 e :=
  matched_iff check_b581e6e7ef0b_58 e
example : tests check_b581e6e7ef0b_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第十条（节选）　设立国有林场的森林、林木、林地的具体规模，由省人民政府林业主管部门确定。
明示承办与办理环节
-/
def check_d2f6205bd09d_10 : Rule :=
  ⟨"设立国有林场的森林、林木、林地的具体规模，", false, .department, "省人民政府林业主管部门", .decision, "确定"⟩
theorem rule_d2f6205bd09d_10 (e : Evidence) :
    review check_d2f6205bd09d_10 e = .matched ↔ confirmed check_d2f6205bd09d_10 e :=
  matched_iff check_d2f6205bd09d_10 e
example : tests check_d2f6205bd09d_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第十一条（节选）　设立国有林场，由其所在地县级以上人民政府林业主管部门提出建场申请书、可行性报告和设计文件、土地权属证明，
明示承办与办理环节
-/
def check_d2f6205bd09d_11 : Rule :=
  ⟨"设立国有林场，", false, .department, "其所在地县级以上人民政府林业主管部门", .drafting, "提出建场申请书、可行性报告和设计文件、土地权属证明"⟩
theorem rule_d2f6205bd09d_11 (e : Evidence) :
    review check_d2f6205bd09d_11 e = .matched ↔ confirmed check_d2f6205bd09d_11 e :=
  matched_iff check_d2f6205bd09d_11 e
example : tests check_d2f6205bd09d_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第四十条（节选）　一般经一次常务委员会会议审议后，由主任会议提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_3f94a88eb82f_40 : Rule :=
  ⟨"一般经一次常务委员会会议审议后，", false, .meeting, "主任会议", .submission, "提请常务委员会全体会议表决"⟩
theorem rule_3f94a88eb82f_40 (e : Evidence) :
    review check_3f94a88eb82f_40 e = .matched ↔ confirmed check_3f94a88eb82f_40 e :=
  matched_iff check_3f94a88eb82f_40 e
example : tests check_3f94a88eb82f_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第四十五条（节选）　省人民代表大会及其常务委员会制定的地方性法规，需要进一步明确具体含义或者法规制定后出现新的情况，需要明确适用依据的，由省人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_3f94a88eb82f_45 : Rule :=
  ⟨"省人民代表大会及其常务委员会制定的地方性法规，需要进一步明确具体含义或者法规制定后出现新的情况，需要明确适用依据的，", false, .standing, "省人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_3f94a88eb82f_45 (e : Evidence) :
    review check_3f94a88eb82f_45 e = .matched ↔ confirmed check_3f94a88eb82f_45 e :=
  matched_iff check_3f94a88eb82f_45 e
example : tests check_3f94a88eb82f_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第十条（节选）　基本农田划区定界后，由省人民政府组织本级国土资源行政部门和农业行政部门验收确认，
明示承办与办理环节
-/
def check_a5f4787c5811_10 : Rule :=
  ⟨"基本农田划区定界后，", false, .government, "省人民政府", .operation, "组织本级国土资源行政部门和农业行政部门验收确认"⟩
theorem rule_a5f4787c5811_10 (e : Evidence) :
    review check_a5f4787c5811_10 e = .matched ↔ confirmed check_a5f4787c5811_10 e :=
  matched_iff check_a5f4787c5811_10 e
example : tests check_a5f4787c5811_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第三十九条（节选）　县级以上的地方各级人民代表大会代表在闭会期间执行代表职务所需各项费用，由该级人民代表大会常务委员会办事机构编制年度预算，
明示承办与办理环节
-/
def check_e614d2d8eabb_39 : Rule :=
  ⟨"县级以上的地方各级人民代表大会代表在闭会期间执行代表职务所需各项费用，", false, .agency, "该级人民代表大会常务委员会办事机构", .drafting, "编制年度预算"⟩
theorem rule_e614d2d8eabb_39 (e : Evidence) :
    review check_e614d2d8eabb_39 e = .matched ↔ confirmed check_e614d2d8eabb_39 e :=
  matched_iff check_e614d2d8eabb_39 e
example : tests check_e614d2d8eabb_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第四十条（节选）　年度代表工作计划由主任会议通过，
明示承办与办理环节
-/
def check_e614d2d8eabb_40 : Rule :=
  ⟨"年度代表工作计划", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_e614d2d8eabb_40 (e : Evidence) :
    review check_e614d2d8eabb_40 e = .matched ↔ confirmed check_e614d2d8eabb_40 e :=
  matched_iff check_e614d2d8eabb_40 e
example : tests check_e614d2d8eabb_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第二十三条（节选）　取得烟草专卖零售许可证的企业或者个人违反本办法第十三条第三项、第四项、第六项规定的，由发证机关责令持证人暂停烟草专卖业务、进行整顿，
明示承办与办理环节
-/
def check_ed63417f03ac_23 : Rule :=
  ⟨"取得烟草专卖零售许可证的企业或者个人违反本办法第十三条第三项、第四项、第六项规定的，", false, .body, "发证机关", .order, "责令持证人暂停烟草专卖业务、进行整顿"⟩
theorem rule_ed63417f03ac_23 (e : Evidence) :
    review check_ed63417f03ac_23 e = .matched ↔ confirmed check_ed63417f03ac_23 e :=
  matched_iff check_ed63417f03ac_23 e
example : tests check_ed63417f03ac_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第十七条（节选）　政府投资的非经营性建设项目应当实行代建制度，由专业化的工程项目管理机构实施管理。
明示承办与办理环节
-/
def check_314e16b7b217_17 : Rule :=
  ⟨"政府投资的非经营性建设项目应当实行代建制度，", false, .agency, "专业化的工程项目管理机构", .operation, "实施管理"⟩
theorem rule_314e16b7b217_17 (e : Evidence) :
    review check_314e16b7b217_17 e = .matched ↔ confirmed check_314e16b7b217_17 e :=
  matched_iff check_314e16b7b217_17 e
example : tests check_314e16b7b217_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第四十八条（节选）　本省明令淘汰或者禁止使用的建设工程产品和技术目录由省人民政府制定并发布。
明示承办与办理环节
-/
def check_314e16b7b217_48 : Rule :=
  ⟨"本省明令淘汰或者禁止使用的建设工程产品和技术目录", false, .government, "省人民政府", .drafting, "制定并发布"⟩
theorem rule_314e16b7b217_48 (e : Evidence) :
    review check_314e16b7b217_48 e = .matched ↔ confirmed check_314e16b7b217_48 e :=
  matched_iff check_314e16b7b217_48 e
example : tests check_314e16b7b217_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第三条（节选）　国有企业、事业单位使用非财政性资金对工程建设项目外的货物和服务采购进行招标的，由其主管部门实施监督，
明示承办与办理环节
-/
def check_f3c80488bb5b_3 : Rule :=
  ⟨"国有企业、事业单位使用非财政性资金对工程建设项目外的货物和服务采购进行招标的，", false, .department, "其主管部门", .operation, "实施监督"⟩
theorem rule_f3c80488bb5b_3 (e : Evidence) :
    review check_f3c80488bb5b_3 e = .matched ↔ confirmed check_f3c80488bb5b_3 e :=
  matched_iff check_f3c80488bb5b_3 e
example : tests check_f3c80488bb5b_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第二十七条（节选）　电磁波宁静区周边已建无线电台（站）或者辐射无线电波的设施，对射电望远镜产生有害干扰的，应当采取有效措施消除有害干扰;无法消除有害干扰的，由所在地派出机构责令停止发射或者使用。
明示承办与办理环节
-/
def check_930d5c4b7697_27 : Rule :=
  ⟨"电磁波宁静区周边已建无线电台（站）或者辐射无线电波的设施，对射电望远镜产生有害干扰的，应当采取有效措施消除有害干扰;无法消除有害干扰的，", false, .agency, "所在地派出机构", .order, "责令停止发射或者使用"⟩
theorem rule_930d5c4b7697_27 (e : Evidence) :
    review check_930d5c4b7697_27 e = .matched ↔ confirmed check_930d5c4b7697_27 e :=
  matched_iff check_930d5c4b7697_27 e
example : tests check_930d5c4b7697_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第三十四条（节选）　因征地拆迁、城乡建设等项目建设需要拆除或者迁移重要无线电台（站）和无线电管理技术设施的，应当依法办理相关手续，迁移、重建费用由项目建设单位承担，
明示承办与办理环节
-/
def check_930d5c4b7697_34 : Rule :=
  ⟨"因征地拆迁、城乡建设等项目建设需要拆除或者迁移重要无线电台（站）和无线电管理技术设施的，应当依法办理相关手续，迁移、重建费用", false, .unit, "项目建设单位", .operation, "承担"⟩
theorem rule_930d5c4b7697_34 (e : Evidence) :
    review check_930d5c4b7697_34 e = .matched ↔ confirmed check_930d5c4b7697_34 e :=
  matched_iff check_930d5c4b7697_34 e
example : tests check_930d5c4b7697_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第八条（节选）　林地和林地上的森林、林木的所有权、使用权，由不动产登记机构统一登记造册，
明示承办与办理环节
-/
def check_8c6fef6b2cdb_8 : Rule :=
  ⟨"林地和林地上的森林、林木的所有权、使用权，", false, .agency, "不动产登记机构", .operation, "统一登记造册"⟩
theorem rule_8c6fef6b2cdb_8 (e : Evidence) :
    review check_8c6fef6b2cdb_8 e = .matched ↔ confirmed check_8c6fef6b2cdb_8 e :=
  matched_iff check_8c6fef6b2cdb_8 e
example : tests check_8c6fef6b2cdb_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第五十一条（节选）　新建、改建和扩建公共建筑、居住建筑、城市道路和居住区内道路、公共服务设施，不符合国家和省有关无障碍设施工程建设标准的，由住房和城乡建设等有关行政主管部门责令建设单位限期改正，
明示承办与办理环节
-/
def check_0cb752a9e8f6_51 : Rule :=
  ⟨"新建、改建和扩建公共建筑、居住建筑、城市道路和居住区内道路、公共服务设施，不符合国家和省有关无障碍设施工程建设标准的，", false, .department, "住房和城乡建设等有关行政主管部门", .order, "责令建设单位限期改正"⟩
theorem rule_0cb752a9e8f6_51 (e : Evidence) :
    review check_0cb752a9e8f6_51 e = .matched ↔ confirmed check_0cb752a9e8f6_51 e :=
  matched_iff check_0cb752a9e8f6_51 e
example : tests check_0cb752a9e8f6_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第二十二条（节选）　将应当火化的遗体土葬或者将骨灰装棺埋葬的，或者在公墓和农村公益性墓地以外的其他地方埋葬遗体、建造坟墓的，由民政部门责令当事人限期改正。
明示承办与办理环节
-/
def check_d2ece5196b79_22 : Rule :=
  ⟨"将应当火化的遗体土葬或者将骨灰装棺埋葬的，或者在公墓和农村公益性墓地以外的其他地方埋葬遗体、建造坟墓的，", false, .department, "民政部门", .order, "责令当事人限期改正"⟩
theorem rule_d2ece5196b79_22 (e : Evidence) :
    review check_d2ece5196b79_22 e = .matched ↔ confirmed check_d2ece5196b79_22 e :=
  matched_iff check_d2ece5196b79_22 e
example : tests check_d2ece5196b79_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文节选
第二十条（节选）　城乡规划、国家重点建设工程、重大区域性经济开发项目、区域产业结构调整以及大型风能、太阳能等气候资源开发利用项目，应当由各级气象主管机构组织进行气候可行性论证。
明示承办与办理环节
-/
def check_d084b077a4f8_20 : Rule :=
  ⟨"城乡规划、国家重点建设工程、重大区域性经济开发项目、区域产业结构调整以及大型风能、太阳能等气候资源开发利用项目，应当", false, .agency, "各级气象主管机构", .operation, "组织进行气候可行性论证"⟩
theorem rule_d084b077a4f8_20 (e : Evidence) :
    review check_d084b077a4f8_20 e = .matched ↔ confirmed check_d084b077a4f8_20 e :=
  matched_iff check_d084b077a4f8_20 e
example : tests check_d084b077a4f8_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第六条（节选）　县级以上人民政府有关行政部门对水利工程所有权、使用权、水资源使用权、土地使用权等进行确权登记，并由县级以上人民政府颁发相关权属证书。
明示承办与办理环节
-/
def check_7a1225cc6167_6 : Rule :=
  ⟨"县级以上人民政府有关行政部门对水利工程所有权、使用权、水资源使用权、土地使用权等进行确权登记，并", false, .government, "县级以上人民政府", .operation, "颁发相关权属证书"⟩
theorem rule_7a1225cc6167_6 (e : Evidence) :
    review check_7a1225cc6167_6 e = .matched ↔ confirmed check_7a1225cc6167_6 e :=
  matched_iff check_7a1225cc6167_6 e
example : tests check_7a1225cc6167_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第十二条（节选）　水利工程保护范围的划定，国有水利工程由管理单位提出方案，
明示承办与办理环节
-/
def check_7a1225cc6167_12 : Rule :=
  ⟨"水利工程保护范围的划定，国有水利工程", false, .unit, "管理单位", .drafting, "提出方案"⟩
theorem rule_7a1225cc6167_12 (e : Evidence) :
    review check_7a1225cc6167_12 e = .matched ↔ confirmed check_7a1225cc6167_12 e :=
  matched_iff check_7a1225cc6167_12 e
example : tests check_7a1225cc6167_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第十四条（节选）　国有水利工程管理范围的划定，由水利工程管理单位提出方案，
明示承办与办理环节
-/
def check_7a1225cc6167_14 : Rule :=
  ⟨"国有水利工程管理范围的划定，", false, .unit, "水利工程管理单位", .drafting, "提出方案"⟩
theorem rule_7a1225cc6167_14 (e : Evidence) :
    review check_7a1225cc6167_14 e = .matched ↔ confirmed check_7a1225cc6167_14 e :=
  matched_iff check_7a1225cc6167_14 e
example : tests check_7a1225cc6167_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第四十八条（节选）　已经建设的，由所在地县级人民政府责令限期搬迁。
明示承办与办理环节
-/
def check_065fd24002b8_48 : Rule :=
  ⟨"已经建设的，", false, .government, "所在地县级人民政府", .order, "责令限期搬迁"⟩
theorem rule_065fd24002b8_48 (e : Evidence) :
    review check_065fd24002b8_48 e = .matched ↔ confirmed check_065fd24002b8_48 e :=
  matched_iff check_065fd24002b8_48 e
example : tests check_065fd24002b8_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第十五条（节选）　法律援助机构之间因受理发生争议时，由共同的上一级司法行政部门的法律援助机构指定。
明示承办与办理环节
-/
def check_be512f61fbd4_15 : Rule :=
  ⟨"法律援助机构之间因受理发生争议时，", false, .agency, "共同的上一级司法行政部门的法律援助机构", .decision, "指定"⟩
theorem rule_be512f61fbd4_15 (e : Evidence) :
    review check_be512f61fbd4_15 e = .matched ↔ confirmed check_be512f61fbd4_15 e :=
  matched_iff check_be512f61fbd4_15 e
example : tests check_be512f61fbd4_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第六十九条（节选）　各级人民政府及有关部门未履行或者不正确履行本条例规定职责的，由有权机关责令限期改正；
明示承办与办理环节
-/
def check_662daf1c56b6_69 : Rule :=
  ⟨"各级人民政府及有关部门未履行或者不正确履行本条例规定职责的，", false, .body, "有权机关", .order, "责令限期改正"⟩
theorem rule_662daf1c56b6_69 (e : Evidence) :
    review check_662daf1c56b6_69 e = .matched ↔ confirmed check_662daf1c56b6_69 e :=
  matched_iff check_662daf1c56b6_69 e
example : tests check_662daf1c56b6_69 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第二十九条（节选）　违反本条例第二十一条规定，造成渔业资源损失的，由县级以上人民政府渔业行政主管部门责令采取补救措施，
明示承办与办理环节
-/
def check_b1f26de35566_29 : Rule :=
  ⟨"违反本条例第二十一条规定，造成渔业资源损失的，", false, .department, "县级以上人民政府渔业行政主管部门", .order, "责令采取补救措施"⟩
theorem rule_b1f26de35566_29 (e : Evidence) :
    review check_b1f26de35566_29 e = .matched ↔ confirmed check_b1f26de35566_29 e :=
  matched_iff check_b1f26de35566_29 e
example : tests check_b1f26de35566_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第三十六条（节选）　违反本条例第十五条第三款规定，截留、挪用、私分、拖欠临时用地相关补偿费用的，由有权机关责令改正，
明示承办与办理环节
-/
def check_6e85c9b5517a_36 : Rule :=
  ⟨"违反本条例第十五条第三款规定，截留、挪用、私分、拖欠临时用地相关补偿费用的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_6e85c9b5517a_36 (e : Evidence) :
    review check_6e85c9b5517a_36 e = .matched ↔ confirmed check_6e85c9b5517a_36 e :=
  matched_iff check_6e85c9b5517a_36 e
example : tests check_6e85c9b5517a_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第六条（节选）　对科技活动捐赠款物数额较大的国内外组织和个人，由人民政府颁发荣誉证书或者授予荣誉称号。
明示承办与办理环节
-/
def check_4f9d5559754f_6 : Rule :=
  ⟨"对科技活动捐赠款物数额较大的国内外组织和个人，", false, .government, "人民政府", .operation, "颁发荣誉证书或者授予荣誉称号"⟩
theorem rule_4f9d5559754f_6 (e : Evidence) :
    review check_4f9d5559754f_6 e = .matched ↔ confirmed check_4f9d5559754f_6 e :=
  matched_iff check_4f9d5559754f_6 e
example : tests check_4f9d5559754f_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第十六条（节选）　本条例施行前在两湖流域内已建成的污染严重的建设项目或者对生态破坏严重的设施，由当地县级以上人民政府及生态环境主管部门依法处理。
明示承办与办理环节
-/
def check_cc8208665eda_16 : Rule :=
  ⟨"本条例施行前在两湖流域内已建成的污染严重的建设项目或者对生态破坏严重的设施，", false, .department, "当地县级以上人民政府及生态环境主管部门", .response, "依法处理"⟩
theorem rule_cc8208665eda_16 (e : Evidence) :
    review check_cc8208665eda_16 e = .matched ↔ confirmed check_cc8208665eda_16 e :=
  matched_iff check_cc8208665eda_16 e
example : tests check_cc8208665eda_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第三十五条（节选）　违反本条例第十九条规定的，由所在地县级以上人民政府责令搬迁、停产、关闭。
明示承办与办理环节
-/
def check_cc8208665eda_35 : Rule :=
  ⟨"违反本条例第十九条规定的，", false, .government, "所在地县级以上人民政府", .order, "责令搬迁、停产、关闭"⟩
theorem rule_cc8208665eda_35 (e : Evidence) :
    review check_cc8208665eda_35 e = .matched ↔ confirmed check_cc8208665eda_35 e :=
  matched_iff check_cc8208665eda_35 e
example : tests check_cc8208665eda_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第二十二条（节选）　文旅融合区的建设应当使长征文化与旅游资源充分融合，具体规划由县级以上人民政府制定。
明示承办与办理环节
-/
def check_19b0f537fac5_22 : Rule :=
  ⟨"文旅融合区的建设应当使长征文化与旅游资源充分融合，具体规划", false, .government, "县级以上人民政府", .drafting, "制定"⟩
theorem rule_19b0f537fac5_22 (e : Evidence) :
    review check_19b0f537fac5_22 e = .matched ↔ confirmed check_19b0f537fac5_22 e :=
  matched_iff check_19b0f537fac5_22 e
example : tests check_19b0f537fac5_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第四十一条（节选）　县级以上人民代表大会常务委员会听取的关于预算执行和其他财政收支的审计工作报告、专项审计报告以及审计查出突出问题整改情况报告，由本级政府审计部门在人大常委会会议结束后20日内依法向社会公开。
明示承办与办理环节
-/
def check_143ab9313683_41 : Rule :=
  ⟨"县级以上人民代表大会常务委员会听取的关于预算执行和其他财政收支的审计工作报告、专项审计报告以及审计查出突出问题整改情况报告，", false, .government, "本级政府", .supervision, "审计部门在人大常委会会议结束后20日内依法向社会公开"⟩
theorem rule_143ab9313683_41 (e : Evidence) :
    review check_143ab9313683_41 e = .matched ↔ confirmed check_143ab9313683_41 e :=
  matched_iff check_143ab9313683_41 e
example : tests check_143ab9313683_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第二十七条（节选）　修建索道、缆车等涉及公共安全和资源保护与利用的重大建设工程，其项目选址，在国家级风景名胜区的，应当经风景名胜区管理机构审核后，由省人民政府林业主管部门审查，
明示承办与办理环节
-/
def check_5398ec2875e1_27 : Rule :=
  ⟨"修建索道、缆车等涉及公共安全和资源保护与利用的重大建设工程，其项目选址，在国家级风景名胜区的，应当经风景名胜区管理机构审核后，", false, .department, "省人民政府林业主管部门", .approval, "审查"⟩
theorem rule_5398ec2875e1_27 (e : Evidence) :
    review check_5398ec2875e1_27 e = .matched ↔ confirmed check_5398ec2875e1_27 e :=
  matched_iff check_5398ec2875e1_27 e
example : tests check_5398ec2875e1_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
