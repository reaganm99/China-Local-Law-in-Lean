import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_abd2098a1b60_40 : Rule := ⟨"abd2098a1b60_40", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_abd2098a1b60_40 (x : Evidence) :
    review check_abd2098a1b60_40 x = .follow ↔ supported check_abd2098a1b60_40 x :=
  supported_iff check_abd2098a1b60_40 x
example : tests check_abd2098a1b60_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f3fb5581378_30 : Rule := ⟨"4f3fb5581378_30", .criminal, "构成犯罪的"⟩
theorem rule_4f3fb5581378_30 (x : Evidence) :
    review check_4f3fb5581378_30 x = .criminal ↔ supported check_4f3fb5581378_30 x :=
  supported_iff check_4f3fb5581378_30 x
example : tests check_4f3fb5581378_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4f3fb5581378_31 : Rule := ⟨"4f3fb5581378_31", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4f3fb5581378_31 (x : Evidence) :
    review check_4f3fb5581378_31 x = .follow ↔ supported check_4f3fb5581378_31 x :=
  supported_iff check_4f3fb5581378_31 x
example : tests check_4f3fb5581378_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9747cfaed074_43 : Rule := ⟨"9747cfaed074_43", .criminal, "构成犯罪的"⟩
theorem rule_9747cfaed074_43 (x : Evidence) :
    review check_9747cfaed074_43 x = .criminal ↔ supported check_9747cfaed074_43 x :=
  supported_iff check_9747cfaed074_43 x
example : tests check_9747cfaed074_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9747cfaed074_44 : Rule := ⟨"9747cfaed074_44", .criminal, "构成犯罪的"⟩
theorem rule_9747cfaed074_44 (x : Evidence) :
    review check_9747cfaed074_44 x = .criminal ↔ supported check_9747cfaed074_44 x :=
  supported_iff check_9747cfaed074_44 x
example : tests check_9747cfaed074_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第四十五条（节选）　违反本条例的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_9747cfaed074_45 : Rule := ⟨"9747cfaed074_45", .regulations, "违反本条例的行为，法律、法规已有规定的"⟩
theorem rule_9747cfaed074_45 (x : Evidence) :
    review check_9747cfaed074_45 x = .follow ↔ supported check_9747cfaed074_45 x :=
  supported_iff check_9747cfaed074_45 x
example : tests check_9747cfaed074_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cad9ed62e72_34 : Rule := ⟨"7cad9ed62e72_34", .criminal, "构成犯罪的"⟩
theorem rule_7cad9ed62e72_34 (x : Evidence) :
    review check_7cad9ed62e72_34 x = .criminal ↔ supported check_7cad9ed62e72_34 x :=
  supported_iff check_7cad9ed62e72_34 x
example : tests check_7cad9ed62e72_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cad9ed62e72_38 : Rule := ⟨"7cad9ed62e72_38", .criminal, "构成犯罪的"⟩
theorem rule_7cad9ed62e72_38 (x : Evidence) :
    review check_7cad9ed62e72_38 x = .criminal ↔ supported check_7cad9ed62e72_38 x :=
  supported_iff check_7cad9ed62e72_38 x
example : tests check_7cad9ed62e72_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a46551985046_34 : Rule := ⟨"a46551985046_34", .criminal, "构成犯罪的"⟩
theorem rule_a46551985046_34 (x : Evidence) :
    review check_a46551985046_34 x = .criminal ↔ supported check_a46551985046_34 x :=
  supported_iff check_a46551985046_34 x
example : tests check_a46551985046_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a46551985046_35 : Rule := ⟨"a46551985046_35", .criminal, "构成犯罪的"⟩
theorem rule_a46551985046_35 (x : Evidence) :
    review check_a46551985046_35 x = .criminal ↔ supported check_a46551985046_35 x :=
  supported_iff check_a46551985046_35 x
example : tests check_a46551985046_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第四十七条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_20b1da958355_47 : Rule := ⟨"20b1da958355_47", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_20b1da958355_47 (x : Evidence) :
    review check_20b1da958355_47 x = .follow ↔ supported check_20b1da958355_47 x :=
  supported_iff check_20b1da958355_47 x
example : tests check_20b1da958355_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a05c95beddff_42 : Rule := ⟨"a05c95beddff_42", .criminal, "构成犯罪的"⟩
theorem rule_a05c95beddff_42 (x : Evidence) :
    review check_a05c95beddff_42 x = .criminal ↔ supported check_a05c95beddff_42 x :=
  supported_iff check_a05c95beddff_42 x
example : tests check_a05c95beddff_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第二十条（节选）　违反本规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_d5d737dec897_20 : Rule := ⟨"d5d737dec897_20", .regulations, "违反本规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d5d737dec897_20 (x : Evidence) :
    review check_d5d737dec897_20 x = .follow ↔ supported check_d5d737dec897_20 x :=
  supported_iff check_d5d737dec897_20 x
example : tests check_d5d737dec897_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e9bab3be2d2_41 : Rule := ⟨"3e9bab3be2d2_41", .criminal, "构成犯罪的"⟩
theorem rule_3e9bab3be2d2_41 (x : Evidence) :
    review check_3e9bab3be2d2_41 x = .criminal ↔ supported check_3e9bab3be2d2_41 x :=
  supported_iff check_3e9bab3be2d2_41 x
example : tests check_3e9bab3be2d2_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3e9bab3be2d2_42 : Rule := ⟨"3e9bab3be2d2_42", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3e9bab3be2d2_42 (x : Evidence) :
    review check_3e9bab3be2d2_42 x = .follow ↔ supported check_3e9bab3be2d2_42 x :=
  supported_iff check_3e9bab3be2d2_42 x
example : tests check_3e9bab3be2d2_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文节选
第二十条（节选）　违反本规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_c3bd49e4f748_20 : Rule := ⟨"c3bd49e4f748_20", .regulations, "违反本规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c3bd49e4f748_20 (x : Evidence) :
    review check_c3bd49e4f748_20 x = .follow ↔ supported check_c3bd49e4f748_20 x :=
  supported_iff check_c3bd49e4f748_20 x
example : tests check_c3bd49e4f748_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第二十条（节选）　违反本条例规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_32ac79206290_20 : Rule := ⟨"32ac79206290_20", .regulations, "违反本条例规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_32ac79206290_20 (x : Evidence) :
    review check_32ac79206290_20 x = .follow ↔ supported check_32ac79206290_20 x :=
  supported_iff check_32ac79206290_20 x
example : tests check_32ac79206290_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_52420e97313a_38 : Rule := ⟨"52420e97313a_38", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_52420e97313a_38 (x : Evidence) :
    review check_52420e97313a_38 x = .follow ↔ supported check_52420e97313a_38 x :=
  supported_iff check_52420e97313a_38 x
example : tests check_52420e97313a_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
