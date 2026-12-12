import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第九条（节选）　议案审查委员会组成人员从本届代表中提名，由本次人民代表大会会议预备会议通过。
明示承办与办理环节
-/
def check_9fcdfb0695fa_9 : Rule :=
  ⟨"议案审查委员会组成人员从本届代表中提名，", false, .meeting, "本次人民代表大会会议预备会议", .approval, "通过"⟩
theorem rule_9fcdfb0695fa_9 (e : Evidence) :
    review check_9fcdfb0695fa_9 e = .matched ↔ confirmed check_9fcdfb0695fa_9 e :=
  matched_iff check_9fcdfb0695fa_9 e
example : tests check_9fcdfb0695fa_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第十六条（节选）　列入代表大会会议议程的代表议案，在代表大会或者议案审查委员会的审议中，有重大问题需要进一步研究的，经主席团提出，由代表大会全体会议决定，
明示承办与办理环节
-/
def check_9fcdfb0695fa_16 : Rule :=
  ⟨"列入代表大会会议议程的代表议案，在代表大会或者议案审查委员会的审议中，有重大问题需要进一步研究的，经主席团提出，", false, .meeting, "代表大会全体会议", .decision, "决定"⟩
theorem rule_9fcdfb0695fa_16 (e : Evidence) :
    review check_9fcdfb0695fa_16 e = .matched ↔ confirmed check_9fcdfb0695fa_16 e :=
  matched_iff check_9fcdfb0695fa_16 e
example : tests check_9fcdfb0695fa_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第四十一条（节选）　协商不成的，由所在地的区供水行政主管部门确定计费方式。
明示承办与办理环节
-/
def check_4e2181b9fd90_41 : Rule :=
  ⟨"协商不成的，", false, .department, "所在地的区供水行政主管部门", .decision, "确定计费方式"⟩
theorem rule_4e2181b9fd90_41 (e : Evidence) :
    review check_4e2181b9fd90_41 e = .matched ↔ confirmed check_4e2181b9fd90_41 e :=
  matched_iff check_4e2181b9fd90_41 e
example : tests check_4e2181b9fd90_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第六十四条（节选）　行政决策起草部门、决策机关、决策执行部门和单位及其工作人员，未按照本条例规定的程序起草行政决策、作出行政决策、实施行政决策的，由有权机关责令改正、通报批评；
明示承办与办理环节
-/
def check_d6ee9170b8fc_64 : Rule :=
  ⟨"行政决策起草部门、决策机关、决策执行部门和单位及其工作人员，未按照本条例规定的程序起草行政决策、作出行政决策、实施行政决策的，", false, .body, "有权机关", .order, "责令改正、通报批评"⟩
theorem rule_d6ee9170b8fc_64 (e : Evidence) :
    review check_d6ee9170b8fc_64 e = .matched ↔ confirmed check_d6ee9170b8fc_64 e :=
  matched_iff check_d6ee9170b8fc_64 e
example : tests check_d6ee9170b8fc_64 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第六十五条（节选）　行政执法主体未按照有关法律、法规和本条例规定的程序、期限实施行政执法行为的，由有权机关责令改正、通报批评；
明示承办与办理环节
-/
def check_d6ee9170b8fc_65 : Rule :=
  ⟨"行政执法主体未按照有关法律、法规和本条例规定的程序、期限实施行政执法行为的，", false, .body, "有权机关", .order, "责令改正、通报批评"⟩
theorem rule_d6ee9170b8fc_65 (e : Evidence) :
    review check_d6ee9170b8fc_65 e = .matched ↔ confirmed check_d6ee9170b8fc_65 e :=
  matched_iff check_d6ee9170b8fc_65 e
example : tests check_d6ee9170b8fc_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第六十八条（节选）　负责投诉、举报统一受理、统一反馈的专门机构违反本条例第五十六条的规定，不受理公众的投诉、举报或者未按规定的期限向投诉、举报人反馈处理结果和处理进展情况的，由有权机关责令改正、通报批评；
明示承办与办理环节
-/
def check_d6ee9170b8fc_68 : Rule :=
  ⟨"负责投诉、举报统一受理、统一反馈的专门机构违反本条例第五十六条的规定，不受理公众的投诉、举报或者未按规定的期限向投诉、举报人反馈处理结果和处理进展情况的，", false, .body, "有权机关", .order, "责令改正、通报批评"⟩
theorem rule_d6ee9170b8fc_68 (e : Evidence) :
    review check_d6ee9170b8fc_68 e = .matched ↔ confirmed check_d6ee9170b8fc_68 e :=
  matched_iff check_d6ee9170b8fc_68 e
example : tests check_d6ee9170b8fc_68 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第六十九条（节选）　有关行政管理部门或者法律、法规授权的组织未履行或者未正确履行法定职责的，由有权机关责令改正、通报批评；
明示承办与办理环节
-/
def check_d6ee9170b8fc_69 : Rule :=
  ⟨"有关行政管理部门或者法律、法规授权的组织未履行或者未正确履行法定职责的，", false, .body, "有权机关", .order, "责令改正、通报批评"⟩
theorem rule_d6ee9170b8fc_69 (e : Evidence) :
    review check_d6ee9170b8fc_69 e = .matched ↔ confirmed check_d6ee9170b8fc_69 e :=
  matched_iff check_d6ee9170b8fc_69 e
example : tests check_d6ee9170b8fc_69 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第五十六条（节选）　仍不呈缴的，由文化执法机构责令改正，
明示承办与办理环节
-/
def check_c0555304d246_56 : Rule :=
  ⟨"仍不呈缴的，", false, .agency, "文化执法机构", .order, "责令改正"⟩
theorem rule_c0555304d246_56 (e : Evidence) :
    review check_c0555304d246_56 e = .matched ↔ confirmed check_c0555304d246_56 e :=
  matched_iff check_c0555304d246_56 e
example : tests check_c0555304d246_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第二十七条（节选）　劳动行政主管部门和三方协商会议办公室派员对同一劳动关系集体协商争议开展协调或者调停工作时，由劳动行政主管部门负责主持调停活动。
明示承办与办理环节
-/
def check_a711f98c7327_27 : Rule :=
  ⟨"劳动行政主管部门和三方协商会议办公室派员对同一劳动关系集体协商争议开展协调或者调停工作时，", false, .department, "劳动行政主管部门", .operation, "负责主持调停活动"⟩
theorem rule_a711f98c7327_27 (e : Evidence) :
    review check_a711f98c7327_27 e = .matched ↔ confirmed check_a711f98c7327_27 e :=
  matched_iff check_a711f98c7327_27 e
example : tests check_a711f98c7327_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第十一条（节选）　博物馆终止的，由市人民政府收回该地块的土地使用权。
明示承办与办理环节
-/
def check_a7d4bffbd845_11 : Rule :=
  ⟨"博物馆终止的，", false, .government, "市人民政府", .response, "收回该地块的土地使用权"⟩
theorem rule_a7d4bffbd845_11 (e : Evidence) :
    review check_a7d4bffbd845_11 e = .matched ↔ confirmed check_a7d4bffbd845_11 e :=
  matched_iff check_a7d4bffbd845_11 e
example : tests check_a7d4bffbd845_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第十八条（节选）　确需修改的，由原编制部门提出修改论证报告，
明示承办与办理环节
-/
def check_f9130055c8cc_18 : Rule :=
  ⟨"确需修改的，", false, .department, "原编制部门", .drafting, "提出修改论证报告"⟩
theorem rule_f9130055c8cc_18 (e : Evidence) :
    review check_f9130055c8cc_18 e = .matched ↔ confirmed check_f9130055c8cc_18 e :=
  matched_iff check_f9130055c8cc_18 e
example : tests check_f9130055c8cc_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第二十九条（节选）　违反本条例第二十条规定，网络直播平台未及时制止网络直播者涉及餐饮浪费直播行为的，或者网络直播者散播餐饮浪费内容的，由互联网信息主管部门依法处理。
明示承办与办理环节
-/
def check_dda2d2695802_29 : Rule :=
  ⟨"违反本条例第二十条规定，网络直播平台未及时制止网络直播者涉及餐饮浪费直播行为的，或者网络直播者散播餐饮浪费内容的，", false, .department, "互联网信息主管部门", .response, "依法处理"⟩
theorem rule_dda2d2695802_29 (e : Evidence) :
    review check_dda2d2695802_29 e = .matched ↔ confirmed check_dda2d2695802_29 e :=
  matched_iff check_dda2d2695802_29 e
example : tests check_dda2d2695802_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第七十四条（节选）　建设单位和个人未按照本条例第五十条规定在施工现场对外公布规划公告牌的，由有权查处机关责令限期改正；
明示承办与办理环节
-/
def check_394abda6a156_74 : Rule :=
  ⟨"建设单位和个人未按照本条例第五十条规定在施工现场对外公布规划公告牌的，", false, .body, "有权查处机关", .order, "责令限期改正"⟩
theorem rule_394abda6a156_74 (e : Evidence) :
    review check_394abda6a156_74 e = .matched ↔ confirmed check_394abda6a156_74 e :=
  matched_iff check_394abda6a156_74 e
example : tests check_394abda6a156_74 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第十五条（节选）　地方性法规制定规划和计划，由法制工作委员会提请主任会议决定，
明示承办与办理环节
-/
def check_c864b564e634_15 : Rule :=
  ⟨"地方性法规制定规划和计划，", false, .committee, "法制工作委员会", .submission, "提请主任会议决定"⟩
theorem rule_c864b564e634_15 (e : Evidence) :
    review check_c864b564e634_15 e = .matched ↔ confirmed check_c864b564e634_15 e :=
  matched_iff check_c864b564e634_15 e
example : tests check_c864b564e634_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第五十三条（节选）　教育、人力资源和社会保障等行政管理部门及其工作人员违反本条例规定，未依法履行学校安全工作职责的，由有权机关责令改正，
明示承办与办理环节
-/
def check_ae4730b3c2da_53 : Rule :=
  ⟨"教育、人力资源和社会保障等行政管理部门及其工作人员违反本条例规定，未依法履行学校安全工作职责的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_ae4730b3c2da_53 (e : Evidence) :
    review check_ae4730b3c2da_53 e = .matched ↔ confirmed check_ae4730b3c2da_53 e :=
  matched_iff check_ae4730b3c2da_53 e
example : tests check_ae4730b3c2da_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第二条（节选）　行政街、镇人民政府所在地城市建成区以外实行城市化管理区域的具体范围由区人民政府划定并公布。
明示承办与办理环节
-/
def check_96bfb17d468d_2 : Rule :=
  ⟨"行政街、镇人民政府所在地城市建成区以外实行城市化管理区域的具体范围", false, .government, "区人民政府", .decision, "划定并公布"⟩
theorem rule_96bfb17d468d_2 (e : Evidence) :
    review check_96bfb17d468d_2 e = .matched ↔ confirmed check_96bfb17d468d_2 e :=
  matched_iff check_96bfb17d468d_2 e
example : tests check_96bfb17d468d_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第三十三条（节选）　违反本条例涉及工商、物价、税务管理规定的违法行为，由相关行政主管部门依法处理。
明示承办与办理环节
-/
def check_b8ecd6139c28_33 : Rule :=
  ⟨"违反本条例涉及工商、物价、税务管理规定的违法行为，", false, .department, "相关行政主管部门", .response, "依法处理"⟩
theorem rule_b8ecd6139c28_33 (e : Evidence) :
    review check_b8ecd6139c28_33 e = .matched ↔ confirmed check_b8ecd6139c28_33 e :=
  matched_iff check_b8ecd6139c28_33 e
example : tests check_b8ecd6139c28_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第四十七条（节选）　违反本规定第三十二条第三款规定，在建设施工过程中发现文物埋藏但未立即停工、保护现场并报告文物行政主管部门的，由文物执法机构责令改正；
明示承办与办理环节
-/
def check_e055e87aa3da_47 : Rule :=
  ⟨"违反本规定第三十二条第三款规定，在建设施工过程中发现文物埋藏但未立即停工、保护现场并报告文物行政主管部门的，", false, .agency, "文物执法机构", .order, "责令改正"⟩
theorem rule_e055e87aa3da_47 (e : Evidence) :
    review check_e055e87aa3da_47 e = .matched ↔ confirmed check_e055e87aa3da_47 e :=
  matched_iff check_e055e87aa3da_47 e
example : tests check_e055e87aa3da_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第二十六条（节选）　违反本规定第十四条规定，维修出厂的机动车，在质量保证期内，经抽检因维修质量的原因不符合规定的污染物排放标准的，由环境保护行政主管部门责令维修单位限期整改，
明示承办与办理环节
-/
def check_a1515c96c81a_26 : Rule :=
  ⟨"违反本规定第十四条规定，维修出厂的机动车，在质量保证期内，经抽检因维修质量的原因不符合规定的污染物排放标准的，", false, .department, "环境保护行政主管部门", .order, "责令维修单位限期整改"⟩
theorem rule_a1515c96c81a_26 (e : Evidence) :
    review check_a1515c96c81a_26 e = .matched ↔ confirmed check_a1515c96c81a_26 e :=
  matched_iff check_a1515c96c81a_26 e
example : tests check_a1515c96c81a_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第六十二条（节选）　依照本条例第十四条、第十五条、第十八条第二款、第十九条、第三十八条规定扶助残疾人的具体实施办法，由市人民政府另行制定。
明示承办与办理环节
-/
def check_44d37c6babfb_62 : Rule :=
  ⟨"依照本条例第十四条、第十五条、第十八条第二款、第十九条、第三十八条规定扶助残疾人的具体实施办法，", false, .government, "市人民政府", .drafting, "另行制定"⟩
theorem rule_44d37c6babfb_62 (e : Evidence) :
    review check_44d37c6babfb_62 e = .matched ↔ confirmed check_44d37c6babfb_62 e :=
  matched_iff check_44d37c6babfb_62 e
example : tests check_44d37c6babfb_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第二条（节选）　具体范围由市人民政府划定并向社会公布。
明示承办与办理环节
-/
def check_d74ff28c1361_2 : Rule :=
  ⟨"具体范围", false, .government, "市人民政府", .decision, "划定并向社会公布"⟩
theorem rule_d74ff28c1361_2 (e : Evidence) :
    review check_d74ff28c1361_2 e = .matched ↔ confirmed check_d74ff28c1361_2 e :=
  matched_iff check_d74ff28c1361_2 e
example : tests check_d74ff28c1361_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第二十条（节选）　流溪河流域综合规划、区域综合规划和河道岸线保护与利用规划等专业规划涉及空间布局和用地需求的，经发展改革、规划和自然资源等行政管理部门审查后，由水务行政主管部门报请同级人民政府审批，
明示承办与办理环节
-/
def check_d74ff28c1361_20 : Rule :=
  ⟨"流溪河流域综合规划、区域综合规划和河道岸线保护与利用规划等专业规划涉及空间布局和用地需求的，经发展改革、规划和自然资源等行政管理部门审查后，", false, .department, "水务行政主管部门", .submission, "报请同级人民政府审批"⟩
theorem rule_d74ff28c1361_20 (e : Evidence) :
    review check_d74ff28c1361_20 e = .matched ↔ confirmed check_d74ff28c1361_20 e :=
  matched_iff check_d74ff28c1361_20 e
example : tests check_d74ff28c1361_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第二十三条（节选）　管理规约和业主大会议事规则的示范文本由市房屋行政主管部门制定公布。
明示承办与办理环节
-/
def check_0297df22a88d_23 : Rule :=
  ⟨"管理规约和业主大会议事规则的示范文本", false, .department, "市房屋行政主管部门", .drafting, "制定公布"⟩
theorem rule_0297df22a88d_23 (e : Evidence) :
    review check_0297df22a88d_23 e = .matched ↔ confirmed check_0297df22a88d_23 e :=
  matched_iff check_0297df22a88d_23 e
example : tests check_0297df22a88d_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第四十九条（节选）　物业管理委员会单位代表人选由各自单位推荐产生。
明示承办与办理环节
-/
def check_0297df22a88d_49 : Rule :=
  ⟨"物业管理委员会单位代表人选", false, .unit, "各自单位", .submission, "推荐产生"⟩
theorem rule_0297df22a88d_49 (e : Evidence) :
    review check_0297df22a88d_49 e = .matched ↔ confirmed check_0297df22a88d_49 e :=
  matched_iff check_0297df22a88d_49 e
example : tests check_0297df22a88d_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第五十八条（节选）　违反本条例第四十二条第二款规定，船舶未按照规定使用岸电的，由海事管理机构责令限期改正并依法处理。
明示承办与办理环节
-/
def check_369481497de3_58 : Rule :=
  ⟨"违反本条例第四十二条第二款规定，船舶未按照规定使用岸电的，", false, .agency, "海事管理机构", .order, "责令限期改正并依法处理"⟩
theorem rule_369481497de3_58 (e : Evidence) :
    review check_369481497de3_58 e = .matched ↔ confirmed check_369481497de3_58 e :=
  matched_iff check_369481497de3_58 e
example : tests check_369481497de3_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第六十二条（节选）　各级人民政府、有关部门及其工作人员违反本条例，不依法履行职责的，由有权机关责令改正，
明示承办与办理环节
-/
def check_369481497de3_62 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员违反本条例，不依法履行职责的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_369481497de3_62 (e : Evidence) :
    review check_369481497de3_62 e = .matched ↔ confirmed check_369481497de3_62 e :=
  matched_iff check_369481497de3_62 e
example : tests check_369481497de3_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第三十九条（节选）　各级机关、人民团体、企业事业单位和其他社会组织及其工作人员违反本条例规定，不依法履行职责的，由有权机关责令改正；
明示承办与办理环节
-/
def check_ebb6bed89426_39 : Rule :=
  ⟨"各级机关、人民团体、企业事业单位和其他社会组织及其工作人员违反本条例规定，不依法履行职责的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_ebb6bed89426_39 (e : Evidence) :
    review check_ebb6bed89426_39 e = .matched ↔ confirmed check_ebb6bed89426_39 e :=
  matched_iff check_ebb6bed89426_39 e
example : tests check_ebb6bed89426_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第三十条（节选）　有关部门违反本条例第七条第一款、第二款和第二十五条第一款规定，未提供信息资料、未履行或者不认真履行相关协助职责的，由有权机关责令改正，
明示承办与办理环节
-/
def check_a4f4e0273283_30 : Rule :=
  ⟨"有关部门违反本条例第七条第一款、第二款和第二十五条第一款规定，未提供信息资料、未履行或者不认真履行相关协助职责的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_a4f4e0273283_30 (e : Evidence) :
    review check_a4f4e0273283_30 e = .matched ↔ confirmed check_a4f4e0273283_30 e :=
  matched_iff check_a4f4e0273283_30 e
example : tests check_a4f4e0273283_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第九条（节选）　因城市建设需要征收提供邮政普遍服务的邮政营业场所和邮件处理场所时，房屋征收部门应与提供邮政普遍服务的邮政企业协商，在保证邮政通信正常进行的情况下，依照城乡规划就近安排或另行建设，所需费用由房屋征收部门承担，
明示承办与办理环节
-/
def check_34af9452b85c_9 : Rule :=
  ⟨"因城市建设需要征收提供邮政普遍服务的邮政营业场所和邮件处理场所时，房屋征收部门应与提供邮政普遍服务的邮政企业协商，在保证邮政通信正常进行的情况下，依照城乡规划就近安排或另行建设，所需费用", false, .department, "房屋征收部门", .operation, "承担"⟩
theorem rule_34af9452b85c_9 (e : Evidence) :
    review check_34af9452b85c_9 e = .matched ↔ confirmed check_34af9452b85c_9 e :=
  matched_iff check_34af9452b85c_9 e
example : tests check_34af9452b85c_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
