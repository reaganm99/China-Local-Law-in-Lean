import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_35e5170346a1_25 : Rule := ⟨"35e5170346a1_25", .criminal, "构成犯罪的"⟩
theorem rule_35e5170346a1_25 (x : Evidence) :
    review check_35e5170346a1_25 x = .criminal ↔ supported check_35e5170346a1_25 x :=
  supported_iff check_35e5170346a1_25 x
example : tests check_35e5170346a1_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b649b4c03e2e_43 : Rule := ⟨"b649b4c03e2e_43", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_b649b4c03e2e_43 (x : Evidence) :
    review check_b649b4c03e2e_43 x = .follow ↔ supported check_b649b4c03e2e_43 x :=
  supported_iff check_b649b4c03e2e_43 x
example : tests check_b649b4c03e2e_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_909a72c6ec99_22 : Rule := ⟨"909a72c6ec99_22", .criminal, "构成犯罪的"⟩
theorem rule_909a72c6ec99_22 (x : Evidence) :
    review check_909a72c6ec99_22 x = .criminal ↔ supported check_909a72c6ec99_22 x :=
  supported_iff check_909a72c6ec99_22 x
example : tests check_909a72c6ec99_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_909a72c6ec99_23 : Rule := ⟨"909a72c6ec99_23", .criminal, "构成犯罪的"⟩
theorem rule_909a72c6ec99_23 (x : Evidence) :
    review check_909a72c6ec99_23 x = .criminal ↔ supported check_909a72c6ec99_23 x :=
  supported_iff check_909a72c6ec99_23 x
example : tests check_909a72c6ec99_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52ca4ea54e95_22 : Rule := ⟨"52ca4ea54e95_22", .criminal, "构成犯罪的"⟩
theorem rule_52ca4ea54e95_22 (x : Evidence) :
    review check_52ca4ea54e95_22 x = .criminal ↔ supported check_52ca4ea54e95_22 x :=
  supported_iff check_52ca4ea54e95_22 x
example : tests check_52ca4ea54e95_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第二十二条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_771c1fab33d0_22 : Rule := ⟨"771c1fab33d0_22", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_771c1fab33d0_22 (x : Evidence) :
    review check_771c1fab33d0_22 x = .follow ↔ supported check_771c1fab33d0_22 x :=
  supported_iff check_771c1fab33d0_22 x
example : tests check_771c1fab33d0_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_811d9e33df94_34 : Rule := ⟨"811d9e33df94_34", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_811d9e33df94_34 (x : Evidence) :
    review check_811d9e33df94_34 x = .follow ↔ supported check_811d9e33df94_34 x :=
  supported_iff check_811d9e33df94_34 x
example : tests check_811d9e33df94_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_811d9e33df94_35 : Rule := ⟨"811d9e33df94_35", .criminal, "构成犯罪的"⟩
theorem rule_811d9e33df94_35 (x : Evidence) :
    review check_811d9e33df94_35 x = .criminal ↔ supported check_811d9e33df94_35 x :=
  supported_iff check_811d9e33df94_35 x
example : tests check_811d9e33df94_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ad708deb756c_25 : Rule := ⟨"ad708deb756c_25", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ad708deb756c_25 (x : Evidence) :
    review check_ad708deb756c_25 x = .follow ↔ supported check_ad708deb756c_25 x :=
  supported_iff check_ad708deb756c_25 x
example : tests check_ad708deb756c_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ad708deb756c_29 : Rule := ⟨"ad708deb756c_29", .criminal, "构成犯罪的"⟩
theorem rule_ad708deb756c_29 (x : Evidence) :
    review check_ad708deb756c_29 x = .criminal ↔ supported check_ad708deb756c_29 x :=
  supported_iff check_ad708deb756c_29 x
example : tests check_ad708deb756c_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3bc1c66bd82d_35 : Rule := ⟨"3bc1c66bd82d_35", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_3bc1c66bd82d_35 (x : Evidence) :
    review check_3bc1c66bd82d_35 x = .follow ↔ supported check_3bc1c66bd82d_35 x :=
  supported_iff check_3bc1c66bd82d_35 x
example : tests check_3bc1c66bd82d_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文节选
第十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_84e558ed9ea2_18 : Rule := ⟨"84e558ed9ea2_18", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_84e558ed9ea2_18 (x : Evidence) :
    review check_84e558ed9ea2_18 x = .follow ↔ supported check_84e558ed9ea2_18 x :=
  supported_iff check_84e558ed9ea2_18 x
example : tests check_84e558ed9ea2_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84e558ed9ea2_19 : Rule := ⟨"84e558ed9ea2_19", .criminal, "构成犯罪的"⟩
theorem rule_84e558ed9ea2_19 (x : Evidence) :
    review check_84e558ed9ea2_19 x = .criminal ↔ supported check_84e558ed9ea2_19 x :=
  supported_iff check_84e558ed9ea2_19 x
example : tests check_84e558ed9ea2_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9cdedb8abc3d_33 : Rule := ⟨"9cdedb8abc3d_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9cdedb8abc3d_33 (x : Evidence) :
    review check_9cdedb8abc3d_33 x = .follow ↔ supported check_9cdedb8abc3d_33 x :=
  supported_iff check_9cdedb8abc3d_33 x
example : tests check_9cdedb8abc3d_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第三十一条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_0a0afbdea6a5_31 : Rule := ⟨"0a0afbdea6a5_31", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_0a0afbdea6a5_31 (x : Evidence) :
    review check_0a0afbdea6a5_31 x = .follow ↔ supported check_0a0afbdea6a5_31 x :=
  supported_iff check_0a0afbdea6a5_31 x
example : tests check_0a0afbdea6a5_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_54c40e0d3ebe_44 : Rule := ⟨"54c40e0d3ebe_44", .criminal, "构成犯罪的"⟩
theorem rule_54c40e0d3ebe_44 (x : Evidence) :
    review check_54c40e0d3ebe_44 x = .criminal ↔ supported check_54c40e0d3ebe_44 x :=
  supported_iff check_54c40e0d3ebe_44 x
example : tests check_54c40e0d3ebe_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d2b66277f2e8_27 : Rule := ⟨"d2b66277f2e8_27", .criminal, "构成犯罪的"⟩
theorem rule_d2b66277f2e8_27 (x : Evidence) :
    review check_d2b66277f2e8_27 x = .criminal ↔ supported check_d2b66277f2e8_27 x :=
  supported_iff check_d2b66277f2e8_27 x
example : tests check_d2b66277f2e8_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第三十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d2b66277f2e8_30 : Rule := ⟨"d2b66277f2e8_30", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_d2b66277f2e8_30 (x : Evidence) :
    review check_d2b66277f2e8_30 x = .follow ↔ supported check_d2b66277f2e8_30 x :=
  supported_iff check_d2b66277f2e8_30 x
example : tests check_d2b66277f2e8_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a85c3729ed7_15 : Rule := ⟨"6a85c3729ed7_15", .criminal, "构成犯罪的"⟩
theorem rule_6a85c3729ed7_15 (x : Evidence) :
    review check_6a85c3729ed7_15 x = .criminal ↔ supported check_6a85c3729ed7_15 x :=
  supported_iff check_6a85c3729ed7_15 x
example : tests check_6a85c3729ed7_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a85c3729ed7_16 : Rule := ⟨"6a85c3729ed7_16", .criminal, "构成犯罪的"⟩
theorem rule_6a85c3729ed7_16 (x : Evidence) :
    review check_6a85c3729ed7_16 x = .criminal ↔ supported check_6a85c3729ed7_16 x :=
  supported_iff check_6a85c3729ed7_16 x
example : tests check_6a85c3729ed7_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
