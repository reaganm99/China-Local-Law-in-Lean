import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第二十三条（节选）　私营企业可以依法从事对外贸易，或者与外商合作，举办中外合资、中外合作企业。
依法许可事项核对
-/
def check_2b3f3302ce0d_23 : Rule := ⟨"", "私营企业", .permission, "从事对外贸易，或者与外商合作，举办中外合资、中外合作企业"⟩
theorem rule_2b3f3302ce0d_23 (e : Evidence) :
    review check_2b3f3302ce0d_23 e = .confirmed ↔ verified check_2b3f3302ce0d_23 e :=
  verified_iff check_2b3f3302ce0d_23 e
example : tests check_2b3f3302ce0d_23 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文节选
第六条（节选）　人大街道工委主任、副主任和委员，由县级人大常委会依法任免。
依法办理主体核对
-/
def check_87fbb739f86f_6 : Rule := ⟨"人大街道工委主任、副主任和委员，", "县级人大常委会", .assigned, "任免"⟩
theorem rule_87fbb739f86f_6 (e : Evidence) :
    review check_87fbb739f86f_6 e = .confirmed ↔ verified check_87fbb739f86f_6 e :=
  verified_iff check_87fbb739f86f_6 e
example : tests check_87fbb739f86f_6 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第二十九条（节选）　承包方、土地经营权人违法将承包地用于非农建设的，由县级以上自然资源等有关行政主管部门依法予以处罚。
依法办理主体核对
-/
def check_f9e96bf302b1_29 : Rule := ⟨"承包方、土地经营权人违法将承包地用于非农建设的，", "县级以上自然资源等有关行政主管部门", .assigned, "予以处罚"⟩
theorem rule_f9e96bf302b1_29 (e : Evidence) :
    review check_f9e96bf302b1_29 e = .confirmed ↔ verified check_f9e96bf302b1_29 e :=
  verified_iff check_f9e96bf302b1_29 e
example : tests check_f9e96bf302b1_29 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第十七条（节选）　设立农民专业合作社应当依法召开由全体设立人参加的设立大会。
依法履行事项核对
-/
def check_b9076149f48b_17 : Rule := ⟨"", "设立农民专业合作社", .duty, "召开由全体设立人参加的设立大会"⟩
theorem rule_b9076149f48b_17 (e : Evidence) :
    review check_b9076149f48b_17 e = .confirmed ↔ verified check_b9076149f48b_17 e :=
  verified_iff check_b9076149f48b_17 e
example : tests check_b9076149f48b_17 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第二十三条（节选）　企业名称、商品名称、商品包装、产品说明以及广告等的用语用字，违反本办法规定的，由工商行政管理部门依法予以查处。
依法办理主体核对
-/
def check_c41f018e438d_23 : Rule := ⟨"企业名称、商品名称、商品包装、产品说明以及广告等的用语用字，违反本办法规定的，", "工商行政管理部门", .assigned, "予以查处"⟩
theorem rule_c41f018e438d_23 (e : Evidence) :
    review check_c41f018e438d_23 e = .confirmed ↔ verified check_c41f018e438d_23 e :=
  verified_iff check_c41f018e438d_23 e
example : tests check_c41f018e438d_23 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第八条（节选）　未成年人的父母或者其他监护人应当依法履行家庭教育主体责任，自觉学习家庭教育知识；
依法履行事项核对
-/
def check_46d9e6c60d7d_8 : Rule := ⟨"", "未成年人的父母或者其他监护人", .duty, "履行家庭教育主体责任，自觉学习家庭教育知识"⟩
theorem rule_46d9e6c60d7d_8 (e : Evidence) :
    review check_46d9e6c60d7d_8 e = .confirmed ↔ verified check_46d9e6c60d7d_8 e :=
  verified_iff check_46d9e6c60d7d_8 e
example : tests check_46d9e6c60d7d_8 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第九条（节选）　统计报表由各级人民政府统计机构依法统一管理。
依法办理主体核对
-/
def check_6130e969ab9d_9 : Rule := ⟨"统计报表", "各级人民政府统计机构", .assigned, "统一管理"⟩
theorem rule_6130e969ab9d_9 (e : Evidence) :
    review check_6130e969ab9d_9 e = .confirmed ↔ verified check_6130e969ab9d_9 e :=
  verified_iff check_6130e969ab9d_9 e
example : tests check_6130e969ab9d_9 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第三十八条（节选）　志愿者在志愿服务中对志愿服务对象造成损害的，由志愿服务活动组织者依法承担相应的民事责任；
依法办理主体核对
-/
def check_9a8640773da2_38 : Rule := ⟨"志愿者在志愿服务中对志愿服务对象造成损害的，", "志愿服务活动组织者", .assigned, "承担相应的民事责任"⟩
theorem rule_9a8640773da2_38 (e : Evidence) :
    review check_9a8640773da2_38 e = .confirmed ↔ verified check_9a8640773da2_38 e :=
  verified_iff check_9a8640773da2_38 e
example : tests check_9a8640773da2_38 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第十一条（节选）　企业事业单位、农村集体经济组织或者个人自筹资金修建河道工程新增的护堤地以外的滩地，经有批准权的人民政府批准后，投资者可以依法取得该滩地的全部或者部分使用权。
依法许可事项核对
-/
def check_5ad3c0fecc48_11 : Rule := ⟨"企业事业单位、农村集体经济组织或者个人自筹资金修建河道工程新增的护堤地以外的滩地，经有批准权的人民政府批准后，", "投资者", .permission, "取得该滩地的全部或者部分使用权"⟩
theorem rule_5ad3c0fecc48_11 (e : Evidence) :
    review check_5ad3c0fecc48_11 e = .confirmed ↔ verified check_5ad3c0fecc48_11 e :=
  verified_iff check_5ad3c0fecc48_11 e
example : tests check_5ad3c0fecc48_11 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第十一条（节选）　保护范围和建设控制地带由省人民政府及其有关部门依法划定、公布，并设置保护标志和界碑。
依法办理主体核对
-/
def check_8a1329c7f4f4_11 : Rule := ⟨"保护范围和建设控制地带", "省人民政府及其有关部门", .assigned, "划定、公布，并设置保护标志和界碑"⟩
theorem rule_8a1329c7f4f4_11 (e : Evidence) :
    review check_8a1329c7f4f4_11 e = .confirmed ↔ verified check_8a1329c7f4f4_11 e :=
  verified_iff check_8a1329c7f4f4_11 e
example : tests check_8a1329c7f4f4_11 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
