import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规另有法律责任规定的，从其规定。
法律法规转致
-/
def check_15d61d2c412f_30 : Rule := ⟨"15d61d2c412f_30", .regulations, "违反本条例规定的行为，法律、法规另有法律责任规定的"⟩
theorem rule_15d61d2c412f_30 (x : Evidence) :
    review check_15d61d2c412f_30 x = .follow ↔ supported check_15d61d2c412f_30 x :=
  supported_iff check_15d61d2c412f_30 x
example : tests check_15d61d2c412f_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_998a481e4706_26 : Rule := ⟨"998a481e4706_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_998a481e4706_26 (x : Evidence) :
    review check_998a481e4706_26 x = .follow ↔ supported check_998a481e4706_26 x :=
  supported_iff check_998a481e4706_26 x
example : tests check_998a481e4706_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第五十一条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_873902405857_51 : Rule := ⟨"873902405857_51", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_873902405857_51 (x : Evidence) :
    review check_873902405857_51 x = .follow ↔ supported check_873902405857_51 x :=
  supported_iff check_873902405857_51 x
example : tests check_873902405857_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c4a4018ba94_28 : Rule := ⟨"0c4a4018ba94_28", .criminal, "构成犯罪的"⟩
theorem rule_0c4a4018ba94_28 (x : Evidence) :
    review check_0c4a4018ba94_28 x = .criminal ↔ supported check_0c4a4018ba94_28 x :=
  supported_iff check_0c4a4018ba94_28 x
example : tests check_0c4a4018ba94_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_270f8c71081a_31 : Rule := ⟨"270f8c71081a_31", .criminal, "构成犯罪的"⟩
theorem rule_270f8c71081a_31 (x : Evidence) :
    review check_270f8c71081a_31 x = .criminal ↔ supported check_270f8c71081a_31 x :=
  supported_iff check_270f8c71081a_31 x
example : tests check_270f8c71081a_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_268e43b731d9_39 : Rule := ⟨"268e43b731d9_39", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_268e43b731d9_39 (x : Evidence) :
    review check_268e43b731d9_39 x = .follow ↔ supported check_268e43b731d9_39 x :=
  supported_iff check_268e43b731d9_39 x
example : tests check_268e43b731d9_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_dea53478dd04_25 : Rule := ⟨"dea53478dd04_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_dea53478dd04_25 (x : Evidence) :
    review check_dea53478dd04_25 x = .follow ↔ supported check_dea53478dd04_25 x :=
  supported_iff check_dea53478dd04_25 x
example : tests check_dea53478dd04_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dea53478dd04_28 : Rule := ⟨"dea53478dd04_28", .criminal, "构成犯罪的"⟩
theorem rule_dea53478dd04_28 (x : Evidence) :
    review check_dea53478dd04_28 x = .criminal ↔ supported check_dea53478dd04_28 x :=
  supported_iff check_dea53478dd04_28 x
example : tests check_dea53478dd04_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_82603b88909e_34 : Rule := ⟨"82603b88909e_34", .criminal, "构成犯罪的"⟩
theorem rule_82603b88909e_34 (x : Evidence) :
    review check_82603b88909e_34 x = .criminal ↔ supported check_82603b88909e_34 x :=
  supported_iff check_82603b88909e_34 x
example : tests check_82603b88909e_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
