import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第四十五条（节选）　选举结果由主席团依法确定是否有效，并由会议主持人当场宣布。
依法办理主体核对
-/
def check_0c0e9e376f6f_45 : Rule := ⟨"选举结果", "主席团", .assigned, "确定是否有效，并由会议主持人当场宣布"⟩
theorem rule_0c0e9e376f6f_45 (e : Evidence) :
    review check_0c0e9e376f6f_45 e = .confirmed ↔ verified check_0c0e9e376f6f_45 e :=
  verified_iff check_0c0e9e376f6f_45 e
example : tests check_0c0e9e376f6f_45 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第四十六条（节选）　在市人民代表大会闭会期间，由市人民代表大会常务委员会依法个别任命、补选。
依法办理主体核对
-/
def check_0c0e9e376f6f_46 : Rule := ⟨"在市人民代表大会闭会期间，", "市人民代表大会常务委员会", .assigned, "个别任命、补选"⟩
theorem rule_0c0e9e376f6f_46 (e : Evidence) :
    review check_0c0e9e376f6f_46 e = .confirmed ↔ verified check_0c0e9e376f6f_46 e :=
  verified_iff check_0c0e9e376f6f_46 e
example : tests check_0c0e9e376f6f_46 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第三十一条（节选）　对街面流动无照售犬的，由城市管理综合执法组织依法处理。
依法办理主体核对
-/
def check_c6ae6edc5ea8_31 : Rule := ⟨"对街面流动无照售犬的，", "城市管理综合执法组织", .assigned, "处理"⟩
theorem rule_c6ae6edc5ea8_31 (e : Evidence) :
    review check_c6ae6edc5ea8_31 e = .confirmed ↔ verified check_c6ae6edc5ea8_31 e :=
  verified_iff check_c6ae6edc5ea8_31 e
example : tests check_c6ae6edc5ea8_31 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第五十六条（节选）　各选区的选举结果由选举委员会依法确定是否有效，并分别在各选区予以公布。
依法办理主体核对
-/
def check_ca5e1d356da0_56 : Rule := ⟨"各选区的选举结果", "选举委员会", .assigned, "确定是否有效，并分别在各选区予以公布"⟩
theorem rule_ca5e1d356da0_56 (e : Evidence) :
    review check_ca5e1d356da0_56 e = .confirmed ↔ verified check_ca5e1d356da0_56 e :=
  verified_iff check_ca5e1d356da0_56 e
example : tests check_ca5e1d356da0_56 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第三十四条（节选）　司法行政部门将评价结果共享到本市公共信用信息平台，由有关部门依法采取激励或者信用惩戒措施。
依法办理主体核对
-/
def check_366595abd7c7_34 : Rule := ⟨"司法行政部门将评价结果共享到本市公共信用信息平台，", "有关部门", .assigned, "采取激励或者信用惩戒措施"⟩
theorem rule_366595abd7c7_34 (e : Evidence) :
    review check_366595abd7c7_34 e = .confirmed ↔ verified check_366595abd7c7_34 e :=
  verified_iff check_366595abd7c7_34 e
example : tests check_366595abd7c7_34 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第四条（节选）　地方金融组织应当依法合规经营，履行诚信义务，尊重并保障金融消费者的财产安全、知情、自主选择、公平交易、信息保护等权益；
依法履行事项核对
-/
def check_29dd9e4fd8af_4 : Rule := ⟨"", "地方金融组织", .duty, "合规经营，履行诚信义务，尊重并保障金融消费者的财产安全、知情、自主选择、公平交易、信息保护等权益"⟩
theorem rule_29dd9e4fd8af_4 (e : Evidence) :
    review check_29dd9e4fd8af_4 e = .confirmed ↔ verified check_29dd9e4fd8af_4 e :=
  verified_iff check_29dd9e4fd8af_4 e
example : tests check_29dd9e4fd8af_4 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第五条（节选）　农民专业合作社应当依法从事生产经营活动，诚实守信，遵守社会公德和商业道德。
依法履行事项核对
-/
def check_964a54902e2e_5 : Rule := ⟨"", "农民专业合作社", .duty, "从事生产经营活动，诚实守信，遵守社会公德和商业道德"⟩
theorem rule_964a54902e2e_5 (e : Evidence) :
    review check_964a54902e2e_5 e = .confirmed ↔ verified check_964a54902e2e_5 e :=
  verified_iff check_964a54902e2e_5 e
example : tests check_964a54902e2e_5 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
原文节选
第十七条（节选）　语言文字工作部门和其他有关部门及其工作人员应当依法履行职责；
依法履行事项核对
-/
def check_99d9be40e227_17 : Rule := ⟨"", "语言文字工作部门和其他有关部门及其工作人员", .duty, "履行职责"⟩
theorem rule_99d9be40e227_17 (e : Evidence) :
    review check_99d9be40e227_17 e = .confirmed ↔ verified check_99d9be40e227_17 e :=
  verified_iff check_99d9be40e227_17 e
example : tests check_99d9be40e227_17 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第二十条（节选）　用卡场景业务主管部门应当依法为京津冀一卡通应用管理提供信息系统对接和业务数据支持。
依法履行事项核对
-/
def check_45d8995b8dcc_20 : Rule := ⟨"", "用卡场景业务主管部门", .duty, "为京津冀一卡通应用管理提供信息系统对接和业务数据支持"⟩
theorem rule_45d8995b8dcc_20 (e : Evidence) :
    review check_45d8995b8dcc_20 e = .confirmed ↔ verified check_45d8995b8dcc_20 e :=
  verified_iff check_45d8995b8dcc_20 e
example : tests check_45d8995b8dcc_20 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第四十八条（节选）　发现未成年人监护缺失的，由民政部门、未成年人住所地的居民委员会、村民委员会依法采取临时监护、临时生活照料及其他救助、保护措施。
依法办理主体核对
-/
def check_1885527c062b_48 : Rule := ⟨"发现未成年人监护缺失的，", "民政部门、未成年人住所地的居民委员会、村民委员会", .assigned, "采取临时监护、临时生活照料及其他救助、保护措施"⟩
theorem rule_1885527c062b_48 (e : Evidence) :
    review check_1885527c062b_48 e = .confirmed ↔ verified check_1885527c062b_48 e :=
  verified_iff check_1885527c062b_48 e
example : tests check_1885527c062b_48 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第四十九条（节选）　机动车和非道路移动机械所有人、驾驶人或者使用人违法排放大气污染物，破坏生态环境，损害社会公共利益的，法律规定的机关和有关组织可以依法对当事人提起民事公益诉讼。
依法许可事项核对
-/
def check_bb673a918136_49 : Rule := ⟨"机动车和非道路移动机械所有人、驾驶人或者使用人违法排放大气污染物，破坏生态环境，损害社会公共利益的，", "法律规定的机关和有关组织", .permission, "对当事人提起民事公益诉讼"⟩
theorem rule_bb673a918136_49 (e : Evidence) :
    review check_bb673a918136_49 e = .confirmed ↔ verified check_bb673a918136_49 e :=
  verified_iff check_bb673a918136_49 e
example : tests check_bb673a918136_49 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第五十一条（节选）　业主大会、业主委员会应当依法履行职责。
依法履行事项核对
-/
def check_f6387d871123_51 : Rule := ⟨"", "业主大会、业主委员会", .duty, "履行职责"⟩
theorem rule_f6387d871123_51 (e : Evidence) :
    review check_f6387d871123_51 e = .confirmed ↔ verified check_f6387d871123_51 e :=
  verified_iff check_f6387d871123_51 e
example : tests check_f6387d871123_51 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第三十条（节选）　市和区、县人民政府统计机构和有关部门应当依法作出答复或者提供相应的便利。
依法履行事项核对
-/
def check_a87a2afb3323_30 : Rule := ⟨"", "市和区、县人民政府统计机构和有关部门", .duty, "作出答复或者提供相应的便利"⟩
theorem rule_a87a2afb3323_30 (e : Evidence) :
    review check_a87a2afb3323_30 e = .confirmed ↔ verified check_a87a2afb3323_30 e :=
  verified_iff check_a87a2afb3323_30 e
example : tests check_a87a2afb3323_30 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第四十九条（节选）　市交通主管部门、道路运输管理机构及其他有关行政管理部门应当依法对道路运输活动实施监督管理，制止和纠正违法行为。
依法履行事项核对
-/
def check_80728dd05c7f_49 : Rule := ⟨"", "市交通主管部门、道路运输管理机构及其他有关行政管理部门", .duty, "对道路运输活动实施监督管理，制止和纠正违法行为"⟩
theorem rule_80728dd05c7f_49 (e : Evidence) :
    review check_80728dd05c7f_49 e = .confirmed ↔ verified check_80728dd05c7f_49 e :=
  verified_iff check_80728dd05c7f_49 e
example : tests check_80728dd05c7f_49 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
