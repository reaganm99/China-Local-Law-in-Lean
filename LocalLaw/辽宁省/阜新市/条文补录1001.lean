import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d37c537ce573_27 : Rule := ⟨"d37c537ce573_27", .criminal, "构成犯罪的"⟩
theorem rule_d37c537ce573_27 (x : Evidence) :
    review check_d37c537ce573_27 x = .criminal ↔ supported check_d37c537ce573_27 x :=
  supported_iff check_d37c537ce573_27 x
example : tests check_d37c537ce573_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ce0517cf3b1_29 : Rule := ⟨"4ce0517cf3b1_29", .criminal, "构成犯罪的"⟩
theorem rule_4ce0517cf3b1_29 (x : Evidence) :
    review check_4ce0517cf3b1_29 x = .criminal ↔ supported check_4ce0517cf3b1_29 x :=
  supported_iff check_4ce0517cf3b1_29 x
example : tests check_4ce0517cf3b1_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1358fea9ff0_23 : Rule := ⟨"f1358fea9ff0_23", .criminal, "构成犯罪的"⟩
theorem rule_f1358fea9ff0_23 (x : Evidence) :
    review check_f1358fea9ff0_23 x = .criminal ↔ supported check_f1358fea9ff0_23 x :=
  supported_iff check_f1358fea9ff0_23 x
example : tests check_f1358fea9ff0_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
原文节选
第十六条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_690f2cf3bbcb_16 : Rule := ⟨"690f2cf3bbcb_16", .criminal, "构成犯罪的"⟩
theorem rule_690f2cf3bbcb_16 (x : Evidence) :
    review check_690f2cf3bbcb_16 x = .criminal ↔ supported check_690f2cf3bbcb_16 x :=
  supported_iff check_690f2cf3bbcb_16 x
example : tests check_690f2cf3bbcb_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bdeef2c0502c_18 : Rule := ⟨"bdeef2c0502c_18", .criminal, "构成犯罪的"⟩
theorem rule_bdeef2c0502c_18 (x : Evidence) :
    review check_bdeef2c0502c_18 x = .criminal ↔ supported check_bdeef2c0502c_18 x :=
  supported_iff check_bdeef2c0502c_18 x
example : tests check_bdeef2c0502c_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8d03d69c54a_30 : Rule := ⟨"b8d03d69c54a_30", .criminal, "构成犯罪的"⟩
theorem rule_b8d03d69c54a_30 (x : Evidence) :
    review check_b8d03d69c54a_30 x = .criminal ↔ supported check_b8d03d69c54a_30 x :=
  supported_iff check_b8d03d69c54a_30 x
example : tests check_b8d03d69c54a_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
