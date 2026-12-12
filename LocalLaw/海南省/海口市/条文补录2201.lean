import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《海口市万绿园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142
原文节选
第十二条（节选）　本规定具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_3e6b904af512_12 : Rule := ⟨"本规定具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_3e6b904af512_12 (e : Evidence) :
    review check_3e6b904af512_12 e = .missing ↔ gap check_3e6b904af512_12 e :=
  gap_iff check_3e6b904af512_12 e
example : tests check_3e6b904af512_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第二十六条（节选）　承办单位办理代表建议、批评和意见工作纳入市绩效考核范畴，考核分值、指标设定和结果评定由市人大常委会代表工作机构和市绩效考核管理部门负责。
办理管理主体
-/
def check_d452c2f4128a_26 : Rule := ⟨"承办单位办理代表建议、批评和意见工作纳入市绩效考核范畴，考核分值、指标设定和结果评定", "市人大常委会代表工作机构和市绩效考核管理部门", .administer, "负责", false, false⟩
theorem rule_d452c2f4128a_26 (e : Evidence) :
    review check_d452c2f4128a_26 e = .missing ↔ gap check_d452c2f4128a_26 e :=
  gap_iff check_d452c2f4128a_26 e
example : tests check_d452c2f4128a_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第四十一条（节选）　宣誓仪式由常务委员会主任会议组织。
组织实施主体
-/
def check_7088bbed4a44_41 : Rule := ⟨"宣誓仪式", "常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_7088bbed4a44_41 (e : Evidence) :
    review check_7088bbed4a44_41 e = .missing ↔ gap check_7088bbed4a44_41 e :=
  gap_iff check_7088bbed4a44_41 e
example : tests check_7088bbed4a44_41 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第六十四条（节选）　市人民代表大会通过的报告、决议、决定，由市人民代表大会公布。
公告发布主体
-/
def check_7088bbed4a44_64 : Rule := ⟨"市人民代表大会通过的报告、决议、决定，", "市人民代表大会", .publish, "公布", false, false⟩
theorem rule_7088bbed4a44_64 (e : Evidence) :
    review check_7088bbed4a44_64 e = .missing ↔ gap check_7088bbed4a44_64 e :=
  gap_iff check_7088bbed4a44_64 e
example : tests check_7088bbed4a44_64 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第三十一条（节选）　经市人民代表大会法制委员会进一步研究修改后，由主任会议决定提请市人大常委会会议再次审议。
决定审批主体
-/
def check_8857ef91bd5b_31 : Rule := ⟨"经市人民代表大会法制委员会进一步研究修改后，", "主任会议", .decide, "决定提请市人大常委会会议再次审议", false, false⟩
theorem rule_8857ef91bd5b_31 (e : Evidence) :
    review check_8857ef91bd5b_31 e = .missing ↔ gap check_8857ef91bd5b_31 e :=
  gap_iff check_8857ef91bd5b_31 e
example : tests check_8857ef91bd5b_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第三十四条（节选）　地方性法规案经过市人大常委会会议第一次审议后，由市人民代表大会法制委员会根据市人大常委会会议审议意见以及各方面提出的意见，
决定审批主体
-/
def check_8857ef91bd5b_34 : Rule := ⟨"地方性法规案经过市人大常委会会议第一次审议后，", "市人民代表大会法制委员会根据市人大常委会会议", .decide, "审议意见以及各方面提出的意见", false, false⟩
theorem rule_8857ef91bd5b_34 (e : Evidence) :
    review check_8857ef91bd5b_34 e = .missing ↔ gap check_8857ef91bd5b_34 e :=
  gap_iff check_8857ef91bd5b_34 e
example : tests check_8857ef91bd5b_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第三十六条（节选）　市人民代表大会法制委员会根据市人大常委会会议对法规草案修改稿的审议意见，提出地方性法规案表决稿，由主任会议决定提请市人大常委会全体会议表决。
决定审批主体
-/
def check_8857ef91bd5b_36 : Rule := ⟨"市人民代表大会法制委员会根据市人大常委会会议对法规草案修改稿的审议意见，提出地方性法规案表决稿，", "主任会议", .decide, "决定提请市人大常委会全体会议表决", false, false⟩
theorem rule_8857ef91bd5b_36 (e : Evidence) :
    review check_8857ef91bd5b_36 e = .missing ↔ gap check_8857ef91bd5b_36 e :=
  gap_iff check_8857ef91bd5b_36 e
example : tests check_8857ef91bd5b_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第四十六条（节选）　省人民代表大会常务委员会审查认为报请批准的地方性法规需要修改的，由市人民代表大会法制委员会提出修改意见，
制定编制主体
-/
def check_8857ef91bd5b_46 : Rule := ⟨"省人民代表大会常务委员会审查认为报请批准的地方性法规需要修改的，", "市人民代表大会法制委员会", .prepare, "提出修改意见", false, false⟩
theorem rule_8857ef91bd5b_46 (e : Evidence) :
    review check_8857ef91bd5b_46 e = .missing ↔ gap check_8857ef91bd5b_46 e :=
  gap_iff check_8857ef91bd5b_46 e
example : tests check_8857ef91bd5b_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第五十条（节选）　市人大常委会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入市人大常委会会议议程。
决定审批主体
-/
def check_8857ef91bd5b_50 : Rule := ⟨"市人大常委会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入市人大常委会会议议程", false, false⟩
theorem rule_8857ef91bd5b_50 (e : Evidence) :
    review check_8857ef91bd5b_50 e = .missing ↔ gap check_8857ef91bd5b_50 e :=
  gap_iff check_8857ef91bd5b_50 e
example : tests check_8857ef91bd5b_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第二十二条（节选）　历史文化街区内危房修复改造的具体办法由市人民政府另行制定。
制定编制主体
-/
def check_606fdc3be4c2_22 : Rule := ⟨"历史文化街区内危房修复改造的具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_606fdc3be4c2_22 (e : Evidence) :
    review check_606fdc3be4c2_22 e = .missing ↔ gap check_606fdc3be4c2_22 e :=
  gap_iff check_606fdc3be4c2_22 e
example : tests check_606fdc3be4c2_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第三十二条（节选）　本规定具体应用中的问题由海口市人民政府负责解释。
办理管理主体
-/
def check_d1ddec3364b8_32 : Rule := ⟨"本规定具体应用中的问题", "海口市人民政府", .administer, "负责解释", false, false⟩
theorem rule_d1ddec3364b8_32 (e : Evidence) :
    review check_d1ddec3364b8_32 e = .missing ↔ gap check_d1ddec3364b8_32 e :=
  gap_iff check_d1ddec3364b8_32 e
example : tests check_d1ddec3364b8_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第十一条（节选）　海口市城市总体规划由市人民政府负责组织编制。
办理管理主体
-/
def check_bfbbf9ab7d58_11 : Rule := ⟨"海口市城市总体规划", "市人民政府", .administer, "负责组织编制", false, false⟩
theorem rule_bfbbf9ab7d58_11 (e : Evidence) :
    review check_bfbbf9ab7d58_11 e = .missing ↔ gap check_bfbbf9ab7d58_11 e :=
  gap_iff check_bfbbf9ab7d58_11 e
example : tests check_bfbbf9ab7d58_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第二十二条（节选）　城市中心区，重要商业功能地段、重要景观地带、主要街道两侧的空间节点以及市人民政府认为有必要的区域，由市城乡规划主管部门组织编制城市设计，
组织实施主体
-/
def check_bfbbf9ab7d58_22 : Rule := ⟨"城市中心区，重要商业功能地段、重要景观地带、主要街道两侧的空间节点以及市人民政府认为有必要的区域，", "市城乡规划主管部门", .organize, "组织编制城市设计", false, false⟩
theorem rule_bfbbf9ab7d58_22 (e : Evidence) :
    review check_bfbbf9ab7d58_22 e = .missing ↔ gap check_bfbbf9ab7d58_22 e :=
  gap_iff check_bfbbf9ab7d58_22 e
example : tests check_bfbbf9ab7d58_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第四十条（节选）　本规定具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_383742da7f32_40 : Rule := ⟨"本规定具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_383742da7f32_40 (e : Evidence) :
    review check_383742da7f32_40 e = .missing ↔ gap check_383742da7f32_40 e :=
  gap_iff check_383742da7f32_40 e
example : tests check_383742da7f32_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第二十六条（节选）　本办法具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_478a8727bc8a_26 : Rule := ⟨"本办法具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_478a8727bc8a_26 (e : Evidence) :
    review check_478a8727bc8a_26 e = .missing ↔ gap check_478a8727bc8a_26 e :=
  gap_iff check_478a8727bc8a_26 e
example : tests check_478a8727bc8a_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第二十一条（节选）　本办法的具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_4d59b310d134_21 : Rule := ⟨"本办法的具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_4d59b310d134_21 (e : Evidence) :
    review check_4d59b310d134_21 e = .missing ↔ gap check_4d59b310d134_21 e :=
  gap_iff check_4d59b310d134_21 e
example : tests check_4d59b310d134_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第十条（节选）　政府投资建设的市政设施，由城市管理部门依法确定市政设施的养护、维修单位。
决定审批主体
-/
def check_49e1a0e23cd7_10 : Rule := ⟨"政府投资建设的市政设施，", "城市管理部门", .decide, "确定市政设施的养护、维修单位", true, false⟩
theorem rule_49e1a0e23cd7_10 (e : Evidence) :
    review check_49e1a0e23cd7_10 e = .missing ↔ gap check_49e1a0e23cd7_10 e :=
  gap_iff check_49e1a0e23cd7_10 e
example : tests check_49e1a0e23cd7_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第三十四条（节选）　具体礼遇办法由市人民政府另行制定。
制定编制主体
-/
def check_fd2b0c6a2d57_34 : Rule := ⟨"具体礼遇办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_fd2b0c6a2d57_34 (e : Evidence) :
    review check_fd2b0c6a2d57_34 e = .missing ↔ gap check_fd2b0c6a2d57_34 e :=
  gap_iff check_fd2b0c6a2d57_34 e
example : tests check_fd2b0c6a2d57_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第三十六条（节选）　本办法具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_30a32e3b248e_36 : Rule := ⟨"本办法具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_30a32e3b248e_36 (e : Evidence) :
    review check_30a32e3b248e_36 e = .missing ↔ gap check_30a32e3b248e_36 e :=
  gap_iff check_30a32e3b248e_36 e
example : tests check_30a32e3b248e_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第三十八条（节选）　本办法具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_11e05a88ce23_38 : Rule := ⟨"本办法具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_11e05a88ce23_38 (e : Evidence) :
    review check_11e05a88ce23_38 e = .missing ↔ gap check_11e05a88ce23_38 e :=
  gap_iff check_11e05a88ce23_38 e
example : tests check_11e05a88ce23_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第三十三条（节选）　实施学历教育的民办学校在学籍管理中造假学籍的，由市、区教育行政部门责令限期改正，
责令改正主体
-/
def check_039f9bb9df6c_33 : Rule := ⟨"实施学历教育的民办学校在学籍管理中造假学籍的，", "市、区教育行政部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_039f9bb9df6c_33 (e : Evidence) :
    review check_039f9bb9df6c_33 e = .missing ↔ gap check_039f9bb9df6c_33 e :=
  gap_iff check_039f9bb9df6c_33 e
example : tests check_039f9bb9df6c_33 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第三十七条（节选）　本办法具体应用的问题由市人民政府负责解释。
办理管理主体
-/
def check_039f9bb9df6c_37 : Rule := ⟨"本办法具体应用的问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_039f9bb9df6c_37 (e : Evidence) :
    review check_039f9bb9df6c_37 e = .missing ↔ gap check_039f9bb9df6c_37 e :=
  gap_iff check_039f9bb9df6c_37 e
example : tests check_039f9bb9df6c_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第二十九条（节选）　政府专职消防队建队经费、业务经费等经费由财政行政主管部门保障。
办理管理主体
-/
def check_bb1b3e249e94_29 : Rule := ⟨"政府专职消防队建队经费、业务经费等经费", "财政行政主管部门", .administer, "保障", false, false⟩
theorem rule_bb1b3e249e94_29 (e : Evidence) :
    review check_bb1b3e249e94_29 e = .missing ↔ gap check_bb1b3e249e94_29 e :=
  gap_iff check_bb1b3e249e94_29 e
example : tests check_bb1b3e249e94_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第二十四条（节选）　本规定具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_cf4085c03796_24 : Rule := ⟨"本规定具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_cf4085c03796_24 (e : Evidence) :
    review check_cf4085c03796_24 e = .missing ↔ gap check_cf4085c03796_24 e :=
  gap_iff check_cf4085c03796_24 e
example : tests check_cf4085c03796_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第二十九条（节选）　本规定具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_0ce9a4b9a5e4_29 : Rule := ⟨"本规定具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_0ce9a4b9a5e4_29 (e : Evidence) :
    review check_0ce9a4b9a5e4_29 e = .missing ↔ gap check_0ce9a4b9a5e4_29 e :=
  gap_iff check_0ce9a4b9a5e4_29 e
example : tests check_0ce9a4b9a5e4_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
原文节选
第二十三条（节选）　本规定具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_5e25d388b7e0_23 : Rule := ⟨"本规定具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_5e25d388b7e0_23 (e : Evidence) :
    review check_5e25d388b7e0_23 e = .missing ↔ gap check_5e25d388b7e0_23 e :=
  gap_iff check_5e25d388b7e0_23 e
example : tests check_5e25d388b7e0_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第十条（节选）　成员单位的分工和职责，由市、区人民政府确定。
决定审批主体
-/
def check_6b5b02c7cf71_10 : Rule := ⟨"成员单位的分工和职责，", "市、区人民政府", .decide, "确定", false, false⟩
theorem rule_6b5b02c7cf71_10 (e : Evidence) :
    review check_6b5b02c7cf71_10 e = .missing ↔ gap check_6b5b02c7cf71_10 e :=
  gap_iff check_6b5b02c7cf71_10 e
example : tests check_6b5b02c7cf71_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第二十三条（节选）　单位卫生达标制度和单位卫生评比制度的具体实施办法由市人民政府另行制定。
制定编制主体
-/
def check_6b5b02c7cf71_23 : Rule := ⟨"单位卫生达标制度和单位卫生评比制度的具体实施办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_6b5b02c7cf71_23 (e : Evidence) :
    review check_6b5b02c7cf71_23 e = .missing ↔ gap check_6b5b02c7cf71_23 e :=
  gap_iff check_6b5b02c7cf71_23 e
example : tests check_6b5b02c7cf71_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第三十三条（节选）　城中村的卫生工作，由居（村）民委员会负责组织居民进行管理。
办理管理主体
-/
def check_6b5b02c7cf71_33 : Rule := ⟨"城中村的卫生工作，", "居（村）民委员会", .administer, "负责组织居民进行管理", false, false⟩
theorem rule_6b5b02c7cf71_33 (e : Evidence) :
    review check_6b5b02c7cf71_33 e = .missing ↔ gap check_6b5b02c7cf71_33 e :=
  gap_iff check_6b5b02c7cf71_33 e
example : tests check_6b5b02c7cf71_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第五十四条（节选）　本办法具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_6b5b02c7cf71_54 : Rule := ⟨"本办法具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_6b5b02c7cf71_54 (e : Evidence) :
    review check_6b5b02c7cf71_54 e = .missing ↔ gap check_6b5b02c7cf71_54 e :=
  gap_iff check_6b5b02c7cf71_54 e
example : tests check_6b5b02c7cf71_54 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第四十条（节选）　本办法具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_3275fa3ccb9d_40 : Rule := ⟨"本办法具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_3275fa3ccb9d_40 (e : Evidence) :
    review check_3275fa3ccb9d_40 e = .missing ↔ gap check_3275fa3ccb9d_40 e :=
  gap_iff check_3275fa3ccb9d_40 e
example : tests check_3275fa3ccb9d_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第五十九条（节选）　本办法具体应用中问题由市人民政府负责解释。
办理管理主体
-/
def check_c6156c519629_59 : Rule := ⟨"本办法具体应用中问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_c6156c519629_59 (e : Evidence) :
    review check_c6156c519629_59 e = .missing ↔ gap check_c6156c519629_59 e :=
  gap_iff check_c6156c519629_59 e
example : tests check_c6156c519629_59 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第三十六条（节选）　本规定具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_fd313632330b_36 : Rule := ⟨"本规定具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_fd313632330b_36 (e : Evidence) :
    review check_fd313632330b_36 e = .missing ↔ gap check_fd313632330b_36 e :=
  gap_iff check_fd313632330b_36 e
example : tests check_fd313632330b_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第三十九条（节选）　本办法具体应用的问题由市人民政府负责解释。
办理管理主体
-/
def check_8d2962a991d6_39 : Rule := ⟨"本办法具体应用的问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_8d2962a991d6_39 (e : Evidence) :
    review check_8d2962a991d6_39 e = .missing ↔ gap check_8d2962a991d6_39 e :=
  gap_iff check_8d2962a991d6_39 e
example : tests check_8d2962a991d6_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第二十二条（节选）　本办法具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_55762765ede7_22 : Rule := ⟨"本办法具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_55762765ede7_22 (e : Evidence) :
    review check_55762765ede7_22 e = .missing ↔ gap check_55762765ede7_22 e :=
  gap_iff check_55762765ede7_22 e
example : tests check_55762765ede7_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第二十四条（节选）　本规定具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_c31ffc7ce71c_24 : Rule := ⟨"本规定具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_c31ffc7ce71c_24 (e : Evidence) :
    review check_c31ffc7ce71c_24 e = .missing ↔ gap check_c31ffc7ce71c_24 e :=
  gap_iff check_c31ffc7ce71c_24 e
example : tests check_c31ffc7ce71c_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第二十二条（节选）　暂缓拆除的具体条件和办法由市人民政府另行制定并向社会公布。
制定编制主体
-/
def check_8ed4966f512e_22 : Rule := ⟨"暂缓拆除的具体条件和办法", "市人民政府", .prepare, "制定并向社会公布", false, true⟩
theorem rule_8ed4966f512e_22 (e : Evidence) :
    review check_8ed4966f512e_22 e = .missing ↔ gap check_8ed4966f512e_22 e :=
  gap_iff check_8ed4966f512e_22 e
example : tests check_8ed4966f512e_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第二十九条（节选）　本规定具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_8ed4966f512e_29 : Rule := ⟨"本规定具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_8ed4966f512e_29 (e : Evidence) :
    review check_8ed4966f512e_29 e = .missing ↔ gap check_8ed4966f512e_29 e :=
  gap_iff check_8ed4966f512e_29 e
example : tests check_8ed4966f512e_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第三十二条（节选）　本规定具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_c3860c10e9f3_32 : Rule := ⟨"本规定具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_c3860c10e9f3_32 (e : Evidence) :
    review check_c3860c10e9f3_32 e = .missing ↔ gap check_c3860c10e9f3_32 e :=
  gap_iff check_c3860c10e9f3_32 e
example : tests check_c3860c10e9f3_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
