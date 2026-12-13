import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第三十六条（节选）　本条例所称承德避暑山庄周围寺庙，是指环列在避暑山庄周围的清代寺庙群，包括溥仁寺、溥善寺（遗址）、普乐寺、安远庙、普宁寺、普佑寺、广缘寺、须弥福寿之庙、普陀宗乘之庙、广安寺（遗址）、罗汉堂（遗址）和殊像寺。
释义及其明列示例核对
-/
def check_110a8015eabd_36 : Rule :=
  ⟨"承德避暑山庄周围寺庙", "环列在避暑山庄周围", "清代寺庙群", some "溥仁寺、溥善寺（遗址）、普乐寺、安远庙、普宁寺、普佑寺、广缘寺、须弥福寿之庙、普陀宗乘之庙、广安寺（遗址）、罗汉堂（遗址）和殊像寺"⟩
theorem rule_110a8015eabd_36 (e : Evidence) :
    positive (review check_110a8015eabd_36 e) ↔ confirmed check_110a8015eabd_36 e :=
  positive_iff check_110a8015eabd_36 e
example : tests check_110a8015eabd_36 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第三条（节选）　本条例所称散装水泥，是指不用包装，直接通过专用设备出厂、运输、储存和使用的水泥。
术语与末尾属类同一对象核对
-/
def check_9a942f8bab6c_3 : Rule :=
  ⟨"散装水泥", "不用包装，直接通过专用设备出厂、运输、储存和使用", "水泥", none⟩
theorem rule_9a942f8bab6c_3 (e : Evidence) :
    positive (review check_9a942f8bab6c_3 e) ↔ confirmed check_9a942f8bab6c_3 e :=
  positive_iff check_9a942f8bab6c_3 e
example : tests check_9a942f8bab6c_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第三条（节选）　本条例所称科技成果，是指通过科学研究与技术开发所产生的具有实用价值的成果。
术语与末尾属类同一对象核对
-/
def check_71bf86719977_3 : Rule :=
  ⟨"科技成果", "通过科学研究与技术开发所产生的具有实用价值", "成果", none⟩
theorem rule_71bf86719977_3 (e : Evidence) :
    positive (review check_71bf86719977_3 e) ↔ confirmed check_71bf86719977_3 e :=
  positive_iff check_71bf86719977_3 e
example : tests check_71bf86719977_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河北省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
原文节选
第二条（节选）　本条例所称国家工作人员是指在本省的各级权力机关、行政机关、司法机关、社会团体、公用制企业事业单位的工作人员，以及其他依法从事公务的人员。
术语与末尾属类同一对象核对
-/
def check_d731baccf2d4_2 : Rule :=
  ⟨"国家工作人员", "在本省的各级权力机关、行政机关、司法机关、社会团体、公用制企业事业单位的工作人员，以及其他依法从事公务", "人员", none⟩
theorem rule_d731baccf2d4_2 (e : Evidence) :
    positive (review check_d731baccf2d4_2 e) ↔ confirmed check_d731baccf2d4_2 e :=
  positive_iff check_d731baccf2d4_2 e
example : tests check_d731baccf2d4_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第六十一条（节选）　（一）网络，是指由计算机或者其他信息终端以及相关设备组成的按照一定的规则和程序对信息进行收集、存储、传输、交换、处理的系统。
分项释义同一对象核对
-/
def check_c9b994ca9f88_61 : Rule :=
  ⟨"网络", "由计算机或者其他信息终端以及相关设备组成的按照一定的规则和程序对信息进行收集、存储、传输、交换、处理", "系统", none⟩
theorem rule_c9b994ca9f88_61 (e : Evidence) :
    positive (review check_c9b994ca9f88_61 e) ↔ confirmed check_c9b994ca9f88_61 e :=
  positive_iff check_c9b994ca9f88_61 e
example : tests check_c9b994ca9f88_61 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第四十九条（节选）　本条例所称农村土地，是指农民集体所有和国家所有依法由农民集体使用的耕地、林地、草地，以及其他依法用于农业的土地。
术语与末尾属类同一对象核对
-/
def check_178af47c225c_49 : Rule :=
  ⟨"农村土地", "农民集体所有和国家所有依法由农民集体使用的耕地、林地、草地，以及其他依法用于农业", "土地", none⟩
theorem rule_178af47c225c_49 (e : Evidence) :
    positive (review check_178af47c225c_49 e) ↔ confirmed check_178af47c225c_49 e :=
  positive_iff check_178af47c225c_49 e
example : tests check_178af47c225c_49 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第二条（节选）　本条例所称农民工，是指户籍在农村、有工资性收入的劳动者。
术语与末尾属类同一对象核对
-/
def check_452f45bcf5e9_2 : Rule :=
  ⟨"农民工", "户籍在农村、有工资性收入", "劳动者", none⟩
theorem rule_452f45bcf5e9_2 (e : Evidence) :
    positive (review check_452f45bcf5e9_2 e) ↔ confirmed check_452f45bcf5e9_2 e :=
  positive_iff check_452f45bcf5e9_2 e
example : tests check_452f45bcf5e9_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第四十七条（节选）　南水北调中线总干渠分水口门，是指在南水北调中线工程总干渠设置的向工程沿线分水的设施。
术语与末尾属类同一对象核对
-/
def check_2d3df403292f_47 : Rule :=
  ⟨"南水北调中线总干渠分水口门", "在南水北调中线工程总干渠设置的向工程沿线分水", "设施", none⟩
theorem rule_2d3df403292f_47 (e : Evidence) :
    positive (review check_2d3df403292f_47 e) ↔ confirmed check_2d3df403292f_47 e :=
  positive_iff check_2d3df403292f_47 e
example : tests check_2d3df403292f_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第三条（节选）　本实施细则所称县乡两级人民代表大会是指不设区的市、市辖区、县、自治县、乡、民族乡、镇的人民代表大会。
术语与末尾属类同一对象核对
-/
def check_8cc259167bfe_3 : Rule :=
  ⟨"县乡两级人民代表大会", "不设区的市、市辖区、县、自治县、乡、民族乡、镇", "人民代表大会", none⟩
theorem rule_8cc259167bfe_3 (e : Evidence) :
    positive (review check_8cc259167bfe_3 e) ↔ confirmed check_8cc259167bfe_3 e :=
  positive_iff check_8cc259167bfe_3 e
example : tests check_8cc259167bfe_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第二条（节选）　本条例所称规范性文件，是指本行政区域内各级人民代表大会、人民代表大会常务委员会、人民政府、监察委员会、人民法院、人民检察院、地方性法规授权的组织（以下称制定机关）依照法定权限和程序制定的涉及公民、法人和其他组织权利、义务，具有普遍约束力，在一定时期内反复适用的文件。
术语与末尾属类同一对象核对
-/
def check_947ea75fd192_2 : Rule :=
  ⟨"规范性文件", "本行政区域内各级人民代表大会、人民代表大会常务委员会、人民政府、监察委员会、人民法院、人民检察院、地方性法规授权的组织（以下称制定机关）依照法定权限和程序制定的涉及公民、法人和其他组织权利、义务，具有普遍约束力，在一定时期内反复适用", "文件", none⟩
theorem rule_947ea75fd192_2 (e : Evidence) :
    positive (review check_947ea75fd192_2 e) ↔ confirmed check_947ea75fd192_2 e :=
  positive_iff check_947ea75fd192_2 e
example : tests check_947ea75fd192_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第三条（节选）　本条例所称居家养老服务，是指在政府主导下，以家庭为基础，以社区（村）为依托，以社会保障制度为支撑，由政府提供基本公共服务，企业事业单位、社会组织提供专业化服务，居（村）民委员会和志愿者提供公益互助服务，满足居住在家老年人社会化服务需求的养老服务模式。
术语与末尾属类同一对象核对
-/
def check_4a5cec0e75f6_3 : Rule :=
  ⟨"居家养老服务", "在政府主导下，以家庭为基础，以社区（村）为依托，以社会保障制度为支撑，由政府提供基本公共服务，企业事业单位、社会组织提供专业化服务，居（村）民委员会和志愿者提供公益互助服务，满足居住在家老年人社会化服务需求", "养老服务模式", none⟩
theorem rule_4a5cec0e75f6_3 (e : Evidence) :
    positive (review check_4a5cec0e75f6_3 e) ↔ confirmed check_4a5cec0e75f6_3 e :=
  positive_iff check_4a5cec0e75f6_3 e
example : tests check_4a5cec0e75f6_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第四十三条（节选）　（二）气象数据，是指以电子或者其他方式对地球系统各圈层气象及相关信息的记录。
分项释义同一对象核对
-/
def check_e597296f2b7a_43 : Rule :=
  ⟨"气象数据", "以电子或者其他方式对地球系统各圈层气象及相关信息", "记录", none⟩
theorem rule_e597296f2b7a_43 (e : Evidence) :
    positive (review check_e597296f2b7a_43 e) ↔ confirmed check_e597296f2b7a_43 e :=
  positive_iff check_e597296f2b7a_43 e
example : tests check_e597296f2b7a_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第三十三条（节选）　（一）船籍港，是指船舶办理所有权登记的港口；
分项释义同一对象核对
-/
def check_5fe9abf6c46b_33 : Rule :=
  ⟨"船籍港", "船舶办理所有权登记", "港口", none⟩
theorem rule_5fe9abf6c46b_33 (e : Evidence) :
    positive (review check_5fe9abf6c46b_33 e) ↔ confirmed check_5fe9abf6c46b_33 e :=
  positive_iff check_5fe9abf6c46b_33 e
example : tests check_5fe9abf6c46b_33 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第四条（节选）　本条例所称重点建设项目稽察，是指稽察特派员依照有关法律、法规、规章和其他有关规定，对项目建设的全过程或者主要环节、主要方面进行的监督检查。
术语与末尾属类同一对象核对
-/
def check_a0af615bae36_4 : Rule :=
  ⟨"重点建设项目稽察", "稽察特派员依照有关法律、法规、规章和其他有关规定，对项目建设的全过程或者主要环节、主要方面进行", "监督检查", none⟩
theorem rule_a0af615bae36_4 (e : Evidence) :
    positive (review check_a0af615bae36_4 e) ↔ confirmed check_a0af615bae36_4 e :=
  positive_iff check_a0af615bae36_4 e
example : tests check_a0af615bae36_4 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第二条（节选）　碘缺乏危害，是指由于环境缺碘、公民摄碘不足所引起的地方性甲状腺肿、地方性克汀病和对儿童智力发育的潜在性损伤。
术语与末尾属类同一对象核对
-/
def check_47ccbc2a936c_2 : Rule :=
  ⟨"碘缺乏危害", "由于环境缺碘、公民摄碘不足所引起的地方性甲状腺肿、地方性克汀病和对儿童智力发育", "潜在性损伤", none⟩
theorem rule_47ccbc2a936c_2 (e : Evidence) :
    positive (review check_47ccbc2a936c_2 e) ↔ confirmed check_47ccbc2a936c_2 e :=
  positive_iff check_47ccbc2a936c_2 e
example : tests check_47ccbc2a936c_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
