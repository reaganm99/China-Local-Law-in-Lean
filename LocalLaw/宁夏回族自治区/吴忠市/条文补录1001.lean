import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_566527715ce2_44 : Rule := ⟨"566527715ce2_44", .criminal, "构成犯罪的"⟩
theorem rule_566527715ce2_44 (x : Evidence) :
    review check_566527715ce2_44 x = .criminal ↔ supported check_566527715ce2_44 x :=
  supported_iff check_566527715ce2_44 x
example : tests check_566527715ce2_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ed34c737008_55 : Rule := ⟨"0ed34c737008_55", .criminal, "构成犯罪的"⟩
theorem rule_0ed34c737008_55 (x : Evidence) :
    review check_0ed34c737008_55 x = .criminal ↔ supported check_0ed34c737008_55 x :=
  supported_iff check_0ed34c737008_55 x
example : tests check_0ed34c737008_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_d03d68c0bed9_2 : Rule := ⟨"d03d68c0bed9_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_d03d68c0bed9_2 (x : Evidence) :
    review check_d03d68c0bed9_2 x = .follow ↔ supported check_d03d68c0bed9_2 x :=
  supported_iff check_d03d68c0bed9_2 x
example : tests check_d03d68c0bed9_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d03d68c0bed9_62 : Rule := ⟨"d03d68c0bed9_62", .criminal, "构成犯罪的"⟩
theorem rule_d03d68c0bed9_62 (x : Evidence) :
    review check_d03d68c0bed9_62 x = .criminal ↔ supported check_d03d68c0bed9_62 x :=
  supported_iff check_d03d68c0bed9_62 x
example : tests check_d03d68c0bed9_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_437c84a13893_26 : Rule := ⟨"437c84a13893_26", .criminal, "构成犯罪的"⟩
theorem rule_437c84a13893_26 (x : Evidence) :
    review check_437c84a13893_26 x = .criminal ↔ supported check_437c84a13893_26 x :=
  supported_iff check_437c84a13893_26 x
example : tests check_437c84a13893_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第二十四条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_53c37b4b4f46_24 : Rule := ⟨"53c37b4b4f46_24", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_53c37b4b4f46_24 (x : Evidence) :
    review check_53c37b4b4f46_24 x = .follow ↔ supported check_53c37b4b4f46_24 x :=
  supported_iff check_53c37b4b4f46_24 x
example : tests check_53c37b4b4f46_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7dbe70dc532a_40 : Rule := ⟨"7dbe70dc532a_40", .criminal, "构成犯罪的"⟩
theorem rule_7dbe70dc532a_40 (x : Evidence) :
    review check_7dbe70dc532a_40 x = .criminal ↔ supported check_7dbe70dc532a_40 x :=
  supported_iff check_7dbe70dc532a_40 x
example : tests check_7dbe70dc532a_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
