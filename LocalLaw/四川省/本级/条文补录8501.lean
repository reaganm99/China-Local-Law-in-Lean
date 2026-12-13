import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第二条（节选）　本条例适用于天府新区的规划、建设、管理、服务等活动。
直接适用与事项核对
-/
def check_58ca21d3338a_2 : Rule :=
  ⟨none, "天府新区的规划、建设、管理、服务等活动", .direct, "本条例", false⟩
theorem rule_58ca21d3338a_2 (e : Evidence) :
    review check_58ca21d3338a_2 e = expected check_58ca21d3338a_2 ↔ applies check_58ca21d3338a_2 e :=
  conclusion_iff check_58ca21d3338a_2 e
example : tests check_58ca21d3338a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第二条（节选）　四川省行政区域内中小企业促进工作，适用本实施办法。
直接适用与事项核对
-/
def check_34ba5e16deec_2 : Rule :=
  ⟨none, "四川省行政区域内中小企业促进工作", .direct, "本实施办法", false⟩
theorem rule_34ba5e16deec_2 (e : Evidence) :
    review check_34ba5e16deec_2 e = expected check_34ba5e16deec_2 ↔ applies check_34ba5e16deec_2 e :=
  conclusion_iff check_34ba5e16deec_2 e
example : tests check_34ba5e16deec_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第二条（节选）　四川省行政区域内公路的规划、建设、养护、收费、使用以及其他相关活动适用本实施办法。
直接适用与事项核对
-/
def check_2767d51d3de0_2 : Rule :=
  ⟨none, "四川省行政区域内公路的规划、建设、养护、收费、使用以及其他相关活动", .direct, "本实施办法", false⟩
theorem rule_2767d51d3de0_2 (e : Evidence) :
    review check_2767d51d3de0_2 e = expected check_2767d51d3de0_2 ↔ applies check_2767d51d3de0_2 e :=
  conclusion_iff check_2767d51d3de0_2 e
example : tests check_2767d51d3de0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第二条（节选）　四川省行政区域内的农村土地承包经营及相关管理活动，适用本实施办法。
直接适用与事项核对
-/
def check_80fe59cdfa5f_2 : Rule :=
  ⟨none, "四川省行政区域内的农村土地承包经营及相关管理活动", .direct, "本实施办法", false⟩
theorem rule_80fe59cdfa5f_2 (e : Evidence) :
    review check_80fe59cdfa5f_2 e = expected check_80fe59cdfa5f_2 ↔ applies check_80fe59cdfa5f_2 e :=
  conclusion_iff check_80fe59cdfa5f_2 e
example : tests check_80fe59cdfa5f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第二条（节选）　四川省行政区域内农民专业合作社的运行、指导、服务、管理等活动适用本办法。
直接适用与事项核对
-/
def check_9c84d3cee64d_2 : Rule :=
  ⟨none, "四川省行政区域内农民专业合作社的运行、指导、服务、管理等活动", .direct, "本办法", false⟩
theorem rule_9c84d3cee64d_2 (e : Evidence) :
    review check_9c84d3cee64d_2 e = expected check_9c84d3cee64d_2 ↔ applies check_9c84d3cee64d_2 e :=
  conclusion_iff check_9c84d3cee64d_2 e
example : tests check_9c84d3cee64d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第二条（节选）　本实施办法适用于台湾同胞投资者在四川省投资。
直接适用与事项核对
-/
def check_831bb188b522_2 : Rule :=
  ⟨none, "台湾同胞投资者在四川省投资", .direct, "本实施办法", false⟩
theorem rule_831bb188b522_2 (e : Evidence) :
    review check_831bb188b522_2 e = expected check_831bb188b522_2 ↔ applies check_831bb188b522_2 e :=
  conclusion_iff check_831bb188b522_2 e
example : tests check_831bb188b522_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第二条（节选）　四川省行政区域内土地的保护、开发、利用及相关监督管理活动，适用本实施办法。
直接适用与事项核对
-/
def check_151546df6503_2 : Rule :=
  ⟨none, "四川省行政区域内土地的保护、开发、利用及相关监督管理活动", .direct, "本实施办法", false⟩
theorem rule_151546df6503_2 (e : Evidence) :
    review check_151546df6503_2 e = expected check_151546df6503_2 ↔ applies check_151546df6503_2 e :=
  conclusion_iff check_151546df6503_2 e
example : tests check_151546df6503_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第三十三条（节选）　乡、民族乡、镇人民政府所在地设立的居民委员会适用本办法。
直接适用与事项核对
-/
def check_28a1b24ab163_33 : Rule :=
  ⟨none, "乡、民族乡、镇人民政府所在地设立的居民委员会", .direct, "本办法", false⟩
theorem rule_28a1b24ab163_33 (e : Evidence) :
    review check_28a1b24ab163_33 e = expected check_28a1b24ab163_33 ↔ applies check_28a1b24ab163_33 e :=
  conclusion_iff check_28a1b24ab163_33 e
example : tests check_28a1b24ab163_33 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第四十三条（节选）　街道办事处所辖的村或者村改居的社区，适用本实施办法。
直接适用与事项核对
-/
def check_e485c6895669_43 : Rule :=
  ⟨none, "街道办事处所辖的村或者村改居的社区", .direct, "本实施办法", false⟩
theorem rule_e485c6895669_43 (e : Evidence) :
    review check_e485c6895669_43 e = expected check_e485c6895669_43 ↔ applies check_e485c6895669_43 e :=
  conclusion_iff check_e485c6895669_43 e
example : tests check_e485c6895669_43 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第二条（节选）　四川省行政区域内残疾人的康复、教育、劳动就业、文化生活、社会福利、无障碍环境等权益保障工作，适用本实施办法。
直接适用与事项核对
-/
def check_37f5db8a9828_2 : Rule :=
  ⟨none, "四川省行政区域内残疾人的康复、教育、劳动就业、文化生活、社会福利、无障碍环境等权益保障工作", .direct, "本实施办法", false⟩
theorem rule_37f5db8a9828_2 (e : Evidence) :
    review check_37f5db8a9828_2 e = expected check_37f5db8a9828_2 ↔ applies check_37f5db8a9828_2 e :=
  conclusion_iff check_37f5db8a9828_2 e
example : tests check_37f5db8a9828_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第二条（节选）　国家机构以外的社会组织或者个人，利用非国家财政性经费在四川省行政区域内面向社会举办学校及其他教育机构的活动，适用本办法。
直接适用与事项核对
-/
def check_2d6dc5288e99_2 : Rule :=
  ⟨none, "国家机构以外的社会组织或者个人，利用非国家财政性经费在四川省行政区域内面向社会举办学校及其他教育机构的活动", .direct, "本办法", false⟩
theorem rule_2d6dc5288e99_2 (e : Evidence) :
    review check_2d6dc5288e99_2 e = expected check_2d6dc5288e99_2 ↔ applies check_2d6dc5288e99_2 e :=
  conclusion_iff check_2d6dc5288e99_2 e
example : tests check_2d6dc5288e99_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第二条（节选）　在四川省行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究等活动，适用本实施办法。
直接适用与事项核对
-/
def check_d23a15aa40df_2 : Rule :=
  ⟨none, "在四川省行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究等活动", .direct, "本实施办法", false⟩
theorem rule_d23a15aa40df_2 (e : Evidence) :
    review check_d23a15aa40df_2 e = expected check_d23a15aa40df_2 ↔ applies check_d23a15aa40df_2 e :=
  conclusion_iff check_d23a15aa40df_2 e
example : tests check_d23a15aa40df_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第二条（节选）　在四川省行政区域内开发、利用、节约、保护、管理水资源，防治水害，适用本实施办法。
直接适用与事项核对
-/
def check_86573cdf3649_2 : Rule :=
  ⟨none, "在四川省行政区域内开发、利用、节约、保护、管理水资源，防治水害", .direct, "本实施办法", false⟩
theorem rule_86573cdf3649_2 (e : Evidence) :
    review check_86573cdf3649_2 e = expected check_86573cdf3649_2 ↔ applies check_86573cdf3649_2 e :=
  conclusion_iff check_86573cdf3649_2 e
example : tests check_86573cdf3649_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第二条（节选）　三星堆遗址的保护、管理等活动，适用本条例。
直接适用与事项核对
-/
def check_510d09dfe268_2 : Rule :=
  ⟨none, "三星堆遗址的保护、管理等活动", .direct, "本条例", false⟩
theorem rule_510d09dfe268_2 (e : Evidence) :
    review check_510d09dfe268_2 e = expected check_510d09dfe268_2 ↔ applies check_510d09dfe268_2 e :=
  conclusion_iff check_510d09dfe268_2 e
example : tests check_510d09dfe268_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第二条（节选）　四川省行政区域内世界遗产的申报、规划、管理、保护以及其他相关活动，适用本条例。
直接适用与事项核对
-/
def check_bd567fc22f64_2 : Rule :=
  ⟨none, "四川省行政区域内世界遗产的申报、规划、管理、保护以及其他相关活动", .direct, "本条例", false⟩
theorem rule_bd567fc22f64_2 (e : Evidence) :
    review check_bd567fc22f64_2 e = expected check_bd567fc22f64_2 ↔ applies check_bd567fc22f64_2 e :=
  conclusion_iff check_bd567fc22f64_2 e
example : tests check_bd567fc22f64_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第二条（节选）　四川省行政区域内全面实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动，适用本条例。
直接适用与事项核对
-/
def check_4f55605d201f_2 : Rule :=
  ⟨none, "四川省行政区域内全面实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动", .direct, "本条例", false⟩
theorem rule_4f55605d201f_2 (e : Evidence) :
    review check_4f55605d201f_2 e = expected check_4f55605d201f_2 ↔ applies check_4f55605d201f_2 e :=
  conclusion_iff check_4f55605d201f_2 e
example : tests check_4f55605d201f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第八十二条（节选）　省人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_1760ab9b4aa8_82 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_1760ab9b4aa8_82 (e : Evidence) :
    review check_1760ab9b4aa8_82 e = expected check_1760ab9b4aa8_82 ↔ applies check_1760ab9b4aa8_82 e :=
  conclusion_iff check_1760ab9b4aa8_82 e
example : tests check_1760ab9b4aa8_82 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第三十五条（节选）　设区的市、自治州、县、自治县、不设区的市、市辖区人民代表大会常务委员会任免国家机关工作人员可以参照本条例执行。
可选参照与事项核对
-/
def check_18882679a19f_35 : Rule :=
  ⟨none, "设区的市、自治州、县、自治县、不设区的市、市辖区人民代表大会常务委员会任免国家机关工作人员", .optional, "本条例执行", false⟩
theorem rule_18882679a19f_35 (e : Evidence) :
    review check_18882679a19f_35 e = expected check_18882679a19f_35 ↔ applies check_18882679a19f_35 e :=
  conclusion_iff check_18882679a19f_35 e
example : tests check_18882679a19f_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第二十七条（节选）　农民专业合作社、个体工商户的权益保护，参照本条例执行。
参照执行与事项核对
-/
def check_858059421c4d_27 : Rule :=
  ⟨none, "农民专业合作社、个体工商户的权益保护", .byReference, "本条例执行", false⟩
theorem rule_858059421c4d_27 (e : Evidence) :
    review check_858059421c4d_27 e = expected check_858059421c4d_27 ↔ applies check_858059421c4d_27 e :=
  conclusion_iff check_858059421c4d_27 e
example : tests check_858059421c4d_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第三条（节选）　四川省行政区域内企业的技术创新活动，适用本条例。
直接适用与事项核对
-/
def check_6672fb9fa0a5_3 : Rule :=
  ⟨none, "四川省行政区域内企业的技术创新活动", .direct, "本条例", false⟩
theorem rule_6672fb9fa0a5_3 (e : Evidence) :
    review check_6672fb9fa0a5_3 e = expected check_6672fb9fa0a5_3 ↔ applies check_6672fb9fa0a5_3 e :=
  conclusion_iff check_6672fb9fa0a5_3 e
example : tests check_6672fb9fa0a5_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第二条（节选）　四川省行政区域内优化营商环境工作适用本条例。
直接适用与事项核对
-/
def check_09cb5b8524e2_2 : Rule :=
  ⟨none, "四川省行政区域内优化营商环境工作", .direct, "本条例", false⟩
theorem rule_09cb5b8524e2_2 (e : Evidence) :
    review check_09cb5b8524e2_2 e = expected check_09cb5b8524e2_2 ↔ applies check_09cb5b8524e2_2 e :=
  conclusion_iff check_09cb5b8524e2_2 e
example : tests check_09cb5b8524e2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第四十九条（节选）　市（州）和县（市、区）人民政府认定的本级传统村落的保护发展参照本条例执行。
参照执行与事项核对
-/
def check_2faf9ab3acd2_49 : Rule :=
  ⟨none, "市（州）和县（市、区）人民政府认定的本级传统村落的保护发展", .byReference, "本条例执行", false⟩
theorem rule_2faf9ab3acd2_49 (e : Evidence) :
    review check_2faf9ab3acd2_49 e = expected check_2faf9ab3acd2_49 ↔ applies check_2faf9ab3acd2_49 e :=
  conclusion_iff check_2faf9ab3acd2_49 e
example : tests check_2faf9ab3acd2_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第二条（节选）　本条例适用于四川省行政区域内的各项体育事业。
直接适用与事项核对
-/
def check_f25451725166_2 : Rule :=
  ⟨none, "四川省行政区域内的各项体育事业", .direct, "本条例", false⟩
theorem rule_f25451725166_2 (e : Evidence) :
    review check_f25451725166_2 e = expected check_f25451725166_2 ↔ applies check_f25451725166_2 e :=
  conclusion_iff check_f25451725166_2 e
example : tests check_f25451725166_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第二条（节选）　四川省行政区域内的供销合作社及其经营与管理活动，适用本条例。
直接适用与事项核对
-/
def check_cb02cc99a150_2 : Rule :=
  ⟨none, "四川省行政区域内的供销合作社及其经营与管理活动", .direct, "本条例", false⟩
theorem rule_cb02cc99a150_2 (e : Evidence) :
    review check_cb02cc99a150_2 e = expected check_cb02cc99a150_2 ↔ applies check_cb02cc99a150_2 e :=
  conclusion_iff check_cb02cc99a150_2 e
example : tests check_cb02cc99a150_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文节选
第二条（节选）　四川省行政区域内开展川菜产业促进、人才培养、文化传承、创新发展以及相关服务保障等活动，适用本条例。
直接适用与事项核对
-/
def check_330e0bd7a221_2 : Rule :=
  ⟨none, "四川省行政区域内开展川菜产业促进、人才培养、文化传承、创新发展以及相关服务保障等活动", .direct, "本条例", false⟩
theorem rule_330e0bd7a221_2 (e : Evidence) :
    review check_330e0bd7a221_2 e = expected check_330e0bd7a221_2 ↔ applies check_330e0bd7a221_2 e :=
  conclusion_iff check_330e0bd7a221_2 e
example : tests check_330e0bd7a221_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第二条（节选）　本条例适用于四川省行政区域内的科技成果转化及相关活动。
直接适用与事项核对
-/
def check_f0cd6d75015f_2 : Rule :=
  ⟨none, "四川省行政区域内的科技成果转化及相关活动", .direct, "本条例", false⟩
theorem rule_f0cd6d75015f_2 (e : Evidence) :
    review check_f0cd6d75015f_2 e = expected check_f0cd6d75015f_2 ↔ applies check_f0cd6d75015f_2 e :=
  conclusion_iff check_f0cd6d75015f_2 e
example : tests check_f0cd6d75015f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第二条（节选）　本条例适用于四川省行政区域内全民健身活动的开展和管理。
直接适用与事项核对
-/
def check_b9927828a38e_2 : Rule :=
  ⟨none, "四川省行政区域内全民健身活动的开展和管理", .direct, "本条例", false⟩
theorem rule_b9927828a38e_2 (e : Evidence) :
    review check_b9927828a38e_2 e = expected check_b9927828a38e_2 ↔ applies check_b9927828a38e_2 e :=
  conclusion_iff check_b9927828a38e_2 e
example : tests check_b9927828a38e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第二条（节选）　四川省行政区域内公共法律服务的提供、保障及其监督管理，适用本条例。
直接适用与事项核对
-/
def check_711c07427cd1_2 : Rule :=
  ⟨none, "四川省行政区域内公共法律服务的提供、保障及其监督管理", .direct, "本条例", false⟩
theorem rule_711c07427cd1_2 (e : Evidence) :
    review check_711c07427cd1_2 e = expected check_711c07427cd1_2 ↔ applies check_711c07427cd1_2 e :=
  conclusion_iff check_711c07427cd1_2 e
example : tests check_711c07427cd1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第二条（节选）　本条例适用于四川省行政区域内公墓的建设管理活动。
直接适用与事项核对
-/
def check_1c5f20a953df_2 : Rule :=
  ⟨none, "四川省行政区域内公墓的建设管理活动", .direct, "本条例", false⟩
theorem rule_1c5f20a953df_2 (e : Evidence) :
    review check_1c5f20a953df_2 e = expected check_1c5f20a953df_2 ↔ applies check_1c5f20a953df_2 e :=
  conclusion_iff check_1c5f20a953df_2 e
example : tests check_1c5f20a953df_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第二条（节选）　四川省行政区域内的养老服务及其支持保障、监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_45cf83735c66_2 : Rule :=
  ⟨none, "四川省行政区域内的养老服务及其支持保障、监督管理等活动", .direct, "本条例", false⟩
theorem rule_45cf83735c66_2 (e : Evidence) :
    review check_45cf83735c66_2 e = expected check_45cf83735c66_2 ↔ applies check_45cf83735c66_2 e :=
  conclusion_iff check_45cf83735c66_2 e
example : tests check_45cf83735c66_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第四十二条（节选）　不属于本省审计机关审计监督对象的单位的内部审计工作，可以参照本条例执行。
可选参照与事项核对
-/
def check_d6cd9254226c_42 : Rule :=
  ⟨none, "不属于本省审计机关审计监督对象的单位的内部审计工作", .optional, "本条例执行", false⟩
theorem rule_d6cd9254226c_42 (e : Evidence) :
    review check_d6cd9254226c_42 e = expected check_d6cd9254226c_42 ↔ applies check_d6cd9254226c_42 e :=
  conclusion_iff check_d6cd9254226c_42 e
example : tests check_d6cd9254226c_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第二条（节选）　四川省行政区域内的农业机械科技创新、质量保障、推广应用、社会化服务、扶持保障和安全监管等活动，适用本条例。
直接适用与事项核对
-/
def check_bd4995be051a_2 : Rule :=
  ⟨none, "四川省行政区域内的农业机械科技创新、质量保障、推广应用、社会化服务、扶持保障和安全监管等活动", .direct, "本条例", false⟩
theorem rule_bd4995be051a_2 (e : Evidence) :
    review check_bd4995be051a_2 e = expected check_bd4995be051a_2 ↔ applies check_bd4995be051a_2 e :=
  conclusion_iff check_bd4995be051a_2 e
example : tests check_bd4995be051a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第二条（节选）　四川省行政区域内农村公路的规划、建设、管理、养护、运营等活动，适用本条例。
直接适用与事项核对
-/
def check_a98e25c936a4_2 : Rule :=
  ⟨none, "四川省行政区域内农村公路的规划、建设、管理、养护、运营等活动", .direct, "本条例", false⟩
theorem rule_a98e25c936a4_2 (e : Evidence) :
    review check_a98e25c936a4_2 e = expected check_a98e25c936a4_2 ↔ applies check_a98e25c936a4_2 e :=
  conclusion_iff check_a98e25c936a4_2 e
example : tests check_a98e25c936a4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第二条（节选）　四川省行政区域内的劳动和社会保障监察工作，适用本条例。
直接适用与事项核对
-/
def check_30f10677ce82_2 : Rule :=
  ⟨none, "四川省行政区域内的劳动和社会保障监察工作", .direct, "本条例", false⟩
theorem rule_30f10677ce82_2 (e : Evidence) :
    review check_30f10677ce82_2 e = expected check_30f10677ce82_2 ↔ applies check_30f10677ce82_2 e :=
  conclusion_iff check_30f10677ce82_2 e
example : tests check_30f10677ce82_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第二十七条（节选）　港澳同胞、外籍华人及其社会团体、投资企业在四川省行政区域内为发展公益事业的捐赠，可以参照本条例执行。
可选参照与事项核对
-/
def check_98f9dab39c31_27 : Rule :=
  ⟨none, "港澳同胞、外籍华人及其社会团体、投资企业在四川省行政区域内为发展公益事业的捐赠", .optional, "本条例执行", false⟩
theorem rule_98f9dab39c31_27 (e : Evidence) :
    review check_98f9dab39c31_27 e = expected check_98f9dab39c31_27 ↔ applies check_98f9dab39c31_27 e :=
  conclusion_iff check_98f9dab39c31_27 e
example : tests check_98f9dab39c31_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第二条（节选）　在四川省行政区域内从事土壤污染防治及相关活动，适用本条例。
直接适用与事项核对
-/
def check_bc2c28dcaf05_2 : Rule :=
  ⟨none, "在四川省行政区域内从事土壤污染防治及相关活动", .direct, "本条例", false⟩
theorem rule_bc2c28dcaf05_2 (e : Evidence) :
    review check_bc2c28dcaf05_2 e = expected check_bc2c28dcaf05_2 ↔ applies check_bc2c28dcaf05_2 e :=
  conclusion_iff check_bc2c28dcaf05_2 e
example : tests check_bc2c28dcaf05_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第二条（节选）　四川省行政区域内各级各类地方志的编纂、管理和开发利用工作，适用本条例。
直接适用与事项核对
-/
def check_aae3b2e48026_2 : Rule :=
  ⟨none, "四川省行政区域内各级各类地方志的编纂、管理和开发利用工作", .direct, "本条例", false⟩
theorem rule_aae3b2e48026_2 (e : Evidence) :
    review check_aae3b2e48026_2 e = expected check_aae3b2e48026_2 ↔ applies check_aae3b2e48026_2 e :=
  conclusion_iff check_aae3b2e48026_2 e
example : tests check_aae3b2e48026_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第二条（节选）　四川省行政区域内城乡环境综合治理和监督管理，适用本条例。
直接适用与事项核对
-/
def check_3b3cf57934b0_2 : Rule :=
  ⟨none, "四川省行政区域内城乡环境综合治理和监督管理", .direct, "本条例", false⟩
theorem rule_3b3cf57934b0_2 (e : Evidence) :
    review check_3b3cf57934b0_2 e = expected check_3b3cf57934b0_2 ↔ applies check_3b3cf57934b0_2 e :=
  conclusion_iff check_3b3cf57934b0_2 e
example : tests check_3b3cf57934b0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第二条（节选）　在四川省行政区域内从事城市供水和使用城市供水，以及相关监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_c9d1e62c7bd2_2 : Rule :=
  ⟨none, "在四川省行政区域内从事城市供水和使用城市供水，以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_c9d1e62c7bd2_2 (e : Evidence) :
    review check_c9d1e62c7bd2_2 e = expected check_c9d1e62c7bd2_2 ↔ applies check_c9d1e62c7bd2_2 e :=
  conclusion_iff check_c9d1e62c7bd2_2 e
example : tests check_c9d1e62c7bd2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第二条（节选）　本条例适用于四川省行政区域内，按行政建制设立的市和镇的规划区内城市园林绿化规划、建设、保护和管理。
直接适用与事项核对
-/
def check_69c6da57150c_2 : Rule :=
  ⟨none, "四川省行政区域内，按行政建制设立的市和镇的规划区内城市园林绿化规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_69c6da57150c_2 (e : Evidence) :
    review check_69c6da57150c_2 e = expected check_69c6da57150c_2 ↔ applies check_69c6da57150c_2 e :=
  conclusion_iff check_69c6da57150c_2 e
example : tests check_69c6da57150c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第二条（节选）　四川省行政区域内居民委员会的选举工作适用本条例。
直接适用与事项核对
-/
def check_460ad363fe79_2 : Rule :=
  ⟨none, "四川省行政区域内居民委员会的选举工作", .direct, "本条例", false⟩
theorem rule_460ad363fe79_2 (e : Evidence) :
    review check_460ad363fe79_2 e = expected check_460ad363fe79_2 ↔ applies check_460ad363fe79_2 e :=
  conclusion_iff check_460ad363fe79_2 e
example : tests check_460ad363fe79_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第二条（节选）　四川省行政区域内城镇排水与污水处理的规划、建设、管理和城镇排水设施的使用、运营、维护及其相关的活动适用本条例。
直接适用与事项核对
-/
def check_54a1352e089c_2 : Rule :=
  ⟨none, "四川省行政区域内城镇排水与污水处理的规划、建设、管理和城镇排水设施的使用、运营、维护及其相关的活动", .direct, "本条例", false⟩
theorem rule_54a1352e089c_2 (e : Evidence) :
    review check_54a1352e089c_2 e = expected check_54a1352e089c_2 ↔ applies check_54a1352e089c_2 e :=
  conclusion_iff check_54a1352e089c_2 e
example : tests check_54a1352e089c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第二条（节选）　四川省行政区域内的基层法律服务所和基层法律服务工作者的执业、管理、监督等活动，适用本条例。
直接适用与事项核对
-/
def check_fa60f12b1b44_2 : Rule :=
  ⟨none, "四川省行政区域内的基层法律服务所和基层法律服务工作者的执业、管理、监督等活动", .direct, "本条例", false⟩
theorem rule_fa60f12b1b44_2 (e : Evidence) :
    review check_fa60f12b1b44_2 e = expected check_fa60f12b1b44_2 ↔ applies check_fa60f12b1b44_2 e :=
  conclusion_iff check_fa60f12b1b44_2 e
example : tests check_fa60f12b1b44_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第二条（节选）　四川省行政区域内大中型水利水电工程移民的规划编制、安置实施、后期扶持、监督管理等工作，适用本条例。
直接适用与事项核对
-/
def check_eec87d4dc73c_2 : Rule :=
  ⟨none, "四川省行政区域内大中型水利水电工程移民的规划编制、安置实施、后期扶持、监督管理等工作", .direct, "本条例", false⟩
theorem rule_eec87d4dc73c_2 (e : Evidence) :
    review check_eec87d4dc73c_2 e = expected check_eec87d4dc73c_2 ↔ applies check_eec87d4dc73c_2 e :=
  conclusion_iff check_eec87d4dc73c_2 e
example : tests check_eec87d4dc73c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第二条（节选）　本条例适用于四川省行政区域内大气污染防治及其监督管理活动。
直接适用与事项核对
-/
def check_f8489137bad8_2 : Rule :=
  ⟨none, "四川省行政区域内大气污染防治及其监督管理活动", .direct, "本条例", false⟩
theorem rule_f8489137bad8_2 (e : Evidence) :
    review check_f8489137bad8_2 e = expected check_f8489137bad8_2 ↔ applies check_f8489137bad8_2 e :=
  conclusion_iff check_f8489137bad8_2 e
example : tests check_f8489137bad8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第二条（节选）　四川省行政区域内大熊猫国家公园的规划、建设、保护、管理、发展、共享及其他相关活动，适用本条例。
直接适用与事项核对
-/
def check_a918762fe453_2 : Rule :=
  ⟨none, "四川省行政区域内大熊猫国家公园的规划、建设、保护、管理、发展、共享及其他相关活动", .direct, "本条例", false⟩
theorem rule_a918762fe453_2 (e : Evidence) :
    review check_a918762fe453_2 e = expected check_a918762fe453_2 ↔ applies check_a918762fe453_2 e :=
  conclusion_iff check_a918762fe453_2 e
example : tests check_a918762fe453_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第二条（节选）　人工林中划为防护林、特种用途林等公益林的保护适用本条例。
直接适用与事项核对
-/
def check_0b15e21c1158_2 : Rule :=
  ⟨none, "人工林中划为防护林、特种用途林等公益林的保护", .direct, "本条例", false⟩
theorem rule_0b15e21c1158_2 (e : Evidence) :
    review check_0b15e21c1158_2 e = expected check_0b15e21c1158_2 ↔ applies check_0b15e21c1158_2 e :=
  conclusion_iff check_0b15e21c1158_2 e
example : tests check_0b15e21c1158_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第八十四条（节选）　国家机关、事业单位、人民团体、社会团体及其从业人员参照本条例执行。
参照执行与事项核对
-/
def check_57de30009e03_84 : Rule :=
  ⟨none, "国家机关、事业单位、人民团体、社会团体及其从业人员", .byReference, "本条例执行", false⟩
theorem rule_57de30009e03_84 (e : Evidence) :
    review check_57de30009e03_84 e = expected check_57de30009e03_84 ↔ applies check_57de30009e03_84 e :=
  conclusion_iff check_57de30009e03_84 e
example : tests check_57de30009e03_84 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第二条（节选）　四川省行政区域内促进家庭农场发展的扶持、指导、服务和规范等活动，适用本条例。
直接适用与事项核对
-/
def check_bbe9936eb733_2 : Rule :=
  ⟨none, "四川省行政区域内促进家庭农场发展的扶持、指导、服务和规范等活动", .direct, "本条例", false⟩
theorem rule_bbe9936eb733_2 (e : Evidence) :
    review check_bbe9936eb733_2 e = expected check_bbe9936eb733_2 ↔ applies check_bbe9936eb733_2 e :=
  conclusion_iff check_bbe9936eb733_2 e
example : tests check_bbe9936eb733_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第二条（节选）　四川省行政区域内家庭教育的实施、支持、指导、服务等活动，适用本条例。
直接适用与事项核对
-/
def check_d190300b76ac_2 : Rule :=
  ⟨none, "四川省行政区域内家庭教育的实施、支持、指导、服务等活动", .direct, "本条例", false⟩
theorem rule_d190300b76ac_2 (e : Evidence) :
    review check_d190300b76ac_2 e = expected check_d190300b76ac_2 ↔ applies check_d190300b76ac_2 e :=
  conclusion_iff check_d190300b76ac_2 e
example : tests check_d190300b76ac_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第四十七条（节选）　本省行政区域内海关特殊监管区域可以参照本条例执行。
可选参照与事项核对
-/
def check_5a1f24bec953_47 : Rule :=
  ⟨some "本省行政区域内", "海关特殊监管区域", .optional, "本条例执行", false⟩
theorem rule_5a1f24bec953_47 (e : Evidence) :
    review check_5a1f24bec953_47 e = expected check_5a1f24bec953_47 ↔ applies check_5a1f24bec953_47 e :=
  conclusion_iff check_5a1f24bec953_47 e
example : tests check_5a1f24bec953_47 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第三条（节选）　本条例适用于在本省行政区域内开展或者发起的志愿服务活动。
直接适用与事项核对
-/
def check_1daca8618902_3 : Rule :=
  ⟨some "在本省行政区域内", "开展或者发起的志愿服务活动", .direct, "本条例", false⟩
theorem rule_1daca8618902_3 (e : Evidence) :
    review check_1daca8618902_3 e = expected check_1daca8618902_3 ↔ applies check_1daca8618902_3 e :=
  conclusion_iff check_1daca8618902_3 e
example : tests check_1daca8618902_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第四十条（节选）　志愿服务活动的组织者安排志愿者到省外从事志愿服务活动的，参照本条例执行；
参照执行与事项核对
-/
def check_1daca8618902_40 : Rule :=
  ⟨none, "志愿服务活动的组织者安排志愿者到省外从事志愿服务活动的", .byReference, "本条例执行", false⟩
theorem rule_1daca8618902_40 (e : Evidence) :
    review check_1daca8618902_40 e = expected check_1daca8618902_40 ↔ applies check_1daca8618902_40 e :=
  conclusion_iff check_1daca8618902_40 e
example : tests check_1daca8618902_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第二条（节选）　自然人和法人及其他组织在四川省行政区域内从事技术交易及其服务活动，适用本条例。
直接适用与事项核对
-/
def check_fa9f1e9728de_2 : Rule :=
  ⟨none, "自然人和法人及其他组织在四川省行政区域内从事技术交易及其服务活动", .direct, "本条例", false⟩
theorem rule_fa9f1e9728de_2 (e : Evidence) :
    review check_fa9f1e9728de_2 e = expected check_fa9f1e9728de_2 ↔ applies check_fa9f1e9728de_2 e :=
  conclusion_iff check_fa9f1e9728de_2 e
example : tests check_fa9f1e9728de_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第二条（节选）　四川省行政区域内的政务服务适用本条例。
直接适用与事项核对
-/
def check_30b9508c6962_2 : Rule :=
  ⟨none, "四川省行政区域内的政务服务", .direct, "本条例", false⟩
theorem rule_30b9508c6962_2 (e : Evidence) :
    review check_30b9508c6962_2 e = expected check_30b9508c6962_2 ↔ applies check_30b9508c6962_2 e :=
  conclusion_iff check_30b9508c6962_2 e
example : tests check_30b9508c6962_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第二条（节选）　四川省各级人民政府投资的建设项目审计监督工作，适用本条例。
直接适用与事项核对
-/
def check_cf9894ad5548_2 : Rule :=
  ⟨none, "四川省各级人民政府投资的建设项目审计监督工作", .direct, "本条例", false⟩
theorem rule_cf9894ad5548_2 (e : Evidence) :
    review check_cf9894ad5548_2 e = expected check_cf9894ad5548_2 ↔ applies check_cf9894ad5548_2 e :=
  conclusion_iff check_cf9894ad5548_2 e
example : tests check_cf9894ad5548_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第三十四条（节选）　政府投资建设项目主管部门开展政府投资建设项目内部审计监督，参照本条例执行。
参照执行与事项核对
-/
def check_cf9894ad5548_34 : Rule :=
  ⟨none, "政府投资建设项目主管部门开展政府投资建设项目内部审计监督", .byReference, "本条例执行", false⟩
theorem rule_cf9894ad5548_34 (e : Evidence) :
    review check_cf9894ad5548_34 e = expected check_cf9894ad5548_34 ↔ applies check_cf9894ad5548_34 e :=
  conclusion_iff check_cf9894ad5548_34 e
example : tests check_cf9894ad5548_34 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第二条（节选）　在四川省行政区域内对各级各类教育实施教育督导，适用本条例。
直接适用与事项核对
-/
def check_caffaa55116a_2 : Rule :=
  ⟨none, "在四川省行政区域内对各级各类教育实施教育督导", .direct, "本条例", false⟩
theorem rule_caffaa55116a_2 (e : Evidence) :
    review check_caffaa55116a_2 e = expected check_caffaa55116a_2 ↔ applies check_caffaa55116a_2 e :=
  conclusion_iff check_caffaa55116a_2 e
example : tests check_caffaa55116a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第二条（节选）　四川省行政区域内散装水泥的发展应用，预拌混凝土、预拌砂浆和混凝土预制构件的生产、销售、运输、使用及监督管理，适用本条例。
直接适用与事项核对
-/
def check_94f90ffcbcdb_2 : Rule :=
  ⟨none, "四川省行政区域内散装水泥的发展应用，预拌混凝土、预拌砂浆和混凝土预制构件的生产、销售、运输、使用及监督管理", .direct, "本条例", false⟩
theorem rule_94f90ffcbcdb_2 (e : Evidence) :
    review check_94f90ffcbcdb_2 e = expected check_94f90ffcbcdb_2 ↔ applies check_94f90ffcbcdb_2 e :=
  conclusion_iff check_94f90ffcbcdb_2 e
example : tests check_94f90ffcbcdb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第二条（节选）　四川省行政区域内数据资源管理、数据流通、数据应用、数据安全和区域合作等活动，适用本条例。
直接适用与事项核对
-/
def check_183c35c39f87_2 : Rule :=
  ⟨none, "四川省行政区域内数据资源管理、数据流通、数据应用、数据安全和区域合作等活动", .direct, "本条例", false⟩
theorem rule_183c35c39f87_2 (e : Evidence) :
    review check_183c35c39f87_2 e = expected check_183c35c39f87_2 ↔ applies check_183c35c39f87_2 e :=
  conclusion_iff check_183c35c39f87_2 e
example : tests check_183c35c39f87_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第二条（节选）　四川省行政区域内村民委员会的选举工作适用本条例。
直接适用与事项核对
-/
def check_68b2532774be_2 : Rule :=
  ⟨none, "四川省行政区域内村民委员会的选举工作", .direct, "本条例", false⟩
theorem rule_68b2532774be_2 (e : Evidence) :
    review check_68b2532774be_2 e = expected check_68b2532774be_2 ↔ applies check_68b2532774be_2 e :=
  conclusion_iff check_68b2532774be_2 e
example : tests check_68b2532774be_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第二条（节选）　四川省行政区域内从事村镇供水、用水及相关监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_1bf635de57c3_2 : Rule :=
  ⟨none, "四川省行政区域内从事村镇供水、用水及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_1bf635de57c3_2 (e : Evidence) :
    review check_1bf635de57c3_2 e = expected check_1bf635de57c3_2 ↔ applies check_1bf635de57c3_2 e :=
  conclusion_iff check_1bf635de57c3_2 e
example : tests check_1bf635de57c3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第二条（节选）　在四川省行政区域内从事林木种质资源保护利用，林木品种选育、种子生产经营使用和管理等活动，适用本条例。
直接适用与事项核对
-/
def check_87c33af3c91a_2 : Rule :=
  ⟨none, "在四川省行政区域内从事林木种质资源保护利用，林木品种选育、种子生产经营使用和管理等活动", .direct, "本条例", false⟩
theorem rule_87c33af3c91a_2 (e : Evidence) :
    review check_87c33af3c91a_2 e = expected check_87c33af3c91a_2 ↔ applies check_87c33af3c91a_2 e :=
  conclusion_iff check_87c33af3c91a_2 e
example : tests check_87c33af3c91a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第二条（节选）　四川省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_0228fd29d47e_2 : Rule :=
  ⟨none, "四川省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动", .direct, "本条例", false⟩
theorem rule_0228fd29d47e_2 (e : Evidence) :
    review check_0228fd29d47e_2 e = expected check_0228fd29d47e_2 ↔ applies check_0228fd29d47e_2 e :=
  conclusion_iff check_0228fd29d47e_2 e
example : tests check_0228fd29d47e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第三条（节选）　在四川省行政区域内森林公园的保护、管理和利用，适用本条例。
直接适用与事项核对
-/
def check_ff6dbec764d2_3 : Rule :=
  ⟨none, "在四川省行政区域内森林公园的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_ff6dbec764d2_3 (e : Evidence) :
    review check_ff6dbec764d2_3 e = expected check_ff6dbec764d2_3 ↔ applies check_ff6dbec764d2_3 e :=
  conclusion_iff check_ff6dbec764d2_3 e
example : tests check_ff6dbec764d2_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第二条（节选）　本条例适用于四川省行政区域内的丧葬活动、殡葬服务和殡葬管理。
直接适用与事项核对
-/
def check_9ebfc8ee6000_2 : Rule :=
  ⟨none, "四川省行政区域内的丧葬活动、殡葬服务和殡葬管理", .direct, "本条例", false⟩
theorem rule_9ebfc8ee6000_2 (e : Evidence) :
    review check_9ebfc8ee6000_2 e = expected check_9ebfc8ee6000_2 ↔ applies check_9ebfc8ee6000_2 e :=
  conclusion_iff check_9ebfc8ee6000_2 e
example : tests check_9ebfc8ee6000_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第二条（节选）　四川省行政区域内与民族团结进步事业有关的各项工作及活动适用本条例。
直接适用与事项核对
-/
def check_3442ad3a94db_2 : Rule :=
  ⟨none, "四川省行政区域内与民族团结进步事业有关的各项工作及活动", .direct, "本条例", false⟩
theorem rule_3442ad3a94db_2 (e : Evidence) :
    review check_3442ad3a94db_2 e = expected check_3442ad3a94db_2 ↔ applies check_3442ad3a94db_2 e :=
  conclusion_iff check_3442ad3a94db_2 e
example : tests check_3442ad3a94db_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第二条（节选）　四川省行政区域内的各类水利工程的建设、运行、利用、保护等管理活动适用本条例。
直接适用与事项核对
-/
def check_1ef748246169_2 : Rule :=
  ⟨none, "四川省行政区域内的各类水利工程的建设、运行、利用、保护等管理活动", .direct, "本条例", false⟩
theorem rule_1ef748246169_2 (e : Evidence) :
    review check_1ef748246169_2 e = expected check_1ef748246169_2 ↔ applies check_1ef748246169_2 e :=
  conclusion_iff check_1ef748246169_2 e
example : tests check_1ef748246169_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第二条（节选）　在四川省行政区域内从事水资源配置、集约节约利用和保护等活动，适用本条例。
直接适用与事项核对
-/
def check_f870708159c4_2 : Rule :=
  ⟨none, "在四川省行政区域内从事水资源配置、集约节约利用和保护等活动", .direct, "本条例", false⟩
theorem rule_f870708159c4_2 (e : Evidence) :
    review check_f870708159c4_2 e = expected check_f870708159c4_2 ↔ applies check_f870708159c4_2 e :=
  conclusion_iff check_f870708159c4_2 e
example : tests check_f870708159c4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第二条（节选）　在四川省行政区域内实施河湖长制，适用本条例。
直接适用与事项核对
-/
def check_f73a5d331b4b_2 : Rule :=
  ⟨none, "在四川省行政区域内实施河湖长制", .direct, "本条例", false⟩
theorem rule_f73a5d331b4b_2 (e : Evidence) :
    review check_f73a5d331b4b_2 e = expected check_f73a5d331b4b_2 ↔ applies check_f73a5d331b4b_2 e :=
  conclusion_iff check_f73a5d331b4b_2 e
example : tests check_f73a5d331b4b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第二条（节选）　在四川省行政区域内从事河道采砂及其管理活动适用本条例。
直接适用与事项核对
-/
def check_eed328498255_2 : Rule :=
  ⟨none, "在四川省行政区域内从事河道采砂及其管理活动", .direct, "本条例", false⟩
theorem rule_eed328498255_2 (e : Evidence) :
    review check_eed328498255_2 e = expected check_eed328498255_2 ↔ applies check_eed328498255_2 e :=
  conclusion_iff check_eed328498255_2 e
example : tests check_eed328498255_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文节选
第二条（节选）　四川省行政区域内的法律援助以及相关工作，适用本条例。
直接适用与事项核对
-/
def check_7debec27dd99_2 : Rule :=
  ⟨none, "四川省行政区域内的法律援助以及相关工作", .direct, "本条例", false⟩
theorem rule_7debec27dd99_2 (e : Evidence) :
    review check_7debec27dd99_2 e = expected check_7debec27dd99_2 ↔ applies check_7debec27dd99_2 e :=
  conclusion_iff check_7debec27dd99_2 e
example : tests check_7debec27dd99_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第二条（节选）　四川省行政区域内涉案财物价格鉴证适用本条例。
直接适用与事项核对
-/
def check_c5d6f5f885ee_2 : Rule :=
  ⟨none, "四川省行政区域内涉案财物价格鉴证", .direct, "本条例", false⟩
theorem rule_c5d6f5f885ee_2 (e : Evidence) :
    review check_c5d6f5f885ee_2 e = expected check_c5d6f5f885ee_2 ↔ applies check_c5d6f5f885ee_2 e :=
  conclusion_iff check_c5d6f5f885ee_2 e
example : tests check_c5d6f5f885ee_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第二条（节选）　四川省行政区域内开展健康宣传教育、健康生活普及、卫生环境改善、健康服务等爱国卫生与健康促进工作以及相关保障、监督活动，适用本条例。
直接适用与事项核对
-/
def check_8e0aa98900ac_2 : Rule :=
  ⟨none, "四川省行政区域内开展健康宣传教育、健康生活普及、卫生环境改善、健康服务等爱国卫生与健康促进工作以及相关保障、监督活动", .direct, "本条例", false⟩
theorem rule_8e0aa98900ac_2 (e : Evidence) :
    review check_8e0aa98900ac_2 e = expected check_8e0aa98900ac_2 ↔ applies check_8e0aa98900ac_2 e :=
  conclusion_iff check_8e0aa98900ac_2 e
example : tests check_8e0aa98900ac_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第二条（节选）　本条例适用于四川省行政区域内保护和改善环境、防治环境污染和其他公害、生态保护与建设以及监督管理等活动。
直接适用与事项核对
-/
def check_e344322d1fe5_2 : Rule :=
  ⟨none, "四川省行政区域内保护和改善环境、防治环境污染和其他公害、生态保护与建设以及监督管理等活动", .direct, "本条例", false⟩
theorem rule_e344322d1fe5_2 (e : Evidence) :
    review check_e344322d1fe5_2 e = expected check_e344322d1fe5_2 ↔ applies check_e344322d1fe5_2 e :=
  conclusion_iff check_e344322d1fe5_2 e
example : tests check_e344322d1fe5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第二条（节选）　本条例适用于四川省行政区域内现代农业园区的发展规划、建设管理、扶持保障、创建认定等活动。
直接适用与事项核对
-/
def check_2bb447e90871_2 : Rule :=
  ⟨none, "四川省行政区域内现代农业园区的发展规划、建设管理、扶持保障、创建认定等活动", .direct, "本条例", false⟩
theorem rule_2bb447e90871_2 (e : Evidence) :
    review check_2bb447e90871_2 e = expected check_2bb447e90871_2 ↔ applies check_2bb447e90871_2 e :=
  conclusion_iff check_2bb447e90871_2 e
example : tests check_2bb447e90871_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第二条（节选）　本条例适用于四川省行政区域内的规划和建设项目的生态环境影响评价及其相关的管理活动。
直接适用与事项核对
-/
def check_138321ee86d2_2 : Rule :=
  ⟨none, "四川省行政区域内的规划和建设项目的生态环境影响评价及其相关的管理活动", .direct, "本条例", false⟩
theorem rule_138321ee86d2_2 (e : Evidence) :
    review check_138321ee86d2_2 e = expected check_138321ee86d2_2 ↔ applies check_138321ee86d2_2 e :=
  conclusion_iff check_138321ee86d2_2 e
example : tests check_138321ee86d2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第二条（节选）　四川省行政区域内电力设施保护和供用电秩序维护，适用本条例。
直接适用与事项核对
-/
def check_3d0f2a230e2c_2 : Rule :=
  ⟨none, "四川省行政区域内电力设施保护和供用电秩序维护", .direct, "本条例", false⟩
theorem rule_3d0f2a230e2c_2 (e : Evidence) :
    review check_3d0f2a230e2c_2 e = expected check_3d0f2a230e2c_2 ↔ applies check_3d0f2a230e2c_2 e :=
  conclusion_iff check_3d0f2a230e2c_2 e
example : tests check_3d0f2a230e2c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第二条（节选）　四川省行政区域内知识产权创造、运用、保护、管理、服务以及相关活动，适用本条例。
直接适用与事项核对
-/
def check_679f42f8e08b_2 : Rule :=
  ⟨none, "四川省行政区域内知识产权创造、运用、保护、管理、服务以及相关活动", .direct, "本条例", false⟩
theorem rule_679f42f8e08b_2 (e : Evidence) :
    review check_679f42f8e08b_2 e = expected check_679f42f8e08b_2 ↔ applies check_679f42f8e08b_2 e :=
  conclusion_iff check_679f42f8e08b_2 e
example : tests check_679f42f8e08b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第二条（节选）　四川省行政区域内社会信用环境建设、信息管理、信息应用以及信用主体权益保护、信用服务业规范与发展等活动，适用本条例。
直接适用与事项核对
-/
def check_cce8bf4aba01_2 : Rule :=
  ⟨none, "四川省行政区域内社会信用环境建设、信息管理、信息应用以及信用主体权益保护、信用服务业规范与发展等活动", .direct, "本条例", false⟩
theorem rule_cce8bf4aba01_2 (e : Evidence) :
    review check_cce8bf4aba01_2 e = expected check_cce8bf4aba01_2 ↔ applies check_cce8bf4aba01_2 e :=
  conclusion_iff check_cce8bf4aba01_2 e
example : tests check_cce8bf4aba01_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第二条（节选）　在四川省行政区域内开展科学技术进步活动以及相关工作，适用本条例。
直接适用与事项核对
-/
def check_f741a7a60715_2 : Rule :=
  ⟨none, "在四川省行政区域内开展科学技术进步活动以及相关工作", .direct, "本条例", false⟩
theorem rule_f741a7a60715_2 (e : Evidence) :
    review check_f741a7a60715_2 e = expected check_f741a7a60715_2 ↔ applies check_f741a7a60715_2 e :=
  conclusion_iff check_f741a7a60715_2 e
example : tests check_f741a7a60715_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第二条（节选）　四川省行政区域内开展红十字会工作及其相关活动，适用本条例。
直接适用与事项核对
-/
def check_1228c84fcc44_2 : Rule :=
  ⟨none, "四川省行政区域内开展红十字会工作及其相关活动", .direct, "本条例", false⟩
theorem rule_1228c84fcc44_2 (e : Evidence) :
    review check_1228c84fcc44_2 e = expected check_1228c84fcc44_2 ↔ applies check_1228c84fcc44_2 e :=
  conclusion_iff check_1228c84fcc44_2 e
example : tests check_1228c84fcc44_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第二条（节选）　本条例适用于老鹰水库饮用水水源保护及相关管理活动。
直接适用与事项核对
-/
def check_e9444439b58a_2 : Rule :=
  ⟨none, "老鹰水库饮用水水源保护及相关管理活动", .direct, "本条例", false⟩
theorem rule_e9444439b58a_2 (e : Evidence) :
    review check_e9444439b58a_2 e = expected check_e9444439b58a_2 ↔ applies check_e9444439b58a_2 e :=
  conclusion_iff check_e9444439b58a_2 e
example : tests check_e9444439b58a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第二十八条（节选）　民办非企业单位和其它经济组织的职工代表大会参照本条例的规定执行。
参照执行与事项核对
-/
def check_74559b725473_28 : Rule :=
  ⟨none, "民办非企业单位和其它经济组织的职工代表大会", .byReference, "本条例的规定执行", false⟩
theorem rule_74559b725473_28 (e : Evidence) :
    review check_74559b725473_28 e = expected check_74559b725473_28 ↔ applies check_74559b725473_28 e :=
  conclusion_iff check_74559b725473_28 e
example : tests check_74559b725473_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第四十七条（节选）　对法律法规授权执法的组织、依法接受委托执法的组织以及具有行政执法权的派出机构开展行政执法监督工作，适用本条例。
直接适用与事项核对
-/
def check_1f564556526d_47 : Rule :=
  ⟨none, "对法律法规授权执法的组织、依法接受委托执法的组织以及具有行政执法权的派出机构开展行政执法监督工作", .direct, "本条例", false⟩
theorem rule_1f564556526d_47 (e : Evidence) :
    review check_1f564556526d_47 e = expected check_1f564556526d_47 ↔ applies check_1f564556526d_47 e :=
  conclusion_iff check_1f564556526d_47 e
example : tests check_1f564556526d_47 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第二条（节选）　四川省行政区域内的财会监督活动，适用本条例。
直接适用与事项核对
-/
def check_5fe52c96f18d_2 : Rule :=
  ⟨none, "四川省行政区域内的财会监督活动", .direct, "本条例", false⟩
theorem rule_5fe52c96f18d_2 (e : Evidence) :
    review check_5fe52c96f18d_2 e = expected check_5fe52c96f18d_2 ↔ applies check_5fe52c96f18d_2 e :=
  conclusion_iff check_5fe52c96f18d_2 e
example : tests check_5fe52c96f18d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第二条（节选）　四川省行政区域内地方各级审计机关开展财政收支审计工作，适用本条例。
直接适用与事项核对
-/
def check_1efee7485f97_2 : Rule :=
  ⟨none, "四川省行政区域内地方各级审计机关开展财政收支审计工作", .direct, "本条例", false⟩
theorem rule_1efee7485f97_2 (e : Evidence) :
    review check_1efee7485f97_2 e = expected check_1efee7485f97_2 ↔ applies check_1efee7485f97_2 e :=
  conclusion_iff check_1efee7485f97_2 e
example : tests check_1efee7485f97_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第二条（节选）　四川省行政区域内产品质量、工程质量、服务质量的促进活动，适用本条例。
直接适用与事项核对
-/
def check_c52b15759124_2 : Rule :=
  ⟨none, "四川省行政区域内产品质量、工程质量、服务质量的促进活动", .direct, "本条例", false⟩
theorem rule_c52b15759124_2 (e : Evidence) :
    review check_c52b15759124_2 e = expected check_c52b15759124_2 ↔ applies check_c52b15759124_2 e :=
  conclusion_iff check_c52b15759124_2 e
example : tests check_c52b15759124_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第二条（节选）　四川省行政区域内通用航空业发展和通用航空相关管理与服务，适用本条例。
直接适用与事项核对
-/
def check_1cce285f864f_2 : Rule :=
  ⟨none, "四川省行政区域内通用航空业发展和通用航空相关管理与服务", .direct, "本条例", false⟩
theorem rule_1cce285f864f_2 (e : Evidence) :
    review check_1cce285f864f_2 e = expected check_1cce285f864f_2 ↔ applies check_1cce285f864f_2 e :=
  conclusion_iff check_1cce285f864f_2 e
example : tests check_1cce285f864f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第二条（节选）　四川省行政区域内从事酒类生产经营以及监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_c970b2b2d406_2 : Rule :=
  ⟨none, "四川省行政区域内从事酒类生产经营以及监督管理活动", .direct, "本条例", false⟩
theorem rule_c970b2b2d406_2 (e : Evidence) :
    review check_c970b2b2d406_2 e = expected check_c970b2b2d406_2 ↔ applies check_c970b2b2d406_2 e :=
  conclusion_iff check_c970b2b2d406_2 e
example : tests check_c970b2b2d406_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第二条（节选）　在四川省行政区域内从事野生植物保护、管理、发展和利用等活动，适用本条例。
直接适用与事项核对
-/
def check_8672e15a2269_2 : Rule :=
  ⟨none, "在四川省行政区域内从事野生植物保护、管理、发展和利用等活动", .direct, "本条例", false⟩
theorem rule_8672e15a2269_2 (e : Evidence) :
    review check_8672e15a2269_2 e = expected check_8672e15a2269_2 ↔ applies check_8672e15a2269_2 e :=
  conclusion_iff check_8672e15a2269_2 e
example : tests check_8672e15a2269_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第二条（节选）　四川省行政区域内铁路安全及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_48c372b2187b_2 : Rule :=
  ⟨none, "四川省行政区域内铁路安全及相关管理活动", .direct, "本条例", false⟩
theorem rule_48c372b2187b_2 (e : Evidence) :
    review check_48c372b2187b_2 e = expected check_48c372b2187b_2 ↔ applies check_48c372b2187b_2 e :=
  conclusion_iff check_48c372b2187b_2 e
example : tests check_48c372b2187b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第二条（节选）　在阆中古城保护区内的规划、保护、建设、管理等活动，适用本条例。
直接适用与事项核对
-/
def check_0ee331bcb530_2 : Rule :=
  ⟨none, "在阆中古城保护区内的规划、保护、建设、管理等活动", .direct, "本条例", false⟩
theorem rule_0ee331bcb530_2 (e : Evidence) :
    review check_0ee331bcb530_2 e = expected check_0ee331bcb530_2 ↔ applies check_0ee331bcb530_2 e :=
  conclusion_iff check_0ee331bcb530_2 e
example : tests check_0ee331bcb530_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省防灾避险人员安全转移若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b
原文节选
第二条（节选）　本规定适用于四川省行政区域内防灾避险人员安全转移的动员、撤离、临时性安置、返回等活动。
直接适用与事项核对
-/
def check_56826fc4c561_2 : Rule :=
  ⟨none, "四川省行政区域内防灾避险人员安全转移的动员、撤离、临时性安置、返回等活动", .direct, "本规定", false⟩
theorem rule_56826fc4c561_2 (e : Evidence) :
    review check_56826fc4c561_2 e = expected check_56826fc4c561_2 ↔ applies check_56826fc4c561_2 e :=
  conclusion_iff check_56826fc4c561_2 e
example : tests check_56826fc4c561_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第二条（节选）　四川省非税收入征收管理和监督适用本条例。
直接适用与事项核对
-/
def check_9285a0a8458d_2 : Rule :=
  ⟨none, "四川省非税收入征收管理和监督", .direct, "本条例", false⟩
theorem rule_9285a0a8458d_2 (e : Evidence) :
    review check_9285a0a8458d_2 e = expected check_9285a0a8458d_2 ↔ applies check_9285a0a8458d_2 e :=
  conclusion_iff check_9285a0a8458d_2 e
example : tests check_9285a0a8458d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第二条（节选）　开展预算审查监督工作参照本条例执行。
参照执行与事项核对
-/
def check_d224da2c6165_2 : Rule :=
  ⟨none, "开展预算审查监督工作", .byReference, "本条例执行", false⟩
theorem rule_d224da2c6165_2 (e : Evidence) :
    review check_d224da2c6165_2 e = expected check_d224da2c6165_2 ↔ applies check_d224da2c6165_2 e :=
  conclusion_iff check_d224da2c6165_2 e
example : tests check_d224da2c6165_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第二条（节选）　四川省行政区域内风景名胜区的设立、规划、保护、建设、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_176ca4b79cef_2 : Rule :=
  ⟨none, "四川省行政区域内风景名胜区的设立、规划、保护、建设、利用和管理", .direct, "本条例", false⟩
theorem rule_176ca4b79cef_2 (e : Evidence) :
    review check_176ca4b79cef_2 e = expected check_176ca4b79cef_2 ↔ applies check_176ca4b79cef_2 e :=
  conclusion_iff check_176ca4b79cef_2 e
example : tests check_176ca4b79cef_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第二条（节选）　本条例适用于四川省行政区域内饮用水水源保护及相关管理活动。
直接适用与事项核对
-/
def check_9a7ad601dfb4_2 : Rule :=
  ⟨none, "四川省行政区域内饮用水水源保护及相关管理活动", .direct, "本条例", false⟩
theorem rule_9a7ad601dfb4_2 (e : Evidence) :
    review check_9a7ad601dfb4_2 e = expected check_9a7ad601dfb4_2 ↔ applies check_9a7ad601dfb4_2 e :=
  conclusion_iff check_9a7ad601dfb4_2 e
example : tests check_9a7ad601dfb4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第二条（节选）　四川省行政区域内高标准农田规划、建设、管护、利用、保障、监督等活动，适用本条例。
直接适用与事项核对
-/
def check_fb28649ae4bb_2 : Rule :=
  ⟨none, "四川省行政区域内高标准农田规划、建设、管护、利用、保障、监督等活动", .direct, "本条例", false⟩
theorem rule_fb28649ae4bb_2 (e : Evidence) :
    review check_fb28649ae4bb_2 e = expected check_fb28649ae4bb_2 ↔ applies check_fb28649ae4bb_2 e :=
  conclusion_iff check_fb28649ae4bb_2 e
example : tests check_fb28649ae4bb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第二条（节选）　四川省行政区域内高速公路的规划、建设、养护、经营、服务、使用、管理等活动，适用本条例。
直接适用与事项核对
-/
def check_e5669cdbddaf_2 : Rule :=
  ⟨none, "四川省行政区域内高速公路的规划、建设、养护、经营、服务、使用、管理等活动", .direct, "本条例", false⟩
theorem rule_e5669cdbddaf_2 (e : Evidence) :
    review check_e5669cdbddaf_2 e = expected check_e5669cdbddaf_2 ↔ applies check_e5669cdbddaf_2 e :=
  conclusion_iff check_e5669cdbddaf_2 e
example : tests check_e5669cdbddaf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
