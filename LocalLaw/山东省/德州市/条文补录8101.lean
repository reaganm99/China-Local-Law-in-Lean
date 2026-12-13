import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第四十五条（节选）　市、县（市、区）人民政府及其有关部门应当对新技术、新产业、新业态、新模式等实行包容审慎监管，
对字限定与同案行为核对
-/
def check_8c5dca763ec2_45 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", false, .regarding, "新技术、新产业、新业态、新模式等", "实行", "包容审慎监管"⟩
theorem rule_8c5dca763ec2_45 (e : Evidence) :
    review check_8c5dca763ec2_45 e = .matched ↔ confirmed check_8c5dca763ec2_45 e :=
  matched_iff check_8c5dca763ec2_45 e
example : tests check_8c5dca763ec2_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第五十条（节选）　供热主管部门应当对供热工程竣工验收实施监督，
对字限定与同案行为核对
-/
def check_43aa2e61ea56_50 : Rule :=
  ⟨"供热主管部门", false, .regarding, "供热工程竣工验收", "实施", "监督"⟩
theorem rule_43aa2e61ea56_50 (e : Evidence) :
    review check_43aa2e61ea56_50 e = .matched ↔ confirmed check_43aa2e61ea56_50 e :=
  matched_iff check_43aa2e61ea56_50 e
example : tests check_43aa2e61ea56_50 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第二十九条（节选）　幼儿园应当为学前儿童提供适宜的室内外活动场地和体育设施、器材，
为字限定与同案行为核对
-/
def check_01a8c92a13f5_29 : Rule :=
  ⟨"幼儿园", false, .forParty, "学前儿童", "提供", "适宜的室内外活动场地和体育设施、器材"⟩
theorem rule_01a8c92a13f5_29 (e : Evidence) :
    review check_01a8c92a13f5_29 e = .matched ↔ confirmed check_01a8c92a13f5_29 e :=
  matched_iff check_01a8c92a13f5_29 e
example : tests check_01a8c92a13f5_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第五十二条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市加强沟通联系，
与字限定与同案行为核对
-/
def check_36473c9b213a_52 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "其他设区的市", "加强", "沟通联系"⟩
theorem rule_36473c9b213a_52 (e : Evidence) :
    review check_36473c9b213a_52 e = .matched ↔ confirmed check_36473c9b213a_52 e :=
  matched_iff check_36473c9b213a_52 e
example : tests check_36473c9b213a_52 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第五十七条（节选）　市人民代表大会常务委员会法制工作机构可以对有关地方性法规具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_36473c9b213a_57 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_36473c9b213a_57 (e : Evidence) :
    review check_36473c9b213a_57 e = .matched ↔ confirmed check_36473c9b213a_57 e :=
  matched_iff check_36473c9b213a_57 e
example : tests check_36473c9b213a_57 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第六条（节选）　本市应当与省内大运河沿线城市建立大运河文化遗产保护传承利用工作协调机制，
与字限定与同案行为核对
-/
def check_c277aa3a10cc_6 : Rule :=
  ⟨"本市", false, .withParty, "省内大运河沿线城市", "建立", "大运河文化遗产保护传承利用工作协调机制"⟩
theorem rule_c277aa3a10cc_6 (e : Evidence) :
    review check_c277aa3a10cc_6 e = .matched ↔ confirmed check_c277aa3a10cc_6 e :=
  matched_iff check_c277aa3a10cc_6 e
example : tests check_c277aa3a10cc_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第三十二条（节选）　市、大运河沿线县（区）文化和旅游主管部门应当与河道管理机构建立大运河文化遗产日常检查巡查制度，
与字限定与同案行为核对
-/
def check_c277aa3a10cc_32 : Rule :=
  ⟨"市、大运河沿线县（区）文化和旅游主管部门", false, .withParty, "河道管理机构", "建立", "大运河文化遗产日常检查巡查制度"⟩
theorem rule_c277aa3a10cc_32 (e : Evidence) :
    review check_c277aa3a10cc_32 e = .matched ↔ confirmed check_c277aa3a10cc_32 e :=
  matched_iff check_c277aa3a10cc_32 e
example : tests check_c277aa3a10cc_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第十五条（节选）　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理；
将字限定与同案行为核对
-/
def check_5258097beab7_15 : Rule :=
  ⟨"产生、收集厨余垃圾的单位和其他生产经营者，", false, .object, "厨余垃圾", "交由", "具备相应资质条件的单位进行无害化处理"⟩
theorem rule_5258097beab7_15 (e : Evidence) :
    review check_5258097beab7_15 e = .matched ↔ confirmed check_5258097beab7_15 e :=
  matched_iff check_5258097beab7_15 e
example : tests check_5258097beab7_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
