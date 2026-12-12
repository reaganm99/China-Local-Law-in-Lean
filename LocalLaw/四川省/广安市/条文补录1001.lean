import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b074ccfd5f01_36 : Rule := ⟨"b074ccfd5f01_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b074ccfd5f01_36 (x : Evidence) :
    review check_b074ccfd5f01_36 x = .follow ↔ supported check_b074ccfd5f01_36 x :=
  supported_iff check_b074ccfd5f01_36 x
example : tests check_b074ccfd5f01_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广安市城市公共汽车客运安全规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7988f1c82422
原文节选
第九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c036ffcaf24_9 : Rule := ⟨"8c036ffcaf24_9", .criminal, "构成犯罪的"⟩
theorem rule_8c036ffcaf24_9 (x : Evidence) :
    review check_8c036ffcaf24_9 x = .criminal ↔ supported check_8c036ffcaf24_9 x :=
  supported_iff check_8c036ffcaf24_9 x
example : tests check_8c036ffcaf24_9 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95a3f9332520_43 : Rule := ⟨"95a3f9332520_43", .criminal, "构成犯罪的"⟩
theorem rule_95a3f9332520_43 (x : Evidence) :
    review check_95a3f9332520_43 x = .criminal ↔ supported check_95a3f9332520_43 x :=
  supported_iff check_95a3f9332520_43 x
example : tests check_95a3f9332520_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95a3f9332520_47 : Rule := ⟨"95a3f9332520_47", .criminal, "构成犯罪的"⟩
theorem rule_95a3f9332520_47 (x : Evidence) :
    review check_95a3f9332520_47 x = .criminal ↔ supported check_95a3f9332520_47 x :=
  supported_iff check_95a3f9332520_47 x
example : tests check_95a3f9332520_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_74345f4028a3_34 : Rule := ⟨"74345f4028a3_34", .criminal, "构成犯罪的"⟩
theorem rule_74345f4028a3_34 (x : Evidence) :
    review check_74345f4028a3_34 x = .criminal ↔ supported check_74345f4028a3_34 x :=
  supported_iff check_74345f4028a3_34 x
example : tests check_74345f4028a3_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5e4999fb96d6_30 : Rule := ⟨"5e4999fb96d6_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5e4999fb96d6_30 (x : Evidence) :
    review check_5e4999fb96d6_30 x = .follow ↔ supported check_5e4999fb96d6_30 x :=
  supported_iff check_5e4999fb96d6_30 x
example : tests check_5e4999fb96d6_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9e301db3516_33 : Rule := ⟨"f9e301db3516_33", .criminal, "构成犯罪的"⟩
theorem rule_f9e301db3516_33 (x : Evidence) :
    review check_f9e301db3516_33 x = .criminal ↔ supported check_f9e301db3516_33 x :=
  supported_iff check_f9e301db3516_33 x
example : tests check_f9e301db3516_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6d672fd32cbf_32 : Rule := ⟨"6d672fd32cbf_32", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_6d672fd32cbf_32 (x : Evidence) :
    review check_6d672fd32cbf_32 x = .follow ↔ supported check_6d672fd32cbf_32 x :=
  supported_iff check_6d672fd32cbf_32 x
example : tests check_6d672fd32cbf_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_23d23624f703_51 : Rule := ⟨"23d23624f703_51", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_23d23624f703_51 (x : Evidence) :
    review check_23d23624f703_51 x = .follow ↔ supported check_23d23624f703_51 x :=
  supported_iff check_23d23624f703_51 x
example : tests check_23d23624f703_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
