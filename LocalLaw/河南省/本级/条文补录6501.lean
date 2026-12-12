import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第十七条（节选）　机关、团体、企业、事业单位和个体工商户无故未按照规定的时间、地点完成义务植树任务的，由县级以上人民政府绿化委员会责令限期完成任务。
明示承办与办理环节
-/
def check_cc9f9c34a959_17 : Rule :=
  ⟨"机关、团体、企业、事业单位和个体工商户无故未按照规定的时间、地点完成义务植树任务的，", false, .committee, "县级以上人民政府绿化委员会", .order, "责令限期完成任务"⟩
theorem rule_cc9f9c34a959_17 (e : Evidence) :
    review check_cc9f9c34a959_17 e = .matched ↔ confirmed check_cc9f9c34a959_17 e :=
  matched_iff check_cc9f9c34a959_17 e
example : tests check_cc9f9c34a959_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第九条（节选）　省人大常委会组成人员、省人民代表大会专门委员会组成人员迁出或者调离本省，其常委会组成人员、专门委员会组成人员的职务随代表资格的终止而相应终止，由省人大常委会予以公告。
明示承办与办理环节
-/
def check_a3d9d05d8c08_9 : Rule :=
  ⟨"省人大常委会组成人员、省人民代表大会专门委员会组成人员迁出或者调离本省，其常委会组成人员、专门委员会组成人员的职务随代表资格的终止而相应终止，", false, .standing, "省人大常委会", .publication, "予以公告"⟩
theorem rule_a3d9d05d8c08_9 (e : Evidence) :
    review check_a3d9d05d8c08_9 e = .matched ↔ confirmed check_a3d9d05d8c08_9 e :=
  matched_iff check_a3d9d05d8c08_9 e
example : tests check_a3d9d05d8c08_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第三十条（节选）　接受辞职后，报省人民代表大会备案，并由省人民检察院报经最高人民检察院检察长提请全国人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_a3d9d05d8c08_30 : Rule :=
  ⟨"接受辞职后，报省人民代表大会备案，并", false, .procuratorate, "省人民检察院", .submission, "报经最高人民检察院检察长提请全国人民代表大会常务委员会批准"⟩
theorem rule_a3d9d05d8c08_30 (e : Evidence) :
    review check_a3d9d05d8c08_30 e = .matched ↔ confirmed check_a3d9d05d8c08_30 e :=
  matched_iff check_a3d9d05d8c08_30 e
example : tests check_a3d9d05d8c08_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ffe8e4f7143e
原文节选
第六条（节选）　代表的建议、批评和意见，凡属几个承办单位办理的，应由各承办单位分别答复代表；
明示承办与办理环节
-/
def check_a88871655d06_6 : Rule :=
  ⟨"代表的建议、批评和意见，凡属几个承办单位办理的，应", false, .unit, "各承办单位", .response, "分别答复代表"⟩
theorem rule_a88871655d06_6 (e : Evidence) :
    review check_a88871655d06_6 e = .matched ↔ confirmed check_a88871655d06_6 e :=
  matched_iff check_a88871655d06_6 e
example : tests check_a88871655d06_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第七条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_f58f26040028_7 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_f58f26040028_7 (e : Evidence) :
    review check_f58f26040028_7 e = .matched ↔ confirmed check_f58f26040028_7 e :=
  matched_iff check_f58f26040028_7 e
example : tests check_f58f26040028_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第五十三条（节选）　选举结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_f58f26040028_53 : Rule :=
  ⟨"选举结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_f58f26040028_53 (e : Evidence) :
    review check_f58f26040028_53 e = .matched ↔ confirmed check_f58f26040028_53 e :=
  matched_iff check_f58f26040028_53 e
example : tests check_f58f26040028_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第二十条（节选）　具体缴存比例由住房公积金管理委员会拟订，
明示承办与办理环节
-/
def check_df76a975640b_20 : Rule :=
  ⟨"具体缴存比例", false, .committee, "住房公积金管理委员会", .drafting, "拟订"⟩
theorem rule_df76a975640b_20 (e : Evidence) :
    review check_df76a975640b_20 e = .matched ↔ confirmed check_df76a975640b_20 e :=
  matched_iff check_df76a975640b_20 e
example : tests check_df76a975640b_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第十九条（节选）　各级人民政府组织实施的重点科技成果转化项目，可以由有关部门组织采用公开招标的方式实施转化。
可选承办与办理环节
-/
def check_42ea0b1b1720_19 : Rule :=
  ⟨"各级人民政府组织实施的重点科技成果转化项目，可以", true, .department, "有关部门", .operation, "组织采用公开招标的方式实施转化"⟩
theorem rule_42ea0b1b1720_19 (e : Evidence) :
    review check_42ea0b1b1720_19 e = .matched ↔ confirmed check_42ea0b1b1720_19 e :=
  matched_iff check_42ea0b1b1720_19 e
example : tests check_42ea0b1b1720_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第三十一条（节选）　违反本条例第十八条规定，由信阳市人民政府依法责令关闭，
明示承办与办理环节
-/
def check_396681e8ad0c_31 : Rule :=
  ⟨"违反本条例第十八条规定，", false, .government, "信阳市人民政府", .order, "依法责令关闭"⟩
theorem rule_396681e8ad0c_31 (e : Evidence) :
    review check_396681e8ad0c_31 e = .matched ↔ confirmed check_396681e8ad0c_31 e :=
  matched_iff check_396681e8ad0c_31 e
example : tests check_396681e8ad0c_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第三十五条（节选）　本条例涉及的日常监管的具体事项由信阳市人民政府协调确定。
明示承办与办理环节
-/
def check_396681e8ad0c_35 : Rule :=
  ⟨"本条例涉及的日常监管的具体事项", false, .government, "信阳市人民政府", .response, "协调确定"⟩
theorem rule_396681e8ad0c_35 (e : Evidence) :
    review check_396681e8ad0c_35 e = .matched ↔ confirmed check_396681e8ad0c_35 e :=
  matched_iff check_396681e8ad0c_35 e
example : tests check_396681e8ad0c_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第七十九条（节选）　采取欺骗手段取得养老服务设施建设用地的，由县级以上人民政府自然资源部门责令退还占用的建设用地，
明示承办与办理环节
-/
def check_6c7ad6bbc85f_79 : Rule :=
  ⟨"采取欺骗手段取得养老服务设施建设用地的，", false, .department, "县级以上人民政府自然资源部门", .order, "责令退还占用的建设用地"⟩
theorem rule_6c7ad6bbc85f_79 (e : Evidence) :
    review check_6c7ad6bbc85f_79 e = .matched ↔ confirmed check_6c7ad6bbc85f_79 e :=
  matched_iff check_6c7ad6bbc85f_79 e
example : tests check_6c7ad6bbc85f_79 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第十一条（节选）　没有国家标准或者行业标准的，根据需要由省标准化行政主管部门组织制定地方标准。
明示承办与办理环节
-/
def check_479d8f8e07ee_11 : Rule :=
  ⟨"没有国家标准或者行业标准的，根据需要", false, .department, "省标准化行政主管部门", .operation, "组织制定地方标准"⟩
theorem rule_479d8f8e07ee_11 (e : Evidence) :
    review check_479d8f8e07ee_11 e = .matched ↔ confirmed check_479d8f8e07ee_11 e :=
  matched_iff check_479d8f8e07ee_11 e
example : tests check_479d8f8e07ee_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第十一条（节选）　经批准的农村公路规划需要修改的，由原编制机关提出修改方案，
明示承办与办理环节
-/
def check_9104310cc12f_11 : Rule :=
  ⟨"经批准的农村公路规划需要修改的，", false, .body, "原编制机关", .drafting, "提出修改方案"⟩
theorem rule_9104310cc12f_11 (e : Evidence) :
    review check_9104310cc12f_11 e = .matched ↔ confirmed check_9104310cc12f_11 e :=
  matched_iff check_9104310cc12f_11 e
example : tests check_9104310cc12f_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第十九条（节选）　用人单位违反规定向劳动者收取或变相收取保证金、抵押金及其他不合理费用，或者扣押个人证件的，由劳动保障行政部门责令限期退还劳动者；
明示承办与办理环节
-/
def check_693524add130_19 : Rule :=
  ⟨"用人单位违反规定向劳动者收取或变相收取保证金、抵押金及其他不合理费用，或者扣押个人证件的，", false, .department, "劳动保障行政部门", .order, "责令限期退还劳动者"⟩
theorem rule_693524add130_19 (e : Evidence) :
    review check_693524add130_19 e = .matched ↔ confirmed check_693524add130_19 e :=
  matched_iff check_693524add130_19 e
example : tests check_693524add130_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第四十一条（节选）　人民政府及其所属部门违反本条例第十条规定，以行政权力限制公平竞争的，由上级机关责令其改正；
明示承办与办理环节
-/
def check_3f887d66067d_41 : Rule :=
  ⟨"人民政府及其所属部门违反本条例第十条规定，以行政权力限制公平竞争的，", false, .body, "上级机关", .order, "责令其改正"⟩
theorem rule_3f887d66067d_41 (e : Evidence) :
    review check_3f887d66067d_41 e = .matched ↔ confirmed check_3f887d66067d_41 e :=
  matched_iff check_3f887d66067d_41 e
example : tests check_3f887d66067d_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第四十五条（节选）　本条例的具体应用问题，由省工商行政管理部门负责解释。
明示承办与办理环节
-/
def check_3f887d66067d_45 : Rule :=
  ⟨"本条例的具体应用问题，", false, .department, "省工商行政管理部门", .response, "负责解释"⟩
theorem rule_3f887d66067d_45 (e : Evidence) :
    review check_3f887d66067d_45 e = .matched ↔ confirmed check_3f887d66067d_45 e :=
  matched_iff check_3f887d66067d_45 e
example : tests check_3f887d66067d_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第十三条（节选）　区域规划由所涉及行政区域的共同上级人民政府组织编制，
明示承办与办理环节
-/
def check_d8803f276de1_13 : Rule :=
  ⟨"区域规划", false, .government, "所涉及行政区域的共同上级人民政府", .operation, "组织编制"⟩
theorem rule_d8803f276de1_13 (e : Evidence) :
    review check_d8803f276de1_13 e = .matched ↔ confirmed check_d8803f276de1_13 e :=
  matched_iff check_d8803f276de1_13 e
example : tests check_d8803f276de1_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第二十七条（节选）　专题视察的费用，由本级财政部门解决。
明示承办与办理环节
-/
def check_79487aff9e8d_27 : Rule :=
  ⟨"专题视察的费用，", false, .department, "本级财政部门", .response, "解决"⟩
theorem rule_79487aff9e8d_27 (e : Evidence) :
    review check_79487aff9e8d_27 e = .matched ↔ confirmed check_79487aff9e8d_27 e :=
  matched_iff check_79487aff9e8d_27 e
example : tests check_79487aff9e8d_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第十七条（节选）　管辖权不明或者管辖权有争议的土地违法案件，由其共同的上一级土地管理部门指定管辖。
明示承办与办理环节
-/
def check_da4667a964d0_17 : Rule :=
  ⟨"管辖权不明或者管辖权有争议的土地违法案件，", false, .department, "其共同的上一级土地管理部门", .decision, "指定管辖"⟩
theorem rule_da4667a964d0_17 (e : Evidence) :
    review check_da4667a964d0_17 e = .matched ↔ confirmed check_da4667a964d0_17 e :=
  matched_iff check_da4667a964d0_17 e
example : tests check_da4667a964d0_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第七十八条（节选）　设区的市的人民代表大会及其常务委员会制定的地方性法规报经批准后，由该市的人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_8f72b9c1c125_78 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会制定的地方性法规报经批准后，", false, .standing, "该市的人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_8f72b9c1c125_78 (e : Evidence) :
    review check_8f72b9c1c125_78 e = .matched ↔ confirmed check_8f72b9c1c125_78 e :=
  matched_iff check_8f72b9c1c125_78 e
example : tests check_8f72b9c1c125_78 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第十五条（节选）　侵占地方铁路建设用地的，由县级以上人民政府土地管理部门责令停止侵占，
明示承办与办理环节
-/
def check_0a94fb1f6351_15 : Rule :=
  ⟨"侵占地方铁路建设用地的，", false, .department, "县级以上人民政府土地管理部门", .order, "责令停止侵占"⟩
theorem rule_0a94fb1f6351_15 (e : Evidence) :
    review check_0a94fb1f6351_15 e = .matched ↔ confirmed check_0a94fb1f6351_15 e :=
  matched_iff check_0a94fb1f6351_15 e
example : tests check_0a94fb1f6351_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第四十三条（节选）　本条例执行中的具体应用问题由省地方铁路管理机构负责解释。
明示承办与办理环节
-/
def check_0a94fb1f6351_43 : Rule :=
  ⟨"本条例执行中的具体应用问题", false, .agency, "省地方铁路管理机构", .response, "负责解释"⟩
theorem rule_0a94fb1f6351_43 (e : Evidence) :
    review check_0a94fb1f6351_43 e = .matched ↔ confirmed check_0a94fb1f6351_43 e :=
  matched_iff check_0a94fb1f6351_43 e
example : tests check_0a94fb1f6351_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第三十六条（节选）　房地产开发企业未取得商品房预售许可证预售商品房的，由住房城乡建设主管部门责令停止预售活动，
明示承办与办理环节
-/
def check_05959a896a9e_36 : Rule :=
  ⟨"房地产开发企业未取得商品房预售许可证预售商品房的，", false, .department, "住房城乡建设主管部门", .order, "责令停止预售活动"⟩
theorem rule_05959a896a9e_36 (e : Evidence) :
    review check_05959a896a9e_36 e = .matched ↔ confirmed check_05959a896a9e_36 e :=
  matched_iff check_05959a896a9e_36 e
example : tests check_05959a896a9e_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第十九条（节选）　公共排水设施已建成但尚未移交的，由建设单位负责维护管理；
明示承办与办理环节
-/
def check_3cca5c803ff5_19 : Rule :=
  ⟨"公共排水设施已建成但尚未移交的，", false, .unit, "建设单位", .operation, "负责维护管理"⟩
theorem rule_3cca5c803ff5_19 (e : Evidence) :
    review check_3cca5c803ff5_19 e = .matched ↔ confirmed check_3cca5c803ff5_19 e :=
  matched_iff check_3cca5c803ff5_19 e
example : tests check_3cca5c803ff5_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第二十九条（节选）　经批准在基本农田保护区内设立的建设项目，在建设时其防治污染的设施未与主体工程同时设计、同时施工、同时投入使用的，由县级以上人民政府环境保护行政主管部门责令其纠正，
明示承办与办理环节
-/
def check_f35c2731f1ab_29 : Rule :=
  ⟨"经批准在基本农田保护区内设立的建设项目，在建设时其防治污染的设施未与主体工程同时设计、同时施工、同时投入使用的，", false, .department, "县级以上人民政府环境保护行政主管部门", .order, "责令其纠正"⟩
theorem rule_f35c2731f1ab_29 (e : Evidence) :
    review check_f35c2731f1ab_29 e = .matched ↔ confirmed check_f35c2731f1ab_29 e :=
  matched_iff check_f35c2731f1ab_29 e
example : tests check_f35c2731f1ab_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第十六条（节选）　危害安阳殷墟安全或者破坏其历史风貌的建筑物、构筑物，由省人民政府负责调查处理。
明示承办与办理环节
-/
def check_76fb7f13717f_16 : Rule :=
  ⟨"危害安阳殷墟安全或者破坏其历史风貌的建筑物、构筑物，", false, .government, "省人民政府", .supervision, "负责调查处理"⟩
theorem rule_76fb7f13717f_16 (e : Evidence) :
    review check_76fb7f13717f_16 e = .matched ↔ confirmed check_76fb7f13717f_16 e :=
  matched_iff check_76fb7f13717f_16 e
example : tests check_76fb7f13717f_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第三十七条（节选）　乡镇企业违反本办法规定，不承担支援农业义务的，由县级以上人民政府乡镇企业行政管理部门责令改正。
明示承办与办理环节
-/
def check_40d2b33f9872_37 : Rule :=
  ⟨"乡镇企业违反本办法规定，不承担支援农业义务的，", false, .department, "县级以上人民政府乡镇企业行政管理部门", .order, "责令改正"⟩
theorem rule_40d2b33f9872_37 (e : Evidence) :
    review check_40d2b33f9872_37 e = .matched ↔ confirmed check_40d2b33f9872_37 e :=
  matched_iff check_40d2b33f9872_37 e
example : tests check_40d2b33f9872_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第三十六条（节选）　年度代表工作计划由主任会议通过，
明示承办与办理环节
-/
def check_f1c7849e8b92_36 : Rule :=
  ⟨"年度代表工作计划", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_f1c7849e8b92_36 (e : Evidence) :
    review check_f1c7849e8b92_36 e = .matched ↔ confirmed check_f1c7849e8b92_36 e :=
  matched_iff check_f1c7849e8b92_36 e
example : tests check_f1c7849e8b92_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第四十一条（节选）　县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，由各该级人民代表大会主席团主持。
明示承办与办理环节
-/
def check_e172c3ca7463_41 : Rule :=
  ⟨"县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，", false, .presidium, "各该级人民代表大会主席团", .operation, "主持"⟩
theorem rule_e172c3ca7463_41 (e : Evidence) :
    review check_e172c3ca7463_41 e = .matched ↔ confirmed check_e172c3ca7463_41 e :=
  matched_iff check_e172c3ca7463_41 e
example : tests check_e172c3ca7463_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第二十一条（节选）　疫点、疫区内的动物疫病扑灭后，由当地县级以上畜牧兽医行政管理部门检查确认，
明示承办与办理环节
-/
def check_7cfaf9c5b680_21 : Rule :=
  ⟨"疫点、疫区内的动物疫病扑灭后，", false, .department, "当地县级以上畜牧兽医行政管理部门", .supervision, "检查确认"⟩
theorem rule_7cfaf9c5b680_21 (e : Evidence) :
    review check_7cfaf9c5b680_21 e = .matched ↔ confirmed check_7cfaf9c5b680_21 e :=
  matched_iff check_7cfaf9c5b680_21 e
example : tests check_7cfaf9c5b680_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第二十五条（节选）　按照国土空间规划，开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，应当注重生态环境改善和土地节约集约利用，由土地所在地的县级人民政府批准。
明示承办与办理环节
-/
def check_c587b7d92cc5_25 : Rule :=
  ⟨"按照国土空间规划，开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，应当注重生态环境改善和土地节约集约利用，", false, .government, "土地所在地的县级人民政府", .approval, "批准"⟩
theorem rule_c587b7d92cc5_25 (e : Evidence) :
    review check_c587b7d92cc5_25 e = .matched ↔ confirmed check_c587b7d92cc5_25 e :=
  matched_iff check_c587b7d92cc5_25 e
example : tests check_c587b7d92cc5_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第十四条（节选）　全国重点文物保护单位和省级文物保护单位自核定公布之日起一年内由省人民政府划定必要的保护范围，
明示承办与办理环节
-/
def check_25ba3f7da0ea_14 : Rule :=
  ⟨"全国重点文物保护单位和省级文物保护单位自核定公布之日起一年内", false, .government, "省人民政府", .decision, "划定必要的保护范围"⟩
theorem rule_25ba3f7da0ea_14 (e : Evidence) :
    review check_25ba3f7da0ea_14 e = .matched ↔ confirmed check_25ba3f7da0ea_14 e :=
  matched_iff check_25ba3f7da0ea_14 e
example : tests check_25ba3f7da0ea_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第三十八条（节选）　禁止采用皆伐方式采伐具有防护林性质的灌木林，确需进行抚育和更新性质采伐的，由林权所有单位制定水土保持方案，
明示承办与办理环节
-/
def check_e22dfacb51db_38 : Rule :=
  ⟨"禁止采用皆伐方式采伐具有防护林性质的灌木林，确需进行抚育和更新性质采伐的，", false, .unit, "林权所有单位", .drafting, "制定水土保持方案"⟩
theorem rule_e22dfacb51db_38 (e : Evidence) :
    review check_e22dfacb51db_38 e = .matched ↔ confirmed check_e22dfacb51db_38 e :=
  matched_iff check_e22dfacb51db_38 e
example : tests check_e22dfacb51db_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第四十七条（节选）　违反本办法规定，不按规定缴纳育林费、森林植被恢复费的，由县级以上人民政府林业主管部门责令其限期缴纳；
明示承办与办理环节
-/
def check_e22dfacb51db_47 : Rule :=
  ⟨"违反本办法规定，不按规定缴纳育林费、森林植被恢复费的，", false, .department, "县级以上人民政府林业主管部门", .order, "责令其限期缴纳"⟩
theorem rule_e22dfacb51db_47 (e : Evidence) :
    review check_e22dfacb51db_47 e = .matched ↔ confirmed check_e22dfacb51db_47 e :=
  matched_iff check_e22dfacb51db_47 e
example : tests check_e22dfacb51db_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第四十五条（节选）　本办法规定的行政处罚，由县级以上人民政府水行政主管部门决定，
明示承办与办理环节
-/
def check_2c856d295ec0_45 : Rule :=
  ⟨"本办法规定的行政处罚，", false, .department, "县级以上人民政府水行政主管部门", .decision, "决定"⟩
theorem rule_2c856d295ec0_45 (e : Evidence) :
    review check_2c856d295ec0_45 e = .matched ↔ confirmed check_2c856d295ec0_45 e :=
  matched_iff check_2c856d295ec0_45 e
example : tests check_2c856d295ec0_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第五十二条（节选）　涉及停业整顿、降低资质等级和吊销资质证书的，由颁发资质证书的机关决定。
明示承办与办理环节
-/
def check_904001405ac8_52 : Rule :=
  ⟨"涉及停业整顿、降低资质等级和吊销资质证书的，", false, .body, "颁发资质证书的机关", .decision, "决定"⟩
theorem rule_904001405ac8_52 (e : Evidence) :
    review check_904001405ac8_52 e = .matched ↔ confirmed check_904001405ac8_52 e :=
  matched_iff check_904001405ac8_52 e
example : tests check_904001405ac8_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第十二条（节选）　开封城墙墙体及其附属设施的加固、修缮和复原工程，应当由开封市文物行政部门组织制定方案，
明示承办与办理环节
-/
def check_56719b7be624_12 : Rule :=
  ⟨"开封城墙墙体及其附属设施的加固、修缮和复原工程，应当", false, .department, "开封市文物行政部门", .operation, "组织制定方案"⟩
theorem rule_56719b7be624_12 (e : Evidence) :
    review check_56719b7be624_12 e = .matched ↔ confirmed check_56719b7be624_12 e :=
  matched_iff check_56719b7be624_12 e
example : tests check_56719b7be624_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第四十一条（节选）　缴款义务人未按照规定期限、金额缴纳政府非税收入的，由征收单位责令限期缴纳。
明示承办与办理环节
-/
def check_f9862573d194_41 : Rule :=
  ⟨"缴款义务人未按照规定期限、金额缴纳政府非税收入的，", false, .unit, "征收单位", .order, "责令限期缴纳"⟩
theorem rule_f9862573d194_41 (e : Evidence) :
    review check_f9862573d194_41 e = .matched ↔ confirmed check_f9862573d194_41 e :=
  matched_iff check_f9862573d194_41 e
example : tests check_f9862573d194_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第九条（节选）　国家所有的和集体所有的林地，个人使用的林地，按照属地登记原则，由县级以上人民政府不动产登记机构统一登记造册，
明示承办与办理环节
-/
def check_d27e3fa95473_9 : Rule :=
  ⟨"国家所有的和集体所有的林地，个人使用的林地，按照属地登记原则，", false, .agency, "县级以上人民政府不动产登记机构", .operation, "统一登记造册"⟩
theorem rule_d27e3fa95473_9 (e : Evidence) :
    review check_d27e3fa95473_9 e = .matched ↔ confirmed check_d27e3fa95473_9 e :=
  matched_iff check_d27e3fa95473_9 e
example : tests check_d27e3fa95473_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第三十七条（节选）　擅自移动或者破坏界桩（标）的，由县级以上人民政府林业主管部门责令限期恢复，
明示承办与办理环节
-/
def check_d27e3fa95473_37 : Rule :=
  ⟨"擅自移动或者破坏界桩（标）的，", false, .department, "县级以上人民政府林业主管部门", .order, "责令限期恢复"⟩
theorem rule_d27e3fa95473_37 (e : Evidence) :
    review check_d27e3fa95473_37 e = .matched ↔ confirmed check_d27e3fa95473_37 e :=
  matched_iff check_d27e3fa95473_37 e
example : tests check_d27e3fa95473_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第七条（节选）　全省的水文规划和水文专业规划经批准后，由省水文机构负责组织实施。
明示承办与办理环节
-/
def check_458597ad7836_7 : Rule :=
  ⟨"全省的水文规划和水文专业规划经批准后，", false, .agency, "省水文机构", .operation, "负责组织实施"⟩
theorem rule_458597ad7836_7 (e : Evidence) :
    review check_458597ad7836_7 e = .matched ↔ confirmed check_458597ad7836_7 e :=
  matched_iff check_458597ad7836_7 e
example : tests check_458597ad7836_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第二十九条（节选）　货运车辆驾驶人一年内违法超限超载运输超过三次的，由道路运输管理机构责令其停止从事营业性运输。
明示承办与办理环节
-/
def check_980af972a570_29 : Rule :=
  ⟨"货运车辆驾驶人一年内违法超限超载运输超过三次的，", false, .agency, "道路运输管理机构", .order, "责令其停止从事营业性运输"⟩
theorem rule_980af972a570_29 (e : Evidence) :
    review check_980af972a570_29 e = .matched ↔ confirmed check_980af972a570_29 e :=
  matched_iff check_980af972a570_29 e
example : tests check_980af972a570_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第十九条（节选）　最高人民法院巡回法庭、铁路运输法院、铁路运输检察院办理的案件涉及法律援助事项，由省人民政府司法行政部门设立的法律援助机构受理。
明示承办与办理环节
-/
def check_72ee10df47e5_19 : Rule :=
  ⟨"最高人民法院巡回法庭、铁路运输法院、铁路运输检察院办理的案件涉及法律援助事项，", false, .agency, "省人民政府司法行政部门设立的法律援助机构", .operation, "受理"⟩
theorem rule_72ee10df47e5_19 (e : Evidence) :
    review check_72ee10df47e5_19 e = .matched ↔ confirmed check_72ee10df47e5_19 e :=
  matched_iff check_72ee10df47e5_19 e
example : tests check_72ee10df47e5_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第三十三条（节选）　因畜牧业发展规划、国土空间规划调整以及划定禁止养殖区域，或者因对污染严重的畜禽养殖密集区域进行综合整治，确需关闭或者搬迁现有畜禽养殖场所，致使畜禽养殖者遭受经济损失的，由县级以上人民政府依法予以补偿。
明示承办与办理环节
-/
def check_f4d2cdaac189_33 : Rule :=
  ⟨"因畜牧业发展规划、国土空间规划调整以及划定禁止养殖区域，或者因对污染严重的畜禽养殖密集区域进行综合整治，确需关闭或者搬迁现有畜禽养殖场所，致使畜禽养殖者遭受经济损失的，", false, .government, "县级以上人民政府", .response, "依法予以补偿"⟩
theorem rule_f4d2cdaac189_33 (e : Evidence) :
    review check_f4d2cdaac189_33 e = .matched ↔ confirmed check_f4d2cdaac189_33 e :=
  matched_iff check_f4d2cdaac189_33 e
example : tests check_f4d2cdaac189_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第四十四条（节选）　违反本条例第十三条规定，建设单位未按照规定进行节能审查或者节能审查未获通过，擅自开工建设或者擅自投入生产、使用的固定资产投资项目，由发展改革部门责令停止建设或者停止生产、使用，
明示承办与办理环节
-/
def check_2c3736ee30c7_44 : Rule :=
  ⟨"违反本条例第十三条规定，建设单位未按照规定进行节能审查或者节能审查未获通过，擅自开工建设或者擅自投入生产、使用的固定资产投资项目，", false, .department, "发展改革部门", .order, "责令停止建设或者停止生产、使用"⟩
theorem rule_2c3736ee30c7_44 (e : Evidence) :
    review check_2c3736ee30c7_44 e = .matched ↔ confirmed check_2c3736ee30c7_44 e :=
  matched_iff check_2c3736ee30c7_44 e
example : tests check_2c3736ee30c7_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第二十六条（节选）　社会公用计量标准和企业、事业单位使用的最高计量标准，由省辖市以上计量行政主管部门主持考核。
明示承办与办理环节
-/
def check_12406aee531a_26 : Rule :=
  ⟨"社会公用计量标准和企业、事业单位使用的最高计量标准，", false, .department, "省辖市以上计量行政主管部门", .operation, "主持考核"⟩
theorem rule_12406aee531a_26 (e : Evidence) :
    review check_12406aee531a_26 e = .matched ↔ confirmed check_12406aee531a_26 e :=
  matched_iff check_12406aee531a_26 e
example : tests check_12406aee531a_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第四十六条（节选）　职业介绍机构、职业技能培训机构违反规定收取费用，由劳动保障行政部门责令改正，
明示承办与办理环节
-/
def check_22cf6d0080c0_46 : Rule :=
  ⟨"职业介绍机构、职业技能培训机构违反规定收取费用，", false, .department, "劳动保障行政部门", .order, "责令改正"⟩
theorem rule_22cf6d0080c0_46 (e : Evidence) :
    review check_22cf6d0080c0_46 e = .matched ↔ confirmed check_22cf6d0080c0_46 e :=
  matched_iff check_22cf6d0080c0_46 e
example : tests check_22cf6d0080c0_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第十四条（节选）　对已列入名录的革命文物，因灭失、损毁等原因致使价值丧失、降低的，由将其列入名录的文物行政部门提出调整方案，
明示承办与办理环节
-/
def check_79fafb9e3bc0_14 : Rule :=
  ⟨"对已列入名录的革命文物，因灭失、损毁等原因致使价值丧失、降低的，", false, .department, "将其列入名录的文物行政部门", .drafting, "提出调整方案"⟩
theorem rule_79fafb9e3bc0_14 (e : Evidence) :
    review check_79fafb9e3bc0_14 e = .matched ↔ confirmed check_79fafb9e3bc0_14 e :=
  matched_iff check_79fafb9e3bc0_14 e
example : tests check_79fafb9e3bc0_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第四条（节选）　黄河沿岸依法划定的护堤地、护坝地、护闸地、淤临区、淤背区和旧堤、旧坝等，均归国家所有，由黄河河务部门统一管理使用，
明示承办与办理环节
-/
def check_c05832e41427_4 : Rule :=
  ⟨"黄河沿岸依法划定的护堤地、护坝地、护闸地、淤临区、淤背区和旧堤、旧坝等，均归国家所有，", false, .department, "黄河河务部门", .operation, "统一管理使用"⟩
theorem rule_c05832e41427_4 (e : Evidence) :
    review check_c05832e41427_4 e = .matched ↔ confirmed check_c05832e41427_4 e :=
  matched_iff check_c05832e41427_4 e
example : tests check_c05832e41427_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
