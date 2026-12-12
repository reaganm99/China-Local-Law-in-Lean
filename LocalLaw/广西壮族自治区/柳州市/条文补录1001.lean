import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规另有法律责任规定的，从其规定。
法律法规转致
-/
def check_26db3c0682d0_48 : Rule := ⟨"26db3c0682d0_48", .regulations, "违反本条例规定的行为，法律、法规另有法律责任规定的"⟩
theorem rule_26db3c0682d0_48 (x : Evidence) :
    review check_26db3c0682d0_48 x = .follow ↔ supported check_26db3c0682d0_48 x :=
  supported_iff check_26db3c0682d0_48 x
example : tests check_26db3c0682d0_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fdcc39418e9d_36 : Rule := ⟨"fdcc39418e9d_36", .criminal, "构成犯罪的"⟩
theorem rule_fdcc39418e9d_36 (x : Evidence) :
    review check_fdcc39418e9d_36 x = .criminal ↔ supported check_fdcc39418e9d_36 x :=
  supported_iff check_fdcc39418e9d_36 x
example : tests check_fdcc39418e9d_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6182c57cd7c0_30 : Rule := ⟨"6182c57cd7c0_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_6182c57cd7c0_30 (x : Evidence) :
    review check_6182c57cd7c0_30 x = .follow ↔ supported check_6182c57cd7c0_30 x :=
  supported_iff check_6182c57cd7c0_30 x
example : tests check_6182c57cd7c0_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6182c57cd7c0_37 : Rule := ⟨"6182c57cd7c0_37", .criminal, "构成犯罪的"⟩
theorem rule_6182c57cd7c0_37 (x : Evidence) :
    review check_6182c57cd7c0_37 x = .criminal ↔ supported check_6182c57cd7c0_37 x :=
  supported_iff check_6182c57cd7c0_37 x
example : tests check_6182c57cd7c0_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9134ee6f3886_51 : Rule := ⟨"9134ee6f3886_51", .criminal, "构成犯罪的"⟩
theorem rule_9134ee6f3886_51 (x : Evidence) :
    review check_9134ee6f3886_51 x = .criminal ↔ supported check_9134ee6f3886_51 x :=
  supported_iff check_9134ee6f3886_51 x
example : tests check_9134ee6f3886_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5515cb2c5de3_50 : Rule := ⟨"5515cb2c5de3_50", .criminal, "构成犯罪的"⟩
theorem rule_5515cb2c5de3_50 (x : Evidence) :
    review check_5515cb2c5de3_50 x = .criminal ↔ supported check_5515cb2c5de3_50 x :=
  supported_iff check_5515cb2c5de3_50 x
example : tests check_5515cb2c5de3_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ced97e37df00_50 : Rule := ⟨"ced97e37df00_50", .criminal, "构成犯罪的"⟩
theorem rule_ced97e37df00_50 (x : Evidence) :
    review check_ced97e37df00_50 x = .criminal ↔ supported check_ced97e37df00_50 x :=
  supported_iff check_ced97e37df00_50 x
example : tests check_ced97e37df00_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eea38aadb2d2_38 : Rule := ⟨"eea38aadb2d2_38", .criminal, "构成犯罪的"⟩
theorem rule_eea38aadb2d2_38 (x : Evidence) :
    review check_eea38aadb2d2_38 x = .criminal ↔ supported check_eea38aadb2d2_38 x :=
  supported_iff check_eea38aadb2d2_38 x
example : tests check_eea38aadb2d2_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc52fb5af7e9_22 : Rule := ⟨"fc52fb5af7e9_22", .criminal, "构成犯罪的"⟩
theorem rule_fc52fb5af7e9_22 (x : Evidence) :
    review check_fc52fb5af7e9_22 x = .criminal ↔ supported check_fc52fb5af7e9_22 x :=
  supported_iff check_fc52fb5af7e9_22 x
example : tests check_fc52fb5af7e9_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文节选
第二十三条（节选）　违反本规定规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_fc52fb5af7e9_23 : Rule := ⟨"fc52fb5af7e9_23", .regulations, "违反本规定规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_fc52fb5af7e9_23 (x : Evidence) :
    review check_fc52fb5af7e9_23 x = .follow ↔ supported check_fc52fb5af7e9_23 x :=
  supported_iff check_fc52fb5af7e9_23 x
example : tests check_fc52fb5af7e9_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
