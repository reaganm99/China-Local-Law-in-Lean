import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第八条（节选）　变更后的中小学校、幼儿园布局专项规划应当报本级人民代表大会常务委员会备案。
登记备案要求
-/
def check_664e89766914_8 : Rule := ⟨"变更后的中小学校、幼儿园布局专项规划", none, "报本级人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_664e89766914_8 (e : Evidence) :
    review check_664e89766914_8 e = .missing ↔ gap check_664e89766914_8 e :=
  gap_iff check_664e89766914_8 e
example : tests check_664e89766914_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第十条（节选）　章程应当载明有关法律、法规规定的事项。
登记备案要求
-/
def check_e843eefbe43f_10 : Rule := ⟨"章程", none, "", none, .register, "载明", "有关法律、法规规定的事项"⟩
theorem rule_e843eefbe43f_10 (e : Evidence) :
    review check_e843eefbe43f_10 e = .missing ↔ gap check_e843eefbe43f_10 e :=
  gap_iff check_e843eefbe43f_10 e
example : tests check_e843eefbe43f_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第六条（节选）　城市规划应当向社会公示。
公示公开要求
-/
def check_177735afc76c_6 : Rule := ⟨"城市规划", none, "向社会", none, .publish, "公示", ""⟩
theorem rule_177735afc76c_6 (e : Evidence) :
    review check_177735afc76c_6 e = .missing ↔ gap check_177735afc76c_6 e :=
  gap_iff check_177735afc76c_6 e
example : tests check_177735afc76c_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第六条（节选）　市、县（市、区）人民政府实行大气环境质量目标责任制和考核评价制度，考评结果应当向社会公开。
公示公开要求
-/
def check_a835eea91058_6 : Rule := ⟨"市、县（市、区）人民政府实行大气环境质量目标责任制和考核评价制度，考评结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_a835eea91058_6 (e : Evidence) :
    review check_a835eea91058_6 e = .missing ↔ gap check_a835eea91058_6 e :=
  gap_iff check_a835eea91058_6 e
example : tests check_a835eea91058_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第十二条（节选）　市、县（市、区）人民政府生态环境主管部门和其他负有监督管理职责的部门应当依法将企业事业单位和其他生产经营者的大气环境违法信息记入信用记录。
登记备案要求
-/
def check_a835eea91058_12 : Rule := ⟨"市、县（市、区）人民政府生态环境主管部门和其他负有监督管理职责的部门", some "依法", "将企业事业单位和其他生产经营者的大气环境违法信息记入信用", none, .register, "记录", ""⟩
theorem rule_a835eea91058_12 (e : Evidence) :
    review check_a835eea91058_12 e = .missing ↔ gap check_a835eea91058_12 e :=
  gap_iff check_a835eea91058_12 e
example : tests check_a835eea91058_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第十八条（节选）　化工、涂装、印刷、油墨、橡胶制品制造等重点行业排放挥发性有机物的企业应当记录原辅材料的挥发性有机物含量、使用量、废弃量，
登记备案要求
-/
def check_a835eea91058_18 : Rule := ⟨"化工、涂装、印刷、油墨、橡胶制品制造等重点行业排放挥发性有机物的企业", none, "", none, .register, "记录", "原辅材料的挥发性有机物含量、使用量、废弃量"⟩
theorem rule_a835eea91058_18 (e : Evidence) :
    review check_a835eea91058_18 e = .missing ↔ gap check_a835eea91058_18 e :=
  gap_iff check_a835eea91058_18 e
example : tests check_a835eea91058_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第四十七条（节选）　垃圾处置场应当对倾倒的垃圾核查登记。
登记备案要求
-/
def check_978e1ca95937_47 : Rule := ⟨"垃圾处置场", none, "对倾倒的垃圾核查", none, .register, "登记", ""⟩
theorem rule_978e1ca95937_47 (e : Evidence) :
    review check_978e1ca95937_47 e = .missing ↔ gap check_978e1ca95937_47 e :=
  gap_iff check_978e1ca95937_47 e
example : tests check_978e1ca95937_47 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第二十条（节选）　户外广告设施阵地空置超过二十日的，设置人应当发布临时性公益广告。
公示公开要求
-/
def check_ade98f2ce3fb_20 : Rule := ⟨"户外广告设施阵地空置超过二十日的，设置人", none, "", none, .publish, "发布", "临时性公益广告"⟩
theorem rule_ade98f2ce3fb_20 (e : Evidence) :
    review check_ade98f2ce3fb_20 e = .missing ↔ gap check_ade98f2ce3fb_20 e :=
  gap_iff check_ade98f2ce3fb_20 e
example : tests check_ade98f2ce3fb_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第十八条（节选）　生产、销售丧葬用品，应当向当地工商行政管理部门登记注册，
登记备案要求
-/
def check_da2ff37411b1_18 : Rule := ⟨"生产、销售丧葬用品，", none, "向当地工商行政管理部门", none, .register, "登记", "注册"⟩
theorem rule_da2ff37411b1_18 (e : Evidence) :
    review check_da2ff37411b1_18 e = .missing ↔ gap check_da2ff37411b1_18 e :=
  gap_iff check_da2ff37411b1_18 e
example : tests check_da2ff37411b1_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
