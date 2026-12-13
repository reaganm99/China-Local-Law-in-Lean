import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第四十五条（节选）　补选代表的程序和方式，按照《安徽省各级人民代表大会选举实施细则》有关规定办理。
明列依据与办理记录核对
-/
def check_c2c6ff74b783_45 : Rule :=
  ⟨"补选代表的程序和方式，", .record, .rule, "按照《安徽省各级人民代表大会选举实施细则》有关规定", "办理"⟩
theorem rule_c2c6ff74b783_45 (e : Evidence) :
    review check_c2c6ff74b783_45 e = .matched ↔ confirmed check_c2c6ff74b783_45 e :=
  matched_iff check_c2c6ff74b783_45 e
example : tests check_c2c6ff74b783_45 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第二十九条（节选）　经省人民代表大会常务委员会任免、决定任免、批准任免的国家机关工作人员名单，按照有关规定予以公布，
明列依据与办理记录核对
-/
def check_71f958398023_29 : Rule :=
  ⟨"经省人民代表大会常务委员会任免、决定任免、批准任免的国家机关工作人员名单，", .record, .rule, "按照有关规定", "予以公布"⟩
theorem rule_71f958398023_29 (e : Evidence) :
    review check_71f958398023_29 e = .matched ↔ confirmed check_71f958398023_29 e :=
  matched_iff check_71f958398023_29 e
example : tests check_71f958398023_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_2ae63ddb6c9a_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_2ae63ddb6c9a_2 (e : Evidence) :
    review check_2ae63ddb6c9a_2 e = .matched ↔ confirmed check_2ae63ddb6c9a_2 e :=
  matched_iff check_2ae63ddb6c9a_2 e
example : tests check_2ae63ddb6c9a_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第三十五条（节选）　应人民调解委员会的请求或者根据需要，协助、参与具体纠纷的调解。
实际情况和需要核对
-/
def check_d4b4f63cb8ab_35 : Rule :=
  ⟨"应人民调解委员会的请求或者", .record, .need, "根据需要", "协助、参与具体纠纷的调解"⟩
theorem rule_d4b4f63cb8ab_35 (e : Evidence) :
    review check_d4b4f63cb8ab_35 e = .matched ↔ confirmed check_d4b4f63cb8ab_35 e :=
  matched_iff check_d4b4f63cb8ab_35 e
example : tests check_d4b4f63cb8ab_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文节选
第四十五条（节选）　红色资源的保护和利用，依照《安徽省红色资源保护和传承条例》和有关法律法规规定执行。
明列依据与办理记录核对
-/
def check_29a923e2d56e_45 : Rule :=
  ⟨"红色资源的保护和利用，", .record, .rule, "依照《安徽省红色资源保护和传承条例》和有关法律法规规定", "执行"⟩
theorem rule_29a923e2d56e_45 (e : Evidence) :
    review check_29a923e2d56e_45 e = .matched ↔ confirmed check_29a923e2d56e_45 e :=
  matched_iff check_29a923e2d56e_45 e
example : tests check_29a923e2d56e_45 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第二十二条（节选）　台湾同胞投资企业中的职工，按规定参加企业所在地的城镇职工社会保险，
明列依据与办理记录核对
-/
def check_e4eaec802e44_22 : Rule :=
  ⟨"台湾同胞投资企业中的职工，", .record, .rule, "按规定", "参加企业所在地的城镇职工社会保险"⟩
theorem rule_e4eaec802e44_22 (e : Evidence) :
    review check_e4eaec802e44_22 e = .matched ↔ confirmed check_e4eaec802e44_22 e :=
  matched_iff check_e4eaec802e44_22 e
example : tests check_e4eaec802e44_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第十五条（节选）　义务栽植林木的采伐和更新，按《中华人民共和国森林法》第五章的有关规定执行。
明列依据与办理记录核对
-/
def check_79391f39f5c7_15 : Rule :=
  ⟨"义务栽植林木的采伐和更新，", .record, .rule, "按《中华人民共和国森林法》第五章的有关规定", "执行"⟩
theorem rule_79391f39f5c7_15 (e : Evidence) :
    review check_79391f39f5c7_15 e = .matched ↔ confirmed check_79391f39f5c7_15 e :=
  matched_iff check_79391f39f5c7_15 e
example : tests check_79391f39f5c7_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第二十条（节选）　对侵占、破坏、盗伐、滥伐、擅自砍伐义务栽植的树木、花草或者绿化设施的单位和个人，按《中华人民共和国森林法》和《城市绿化条例》的有关规定处理。
明列依据与办理记录核对
-/
def check_79391f39f5c7_20 : Rule :=
  ⟨"对侵占、破坏、盗伐、滥伐、擅自砍伐义务栽植的树木、花草或者绿化设施的单位和个人，", .record, .rule, "按《中华人民共和国森林法》和《城市绿化条例》的有关规定", "处理"⟩
theorem rule_79391f39f5c7_20 (e : Evidence) :
    review check_79391f39f5c7_20 e = .matched ↔ confirmed check_79391f39f5c7_20 e :=
  matched_iff check_79391f39f5c7_20 e
example : tests check_79391f39f5c7_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第二十一条（节选）　辅警招聘应当按照发布公告、报名、考试、体检、考察、公示等程序实施。
明列依据与办理记录核对
-/
def check_ef64308d471f_21 : Rule :=
  ⟨"辅警招聘", .duty, .process, "按照发布公告、报名、考试、体检、考察、公示等程序", "实施"⟩
theorem rule_ef64308d471f_21 (e : Evidence) :
    review check_ef64308d471f_21 e = .matched ↔ confirmed check_ef64308d471f_21 e :=
  matched_iff check_ef64308d471f_21 e
example : tests check_ef64308d471f_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第十二条（节选）　公证机构根据《中华人民共和国公证法》的规定，办理自然人、法人或者其他组织申请的公证事项和事务。
明列依据与办理记录核对
-/
def check_76c26e2caae5_12 : Rule :=
  ⟨"公证机构", .record, .rule, "根据《中华人民共和国公证法》的规定", "办理自然人、法人或者其他组织申请的公证事项和事务"⟩
theorem rule_76c26e2caae5_12 (e : Evidence) :
    review check_76c26e2caae5_12 e = .matched ↔ confirmed check_76c26e2caae5_12 e :=
  matched_iff check_76c26e2caae5_12 e
example : tests check_76c26e2caae5_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第二十六条（节选）　组织实施养护工程，应当依照有关法律、法规、规章的规定，通过招标投标、政府采购等方式选择具有相应技术能力和资质条件的单位承担。
明列依据与办理记录核对
-/
def check_1546c9175fe3_26 : Rule :=
  ⟨"组织实施养护工程，", .duty, .rule, "依照有关法律、法规、规章的规定", "通过招标投标、政府采购等方式选择具有相应技术能力和资质条件的单位承担"⟩
theorem rule_1546c9175fe3_26 (e : Evidence) :
    review check_1546c9175fe3_26 e = .matched ↔ confirmed check_1546c9175fe3_26 e :=
  matched_iff check_1546c9175fe3_26 e
example : tests check_1546c9175fe3_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第二十八条（节选）　县级以上人民政府交通运输主管部门按照职责统筹安排公路养护计划，避免集中进行公路养护作业造成交通堵塞。
明列依据与办理记录核对
-/
def check_1546c9175fe3_28 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", .record, .plan, "按照职责统筹安排公路养护计划", "避免集中进行公路养护作业造成交通堵塞"⟩
theorem rule_1546c9175fe3_28 (e : Evidence) :
    review check_1546c9175fe3_28 e = .matched ↔ confirmed check_1546c9175fe3_28 e :=
  matched_iff check_1546c9175fe3_28 e
example : tests check_1546c9175fe3_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第七条（节选）　县级以上人民政府的农业行政主管部门，依照国家有关法律、法规的规定，对农业生态环境保护工作实施监督管理。
明列依据与办理记录核对
-/
def check_41386f0ad75b_7 : Rule :=
  ⟨"县级以上人民政府的农业行政主管部门，", .record, .rule, "依照国家有关法律、法规的规定", "对农业生态环境保护工作实施监督管理"⟩
theorem rule_41386f0ad75b_7 (e : Evidence) :
    review check_41386f0ad75b_7 e = .matched ↔ confirmed check_41386f0ad75b_7 e :=
  matched_iff check_41386f0ad75b_7 e
example : tests check_41386f0ad75b_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第三十条（节选）　省环境保护行政主管部门根据保护农业生态环境的需要，制定地方农业生态环境标准。
实际情况和需要核对
-/
def check_41386f0ad75b_30 : Rule :=
  ⟨"省环境保护行政主管部门", .record, .need, "根据保护农业生态环境的需要", "制定地方农业生态环境标准"⟩
theorem rule_41386f0ad75b_30 (e : Evidence) :
    review check_41386f0ad75b_30 e = .matched ↔ confirmed check_41386f0ad75b_30 e :=
  matched_iff check_41386f0ad75b_30 e
example : tests check_41386f0ad75b_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第十一条（节选）　县级人民政府交通运输行政主管部门依据农村公路规划，会同本级人民政府发展改革、财政部门提出农村公路年度建设计划，
明列依据与办理记录核对
-/
def check_77511b143c63_11 : Rule :=
  ⟨"县级人民政府交通运输行政主管部门", .record, .plan, "依据农村公路规划", "会同本级人民政府发展改革、财政部门提出农村公路年度建设计划"⟩
theorem rule_77511b143c63_11 (e : Evidence) :
    review check_77511b143c63_11 e = .matched ↔ confirmed check_77511b143c63_11 e :=
  matched_iff check_77511b143c63_11 e
example : tests check_77511b143c63_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第三十三条（节选）　仲裁员依法开展劳动人事争议仲裁活动的，按照有关规定给予办案补助。
明列依据与办理记录核对
-/
def check_5546a2343297_33 : Rule :=
  ⟨"仲裁员依法开展劳动人事争议仲裁活动的，", .record, .rule, "按照有关规定", "给予办案补助"⟩
theorem rule_5546a2343297_33 (e : Evidence) :
    review check_5546a2343297_33 e = .matched ↔ confirmed check_5546a2343297_33 e :=
  matched_iff check_5546a2343297_33 e
example : tests check_5546a2343297_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第十条（节选）　法律、法规实施主管机关应当按照执法检查要求，认真进行自查自纠，
明列依据与办理记录核对
-/
def check_f14b4dd1680f_10 : Rule :=
  ⟨"法律、法规实施主管机关", .duty, .requirement, "按照执法检查要求", "认真进行自查自纠"⟩
theorem rule_f14b4dd1680f_10 (e : Evidence) :
    review check_f14b4dd1680f_10 e = .matched ↔ confirmed check_f14b4dd1680f_10 e :=
  matched_iff check_f14b4dd1680f_10 e
example : tests check_f14b4dd1680f_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第十七条（节选）　少数民族的代表名额，依照选举法第五章的规定确定和分配。
明列依据与办理记录核对
-/
def check_8238333422ae_17 : Rule :=
  ⟨"少数民族的代表名额，", .record, .rule, "依照选举法第五章的规定", "确定和分配"⟩
theorem rule_8238333422ae_17 (e : Evidence) :
    review check_8238333422ae_17 e = .matched ↔ confirmed check_8238333422ae_17 e :=
  matched_iff check_8238333422ae_17 e
example : tests check_8238333422ae_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第三十七条（节选）　在选民直接选举人民代表大会的代表时，选民根据选举委员会的规定，凭身份证或者选民证领取选票。
明列依据与办理记录核对
-/
def check_8238333422ae_37 : Rule :=
  ⟨"在选民直接选举人民代表大会的代表时，选民", .record, .rule, "根据选举委员会的规定", "凭身份证或者选民证领取选票"⟩
theorem rule_8238333422ae_37 (e : Evidence) :
    review check_8238333422ae_37 e = .matched ↔ confirmed check_8238333422ae_37 e :=
  matched_iff check_8238333422ae_37 e
example : tests check_8238333422ae_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第五十一条（节选）　罢免各级人民代表大会代表的程序和方式，依照选举法的相关规定办理。
明列依据与办理记录核对
-/
def check_8238333422ae_51 : Rule :=
  ⟨"罢免各级人民代表大会代表的程序和方式，", .record, .rule, "依照选举法的相关规定", "办理"⟩
theorem rule_8238333422ae_51 (e : Evidence) :
    review check_8238333422ae_51 e = .matched ↔ confirmed check_8238333422ae_51 e :=
  matched_iff check_8238333422ae_51 e
example : tests check_8238333422ae_51 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第四条（节选）　在商会中，根据中国共产党章程的规定，设立中国共产党的组织，
明列依据与办理记录核对
-/
def check_9a2f85d84462_4 : Rule :=
  ⟨"在商会中，", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党的组织"⟩
theorem rule_9a2f85d84462_4 (e : Evidence) :
    review check_9a2f85d84462_4 e = .matched ↔ confirmed check_9a2f85d84462_4 e :=
  matched_iff check_9a2f85d84462_4 e
example : tests check_9a2f85d84462_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第五条（节选）　企业、个体工商户和其他经济组织依照商会章程规定，自愿申请加入或者退出商会。
明列依据与办理记录核对
-/
def check_9a2f85d84462_5 : Rule :=
  ⟨"企业、个体工商户和其他经济组织", .record, .rule, "依照商会章程规定", "自愿申请加入或者退出商会"⟩
theorem rule_9a2f85d84462_5 (e : Evidence) :
    review check_9a2f85d84462_5 e = .matched ↔ confirmed check_9a2f85d84462_5 e :=
  matched_iff check_9a2f85d84462_5 e
example : tests check_9a2f85d84462_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第十九条（节选）　农民集体所有土地使用权出租、转让发生争议的，依照国务院有关规定处理。
明列依据与办理记录核对
-/
def check_a790cf29f769_19 : Rule :=
  ⟨"农民集体所有土地使用权出租、转让发生争议的，", .record, .rule, "依照国务院有关规定", "处理"⟩
theorem rule_a790cf29f769_19 (e : Evidence) :
    review check_a790cf29f769_19 e = .matched ↔ confirmed check_a790cf29f769_19 e :=
  matched_iff check_a790cf29f769_19 e
example : tests check_a790cf29f769_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第二十条（节选）　铁路留用土地权属不清的，按照铁路留用土地的有关规定确定权属。
明列依据与办理记录核对
-/
def check_a790cf29f769_20 : Rule :=
  ⟨"铁路留用土地权属不清的，", .record, .rule, "按照铁路留用土地的有关规定", "确定权属"⟩
theorem rule_a790cf29f769_20 (e : Evidence) :
    review check_a790cf29f769_20 e = .matched ↔ confirmed check_a790cf29f769_20 e :=
  matched_iff check_a790cf29f769_20 e
example : tests check_a790cf29f769_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第二十一条（节选）　国家需要收回时，按照《办法》规定办理。
明列依据与办理记录核对
-/
def check_a790cf29f769_21 : Rule :=
  ⟨"国家需要收回时，", .record, .rule, "按照《办法》规定", "办理"⟩
theorem rule_a790cf29f769_21 (e : Evidence) :
    review check_a790cf29f769_21 e = .matched ↔ confirmed check_a790cf29f769_21 e :=
  matched_iff check_a790cf29f769_21 e
example : tests check_a790cf29f769_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第二十四条（节选）　一九八七年一月一日以后占用土地发生权属争议的，按照《中华人民共和国土地管理法》及有关法律、法规的规定处理。
明列依据与办理记录核对
-/
def check_a790cf29f769_24 : Rule :=
  ⟨"一九八七年一月一日以后占用土地发生权属争议的，", .record, .rule, "按照《中华人民共和国土地管理法》及有关法律、法规的规定", "处理"⟩
theorem rule_a790cf29f769_24 (e : Evidence) :
    review check_a790cf29f769_24 e = .matched ↔ confirmed check_a790cf29f769_24 e :=
  matched_iff check_a790cf29f769_24 e
example : tests check_a790cf29f769_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第五条（节选）　县级以上人民政府自然资源等部门按照职责分工，做好本行政区域内地下水调查、监测等相关工作。
明列依据与办理记录核对
-/
def check_49950c55d872_5 : Rule :=
  ⟨"县级以上人民政府自然资源等部门", .record, .division, "按照职责分工", "做好本行政区域内地下水调查、监测等相关工作"⟩
theorem rule_49950c55d872_5 (e : Evidence) :
    review check_49950c55d872_5 e = .matched ↔ confirmed check_49950c55d872_5 e :=
  matched_iff check_49950c55d872_5 e
example : tests check_49950c55d872_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第十四条（节选）　县级以上人民政府按照国家规定建立健全地下水水权交易制度，
明列依据与办理记录核对
-/
def check_49950c55d872_14 : Rule :=
  ⟨"县级以上人民政府", .record, .rule, "按照国家规定", "建立健全地下水水权交易制度"⟩
theorem rule_49950c55d872_14 (e : Evidence) :
    review check_49950c55d872_14 e = .matched ↔ confirmed check_49950c55d872_14 e :=
  matched_iff check_49950c55d872_14 e
example : tests check_49950c55d872_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第四十六条（节选）　城市公共汽车客运经营企业接受委托提供校车服务的，按照国务院《校车安全管理条例》有关规定执行。
明列依据与办理记录核对
-/
def check_6a7ae0dcc4db_46 : Rule :=
  ⟨"城市公共汽车客运经营企业接受委托提供校车服务的，", .record, .rule, "按照国务院《校车安全管理条例》有关规定", "执行"⟩
theorem rule_6a7ae0dcc4db_46 (e : Evidence) :
    review check_6a7ae0dcc4db_46 e = .matched ↔ confirmed check_6a7ae0dcc4db_46 e :=
  matched_iff check_6a7ae0dcc4db_46 e
example : tests check_6a7ae0dcc4db_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第三十条（节选）　符合国家税收优惠政策的大数据企业按照规定享受优惠政策。
明列依据与办理记录核对
-/
def check_c9e07fee6bf6_30 : Rule :=
  ⟨"符合国家税收优惠政策的大数据企业", .record, .rule, "按照规定", "享受优惠政策"⟩
theorem rule_c9e07fee6bf6_30 (e : Evidence) :
    review check_c9e07fee6bf6_30 e = .matched ↔ confirmed check_c9e07fee6bf6_30 e :=
  matched_iff check_c9e07fee6bf6_30 e
example : tests check_c9e07fee6bf6_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第四十六条（节选）　对幼儿园其他费用的收取，按照义务教育阶段学校的标准执行。
明列依据与办理记录核对
-/
def check_4a2203e96636_46 : Rule :=
  ⟨"对幼儿园其他费用的收取，", .record, .standard, "按照义务教育阶段学校的标准", "执行"⟩
theorem rule_4a2203e96636_46 (e : Evidence) :
    review check_4a2203e96636_46 e = .matched ↔ confirmed check_4a2203e96636_46 e :=
  matched_iff check_4a2203e96636_46 e
example : tests check_4a2203e96636_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第六十条（节选）　中外合作举办幼儿园的，按照《中华人民共和国中外合作办学条例》的有关规定办理。
明列依据与办理记录核对
-/
def check_4a2203e96636_60 : Rule :=
  ⟨"中外合作举办幼儿园的，", .record, .rule, "按照《中华人民共和国中外合作办学条例》的有关规定", "办理"⟩
theorem rule_4a2203e96636_60 (e : Evidence) :
    review check_4a2203e96636_60 e = .matched ↔ confirmed check_4a2203e96636_60 e :=
  matched_iff check_4a2203e96636_60 e
example : tests check_4a2203e96636_60 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第十三条（节选）　宗教院校的教师资格认定、职称评审聘任和学生学位授予以及外籍专业人员聘用，按照国务院《宗教事务条例》和国家有关规定办理。
明列依据与办理记录核对
-/
def check_761811f510b9_13 : Rule :=
  ⟨"宗教院校的教师资格认定、职称评审聘任和学生学位授予以及外籍专业人员聘用，", .record, .rule, "按照国务院《宗教事务条例》和国家有关规定", "办理"⟩
theorem rule_761811f510b9_13 (e : Evidence) :
    review check_761811f510b9_13 e = .matched ↔ confirmed check_761811f510b9_13 e :=
  matched_iff check_761811f510b9_13 e
example : tests check_761811f510b9_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第二十六条（节选）　在寺观教堂内修建大型露天宗教造像，按照国务院《宗教事务条例》有关规定办理。
明列依据与办理记录核对
-/
def check_761811f510b9_26 : Rule :=
  ⟨"在寺观教堂内修建大型露天宗教造像，", .record, .rule, "按照国务院《宗教事务条例》有关规定", "办理"⟩
theorem rule_761811f510b9_26 (e : Evidence) :
    review check_761811f510b9_26 e = .matched ↔ confirmed check_761811f510b9_26 e :=
  matched_iff check_761811f510b9_26 e
example : tests check_761811f510b9_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第三十七条（节选）　对建设用地土壤污染风险管控和修复名录中的地块，按照《中华人民共和国土壤污染防治法》和有关法律、行政法规规定，采取相应的风险管控、修复措施。
明列依据与办理记录核对
-/
def check_f81f171ae96c_37 : Rule :=
  ⟨"对建设用地土壤污染风险管控和修复名录中的地块，", .record, .rule, "按照《中华人民共和国土壤污染防治法》和有关法律、行政法规规定", "采取相应的风险管控、修复措施"⟩
theorem rule_f81f171ae96c_37 (e : Evidence) :
    review check_f81f171ae96c_37 e = .matched ↔ confirmed check_f81f171ae96c_37 e :=
  matched_iff check_f81f171ae96c_37 e
example : tests check_f81f171ae96c_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第三十四条（节选）　登记失业人员参加公共就业服务机构安排的就业培训、职业介绍等就业服务活动，按照规定向公共就业服务机构告知就业失业状况。
明列依据与办理记录核对
-/
def check_f70dffa541a2_34 : Rule :=
  ⟨"登记失业人员参加公共就业服务机构安排的就业培训、职业介绍等就业服务活动，", .record, .rule, "按照规定", "向公共就业服务机构告知就业失业状况"⟩
theorem rule_f70dffa541a2_34 (e : Evidence) :
    review check_f70dffa541a2_34 e = .matched ↔ confirmed check_f70dffa541a2_34 e :=
  matched_iff check_f70dffa541a2_34 e
example : tests check_f70dffa541a2_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第九条（节选）　县级以上人民政府文物行政部门根据文物保护需要，组织编制本行政区域内不可移动文物保护规划，
实际情况和需要核对
-/
def check_13b2d9a92c3e_9 : Rule :=
  ⟨"县级以上人民政府文物行政部门", .record, .need, "根据文物保护需要", "组织编制本行政区域内不可移动文物保护规划"⟩
theorem rule_13b2d9a92c3e_9 (e : Evidence) :
    review check_13b2d9a92c3e_9 e = .matched ↔ confirmed check_13b2d9a92c3e_9 e :=
  matched_iff check_13b2d9a92c3e_9 e
example : tests check_13b2d9a92c3e_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第四条（节选）　开展规划和建设项目的环境影响评价，应当按照生态环境分区管控方案和生态环境准入清单要求，将生态保护红线、环境质量底线、资源利用上线落实到规划范围或者建设项目所在生态环境分区管控单元。
明列依据与办理记录核对
-/
def check_ae52862f7280_4 : Rule :=
  ⟨"开展规划和建设项目的环境影响评价，", .duty, .requirement, "按照生态环境分区管控方案和生态环境准入清单要求", "将生态保护红线、环境质量底线、资源利用上线落实到规划范围或者建设项目所在生态环境分区管控单元"⟩
theorem rule_ae52862f7280_4 (e : Evidence) :
    review check_ae52862f7280_4 e = .matched ↔ confirmed check_ae52862f7280_4 e :=
  matched_iff check_ae52862f7280_4 e
example : tests check_ae52862f7280_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第十六条（节选）　开采有自然发火或者水害的矿山，必须按行业安全规程的要求制定预防措施，
明列依据与办理记录核对
-/
def check_f641ea2e23fc_16 : Rule :=
  ⟨"开采有自然发火或者水害的矿山，", .duty, .requirement, "按行业安全规程的要求", "制定预防措施"⟩
theorem rule_f641ea2e23fc_16 (e : Evidence) :
    review check_f641ea2e23fc_16 e = .matched ↔ confirmed check_f641ea2e23fc_16 e :=
  matched_iff check_f641ea2e23fc_16 e
example : tests check_f641ea2e23fc_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第二十九条（节选）　矿山企业对女职工按照国家和本省有关规定，实行特殊劳动保护，
明列依据与办理记录核对
-/
def check_f641ea2e23fc_29 : Rule :=
  ⟨"矿山企业对女职工", .record, .rule, "按照国家和本省有关规定", "实行特殊劳动保护"⟩
theorem rule_f641ea2e23fc_29 (e : Evidence) :
    review check_f641ea2e23fc_29 e = .matched ↔ confirmed check_f641ea2e23fc_29 e :=
  matched_iff check_f641ea2e23fc_29 e
example : tests check_f641ea2e23fc_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第四十二条（节选）　矿山企业对矿山事故中伤亡的职工，按照国家抚恤、保险的有关规定给予抚恤或者补偿。
明列依据与办理记录核对
-/
def check_f641ea2e23fc_42 : Rule :=
  ⟨"矿山企业对矿山事故中伤亡的职工，", .record, .rule, "按照国家抚恤、保险的有关规定", "给予抚恤或者补偿"⟩
theorem rule_f641ea2e23fc_42 (e : Evidence) :
    review check_f641ea2e23fc_42 e = .matched ↔ confirmed check_f641ea2e23fc_42 e :=
  matched_iff check_f641ea2e23fc_42 e
example : tests check_f641ea2e23fc_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第四条（节选）　县级以上人民政府发展改革、自然资源、农业农村、粮食和储备等主管部门按照职责分工，协同配合，
明列依据与办理记录核对
-/
def check_6af9ac4b316a_4 : Rule :=
  ⟨"县级以上人民政府发展改革、自然资源、农业农村、粮食和储备等主管部门", .record, .division, "按照职责分工", "协同配合"⟩
theorem rule_6af9ac4b316a_4 (e : Evidence) :
    review check_6af9ac4b316a_4 e = .matched ↔ confirmed check_6af9ac4b316a_4 e :=
  matched_iff check_6af9ac4b316a_4 e
example : tests check_6af9ac4b316a_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第三十三条（节选）　水库、水电站、拦河闸坝等工程汛期调度运用计划的制定和审批，按照法律、行政法规和国家防汛指挥机构有关规定执行。
明列依据与办理记录核对
-/
def check_e15fc4cfeab0_33 : Rule :=
  ⟨"水库、水电站、拦河闸坝等工程汛期调度运用计划的制定和审批，", .record, .rule, "按照法律、行政法规和国家防汛指挥机构有关规定", "执行"⟩
theorem rule_e15fc4cfeab0_33 (e : Evidence) :
    review check_e15fc4cfeab0_33 e = .matched ↔ confirmed check_e15fc4cfeab0_33 e :=
  matched_iff check_e15fc4cfeab0_33 e
example : tests check_e15fc4cfeab0_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第二条（节选）　审计机关依据法律、法规和国家其他有关财政收支、财务收支的规定进行审计评价，
明列依据与办理记录核对
-/
def check_21f3867fc71d_2 : Rule :=
  ⟨"审计机关", .record, .rule, "依据法律、法规和国家其他有关财政收支、财务收支的规定", "进行审计评价"⟩
theorem rule_21f3867fc71d_2 (e : Evidence) :
    review check_21f3867fc71d_2 e = .matched ↔ confirmed check_21f3867fc71d_2 e :=
  matched_iff check_21f3867fc71d_2 e
example : tests check_21f3867fc71d_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第十三条（节选）　建设工程按照建设程序，实行全过程工程造价控制，
明列依据与办理记录核对
-/
def check_49976b2cb930_13 : Rule :=
  ⟨"建设工程", .record, .process, "按照建设程序", "实行全过程工程造价控制"⟩
theorem rule_49976b2cb930_13 (e : Evidence) :
    review check_49976b2cb930_13 e = .matched ↔ confirmed check_49976b2cb930_13 e :=
  matched_iff check_49976b2cb930_13 e
example : tests check_49976b2cb930_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第三十三条（节选）　引江济淮工程建设运营单位按照规定收取船舶过闸费，
明列依据与办理记录核对
-/
def check_69948308459d_33 : Rule :=
  ⟨"引江济淮工程建设运营单位", .record, .rule, "按照规定", "收取船舶过闸费"⟩
theorem rule_69948308459d_33 (e : Evidence) :
    review check_69948308459d_33 e = .matched ↔ confirmed check_69948308459d_33 e :=
  matched_iff check_69948308459d_33 e
example : tests check_69948308459d_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第十二条（节选）　志愿服务组织根据中国共产党章程的规定，设立中国共产党的组织，
明列依据与办理记录核对
-/
def check_66b8747fe55b_12 : Rule :=
  ⟨"志愿服务组织", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党的组织"⟩
theorem rule_66b8747fe55b_12 (e : Evidence) :
    review check_66b8747fe55b_12 e = .matched ↔ confirmed check_66b8747fe55b_12 e :=
  matched_iff check_66b8747fe55b_12 e
example : tests check_66b8747fe55b_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第十六条（节选）　技术交易者应当按照《中华人民共和国统计法》和有关规定，向技术市场主管部门提供技术交易统计资料，
明列依据与办理记录核对
-/
def check_ddacd40fa304_16 : Rule :=
  ⟨"技术交易者", .duty, .rule, "按照《中华人民共和国统计法》和有关规定", "向技术市场主管部门提供技术交易统计资料"⟩
theorem rule_ddacd40fa304_16 (e : Evidence) :
    review check_ddacd40fa304_16 e = .matched ↔ confirmed check_ddacd40fa304_16 e :=
  matched_iff check_ddacd40fa304_16 e
example : tests check_ddacd40fa304_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第五条（节选）　县级以上人民政府根据新能源汽车产业集群发展需要，将新能源汽车产业发展纳入国民经济和社会发展计划，
实际情况和需要核对
-/
def check_935fed87757d_5 : Rule :=
  ⟨"县级以上人民政府", .record, .need, "根据新能源汽车产业集群发展需要", "将新能源汽车产业发展纳入国民经济和社会发展计划"⟩
theorem rule_935fed87757d_5 (e : Evidence) :
    review check_935fed87757d_5 e = .matched ↔ confirmed check_935fed87757d_5 e :=
  matched_iff check_935fed87757d_5 e
example : tests check_935fed87757d_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
原文节选
第二十六条（节选）　各级机关在保障正常工作秩序和安全的前提下，可以结合实际，推进机关公共设施便民利用。
明列依据与可选行为核对
-/
def check_2aa9dca3357f_26 : Rule :=
  ⟨"各级机关在保障正常工作秩序和安全的前提下，", .option, .circumstance, "结合实际", "推进机关公共设施便民利用"⟩
theorem rule_2aa9dca3357f_26 (e : Evidence) :
    review check_2aa9dca3357f_26 e = .matched ↔ confirmed check_2aa9dca3357f_26 e :=
  matched_iff check_2aa9dca3357f_26 e
example : tests check_2aa9dca3357f_26 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文节选
第五条（节选）　县级以上人民政府其他有关部门按照职责分工，做好气象灾害防御的有关工作。
明列依据与办理记录核对
-/
def check_bbd810c42320_5 : Rule :=
  ⟨"县级以上人民政府其他有关部门", .record, .division, "按照职责分工", "做好气象灾害防御的有关工作"⟩
theorem rule_bbd810c42320_5 (e : Evidence) :
    review check_bbd810c42320_5 e = .matched ↔ confirmed check_bbd810c42320_5 e :=
  matched_iff check_bbd810c42320_5 e
example : tests check_bbd810c42320_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第八条（节选）　其保护范围按照国家和省有关气象观测环境的技术要求执行。
明列依据与办理记录核对
-/
def check_76b96af48ee4_8 : Rule :=
  ⟨"其保护范围", .record, .requirement, "按照国家和省有关气象观测环境的技术要求", "执行"⟩
theorem rule_76b96af48ee4_8 (e : Evidence) :
    review check_76b96af48ee4_8 e = .matched ↔ confirmed check_76b96af48ee4_8 e :=
  matched_iff check_76b96af48ee4_8 e
example : tests check_76b96af48ee4_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第十三条（节选）　气象台站应当按照气象技术规范要求，准确、及时制作并发布气象预报和灾害性天气警报，
明列依据与办理记录核对
-/
def check_76b96af48ee4_13 : Rule :=
  ⟨"气象台站", .duty, .requirement, "按照气象技术规范要求", "准确、及时制作并发布气象预报和灾害性天气警报"⟩
theorem rule_76b96af48ee4_13 (e : Evidence) :
    review check_76b96af48ee4_13 e = .matched ↔ confirmed check_76b96af48ee4_13 e :=
  matched_iff check_76b96af48ee4_13 e
example : tests check_76b96af48ee4_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织结合自身职责和工作实际，向职工、未成年人、妇女、残疾人等特定群体提供与其特点和需求相适应的法律援助服务。
实际情况和需要核对
-/
def check_fedb2f4f837a_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", .record, .circumstance, "结合自身职责和工作实际", "向职工、未成年人、妇女、残疾人等特定群体提供与其特点和需求相适应的法律援助服务"⟩
theorem rule_fedb2f4f837a_6 (e : Evidence) :
    review check_fedb2f4f837a_6 e = .matched ↔ confirmed check_fedb2f4f837a_6 e :=
  matched_iff check_fedb2f4f837a_6 e
example : tests check_fedb2f4f837a_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第四十四条（节选）　其他依法成立的消费者组织依照法律、法规及其章程的规定，开展消费者合法权益保护活动。
明列依据与办理记录核对
-/
def check_eb3019d1c5c5_44 : Rule :=
  ⟨"其他依法成立的消费者组织", .record, .rule, "依照法律、法规及其章程的规定", "开展消费者合法权益保护活动"⟩
theorem rule_eb3019d1c5c5_44 (e : Evidence) :
    review check_eb3019d1c5c5_44 e = .matched ↔ confirmed check_eb3019d1c5c5_44 e :=
  matched_iff check_eb3019d1c5c5_44 e
example : tests check_eb3019d1c5c5_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第七条（节选）　电力设施的保护范围、保护区按照国务院《电力设施保护条例》等国家有关规定确定。
明列依据与办理记录核对
-/
def check_d623e5a040e0_7 : Rule :=
  ⟨"电力设施的保护范围、保护区", .record, .rule, "按照国务院《电力设施保护条例》等国家有关规定", "确定"⟩
theorem rule_d623e5a040e0_7 (e : Evidence) :
    review check_d623e5a040e0_7 e = .matched ↔ confirmed check_d623e5a040e0_7 e :=
  matched_iff check_d623e5a040e0_7 e
example : tests check_d623e5a040e0_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第三条（节选）　畜产品生产者、经营者应当依照法律、法规和畜产品质量安全标准从事生产、经营活动，
明列依据与办理记录核对
-/
def check_5bf7acbd44e9_3 : Rule :=
  ⟨"畜产品生产者、经营者", .duty, .standard, "依照法律、法规和畜产品质量安全标准", "从事生产、经营活动"⟩
theorem rule_5bf7acbd44e9_3 (e : Evidence) :
    review check_5bf7acbd44e9_3 e = .matched ↔ confirmed check_5bf7acbd44e9_3 e :=
  matched_iff check_5bf7acbd44e9_3 e
example : tests check_5bf7acbd44e9_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第三十条（节选）　电子商务平台经营者、展会主办方或者承办方应当根据实际，建立知识产权保护规则和侵权投诉快速处理机制，
实际情况和需要核对
-/
def check_ba9d82092c0d_30 : Rule :=
  ⟨"电子商务平台经营者、展会主办方或者承办方", .duty, .circumstance, "根据实际", "建立知识产权保护规则和侵权投诉快速处理机制"⟩
theorem rule_ba9d82092c0d_30 (e : Evidence) :
    review check_ba9d82092c0d_30 e = .matched ↔ confirmed check_ba9d82092c0d_30 e :=
  matched_iff check_ba9d82092c0d_30 e
example : tests check_ba9d82092c0d_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第四十一条（节选）　探矿权人、采矿权人对勘查范围、矿区范围发生争议的，按国务院《矿产资源勘查区块登记管理办法》、《矿产资源开采登记管理办法》的规定处理。
明列依据与办理记录核对
-/
def check_a5e857bb1b65_41 : Rule :=
  ⟨"探矿权人、采矿权人对勘查范围、矿区范围发生争议的，", .record, .rule, "按国务院《矿产资源勘查区块登记管理办法》、《矿产资源开采登记管理办法》的规定", "处理"⟩
theorem rule_a5e857bb1b65_41 (e : Evidence) :
    review check_a5e857bb1b65_41 e = .matched ↔ confirmed check_a5e857bb1b65_41 e :=
  matched_iff check_a5e857bb1b65_41 e
example : tests check_a5e857bb1b65_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文节选
第四十四条（节选）　建立并实施质量守信激励和失信惩戒制度，对守信主体按照规定予以激励，
明列依据与办理记录核对
-/
def check_9caecd392556_44 : Rule :=
  ⟨"建立并实施质量守信激励和失信惩戒制度，对守信主体", .record, .rule, "按照规定", "予以激励"⟩
theorem rule_9caecd392556_44 (e : Evidence) :
    review check_9caecd392556_44 e = .matched ↔ confirmed check_9caecd392556_44 e :=
  matched_iff check_9caecd392556_44 e
example : tests check_9caecd392556_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第二条（节选）　根据保护风景名胜资源和生态环境的需要，在风景名胜区外围确定保护地带。
实际情况和需要核对
-/
def check_f60178427837_2 : Rule :=
  ⟨"", .record, .need, "根据保护风景名胜资源和生态环境的需要", "在风景名胜区外围确定保护地带"⟩
theorem rule_f60178427837_2 (e : Evidence) :
    review check_f60178427837_2 e = .matched ↔ confirmed check_f60178427837_2 e :=
  matched_iff check_f60178427837_2 e
example : tests check_f60178427837_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
