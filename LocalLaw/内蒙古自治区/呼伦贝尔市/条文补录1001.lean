import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3c4a32e9515_19 : Rule := ⟨"f3c4a32e9515_19", .criminal, "构成犯罪的"⟩
theorem rule_f3c4a32e9515_19 (x : Evidence) :
    review check_f3c4a32e9515_19 x = .criminal ↔ supported check_f3c4a32e9515_19 x :=
  supported_iff check_f3c4a32e9515_19 x
example : tests check_f3c4a32e9515_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_23f7c63f326b_71 : Rule := ⟨"23f7c63f326b_71", .criminal, "构成犯罪的"⟩
theorem rule_23f7c63f326b_71 (x : Evidence) :
    review check_23f7c63f326b_71 x = .criminal ↔ supported check_23f7c63f326b_71 x :=
  supported_iff check_23f7c63f326b_71 x
example : tests check_23f7c63f326b_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52afc730ab25_36 : Rule := ⟨"52afc730ab25_36", .criminal, "构成犯罪的"⟩
theorem rule_52afc730ab25_36 (x : Evidence) :
    review check_52afc730ab25_36 x = .criminal ↔ supported check_52afc730ab25_36 x :=
  supported_iff check_52afc730ab25_36 x
example : tests check_52afc730ab25_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3802efd37c2e_35 : Rule := ⟨"3802efd37c2e_35", .criminal, "构成犯罪的"⟩
theorem rule_3802efd37c2e_35 (x : Evidence) :
    review check_3802efd37c2e_35 x = .criminal ↔ supported check_3802efd37c2e_35 x :=
  supported_iff check_3802efd37c2e_35 x
example : tests check_3802efd37c2e_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_716b915a4f5e_35 : Rule := ⟨"716b915a4f5e_35", .criminal, "构成犯罪的"⟩
theorem rule_716b915a4f5e_35 (x : Evidence) :
    review check_716b915a4f5e_35 x = .criminal ↔ supported check_716b915a4f5e_35 x :=
  supported_iff check_716b915a4f5e_35 x
example : tests check_716b915a4f5e_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_41f11edd2e60_38 : Rule := ⟨"41f11edd2e60_38", .criminal, "构成犯罪的"⟩
theorem rule_41f11edd2e60_38 (x : Evidence) :
    review check_41f11edd2e60_38 x = .criminal ↔ supported check_41f11edd2e60_38 x :=
  supported_iff check_41f11edd2e60_38 x
example : tests check_41f11edd2e60_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d0747b4b4e1d_17 : Rule := ⟨"d0747b4b4e1d_17", .criminal, "构成犯罪的"⟩
theorem rule_d0747b4b4e1d_17 (x : Evidence) :
    review check_d0747b4b4e1d_17 x = .criminal ↔ supported check_d0747b4b4e1d_17 x :=
  supported_iff check_d0747b4b4e1d_17 x
example : tests check_d0747b4b4e1d_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4df1c9f4b6f0_22 : Rule := ⟨"4df1c9f4b6f0_22", .criminal, "构成犯罪的"⟩
theorem rule_4df1c9f4b6f0_22 (x : Evidence) :
    review check_4df1c9f4b6f0_22 x = .criminal ↔ supported check_4df1c9f4b6f0_22 x :=
  supported_iff check_4df1c9f4b6f0_22 x
example : tests check_4df1c9f4b6f0_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cfd7fc1dd184_43 : Rule := ⟨"cfd7fc1dd184_43", .criminal, "构成犯罪的"⟩
theorem rule_cfd7fc1dd184_43 (x : Evidence) :
    review check_cfd7fc1dd184_43 x = .criminal ↔ supported check_cfd7fc1dd184_43 x :=
  supported_iff check_cfd7fc1dd184_43 x
example : tests check_cfd7fc1dd184_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9440267c77ff_40 : Rule := ⟨"9440267c77ff_40", .criminal, "构成犯罪的"⟩
theorem rule_9440267c77ff_40 (x : Evidence) :
    review check_9440267c77ff_40 x = .criminal ↔ supported check_9440267c77ff_40 x :=
  supported_iff check_9440267c77ff_40 x
example : tests check_9440267c77ff_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e6a442b04a8_33 : Rule := ⟨"0e6a442b04a8_33", .criminal, "构成犯罪的"⟩
theorem rule_0e6a442b04a8_33 (x : Evidence) :
    review check_0e6a442b04a8_33 x = .criminal ↔ supported check_0e6a442b04a8_33 x :=
  supported_iff check_0e6a442b04a8_33 x
example : tests check_0e6a442b04a8_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_091e3df74af0_27 : Rule := ⟨"091e3df74af0_27", .criminal, "构成犯罪的"⟩
theorem rule_091e3df74af0_27 (x : Evidence) :
    review check_091e3df74af0_27 x = .criminal ↔ supported check_091e3df74af0_27 x :=
  supported_iff check_091e3df74af0_27 x
example : tests check_091e3df74af0_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
