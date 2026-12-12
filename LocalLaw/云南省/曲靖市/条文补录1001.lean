import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05e5cb713eb2_47 : Rule := ⟨"05e5cb713eb2_47", .criminal, "构成犯罪的"⟩
theorem rule_05e5cb713eb2_47 (x : Evidence) :
    review check_05e5cb713eb2_47 x = .criminal ↔ supported check_05e5cb713eb2_47 x :=
  supported_iff check_05e5cb713eb2_47 x
example : tests check_05e5cb713eb2_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_05e5cb713eb2_51 : Rule := ⟨"05e5cb713eb2_51", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_05e5cb713eb2_51 (x : Evidence) :
    review check_05e5cb713eb2_51 x = .follow ↔ supported check_05e5cb713eb2_51 x :=
  supported_iff check_05e5cb713eb2_51 x
example : tests check_05e5cb713eb2_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第五十三条（节选）　违反本条例的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_4a84919ae7a7_53 : Rule := ⟨"4a84919ae7a7_53", .regulations, "违反本条例的行为，法律、法规已有规定的"⟩
theorem rule_4a84919ae7a7_53 (x : Evidence) :
    review check_4a84919ae7a7_53 x = .follow ↔ supported check_4a84919ae7a7_53 x :=
  supported_iff check_4a84919ae7a7_53 x
example : tests check_4a84919ae7a7_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb872867fa85_33 : Rule := ⟨"cb872867fa85_33", .criminal, "构成犯罪的"⟩
theorem rule_cb872867fa85_33 (x : Evidence) :
    review check_cb872867fa85_33 x = .criminal ↔ supported check_cb872867fa85_33 x :=
  supported_iff check_cb872867fa85_33 x
example : tests check_cb872867fa85_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d9f392250866_27 : Rule := ⟨"d9f392250866_27", .criminal, "构成犯罪的"⟩
theorem rule_d9f392250866_27 (x : Evidence) :
    review check_d9f392250866_27 x = .criminal ↔ supported check_d9f392250866_27 x :=
  supported_iff check_d9f392250866_27 x
example : tests check_d9f392250866_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_619024c77c1d_31 : Rule := ⟨"619024c77c1d_31", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_619024c77c1d_31 (x : Evidence) :
    review check_619024c77c1d_31 x = .follow ↔ supported check_619024c77c1d_31 x :=
  supported_iff check_619024c77c1d_31 x
example : tests check_619024c77c1d_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa0101900a5b_31 : Rule := ⟨"aa0101900a5b_31", .criminal, "构成犯罪的"⟩
theorem rule_aa0101900a5b_31 (x : Evidence) :
    review check_aa0101900a5b_31 x = .criminal ↔ supported check_aa0101900a5b_31 x :=
  supported_iff check_aa0101900a5b_31 x
example : tests check_aa0101900a5b_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_aa0101900a5b_32 : Rule := ⟨"aa0101900a5b_32", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_aa0101900a5b_32 (x : Evidence) :
    review check_aa0101900a5b_32 x = .follow ↔ supported check_aa0101900a5b_32 x :=
  supported_iff check_aa0101900a5b_32 x
example : tests check_aa0101900a5b_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa0101900a5b_33 : Rule := ⟨"aa0101900a5b_33", .criminal, "构成犯罪的"⟩
theorem rule_aa0101900a5b_33 (x : Evidence) :
    review check_aa0101900a5b_33 x = .criminal ↔ supported check_aa0101900a5b_33 x :=
  supported_iff check_aa0101900a5b_33 x
example : tests check_aa0101900a5b_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d30f74bd1776_25 : Rule := ⟨"d30f74bd1776_25", .criminal, "构成犯罪的"⟩
theorem rule_d30f74bd1776_25 (x : Evidence) :
    review check_d30f74bd1776_25 x = .criminal ↔ supported check_d30f74bd1776_25 x :=
  supported_iff check_d30f74bd1776_25 x
example : tests check_d30f74bd1776_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
