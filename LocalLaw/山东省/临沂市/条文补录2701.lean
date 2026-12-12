import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第六条（节选）　有关行业协会、商会和贸易投资促进组织应当依照法律、法规和章程，为市场主体提供信息咨询、权益维护、纠纷调解等服务，
遵照依据核对
-/
def check_83876447cc30_6 : Rule := ⟨"有关行业协会、商会和贸易投资促进组织", .source, "依照", "法律、法规和章程", "为市场主体提供信息咨询、权益维护、纠纷调解等服务"⟩
theorem rule_83876447cc30_6 (e : Evidence) :
    review check_83876447cc30_6 e = .met ↔ fulfilled check_83876447cc30_6 e :=
  met_iff check_83876447cc30_6 e
example : tests check_83876447cc30_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第四十五条（节选）　市、县（区）人民代表大会常务委员会和乡镇人民代表大会主席团应当通过视察、听取专项工作报告、执法检查等方式，加强对本行政区域内健康乡村工作的监督。
明示途径核对
-/
def check_a2182ab675fe_45 : Rule := ⟨"市、县（区）人民代表大会常务委员会和乡镇人民代表大会主席团", .means, "通过", "视察、听取专项工作报告、执法检查等方式", "加强对本行政区域内健康乡村工作的监督"⟩
theorem rule_a2182ab675fe_45 (e : Evidence) :
    review check_a2182ab675fe_45 e = .met ↔ fulfilled check_a2182ab675fe_45 e :=
  met_iff check_a2182ab675fe_45 e
example : tests check_a2182ab675fe_45 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第三条（节选）　养老服务应当与本市经济社会发展水平相适应，
适应关系核对
-/
def check_dfa819ccc36d_3 : Rule := ⟨"养老服务", .relation, "与", "本市经济社会发展水平", "相适应"⟩
theorem rule_dfa819ccc36d_3 (e : Evidence) :
    review check_dfa819ccc36d_3 e = .met ↔ fulfilled check_dfa819ccc36d_3 e :=
  met_iff check_dfa819ccc36d_3 e
example : tests check_dfa819ccc36d_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第七条（节选）　城市总体规划、县城总体规划、镇总体规划和乡规划、村庄规划的编制，应当与国民经济和社会发展、土地利用、环境保护等规划相衔接。
衔接关系核对
-/
def check_d85671a16a8c_7 : Rule := ⟨"城市总体规划、县城总体规划、镇总体规划和乡规划、村庄规划的编制，", .relation, "与", "国民经济和社会发展、土地利用、环境保护等规划", "相衔接"⟩
theorem rule_d85671a16a8c_7 (e : Evidence) :
    review check_d85671a16a8c_7 e = .met ↔ fulfilled check_d85671a16a8c_7 e :=
  met_iff check_d85671a16a8c_7 e
example : tests check_d85671a16a8c_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第六条（节选）　企业事业单位和其他生产经营者应当采取有效措施，防止、减少大气污染，
明示途径核对
-/
def check_e9af02c37e22_6 : Rule := ⟨"企业事业单位和其他生产经营者", .means, "采取", "有效措施", "防止、减少大气污染"⟩
theorem rule_e9af02c37e22_6 (e : Evidence) :
    review check_e9af02c37e22_6 e = .met ↔ fulfilled check_e9af02c37e22_6 e :=
  met_iff check_e9af02c37e22_6 e
example : tests check_e9af02c37e22_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第五十四条（节选）　市、县（区）人民代表大会常务委员会和乡镇人民代表大会主席团应当通过视察、听取专项工作报告、执法检查等方式，加强对本行政区域内文明乡村建设工作的监督。
明示途径核对
-/
def check_5697bfb4a235_54 : Rule := ⟨"市、县（区）人民代表大会常务委员会和乡镇人民代表大会主席团", .means, "通过", "视察、听取专项工作报告、执法检查等方式", "加强对本行政区域内文明乡村建设工作的监督"⟩
theorem rule_5697bfb4a235_54 (e : Evidence) :
    review check_5697bfb4a235_54 e = .met ↔ fulfilled check_5697bfb4a235_54 e :=
  met_iff check_5697bfb4a235_54 e
example : tests check_5697bfb4a235_54 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第十九条（节选）　市、县（区）人民政府及有关部门应当按照有关规定，对见义勇为人员予以表彰、奖励并依法给予相关保障待遇。
遵照依据核对
-/
def check_73eaa93fea6d_19 : Rule := ⟨"市、县（区）人民政府及有关部门", .source, "按照", "有关规定", "对见义勇为人员予以表彰、奖励并依法给予相关保障待遇"⟩
theorem rule_73eaa93fea6d_19 (e : Evidence) :
    review check_73eaa93fea6d_19 e = .met ↔ fulfilled check_73eaa93fea6d_19 e :=
  met_iff check_73eaa93fea6d_19 e
example : tests check_73eaa93fea6d_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第四十三条（节选）　市、县（区）人民代表大会常务委员会应当通过视察、听取专项工作报告、执法检查等方式，加强对本行政区域内文明行为促进工作的监督。
明示途径核对
-/
def check_73eaa93fea6d_43 : Rule := ⟨"市、县（区）人民代表大会常务委员会", .means, "通过", "视察、听取专项工作报告、执法检查等方式", "加强对本行政区域内文明行为促进工作的监督"⟩
theorem rule_73eaa93fea6d_43 (e : Evidence) :
    review check_73eaa93fea6d_43 e = .met ↔ fulfilled check_73eaa93fea6d_43 e :=
  met_iff check_73eaa93fea6d_43 e
example : tests check_73eaa93fea6d_43 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第十三条（节选）　编制道路、绿地、水系、防洪、排水防涝、生态环境保护等相关专项规划，应当与海绵城市专项规划相衔接。
衔接关系核对
-/
def check_8e079a8d6a6a_13 : Rule := ⟨"编制道路、绿地、水系、防洪、排水防涝、生态环境保护等相关专项规划，", .relation, "与", "海绵城市专项规划", "相衔接"⟩
theorem rule_8e079a8d6a6a_13 (e : Evidence) :
    review check_8e079a8d6a6a_13 e = .met ↔ fulfilled check_8e079a8d6a6a_13 e :=
  met_iff check_8e079a8d6a6a_13 e
example : tests check_8e079a8d6a6a_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第二十六条（节选）　商品交易市场、商业综合体、商业办公用房、产业园区等非电网供电主体对具备电表计量条件的终端用户，应当按照规定的电价政策执行，
遵照依据核对
-/
def check_a47a0798b4f2_26 : Rule := ⟨"商品交易市场、商业综合体、商业办公用房、产业园区等非电网供电主体对具备电表计量条件的终端用户，", .source, "按照", "规定的电价政策", "执行"⟩
theorem rule_a47a0798b4f2_26 (e : Evidence) :
    review check_a47a0798b4f2_26 e = .met ↔ fulfilled check_a47a0798b4f2_26 e :=
  met_iff check_a47a0798b4f2_26 e
example : tests check_a47a0798b4f2_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第三十九条（节选）　市、县（区）有关部门、单位应当根据需要建设提升沂蒙精神教育培训基地、纪念设施，
遵照依据核对
-/
def check_8f262eb76525_39 : Rule := ⟨"市、县（区）有关部门、单位", .source, "根据", "需要", "建设提升沂蒙精神教育培训基地、纪念设施"⟩
theorem rule_8f262eb76525_39 (e : Evidence) :
    review check_8f262eb76525_39 e = .met ↔ fulfilled check_8f262eb76525_39 e :=
  met_iff check_8f262eb76525_39 e
example : tests check_8f262eb76525_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第五十二条（节选）　市、县（区）人民代表大会常务委员会和乡镇人民代表大会主席团应当通过视察、听取专项工作报告、执法检查等方式，加强对本行政区域内美丽乡村建设工作的监督。
明示途径核对
-/
def check_43f16a4da418_52 : Rule := ⟨"市、县（区）人民代表大会常务委员会和乡镇人民代表大会主席团", .means, "通过", "视察、听取专项工作报告、执法检查等方式", "加强对本行政区域内美丽乡村建设工作的监督"⟩
theorem rule_43f16a4da418_52 (e : Evidence) :
    review check_43f16a4da418_52 e = .met ↔ fulfilled check_43f16a4da418_52 e :=
  met_iff check_43f16a4da418_52 e
example : tests check_43f16a4da418_52 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第十三条（节选）　蒙山保护总体规划和蒙山风景名胜区规划应当与国土空间规划、生态环境保护规划等有关规划相衔接。
衔接关系核对
-/
def check_211ac0401dbe_13 : Rule := ⟨"蒙山保护总体规划和蒙山风景名胜区规划", .relation, "与", "国土空间规划、生态环境保护规划等有关规划", "相衔接"⟩
theorem rule_211ac0401dbe_13 (e : Evidence) :
    review check_211ac0401dbe_13 e = .met ↔ fulfilled check_211ac0401dbe_13 e :=
  met_iff check_211ac0401dbe_13 e
example : tests check_211ac0401dbe_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第二十五条（节选）　蒙山保护范围内从事餐饮、宾馆等服务性活动的经营者，应当采取有效的污染防治措施，确保垃圾处置、污水和油烟排放符合国家和地方规定的标准。
明示途径核对
-/
def check_211ac0401dbe_25 : Rule := ⟨"蒙山保护范围内从事餐饮、宾馆等服务性活动的经营者，", .means, "采取", "有效的污染防治措施", "确保垃圾处置、污水和油烟排放符合国家和地方规定的标准"⟩
theorem rule_211ac0401dbe_25 (e : Evidence) :
    review check_211ac0401dbe_25 e = .met ↔ fulfilled check_211ac0401dbe_25 e :=
  met_iff check_211ac0401dbe_25 e
example : tests check_211ac0401dbe_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第二十九条（节选）　一般保护区内，经批准进行的建设活动，建设规划、建筑物的设计应当与重点保护区的景观相协调，
协调关系核对
-/
def check_211ac0401dbe_29 : Rule := ⟨"一般保护区内，经批准进行的建设活动，建设规划、建筑物的设计", .relation, "与", "重点保护区的景观", "相协调"⟩
theorem rule_211ac0401dbe_29 (e : Evidence) :
    review check_211ac0401dbe_29 e = .met ↔ fulfilled check_211ac0401dbe_29 e :=
  met_iff check_211ac0401dbe_29 e
example : tests check_211ac0401dbe_29 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
