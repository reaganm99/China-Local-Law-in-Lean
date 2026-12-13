import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第三条（节选）　乌江流域经济社会发展应当坚持生态优先、绿色发展，共抓大保护、不搞大开发；乌江保护应当坚持统筹协调、科学规划、创新驱动、综合施策、系统治理。
义务和义务分句分别核对
-/
def check_560d0390d2af_3 : Rule :=
  ⟨⟨"乌江流域经济社会发展", .duty, "坚持生态优先、绿色发展，共抓大保护、不搞大开发"⟩, ⟨"乌江保护", .duty, "坚持统筹协调、科学规划、创新驱动、综合施策、系统治理"⟩⟩
theorem rule_560d0390d2af_3 (a b : Evidence) :
    verified check_560d0390d2af_3.first a (review check_560d0390d2af_3 a b).1 ∧
    verified check_560d0390d2af_3.second b (review check_560d0390d2af_3 a b).2 :=
  verified_pair check_560d0390d2af_3 a b
example : tests check_560d0390d2af_3 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第三十三条（节选）　开展专题询问，可以结合审议各项报告进行，可以在分组会议、联组会议或者全体会议上进行。
选项和选项分句分别核对
-/
def check_8e9648ee3ad4_33 : Rule :=
  ⟨⟨"开展专题询问，", .option, "结合审议各项报告进行"⟩, ⟨"", .option, "在分组会议、联组会议或者全体会议上进行"⟩⟩
theorem rule_8e9648ee3ad4_33 (a b : Evidence) :
    verified check_8e9648ee3ad4_33.first a (review check_8e9648ee3ad4_33 a b).1 ∧
    verified check_8e9648ee3ad4_33.second b (review check_8e9648ee3ad4_33 a b).2 :=
  verified_pair check_8e9648ee3ad4_33 a b
example : tests check_8e9648ee3ad4_33 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第三十九条（节选）　对再次答复仍不满意的，经主任会议决定，可以将质询案提请常务委员会会议审议，常务委员会可以作出相应的决议、决定。
选项和选项分句分别核对
-/
def check_8e9648ee3ad4_39 : Rule :=
  ⟨⟨"对再次答复仍不满意的，经主任会议决定，", .option, "将质询案提请常务委员会会议审议"⟩, ⟨"常务委员会", .option, "作出相应的决议、决定"⟩⟩
theorem rule_8e9648ee3ad4_39 (a b : Evidence) :
    verified check_8e9648ee3ad4_39.first a (review check_8e9648ee3ad4_39 a b).1 ∧
    verified check_8e9648ee3ad4_39.second b (review check_8e9648ee3ad4_39 a b).2 :=
  verified_pair check_8e9648ee3ad4_39 a b
example : tests check_8e9648ee3ad4_39 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第二十二条（节选）　列席人员因病或者其他特殊原因不能列席省人民代表大会会议的，会前应当向省人民代表大会常务委员会书面请假并获得批准；会议期间应当向大会秘书处书面请假并获得批准。
义务和义务分句分别核对
-/
def check_98c09cfc92aa_22 : Rule :=
  ⟨⟨"列席人员因病或者其他特殊原因不能列席省人民代表大会会议的，会前", .duty, "向省人民代表大会常务委员会书面请假并获得批准"⟩, ⟨"会议期间", .duty, "向大会秘书处书面请假并获得批准"⟩⟩
theorem rule_98c09cfc92aa_22 (a b : Evidence) :
    verified check_98c09cfc92aa_22.first a (review check_98c09cfc92aa_22 a b).1 ∧
    verified check_98c09cfc92aa_22.second b (review check_98c09cfc92aa_22 a b).2 :=
  verified_pair check_98c09cfc92aa_22 a b
example : tests check_98c09cfc92aa_22 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第八条（节选）　广播、影视、报刊、互联网等媒体，应当采取多种形式，进行民族团结进步宣传报道，各新闻宣传单位应当为全省民族团结进步营造良好舆论氛围。
义务和义务分句分别核对
-/
def check_35fdb7b54d77_8 : Rule :=
  ⟨⟨"广播、影视、报刊、互联网等媒体，", .duty, "采取多种形式，进行民族团结进步宣传报道"⟩, ⟨"各新闻宣传单位", .duty, "为全省民族团结进步营造良好舆论氛围"⟩⟩
theorem rule_35fdb7b54d77_8 (a b : Evidence) :
    verified check_35fdb7b54d77_8.first a (review check_35fdb7b54d77_8 a b).1 ∧
    verified check_35fdb7b54d77_8.second b (review check_35fdb7b54d77_8 a b).2 :=
  verified_pair check_35fdb7b54d77_8 a b
example : tests check_35fdb7b54d77_8 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第二十七条（节选）　根据服务范围内常住人口数量，市州公共图书馆入藏纸质文献信息年人均应当不低于0.01册（件）；县（市、区）公共图书馆入藏纸质文献信息年人均应当不低于0.06册（件）。
义务和义务分句分别核对
-/
def check_3b1abaed1961_27 : Rule :=
  ⟨⟨"根据服务范围内常住人口数量，市州公共图书馆入藏纸质文献信息年人均", .duty, "不低于0.01册（件）"⟩, ⟨"县（市、区）公共图书馆入藏纸质文献信息年人均", .duty, "不低于0.06册（件）"⟩⟩
theorem rule_3b1abaed1961_27 (a b : Evidence) :
    verified check_3b1abaed1961_27.first a (review check_3b1abaed1961_27 a b).1 ∧
    verified check_3b1abaed1961_27.second b (review check_3b1abaed1961_27 a b).2 :=
  verified_pair check_3b1abaed1961_27 a b
example : tests check_3b1abaed1961_27 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第六十七条（节选）　有关专门委员会和法制工作机构可以对报送备案的规章进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_3f94a88eb82f_67 : Rule :=
  ⟨⟨"有关专门委员会和法制工作机构", .option, "对报送备案的规章进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_3f94a88eb82f_67 (a b : Evidence) :
    verified check_3f94a88eb82f_67.first a (review check_3f94a88eb82f_67 a b).1 ∧
    verified check_3f94a88eb82f_67.second b (review check_3f94a88eb82f_67 a b).2 :=
  verified_pair check_3f94a88eb82f_67 a b
example : tests check_3f94a88eb82f_67 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第六十八条（节选）　有关专门委员会和法制工作机构对省人民政府和市、州人民政府制定的规章进行审查，认为其与宪法、法律、行政法规、本省地方性法规相抵触，或者存在合法性问题的，可以向制定机关提出书面审查意见；也可以由法制委员会与有关专门委员会、法制工作机构召开联合审查会议，要求制定机关到会说明情况，再向制定机关提出书面审查意见。
选项和选项分句分别核对
-/
def check_3f94a88eb82f_68 : Rule :=
  ⟨⟨"有关专门委员会和法制工作机构对省人民政府和市、州人民政府制定的规章进行审查，认为其与宪法、法律、行政法规、本省地方性法规相抵触，或者存在合法性问题的，", .option, "向制定机关提出书面审查意见"⟩, ⟨"也", .option, "由法制委员会与有关专门委员会、法制工作机构召开联合审查会议，要求制定机关到会说明情况，再向制定机关提出书面审查意见"⟩⟩
theorem rule_3f94a88eb82f_68 (a b : Evidence) :
    verified check_3f94a88eb82f_68.first a (review check_3f94a88eb82f_68 a b).1 ∧
    verified check_3f94a88eb82f_68.second b (review check_3f94a88eb82f_68 a b).2 :=
  verified_pair check_3f94a88eb82f_68 a b
example : tests check_3f94a88eb82f_68 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第三十九条（节选）　城市新区开发和旧城改造应当按照城市环境卫生设施规划配套建设公厕、垃圾转运站及其他环境卫生设施，应当与建设项目同时设计、同时施工、同时验收后投入使用，所需建设经费列入建设项目工程概算。
义务和义务分句分别核对
-/
def check_6e072db017af_39 : Rule :=
  ⟨⟨"城市新区开发和旧城改造", .duty, "按照城市环境卫生设施规划配套建设公厕、垃圾转运站及其他环境卫生设施"⟩, ⟨"", .duty, "与建设项目同时设计、同时施工、同时验收后投入使用，所需建设经费列入建设项目工程概算"⟩⟩
theorem rule_6e072db017af_39 (a b : Evidence) :
    verified check_6e072db017af_39.first a (review check_6e072db017af_39 a b).1 ∧
    verified check_6e072db017af_39.second b (review check_6e072db017af_39 a b).2 :=
  verified_pair check_6e072db017af_39 a b
example : tests check_6e072db017af_39 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第八十一条（节选）　村民会议、村民代表会议、村务监督委员会和村民有权对本村扶贫项目资金使用情况及使用效益进行监督，有关部门和单位应当创造便利条件。
权利和义务分句分别核对
-/
def check_fbfe4831ebdb_81 : Rule :=
  ⟨⟨"村民会议、村民代表会议、村务监督委员会和村民", .right, "对本村扶贫项目资金使用情况及使用效益进行监督"⟩, ⟨"有关部门和单位", .duty, "创造便利条件"⟩⟩
theorem rule_fbfe4831ebdb_81 (a b : Evidence) :
    verified check_fbfe4831ebdb_81.first a (review check_fbfe4831ebdb_81 a b).1 ∧
    verified check_fbfe4831ebdb_81.second b (review check_fbfe4831ebdb_81 a b).2 :=
  verified_pair check_fbfe4831ebdb_81 a b
example : tests check_fbfe4831ebdb_81 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第三十六条（节选）　保护经费可以通过政府投入、社会捐赠等多种渠道筹集，实行专款专用，严格管理，不得挪作他用。
选项和禁令分句分别核对
-/
def check_f0a9db752601_36 : Rule :=
  ⟨⟨"保护经费", .option, "通过政府投入、社会捐赠等多种渠道筹集，实行专款专用，严格管理"⟩, ⟨"", .ban, "挪作他用"⟩⟩
theorem rule_f0a9db752601_36 (a b : Evidence) :
    verified check_f0a9db752601_36.first a (review check_f0a9db752601_36 a b).1 ∧
    verified check_f0a9db752601_36.second b (review check_f0a9db752601_36 a b).2 :=
  verified_pair check_f0a9db752601_36 a b
example : tests check_f0a9db752601_36 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第二十七条（节选）　宗教活动场所和宗教建筑及其设施、物品属于文物的，应当按照文物保护的法律、法规予以保护和管理，主管文物工作的部门应当给予指导和支持。
义务和义务分句分别核对
-/
def check_5ca8e990f689_27 : Rule :=
  ⟨⟨"宗教活动场所和宗教建筑及其设施、物品属于文物的，", .duty, "按照文物保护的法律、法规予以保护和管理"⟩, ⟨"主管文物工作的部门", .duty, "给予指导和支持"⟩⟩
theorem rule_5ca8e990f689_27 (a b : Evidence) :
    verified check_5ca8e990f689_27.first a (review check_5ca8e990f689_27 a b).1 ∧
    verified check_5ca8e990f689_27.second b (review check_5ca8e990f689_27 a b).2 :=
  verified_pair check_5ca8e990f689_27 a b
example : tests check_5ca8e990f689_27 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第三十三条（节选）　宗教教职人员应邀到教务活动区域外主持宗教活动，跨县（市、区）的，活动举办地宗教团体或者宗教活动场所应当征求活动所在地县级人民政府宗教事务部门的意见；跨市、州的，活动举办地宗教团体或者宗教活动场所应当征求活动所在地市、州人民政府宗教事务部门的意见。
义务和义务分句分别核对
-/
def check_5ca8e990f689_33 : Rule :=
  ⟨⟨"宗教教职人员应邀到教务活动区域外主持宗教活动，跨县（市、区）的，活动举办地宗教团体或者宗教活动场所", .duty, "征求活动所在地县级人民政府宗教事务部门的意见"⟩, ⟨"跨市、州的，活动举办地宗教团体或者宗教活动场所", .duty, "征求活动所在地市、州人民政府宗教事务部门的意见"⟩⟩
theorem rule_5ca8e990f689_33 (a b : Evidence) :
    verified check_5ca8e990f689_33.first a (review check_5ca8e990f689_33 a b).1 ∧
    verified check_5ca8e990f689_33.second b (review check_5ca8e990f689_33 a b).2 :=
  verified_pair check_5ca8e990f689_33 a b
example : tests check_5ca8e990f689_33 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第四十七条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益。
义务和禁令分句分别核对
-/
def check_e614d2d8eabb_47 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益"⟩⟩
theorem rule_e614d2d8eabb_47 (a b : Evidence) :
    verified check_e614d2d8eabb_47.first a (review check_e614d2d8eabb_47 a b).1 ∧
    verified check_e614d2d8eabb_47.second b (review check_e614d2d8eabb_47 a b).2 :=
  verified_pair check_e614d2d8eabb_47 a b
example : tests check_e614d2d8eabb_47 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第二十九条（节选）　工会有权对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查，有关单位应当予以协助。
权利和义务分句分别核对
-/
def check_43176c0f8570_29 : Rule :=
  ⟨⟨"工会", .right, "对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查"⟩, ⟨"有关单位", .duty, "予以协助"⟩⟩
theorem rule_43176c0f8570_29 (a b : Evidence) :
    verified check_43176c0f8570_29.first a (review check_43176c0f8570_29 a b).1 ∧
    verified check_43176c0f8570_29.second b (review check_43176c0f8570_29 a b).2 :=
  verified_pair check_43176c0f8570_29 a b
example : tests check_43176c0f8570_29 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第十二条（节选）　广播电台、电视台必须由广播电视行政管理部门开办，其他单位和个人不得设立或者经营。
义务和禁令分句分别核对
-/
def check_375899f30040_12 : Rule :=
  ⟨⟨"广播电台、电视台", .duty, "由广播电视行政管理部门开办"⟩, ⟨"其他单位和个人", .ban, "设立或者经营"⟩⟩
theorem rule_375899f30040_12 (a b : Evidence) :
    verified check_375899f30040_12.first a (review check_375899f30040_12 a b).1 ∧
    verified check_375899f30040_12.second b (review check_375899f30040_12 a b).2 :=
  verified_pair check_375899f30040_12 a b
example : tests check_375899f30040_12 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第五十三条（节选）　发包人应当向承包人提交工程款支付担保，承包人应当向发包人提交履约担保。
义务和义务分句分别核对
-/
def check_314e16b7b217_53 : Rule :=
  ⟨⟨"发包人", .duty, "向承包人提交工程款支付担保"⟩, ⟨"承包人", .duty, "向发包人提交履约担保"⟩⟩
theorem rule_314e16b7b217_53 (a b : Evidence) :
    verified check_314e16b7b217_53.first a (review check_314e16b7b217_53 a b).1 ∧
    verified check_314e16b7b217_53.second b (review check_314e16b7b217_53 a b).2 :=
  verified_pair check_314e16b7b217_53 a b
example : tests check_314e16b7b217_53 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第十八条（节选）　编制依法必须进行招标的项目的资格预审文件和招标文件，应当使用国务院发展改革部门会同有关行政监督部门制定的标准文本。
义务和义务分句分别核对
-/
def check_f3c80488bb5b_18 : Rule :=
  ⟨⟨"编制依法", .duty, "进行招标的项目的资格预审文件和招标文件"⟩, ⟨"", .duty, "使用国务院发展改革部门会同有关行政监督部门制定的标准文本"⟩⟩
theorem rule_f3c80488bb5b_18 (a b : Evidence) :
    verified check_f3c80488bb5b_18.first a (review check_f3c80488bb5b_18 a b).1 ∧
    verified check_f3c80488bb5b_18.second b (review check_f3c80488bb5b_18 a b).2 :=
  verified_pair check_f3c80488bb5b_18 a b
example : tests check_f3c80488bb5b_18 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第八条（节选）　国家依法保护种质资源，任何单位和个人不得侵占和破坏种质资源；禁止采集或者采伐国家重点保护的天然林木种质资源。
禁令和禁令分句分别核对
-/
def check_bf9b91065aed_8 : Rule :=
  ⟨⟨"国家依法保护种质资源，任何单位和个人", .ban, "侵占和破坏种质资源"⟩, ⟨"", .ban, "采集或者采伐国家重点保护的天然林木种质资源"⟩⟩
theorem rule_bf9b91065aed_8 (a b : Evidence) :
    verified check_bf9b91065aed_8.first a (review check_bf9b91065aed_8 a b).1 ∧
    verified check_bf9b91065aed_8.second b (review check_bf9b91065aed_8 a b).2 :=
  verified_pair check_bf9b91065aed_8 a b
example : tests check_bf9b91065aed_8 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第十二条（节选）　在殡仪活动中，不得妨害公共秩序、危害公共安全、污染及破坏环境、侵害他人合法权益，禁止从事封建迷信活动。
禁令和禁令分句分别核对
-/
def check_d2ece5196b79_12 : Rule :=
  ⟨⟨"在殡仪活动中，", .ban, "妨害公共秩序、危害公共安全、污染及破坏环境、侵害他人合法权益"⟩, ⟨"", .ban, "从事封建迷信活动"⟩⟩
theorem rule_d2ece5196b79_12 (a b : Evidence) :
    verified check_d2ece5196b79_12.first a (review check_d2ece5196b79_12 a b).1 ∧
    verified check_d2ece5196b79_12.second b (review check_d2ece5196b79_12 a b).2 :=
  verified_pair check_d2ece5196b79_12 a b
example : tests check_d2ece5196b79_12 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第三十条（节选）　禁止非管理人员操作河道上的涵闸闸门，禁止任何组织和个人干扰河道管理单位的正常工作。
禁令和禁令分句分别核对
-/
def check_e26f067e61cc_30 : Rule :=
  ⟨⟨"", .ban, "非管理人员操作河道上的涵闸闸门"⟩, ⟨"", .ban, "任何组织和个人干扰河道管理单位的正常工作"⟩⟩
theorem rule_e26f067e61cc_30 (a b : Evidence) :
    verified check_e26f067e61cc_30.first a (review check_e26f067e61cc_30 a b).1 ∧
    verified check_e26f067e61cc_30.second b (review check_e26f067e61cc_30 a b).2 :=
  verified_pair check_e26f067e61cc_30 a b
example : tests check_e26f067e61cc_30 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第十一条（节选）　科研单位和大专院校的科研机构每年应当从经营收支结余中提取百分之十以上的资金建立科技成果转化基金；可以通过科技贷款、科学技术创收、社会捐赠、引进国内外资金等多种形式，筹集科技资金，用于研究、开发、成果转化、高新技术产业化和科技服务。
义务和选项分句分别核对
-/
def check_4f9d5559754f_11 : Rule :=
  ⟨⟨"科研单位和大专院校的科研机构每年", .duty, "从经营收支结余中提取百分之十以上的资金建立科技成果转化基金"⟩, ⟨"", .option, "通过科技贷款、科学技术创收、社会捐赠、引进国内外资金等多种形式，筹集科技资金，用于研究、开发、成果转化、高新技术产业化和科技服务"⟩⟩
theorem rule_4f9d5559754f_11 (a b : Evidence) :
    verified check_4f9d5559754f_11.first a (review check_4f9d5559754f_11 a b).1 ∧
    verified check_4f9d5559754f_11.second b (review check_4f9d5559754f_11 a b).2 :=
  verified_pair check_4f9d5559754f_11 a b
example : tests check_4f9d5559754f_11 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第十一条（节选）　利用财政性资金设立的科学技术研究开发机构、高等学校科技成果转化收益的单位留存部分，可以用于技术转移机构的能力建设，按照国家和省科技成果转化有关规定，可以对在科技成果转化服务中做出重要贡献的人员给予奖励。
选项和选项分句分别核对
-/
def check_48c96caf5639_11 : Rule :=
  ⟨⟨"利用财政性资金设立的科学技术研究开发机构、高等学校科技成果转化收益的单位留存部分，", .option, "用于技术转移机构的能力建设，按照国家和省科技成果转化有关规定"⟩, ⟨"", .option, "对在科技成果转化服务中做出重要贡献的人员给予奖励"⟩⟩
theorem rule_48c96caf5639_11 (a b : Evidence) :
    verified check_48c96caf5639_11.first a (review check_48c96caf5639_11 a b).1 ∧
    verified check_48c96caf5639_11.second b (review check_48c96caf5639_11 a b).2 :=
  verified_pair check_48c96caf5639_11 a b
example : tests check_48c96caf5639_11 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第十三条（节选）　街道人大工委可以就本街道重大问题和人民群众普遍关心的热点难点问题召开有人大代表、居民代表及社会有关方面人士参加的会议，了解情况、听取意见并及时向有关单位反映，有关单位应当将研究处理情况向街道人大工委反馈。
选项和义务分句分别核对
-/
def check_50b3d0a9dc2a_13 : Rule :=
  ⟨⟨"街道人大工委", .option, "就本街道重大问题和人民群众普遍关心的热点难点问题召开有人大代表、居民代表及社会有关方面人士参加的会议，了解情况、听取意见并及时向有关单位反映"⟩, ⟨"有关单位", .duty, "将研究处理情况向街道人大工委反馈"⟩⟩
theorem rule_50b3d0a9dc2a_13 (a b : Evidence) :
    verified check_50b3d0a9dc2a_13.first a (review check_50b3d0a9dc2a_13 a b).1 ∧
    verified check_50b3d0a9dc2a_13.second b (review check_50b3d0a9dc2a_13 a b).2 :=
  verified_pair check_50b3d0a9dc2a_13 a b
example : tests check_50b3d0a9dc2a_13 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第四条（节选）　赤水河流域酱香型白酒生产发展应当坚持生态优先、绿色发展，共抓大保护、不搞大开发；赤水河流域酱香型白酒生产环境保护应当坚持统筹协调、科学规划、系统治理，促进酱香型白酒生产资源的合理利用。
义务和义务分句分别核对
-/
def check_8d2333d41077_4 : Rule :=
  ⟨⟨"赤水河流域酱香型白酒生产发展", .duty, "坚持生态优先、绿色发展，共抓大保护、不搞大开发"⟩, ⟨"赤水河流域酱香型白酒生产环境保护", .duty, "坚持统筹协调、科学规划、系统治理，促进酱香型白酒生产资源的合理利用"⟩⟩
theorem rule_8d2333d41077_4 (a b : Evidence) :
    verified check_8d2333d41077_4.first a (review check_8d2333d41077_4 a b).1 ∧
    verified check_8d2333d41077_4.second b (review check_8d2333d41077_4 a b).2 :=
  verified_pair check_8d2333d41077_4 a b
example : tests check_8d2333d41077_4 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第三十六条（节选）　防汛抗洪和救灾资金、物资，必须专款（物）专用，任何单位和个人不得截留、挤占、挪用。
义务和禁令分句分别核对
-/
def check_a817a50ad380_36 : Rule :=
  ⟨⟨"防汛抗洪和救灾资金、物资，", .duty, "专款（物）专用"⟩, ⟨"任何单位和个人", .ban, "截留、挤占、挪用"⟩⟩
theorem rule_a817a50ad380_36 (a b : Evidence) :
    verified check_a817a50ad380_36.first a (review check_a817a50ad380_36 a b).1 ∧
    verified check_a817a50ad380_36.second b (review check_a817a50ad380_36 a b).2 :=
  verified_pair check_a817a50ad380_36 a b
example : tests check_a817a50ad380_36 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第十八条（节选）　在预算草案初审过程中，县级以上人民代表大会财政经济委员会、常务委员会预算审查监督有关工作机构可以就本级预算草案及部门预算编制情况提出询问、组织调研，开展部门预算草案重点审查等，有关部门应当予以配合。
选项和义务分句分别核对
-/
def check_143ab9313683_18 : Rule :=
  ⟨⟨"在预算草案初审过程中，县级以上人民代表大会财政经济委员会、常务委员会预算审查监督有关工作机构", .option, "就本级预算草案及部门预算编制情况提出询问、组织调研，开展部门预算草案重点审查等"⟩, ⟨"有关部门", .duty, "予以配合"⟩⟩
theorem rule_143ab9313683_18 (a b : Evidence) :
    verified check_143ab9313683_18.first a (review check_143ab9313683_18 a b).1 ∧
    verified check_143ab9313683_18.second b (review check_143ab9313683_18 a b).2 :=
  verified_pair check_143ab9313683_18 a b
example : tests check_143ab9313683_18 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第二十五条（节选）　县级以上人民代表大会财政经济委员会、常务委员会预算审查监督有关工作机构可以采取听取汇报、专题调研、查阅或者调阅有关资料、询问等方式，加强对本级预算执行和部门预算执行情况的监督，有关政府部门和单位应当予以配合。
选项和义务分句分别核对
-/
def check_143ab9313683_25 : Rule :=
  ⟨⟨"县级以上人民代表大会财政经济委员会、常务委员会预算审查监督有关工作机构", .option, "采取听取汇报、专题调研、查阅或者调阅有关资料、询问等方式，加强对本级预算执行和部门预算执行情况的监督"⟩, ⟨"有关政府部门和单位", .duty, "予以配合"⟩⟩
theorem rule_143ab9313683_25 (a b : Evidence) :
    verified check_143ab9313683_25.first a (review check_143ab9313683_25 a b).1 ∧
    verified check_143ab9313683_25.second b (review check_143ab9313683_25 a b).2 :=
  verified_pair check_143ab9313683_25 a b
example : tests check_143ab9313683_25 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement
