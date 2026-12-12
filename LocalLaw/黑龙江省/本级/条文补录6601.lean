import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第二十四条（节选）　业主委员会未按照规定组织召开业主大会会议的，由街道办事处或者乡镇人民政府责令限期召开；
机关承办候选逐项核对
-/
def check_e2ed5c52b1e0_24 : Rule :=
  ⟨"业主委员会未按照规定组织召开业主大会会议的，", "街道办事处", "乡镇人民政府", "责令限期召开"⟩
theorem rule_e2ed5c52b1e0_24 (e : Evidence) :
    review check_e2ed5c52b1e0_24 e = .found ↔ (e check_e2ed5c52b1e0_24).applicable = .yes ∧
      (documented check_e2ed5c52b1e0_24 e check_e2ed5c52b1e0_24.first ∨ documented check_e2ed5c52b1e0_24 e check_e2ed5c52b1e0_24.second) :=
  found_iff check_e2ed5c52b1e0_24 e
example : tests check_e2ed5c52b1e0_24 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第六十条（节选）　违反本条例规定，应当给予行政处罚的行为，由旅游主管部门或者相关行政主管部门依照《中华人民共和国旅游法》及相关法律、法规等规定执行。
机关承办候选逐项核对
-/
def check_1d49744e4d96_60 : Rule :=
  ⟨"违反本条例规定，应当给予行政处罚的行为，", "旅游主管部门", "相关行政主管部门", "依照《中华人民共和国旅游法》及相关法律、法规等规定执行"⟩
theorem rule_1d49744e4d96_60 (e : Evidence) :
    review check_1d49744e4d96_60 e = .found ↔ (e check_1d49744e4d96_60).applicable = .yes ∧
      (documented check_1d49744e4d96_60 e check_1d49744e4d96_60.first ∨ documented check_1d49744e4d96_60 e check_1d49744e4d96_60.second) :=
  found_iff check_1d49744e4d96_60 e
example : tests check_1d49744e4d96_60 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第十六条（节选）　物价监督检查人员玩忽职守、徇私舞弊的，由其单位或者上级主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_5381e953ac77_16 : Rule :=
  ⟨"物价监督检查人员玩忽职守、徇私舞弊的，", "其单位", "上级主管部门", "给予行政处分"⟩
theorem rule_5381e953ac77_16 (e : Evidence) :
    review check_5381e953ac77_16 e = .found ↔ (e check_5381e953ac77_16).applicable = .yes ∧
      (documented check_5381e953ac77_16 e check_5381e953ac77_16.first ∨ documented check_5381e953ac77_16 e check_5381e953ac77_16.second) :=
  found_iff check_5381e953ac77_16 e
example : tests check_5381e953ac77_16 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第三十七条（节选）　工商行政管理部门或者其他有关部门工作人员滥用职权、徇私舞弊、玩忽职守、索贿受贿尚未构成犯罪的，由所在单位或者上级主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_edfff2d48ad5_37 : Rule :=
  ⟨"工商行政管理部门或者其他有关部门工作人员滥用职权、徇私舞弊、玩忽职守、索贿受贿尚未构成犯罪的，", "所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_edfff2d48ad5_37 (e : Evidence) :
    review check_edfff2d48ad5_37 e = .found ↔ (e check_edfff2d48ad5_37).applicable = .yes ∧
      (documented check_edfff2d48ad5_37 e check_edfff2d48ad5_37.first ∨ documented check_edfff2d48ad5_37 e check_edfff2d48ad5_37.second) :=
  found_iff check_edfff2d48ad5_37 e
example : tests check_edfff2d48ad5_37 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第四十五条（节选）　司法鉴定机构违反司法鉴定收费规定的，由司法行政部门或者价格主管部门依法给予处罚。
机关承办候选逐项核对
-/
def check_a7757cac9279_45 : Rule :=
  ⟨"司法鉴定机构违反司法鉴定收费规定的，", "司法行政部门", "价格主管部门", "依法给予处罚"⟩
theorem rule_a7757cac9279_45 (e : Evidence) :
    review check_a7757cac9279_45 e = .found ↔ (e check_a7757cac9279_45).applicable = .yes ∧
      (documented check_a7757cac9279_45 e check_a7757cac9279_45.first ∨ documented check_a7757cac9279_45 e check_a7757cac9279_45.second) :=
  found_iff check_a7757cac9279_45 e
example : tests check_a7757cac9279_45 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第三十五条（节选）　违反本条例第十五条规定，擅自改变公有房产用途的，由房产主管部门或有关主管部门依法予以处罚。
机关承办候选逐项核对
-/
def check_3cb78e362f64_35 : Rule :=
  ⟨"违反本条例第十五条规定，擅自改变公有房产用途的，", "房产主管部门", "有关主管部门", "依法予以处罚"⟩
theorem rule_3cb78e362f64_35 (e : Evidence) :
    review check_3cb78e362f64_35 e = .found ↔ (e check_3cb78e362f64_35).applicable = .yes ∧
      (documented check_3cb78e362f64_35 e check_3cb78e362f64_35.first ∨ documented check_3cb78e362f64_35 e check_3cb78e362f64_35.second) :=
  found_iff check_3cb78e362f64_35 e
example : tests check_3cb78e362f64_35 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第四十三条（节选）　违反本办法第二十三条第一款规定，政府及有关部门没有采取措施推行和落实生育保险制度并为贫困妇女提供必要的生育救助的，由上级政府或者上级主管部门责令改正。
机关承办候选逐项核对
-/
def check_2e9ac0e0265f_43 : Rule :=
  ⟨"违反本办法第二十三条第一款规定，政府及有关部门没有采取措施推行和落实生育保险制度并为贫困妇女提供必要的生育救助的，", "上级政府", "上级主管部门", "责令改正"⟩
theorem rule_2e9ac0e0265f_43 (e : Evidence) :
    review check_2e9ac0e0265f_43 e = .found ↔ (e check_2e9ac0e0265f_43).applicable = .yes ∧
      (documented check_2e9ac0e0265f_43 e check_2e9ac0e0265f_43.first ∨ documented check_2e9ac0e0265f_43 e check_2e9ac0e0265f_43.second) :=
  found_iff check_2e9ac0e0265f_43 e
example : tests check_2e9ac0e0265f_43 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第六十五条（节选）　违反本条例第四十三条规定的，由城市执法部门或者相关部门予以清理和处罚。
机关承办候选逐项核对
-/
def check_8e306630cda0_65 : Rule :=
  ⟨"违反本条例第四十三条规定的，", "城市执法部门", "相关部门", "予以清理和处罚"⟩
theorem rule_8e306630cda0_65 (e : Evidence) :
    review check_8e306630cda0_65 e = .found ↔ (e check_8e306630cda0_65).applicable = .yes ∧
      (documented check_8e306630cda0_65 e check_8e306630cda0_65.first ∨ documented check_8e306630cda0_65 e check_8e306630cda0_65.second) :=
  found_iff check_8e306630cda0_65 e
example : tests check_8e306630cda0_65 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第五十二条（节选）　教育部门的工作人员未查验卫生保健合格证而批准开办幼儿园的，由其所在单位或者有关主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_2faecfb8e650_52 : Rule :=
  ⟨"教育部门的工作人员未查验卫生保健合格证而批准开办幼儿园的，", "其所在单位", "有关主管部门", "给予行政处分"⟩
theorem rule_2faecfb8e650_52 (e : Evidence) :
    review check_2faecfb8e650_52 e = .found ↔ (e check_2faecfb8e650_52).applicable = .yes ∧
      (documented check_2faecfb8e650_52 e check_2faecfb8e650_52.first ∨ documented check_2faecfb8e650_52 e check_2faecfb8e650_52.second) :=
  found_iff check_2faecfb8e650_52 e
example : tests check_2faecfb8e650_52 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第三十七条（节选）　违反本条例规定，水上搜救指挥中心及其工作人员在水上搜寻救助工作中不履行法定职责或者滥用职权、玩忽职守、徇私舞弊的，由其上级行政机关或者监察机关责令改正，
机关承办候选逐项核对
-/
def check_918676760e8d_37 : Rule :=
  ⟨"违反本条例规定，水上搜救指挥中心及其工作人员在水上搜寻救助工作中不履行法定职责或者滥用职权、玩忽职守、徇私舞弊的，", "其上级行政机关", "监察机关", "责令改正"⟩
theorem rule_918676760e8d_37 (e : Evidence) :
    review check_918676760e8d_37 e = .found ↔ (e check_918676760e8d_37).applicable = .yes ∧
      (documented check_918676760e8d_37 e check_918676760e8d_37.first ∨ documented check_918676760e8d_37 e check_918676760e8d_37.second) :=
  found_iff check_918676760e8d_37 e
example : tests check_918676760e8d_37 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第四十六条（节选）　违反本条例规定，未履行法定职责的，由上级行政机关或者有关部门予以通报批评，
机关承办候选逐项核对
-/
def check_5fb3084b58f7_46 : Rule :=
  ⟨"违反本条例规定，未履行法定职责的，", "上级行政机关", "有关部门", "予以通报批评"⟩
theorem rule_5fb3084b58f7_46 (e : Evidence) :
    review check_5fb3084b58f7_46 e = .found ↔ (e check_5fb3084b58f7_46).applicable = .yes ∧
      (documented check_5fb3084b58f7_46 e check_5fb3084b58f7_46.first ∨ documented check_5fb3084b58f7_46 e check_5fb3084b58f7_46.second) :=
  found_iff check_5fb3084b58f7_46 e
example : tests check_5fb3084b58f7_46 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第六十条（节选）　科学技术人员抄袭、剽窃他人知识产权和其他科学技术成果权，或者在科学技术活动中弄虚作假的，由所在单位或者单位主管机关责令改正，
机关承办候选逐项核对
-/
def check_93e5f2919bfa_60 : Rule :=
  ⟨"科学技术人员抄袭、剽窃他人知识产权和其他科学技术成果权，或者在科学技术活动中弄虚作假的，", "所在单位", "单位主管机关", "责令改正"⟩
theorem rule_93e5f2919bfa_60 (e : Evidence) :
    review check_93e5f2919bfa_60 e = .found ↔ (e check_93e5f2919bfa_60).applicable = .yes ∧
      (documented check_93e5f2919bfa_60 e check_93e5f2919bfa_60.first ∨ documented check_93e5f2919bfa_60 e check_93e5f2919bfa_60.second) :=
  found_iff check_93e5f2919bfa_60 e
example : tests check_93e5f2919bfa_60 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第三十九条（节选）　行政执法机关及其行政执法人员不履行法定职责或者违反本条例规定，由有权机关或者监察机关责令改正，
机关承办候选逐项核对
-/
def check_ab04127999c6_39 : Rule :=
  ⟨"行政执法机关及其行政执法人员不履行法定职责或者违反本条例规定，", "有权机关", "监察机关", "责令改正"⟩
theorem rule_ab04127999c6_39 (e : Evidence) :
    review check_ab04127999c6_39 e = .found ↔ (e check_ab04127999c6_39).applicable = .yes ∧
      (documented check_ab04127999c6_39 e check_ab04127999c6_39.first ∨ documented check_ab04127999c6_39 e check_ab04127999c6_39.second) :=
  found_iff check_ab04127999c6_39 e
example : tests check_ab04127999c6_39 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第六十三条（节选）　行政机关违反收费规定的，由上级行政机关或者有权机关责令改正并限期退还非法收取的费用；
机关承办候选逐项核对
-/
def check_5c0b07f7e66c_63 : Rule :=
  ⟨"行政机关违反收费规定的，", "上级行政机关", "有权机关", "责令改正并限期退还非法收取的费用"⟩
theorem rule_5c0b07f7e66c_63 (e : Evidence) :
    review check_5c0b07f7e66c_63 e = .found ↔ (e check_5c0b07f7e66c_63).applicable = .yes ∧
      (documented check_5c0b07f7e66c_63 e check_5c0b07f7e66c_63.first ∨ documented check_5c0b07f7e66c_63 e check_5c0b07f7e66c_63.second) :=
  found_iff check_5c0b07f7e66c_63 e
example : tests check_5c0b07f7e66c_63 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
