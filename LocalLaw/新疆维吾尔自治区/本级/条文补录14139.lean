import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第十一条（节选）　地区人大工作委员会，指导本地区的直接选举工作。
术语与末尾属类同一对象核对
-/
def check_2661f2031802_11 : Rule :=
  ⟨"地区人大工作委员会", "导本地区", "直接选举工作", none⟩
theorem rule_2661f2031802_11 (e : Evidence) :
    positive (review check_2661f2031802_11 e) ↔ confirmed check_2661f2031802_11 e :=
  positive_iff check_2661f2031802_11 e
example : tests check_2661f2031802_11 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第三条（节选）　本条例所称规范性文件，是指自治区各级人民代表大会及其常务委员会、人民政府、监察委员会、人民法院、人民检察院（以下统称制定机关）依照法定权限和程序制定，并公开发布的涉及本行政区域内公民、法人和其他组织权利、义务，具有普遍约束力，在一定期限内反复适用的文件。
术语与末尾属类同一对象核对
-/
def check_b10fe4d451d5_3 : Rule :=
  ⟨"规范性文件", "自治区各级人民代表大会及其常务委员会、人民政府、监察委员会、人民法院、人民检察院（以下统称制定机关）依照法定权限和程序制定，并公开发布的涉及本行政区域内公民、法人和其他组织权利、义务，具有普遍约束力，在一定期限内反复适用", "文件", none⟩
theorem rule_b10fe4d451d5_3 (e : Evidence) :
    positive (review check_b10fe4d451d5_3 e) ↔ confirmed check_b10fe4d451d5_3 e :=
  positive_iff check_b10fe4d451d5_3 e
example : tests check_b10fe4d451d5_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第四十七条（节选）　（一）供热，是指供热单位依靠稳定热源，通过管网及其他设施向热用户有偿提供生产和生活用热的集中供热行为；
分项释义同一对象核对
-/
def check_ce80f8961a30_47 : Rule :=
  ⟨"供热", "供热单位依靠稳定热源，通过管网及其他设施向热用户有偿提供生产和生活用热", "集中供热行为", none⟩
theorem rule_ce80f8961a30_47 (e : Evidence) :
    positive (review check_ce80f8961a30_47 e) ↔ confirmed check_ce80f8961a30_47 e :=
  positive_iff check_ce80f8961a30_47 e
example : tests check_ce80f8961a30_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第四十六条（节选）　（二）装修垃圾，是指装饰装修房屋过程中产生的垃圾；
分项释义同一对象核对
-/
def check_75d4392dc205_46 : Rule :=
  ⟨"装修垃圾", "装饰装修房屋过程中产生", "垃圾", none⟩
theorem rule_75d4392dc205_46 (e : Evidence) :
    positive (review check_75d4392dc205_46 e) ↔ confirmed check_75d4392dc205_46 e :=
  positive_iff check_75d4392dc205_46 e
example : tests check_75d4392dc205_46 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第六十三条（节选）　（二）数据要素，是指能直接投入到生产和服务过程中的数据，用于创造经济或者社会价值的新型生产要素。
分项释义同一对象核对
-/
def check_2f1dadf24251_63 : Rule :=
  ⟨"数据要素", "能直接投入到生产和服务过程中的数据，用于创造经济或者社会价值", "新型生产要素", none⟩
theorem rule_2f1dadf24251_63 (e : Evidence) :
    positive (review check_2f1dadf24251_63 e) ↔ confirmed check_2f1dadf24251_63 e :=
  positive_iff check_2f1dadf24251_63 e
example : tests check_2f1dadf24251_63 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第四十三条（节选）　（一）气候资源探测，是指以利用气象仪器仪表等观测设施、设备对气候资源相关的气象要素和现象等进行系统观察、测量和推算的活动。
分项释义同一对象核对
-/
def check_23e9330b4222_43 : Rule :=
  ⟨"气候资源探测", "以利用气象仪器仪表等观测设施、设备对气候资源相关的气象要素和现象等进行系统观察、测量和推算", "活动", none⟩
theorem rule_23e9330b4222_43 (e : Evidence) :
    positive (review check_23e9330b4222_43 e) ↔ confirmed check_23e9330b4222_43 e :=
  positive_iff check_23e9330b4222_43 e
example : tests check_23e9330b4222_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第二条（节选）　本条例所称气象灾害，是指暴雨、暴雪、风吹雪、大风、沙尘暴、寒潮、干旱、低温、高温、雷电、冰雹、霜冻、道路结冰和大雾等造成的灾害。
术语与末尾属类同一对象核对
-/
def check_be94c747ad50_2 : Rule :=
  ⟨"气象灾害", "暴雨、暴雪、风吹雪、大风、沙尘暴、寒潮、干旱、低温、高温、雷电、冰雹、霜冻、道路结冰和大雾等造成", "灾害", none⟩
theorem rule_be94c747ad50_2 (e : Evidence) :
    positive (review check_be94c747ad50_2 e) ↔ confirmed check_be94c747ad50_2 e :=
  positive_iff check_be94c747ad50_2 e
example : tests check_be94c747ad50_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第二十七条（节选）　价格认定基准日，是指涉案财物的状况及其价格所对应的时间。
术语与末尾属类同一对象核对
-/
def check_597bb242d9a8_27 : Rule :=
  ⟨"价格认定基准日", "涉案财物的状况及其价格所对应", "时间", none⟩
theorem rule_597bb242d9a8_27 (e : Evidence) :
    positive (review check_597bb242d9a8_27 e) ↔ confirmed check_597bb242d9a8_27 e :=
  positive_iff check_597bb242d9a8_27 e
example : tests check_597bb242d9a8_27 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第二条（节选）　本条例所称社会科学普及，是指采取公众易于认知、理解、接受、参与的方式和途径，普及社会科学知识和理论成果，传播科学思想，倡导社会文明，传承中华优秀传统文化，弘扬科学精神和人文精神的活动。
术语与末尾属类同一对象核对
-/
def check_2908167ed3f8_2 : Rule :=
  ⟨"社会科学普及", "采取公众易于认知、理解、接受、参与的方式和途径，普及社会科学知识和理论成果，传播科学思想，倡导社会文明，传承中华优秀传统文化，弘扬科学精神和人文精神", "活动", none⟩
theorem rule_2908167ed3f8_2 (e : Evidence) :
    positive (review check_2908167ed3f8_2 e) ↔ confirmed check_2908167ed3f8_2 e :=
  positive_iff check_2908167ed3f8_2 e
example : tests check_2908167ed3f8_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第六十四条（节选）　（二）服务设施经营权，是指高速公路经营者对依法取得的餐饮零售、加油加气、充换电、物流仓储、数据服务等设施和服务进行经营管理并获取收益的权利。
分项释义同一对象核对
-/
def check_da3c012ad40b_64 : Rule :=
  ⟨"服务设施经营权", "高速公路经营者对依法取得的餐饮零售、加油加气、充换电、物流仓储、数据服务等设施和服务进行经营管理并获取收益", "权利", none⟩
theorem rule_da3c012ad40b_64 (e : Evidence) :
    positive (review check_da3c012ad40b_64 e) ↔ confirmed check_da3c012ad40b_64 e :=
  positive_iff check_da3c012ad40b_64 e
example : tests check_da3c012ad40b_64 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
