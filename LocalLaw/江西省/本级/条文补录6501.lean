import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第七条（节选）　乡镇人民代表大会每届第一次会议的预备会议，由上一次乡镇人民代表大会主席团主持。
明示承办与办理环节
-/
def check_7056a9596333_7 : Rule :=
  ⟨"乡镇人民代表大会每届第一次会议的预备会议，", false, .presidium, "上一次乡镇人民代表大会主席团", .operation, "主持"⟩
theorem rule_7056a9596333_7 (e : Evidence) :
    review check_7056a9596333_7 e = .matched ↔ confirmed check_7056a9596333_7 e :=
  matched_iff check_7056a9596333_7 e
example : tests check_7056a9596333_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第三十九条（节选）　违反本条例第十三条规定，产品质量行政执法人员在查封或者扣押产品时滥用职权，使被查封者或者被扣押者的合法权益受到损害的，由其所在单位承担赔偿责任，
明示承办与办理环节
-/
def check_4fa737f7272e_39 : Rule :=
  ⟨"违反本条例第十三条规定，产品质量行政执法人员在查封或者扣押产品时滥用职权，使被查封者或者被扣押者的合法权益受到损害的，", false, .unit, "其所在单位", .operation, "承担赔偿责任"⟩
theorem rule_4fa737f7272e_39 (e : Evidence) :
    review check_4fa737f7272e_39 e = .matched ↔ confirmed check_4fa737f7272e_39 e :=
  matched_iff check_4fa737f7272e_39 e
example : tests check_4fa737f7272e_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第四十三条（节选）　本条例具体应用中的问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_4fa737f7272e_43 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_4fa737f7272e_43 (e : Evidence) :
    review check_4fa737f7272e_43 e = .matched ↔ confirmed check_4fa737f7272e_43 e :=
  matched_iff check_4fa737f7272e_43 e
example : tests check_4fa737f7272e_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第二十七条（节选）　质询案由主任会议决定，
明示承办与办理环节
-/
def check_5b9d75f7c1e4_27 : Rule :=
  ⟨"质询案", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_5b9d75f7c1e4_27 (e : Evidence) :
    review check_5b9d75f7c1e4_27 e = .matched ↔ confirmed check_5b9d75f7c1e4_27 e :=
  matched_iff check_5b9d75f7c1e4_27 e
example : tests check_5b9d75f7c1e4_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第四条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_c00bf9c04d49_4 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_c00bf9c04d49_4 (e : Evidence) :
    review check_c00bf9c04d49_4 e = .matched ↔ confirmed check_c00bf9c04d49_4 e :=
  matched_iff check_c00bf9c04d49_4 e
example : tests check_c00bf9c04d49_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第十条（节选）　预备会议由省人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_c00bf9c04d49_10 : Rule :=
  ⟨"预备会议", false, .standing, "省人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_c00bf9c04d49_10 (e : Evidence) :
    review check_c00bf9c04d49_10 e = .matched ↔ confirmed check_c00bf9c04d49_10 e :=
  matched_iff check_c00bf9c04d49_10 e
example : tests check_c00bf9c04d49_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第三十七条（节选）　企业违反本条例第十四条第三款规定的，由县级以上人民政府人力资源和社会保障主管部门责令企业恢复职工方代表的工作，
明示承办与办理环节
-/
def check_835ef11d152a_37 : Rule :=
  ⟨"企业违反本条例第十四条第三款规定的，", false, .department, "县级以上人民政府人力资源和社会保障主管部门", .order, "责令企业恢复职工方代表的工作"⟩
theorem rule_835ef11d152a_37 (e : Evidence) :
    review check_835ef11d152a_37 e = .matched ↔ confirmed check_835ef11d152a_37 e :=
  matched_iff check_835ef11d152a_37 e
example : tests check_835ef11d152a_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文节选
第八条（节选）　具备条件的县（市），由本级人民政府规定城区内的工程建设项目禁止现场搅拌混凝土。
明示承办与办理环节
-/
def check_e9342f51833b_8 : Rule :=
  ⟨"具备条件的县（市），", false, .government, "本级人民政府", .decision, "规定城区内的工程建设项目禁止现场搅拌混凝土"⟩
theorem rule_e9342f51833b_8 (e : Evidence) :
    review check_e9342f51833b_8 e = .matched ↔ confirmed check_e9342f51833b_8 e :=
  matched_iff check_e9342f51833b_8 e
example : tests check_e9342f51833b_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文节选
第十六条（节选）　违反本条例规定，工程建设项目应当使用散装水泥、预拌混凝土而未使用的，由所在地工业和信息化主管部门责令限期改正，
明示承办与办理环节
-/
def check_e9342f51833b_16 : Rule :=
  ⟨"违反本条例规定，工程建设项目应当使用散装水泥、预拌混凝土而未使用的，", false, .department, "所在地工业和信息化主管部门", .order, "责令限期改正"⟩
theorem rule_e9342f51833b_16 (e : Evidence) :
    review check_e9342f51833b_16 e = .matched ↔ confirmed check_e9342f51833b_16 e :=
  matched_iff check_e9342f51833b_16 e
example : tests check_e9342f51833b_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文节选
第十七条（节选）　违反本条例规定，工程建设项目配套设立的预拌混凝土搅拌站未在规定期限内自行拆除的，或者预拌混凝土搅拌站的设立不符合布点方案，由所在地工业和信息化主管部门责令限期改正；
明示承办与办理环节
-/
def check_e9342f51833b_17 : Rule :=
  ⟨"违反本条例规定，工程建设项目配套设立的预拌混凝土搅拌站未在规定期限内自行拆除的，或者预拌混凝土搅拌站的设立不符合布点方案，", false, .department, "所在地工业和信息化主管部门", .order, "责令限期改正"⟩
theorem rule_e9342f51833b_17 (e : Evidence) :
    review check_e9342f51833b_17 e = .matched ↔ confirmed check_e9342f51833b_17 e :=
  matched_iff check_e9342f51833b_17 e
example : tests check_e9342f51833b_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第十条（节选）　义务植树的地点应当坚持就地就近原则，由绿化委员会指定，
明示承办与办理环节
-/
def check_2928b3afe208_10 : Rule :=
  ⟨"义务植树的地点应当坚持就地就近原则，", false, .committee, "绿化委员会", .decision, "指定"⟩
theorem rule_2928b3afe208_10 (e : Evidence) :
    review check_2928b3afe208_10 e = .matched ↔ confirmed check_2928b3afe208_10 e :=
  matched_iff check_2928b3afe208_10 e
example : tests check_2928b3afe208_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第四十八条（节选）　违反本条例第二十八条规定，违背农民意愿推广农业机械产品的，由农业农村主管部门责令其改正并退还非法所得；
明示承办与办理环节
-/
def check_da1a1e9ed21e_48 : Rule :=
  ⟨"违反本条例第二十八条规定，违背农民意愿推广农业机械产品的，", false, .department, "农业农村主管部门", .order, "责令其改正并退还非法所得"⟩
theorem rule_da1a1e9ed21e_48 (e : Evidence) :
    review check_da1a1e9ed21e_48 e = .matched ↔ confirmed check_da1a1e9ed21e_48 e :=
  matched_iff check_da1a1e9ed21e_48 e
example : tests check_da1a1e9ed21e_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第三十六条（节选）　设区的市和县级的人民代表大会在选举上一级人民代表大会代表时，由各该级人民代表大会主席团主持。
明示承办与办理环节
-/
def check_a29e12877af3_36 : Rule :=
  ⟨"设区的市和县级的人民代表大会在选举上一级人民代表大会代表时，", false, .presidium, "各该级人民代表大会主席团", .operation, "主持"⟩
theorem rule_a29e12877af3_36 (e : Evidence) :
    review check_a29e12877af3_36 e = .matched ↔ confirmed check_a29e12877af3_36 e :=
  matched_iff check_a29e12877af3_36 e
example : tests check_a29e12877af3_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第五十七条（节选）　乡、民族乡、镇的人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，由主席团予以公告。
明示承办与办理环节
-/
def check_a29e12877af3_57 : Rule :=
  ⟨"乡、民族乡、镇的人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_a29e12877af3_57 (e : Evidence) :
    review check_a29e12877af3_57 e = .matched ↔ confirmed check_a29e12877af3_57 e :=
  matched_iff check_a29e12877af3_57 e
example : tests check_a29e12877af3_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第六十二条（节选）　县级以上的地方各级人民代表大会常务委员会组成人员，县级以上的地方各级人民代表大会的专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_a29e12877af3_62 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会组成人员，县级以上的地方各级人民代表大会的专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_a29e12877af3_62 (e : Evidence) :
    review check_a29e12877af3_62 e = .matched ↔ confirmed check_a29e12877af3_62 e :=
  matched_iff check_a29e12877af3_62 e
example : tests check_a29e12877af3_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第四条（节选）　统一征地办法由省人民政府另行规定。
明示承办与办理环节
-/
def check_0a05f7f7fd9a_4 : Rule :=
  ⟨"统一征地办法", false, .government, "省人民政府", .decision, "另行规定"⟩
theorem rule_0a05f7f7fd9a_4 (e : Evidence) :
    review check_0a05f7f7fd9a_4 e = .matched ↔ confirmed check_0a05f7f7fd9a_4 e :=
  matched_iff check_0a05f7f7fd9a_4 e
example : tests check_0a05f7f7fd9a_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第二十八条（节选）　以出让或者划拨方式取得土地使用权的，应当向出让的县级以上人民政府土地主管部门申请登记，经核实后，由同级人民政府颁发土地使用权证书。
明示承办与办理环节
-/
def check_0a05f7f7fd9a_28 : Rule :=
  ⟨"以出让或者划拨方式取得土地使用权的，应当向出让的县级以上人民政府土地主管部门申请登记，经核实后，", false, .government, "同级人民政府", .operation, "颁发土地使用权证书"⟩
theorem rule_0a05f7f7fd9a_28 (e : Evidence) :
    review check_0a05f7f7fd9a_28 e = .matched ↔ confirmed check_0a05f7f7fd9a_28 e :=
  matched_iff check_0a05f7f7fd9a_28 e
example : tests check_0a05f7f7fd9a_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第四十二条（节选）　本条例具体应用中的问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_0a05f7f7fd9a_42 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_0a05f7f7fd9a_42 (e : Evidence) :
    review check_0a05f7f7fd9a_42 e = .matched ↔ confirmed check_0a05f7f7fd9a_42 e :=
  matched_iff check_0a05f7f7fd9a_42 e
example : tests check_0a05f7f7fd9a_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第十五条（节选）　从事商品房开发建设的企业必须按国家规定承担微利住宅建设任务，具体办法由省人民政府另行规定。
明示承办与办理环节
-/
def check_8f8537c30b88_15 : Rule :=
  ⟨"从事商品房开发建设的企业必须按国家规定承担微利住宅建设任务，具体办法", false, .government, "省人民政府", .decision, "另行规定"⟩
theorem rule_8f8537c30b88_15 (e : Evidence) :
    review check_8f8537c30b88_15 e = .matched ↔ confirmed check_8f8537c30b88_15 e :=
  matched_iff check_8f8537c30b88_15 e
example : tests check_8f8537c30b88_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第三十二条（节选）　给用户造成损失的，由县级以上人民政府房产主管部门责令其赔偿损失，
明示承办与办理环节
-/
def check_8f8537c30b88_32 : Rule :=
  ⟨"给用户造成损失的，", false, .department, "县级以上人民政府房产主管部门", .order, "责令其赔偿损失"⟩
theorem rule_8f8537c30b88_32 (e : Evidence) :
    review check_8f8537c30b88_32 e = .matched ↔ confirmed check_8f8537c30b88_32 e :=
  matched_iff check_8f8537c30b88_32 e
example : tests check_8f8537c30b88_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第三十八条（节选）　本条例具体应用中的问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_8f8537c30b88_38 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_8f8537c30b88_38 (e : Evidence) :
    review check_8f8537c30b88_38 e = .matched ↔ confirmed check_8f8537c30b88_38 e :=
  matched_iff check_8f8537c30b88_38 e
example : tests check_8f8537c30b88_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第二十三条（节选）　无统一规定的，由全省性宗教团体规定。
明示承办与办理环节
-/
def check_6d7e5fd787dc_23 : Rule :=
  ⟨"无统一规定的，", false, .organization, "全省性宗教团体", .decision, "规定"⟩
theorem rule_6d7e5fd787dc_23 (e : Evidence) :
    review check_6d7e5fd787dc_23 e = .matched ↔ confirmed check_6d7e5fd787dc_23 e :=
  matched_iff check_6d7e5fd787dc_23 e
example : tests check_6d7e5fd787dc_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第三十六条（节选）　违反本条例规定，宗教教职人员擅自跨行政区域主持宗教活动的，由宗教事务部门责令停止活动，
明示承办与办理环节
-/
def check_6d7e5fd787dc_36 : Rule :=
  ⟨"违反本条例规定，宗教教职人员擅自跨行政区域主持宗教活动的，", false, .department, "宗教事务部门", .order, "责令停止活动"⟩
theorem rule_6d7e5fd787dc_36 (e : Evidence) :
    review check_6d7e5fd787dc_36 e = .matched ↔ confirmed check_6d7e5fd787dc_36 e :=
  matched_iff check_6d7e5fd787dc_36 e
example : tests check_6d7e5fd787dc_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第二十一条（节选）　对代表转交的人民群众的申诉、控告、检举等信件或者当面反映的有关问题，由本级人民代表大会常务委员会有关工作机构转交有关机关、组织研究处理并答复代表。
明示承办与办理环节
-/
def check_edbfb52739d6_21 : Rule :=
  ⟨"对代表转交的人民群众的申诉、控告、检举等信件或者当面反映的有关问题，", false, .agency, "本级人民代表大会常务委员会有关工作机构", .submission, "转交有关机关、组织研究处理并答复代表"⟩
theorem rule_edbfb52739d6_21 (e : Evidence) :
    review check_edbfb52739d6_21 e = .matched ↔ confirmed check_edbfb52739d6_21 e :=
  matched_iff check_edbfb52739d6_21 e
example : tests check_edbfb52739d6_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第四十七条（节选）　跟踪检查结束后，有关专门委员会或者常务委员会有关工作机构应当提出跟踪检查报告，由主任会议决定印发常务委员会组成人员或者提请常务委员会审议。
明示承办与办理环节
-/
def check_269aa5382a83_47 : Rule :=
  ⟨"跟踪检查结束后，有关专门委员会或者常务委员会有关工作机构应当提出跟踪检查报告，", false, .meeting, "主任会议", .decision, "决定印发常务委员会组成人员或者提请常务委员会审议"⟩
theorem rule_269aa5382a83_47 (e : Evidence) :
    review check_269aa5382a83_47 e = .matched ↔ confirmed check_269aa5382a83_47 e :=
  matched_iff check_269aa5382a83_47 e
example : tests check_269aa5382a83_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第二十七条（节选）　城市公共场所的设施和招牌、广告用字违反本办法有关规定的，由县级以上人民政府有关主管部门责令改正；
明示承办与办理环节
-/
def check_5347b250296c_27 : Rule :=
  ⟨"城市公共场所的设施和招牌、广告用字违反本办法有关规定的，", false, .department, "县级以上人民政府有关主管部门", .order, "责令改正"⟩
theorem rule_5347b250296c_27 (e : Evidence) :
    review check_5347b250296c_27 e = .matched ↔ confirmed check_5347b250296c_27 e :=
  matched_iff check_5347b250296c_27 e
example : tests check_5347b250296c_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第十七条（节选）　居民委员会成员不称职或者有违法行为的，由居民会议予以撤换，
明示承办与办理环节
-/
def check_cd1eb8dfc463_17 : Rule :=
  ⟨"居民委员会成员不称职或者有违法行为的，", false, .meeting, "居民会议", .response, "予以撤换"⟩
theorem rule_cd1eb8dfc463_17 (e : Evidence) :
    review check_cd1eb8dfc463_17 e = .matched ↔ confirmed check_cd1eb8dfc463_17 e :=
  matched_iff check_cd1eb8dfc463_17 e
example : tests check_cd1eb8dfc463_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第六十一条（节选）　社会组织提供虚假材料骗取登记或者认定为慈善组织的，由县级以上人民政府民政部门撤销登记或者认定，
明示承办与办理环节
-/
def check_b7594f51f245_61 : Rule :=
  ⟨"社会组织提供虚假材料骗取登记或者认定为慈善组织的，", false, .department, "县级以上人民政府民政部门", .response, "撤销登记或者认定"⟩
theorem rule_b7594f51f245_61 (e : Evidence) :
    review check_b7594f51f245_61 e = .matched ↔ confirmed check_b7594f51f245_61 e :=
  matched_iff check_b7594f51f245_61 e
example : tests check_b7594f51f245_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第二十七条（节选）　具体办法由省人民政府另行制定。
明示承办与办理环节
-/
def check_653be1cb680f_27 : Rule :=
  ⟨"具体办法", false, .government, "省人民政府", .drafting, "另行制定"⟩
theorem rule_653be1cb680f_27 (e : Evidence) :
    review check_653be1cb680f_27 e = .matched ↔ confirmed check_653be1cb680f_27 e :=
  matched_iff check_653be1cb680f_27 e
example : tests check_653be1cb680f_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第十六条（节选）　村民小组组长由村民委员会组织召开村民小组会议推选产生，
明示承办与办理环节
-/
def check_a76189e16ff2_16 : Rule :=
  ⟨"村民小组组长", false, .committee, "村民委员会", .operation, "组织召开村民小组会议推选产生"⟩
theorem rule_a76189e16ff2_16 (e : Evidence) :
    review check_a76189e16ff2_16 e = .matched ↔ confirmed check_a76189e16ff2_16 e :=
  matched_iff check_a76189e16ff2_16 e
example : tests check_a76189e16ff2_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第二十八条（节选）　荒山、荒沟、荒丘、荒滩的水土流失，可以由当地人民政府组织统一治理，
可选承办与办理环节
-/
def check_9635c3aa9001_28 : Rule :=
  ⟨"荒山、荒沟、荒丘、荒滩的水土流失，可以", true, .government, "当地人民政府", .operation, "组织统一治理"⟩
theorem rule_9635c3aa9001_28 (e : Evidence) :
    review check_9635c3aa9001_28 e = .matched ↔ confirmed check_9635c3aa9001_28 e :=
  matched_iff check_9635c3aa9001_28 e
example : tests check_9635c3aa9001_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第八条（节选）　(三)其他跨设区的市的江河、湖泊以及设区的市界河的防洪规划，由省水行政主管部门组织有关设区的市水行政主管部门和有关部门以及有关的县(市、区)人民政府编制，
明示承办与办理环节
-/
def check_b5d1a5ca8b9e_8 : Rule :=
  ⟨"(三)其他跨设区的市的江河、湖泊以及设区的市界河的防洪规划，", false, .department, "省水行政主管部门", .operation, "组织有关设区的市水行政主管部门和有关部门以及有关的县(市、区)人民政府编制"⟩
theorem rule_b5d1a5ca8b9e_8 (e : Evidence) :
    review check_b5d1a5ca8b9e_8 e = .matched ↔ confirmed check_b5d1a5ca8b9e_8 e :=
  matched_iff check_b5d1a5ca8b9e_8 e
example : tests check_b5d1a5ca8b9e_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第三十四条（节选）　保护耕地五万亩以上（含五万亩）的重点圩堤的度汛方案由所在地设区的市人民政府防汛指挥机构组织编制，
明示承办与办理环节
-/
def check_b5d1a5ca8b9e_34 : Rule :=
  ⟨"保护耕地五万亩以上（含五万亩）的重点圩堤的度汛方案", false, .agency, "所在地设区的市人民政府防汛指挥机构", .operation, "组织编制"⟩
theorem rule_b5d1a5ca8b9e_34 (e : Evidence) :
    review check_b5d1a5ca8b9e_34 e = .matched ↔ confirmed check_b5d1a5ca8b9e_34 e :=
  matched_iff check_b5d1a5ca8b9e_34 e
example : tests check_b5d1a5ca8b9e_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第三十五条（节选）　平垸行洪、退田还湖圩堤的运用应当服从流域综合规划和全省防洪总体安排，运用原则由省人民政府防汛指挥机构确定，
明示承办与办理环节
-/
def check_b5d1a5ca8b9e_35 : Rule :=
  ⟨"平垸行洪、退田还湖圩堤的运用应当服从流域综合规划和全省防洪总体安排，运用原则", false, .agency, "省人民政府防汛指挥机构", .decision, "确定"⟩
theorem rule_b5d1a5ca8b9e_35 (e : Evidence) :
    review check_b5d1a5ca8b9e_35 e = .matched ↔ confirmed check_b5d1a5ca8b9e_35 e :=
  matched_iff check_b5d1a5ca8b9e_35 e
example : tests check_b5d1a5ca8b9e_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第十八条（节选）　小型生猪屠宰点在本条例施行前已经取得家畜定点屠宰证书但不符合省家畜屠宰行业发展规划的，由设区的市人民政府依法撤回家畜定点屠宰证书，
明示承办与办理环节
-/
def check_8049c53ef6ec_18 : Rule :=
  ⟨"小型生猪屠宰点在本条例施行前已经取得家畜定点屠宰证书但不符合省家畜屠宰行业发展规划的，", false, .government, "设区的市人民政府", .response, "依法撤回家畜定点屠宰证书"⟩
theorem rule_8049c53ef6ec_18 (e : Evidence) :
    review check_8049c53ef6ec_18 e = .matched ↔ confirmed check_8049c53ef6ec_18 e :=
  matched_iff check_8049c53ef6ec_18 e
example : tests check_8049c53ef6ec_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第三十二条（节选）　违反本条例第二十七条第二款规定的，由所在地的民族事务部门责令其退出侵占的墓地；
明示承办与办理环节
-/
def check_6cb481994a2c_32 : Rule :=
  ⟨"违反本条例第二十七条第二款规定的，", false, .department, "所在地的民族事务部门", .order, "责令其退出侵占的墓地"⟩
theorem rule_6cb481994a2c_32 (e : Evidence) :
    review check_6cb481994a2c_32 e = .matched ↔ confirmed check_6cb481994a2c_32 e :=
  matched_iff check_6cb481994a2c_32 e
example : tests check_6cb481994a2c_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第四条（节选）　本条例由县级以上人民政府负责组织实施。
明示承办与办理环节
-/
def check_c771d5297f5d_4 : Rule :=
  ⟨"本条例", false, .government, "县级以上人民政府", .operation, "负责组织实施"⟩
theorem rule_c771d5297f5d_4 (e : Evidence) :
    review check_c771d5297f5d_4 e = .matched ↔ confirmed check_c771d5297f5d_4 e :=
  matched_iff check_c771d5297f5d_4 e
example : tests check_c771d5297f5d_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第十八条（节选）　乡、镇设立广播电视站的，由所在地县级以上人民政府广播电视行政部门负责审核，
明示承办与办理环节
-/
def check_3c7c0a43d31e_18 : Rule :=
  ⟨"乡、镇设立广播电视站的，", false, .department, "所在地县级以上人民政府广播电视行政部门", .approval, "负责审核"⟩
theorem rule_3c7c0a43d31e_18 (e : Evidence) :
    review check_3c7c0a43d31e_18 e = .matched ↔ confirmed check_3c7c0a43d31e_18 e :=
  matched_iff check_3c7c0a43d31e_18 e
example : tests check_3c7c0a43d31e_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第四十九条（节选）　本条例规定的责令停业整顿、降低资质等级和吊销资质证书的行政处罚，由颁发资质证书的机关决定；
明示承办与办理环节
-/
def check_8d837087e819_49 : Rule :=
  ⟨"本条例规定的责令停业整顿、降低资质等级和吊销资质证书的行政处罚，", false, .body, "颁发资质证书的机关", .decision, "决定"⟩
theorem rule_8d837087e819_49 (e : Evidence) :
    review check_8d837087e819_49 e = .matched ↔ confirmed check_8d837087e819_49 e :=
  matched_iff check_8d837087e819_49 e
example : tests check_8d837087e819_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第三十二条（节选）　国家、省重点工程建设项目的征收土地补偿标准可以由省人民政府另行制定，
可选承办与办理环节
-/
def check_d6a105acbdd2_32 : Rule :=
  ⟨"国家、省重点工程建设项目的征收土地补偿标准可以", true, .government, "省人民政府", .drafting, "另行制定"⟩
theorem rule_d6a105acbdd2_32 (e : Evidence) :
    review check_d6a105acbdd2_32 e = .matched ↔ confirmed check_d6a105acbdd2_32 e :=
  matched_iff check_d6a105acbdd2_32 e
example : tests check_d6a105acbdd2_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第十条（节选）　尚未核定为文物保护单位的不可移动文物，由所在地县级人民政府文物主管部门登记公布，
明示承办与办理环节
-/
def check_bd47c9e6c64a_10 : Rule :=
  ⟨"尚未核定为文物保护单位的不可移动文物，", false, .department, "所在地县级人民政府文物主管部门", .operation, "登记公布"⟩
theorem rule_bd47c9e6c64a_10 (e : Evidence) :
    review check_bd47c9e6c64a_10 e = .matched ↔ confirmed check_bd47c9e6c64a_10 e :=
  matched_iff check_bd47c9e6c64a_10 e
example : tests check_bd47c9e6c64a_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第十五条（节选）　在文物保护单位的保护范围和建设控制地带内已有的非文物建筑物和构筑物，危害文物保护单位安全或者破坏文物保护单位历史风貌的，由县级以上人民政府依法调查处理，
明示承办与办理环节
-/
def check_bd47c9e6c64a_15 : Rule :=
  ⟨"在文物保护单位的保护范围和建设控制地带内已有的非文物建筑物和构筑物，危害文物保护单位安全或者破坏文物保护单位历史风貌的，", false, .government, "县级以上人民政府", .supervision, "依法调查处理"⟩
theorem rule_bd47c9e6c64a_15 (e : Evidence) :
    review check_bd47c9e6c64a_15 e = .matched ↔ confirmed check_bd47c9e6c64a_15 e :=
  matched_iff check_bd47c9e6c64a_15 e
example : tests check_bd47c9e6c64a_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第十八条（节选）　不可移动文物迁移工程应当与异地保护工程同步进行，并且按照国务院文物主管部门的有关规定，由相应的文物主管部门组织验收。
明示承办与办理环节
-/
def check_bd47c9e6c64a_18 : Rule :=
  ⟨"不可移动文物迁移工程应当与异地保护工程同步进行，并且按照国务院文物主管部门的有关规定，", false, .department, "相应的文物主管部门", .operation, "组织验收"⟩
theorem rule_bd47c9e6c64a_18 (e : Evidence) :
    review check_bd47c9e6c64a_18 e = .matched ↔ confirmed check_bd47c9e6c64a_18 e :=
  matched_iff check_bd47c9e6c64a_18 e
example : tests check_bd47c9e6c64a_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第十五条（节选）　通过省级审定的林木良种出现不可克服的严重缺陷等情形不宜继续推广、销售的，经省林木品种审定委员会审核确认后，撤销审定，由省人民政府林业主管部门公告，
明示承办与办理环节
-/
def check_061885a49bbc_15 : Rule :=
  ⟨"通过省级审定的林木良种出现不可克服的严重缺陷等情形不宜继续推广、销售的，经省林木品种审定委员会审核确认后，撤销审定，", false, .department, "省人民政府林业主管部门", .publication, "公告"⟩
theorem rule_061885a49bbc_15 (e : Evidence) :
    review check_061885a49bbc_15 e = .matched ↔ confirmed check_061885a49bbc_15 e :=
  matched_iff check_061885a49bbc_15 e
example : tests check_061885a49bbc_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第四十八条（节选）　国家所有和集体所有的森林、林木、林地，个人所有的林木和使用的林地，其所有者或者使用者应当依法向县级以上人民政府林业主管部门提出登记申请，由县级以上人民政府登记造册，
明示承办与办理环节
-/
def check_793c1186639c_48 : Rule :=
  ⟨"国家所有和集体所有的森林、林木、林地，个人所有的林木和使用的林地，其所有者或者使用者应当依法向县级以上人民政府林业主管部门提出登记申请，", false, .government, "县级以上人民政府", .operation, "登记造册"⟩
theorem rule_793c1186639c_48 (e : Evidence) :
    review check_793c1186639c_48 e = .matched ↔ confirmed check_793c1186639c_48 e :=
  matched_iff check_793c1186639c_48 e
example : tests check_793c1186639c_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第五十三条（节选）　违反本条例的规定，用人单位虚报安排残疾人就业人数，骗取税收优惠待遇的，由税务机关依法处理。
明示承办与办理环节
-/
def check_2d81521eaaf1_53 : Rule :=
  ⟨"违反本条例的规定，用人单位虚报安排残疾人就业人数，骗取税收优惠待遇的，", false, .body, "税务机关", .response, "依法处理"⟩
theorem rule_2d81521eaaf1_53 (e : Evidence) :
    review check_2d81521eaaf1_53 e = .matched ↔ confirmed check_2d81521eaaf1_53 e :=
  matched_iff check_2d81521eaaf1_53 e
example : tests check_2d81521eaaf1_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第四十三条（节选）　民办学校违反本条例规定，克扣或者拖欠教职工工资的，由劳动和社会保障行政部门责令限期支付；
明示承办与办理环节
-/
def check_f367c1328ca0_43 : Rule :=
  ⟨"民办学校违反本条例规定，克扣或者拖欠教职工工资的，", false, .department, "劳动和社会保障行政部门", .order, "责令限期支付"⟩
theorem rule_f367c1328ca0_43 (e : Evidence) :
    review check_f367c1328ca0_43 e = .matched ↔ confirmed check_f367c1328ca0_43 e :=
  matched_iff check_f367c1328ca0_43 e
example : tests check_f367c1328ca0_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第六十条（节选）　违反本条例规定，城镇建设擅自填堵具有调蓄、灌溉功能的河道沟汊、贮水湖塘洼淀和废除原有防洪围堤的，由县级以上人民政府水行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；
明示承办与办理环节
-/
def check_a0bbe7789089_60 : Rule :=
  ⟨"违反本条例规定，城镇建设擅自填堵具有调蓄、灌溉功能的河道沟汊、贮水湖塘洼淀和废除原有防洪围堤的，", false, .department, "县级以上人民政府水行政主管部门", .order, "责令停止违法行为、限期恢复原状或者采取其他补救措施"⟩
theorem rule_a0bbe7789089_60 (e : Evidence) :
    review check_a0bbe7789089_60 e = .matched ↔ confirmed check_a0bbe7789089_60 e :=
  matched_iff check_a0bbe7789089_60 e
example : tests check_a0bbe7789089_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第三十八条（节选）　协商不成的，由共同的上一级人民政府水行政主管部门指定管辖或者直接管辖。
明示承办与办理环节
-/
def check_7414f8ad09ff_38 : Rule :=
  ⟨"协商不成的，", false, .department, "共同的上一级人民政府水行政主管部门", .decision, "指定管辖或者直接管辖"⟩
theorem rule_7414f8ad09ff_38 (e : Evidence) :
    review check_7414f8ad09ff_38 e = .matched ↔ confirmed check_7414f8ad09ff_38 e :=
  matched_iff check_7414f8ad09ff_38 e
example : tests check_7414f8ad09ff_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第二十条（节选）　鄱阳湖、长江江西段的捕捞限额总量由省人民政府渔业主管部门拟定，
明示承办与办理环节
-/
def check_1aa3b7c3a431_20 : Rule :=
  ⟨"鄱阳湖、长江江西段的捕捞限额总量", false, .department, "省人民政府渔业主管部门", .drafting, "拟定"⟩
theorem rule_1aa3b7c3a431_20 (e : Evidence) :
    review check_1aa3b7c3a431_20 e = .matched ↔ confirmed check_1aa3b7c3a431_20 e :=
  matched_iff check_1aa3b7c3a431_20 e
example : tests check_1aa3b7c3a431_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第二十三条（节选）　建立湿地保护小区、湿地多用途管理区或者划定野生动物栖息地、野生植物原生地，由湿地所在地的县级人民政府有关主管部门提出申请，
明示承办与办理环节
-/
def check_017f367cf7cb_23 : Rule :=
  ⟨"建立湿地保护小区、湿地多用途管理区或者划定野生动物栖息地、野生植物原生地，", false, .department, "湿地所在地的县级人民政府有关主管部门", .drafting, "提出申请"⟩
theorem rule_017f367cf7cb_23 (e : Evidence) :
    review check_017f367cf7cb_23 e = .matched ↔ confirmed check_017f367cf7cb_23 e :=
  matched_iff check_017f367cf7cb_23 e
example : tests check_017f367cf7cb_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第七十三条（节选）　违反本条例，超越批准的矿区范围采矿的，由县级以上人民政府地质矿产主管部门责令退回本矿区范围内开采、赔偿损失，
明示承办与办理环节
-/
def check_bf45389dc0e3_73 : Rule :=
  ⟨"违反本条例，超越批准的矿区范围采矿的，", false, .department, "县级以上人民政府地质矿产主管部门", .order, "责令退回本矿区范围内开采、赔偿损失"⟩
theorem rule_bf45389dc0e3_73 (e : Evidence) :
    review check_bf45389dc0e3_73 e = .matched ↔ confirmed check_bf45389dc0e3_73 e :=
  matched_iff check_bf45389dc0e3_73 e
example : tests check_bf45389dc0e3_73 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第四十五条（节选）　暂不付表决的法规案，经过审议修改和协调，草案中的重大问题得到解决的，由主任会议决定提请常务委员会会议再次审议。
明示承办与办理环节
-/
def check_797d3d25c0f4_45 : Rule :=
  ⟨"暂不付表决的法规案，经过审议修改和协调，草案中的重大问题得到解决的，", false, .meeting, "主任会议", .decision, "决定提请常务委员会会议再次审议"⟩
theorem rule_797d3d25c0f4_45 (e : Evidence) :
    review check_797d3d25c0f4_45 e = .matched ↔ confirmed check_797d3d25c0f4_45 e :=
  matched_iff check_797d3d25c0f4_45 e
example : tests check_797d3d25c0f4_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第五十三条（节选）　法制委员会根据常务委员会的审议意见进行统一审议后，提出审议结果报告和法规草案表决稿，再由主任会议决定提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_797d3d25c0f4_53 : Rule :=
  ⟨"法制委员会根据常务委员会的审议意见进行统一审议后，提出审议结果报告和法规草案表决稿，再", false, .meeting, "主任会议", .decision, "决定提请常务委员会全体会议表决"⟩
theorem rule_797d3d25c0f4_53 (e : Evidence) :
    review check_797d3d25c0f4_53 e = .matched ↔ confirmed check_797d3d25c0f4_53 e :=
  matched_iff check_797d3d25c0f4_53 e
example : tests check_797d3d25c0f4_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第三十五条（节选）　本条例具体应用中的问题由省人民政府统计机构负责解释。
明示承办与办理环节
-/
def check_a56f8a6a5c0d_35 : Rule :=
  ⟨"本条例具体应用中的问题", false, .agency, "省人民政府统计机构", .response, "负责解释"⟩
theorem rule_a56f8a6a5c0d_35 (e : Evidence) :
    review check_a56f8a6a5c0d_35 e = .matched ↔ confirmed check_a56f8a6a5c0d_35 e :=
  matched_iff check_a56f8a6a5c0d_35 e
example : tests check_a56f8a6a5c0d_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第五十六条（节选）　本条例具体应用中的问题由省人民政府负责解释。
明示承办与办理环节
-/
def check_05dc7d1961b0_56 : Rule :=
  ⟨"本条例具体应用中的问题", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_05dc7d1961b0_56 (e : Evidence) :
    review check_05dc7d1961b0_56 e = .matched ↔ confirmed check_05dc7d1961b0_56 e :=
  matched_iff check_05dc7d1961b0_56 e
example : tests check_05dc7d1961b0_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第三十一条（节选）　违反本条例第十三条规定，新建、扩建粘土砖厂的，由资源综合利用主管部门报请本级人民政府责令其停业、关闭；
明示承办与办理环节
-/
def check_2df9c29578e6_31 : Rule :=
  ⟨"违反本条例第十三条规定，新建、扩建粘土砖厂的，", false, .department, "资源综合利用主管部门", .submission, "报请本级人民政府责令其停业、关闭"⟩
theorem rule_2df9c29578e6_31 (e : Evidence) :
    review check_2df9c29578e6_31 e = .matched ↔ confirmed check_2df9c29578e6_31 e :=
  matched_iff check_2df9c29578e6_31 e
example : tests check_2df9c29578e6_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第四十九条（节选）　已取得登记证或者备案卡的食品小作坊、小餐饮、小食杂店和食品小摊贩在检查中发现不符合本条例规定条件，继续从事食品生产经营的，由市场监督管理部门责令停产停业，
明示承办与办理环节
-/
def check_b335a1bc4d0c_49 : Rule :=
  ⟨"已取得登记证或者备案卡的食品小作坊、小餐饮、小食杂店和食品小摊贩在检查中发现不符合本条例规定条件，继续从事食品生产经营的，", false, .department, "市场监督管理部门", .order, "责令停产停业"⟩
theorem rule_b335a1bc4d0c_49 (e : Evidence) :
    review check_b335a1bc4d0c_49 e = .matched ↔ confirmed check_b335a1bc4d0c_49 e :=
  matched_iff check_b335a1bc4d0c_49 e
example : tests check_b335a1bc4d0c_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第五十二条（节选）　对违反本条例规定处警告、五百元以下罚款的，可以由县级人民政府市场监督管理部门的派出机构决定。
可选承办与办理环节
-/
def check_b335a1bc4d0c_52 : Rule :=
  ⟨"对违反本条例规定处警告、五百元以下罚款的，可以", true, .agency, "县级人民政府市场监督管理部门的派出机构", .decision, "决定"⟩
theorem rule_b335a1bc4d0c_52 (e : Evidence) :
    review check_b335a1bc4d0c_52 e = .matched ↔ confirmed check_b335a1bc4d0c_52 e :=
  matched_iff check_b335a1bc4d0c_52 e
example : tests check_b335a1bc4d0c_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第五十五条（节选）　登记证和备案卡的样式由省市场监督管理部门统一制定。
明示承办与办理环节
-/
def check_b335a1bc4d0c_55 : Rule :=
  ⟨"登记证和备案卡的样式", false, .department, "省市场监督管理部门", .drafting, "统一制定"⟩
theorem rule_b335a1bc4d0c_55 (e : Evidence) :
    review check_b335a1bc4d0c_55 e = .matched ↔ confirmed check_b335a1bc4d0c_55 e :=
  matched_iff check_b335a1bc4d0c_55 e
example : tests check_b335a1bc4d0c_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第二十五条（节选）　违反本条例规定，在碘盐的加工、运输、经营过程中不符合国家卫生标准的，由卫生健康主管部门责令责任者改正，
明示承办与办理环节
-/
def check_b01f28c022a5_25 : Rule :=
  ⟨"违反本条例规定，在碘盐的加工、运输、经营过程中不符合国家卫生标准的，", false, .department, "卫生健康主管部门", .order, "责令责任者改正"⟩
theorem rule_b01f28c022a5_25 (e : Evidence) :
    review check_b01f28c022a5_25 e = .matched ↔ confirmed check_b01f28c022a5_25 e :=
  matched_iff check_b01f28c022a5_25 e
example : tests check_b01f28c022a5_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
