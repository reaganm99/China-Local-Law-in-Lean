import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f239a5ad7142_29 : Rule := ⟨"f239a5ad7142_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f239a5ad7142_29 (x : Evidence) :
    review check_f239a5ad7142_29 x = .follow ↔ supported check_f239a5ad7142_29 x :=
  supported_iff check_f239a5ad7142_29 x
example : tests check_f239a5ad7142_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f239a5ad7142_35 : Rule := ⟨"f239a5ad7142_35", .criminal, "构成犯罪的"⟩
theorem rule_f239a5ad7142_35 (x : Evidence) :
    review check_f239a5ad7142_35 x = .criminal ↔ supported check_f239a5ad7142_35 x :=
  supported_iff check_f239a5ad7142_35 x
example : tests check_f239a5ad7142_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_845971afebf1_35 : Rule := ⟨"845971afebf1_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_845971afebf1_35 (x : Evidence) :
    review check_845971afebf1_35 x = .follow ↔ supported check_845971afebf1_35 x :=
  supported_iff check_845971afebf1_35 x
example : tests check_845971afebf1_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_845971afebf1_39 : Rule := ⟨"845971afebf1_39", .criminal, "构成犯罪的"⟩
theorem rule_845971afebf1_39 (x : Evidence) :
    review check_845971afebf1_39 x = .criminal ↔ supported check_845971afebf1_39 x :=
  supported_iff check_845971afebf1_39 x
example : tests check_845971afebf1_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第三十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a1349aab887a_39 : Rule := ⟨"a1349aab887a_39", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_a1349aab887a_39 (x : Evidence) :
    review check_a1349aab887a_39 x = .follow ↔ supported check_a1349aab887a_39 x :=
  supported_iff check_a1349aab887a_39 x
example : tests check_a1349aab887a_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_efa1d446a626_50 : Rule := ⟨"efa1d446a626_50", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_efa1d446a626_50 (x : Evidence) :
    review check_efa1d446a626_50 x = .follow ↔ supported check_efa1d446a626_50 x :=
  supported_iff check_efa1d446a626_50 x
example : tests check_efa1d446a626_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_efa1d446a626_61 : Rule := ⟨"efa1d446a626_61", .criminal, "构成犯罪的"⟩
theorem rule_efa1d446a626_61 (x : Evidence) :
    review check_efa1d446a626_61 x = .criminal ↔ supported check_efa1d446a626_61 x :=
  supported_iff check_efa1d446a626_61 x
example : tests check_efa1d446a626_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_18b744163704_35 : Rule := ⟨"18b744163704_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_18b744163704_35 (x : Evidence) :
    review check_18b744163704_35 x = .follow ↔ supported check_18b744163704_35 x :=
  supported_iff check_18b744163704_35 x
example : tests check_18b744163704_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第三十条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_79bd50ab3973_30 : Rule := ⟨"79bd50ab3973_30", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_79bd50ab3973_30 (x : Evidence) :
    review check_79bd50ab3973_30 x = .follow ↔ supported check_79bd50ab3973_30 x :=
  supported_iff check_79bd50ab3973_30 x
example : tests check_79bd50ab3973_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_79bd50ab3973_34 : Rule := ⟨"79bd50ab3973_34", .criminal, "构成犯罪的"⟩
theorem rule_79bd50ab3973_34 (x : Evidence) :
    review check_79bd50ab3973_34 x = .criminal ↔ supported check_79bd50ab3973_34 x :=
  supported_iff check_79bd50ab3973_34 x
example : tests check_79bd50ab3973_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_720f7a871de1_27 : Rule := ⟨"720f7a871de1_27", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_720f7a871de1_27 (x : Evidence) :
    review check_720f7a871de1_27 x = .follow ↔ supported check_720f7a871de1_27 x :=
  supported_iff check_720f7a871de1_27 x
example : tests check_720f7a871de1_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_720f7a871de1_32 : Rule := ⟨"720f7a871de1_32", .criminal, "构成犯罪的"⟩
theorem rule_720f7a871de1_32 (x : Evidence) :
    review check_720f7a871de1_32 x = .criminal ↔ supported check_720f7a871de1_32 x :=
  supported_iff check_720f7a871de1_32 x
example : tests check_720f7a871de1_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第三十四条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6ac9d1651f08_34 : Rule := ⟨"6ac9d1651f08_34", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_6ac9d1651f08_34 (x : Evidence) :
    review check_6ac9d1651f08_34 x = .follow ↔ supported check_6ac9d1651f08_34 x :=
  supported_iff check_6ac9d1651f08_34 x
example : tests check_6ac9d1651f08_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ac9d1651f08_39 : Rule := ⟨"6ac9d1651f08_39", .criminal, "构成犯罪的"⟩
theorem rule_6ac9d1651f08_39 (x : Evidence) :
    review check_6ac9d1651f08_39 x = .criminal ↔ supported check_6ac9d1651f08_39 x :=
  supported_iff check_6ac9d1651f08_39 x
example : tests check_6ac9d1651f08_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2e4ec1da35e5_36 : Rule := ⟨"2e4ec1da35e5_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2e4ec1da35e5_36 (x : Evidence) :
    review check_2e4ec1da35e5_36 x = .follow ↔ supported check_2e4ec1da35e5_36 x :=
  supported_iff check_2e4ec1da35e5_36 x
example : tests check_2e4ec1da35e5_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
