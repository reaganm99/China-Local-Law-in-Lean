import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第五条（节选）　本市公园实行分级、分类管理。
制度运行与推行核对
-/
def check_e033b96895f6_5 : Rule :=
  ⟨"本市公园", .stated, "", .operate, none, "分级、分类管理"⟩
theorem rule_e033b96895f6_5 (e : Evidence) :
    review check_e033b96895f6_5 e = .matched ↔ confirmed check_e033b96895f6_5 e :=
  matched_iff check_e033b96895f6_5 e
example : tests check_e033b96895f6_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第十一条（节选）　本市实行历史文化名城保护名录制度。
制度运行与推行核对
-/
def check_1fb030bb8a9d_11 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "历史文化名城保护名录制度"⟩
theorem rule_1fb030bb8a9d_11 (e : Evidence) :
    review check_1fb030bb8a9d_11 e = .matched ↔ confirmed check_1fb030bb8a9d_11 e :=
  matched_iff check_1fb030bb8a9d_11 e
example : tests check_1fb030bb8a9d_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第二十一条（节选）　取用地下水实行取水总量控制指标和水位控制指标管理。
制度运行与推行核对
-/
def check_f8648c4fb3c6_21 : Rule :=
  ⟨"取用地下水", .stated, "", .operate, none, "取水总量控制指标和水位控制指标管理"⟩
theorem rule_f8648c4fb3c6_21 (e : Evidence) :
    review check_f8648c4fb3c6_21 e = .matched ↔ confirmed check_f8648c4fb3c6_21 e :=
  matched_iff check_f8648c4fb3c6_21 e
example : tests check_f8648c4fb3c6_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第七条（节选）　本市建立城市市容和环境卫生监督员制度。
制度建设动作核对
-/
def check_b2c1eed80d09_7 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "城市市容和环境卫生监督员制度"⟩
theorem rule_b2c1eed80d09_7 (e : Evidence) :
    review check_b2c1eed80d09_7 e = .matched ↔ confirmed check_b2c1eed80d09_7 e :=
  matched_iff check_b2c1eed80d09_7 e
example : tests check_b2c1eed80d09_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第十条（节选）　居民生活用水实行阶梯式计量水价管理，
制度运行与推行核对
-/
def check_07a174633bef_10 : Rule :=
  ⟨"居民生活用水", .stated, "", .operate, none, "阶梯式计量水价管理"⟩
theorem rule_07a174633bef_10 (e : Evidence) :
    review check_07a174633bef_10 e = .matched ↔ confirmed check_07a174633bef_10 e :=
  matched_iff check_07a174633bef_10 e
example : tests check_07a174633bef_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第十七条（节选）　城市轨道交通地下空间建设用地使用权实行分层登记制度。
制度运行与推行核对
-/
def check_9fe057337e06_17 : Rule :=
  ⟨"城市轨道交通地下空间建设用地使用权", .stated, "", .operate, none, "分层登记制度"⟩
theorem rule_9fe057337e06_17 (e : Evidence) :
    review check_9fe057337e06_17 e = .matched ↔ confirmed check_9fe057337e06_17 e :=
  matched_iff check_9fe057337e06_17 e
example : tests check_9fe057337e06_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第二十三条（节选）　市、县（市、区）人民政府实行最严格的生态环境保护制度，
制度运行与推行核对
-/
def check_fde551179e24_23 : Rule :=
  ⟨"市、县（市、区）人民政府", .stated, "", .operate, none, "最严格的生态环境保护制度"⟩
theorem rule_fde551179e24_23 (e : Evidence) :
    review check_fde551179e24_23 e = .matched ↔ confirmed check_fde551179e24_23 e :=
  matched_iff check_fde551179e24_23 e
example : tests check_fde551179e24_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第二十七条（节选）　市、县（市、区）人民政府及其有关行政部门建立信息共享和执法合作机制，
制度建设动作核对
-/
def check_7299504fe63b_27 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关行政部门", .stated, "", .establish, none, "信息共享和执法合作机制"⟩
theorem rule_7299504fe63b_27 (e : Evidence) :
    review check_7299504fe63b_27 e = .matched ↔ confirmed check_7299504fe63b_27 e :=
  matched_iff check_7299504fe63b_27 e
example : tests check_7299504fe63b_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第二十七条（节选）　市水、环境保护行政主管部门与其他有关行政主管部门建立信息通报制度和定期联系制度，
制度建设动作核对
-/
def check_846d07661d62_27 : Rule :=
  ⟨"市水、环境保护行政主管部门与其他有关行政主管部门", .stated, "", .establish, none, "信息通报制度和定期联系制度"⟩
theorem rule_846d07661d62_27 (e : Evidence) :
    review check_846d07661d62_27 e = .matched ↔ confirmed check_846d07661d62_27 e :=
  matched_iff check_846d07661d62_27 e
example : tests check_846d07661d62_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第二十八条（节选）　其档案机构及其工作人员对电子档案实行规范化管理，
制度运行与推行核对
-/
def check_89fe06818301_28 : Rule :=
  ⟨"其档案机构及其工作人员对电子档案", .stated, "", .operate, none, "规范化管理"⟩
theorem rule_89fe06818301_28 (e : Evidence) :
    review check_89fe06818301_28 e = .matched ↔ confirmed check_89fe06818301_28 e :=
  matched_iff check_89fe06818301_28 e
example : tests check_89fe06818301_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第二十三条（节选）　公墓墓穴或者骨灰存放格位实行实名制管理。
制度运行与推行核对
-/
def check_966939bbf22f_23 : Rule :=
  ⟨"公墓墓穴或者骨灰存放格位", .stated, "", .operate, none, "实名制管理"⟩
theorem rule_966939bbf22f_23 (e : Evidence) :
    review check_966939bbf22f_23 e = .matched ↔ confirmed check_966939bbf22f_23 e :=
  matched_iff check_966939bbf22f_23 e
example : tests check_966939bbf22f_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文节选
第九条（节选）　本市依法实行无偿献血制度，
制度运行与推行核对
-/
def check_3ec540925055_9 : Rule :=
  ⟨"本市", .stated, "依法", .operate, none, "无偿献血制度"⟩
theorem rule_3ec540925055_9 (e : Evidence) :
    review check_3ec540925055_9 e = .matched ↔ confirmed check_3ec540925055_9 e :=
  matched_iff check_3ec540925055_9 e
example : tests check_3ec540925055_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第二条（节选）　本市推行生活垃圾分类制度。
制度运行与推行核对
-/
def check_8e05d4791ce3_2 : Rule :=
  ⟨"本市", .stated, "", .promote, none, "生活垃圾分类制度"⟩
theorem rule_8e05d4791ce3_2 (e : Evidence) :
    review check_8e05d4791ce3_2 e = .matched ↔ confirmed check_8e05d4791ce3_2 e :=
  matched_iff check_8e05d4791ce3_2 e
example : tests check_8e05d4791ce3_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第二十二条（节选）　本市建立知识产权的行政保护、司法保护、行业监督和企业自律的保护机制。
制度建设动作核对
-/
def check_6932ab7639aa_22 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "知识产权的行政保护、司法保护、行业监督和企业自律的保护机制"⟩
theorem rule_6932ab7639aa_22 (e : Evidence) :
    review check_6932ab7639aa_22 e = .matched ↔ confirmed check_6932ab7639aa_22 e :=
  matched_iff check_6932ab7639aa_22 e
example : tests check_6932ab7639aa_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第二十八条（节选）　公共机构实施能耗定额管理，
制度运行与推行核对
-/
def check_961704906fb9_28 : Rule :=
  ⟨"公共机构", .stated, "", .implement, none, "能耗定额管理"⟩
theorem rule_961704906fb9_28 (e : Evidence) :
    review check_961704906fb9_28 e = .matched ↔ confirmed check_961704906fb9_28 e :=
  matched_iff check_961704906fb9_28 e
example : tests check_961704906fb9_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第二十一条（节选）　管委会建立技术创新服务体系，
制度建设动作核对
-/
def check_757eb7f43d28_21 : Rule :=
  ⟨"管委会", .stated, "", .establish, none, "技术创新服务体系"⟩
theorem rule_757eb7f43d28_21 (e : Evidence) :
    review check_757eb7f43d28_21 e = .matched ↔ confirmed check_757eb7f43d28_21 e :=
  matched_iff check_757eb7f43d28_21 e
example : tests check_757eb7f43d28_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
