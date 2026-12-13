import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第九十九条（节选）　省人民代表大会有关专门委员会和常务委员会工作机构可以对报送备案的规章及规范性文件进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_56ec4f7d4708_99 : Rule :=
  ⟨⟨"省人民代表大会有关专门委员会和常务委员会工作机构", .option, "对报送备案的规章及规范性文件进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_56ec4f7d4708_99 (a b : Evidence) :
    verified check_56ec4f7d4708_99.first a (review check_56ec4f7d4708_99 a b).1 ∧
    verified check_56ec4f7d4708_99.second b (review check_56ec4f7d4708_99 a b).2 :=
  verified_pair check_56ec4f7d4708_99 a b
example : tests check_56ec4f7d4708_99 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第二十三条（节选）　已经通过线上提交申请材料的，不得要求提交纸质申请材料；已经通过线下受理的事项，不得要求补填网上流程。
禁令和禁令分句分别核对
-/
def check_d525f3e32ae3_23 : Rule :=
  ⟨⟨"已经通过线上提交申请材料的，", .ban, "要求提交纸质申请材料"⟩, ⟨"已经通过线下受理的事项，", .ban, "要求补填网上流程"⟩⟩
theorem rule_d525f3e32ae3_23 (a b : Evidence) :
    verified check_d525f3e32ae3_23.first a (review check_d525f3e32ae3_23 a b).1 ∧
    verified check_d525f3e32ae3_23.second b (review check_d525f3e32ae3_23 a b).2 :=
  verified_pair check_d525f3e32ae3_23 a b
example : tests check_d525f3e32ae3_23 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第三十条（节选）　农村可再生能源开发利用资金应当专款专用，任何单位和个人不得截留、挪用、侵占。
义务和禁令分句分别核对
-/
def check_fbffbd5cd8bd_30 : Rule :=
  ⟨⟨"农村可再生能源开发利用资金", .duty, "专款专用"⟩, ⟨"任何单位和个人", .ban, "截留、挪用、侵占"⟩⟩
theorem rule_fbffbd5cd8bd_30 (a b : Evidence) :
    verified check_fbffbd5cd8bd_30.first a (review check_fbffbd5cd8bd_30 a b).1 ∧
    verified check_fbffbd5cd8bd_30.second b (review check_fbffbd5cd8bd_30 a b).2 :=
  verified_pair check_fbffbd5cd8bd_30 a b
example : tests check_fbffbd5cd8bd_30 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第五条（节选）　农民可以到异地加入农民专业合作社，也可以加入多个农民专业合作社。
选项和选项分句分别核对
-/
def check_6d6745983cbc_5 : Rule :=
  ⟨⟨"农民", .option, "到异地加入农民专业合作社"⟩, ⟨"也", .option, "加入多个农民专业合作社"⟩⟩
theorem rule_6d6745983cbc_5 (a b : Evidence) :
    verified check_6d6745983cbc_5.first a (review check_6d6745983cbc_5 a b).1 ∧
    verified check_6d6745983cbc_5.second b (review check_6d6745983cbc_5 a b).2 :=
  verified_pair check_6d6745983cbc_5 a b
example : tests check_6d6745983cbc_5 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第二十五条（节选）　（三）不得在历史文化建筑保护范围内新建建（构）筑物；确因保护或者保护性利用需要建设附属设施的，应当符合保护规划、保护图则和分级分类保护要求，并与历史文化建筑相协调。
禁令和义务分句分别核对
-/
def check_6a7768162515_25 : Rule :=
  ⟨⟨"（三）", .ban, "在历史文化建筑保护范围内新建建（构）筑物"⟩, ⟨"确因保护或者保护性利用需要建设附属设施的，", .duty, "符合保护规划、保护图则和分级分类保护要求，并与历史文化建筑相协调"⟩⟩
theorem rule_6a7768162515_25 (a b : Evidence) :
    verified check_6a7768162515_25.first a (review check_6a7768162515_25 a b).1 ∧
    verified check_6a7768162515_25.second b (review check_6a7768162515_25 a b).2 :=
  verified_pair check_6a7768162515_25 a b
example : tests check_6a7768162515_25 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第八条（节选）　新区管理与发展应当遵循体制机制创新和先行先试原则，可以复制其他国家级新区、经济特区、自由贸易试验区、经济发达地区等地方的先进经验和做法。
义务和选项分句分别核对
-/
def check_f25e31399f35_8 : Rule :=
  ⟨⟨"新区管理与发展", .duty, "遵循体制机制创新和先行先试原则"⟩, ⟨"", .option, "复制其他国家级新区、经济特区、自由贸易试验区、经济发达地区等地方的先进经验和做法"⟩⟩
theorem rule_f25e31399f35_8 (a b : Evidence) :
    verified check_f25e31399f35_8.first a (review check_f25e31399f35_8 a b).1 ∧
    verified check_f25e31399f35_8.second b (review check_f25e31399f35_8 a b).2 :=
  verified_pair check_f25e31399f35_8 a b
example : tests check_f25e31399f35_8 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第五十八条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益。
义务和禁令分句分别核对
-/
def check_84ad85b43a94_58 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益"⟩⟩
theorem rule_84ad85b43a94_58 (a b : Evidence) :
    verified check_84ad85b43a94_58.first a (review check_84ad85b43a94_58 a b).1 ∧
    verified check_84ad85b43a94_58.second b (review check_84ad85b43a94_58 a b).2 :=
  verified_pair check_84ad85b43a94_58 a b
example : tests check_84ad85b43a94_58 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第四十七条（节选）　暂时不能开工的建设用地，建设单位应当对裸露地面进行覆盖；超过三个月的，应当进行绿化、铺装或者遮盖。
义务和义务分句分别核对
-/
def check_97badc8bd6e7_47 : Rule :=
  ⟨⟨"暂时不能开工的建设用地，建设单位", .duty, "对裸露地面进行覆盖"⟩, ⟨"超过三个月的，", .duty, "进行绿化、铺装或者遮盖"⟩⟩
theorem rule_97badc8bd6e7_47 (a b : Evidence) :
    verified check_97badc8bd6e7_47.first a (review check_97badc8bd6e7_47 a b).1 ∧
    verified check_97badc8bd6e7_47.second b (review check_97badc8bd6e7_47 a b).2 :=
  verified_pair check_97badc8bd6e7_47 a b
example : tests check_97badc8bd6e7_47 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第二十条（节选）　执收单位未开具政府非税收入票据的，缴款义务人有权拒绝缴款，并可以向相关主管或者监管部门投诉、举报。
权利和选项分句分别核对
-/
def check_c6a58f4084db_20 : Rule :=
  ⟨⟨"执收单位未开具政府非税收入票据的，缴款义务人", .right, "拒绝缴款"⟩, ⟨"并", .option, "向相关主管或者监管部门投诉、举报"⟩⟩
theorem rule_c6a58f4084db_20 (a b : Evidence) :
    verified check_c6a58f4084db_20.first a (review check_c6a58f4084db_20 a b).1 ∧
    verified check_c6a58f4084db_20.second b (review check_c6a58f4084db_20 a b).2 :=
  verified_pair check_c6a58f4084db_20 a b
example : tests check_c6a58f4084db_20 =
    [.exercised, .chosen, .exercised, .unused, .unexercised, .chosen, .unexercised, .unused, .outside, .chosen,
     .unexercised, .outside, .pending, .chosen, .unexercised, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第二十九条（节选）　县级以上教育督导机构实施教育督导，应当提高督导的针对性和实效性，可以采取课堂听课、资料查阅、座谈走访、问卷调查、暗访等方式。
义务和选项分句分别核对
-/
def check_48947e66ee34_29 : Rule :=
  ⟨⟨"县级以上教育督导机构实施教育督导，", .duty, "提高督导的针对性和实效性"⟩, ⟨"", .option, "采取课堂听课、资料查阅、座谈走访、问卷调查、暗访等方式"⟩⟩
theorem rule_48947e66ee34_29 (a b : Evidence) :
    verified check_48947e66ee34_29.first a (review check_48947e66ee34_29 a b).1 ∧
    verified check_48947e66ee34_29.second b (review check_48947e66ee34_29 a b).2 :=
  verified_pair check_48947e66ee34_29 a b
example : tests check_48947e66ee34_29 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第二十八条（节选）　经济、教育、科技、文化等类档案可以少于二十五年向社会开放；涉及国家安全或者重大利益以及其他到期不宜开放的档案经国家档案馆报同级档案主管部门同意，可以多于二十五年向社会开放。
选项和选项分句分别核对
-/
def check_ed81c7c294a7_28 : Rule :=
  ⟨⟨"经济、教育、科技、文化等类档案", .option, "少于二十五年向社会开放"⟩, ⟨"涉及国家安全或者重大利益以及其他到期不宜开放的档案经国家档案馆报同级档案主管部门同意，", .option, "多于二十五年向社会开放"⟩⟩
theorem rule_ed81c7c294a7_28 (a b : Evidence) :
    verified check_ed81c7c294a7_28.first a (review check_ed81c7c294a7_28 a b).1 ∧
    verified check_ed81c7c294a7_28.second b (review check_ed81c7c294a7_28 a b).2 :=
  verified_pair check_ed81c7c294a7_28 a b
example : tests check_ed81c7c294a7_28 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第三十七条（节选）　档案馆与博物馆、图书馆、纪念馆等单位应当在档案的利用方面互相协作，可以相互交换重复件、复制件或者目录，联合举办展览，共同研究、编辑出版有关史料。
义务和选项分句分别核对
-/
def check_ed81c7c294a7_37 : Rule :=
  ⟨⟨"档案馆与博物馆、图书馆、纪念馆等单位", .duty, "在档案的利用方面互相协作"⟩, ⟨"", .option, "相互交换重复件、复制件或者目录，联合举办展览，共同研究、编辑出版有关史料"⟩⟩
theorem rule_ed81c7c294a7_37 (a b : Evidence) :
    verified check_ed81c7c294a7_37.first a (review check_ed81c7c294a7_37 a b).1 ∧
    verified check_ed81c7c294a7_37.second b (review check_ed81c7c294a7_37 a b).2 :=
  verified_pair check_ed81c7c294a7_37 a b
example : tests check_ed81c7c294a7_37 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第十九条（节选）　民办学校不得采取支付或者变相支付生源组织费的形式组织生源，生源学校不得向民办学校收取或者变相收取生源组织费。
禁令和禁令分句分别核对
-/
def check_22f965fc617c_19 : Rule :=
  ⟨⟨"民办学校", .ban, "采取支付或者变相支付生源组织费的形式组织生源"⟩, ⟨"生源学校", .ban, "向民办学校收取或者变相收取生源组织费"⟩⟩
theorem rule_22f965fc617c_19 (a b : Evidence) :
    verified check_22f965fc617c_19.first a (review check_22f965fc617c_19 a b).1 ∧
    verified check_22f965fc617c_19.second b (review check_22f965fc617c_19 a b).2 :=
  verified_pair check_22f965fc617c_19 a b
example : tests check_22f965fc617c_19 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第三十条（节选）　老旧城区应当推行污水截流、收集措施，对现有合流制排水系统逐步实施雨污分流改造；难以改造的，可以采取截流、调蓄和治理等措施，调蓄池容积按照国家相关技术标准确定。
义务和选项分句分别核对
-/
def check_2c25f6946a96_30 : Rule :=
  ⟨⟨"老旧城区", .duty, "推行污水截流、收集措施，对现有合流制排水系统逐步实施雨污分流改造"⟩, ⟨"难以改造的，", .option, "采取截流、调蓄和治理等措施，调蓄池容积按照国家相关技术标准确定"⟩⟩
theorem rule_2c25f6946a96_30 (a b : Evidence) :
    verified check_2c25f6946a96_30.first a (review check_2c25f6946a96_30 a b).1 ∧
    verified check_2c25f6946a96_30.second b (review check_2c25f6946a96_30 a b).2 :=
  verified_pair check_2c25f6946a96_30 a b
example : tests check_2c25f6946a96_30 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第二十九条（节选）　电梯的维护保养应当由电梯制造单位或者依法取得许可的安装、改造、修理单位进行，电梯维护保养单位不得将电梯日常维护保养业务转包、分包或者变相转包、分包。
义务和禁令分句分别核对
-/
def check_d706d33accc0_29 : Rule :=
  ⟨⟨"电梯的维护保养", .duty, "由电梯制造单位或者依法取得许可的安装、改造、修理单位进行"⟩, ⟨"电梯维护保养单位", .ban, "将电梯日常维护保养业务转包、分包或者变相转包、分包"⟩⟩
theorem rule_d706d33accc0_29 (a b : Evidence) :
    verified check_d706d33accc0_29.first a (review check_d706d33accc0_29 a b).1 ∧
    verified check_d706d33accc0_29.second b (review check_d706d33accc0_29 a b).2 :=
  verified_pair check_d706d33accc0_29 a b
example : tests check_d706d33accc0_29 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第四十八条（节选）　耕地整理、复垦、开发等建设项目应当注重地力建设，建设单位应当根据项目规模，从项目资金中安排一定比例用于地力建设。
义务和义务分句分别核对
-/
def check_cb770fcd9e39_48 : Rule :=
  ⟨⟨"耕地整理、复垦、开发等建设项目", .duty, "注重地力建设"⟩, ⟨"建设单位", .duty, "根据项目规模，从项目资金中安排一定比例用于地力建设"⟩⟩
theorem rule_cb770fcd9e39_48 (a b : Evidence) :
    verified check_cb770fcd9e39_48.first a (review check_cb770fcd9e39_48 a b).1 ∧
    verified check_cb770fcd9e39_48.second b (review check_cb770fcd9e39_48 a b).2 :=
  verified_pair check_cb770fcd9e39_48 a b
example : tests check_cb770fcd9e39_48 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第七条（节选）　航道的开发和建设应当严格按照国家批准的规划执行，各级人民政府应当在航道建设上给予支持。
义务和义务分句分别核对
-/
def check_05babb19b552_7 : Rule :=
  ⟨⟨"航道的开发和建设", .duty, "严格按照国家批准的规划执行"⟩, ⟨"各级人民政府", .duty, "在航道建设上给予支持"⟩⟩
theorem rule_05babb19b552_7 (a b : Evidence) :
    verified check_05babb19b552_7.first a (review check_05babb19b552_7 a b).1 ∧
    verified check_05babb19b552_7.second b (review check_05babb19b552_7 a b).2 :=
  verified_pair check_05babb19b552_7 a b
example : tests check_05babb19b552_7 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第六十二条（节选）　用能产品的生产者、销售者，可以根据自愿原则，按照国家有关节能产品认证的规定，向具有资质的从事节能产品认证的机构提出节能产品认证申请；经认证合格后，取得节能产品认证证书，可以在用能产品或者其包装物上使用节能产品认证标志。
选项和选项分句分别核对
-/
def check_bfb2189f743e_62 : Rule :=
  ⟨⟨"用能产品的生产者、销售者，", .option, "根据自愿原则，按照国家有关节能产品认证的规定，向具有资质的从事节能产品认证的机构提出节能产品认证申请"⟩, ⟨"经认证合格后，取得节能产品认证证书，", .option, "在用能产品或者其包装物上使用节能产品认证标志"⟩⟩
theorem rule_bfb2189f743e_62 (a b : Evidence) :
    verified check_bfb2189f743e_62.first a (review check_bfb2189f743e_62 a b).1 ∧
    verified check_bfb2189f743e_62.second b (review check_bfb2189f743e_62 a b).2 :=
  verified_pair check_bfb2189f743e_62 a b
example : tests check_bfb2189f743e_62 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第四十二条（节选）　县级以上司法行政部门应当组建由法学、心理学、社会工作及相关行业、专业领域专家学者或者具有丰富调解经验的实务工作者组成的调解咨询专家库，相关行业主管部门应当予以配合。
义务和义务分句分别核对
-/
def check_018ffe94b876_42 : Rule :=
  ⟨⟨"县级以上司法行政部门", .duty, "组建由法学、心理学、社会工作及相关行业、专业领域专家学者或者具有丰富调解经验的实务工作者组成的调解咨询专家库"⟩, ⟨"相关行业主管部门", .duty, "予以配合"⟩⟩
theorem rule_018ffe94b876_42 (a b : Evidence) :
    verified check_018ffe94b876_42.first a (review check_018ffe94b876_42 a b).1 ∧
    verified check_018ffe94b876_42.second b (review check_018ffe94b876_42 a b).2 :=
  verified_pair check_018ffe94b876_42 a b
example : tests check_018ffe94b876_42 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第二十三条（节选）　县级以上人民代表大会常务委员会应当加强对重点支出、重大投资项目的监督，可以选择资金量大、影响面广、社会关注度高的专项资金使用情况开展专项监督，听取和审议本级人民政府的有关情况报告。
义务和选项分句分别核对
-/
def check_8cc466d56f62_23 : Rule :=
  ⟨⟨"县级以上人民代表大会常务委员会", .duty, "加强对重点支出、重大投资项目的监督"⟩, ⟨"", .option, "选择资金量大、影响面广、社会关注度高的专项资金使用情况开展专项监督，听取和审议本级人民政府的有关情况报告"⟩⟩
theorem rule_8cc466d56f62_23 (a b : Evidence) :
    verified check_8cc466d56f62_23.first a (review check_8cc466d56f62_23 a b).1 ∧
    verified check_8cc466d56f62_23.second b (review check_8cc466d56f62_23 a b).2 :=
  verified_pair check_8cc466d56f62_23 a b
example : tests check_8cc466d56f62_23 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第四十八条（节选）　县级以上人民代表大会常务委员会可以就审计查出问题整改情况开展专题询问、质询或者组织特定问题调查，并可以根据结果作出相应决议。
选项和选项分句分别核对
-/
def check_8cc466d56f62_48 : Rule :=
  ⟨⟨"县级以上人民代表大会常务委员会", .option, "就审计查出问题整改情况开展专题询问、质询或者组织特定问题调查"⟩, ⟨"并", .option, "根据结果作出相应决议"⟩⟩
theorem rule_8cc466d56f62_48 (a b : Evidence) :
    verified check_8cc466d56f62_48.first a (review check_8cc466d56f62_48 a b).1 ∧
    verified check_8cc466d56f62_48.second b (review check_8cc466d56f62_48 a b).2 :=
  verified_pair check_8cc466d56f62_48 a b
example : tests check_8cc466d56f62_48 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
