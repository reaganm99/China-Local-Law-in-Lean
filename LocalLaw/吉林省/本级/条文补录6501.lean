import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第七条（节选）　乡镇人民代表大会每届第一次会议，在本届人民代表大会代表选举完成后的二个月内，由上次人民代表大会主席团召集。
明示承办与办理环节
-/
def check_337714c0de42_7 : Rule :=
  ⟨"乡镇人民代表大会每届第一次会议，在本届人民代表大会代表选举完成后的二个月内，", false, .presidium, "上次人民代表大会主席团", .operation, "召集"⟩
theorem rule_337714c0de42_7 (e : Evidence) :
    review check_337714c0de42_7 e = .matched ↔ confirmed check_337714c0de42_7 e :=
  matched_iff check_337714c0de42_7 e
example : tests check_337714c0de42_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第五十五条（节选）　违反本条例第三十二条第一款规定，不具有国家规定资质的机构从事人参检验检测的，由其行业主管部门依法处理。
明示承办与办理环节
-/
def check_2e4d9cf7473b_55 : Rule :=
  ⟨"违反本条例第三十二条第一款规定，不具有国家规定资质的机构从事人参检验检测的，", false, .department, "其行业主管部门", .response, "依法处理"⟩
theorem rule_2e4d9cf7473b_55 (e : Evidence) :
    review check_2e4d9cf7473b_55 e = .matched ↔ confirmed check_2e4d9cf7473b_55 e :=
  matched_iff check_2e4d9cf7473b_55 e
example : tests check_2e4d9cf7473b_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第十三条（节选）　主任会议召开时，由办公厅指定专人作会议记录，
明示承办与办理环节
-/
def check_896b435b3e96_13 : Rule :=
  ⟨"主任会议召开时，", false, .office, "办公厅", .decision, "指定专人作会议记录"⟩
theorem rule_896b435b3e96_13 (e : Evidence) :
    review check_896b435b3e96_13 e = .matched ↔ confirmed check_896b435b3e96_13 e :=
  matched_iff check_896b435b3e96_13 e
example : tests check_896b435b3e96_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第三十四条（节选）　省人大常委会会议通过的人事任免名单，由常委会公布，
明示承办与办理环节
-/
def check_9dd387639822_34 : Rule :=
  ⟨"省人大常委会会议通过的人事任免名单，", false, .standing, "常委会", .publication, "公布"⟩
theorem rule_9dd387639822_34 (e : Evidence) :
    review check_9dd387639822_34 e = .matched ↔ confirmed check_9dd387639822_34 e :=
  matched_iff check_9dd387639822_34 e
example : tests check_9dd387639822_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第六条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_d63fdf5fb53d_6 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_d63fdf5fb53d_6 (e : Evidence) :
    review check_d63fdf5fb53d_6 e = .matched ↔ confirmed check_d63fdf5fb53d_6 e :=
  matched_iff check_d63fdf5fb53d_6 e
example : tests check_d63fdf5fb53d_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第十条（节选）　预备会议由省人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_d63fdf5fb53d_10 : Rule :=
  ⟨"预备会议", false, .standing, "省人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_d63fdf5fb53d_10 (e : Evidence) :
    review check_d63fdf5fb53d_10 e = .matched ↔ confirmed check_d63fdf5fb53d_10 e :=
  matched_iff check_d63fdf5fb53d_10 e
example : tests check_d63fdf5fb53d_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第四十六条（节选）　选举或者表决结果，由会议主持人当场宣布。
明示承办与办理环节
-/
def check_d63fdf5fb53d_46 : Rule :=
  ⟨"选举或者表决结果，", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_d63fdf5fb53d_46 (e : Evidence) :
    review check_d63fdf5fb53d_46 e = .matched ↔ confirmed check_d63fdf5fb53d_46 e :=
  matched_iff check_d63fdf5fb53d_46 e
example : tests check_d63fdf5fb53d_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第四十九条（节选）　会议秘书处根据各代表团意见进行修改后，由主席团提交大会全体会议通过。
明示承办与办理环节
-/
def check_d63fdf5fb53d_49 : Rule :=
  ⟨"会议秘书处根据各代表团意见进行修改后，", false, .presidium, "主席团", .submission, "提交大会全体会议通过"⟩
theorem rule_d63fdf5fb53d_49 (e : Evidence) :
    review check_d63fdf5fb53d_49 e = .matched ↔ confirmed check_d63fdf5fb53d_49 e :=
  matched_iff check_d63fdf5fb53d_49 e
example : tests check_d63fdf5fb53d_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第五十二条（节选）　在主席团会议上提出的申辩意见或者书面提出的申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_d63fdf5fb53d_52 : Rule :=
  ⟨"在主席团会议上提出的申辩意见或者书面提出的申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_d63fdf5fb53d_52 (e : Evidence) :
    review check_d63fdf5fb53d_52 e = .matched ↔ confirmed check_d63fdf5fb53d_52 e :=
  matched_iff check_d63fdf5fb53d_52 e
example : tests check_d63fdf5fb53d_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第五十四条（节选）　省人民代表大会常务委员会组成人员、省人民代表大会专门委员会组成人员，辞去省人民代表大会代表职务的请求被接受的，其省人民代表大会常务委员会组成人员、省人民代表大会专门委员会组成人员的职务相应终止，由省人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_d63fdf5fb53d_54 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、省人民代表大会专门委员会组成人员，辞去省人民代表大会代表职务的请求被接受的，其省人民代表大会常务委员会组成人员、省人民代表大会专门委员会组成人员的职务相应终止，", false, .standing, "省人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_d63fdf5fb53d_54 (e : Evidence) :
    review check_d63fdf5fb53d_54 e = .matched ↔ confirmed check_d63fdf5fb53d_54 e :=
  matched_iff check_d63fdf5fb53d_54 e
example : tests check_d63fdf5fb53d_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第十二条（节选）　公路在公路网中的等级与实际作用明显不相适应时，由原规划编制机关提出变更申请，
明示承办与办理环节
-/
def check_7a7bb120f123_12 : Rule :=
  ⟨"公路在公路网中的等级与实际作用明显不相适应时，", false, .body, "原规划编制机关", .drafting, "提出变更申请"⟩
theorem rule_7a7bb120f123_12 (e : Evidence) :
    review check_7a7bb120f123_12 e = .matched ↔ confirmed check_7a7bb120f123_12 e :=
  matched_iff check_7a7bb120f123_12 e
example : tests check_7a7bb120f123_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第十七条（节选）　原单位不存在的，由原征集地县级以上人民政府负责安置。
明示承办与办理环节
-/
def check_d11e8bc92dbf_17 : Rule :=
  ⟨"原单位不存在的，", false, .government, "原征集地县级以上人民政府", .operation, "负责安置"⟩
theorem rule_d11e8bc92dbf_17 (e : Evidence) :
    review check_d11e8bc92dbf_17 e = .matched ↔ confirmed check_d11e8bc92dbf_17 e :=
  matched_iff check_d11e8bc92dbf_17 e
example : tests check_d11e8bc92dbf_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第五十二条（节选）　违反本条例第二十六条规定，未取得培训许可证从事拖拉机驾驶培训业务的单位和个人，由县级以上人民政府农业机械行政主管部门责令停办，
明示承办与办理环节
-/
def check_5659c0141131_52 : Rule :=
  ⟨"违反本条例第二十六条规定，未取得培训许可证从事拖拉机驾驶培训业务的单位和个人，", false, .department, "县级以上人民政府农业机械行政主管部门", .order, "责令停办"⟩
theorem rule_5659c0141131_52 (e : Evidence) :
    review check_5659c0141131_52 e = .matched ↔ confirmed check_5659c0141131_52 e :=
  matched_iff check_5659c0141131_52 e
example : tests check_5659c0141131_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第九条（节选）　技术标准为四级以上的农村公路和桥梁、隧道工程的设计，应当由具有相应资质的设计单位承担。
明示承办与办理环节
-/
def check_2bc483dbde76_9 : Rule :=
  ⟨"技术标准为四级以上的农村公路和桥梁、隧道工程的设计，应当", false, .unit, "具有相应资质的设计单位", .operation, "承担"⟩
theorem rule_2bc483dbde76_9 (e : Evidence) :
    review check_2bc483dbde76_9 e = .matched ↔ confirmed check_2bc483dbde76_9 e :=
  matched_iff check_2bc483dbde76_9 e
example : tests check_2bc483dbde76_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第十一条（节选）　其他农村公路建设项目，可以由县级公路管理机构组织监理。
可选承办与办理环节
-/
def check_2bc483dbde76_11 : Rule :=
  ⟨"其他农村公路建设项目，可以", true, .agency, "县级公路管理机构", .operation, "组织监理"⟩
theorem rule_2bc483dbde76_11 (e : Evidence) :
    review check_2bc483dbde76_11 e = .matched ↔ confirmed check_2bc483dbde76_11 e :=
  matched_iff check_2bc483dbde76_11 e
example : tests check_2bc483dbde76_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第四十一条（节选）　侵占、挪用农村土地承包经营费用尚不构成犯罪的，由县级人民政府农业行政主管部门责令退还，
明示承办与办理环节
-/
def check_a225ee1f527c_41 : Rule :=
  ⟨"侵占、挪用农村土地承包经营费用尚不构成犯罪的，", false, .department, "县级人民政府农业行政主管部门", .order, "责令退还"⟩
theorem rule_a225ee1f527c_41 (e : Evidence) :
    review check_a225ee1f527c_41 e = .matched ↔ confirmed check_a225ee1f527c_41 e :=
  matched_iff check_a225ee1f527c_41 e
example : tests check_a225ee1f527c_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第四十四条（节选）　农村土地承包合同、流转合同文本格式，由省农业等行政主管部门统一制定。
明示承办与办理环节
-/
def check_a225ee1f527c_44 : Rule :=
  ⟨"农村土地承包合同、流转合同文本格式，", false, .department, "省农业等行政主管部门", .drafting, "统一制定"⟩
theorem rule_a225ee1f527c_44 (e : Evidence) :
    review check_a225ee1f527c_44 e = .matched ↔ confirmed check_a225ee1f527c_44 e :=
  matched_iff check_a225ee1f527c_44 e
example : tests check_a225ee1f527c_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第四十八条（节选）　在扶贫开发对象识别确定过程中，采取弄虚作假或者胁迫等不正当手段，获取农村扶贫开发政策待遇的，由有关部门取消其获取的农村扶贫开发政策待遇，
明示承办与办理环节
-/
def check_60469e0e59da_48 : Rule :=
  ⟨"在扶贫开发对象识别确定过程中，采取弄虚作假或者胁迫等不正当手段，获取农村扶贫开发政策待遇的，", false, .department, "有关部门", .response, "取消其获取的农村扶贫开发政策待遇"⟩
theorem rule_60469e0e59da_48 (e : Evidence) :
    review check_60469e0e59da_48 e = .matched ↔ confirmed check_60469e0e59da_48 e :=
  matched_iff check_60469e0e59da_48 e
example : tests check_60469e0e59da_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第十二条（节选）　各级人民政府对发展农村水利建设的资金必须专款专用，使用时应当按规划由水行政主管部门提出安排计划，
明示承办与办理环节
-/
def check_0499cfb75e65_12 : Rule :=
  ⟨"各级人民政府对发展农村水利建设的资金必须专款专用，使用时应当按规划", false, .department, "水行政主管部门", .drafting, "提出安排计划"⟩
theorem rule_0499cfb75e65_12 (e : Evidence) :
    review check_0499cfb75e65_12 e = .matched ↔ confirmed check_0499cfb75e65_12 e :=
  matched_iff check_0499cfb75e65_12 e
example : tests check_0499cfb75e65_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第六条（节选）　集体资产管理的日常工作由农业行政主管部门设立的农村经济管理机构负责。
明示承办与办理环节
-/
def check_4837add5bd72_6 : Rule :=
  ⟨"集体资产管理的日常工作", false, .agency, "农业行政主管部门设立的农村经济管理机构", .operation, "负责"⟩
theorem rule_4837add5bd72_6 (e : Evidence) :
    review check_4837add5bd72_6 e = .matched ↔ confirmed check_4837add5bd72_6 e :=
  matched_iff check_4837add5bd72_6 e
example : tests check_4837add5bd72_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第五十条（节选）　乡级的人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，由主席团予以公告。
明示承办与办理环节
-/
def check_b609e7393bec_50 : Rule :=
  ⟨"乡级的人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_b609e7393bec_50 (e : Evidence) :
    review check_b609e7393bec_50 e = .matched ↔ confirmed check_b609e7393bec_50 e :=
  matched_iff check_b609e7393bec_50 e
example : tests check_b609e7393bec_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第五十二条（节选）　县级的人民代表大会常务委员会组成人员、人民代表大会专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_b609e7393bec_52 : Rule :=
  ⟨"县级的人民代表大会常务委员会组成人员、人民代表大会专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_b609e7393bec_52 (e : Evidence) :
    review check_b609e7393bec_52 e = .matched ↔ confirmed check_b609e7393bec_52 e :=
  matched_iff check_b609e7393bec_52 e
example : tests check_b609e7393bec_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第十五条（节选）　实行一级保护的古树和名木由省人民政府古树名木主管部门认定，
明示承办与办理环节
-/
def check_0a1b5ce57a17_15 : Rule :=
  ⟨"实行一级保护的古树和名木", false, .department, "省人民政府古树名木主管部门", .decision, "认定"⟩
theorem rule_0a1b5ce57a17_15 (e : Evidence) :
    review check_0a1b5ce57a17_15 e = .matched ↔ confirmed check_0a1b5ce57a17_15 e :=
  matched_iff check_0a1b5ce57a17_15 e
example : tests check_0a1b5ce57a17_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第四十三条（节选）　违反本条例第三十一条、第三十二条规定，在古树名木保护范围内使用化学产品、开展祈福祭拜，对古树名木造成损害的，由县级以上人民政府古树名木主管部门责令改正、采取补救措施。
明示承办与办理环节
-/
def check_0a1b5ce57a17_43 : Rule :=
  ⟨"违反本条例第三十一条、第三十二条规定，在古树名木保护范围内使用化学产品、开展祈福祭拜，对古树名木造成损害的，", false, .department, "县级以上人民政府古树名木主管部门", .order, "责令改正、采取补救措施"⟩
theorem rule_0a1b5ce57a17_43 (e : Evidence) :
    review check_0a1b5ce57a17_43 e = .matched ↔ confirmed check_0a1b5ce57a17_43 e :=
  matched_iff check_0a1b5ce57a17_43 e
example : tests check_0a1b5ce57a17_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第十五条（节选）　土地行政主管部门对土地案件管辖权有争议的，由其共同的上级土地行政主管部门指定管辖。
明示承办与办理环节
-/
def check_f912aa76fab2_15 : Rule :=
  ⟨"土地行政主管部门对土地案件管辖权有争议的，", false, .department, "其共同的上级土地行政主管部门", .decision, "指定管辖"⟩
theorem rule_f912aa76fab2_15 (e : Evidence) :
    review check_f912aa76fab2_15 e = .matched ↔ confirmed check_f912aa76fab2_15 e :=
  matched_iff check_f912aa76fab2_15 e
example : tests check_f912aa76fab2_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第四十九条（节选）　农村宅基地管理的具体办法由省人民政府组织农业农村、自然资源主管部门制定。
明示承办与办理环节
-/
def check_818527fe48c0_49 : Rule :=
  ⟨"农村宅基地管理的具体办法", false, .government, "省人民政府", .operation, "组织农业农村、自然资源主管部门制定"⟩
theorem rule_818527fe48c0_49 (e : Evidence) :
    review check_818527fe48c0_49 e = .matched ↔ confirmed check_818527fe48c0_49 e :=
  matched_iff check_818527fe48c0_49 e
example : tests check_818527fe48c0_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第三十八条（节选）　因自然团素已经造成的地质灾害，确需治理的，在县级以上人民政府的领导下，由本级人民政府国土资源主管部门组织治理。
明示承办与办理环节
-/
def check_2d8205710ad5_38 : Rule :=
  ⟨"因自然团素已经造成的地质灾害，确需治理的，在县级以上人民政府的领导下，", false, .department, "本级人民政府国土资源主管部门", .operation, "组织治理"⟩
theorem rule_2d8205710ad5_38 (e : Evidence) :
    review check_2d8205710ad5_38 e = .matched ↔ confirmed check_2d8205710ad5_38 e :=
  matched_iff check_2d8205710ad5_38 e
example : tests check_2d8205710ad5_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第六十七条（节选）　违反本条例第二十五条规定，牌匾、商幌、标语牌、指示牌、广告牌、条幅、旗帜、充气装置、实物造型等的图案、文字、灯光显示不全或者污浊、腐蚀、损毁未及时修复、更新，到期、废弃未及时拆除的，由城市市容和环境卫生主管部门责令限期清理或者采取其他补救措施。
明示承办与办理环节
-/
def check_fc175734a1ee_67 : Rule :=
  ⟨"违反本条例第二十五条规定，牌匾、商幌、标语牌、指示牌、广告牌、条幅、旗帜、充气装置、实物造型等的图案、文字、灯光显示不全或者污浊、腐蚀、损毁未及时修复、更新，到期、废弃未及时拆除的，", false, .department, "城市市容和环境卫生主管部门", .order, "责令限期清理或者采取其他补救措施"⟩
theorem rule_fc175734a1ee_67 (e : Evidence) :
    review check_fc175734a1ee_67 e = .matched ↔ confirmed check_fc175734a1ee_67 e :=
  matched_iff check_fc175734a1ee_67 e
example : tests check_fc175734a1ee_67 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第十三条（节选）　由大会主席团决定受质询机关负责人或者受质询机关，
明示承办与办理环节
-/
def check_1ff4c66268bc_13 : Rule :=
  ⟨"", false, .presidium, "大会主席团", .decision, "决定受质询机关负责人或者受质询机关"⟩
theorem rule_1ff4c66268bc_13 (e : Evidence) :
    review check_1ff4c66268bc_13 e = .matched ↔ confirmed check_1ff4c66268bc_13 e :=
  matched_iff check_1ff4c66268bc_13 e
example : tests check_1ff4c66268bc_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第二十三条（节选）　省级农业技术推广机构所需的试验示范基地面积由省人民政府确定，
明示承办与办理环节
-/
def check_d713a09afa9a_23 : Rule :=
  ⟨"省级农业技术推广机构所需的试验示范基地面积", false, .government, "省人民政府", .decision, "确定"⟩
theorem rule_d713a09afa9a_23 (e : Evidence) :
    review check_d713a09afa9a_23 e = .matched ↔ confirmed check_d713a09afa9a_23 e :=
  matched_iff check_d713a09afa9a_23 e
example : tests check_d713a09afa9a_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第六十七条（节选）　撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
明示承办与办理环节
-/
def check_8c311be551e7_67 : Rule :=
  ⟨"撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，", false, .meeting, "主任会议", .decision, "决定印发常务委员会会议"⟩
theorem rule_8c311be551e7_67 (e : Evidence) :
    review check_8c311be551e7_67 e = .matched ↔ confirmed check_8c311be551e7_67 e :=
  matched_iff check_8c311be551e7_67 e
example : tests check_8c311be551e7_67 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第三十条（节选）　其资金来源，由当地人民政府解决。
明示承办与办理环节
-/
def check_7c539404dc9a_30 : Rule :=
  ⟨"其资金来源，", false, .government, "当地人民政府", .response, "解决"⟩
theorem rule_7c539404dc9a_30 (e : Evidence) :
    review check_7c539404dc9a_30 e = .matched ↔ confirmed check_7c539404dc9a_30 e :=
  matched_iff check_7c539404dc9a_30 e
example : tests check_7c539404dc9a_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第二十八条（节选）　阻挠、限制职工依法参加和组织工会或者阻挠上级工会帮助、指导职工组建工会的，由县级以上人民政府人力资源和社会保障行政部门责令其改正；
明示承办与办理环节
-/
def check_bef7a32f49c4_28 : Rule :=
  ⟨"阻挠、限制职工依法参加和组织工会或者阻挠上级工会帮助、指导职工组建工会的，", false, .department, "县级以上人民政府人力资源和社会保障行政部门", .order, "责令其改正"⟩
theorem rule_bef7a32f49c4_28 (e : Evidence) :
    review check_bef7a32f49c4_28 e = .matched ↔ confirmed check_bef7a32f49c4_28 e :=
  matched_iff check_bef7a32f49c4_28 e
example : tests check_bef7a32f49c4_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第二条（节选）　同华侨、归侨有五年以上扶养关系的其他亲属，且申请侨眷身份时仍保持扶养关系的，审核认定其侨眷身份时，需由公证机构出具扶养公证。
明示承办与办理环节
-/
def check_76896c41a232_2 : Rule :=
  ⟨"同华侨、归侨有五年以上扶养关系的其他亲属，且申请侨眷身份时仍保持扶养关系的，审核认定其侨眷身份时，需", false, .agency, "公证机构", .operation, "出具扶养公证"⟩
theorem rule_76896c41a232_2 (e : Evidence) :
    review check_76896c41a232_2 e = .matched ↔ confirmed check_76896c41a232_2 e :=
  matched_iff check_76896c41a232_2 e
example : tests check_76896c41a232_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第三十六条（节选）　逾期不拆除或者不封闭其取水工程或者设施的，由县级以上人民政府水行政主管部门组织拆除或者封闭，
明示承办与办理环节
-/
def check_417957edae3a_36 : Rule :=
  ⟨"逾期不拆除或者不封闭其取水工程或者设施的，", false, .department, "县级以上人民政府水行政主管部门", .operation, "组织拆除或者封闭"⟩
theorem rule_417957edae3a_36 (e : Evidence) :
    review check_417957edae3a_36 e = .matched ↔ confirmed check_417957edae3a_36 e :=
  matched_iff check_417957edae3a_36 e
example : tests check_417957edae3a_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第三十八条（节选）　违反本办法第二十九条规定，未安装计量设施的，由县级以上人民政府水行政主管部门责令限期安装，
明示承办与办理环节
-/
def check_417957edae3a_38 : Rule :=
  ⟨"违反本办法第二十九条规定，未安装计量设施的，", false, .department, "县级以上人民政府水行政主管部门", .order, "责令限期安装"⟩
theorem rule_417957edae3a_38 (e : Evidence) :
    review check_417957edae3a_38 e = .matched ↔ confirmed check_417957edae3a_38 e :=
  matched_iff check_417957edae3a_38 e
example : tests check_417957edae3a_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第三十九条（节选）　违反本办法第二十九条规定，计量设施不合格或者运行不正常的，由县级以上人民政府水行政主管部门责令限期更换或者修复；
明示承办与办理环节
-/
def check_417957edae3a_39 : Rule :=
  ⟨"违反本办法第二十九条规定，计量设施不合格或者运行不正常的，", false, .department, "县级以上人民政府水行政主管部门", .order, "责令限期更换或者修复"⟩
theorem rule_417957edae3a_39 (e : Evidence) :
    review check_417957edae3a_39 e = .matched ↔ confirmed check_417957edae3a_39 e :=
  matched_iff check_417957edae3a_39 e
example : tests check_417957edae3a_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第二十五条（节选）　本条例由省人大常委会负责解释。
明示承办与办理环节
-/
def check_6fad89b6f5e2_25 : Rule :=
  ⟨"本条例", false, .standing, "省人大常委会", .response, "负责解释"⟩
theorem rule_6fad89b6f5e2_25 (e : Evidence) :
    review check_6fad89b6f5e2_25 e = .matched ↔ confirmed check_6fad89b6f5e2_25 e :=
  matched_iff check_6fad89b6f5e2_25 e
example : tests check_6fad89b6f5e2_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第五十七条（节选）　违反本条例第三十六条第五项、第六项规定，职业中介机构向劳动者收取押金或者与用人单位恶意串通损害求职者合法权益的，由人力资源和社会保障行政部门责令限期退还，
明示承办与办理环节
-/
def check_e90f7417c287_57 : Rule :=
  ⟨"违反本条例第三十六条第五项、第六项规定，职业中介机构向劳动者收取押金或者与用人单位恶意串通损害求职者合法权益的，", false, .department, "人力资源和社会保障行政部门", .order, "责令限期退还"⟩
theorem rule_e90f7417c287_57 (e : Evidence) :
    review check_e90f7417c287_57 e = .matched ↔ confirmed check_e90f7417c287_57 e :=
  matched_iff check_e90f7417c287_57 e
example : tests check_e90f7417c287_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第三十八条（节选）　未依法办理用地批准手续，或者未依法办理建设工程规划许可证的，由县级以上人民政府自然资源主管部门负责查处；
明示承办与办理环节
-/
def check_251b2e9bf458_38 : Rule :=
  ⟨"未依法办理用地批准手续，或者未依法办理建设工程规划许可证的，", false, .department, "县级以上人民政府自然资源主管部门", .operation, "负责查处"⟩
theorem rule_251b2e9bf458_38 (e : Evidence) :
    review check_251b2e9bf458_38 e = .matched ↔ confirmed check_251b2e9bf458_38 e :=
  matched_iff check_251b2e9bf458_38 e
example : tests check_251b2e9bf458_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第十条（节选）　旅游发展规划编制的具体工作，应当由具有相应的旅游规划设计资质的单位承担。
明示承办与办理环节
-/
def check_919056f00d1e_10 : Rule :=
  ⟨"旅游发展规划编制的具体工作，应当", false, .unit, "具有相应的旅游规划设计资质的单位", .operation, "承担"⟩
theorem rule_919056f00d1e_10 (e : Evidence) :
    review check_919056f00d1e_10 e = .matched ↔ confirmed check_919056f00d1e_10 e :=
  matched_iff check_919056f00d1e_10 e
example : tests check_919056f00d1e_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第二十九条（节选）　涉及人身安全、卫生、健康等旅游服务领域，依照有关法律、法规应当制定地方标准的，由省人民政府有关主管部门制定本部门、本行业地方标准，
明示承办与办理环节
-/
def check_919056f00d1e_29 : Rule :=
  ⟨"涉及人身安全、卫生、健康等旅游服务领域，依照有关法律、法规应当制定地方标准的，", false, .department, "省人民政府有关主管部门", .drafting, "制定本部门、本行业地方标准"⟩
theorem rule_919056f00d1e_29 (e : Evidence) :
    review check_919056f00d1e_29 e = .matched ↔ confirmed check_919056f00d1e_29 e :=
  matched_iff check_919056f00d1e_29 e
example : tests check_919056f00d1e_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第十六条（节选）　村镇规划批准后，由乡（镇）人民政府公布，
明示承办与办理环节
-/
def check_19385eb33238_16 : Rule :=
  ⟨"村镇规划批准后，", false, .government, "乡（镇）人民政府", .publication, "公布"⟩
theorem rule_19385eb33238_16 (e : Evidence) :
    review check_19385eb33238_16 e = .matched ↔ confirmed check_19385eb33238_16 e :=
  matched_iff check_19385eb33238_16 e
example : tests check_19385eb33238_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第三十九条（节选）　违反本条例规定，未取得村镇规划选址意见书或者确定建设位置通知书而取得建设用地批准文件，占用土地的，批准文件无效，占用的土地由乡（镇）以上人民政府责令退回。
明示承办与办理环节
-/
def check_19385eb33238_39 : Rule :=
  ⟨"违反本条例规定，未取得村镇规划选址意见书或者确定建设位置通知书而取得建设用地批准文件，占用土地的，批准文件无效，占用的土地", false, .government, "乡（镇）以上人民政府", .order, "责令退回"⟩
theorem rule_19385eb33238_39 (e : Evidence) :
    review check_19385eb33238_39 e = .matched ↔ confirmed check_19385eb33238_39 e :=
  matched_iff check_19385eb33238_39 e
example : tests check_19385eb33238_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第四十一条（节选）　违反本条例规定，擅自在村镇规划区内进行改变地形地貌活动的，由村镇规划建设主管部门责令立即停止，
明示承办与办理环节
-/
def check_19385eb33238_41 : Rule :=
  ⟨"违反本条例规定，擅自在村镇规划区内进行改变地形地貌活动的，", false, .department, "村镇规划建设主管部门", .order, "责令立即停止"⟩
theorem rule_19385eb33238_41 (e : Evidence) :
    review check_19385eb33238_41 e = .matched ↔ confirmed check_19385eb33238_41 e :=
  matched_iff check_19385eb33238_41 e
example : tests check_19385eb33238_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第四十三条（节选）　违反本条例规定，房屋所有人未按期办理房屋所有权登记手续或者所有权变更手续的，由乡（镇）人民政府责令限期补办手续。
明示承办与办理环节
-/
def check_19385eb33238_43 : Rule :=
  ⟨"违反本条例规定，房屋所有人未按期办理房屋所有权登记手续或者所有权变更手续的，", false, .government, "乡（镇）人民政府", .order, "责令限期补办手续"⟩
theorem rule_19385eb33238_43 (e : Evidence) :
    review check_19385eb33238_43 e = .matched ↔ confirmed check_19385eb33238_43 e :=
  matched_iff check_19385eb33238_43 e
example : tests check_19385eb33238_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第四十四条（节选）　违反本条例规定，擅自修建临时建筑物、构筑物和其他设施的，由乡（镇）人民政府责令限期拆除，
明示承办与办理环节
-/
def check_19385eb33238_44 : Rule :=
  ⟨"违反本条例规定，擅自修建临时建筑物、构筑物和其他设施的，", false, .government, "乡（镇）人民政府", .order, "责令限期拆除"⟩
theorem rule_19385eb33238_44 (e : Evidence) :
    review check_19385eb33238_44 e = .matched ↔ confirmed check_19385eb33238_44 e :=
  matched_iff check_19385eb33238_44 e
example : tests check_19385eb33238_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第三十五条（节选）　违反本条例第十六条、第二十五条、第二十六条、第二十七条、第二十九条、第三十条、第三十一条规定的行政处分或处罚，分别由有关行政执法部门依法处理。
明示承办与办理环节
-/
def check_bed2be018281_35 : Rule :=
  ⟨"违反本条例第十六条、第二十五条、第二十六条、第二十七条、第二十九条、第三十条、第三十一条规定的行政处分或处罚，分别", false, .department, "有关行政执法部门", .response, "依法处理"⟩
theorem rule_bed2be018281_35 (e : Evidence) :
    review check_bed2be018281_35 e = .matched ↔ confirmed check_bed2be018281_35 e :=
  matched_iff check_bed2be018281_35 e
example : tests check_bed2be018281_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第十条（节选）　国家所有和集体所有的林地，单位和个人使用的林地，由县级以上人民政府登记造册，
明示承办与办理环节
-/
def check_ab302f4a14e9_10 : Rule :=
  ⟨"国家所有和集体所有的林地，单位和个人使用的林地，", false, .government, "县级以上人民政府", .operation, "登记造册"⟩
theorem rule_ab302f4a14e9_10 (e : Evidence) :
    review check_ab302f4a14e9_10 e = .matched ↔ confirmed check_ab302f4a14e9_10 e :=
  matched_iff check_ab302f4a14e9_10 e
example : tests check_ab302f4a14e9_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第二十条（节选）　经省林木品种审定委员会审定通过的林木良种，由省人民政府林业和草原主管部门公告并颁发林木良种证，
明示承办与办理环节
-/
def check_5ef15016643f_20 : Rule :=
  ⟨"经省林木品种审定委员会审定通过的林木良种，", false, .department, "省人民政府林业和草原主管部门", .publication, "公告并颁发林木良种证"⟩
theorem rule_5ef15016643f_20 (e : Evidence) :
    review check_5ef15016643f_20 e = .matched ↔ confirmed check_5ef15016643f_20 e :=
  matched_iff check_5ef15016643f_20 e
example : tests check_5ef15016643f_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第十六条（节选）　占用或者征收、征用林地砍伐林木的补偿标准，由省人民政府规定。
明示承办与办理环节
-/
def check_686679d1da66_16 : Rule :=
  ⟨"占用或者征收、征用林地砍伐林木的补偿标准，", false, .government, "省人民政府", .decision, "规定"⟩
theorem rule_686679d1da66_16 (e : Evidence) :
    review check_686679d1da66_16 e = .matched ↔ confirmed check_686679d1da66_16 e :=
  matched_iff check_686679d1da66_16 e
example : tests check_686679d1da66_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第二十四条（节选）　因工程建设致使水文测站改建的，所需费用由建设单位承担，
明示承办与办理环节
-/
def check_fdf66984b7a3_24 : Rule :=
  ⟨"因工程建设致使水文测站改建的，所需费用", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_fdf66984b7a3_24 (e : Evidence) :
    review check_fdf66984b7a3_24 e = .matched ↔ confirmed check_fdf66984b7a3_24 e :=
  matched_iff check_fdf66984b7a3_24 e
example : tests check_fdf66984b7a3_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第二十二条（节选）　水能资源开发利用项目建设竣工后，由县级以上人民政府水行政主管部门组织验收，
明示承办与办理环节
-/
def check_a85a2dc4d327_22 : Rule :=
  ⟨"水能资源开发利用项目建设竣工后，", false, .department, "县级以上人民政府水行政主管部门", .operation, "组织验收"⟩
theorem rule_a85a2dc4d327_22 (e : Evidence) :
    review check_a85a2dc4d327_22 e = .matched ↔ confirmed check_a85a2dc4d327_22 e :=
  matched_iff check_a85a2dc4d327_22 e
example : tests check_a85a2dc4d327_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第十七条（节选）　护堤护岸林木，由河道管理单位组织营造和管理，
明示承办与办理环节
-/
def check_01dab53e3469_17 : Rule :=
  ⟨"护堤护岸林木，", false, .unit, "河道管理单位", .operation, "组织营造和管理"⟩
theorem rule_01dab53e3469_17 (e : Evidence) :
    review check_01dab53e3469_17 e = .matched ↔ confirmed check_01dab53e3469_17 e :=
  matched_iff check_01dab53e3469_17 e
example : tests check_01dab53e3469_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第二十三条（节选）　河道整治、堤防建设取土需要占用的土地，由当地人民政府解决。
明示承办与办理环节
-/
def check_01dab53e3469_23 : Rule :=
  ⟨"河道整治、堤防建设取土需要占用的土地，", false, .government, "当地人民政府", .response, "解决"⟩
theorem rule_01dab53e3469_23 (e : Evidence) :
    review check_01dab53e3469_23 e = .matched ↔ confirmed check_01dab53e3469_23 e :=
  matched_iff check_01dab53e3469_23 e
example : tests check_01dab53e3469_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第三十一条（节选）　对壅水、阻水严重的桥梁、码头、道路、输水渠、拦河坝和其他跨河工程设施，根据河道的防洪标准，由县级以上人民政府水行政主管部门提出意见并报经同级人民政府批准，
明示承办与办理环节
-/
def check_01dab53e3469_31 : Rule :=
  ⟨"对壅水、阻水严重的桥梁、码头、道路、输水渠、拦河坝和其他跨河工程设施，根据河道的防洪标准，", false, .department, "县级以上人民政府水行政主管部门", .drafting, "提出意见并报经同级人民政府批准"⟩
theorem rule_01dab53e3469_31 (e : Evidence) :
    review check_01dab53e3469_31 e = .matched ↔ confirmed check_01dab53e3469_31 e :=
  matched_iff check_01dab53e3469_31 e
example : tests check_01dab53e3469_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第二十八条（节选）　用于渔业并兼负调蓄、灌溉等功能的水体，应由县级以上人民政府渔业行政主管部门确定渔业生产所需的最低水位线。
明示承办与办理环节
-/
def check_cd30c5ab4628_28 : Rule :=
  ⟨"用于渔业并兼负调蓄、灌溉等功能的水体，应", false, .department, "县级以上人民政府渔业行政主管部门", .decision, "确定渔业生产所需的最低水位线"⟩
theorem rule_cd30c5ab4628_28 (e : Evidence) :
    review check_cd30c5ab4628_28 e = .matched ↔ confirmed check_cd30c5ab4628_28 e :=
  matched_iff check_cd30c5ab4628_28 e
example : tests check_cd30c5ab4628_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第四十条（节选）　逾期仍不召集的，在街道办事处、乡镇人民政府的指导和监督下，可以由居（村）民委员会组织召集。
可选承办与办理环节
-/
def check_98bb4f2a7df6_40 : Rule :=
  ⟨"逾期仍不召集的，在街道办事处、乡镇人民政府的指导和监督下，可以", true, .committee, "居（村）民委员会", .operation, "组织召集"⟩
theorem rule_98bb4f2a7df6_40 (e : Evidence) :
    review check_98bb4f2a7df6_40 e = .matched ↔ confirmed check_98bb4f2a7df6_40 e :=
  matched_iff check_98bb4f2a7df6_40 e
example : tests check_98bb4f2a7df6_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第四十一条（节选）　违反本条例第二十条、第二十一条规定，在架空电力线路、电力电缆线路保护区内，从事危及电力线路设施安全行为的，由电力管理部门责令停止违法行为或者责令改正，
明示承办与办理环节
-/
def check_d70b7ebaa6e2_41 : Rule :=
  ⟨"违反本条例第二十条、第二十一条规定，在架空电力线路、电力电缆线路保护区内，从事危及电力线路设施安全行为的，", false, .department, "电力管理部门", .order, "责令停止违法行为或者责令改正"⟩
theorem rule_d70b7ebaa6e2_41 (e : Evidence) :
    review check_d70b7ebaa6e2_41 e = .matched ↔ confirmed check_d70b7ebaa6e2_41 e :=
  matched_iff check_d70b7ebaa6e2_41 e
example : tests check_d70b7ebaa6e2_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第四十三条（节选）　违反本条例第二十四条规定，危害电力设施建设的，由电力管理部门责令改正、恢复原状并赔偿损失。
明示承办与办理环节
-/
def check_d70b7ebaa6e2_43 : Rule :=
  ⟨"违反本条例第二十四条规定，危害电力设施建设的，", false, .department, "电力管理部门", .order, "责令改正、恢复原状并赔偿损失"⟩
theorem rule_d70b7ebaa6e2_43 (e : Evidence) :
    review check_d70b7ebaa6e2_43 e = .matched ↔ confirmed check_d70b7ebaa6e2_43 e :=
  matched_iff check_d70b7ebaa6e2_43 e
example : tests check_d70b7ebaa6e2_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第二十四条（节选）　评审机构或评审专家出具虚假评审意见或泄露评审申请人提供的资料和信息的，由省地质矿产主管部门责令暂停其评审活动或建议确认其评审资格的机关取消评审资格，
明示承办与办理环节
-/
def check_958672ca2485_24 : Rule :=
  ⟨"评审机构或评审专家出具虚假评审意见或泄露评审申请人提供的资料和信息的，", false, .department, "省地质矿产主管部门", .order, "责令暂停其评审活动或建议确认其评审资格的机关取消评审资格"⟩
theorem rule_958672ca2485_24 (e : Evidence) :
    review check_958672ca2485_24 e = .matched ↔ confirmed check_958672ca2485_24 e :=
  matched_iff check_958672ca2485_24 e
example : tests check_958672ca2485_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第三十二条（节选）　本条例由吉林省人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_574836463789_32 : Rule :=
  ⟨"本条例", false, .standing, "吉林省人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_574836463789_32 (e : Evidence) :
    review check_574836463789_32 e = .matched ↔ confirmed check_574836463789_32 e :=
  matched_iff check_574836463789_32 e
example : tests check_574836463789_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第二十五条（节选）　没有所有权人、管理人、使用权人，或者所有权人、管理人、使用权人无保护能力的，由红色资源所在地的县级人民政府指定保护责任人。
明示承办与办理环节
-/
def check_72d025b3457e_25 : Rule :=
  ⟨"没有所有权人、管理人、使用权人，或者所有权人、管理人、使用权人无保护能力的，", false, .government, "红色资源所在地的县级人民政府", .decision, "指定保护责任人"⟩
theorem rule_72d025b3457e_25 (e : Evidence) :
    review check_72d025b3457e_25 e = .matched ↔ confirmed check_72d025b3457e_25 e :=
  matched_iff check_72d025b3457e_25 e
example : tests check_72d025b3457e_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第三十四条（节选）　学校和企业有骗取、套取政府校企合作奖励、补助或者财政、金融、税收、用地等优惠行为的，由有关主管部门依法予以处理，
明示承办与办理环节
-/
def check_0cf2fb8e93ea_34 : Rule :=
  ⟨"学校和企业有骗取、套取政府校企合作奖励、补助或者财政、金融、税收、用地等优惠行为的，", false, .department, "有关主管部门", .response, "依法予以处理"⟩
theorem rule_0cf2fb8e93ea_34 (e : Evidence) :
    review check_0cf2fb8e93ea_34 e = .matched ↔ confirmed check_0cf2fb8e93ea_34 e :=
  matched_iff check_0cf2fb8e93ea_34 e
example : tests check_0cf2fb8e93ea_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第十七条（节选）　自然保护区内的国有荒山、荒地未确定土地使用权的，其土地使用权划归自然保护区，并由县级以上人民政府土地行政主管部门办理土地使用权划拨和登记手续。
明示承办与办理环节
-/
def check_28637dc7c46c_17 : Rule :=
  ⟨"自然保护区内的国有荒山、荒地未确定土地使用权的，其土地使用权划归自然保护区，并", false, .department, "县级以上人民政府土地行政主管部门", .operation, "办理土地使用权划拨和登记手续"⟩
theorem rule_28637dc7c46c_17 (e : Evidence) :
    review check_28637dc7c46c_17 e = .matched ↔ confirmed check_28637dc7c46c_17 e :=
  matched_iff check_28637dc7c46c_17 e
example : tests check_28637dc7c46c_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第五十条（节选）　本条例规定的行政处罚按第六条规定，由县级以上人民政府有关主管部门实施。
明示承办与办理环节
-/
def check_79cf5b887d7a_50 : Rule :=
  ⟨"本条例规定的行政处罚按第六条规定，", false, .department, "县级以上人民政府有关主管部门", .operation, "实施"⟩
theorem rule_79cf5b887d7a_50 (e : Evidence) :
    review check_79cf5b887d7a_50 e = .matched ↔ confirmed check_79cf5b887d7a_50 e :=
  matched_iff check_79cf5b887d7a_50 e
example : tests check_79cf5b887d7a_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第六十二条（节选）　本条例实施的具体办法由省人民政府另行制定。
明示承办与办理环节
-/
def check_79cf5b887d7a_62 : Rule :=
  ⟨"本条例实施的具体办法", false, .government, "省人民政府", .drafting, "另行制定"⟩
theorem rule_79cf5b887d7a_62 (e : Evidence) :
    review check_79cf5b887d7a_62 e = .matched ↔ confirmed check_79cf5b887d7a_62 e :=
  matched_iff check_79cf5b887d7a_62 e
example : tests check_79cf5b887d7a_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第三十条（节选）　本条例规定的行政处罚，由县级以上计量行政部门依法决定。
明示承办与办理环节
-/
def check_b7724ec948d2_30 : Rule :=
  ⟨"本条例规定的行政处罚，", false, .department, "县级以上计量行政部门", .decision, "依法决定"⟩
theorem rule_b7724ec948d2_30 (e : Evidence) :
    review check_b7724ec948d2_30 e = .matched ↔ confirmed check_b7724ec948d2_30 e :=
  matched_iff check_b7724ec948d2_30 e
example : tests check_b7724ec948d2_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第十八条（节选）　对擅自设置或者拓宽铁路道口、铁路人行过道的，铁路运输企业应当向铁路线路所在地的县级以上人民政府有关部门报告，由县级以上人民政府有关部门依法处理。
明示承办与办理环节
-/
def check_72b5d14dd88c_18 : Rule :=
  ⟨"对擅自设置或者拓宽铁路道口、铁路人行过道的，铁路运输企业应当向铁路线路所在地的县级以上人民政府有关部门报告，", false, .department, "县级以上人民政府有关部门", .response, "依法处理"⟩
theorem rule_72b5d14dd88c_18 (e : Evidence) :
    review check_72b5d14dd88c_18 e = .matched ↔ confirmed check_72b5d14dd88c_18 e :=
  matched_iff check_72b5d14dd88c_18 e
example : tests check_72b5d14dd88c_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第十三条（节选）　经省人民政府防汛指挥机构认定的重点中型水库或者涉及两个以上市、州行政区域的的防洪工程，汛期调度运用计划必须由省水行政主管部门审查同意。
明示承办与办理环节
-/
def check_b7f3355d82a7_13 : Rule :=
  ⟨"经省人民政府防汛指挥机构认定的重点中型水库或者涉及两个以上市、州行政区域的的防洪工程，汛期调度运用计划必须", false, .department, "省水行政主管部门", .approval, "审查同意"⟩
theorem rule_b7f3355d82a7_13 (e : Evidence) :
    review check_b7f3355d82a7_13 e = .matched ↔ confirmed check_b7f3355d82a7_13 e :=
  matched_iff check_b7f3355d82a7_13 e
example : tests check_b7f3355d82a7_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第四十条（节选）　在汛期，有防汛任务地区内的单位和个人应当承担一定的防汛抢险的劳务和费用，具体办法由省人民政府制定。
明示承办与办理环节
-/
def check_b7f3355d82a7_40 : Rule :=
  ⟨"在汛期，有防汛任务地区内的单位和个人应当承担一定的防汛抢险的劳务和费用，具体办法", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_b7f3355d82a7_40 (e : Evidence) :
    review check_b7f3355d82a7_40 e = .matched ↔ confirmed check_b7f3355d82a7_40 e :=
  matched_iff check_b7f3355d82a7_40 e
example : tests check_b7f3355d82a7_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第十三条（节选）　防震减灾规划公布后应当严格执行，由县级以上人民政府组织地震、发展改革以及其他有关部门做好实施工作。
明示承办与办理环节
-/
def check_2d817a16367d_13 : Rule :=
  ⟨"防震减灾规划公布后应当严格执行，", false, .government, "县级以上人民政府", .operation, "组织地震、发展改革以及其他有关部门做好实施工作"⟩
theorem rule_2d817a16367d_13 (e : Evidence) :
    review check_2d817a16367d_13 e = .matched ↔ confirmed check_2d817a16367d_13 e :=
  matched_iff check_2d817a16367d_13 e
example : tests check_2d817a16367d_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第四十八条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩违反本条例第二十三条、第二十四条、第二十五条、第三十二条规定，由市场监督管理部门责令停产停业，
明示承办与办理环节
-/
def check_3ca79ad0afe8_48 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩违反本条例第二十三条、第二十四条、第二十五条、第三十二条规定，", false, .department, "市场监督管理部门", .order, "责令停产停业"⟩
theorem rule_3ca79ad0afe8_48 (e : Evidence) :
    review check_3ca79ad0afe8_48 e = .matched ↔ confirmed check_3ca79ad0afe8_48 e :=
  matched_iff check_3ca79ad0afe8_48 e
example : tests check_3ca79ad0afe8_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第三十二条（节选）　违反本条例第十七条规定，用经鉴定的矿泉水水源生产纯净水等非矿泉水饮品的，由县级以上人民政府地质矿产行政主管部门责令其限期改正；
明示承办与办理环节
-/
def check_c29aecaf7aab_32 : Rule :=
  ⟨"违反本条例第十七条规定，用经鉴定的矿泉水水源生产纯净水等非矿泉水饮品的，", false, .department, "县级以上人民政府地质矿产行政主管部门", .order, "责令其限期改正"⟩
theorem rule_c29aecaf7aab_32 (e : Evidence) :
    review check_c29aecaf7aab_32 e = .matched ↔ confirmed check_c29aecaf7aab_32 e :=
  matched_iff check_c29aecaf7aab_32 e
example : tests check_c29aecaf7aab_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第二十七条（节选）　开发区内的原有乡（镇）属以上企业、事业单位，其隶属关系可不变更，有关各项事宜由长春市人民政府负责处理。
明示承办与办理环节
-/
def check_5cb5a7048bcc_27 : Rule :=
  ⟨"开发区内的原有乡（镇）属以上企业、事业单位，其隶属关系可不变更，有关各项事宜", false, .government, "长春市人民政府", .response, "负责处理"⟩
theorem rule_5cb5a7048bcc_27 (e : Evidence) :
    review check_5cb5a7048bcc_27 e = .matched ↔ confirmed check_5cb5a7048bcc_27 e :=
  matched_iff check_5cb5a7048bcc_27 e
example : tests check_5cb5a7048bcc_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
