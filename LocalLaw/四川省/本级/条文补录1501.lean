import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第二十九条（节选）　鼓励企业参与自主报税、自助通关、自动审放、重点稽核等监管制度创新试点。
鼓励事项
-/
def check_ad3144615eaa_29 : Rule := ⟨.encourage, "", none, "企业参与自主报税、自助通关、自动审放、重点稽核等监管制度创新试点"⟩
theorem rule_ad3144615eaa_29 (e : Evidence) (c : Claim) :
    review check_ad3144615eaa_29 e c = .matchesText ↔ applies check_ad3144615eaa_29 e c :=
  matches_iff check_ad3144615eaa_29 e c
example : tests check_ad3144615eaa_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第三十六条（节选）　支持跨国公司在自贸试验区内成立全球或者区域结算中心。
支持事项
-/
def check_ad3144615eaa_36 : Rule := ⟨.support, "", none, "跨国公司在自贸试验区内成立全球或者区域结算中心"⟩
theorem rule_ad3144615eaa_36 (e : Evidence) (c : Claim) :
    review check_ad3144615eaa_36 e c = .matchesText ↔ applies check_ad3144615eaa_36 e c :=
  matches_iff check_ad3144615eaa_36 e c
example : tests check_ad3144615eaa_36 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第三十八条（节选）　鼓励各类金融机构在自贸试验区依法进行金融产品、业务、服务和风险管理等方面的创新。
鼓励事项
-/
def check_ad3144615eaa_38 : Rule := ⟨.encourage, "", none, "各类金融机构在自贸试验区依法进行金融产品、业务、服务和风险管理等方面的创新"⟩
theorem rule_ad3144615eaa_38 (e : Evidence) (c : Claim) :
    review check_ad3144615eaa_38 e c = .matchesText ↔ applies check_ad3144615eaa_38 e c :=
  matches_iff check_ad3144615eaa_38 e c
example : tests check_ad3144615eaa_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第三十七条（节选）　鼓励天府新区和周边区域推行污水处理、垃圾处理等环境基础设施规划建设统筹共享。
鼓励事项
-/
def check_58ca21d3338a_37 : Rule := ⟨.encourage, "", none, "天府新区和周边区域推行污水处理、垃圾处理等环境基础设施规划建设统筹共享"⟩
theorem rule_58ca21d3338a_37 (e : Evidence) (c : Claim) :
    review check_58ca21d3338a_37 e c = .matchesText ↔ applies check_58ca21d3338a_37 e c :=
  matches_iff check_58ca21d3338a_37 e c
example : tests check_58ca21d3338a_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第四十九条（节选）　鼓励各级司法机关入驻天府中央法务区。
鼓励事项
-/
def check_58ca21d3338a_49 : Rule := ⟨.encourage, "", none, "各级司法机关入驻天府中央法务区"⟩
theorem rule_58ca21d3338a_49 (e : Evidence) (c : Claim) :
    review check_58ca21d3338a_49 e c = .matchesText ↔ applies check_58ca21d3338a_49 e c :=
  matches_iff check_58ca21d3338a_49 e c
example : tests check_58ca21d3338a_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第二十条（节选）　鼓励农场、林场、牧场、渔场、水利工程管理单位、农民专业合作社等新型农业经营主体开展农业技术推广服务。
鼓励事项
-/
def check_ad07597c7608_20 : Rule := ⟨.encourage, "", none, "农场、林场、牧场、渔场、水利工程管理单位、农民专业合作社等新型农业经营主体开展农业技术推广服务"⟩
theorem rule_ad07597c7608_20 (e : Evidence) (c : Claim) :
    review check_ad07597c7608_20 e c = .matchesText ↔ applies check_ad07597c7608_20 e c :=
  matches_iff check_ad07597c7608_20 e c
example : tests check_ad07597c7608_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第三十九条（节选）　鼓励保险机构为土地经营权流转提供流转履约保证保险等多种形式保险服务。
鼓励事项
-/
def check_80fe59cdfa5f_39 : Rule := ⟨.encourage, "", none, "保险机构为土地经营权流转提供流转履约保证保险等多种形式保险服务"⟩
theorem rule_80fe59cdfa5f_39 (e : Evidence) (c : Claim) :
    review check_80fe59cdfa5f_39 e c = .matchesText ↔ applies check_80fe59cdfa5f_39 e c :=
  matches_iff check_80fe59cdfa5f_39 e c
example : tests check_80fe59cdfa5f_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第七条（节选）　鼓励农民专业合作社与国内其他地区农民专业合作社合作。
鼓励事项
-/
def check_9c84d3cee64d_7 : Rule := ⟨.encourage, "", none, "农民专业合作社与国内其他地区农民专业合作社合作"⟩
theorem rule_9c84d3cee64d_7 (e : Evidence) (c : Claim) :
    review check_9c84d3cee64d_7 e c = .matchesText ↔ applies check_9c84d3cee64d_7 e c :=
  matches_iff check_9c84d3cee64d_7 e c
example : tests check_9c84d3cee64d_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第二十六条（节选）　支持农村集体经济组织、家庭农场领办、创办或者加入农民专业合作社。
支持事项
-/
def check_9c84d3cee64d_26 : Rule := ⟨.support, "", none, "农村集体经济组织、家庭农场领办、创办或者加入农民专业合作社"⟩
theorem rule_9c84d3cee64d_26 (e : Evidence) (c : Claim) :
    review check_9c84d3cee64d_26 e c = .matchesText ↔ applies check_9c84d3cee64d_26 e c :=
  matches_iff check_9c84d3cee64d_26 e c
example : tests check_9c84d3cee64d_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第二十三条（节选）　鼓励村民委员会成员兼任村民小组组长。
鼓励事项
-/
def check_e485c6895669_23 : Rule := ⟨.encourage, "", none, "村民委员会成员兼任村民小组组长"⟩
theorem rule_e485c6895669_23 (e : Evidence) (c : Claim) :
    review check_e485c6895669_23 e c = .matchesText ↔ applies check_e485c6895669_23 e c :=
  matches_iff check_e485c6895669_23 e c
example : tests check_e485c6895669_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第十六条（节选）　鼓励和支持教育机构通过远程教育等方式为残疾人接受教育提供便利。
鼓励与支持事项
-/
def check_37f5db8a9828_16 : Rule := ⟨.both, "", none, "教育机构通过远程教育等方式为残疾人接受教育提供便利"⟩
theorem rule_37f5db8a9828_16 (e : Evidence) (c : Claim) :
    review check_37f5db8a9828_16 e c = .matchesText ↔ applies check_37f5db8a9828_16 e c :=
  matches_iff check_37f5db8a9828_16 e c
example : tests check_37f5db8a9828_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第九条（节选）　鼓励和支持社会力量参与水土保持工作。
鼓励与支持事项
-/
def check_6442fbee8fb4_9 : Rule := ⟨.both, "", none, "社会力量参与水土保持工作"⟩
theorem rule_6442fbee8fb4_9 (e : Evidence) (c : Claim) :
    review check_6442fbee8fb4_9 e c = .matchesText ↔ applies check_6442fbee8fb4_9 e c :=
  matches_iff check_6442fbee8fb4_9 e c
example : tests check_6442fbee8fb4_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第六条（节选）　鼓励单位和个人在已确定的用于养殖业的水域和滩涂发展养殖业。
鼓励事项
-/
def check_9fa4ccb2e777_6 : Rule := ⟨.encourage, "", none, "单位和个人在已确定的用于养殖业的水域和滩涂发展养殖业"⟩
theorem rule_9fa4ccb2e777_6 (e : Evidence) (c : Claim) :
    review check_9fa4ccb2e777_6 e c = .matchesText ↔ applies check_9fa4ccb2e777_6 e c :=
  matches_iff check_9fa4ccb2e777_6 e c
example : tests check_9fa4ccb2e777_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第十条（节选）　鼓励自然人、法人和非法人组织通过捐赠等方式参与三星堆遗址的保护。
鼓励事项
-/
def check_510d09dfe268_10 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织通过捐赠等方式参与三星堆遗址的保护"⟩
theorem rule_510d09dfe268_10 (e : Evidence) (c : Claim) :
    review check_510d09dfe268_10 e c = .matchesText ↔ applies check_510d09dfe268_10 e c :=
  matches_iff check_510d09dfe268_10 e c
example : tests check_510d09dfe268_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第二十一条（节选）　鼓励通过聘请文物保护员、设立群众性文物保护组织等方式协助开展三星堆遗址保护工作。
鼓励事项
-/
def check_510d09dfe268_21 : Rule := ⟨.encourage, "", none, "通过聘请文物保护员、设立群众性文物保护组织等方式协助开展三星堆遗址保护工作"⟩
theorem rule_510d09dfe268_21 (e : Evidence) (c : Claim) :
    review check_510d09dfe268_21 e c = .matchesText ↔ applies check_510d09dfe268_21 e c :=
  matches_iff check_510d09dfe268_21 e c
example : tests check_510d09dfe268_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第三十条（节选）　鼓励并支持高等学校、科研机构和专家学者等开展三星堆遗址相关的科学研究。
鼓励与支持事项
-/
def check_510d09dfe268_30 : Rule := ⟨.both, "", none, "高等学校、科研机构和专家学者等开展三星堆遗址相关的科学研究"⟩
theorem rule_510d09dfe268_30 (e : Evidence) (c : Claim) :
    review check_510d09dfe268_30 e c = .matchesText ↔ applies check_510d09dfe268_30 e c :=
  matches_iff check_510d09dfe268_30 e c
example : tests check_510d09dfe268_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第三十一条（节选）　鼓励运用现代科技手段实施三星堆遗址数字化保护、监测、展示和传播。
鼓励事项
-/
def check_510d09dfe268_31 : Rule := ⟨.encourage, "", none, "运用现代科技手段实施三星堆遗址数字化保护、监测、展示和传播"⟩
theorem rule_510d09dfe268_31 (e : Evidence) (c : Claim) :
    review check_510d09dfe268_31 e c = .matchesText ↔ applies check_510d09dfe268_31 e c :=
  matches_iff check_510d09dfe268_31 e c
example : tests check_510d09dfe268_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第十八条（节选）　鼓励单位和个人依法采取专利入股、质押、转让、许可等方式促进专利实施。
鼓励事项
-/
def check_f1f6318e690d_18 : Rule := ⟨.encourage, "", none, "单位和个人依法采取专利入股、质押、转让、许可等方式促进专利实施"⟩
theorem rule_f1f6318e690d_18 (e : Evidence) (c : Claim) :
    review check_f1f6318e690d_18 e c = .matchesText ↔ applies check_f1f6318e690d_18 e c :=
  matches_iff check_f1f6318e690d_18 e c
example : tests check_f1f6318e690d_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第四十九条（节选）　支持中医医疗机构和从业人员加强中医药创新成果和经典名方、民间验方等专利、商标、地理标志、植物新品种权、商业秘密等知识产权保护。
支持事项
-/
def check_269e820c5cf3_49 : Rule := ⟨.support, "", none, "中医医疗机构和从业人员加强中医药创新成果和经典名方、民间验方等专利、商标、地理标志、植物新品种权、商业秘密等知识产权保护"⟩
theorem rule_269e820c5cf3_49 (e : Evidence) (c : Claim) :
    review check_269e820c5cf3_49 e c = .matchesText ↔ applies check_269e820c5cf3_49 e c :=
  matches_iff check_269e820c5cf3_49 e c
example : tests check_269e820c5cf3_49 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第二十二条（节选）　鼓励境内外各种合法主体在本省依法设立各种研究与开发基金。
鼓励事项
-/
def check_6672fb9fa0a5_22 : Rule := ⟨.encourage, "", none, "境内外各种合法主体在本省依法设立各种研究与开发基金"⟩
theorem rule_6672fb9fa0a5_22 (e : Evidence) (c : Claim) :
    review check_6672fb9fa0a5_22 e c = .matchesText ↔ applies check_6672fb9fa0a5_22 e c :=
  matches_iff check_6672fb9fa0a5_22 e c
example : tests check_6672fb9fa0a5_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第十三条（节选）　支持各类企业在四川设立总部机构、研发中心、结算中心、永久会址等。
支持事项
-/
def check_09cb5b8524e2_13 : Rule := ⟨.support, "", none, "各类企业在四川设立总部机构、研发中心、结算中心、永久会址等"⟩
theorem rule_09cb5b8524e2_13 (e : Evidence) (c : Claim) :
    review check_09cb5b8524e2_13 e c = .matchesText ↔ applies check_09cb5b8524e2_13 e c :=
  matches_iff check_09cb5b8524e2_13 e c
example : tests check_09cb5b8524e2_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第二十九条（节选）　鼓励符合条件的医疗卫生机构与专业体育运动队开展合作；
鼓励事项
-/
def check_f25451725166_29 : Rule := ⟨.encourage, "", some "符合条件的", "医疗卫生机构与专业体育运动队开展合作"⟩
theorem rule_f25451725166_29 (e : Evidence) (c : Claim) :
    review check_f25451725166_29 e c = .matchesText ↔ applies check_f25451725166_29 e c :=
  matches_iff check_f25451725166_29 e c
example : tests check_f25451725166_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第四十九条（节选）　鼓励和支持优秀民族、民间、民俗传统体育项目的发掘、整理、保护、推广和创新。
鼓励与支持事项
-/
def check_f25451725166_49 : Rule := ⟨.both, "", none, "优秀民族、民间、民俗传统体育项目的发掘、整理、保护、推广和创新"⟩
theorem rule_f25451725166_49 (e : Evidence) (c : Claim) :
    review check_f25451725166_49 e c = .matchesText ↔ applies check_f25451725166_49 e c :=
  matches_iff check_f25451725166_49 e c
example : tests check_f25451725166_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第五十条（节选）　鼓励引进国内外高水平运动员、教练员、裁判员等体育专业人才以及运动训练、体育科研、运动医学等领域优秀人才。
鼓励事项
-/
def check_f25451725166_50 : Rule := ⟨.encourage, "", none, "引进国内外高水平运动员、教练员、裁判员等体育专业人才以及运动训练、体育科研、运动医学等领域优秀人才"⟩
theorem rule_f25451725166_50 (e : Evidence) (c : Claim) :
    review check_f25451725166_50 e c = .matchesText ↔ applies check_f25451725166_50 e c :=
  matches_iff check_f25451725166_50 e c
example : tests check_f25451725166_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文节选
第二十五条（节选）　支持川菜生产经营者运用新技术、新设备实施改造升级。
支持事项
-/
def check_330e0bd7a221_25 : Rule := ⟨.support, "", none, "川菜生产经营者运用新技术、新设备实施改造升级"⟩
theorem rule_330e0bd7a221_25 (e : Evidence) (c : Claim) :
    review check_330e0bd7a221_25 e c = .matchesText ↔ applies check_330e0bd7a221_25 e c :=
  matches_iff check_330e0bd7a221_25 e c
example : tests check_330e0bd7a221_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第二十九条（节选）　支持企业加大对科技成果转化的经费投入力度。
支持事项
-/
def check_f0cd6d75015f_29 : Rule := ⟨.support, "", none, "企业加大对科技成果转化的经费投入力度"⟩
theorem rule_f0cd6d75015f_29 (e : Evidence) (c : Claim) :
    review check_f0cd6d75015f_29 e c = .matchesText ↔ applies check_f0cd6d75015f_29 e c :=
  matches_iff check_f0cd6d75015f_29 e c
example : tests check_f0cd6d75015f_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第三十六条（节选）　鼓励企业与研究开发机构、高等院校及其他组织建立科技人员双向流动、项目合作等人才合作交流机制。
鼓励事项
-/
def check_f0cd6d75015f_36 : Rule := ⟨.encourage, "", none, "企业与研究开发机构、高等院校及其他组织建立科技人员双向流动、项目合作等人才合作交流机制"⟩
theorem rule_f0cd6d75015f_36 (e : Evidence) (c : Claim) :
    review check_f0cd6d75015f_36 e c = .matchesText ↔ applies check_f0cd6d75015f_36 e c :=
  matches_iff check_f0cd6d75015f_36 e c
example : tests check_f0cd6d75015f_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第六条（节选）　鼓励社会力量组织开展全民健身活动。
鼓励事项
-/
def check_b9927828a38e_6 : Rule := ⟨.encourage, "", none, "社会力量组织开展全民健身活动"⟩
theorem rule_b9927828a38e_6 (e : Evidence) (c : Claim) :
    review check_b9927828a38e_6 e c = .matchesText ↔ applies check_b9927828a38e_6 e c :=
  matches_iff check_b9927828a38e_6 e c
example : tests check_b9927828a38e_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第十四条（节选）　鼓励发展少数民族传统体育项目。
鼓励事项
-/
def check_b9927828a38e_14 : Rule := ⟨.encourage, "", none, "发展少数民族传统体育项目"⟩
theorem rule_b9927828a38e_14 (e : Evidence) (c : Claim) :
    review check_b9927828a38e_14 e c = .matchesText ↔ applies check_b9927828a38e_14 e c :=
  matches_iff check_b9927828a38e_14 e c
example : tests check_b9927828a38e_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第二十二条（节选）　鼓励社会力量投资建设面向社会的体育健身设施和体育健身经营场所。
鼓励事项
-/
def check_b9927828a38e_22 : Rule := ⟨.encourage, "", none, "社会力量投资建设面向社会的体育健身设施和体育健身经营场所"⟩
theorem rule_b9927828a38e_22 (e : Evidence) (c : Claim) :
    review check_b9927828a38e_22 e c = .matchesText ↔ applies check_b9927828a38e_22 e c :=
  matches_iff check_b9927828a38e_22 e c
example : tests check_b9927828a38e_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第二十条（节选）　鼓励和支持社会力量举办的图书馆（室）纳入总分馆体系。
鼓励与支持事项
-/
def check_34b61cae5968_20 : Rule := ⟨.both, "", none, "社会力量举办的图书馆（室）纳入总分馆体系"⟩
theorem rule_34b61cae5968_20 (e : Evidence) (c : Claim) :
    review check_34b61cae5968_20 e c = .matchesText ↔ applies check_34b61cae5968_20 e c :=
  matches_iff check_34b61cae5968_20 e c
example : tests check_34b61cae5968_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第四十四条（节选）　鼓励和支持公共图书馆开展科普阅读推广活动、探索科普阅读服务项目。
鼓励与支持事项
-/
def check_34b61cae5968_44 : Rule := ⟨.both, "", none, "公共图书馆开展科普阅读推广活动、探索科普阅读服务项目"⟩
theorem rule_34b61cae5968_44 (e : Evidence) (c : Claim) :
    review check_34b61cae5968_44 e c = .matchesText ↔ applies check_34b61cae5968_44 e c :=
  matches_iff check_34b61cae5968_44 e c
example : tests check_34b61cae5968_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第五十一条（节选）　鼓励和支持文艺工作者、文艺表演团体、演出场所经营单位、艺术院校等开展面向大众的文艺展演、艺术培训、文艺创作等全民艺术普及活动。
鼓励与支持事项
-/
def check_82476df2b9e5_51 : Rule := ⟨.both, "", none, "文艺工作者、文艺表演团体、演出场所经营单位、艺术院校等开展面向大众的文艺展演、艺术培训、文艺创作等全民艺术普及活动"⟩
theorem rule_82476df2b9e5_51 (e : Evidence) (c : Claim) :
    review check_82476df2b9e5_51 e c = .matchesText ↔ applies check_82476df2b9e5_51 e c :=
  matches_iff check_82476df2b9e5_51 e c
example : tests check_82476df2b9e5_51 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第五十三条（节选）　鼓励和支持公民、法人和其他组织参与公共文化设施的建设、运营和管理。
鼓励与支持事项
-/
def check_82476df2b9e5_53 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与公共文化设施的建设、运营和管理"⟩
theorem rule_82476df2b9e5_53 (e : Evidence) (c : Claim) :
    review check_82476df2b9e5_53 e c = .matchesText ↔ applies check_82476df2b9e5_53 e c :=
  matches_iff check_82476df2b9e5_53 e c
example : tests check_82476df2b9e5_53 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第五十五条（节选）　鼓励文化专业人员、高校毕业生和志愿者等到基层从事公共文化服务工作。
鼓励事项
-/
def check_82476df2b9e5_55 : Rule := ⟨.encourage, "", none, "文化专业人员、高校毕业生和志愿者等到基层从事公共文化服务工作"⟩
theorem rule_82476df2b9e5_55 (e : Evidence) (c : Claim) :
    review check_82476df2b9e5_55 e c = .matchesText ↔ applies check_82476df2b9e5_55 e c :=
  matches_iff check_82476df2b9e5_55 e c
example : tests check_82476df2b9e5_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第三十三条（节选）　鼓励基层法律服务工作者担任村（社区）法律顾问。
鼓励事项
-/
def check_711c07427cd1_33 : Rule := ⟨.encourage, "", none, "基层法律服务工作者担任村（社区）法律顾问"⟩
theorem rule_711c07427cd1_33 (e : Evidence) (c : Claim) :
    review check_711c07427cd1_33 e c = .matchesText ↔ applies check_711c07427cd1_33 e c :=
  matches_iff check_711c07427cd1_33 e c
example : tests check_711c07427cd1_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第二十六条（节选）　支持通过社区助浴点、流动助浴车、入户助浴等为老年人提供助浴服务。
支持事项
-/
def check_45cf83735c66_26 : Rule := ⟨.support, "", none, "通过社区助浴点、流动助浴车、入户助浴等为老年人提供助浴服务"⟩
theorem rule_45cf83735c66_26 (e : Evidence) (c : Claim) :
    review check_45cf83735c66_26 e c = .matchesText ↔ applies check_45cf83735c66_26 e c :=
  matches_iff check_45cf83735c66_26 e c
example : tests check_45cf83735c66_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第二十七条（节选）　支持养老服务机构、村（居）民委员会等为老年人提供日间照料、短期托养、康复护理以及康复辅助器具租赁等服务。
支持事项
-/
def check_45cf83735c66_27 : Rule := ⟨.support, "", none, "养老服务机构、村（居）民委员会等为老年人提供日间照料、短期托养、康复护理以及康复辅助器具租赁等服务"⟩
theorem rule_45cf83735c66_27 (e : Evidence) (c : Claim) :
    review check_45cf83735c66_27 e c = .matchesText ↔ applies check_45cf83735c66_27 e c :=
  matches_iff check_45cf83735c66_27 e c
example : tests check_45cf83735c66_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第三十五条（节选）　鼓励有条件的医疗机构开设老年病科。
鼓励事项
-/
def check_45cf83735c66_35 : Rule := ⟨.encourage, "", some "有条件的", "医疗机构开设老年病科"⟩
theorem rule_45cf83735c66_35 (e : Evidence) (c : Claim) :
    review check_45cf83735c66_35 e c = .matchesText ↔ applies check_45cf83735c66_35 e c :=
  matches_iff check_45cf83735c66_35 e c
example : tests check_45cf83735c66_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第三十六条（节选）　支持有条件的医疗卫生机构为居家失能、失智、慢性病、高龄、残疾等行动不便或者确有困难的老年人提供家庭病床、上门巡诊等居家医疗服务。
支持事项
-/
def check_45cf83735c66_36 : Rule := ⟨.support, "", some "有条件的", "医疗卫生机构为居家失能、失智、慢性病、高龄、残疾等行动不便或者确有困难的老年人提供家庭病床、上门巡诊等居家医疗服务"⟩
theorem rule_45cf83735c66_36 (e : Evidence) (c : Claim) :
    review check_45cf83735c66_36 e c = .matchesText ↔ applies check_45cf83735c66_36 e c :=
  matches_iff check_45cf83735c66_36 e c
example : tests check_45cf83735c66_36 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第三十八条（节选）　鼓励医养结合机构设立失智老年人照护专区（单元）。
鼓励事项
-/
def check_45cf83735c66_38 : Rule := ⟨.encourage, "", none, "医养结合机构设立失智老年人照护专区（单元）"⟩
theorem rule_45cf83735c66_38 (e : Evidence) (c : Claim) :
    review check_45cf83735c66_38 e c = .matchesText ↔ applies check_45cf83735c66_38 e c :=
  matches_iff check_45cf83735c66_38 e c
example : tests check_45cf83735c66_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第四十七条（节选）　鼓励保险机构开发适合老年人需求的健康保险、意外伤害保险、护理保险和面向养老服务机构的责任保险、财产保险等保险产品。
鼓励事项
-/
def check_45cf83735c66_47 : Rule := ⟨.encourage, "", none, "保险机构开发适合老年人需求的健康保险、意外伤害保险、护理保险和面向养老服务机构的责任保险、财产保险等保险产品"⟩
theorem rule_45cf83735c66_47 (e : Evidence) (c : Claim) :
    review check_45cf83735c66_47 e c = .matchesText ↔ applies check_45cf83735c66_47 e c :=
  matches_iff check_45cf83735c66_47 e c
example : tests check_45cf83735c66_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第五十一条（节选）　支持养老服务与文化、体育、教育、健康、旅游、金融等行业的融合发展。
支持事项
-/
def check_45cf83735c66_51 : Rule := ⟨.support, "", none, "养老服务与文化、体育、教育、健康、旅游、金融等行业的融合发展"⟩
theorem rule_45cf83735c66_51 (e : Evidence) (c : Claim) :
    review check_45cf83735c66_51 e c = .matchesText ↔ applies check_45cf83735c66_51 e c :=
  matches_iff check_45cf83735c66_51 e c
example : tests check_45cf83735c66_51 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第五十四条（节选）　支持基层医疗卫生机构为老年人提供健康评估、健康管理、康复指导、家庭医生等服务。
支持事项
-/
def check_45cf83735c66_54 : Rule := ⟨.support, "", none, "基层医疗卫生机构为老年人提供健康评估、健康管理、康复指导、家庭医生等服务"⟩
theorem rule_45cf83735c66_54 (e : Evidence) (c : Claim) :
    review check_45cf83735c66_54 e c = .matchesText ↔ applies check_45cf83735c66_54 e c :=
  matches_iff check_45cf83735c66_54 e c
example : tests check_45cf83735c66_54 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第七条（节选）　鼓励单位参加依法成立的内部审计自律组织。
鼓励事项
-/
def check_d6cd9254226c_7 : Rule := ⟨.encourage, "", none, "单位参加依法成立的内部审计自律组织"⟩
theorem rule_d6cd9254226c_7 (e : Evidence) (c : Claim) :
    review check_d6cd9254226c_7 e c = .matchesText ↔ applies check_d6cd9254226c_7 e c :=
  matches_iff check_d6cd9254226c_7 e c
example : tests check_d6cd9254226c_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第三十四条（节选）　鼓励种子行业协会组织开展科技联合攻关、品种筛选试验。
鼓励事项
-/
def check_8eec834cef52_34 : Rule := ⟨.encourage, "", none, "种子行业协会组织开展科技联合攻关、品种筛选试验"⟩
theorem rule_8eec834cef52_34 (e : Evidence) (c : Claim) :
    review check_8eec834cef52_34 e c = .matchesText ↔ applies check_8eec834cef52_34 e c :=
  matches_iff check_8eec834cef52_34 e c
example : tests check_8eec834cef52_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第四十六条（节选）　鼓励探索具备条件的农村公路与国省道干线合并养护、与农村集体经济发展联动养护等农村公路养护新模式。
鼓励事项
-/
def check_a98e25c936a4_46 : Rule := ⟨.encourage, "", none, "探索具备条件的农村公路与国省道干线合并养护、与农村集体经济发展联动养护等农村公路养护新模式"⟩
theorem rule_a98e25c936a4_46 (e : Evidence) (c : Claim) :
    review check_a98e25c936a4_46 e c = .matchesText ↔ applies check_a98e25c936a4_46 e c :=
  matches_iff check_a98e25c936a4_46 e c
example : tests check_a98e25c936a4_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第四十八条（节选）　鼓励开展农村公路灾毁保险工作。
鼓励事项
-/
def check_a98e25c936a4_48 : Rule := ⟨.encourage, "", none, "开展农村公路灾毁保险工作"⟩
theorem rule_a98e25c936a4_48 (e : Evidence) (c : Claim) :
    review check_a98e25c936a4_48 e c = .matchesText ↔ applies check_a98e25c936a4_48 e c :=
  matches_iff check_a98e25c936a4_48 e c
example : tests check_a98e25c936a4_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第五十二条（节选）　鼓励利用客货运输站（场）建设集农村客运、物流、电商、文化旅游、餐饮购物、能源补给、汽车维修、驾驶培训、应急储备等多功能为一体的综合服务站点。
鼓励事项
-/
def check_a98e25c936a4_52 : Rule := ⟨.encourage, "", none, "利用客货运输站（场）建设集农村客运、物流、电商、文化旅游、餐饮购物、能源补给、汽车维修、驾驶培训、应急储备等多功能为一体的综合服务站点"⟩
theorem rule_a98e25c936a4_52 (e : Evidence) (c : Claim) :
    review check_a98e25c936a4_52 e c = .matchesText ↔ applies check_a98e25c936a4_52 e c :=
  matches_iff check_a98e25c936a4_52 e c
example : tests check_a98e25c936a4_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第二十五条（节选）　鼓励社会各类组织和社会力量引进项目、资金和技术等参与扶贫开发。
鼓励事项
-/
def check_e3cbfb10407a_25 : Rule := ⟨.encourage, "", none, "社会各类组织和社会力量引进项目、资金和技术等参与扶贫开发"⟩
theorem rule_e3cbfb10407a_25 (e : Evidence) (c : Claim) :
    review check_e3cbfb10407a_25 e c = .matchesText ↔ applies check_e3cbfb10407a_25 e c :=
  matches_iff check_e3cbfb10407a_25 e c
example : tests check_e3cbfb10407a_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第二十六条（节选）　鼓励和支持贫困地区县域金融机构将新增可贷资金主要留在当地使用。
鼓励与支持事项
-/
def check_e3cbfb10407a_26 : Rule := ⟨.both, "", none, "贫困地区县域金融机构将新增可贷资金主要留在当地使用"⟩
theorem rule_e3cbfb10407a_26 (e : Evidence) (c : Claim) :
    review check_e3cbfb10407a_26 e c = .matchesText ↔ applies check_e3cbfb10407a_26 e c :=
  matches_iff check_e3cbfb10407a_26 e c
example : tests check_e3cbfb10407a_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第二十七条（节选）　鼓励和支持农村机电提灌站在保障灌溉的前提下开展多种经营。
鼓励与支持事项
-/
def check_b6471b7a2ca4_27 : Rule := ⟨.both, "", none, "农村机电提灌站在保障灌溉的前提下开展多种经营"⟩
theorem rule_b6471b7a2ca4_27 (e : Evidence) (c : Claim) :
    review check_b6471b7a2ca4_27 e c = .matchesText ↔ applies check_b6471b7a2ca4_27 e c :=
  matches_iff check_b6471b7a2ca4_27 e c
example : tests check_b6471b7a2ca4_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第三十七条（节选）　鼓励符合条件的农村集体经济组织承接政府购买服务、财政投入的农村小型公共基础设施项目的建设管理。
鼓励事项
-/
def check_54a20cbc41e7_37 : Rule := ⟨.encourage, "", some "符合条件的", "农村集体经济组织承接政府购买服务、财政投入的农村小型公共基础设施项目的建设管理"⟩
theorem rule_54a20cbc41e7_37 (e : Evidence) (c : Claim) :
    review check_54a20cbc41e7_37 e c = .matchesText ↔ applies check_54a20cbc41e7_37 e c :=
  matches_iff check_54a20cbc41e7_37 e c
example : tests check_54a20cbc41e7_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第十五条（节选）　鼓励社会力量举办的医疗机构参与医疗服务合作机制。
鼓励事项
-/
def check_c250768a7f1e_15 : Rule := ⟨.encourage, "", none, "社会力量举办的医疗机构参与医疗服务合作机制"⟩
theorem rule_c250768a7f1e_15 (e : Evidence) (c : Claim) :
    review check_c250768a7f1e_15 e c = .matchesText ↔ applies check_c250768a7f1e_15 e c :=
  matches_iff check_c250768a7f1e_15 e c
example : tests check_c250768a7f1e_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第十一条（节选）　支持华侨和华侨投资企业进行专利申请、商标注册、著作权登记等活动。
支持事项
-/
def check_3b792411e3e0_11 : Rule := ⟨.support, "", none, "华侨和华侨投资企业进行专利申请、商标注册、著作权登记等活动"⟩
theorem rule_3b792411e3e0_11 (e : Evidence) (c : Claim) :
    review check_3b792411e3e0_11 e c = .matchesText ↔ applies check_3b792411e3e0_11 e c :=
  matches_iff check_3b792411e3e0_11 e c
example : tests check_3b792411e3e0_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第八条（节选）　鼓励公民、组织合法收藏古籍。
鼓励事项
-/
def check_6e8a1f28d88d_8 : Rule := ⟨.encourage, "", none, "公民、组织合法收藏古籍"⟩
theorem rule_6e8a1f28d88d_8 (e : Evidence) (c : Claim) :
    review check_6e8a1f28d88d_8 e c = .matchesText ↔ applies check_6e8a1f28d88d_8 e c :=
  matches_iff check_6e8a1f28d88d_8 e c
example : tests check_6e8a1f28d88d_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第十条（节选）　鼓励公民、组织通过捐赠、资助、志愿服务、依法设立基金会等形式参与古籍保护利用。
鼓励事项
-/
def check_6e8a1f28d88d_10 : Rule := ⟨.encourage, "", none, "公民、组织通过捐赠、资助、志愿服务、依法设立基金会等形式参与古籍保护利用"⟩
theorem rule_6e8a1f28d88d_10 (e : Evidence) (c : Claim) :
    review check_6e8a1f28d88d_10 e c = .matchesText ↔ applies check_6e8a1f28d88d_10 e c :=
  matches_iff check_6e8a1f28d88d_10 e c
example : tests check_6e8a1f28d88d_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第二十七条（节选）　鼓励农村生活垃圾源头减量。
鼓励事项
-/
def check_4c3f3d7c25e8_27 : Rule := ⟨.encourage, "", none, "农村生活垃圾源头减量"⟩
theorem rule_4c3f3d7c25e8_27 (e : Evidence) (c : Claim) :
    review check_4c3f3d7c25e8_27 e c = .matchesText ↔ applies check_4c3f3d7c25e8_27 e c :=
  matches_iff check_4c3f3d7c25e8_27 e c
example : tests check_4c3f3d7c25e8_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第十七条（节选）　鼓励和支持部门、行业、单位编纂部门志、行业志、专业志及年鉴。
鼓励与支持事项
-/
def check_aae3b2e48026_17 : Rule := ⟨.both, "", none, "部门、行业、单位编纂部门志、行业志、专业志及年鉴"⟩
theorem rule_aae3b2e48026_17 (e : Evidence) (c : Claim) :
    review check_aae3b2e48026_17 e c = .matchesText ↔ applies check_aae3b2e48026_17 e c :=
  matches_iff check_aae3b2e48026_17 e c
example : tests check_aae3b2e48026_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第二十二条（节选）　鼓励高等院校、科研机构开设与地方志有关的专业或者课程；
鼓励事项
-/
def check_aae3b2e48026_22 : Rule := ⟨.encourage, "", none, "高等院校、科研机构开设与地方志有关的专业或者课程"⟩
theorem rule_aae3b2e48026_22 (e : Evidence) (c : Claim) :
    review check_aae3b2e48026_22 e c = .matchesText ↔ applies check_aae3b2e48026_22 e c :=
  matches_iff check_aae3b2e48026_22 e c
example : tests check_aae3b2e48026_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第九条（节选）　鼓励社会资本参与地质灾害防治有关工作。
鼓励事项
-/
def check_8e7ec063d542_9 : Rule := ⟨.encourage, "", none, "社会资本参与地质灾害防治有关工作"⟩
theorem rule_8e7ec063d542_9 (e : Evidence) (c : Claim) :
    review check_8e7ec063d542_9 e c = .matchesText ↔ applies check_8e7ec063d542_9 e c :=
  matches_iff check_8e7ec063d542_9 e c
example : tests check_8e7ec063d542_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第二十一条（节选）　鼓励开展城市设计。
鼓励事项
-/
def check_8797dac80494_21 : Rule := ⟨.encourage, "", none, "开展城市设计"⟩
theorem rule_8797dac80494_21 (e : Evidence) (c : Claim) :
    review check_8797dac80494_21 e c = .matchesText ↔ applies check_8797dac80494_21 e c :=
  matches_iff check_8797dac80494_21 e c
example : tests check_8797dac80494_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第三十六条（节选）　鼓励社会资本参与城市供水基础设施的建设和运营。
鼓励事项
-/
def check_c9d1e62c7bd2_36 : Rule := ⟨.encourage, "", none, "社会资本参与城市供水基础设施的建设和运营"⟩
theorem rule_c9d1e62c7bd2_36 (e : Evidence) (c : Claim) :
    review check_c9d1e62c7bd2_36 e c = .matchesText ↔ applies check_c9d1e62c7bd2_36 e c :=
  matches_iff check_c9d1e62c7bd2_36 e c
example : tests check_c9d1e62c7bd2_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第二十条（节选）　鼓励基层法律服务工作者在自治州、自治县、民族乡等法律服务资源不足的地区申请执业。
鼓励事项
-/
def check_fa60f12b1b44_20 : Rule := ⟨.encourage, "", none, "基层法律服务工作者在自治州、自治县、民族乡等法律服务资源不足的地区申请执业"⟩
theorem rule_fa60f12b1b44_20 (e : Evidence) (c : Claim) :
    review check_fa60f12b1b44_20 e c = .matchesText ↔ applies check_fa60f12b1b44_20 e c :=
  matches_iff check_fa60f12b1b44_20 e c
example : tests check_fa60f12b1b44_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第十六条（节选）　鼓励天然林保护范围内的单位和个人使用木材替代品。
鼓励事项
-/
def check_0b15e21c1158_16 : Rule := ⟨.encourage, "", none, "天然林保护范围内的单位和个人使用木材替代品"⟩
theorem rule_0b15e21c1158_16 (e : Evidence) (c : Claim) :
    review check_0b15e21c1158_16 e c = .matchesText ↔ applies check_0b15e21c1158_16 e c :=
  matches_iff check_0b15e21c1158_16 e c
example : tests check_0b15e21c1158_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第四条（节选）　鼓励外出务工返乡人员、退役军人、专业技术人员、高等学校和职业学校毕业生等创办家庭农场。
鼓励事项
-/
def check_bbe9936eb733_4 : Rule := ⟨.encourage, "", none, "外出务工返乡人员、退役军人、专业技术人员、高等学校和职业学校毕业生等创办家庭农场"⟩
theorem rule_bbe9936eb733_4 (e : Evidence) (c : Claim) :
    review check_bbe9936eb733_4 e c = .matchesText ↔ applies check_bbe9936eb733_4 e c :=
  matches_iff check_bbe9936eb733_4 e c
example : tests check_bbe9936eb733_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第二十条（节选）　鼓励家庭农场采取农艺节水、工程节水、管理节水等节水措施。
鼓励事项
-/
def check_bbe9936eb733_20 : Rule := ⟨.encourage, "", none, "家庭农场采取农艺节水、工程节水、管理节水等节水措施"⟩
theorem rule_bbe9936eb733_20 (e : Evidence) (c : Claim) :
    review check_bbe9936eb733_20 e c = .matchesText ↔ applies check_bbe9936eb733_20 e c :=
  matches_iff check_bbe9936eb733_20 e c
example : tests check_bbe9936eb733_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第二十三条（节选）　鼓励家庭农场参与农田水利、农业产业强镇、现代农业园区、优势特色产业集群等各类涉农项目建设和运行管理。
鼓励事项
-/
def check_bbe9936eb733_23 : Rule := ⟨.encourage, "", none, "家庭农场参与农田水利、农业产业强镇、现代农业园区、优势特色产业集群等各类涉农项目建设和运行管理"⟩
theorem rule_bbe9936eb733_23 (e : Evidence) (c : Claim) :
    review check_bbe9936eb733_23 e c = .matchesText ↔ applies check_bbe9936eb733_23 e c :=
  matches_iff check_bbe9936eb733_23 e c
example : tests check_bbe9936eb733_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第二十一条（节选）　鼓励居民委员会、村民委员会将依法履行家庭教育责任、优良家风建设、未成年人保护关爱等内容纳入居民公约、村规民约。
鼓励事项
-/
def check_d190300b76ac_21 : Rule := ⟨.encourage, "", none, "居民委员会、村民委员会将依法履行家庭教育责任、优良家风建设、未成年人保护关爱等内容纳入居民公约、村规民约"⟩
theorem rule_d190300b76ac_21 (e : Evidence) (c : Claim) :
    review check_d190300b76ac_21 e c = .matchesText ↔ applies check_d190300b76ac_21 e c :=
  matches_iff check_d190300b76ac_21 e c
example : tests check_d190300b76ac_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第五条（节选）　鼓励相关县（市、区）所辖的村（居）民委员会在村规民约（居民公约）中对川剧保护传承予以约定。
鼓励事项
-/
def check_4f733ee067d6_5 : Rule := ⟨.encourage, "", none, "相关县（市、区）所辖的村（居）民委员会在村规民约（居民公约）中对川剧保护传承予以约定"⟩
theorem rule_4f733ee067d6_5 (e : Evidence) (c : Claim) :
    review check_4f733ee067d6_5 e c = .matchesText ↔ applies check_4f733ee067d6_5 e c :=
  matches_iff check_4f733ee067d6_5 e c
example : tests check_4f733ee067d6_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第十五条（节选）　支持符合条件的优秀川剧人才申报国家和省级人才计划（项目）。
支持事项
-/
def check_4f733ee067d6_15 : Rule := ⟨.support, "", some "符合条件的", "优秀川剧人才申报国家和省级人才计划（项目）"⟩
theorem rule_4f733ee067d6_15 (e : Evidence) (c : Claim) :
    review check_4f733ee067d6_15 e c = .matchesText ↔ applies check_4f733ee067d6_15 e c :=
  matches_iff check_4f733ee067d6_15 e c
example : tests check_4f733ee067d6_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第三十条（节选）　鼓励金融机构提供对川剧的金融服务。
鼓励事项
-/
def check_4f733ee067d6_30 : Rule := ⟨.encourage, "", none, "金融机构提供对川剧的金融服务"⟩
theorem rule_4f733ee067d6_30 (e : Evidence) (c : Claim) :
    review check_4f733ee067d6_30 e c = .matchesText ↔ applies check_4f733ee067d6_30 e c :=
  matches_iff check_4f733ee067d6_30 e c
example : tests check_4f733ee067d6_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第十三条（节选）　鼓励采用工程总承包、建筑师负责制、全过程工程咨询等现代建设工程组织管理模式。
鼓励事项
-/
def check_0173abf23bc5_13 : Rule := ⟨.encourage, "", none, "采用工程总承包、建筑师负责制、全过程工程咨询等现代建设工程组织管理模式"⟩
theorem rule_0173abf23bc5_13 (e : Evidence) (c : Claim) :
    review check_0173abf23bc5_13 e c = .matchesText ↔ applies check_0173abf23bc5_13 e c :=
  matches_iff check_0173abf23bc5_13 e c
example : tests check_0173abf23bc5_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第十五条（节选）　鼓励增加勘察、设计方案的优劣在评标指标中的权重。
鼓励事项
-/
def check_0173abf23bc5_15 : Rule := ⟨.encourage, "", none, "增加勘察、设计方案的优劣在评标指标中的权重"⟩
theorem rule_0173abf23bc5_15 (e : Evidence) (c : Claim) :
    review check_0173abf23bc5_15 e c = .matchesText ↔ applies check_0173abf23bc5_15 e c :=
  matches_iff check_0173abf23bc5_15 e c
example : tests check_0173abf23bc5_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第二十六条（节选）　鼓励资源消耗少、环境影响小、科技含量高、产出效益好、投资强度大、产业关联度强、发展可持续、具有自主知识产权的项目进入开发区。
鼓励事项
-/
def check_5a1f24bec953_26 : Rule := ⟨.encourage, "", none, "资源消耗少、环境影响小、科技含量高、产出效益好、投资强度大、产业关联度强、发展可持续、具有自主知识产权的项目进入开发区"⟩
theorem rule_5a1f24bec953_26 (e : Evidence) (c : Claim) :
    review check_5a1f24bec953_26 e c = .matchesText ↔ applies check_5a1f24bec953_26 e c :=
  matches_iff check_5a1f24bec953_26 e c
example : tests check_5a1f24bec953_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第三十四条（节选）　支持符合条件的开发区开发运营企业上市和发行债券。
支持事项
-/
def check_5a1f24bec953_34 : Rule := ⟨.support, "", some "符合条件的", "开发区开发运营企业上市和发行债券"⟩
theorem rule_5a1f24bec953_34 (e : Evidence) (c : Claim) :
    review check_5a1f24bec953_34 e c = .matchesText ↔ applies check_5a1f24bec953_34 e c :=
  matches_iff check_5a1f24bec953_34 e c
example : tests check_5a1f24bec953_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第十二条（节选）　鼓励和支持在生活救助、支教助学、科技普及、环境保护、赛会服务、法律援助、心理抚慰、秩序维护、应急救援、抢险救灾以及其他社会公益领域开展志愿服务活动。
鼓励与支持事项
-/
def check_1daca8618902_12 : Rule := ⟨.both, "", none, "在生活救助、支教助学、科技普及、环境保护、赛会服务、法律援助、心理抚慰、秩序维护、应急救援、抢险救灾以及其他社会公益领域开展志愿服务活动"⟩
theorem rule_1daca8618902_12 (e : Evidence) (c : Claim) :
    review check_1daca8618902_12 e c = .matchesText ↔ applies check_1daca8618902_12 e c :=
  matches_iff check_1daca8618902_12 e c
example : tests check_1daca8618902_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d
原文节选
第十六条（节选）　支持符合条件的科技企业在境内外资本市场开展上市、挂牌、发行债券、并购重组、再融资等活动。
支持事项
-/
def check_9d06f69eb09e_16 : Rule := ⟨.support, "", some "符合条件的", "科技企业在境内外资本市场开展上市、挂牌、发行债券、并购重组、再融资等活动"⟩
theorem rule_9d06f69eb09e_16 (e : Evidence) (c : Claim) :
    review check_9d06f69eb09e_16 e c = .matchesText ↔ applies check_9d06f69eb09e_16 e c :=
  matches_iff check_9d06f69eb09e_16 e c
example : tests check_9d06f69eb09e_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第八条（节选）　鼓励和支持学生、家长、社会组织和社会公众依法有序参与教育督导活动。
鼓励与支持事项
-/
def check_caffaa55116a_8 : Rule := ⟨.both, "", none, "学生、家长、社会组织和社会公众依法有序参与教育督导活动"⟩
theorem rule_caffaa55116a_8 (e : Evidence) (c : Claim) :
    review check_caffaa55116a_8 e c = .matchesText ↔ applies check_caffaa55116a_8 e c :=
  matches_iff check_caffaa55116a_8 e c
example : tests check_caffaa55116a_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第九条（节选）　鼓励科研单位、大中专院校、企业等进行散装水泥、预拌混凝土、预拌砂浆和混凝土预制构件等新产品、新工艺、新设备的研发；
鼓励事项
-/
def check_94f90ffcbcdb_9 : Rule := ⟨.encourage, "", none, "科研单位、大中专院校、企业等进行散装水泥、预拌混凝土、预拌砂浆和混凝土预制构件等新产品、新工艺、新设备的研发"⟩
theorem rule_94f90ffcbcdb_9 (e : Evidence) (c : Claim) :
    review check_94f90ffcbcdb_9 e c = .matchesText ↔ applies check_94f90ffcbcdb_9 e c :=
  matches_iff check_94f90ffcbcdb_9 e c
example : tests check_94f90ffcbcdb_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第十三条（节选）　鼓励企业建立规模化、专业化的散装水泥、预拌混凝土和预拌砂浆现代运输服务体系。
鼓励事项
-/
def check_94f90ffcbcdb_13 : Rule := ⟨.encourage, "", none, "企业建立规模化、专业化的散装水泥、预拌混凝土和预拌砂浆现代运输服务体系"⟩
theorem rule_94f90ffcbcdb_13 (e : Evidence) (c : Claim) :
    review check_94f90ffcbcdb_13 e c = .matchesText ↔ applies check_94f90ffcbcdb_13 e c :=
  matches_iff check_94f90ffcbcdb_13 e c
example : tests check_94f90ffcbcdb_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第三十四条（节选）　鼓励符合条件的市场主体在依法设立的数据交易场所开展数据交易。
鼓励事项
-/
def check_183c35c39f87_34 : Rule := ⟨.encourage, "", some "符合条件的", "市场主体在依法设立的数据交易场所开展数据交易"⟩
theorem rule_183c35c39f87_34 (e : Evidence) (c : Claim) :
    review check_183c35c39f87_34 e c = .matchesText ↔ applies check_183c35c39f87_34 e c :=
  matches_iff check_183c35c39f87_34 e c
example : tests check_183c35c39f87_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第六十条（节选）　支持数据安全检测评估、认证等专业机构依法开展服务活动。
支持事项
-/
def check_183c35c39f87_60 : Rule := ⟨.support, "", none, "数据安全检测评估、认证等专业机构依法开展服务活动"⟩
theorem rule_183c35c39f87_60 (e : Evidence) (c : Claim) :
    review check_183c35c39f87_60 e c = .matchesText ↔ applies check_183c35c39f87_60 e c :=
  matches_iff check_183c35c39f87_60 e c
example : tests check_183c35c39f87_60 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第五十六条（节选）　鼓励开发具有地方特色、民族特色及景区特色的旅游商品。
鼓励事项
-/
def check_c49cfdfca5ba_56 : Rule := ⟨.encourage, "", none, "开发具有地方特色、民族特色及景区特色的旅游商品"⟩
theorem rule_c49cfdfca5ba_56 (e : Evidence) (c : Claim) :
    review check_c49cfdfca5ba_56 e c = .matchesText ↔ applies check_c49cfdfca5ba_56 e c :=
  matches_iff check_c49cfdfca5ba_56 e c
example : tests check_c49cfdfca5ba_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第一百条（节选）　鼓励大学生、志愿者依托未成年人关爱服务阵地等为留守未成年人、困境未成年人、残疾未成年人提供免费学习辅导、兴趣培养、爱心陪伴等志愿服务。
鼓励事项
-/
def check_fc14fff78fca_100 : Rule := ⟨.encourage, "", none, "大学生、志愿者依托未成年人关爱服务阵地等为留守未成年人、困境未成年人、残疾未成年人提供免费学习辅导、兴趣培养、爱心陪伴等志愿服务"⟩
theorem rule_fc14fff78fca_100 (e : Evidence) (c : Claim) :
    review check_fc14fff78fca_100 e c = .matchesText ↔ applies check_fc14fff78fca_100 e c :=
  matches_iff check_fc14fff78fca_100 e c
example : tests check_fc14fff78fca_100 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第六条（节选）　鼓励研究、推广和应用村镇供水的新技术、新工艺、新设备、新材料。
鼓励事项
-/
def check_1bf635de57c3_6 : Rule := ⟨.encourage, "", none, "研究、推广和应用村镇供水的新技术、新工艺、新设备、新材料"⟩
theorem rule_1bf635de57c3_6 (e : Evidence) (c : Claim) :
    review check_1bf635de57c3_6 e c = .matchesText ↔ applies check_1bf635de57c3_6 e c :=
  matches_iff check_1bf635de57c3_6 e c
example : tests check_1bf635de57c3_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第三十三条（节选）　鼓励企业、集体、个人投资兴建自来水、燃气、文化娱乐等公用设施。
鼓励事项
-/
def check_2ae89507143a_33 : Rule := ⟨.encourage, "", none, "企业、集体、个人投资兴建自来水、燃气、文化娱乐等公用设施"⟩
theorem rule_2ae89507143a_33 (e : Evidence) (c : Claim) :
    review check_2ae89507143a_33 e c = .matchesText ↔ applies check_2ae89507143a_33 e c :=
  matches_iff check_2ae89507143a_33 e c
example : tests check_2ae89507143a_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第十二条（节选）　鼓励单位和个人向档案馆捐献、寄存或者转让对国家和社会具有重要保存价值的档案。
鼓励事项
-/
def check_0228fd29d47e_12 : Rule := ⟨.encourage, "", none, "单位和个人向档案馆捐献、寄存或者转让对国家和社会具有重要保存价值的档案"⟩
theorem rule_0228fd29d47e_12 (e : Evidence) (c : Claim) :
    review check_0228fd29d47e_12 e c = .matchesText ↔ applies check_0228fd29d47e_12 e c :=
  matches_iff check_0228fd29d47e_12 e c
example : tests check_0228fd29d47e_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第三十条（节选）　鼓励单位和个人利用档案资源开展学术研究和文艺创作。
鼓励事项
-/
def check_0228fd29d47e_30 : Rule := ⟨.encourage, "", none, "单位和个人利用档案资源开展学术研究和文艺创作"⟩
theorem rule_0228fd29d47e_30 (e : Evidence) (c : Claim) :
    review check_0228fd29d47e_30 e c = .matchesText ↔ applies check_0228fd29d47e_30 e c :=
  matches_iff check_0228fd29d47e_30 e c
example : tests check_0228fd29d47e_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第十四条（节选）　鼓励公民、法人和其他组织采取合资、合作等形式参与森林公园的开发、建设和经营。
鼓励事项
-/
def check_ff6dbec764d2_14 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织采取合资、合作等形式参与森林公园的开发、建设和经营"⟩
theorem rule_ff6dbec764d2_14 (e : Evidence) (c : Claim) :
    review check_ff6dbec764d2_14 e c = .matchesText ↔ applies check_ff6dbec764d2_14 e c :=
  matches_iff check_ff6dbec764d2_14 e c
example : tests check_ff6dbec764d2_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第二十一条（节选）　鼓励森林防火区的乡（镇）人民政府、居民委员会、村民委员会和企业、事业单位为所属的森林火灾群众扑救队伍成员办理人身意外伤害保险。
鼓励事项
-/
def check_b96fa3783d71_21 : Rule := ⟨.encourage, "", none, "森林防火区的乡（镇）人民政府、居民委员会、村民委员会和企业、事业单位为所属的森林火灾群众扑救队伍成员办理人身意外伤害保险"⟩
theorem rule_b96fa3783d71_21 (e : Evidence) (c : Claim) :
    review check_b96fa3783d71_21 e c = .matchesText ↔ applies check_b96fa3783d71_21 e c :=
  matches_iff check_b96fa3783d71_21 e c
example : tests check_b96fa3783d71_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第四十四条（节选）　支持特色民族村寨、民族团结进步示范村、民主法治示范村建设。
支持事项
-/
def check_3442ad3a94db_44 : Rule := ⟨.support, "", none, "特色民族村寨、民族团结进步示范村、民主法治示范村建设"⟩
theorem rule_3442ad3a94db_44 (e : Evidence) (c : Claim) :
    review check_3442ad3a94db_44 e c = .matchesText ↔ applies check_3442ad3a94db_44 e c :=
  matches_iff check_3442ad3a94db_44 e c
example : tests check_3442ad3a94db_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第二十七条（节选）　鼓励多渠道投资兴建港口、码头及港口设施。
鼓励事项
-/
def check_5395ba9b949f_27 : Rule := ⟨.encourage, "", none, "多渠道投资兴建港口、码头及港口设施"⟩
theorem rule_5395ba9b949f_27 (e : Evidence) (c : Claim) :
    review check_5395ba9b949f_27 e c = .matchesText ↔ applies check_5395ba9b949f_27 e c :=
  matches_iff check_5395ba9b949f_27 e c
example : tests check_5395ba9b949f_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第十三条（节选）　鼓励法律服务机构和律师为水污染损害诉讼中的受害人提供法律援助。
鼓励事项
-/
def check_faf4e3e98b56_13 : Rule := ⟨.encourage, "", none, "法律服务机构和律师为水污染损害诉讼中的受害人提供法律援助"⟩
theorem rule_faf4e3e98b56_13 (e : Evidence) (c : Claim) :
    review check_faf4e3e98b56_13 e c = .matchesText ↔ applies check_faf4e3e98b56_13 e c :=
  matches_iff check_faf4e3e98b56_13 e c
example : tests check_faf4e3e98b56_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第七条（节选）　鼓励和支持河湖管理保护机制创新、人才培育、科学技术研究以及科技成果转化。
鼓励与支持事项
-/
def check_f73a5d331b4b_7 : Rule := ⟨.both, "", none, "河湖管理保护机制创新、人才培育、科学技术研究以及科技成果转化"⟩
theorem rule_f73a5d331b4b_7 (e : Evidence) (c : Claim) :
    review check_f73a5d331b4b_7 e c = .matchesText ↔ applies check_f73a5d331b4b_7 e c :=
  matches_iff check_f73a5d331b4b_7 e c
example : tests check_f73a5d331b4b_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第十条（节选）　鼓励设立村级河湖长。
鼓励事项
-/
def check_f73a5d331b4b_10 : Rule := ⟨.encourage, "", none, "设立村级河湖长"⟩
theorem rule_f73a5d331b4b_10 (e : Evidence) (c : Claim) :
    review check_f73a5d331b4b_10 e c = .matchesText ↔ applies check_f73a5d331b4b_10 e c :=
  matches_iff check_f73a5d331b4b_10 e c
example : tests check_f73a5d331b4b_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第十八条（节选）　鼓励订立村规民约、居民公约等对河湖管理保护事项作出约定。
鼓励事项
-/
def check_f73a5d331b4b_18 : Rule := ⟨.encourage, "", none, "订立村规民约、居民公约等对河湖管理保护事项作出约定"⟩
theorem rule_f73a5d331b4b_18 (e : Evidence) (c : Claim) :
    review check_f73a5d331b4b_18 e c = .matchesText ↔ applies check_f73a5d331b4b_18 e c :=
  matches_iff check_f73a5d331b4b_18 e c
example : tests check_f73a5d331b4b_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文节选
第七条（节选）　支持符合条件的志愿者参与法律援助工作。
支持事项
-/
def check_7debec27dd99_7 : Rule := ⟨.support, "", some "符合条件的", "志愿者参与法律援助工作"⟩
theorem rule_7debec27dd99_7 (e : Evidence) (c : Claim) :
    review check_7debec27dd99_7 e c = .matchesText ↔ applies check_7debec27dd99_7 e c :=
  matches_iff check_7debec27dd99_7 e c
example : tests check_7debec27dd99_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第二十八条（节选）　鼓励和支持单位或者个人对农业废弃物、生产生活垃圾、畜禽粪便等进行无害化处理和资源化利用。
鼓励与支持事项
-/
def check_1c156a77d699_28 : Rule := ⟨.both, "", none, "单位或者个人对农业废弃物、生产生活垃圾、畜禽粪便等进行无害化处理和资源化利用"⟩
theorem rule_1c156a77d699_28 (e : Evidence) (c : Claim) :
    review check_1c156a77d699_28 e c = .matchesText ↔ applies check_1c156a77d699_28 e c :=
  matches_iff check_1c156a77d699_28 e c
example : tests check_1c156a77d699_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第四十五条（节选）　鼓励引进社会资本依法通过捐赠、捐助、租赁、提供技术服务等方式参与传统村落保护和合理利用。
鼓励事项
-/
def check_1c156a77d699_45 : Rule := ⟨.encourage, "", none, "引进社会资本依法通过捐赠、捐助、租赁、提供技术服务等方式参与传统村落保护和合理利用"⟩
theorem rule_1c156a77d699_45 (e : Evidence) (c : Claim) :
    review check_1c156a77d699_45 e c = .matchesText ↔ applies check_1c156a77d699_45 e c :=
  matches_iff check_1c156a77d699_45 e c
example : tests check_1c156a77d699_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第九条（节选）　鼓励单位和个人依法通过捐赠、资助、志愿服务、宣传等方式参与湿地保护活动。
鼓励事项
-/
def check_885e8e373a45_9 : Rule := ⟨.encourage, "", none, "单位和个人依法通过捐赠、资助、志愿服务、宣传等方式参与湿地保护活动"⟩
theorem rule_885e8e373a45_9 (e : Evidence) (c : Claim) :
    review check_885e8e373a45_9 e c = .matchesText ↔ applies check_885e8e373a45_9 e c :=
  matches_iff check_885e8e373a45_9 e c
example : tests check_885e8e373a45_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第二十条（节选）　鼓励各类媒体运用多种形式向公众提供科学准确的疾病预防、医疗救治、心理健康、合理用药、突发公共卫生事件应对等健康知识。
鼓励事项
-/
def check_8e0aa98900ac_20 : Rule := ⟨.encourage, "", none, "各类媒体运用多种形式向公众提供科学准确的疾病预防、医疗救治、心理健康、合理用药、突发公共卫生事件应对等健康知识"⟩
theorem rule_8e0aa98900ac_20 (e : Evidence) (c : Claim) :
    review check_8e0aa98900ac_20 e c = .matchesText ↔ applies check_8e0aa98900ac_20 e c :=
  matches_iff check_8e0aa98900ac_20 e c
example : tests check_8e0aa98900ac_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第二十二条（节选）　鼓励餐饮服务经营者和集体用餐食堂对所提供食品的热量和主要营养成分等进行标识。
鼓励事项
-/
def check_8e0aa98900ac_22 : Rule := ⟨.encourage, "", none, "餐饮服务经营者和集体用餐食堂对所提供食品的热量和主要营养成分等进行标识"⟩
theorem rule_8e0aa98900ac_22 (e : Evidence) (c : Claim) :
    review check_8e0aa98900ac_22 e c = .matchesText ↔ applies check_8e0aa98900ac_22 e c :=
  matches_iff check_8e0aa98900ac_22 e c
example : tests check_8e0aa98900ac_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第三十条（节选）　鼓励医疗卫生机构、企业事业单位、社会组织等提供积分兑换服务。
鼓励事项
-/
def check_8e0aa98900ac_30 : Rule := ⟨.encourage, "", none, "医疗卫生机构、企业事业单位、社会组织等提供积分兑换服务"⟩
theorem rule_8e0aa98900ac_30 (e : Evidence) (c : Claim) :
    review check_8e0aa98900ac_30 e c = .matchesText ↔ applies check_8e0aa98900ac_30 e c :=
  matches_iff check_8e0aa98900ac_30 e c
example : tests check_8e0aa98900ac_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第四十八条（节选）　鼓励发展机构护理、社区护理和居家护理等护理服务。
鼓励事项
-/
def check_8e0aa98900ac_48 : Rule := ⟨.encourage, "", none, "发展机构护理、社区护理和居家护理等护理服务"⟩
theorem rule_8e0aa98900ac_48 (e : Evidence) (c : Claim) :
    review check_8e0aa98900ac_48 e c = .matchesText ↔ applies check_8e0aa98900ac_48 e c :=
  matches_iff check_8e0aa98900ac_48 e c
example : tests check_8e0aa98900ac_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第二十六条（节选）　鼓励建立村级河长制或者巡河员制。
鼓励事项
-/
def check_e344322d1fe5_26 : Rule := ⟨.encourage, "", none, "建立村级河长制或者巡河员制"⟩
theorem rule_e344322d1fe5_26 (e : Evidence) (c : Claim) :
    review check_e344322d1fe5_26 e c = .matchesText ↔ applies check_e344322d1fe5_26 e c :=
  matches_iff check_e344322d1fe5_26 e c
example : tests check_e344322d1fe5_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第七十一条（节选）　鼓励和支持企业事业单位和其他生产经营者投保环境污染责任保险。
鼓励与支持事项
-/
def check_e344322d1fe5_71 : Rule := ⟨.both, "", none, "企业事业单位和其他生产经营者投保环境污染责任保险"⟩
theorem rule_e344322d1fe5_71 (e : Evidence) (c : Claim) :
    review check_e344322d1fe5_71 e c = .matchesText ↔ applies check_e344322d1fe5_71 e c :=
  matches_iff check_e344322d1fe5_71 e c
example : tests check_e344322d1fe5_71 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第十七条（节选）　鼓励园区因地制宜开展生态康养、休闲农业和乡村旅游等经营性服务。
鼓励事项
-/
def check_2bb447e90871_17 : Rule := ⟨.encourage, "", none, "园区因地制宜开展生态康养、休闲农业和乡村旅游等经营性服务"⟩
theorem rule_2bb447e90871_17 (e : Evidence) (c : Claim) :
    review check_2bb447e90871_17 e c = .matchesText ↔ applies check_2bb447e90871_17 e c :=
  matches_iff check_2bb447e90871_17 e c
example : tests check_2bb447e90871_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第十九条（节选）　鼓励现代农业园区内经营企业按照规定制定高于国家强制性标准的企业标准。
鼓励事项
-/
def check_2bb447e90871_19 : Rule := ⟨.encourage, "", none, "现代农业园区内经营企业按照规定制定高于国家强制性标准的企业标准"⟩
theorem rule_2bb447e90871_19 (e : Evidence) (c : Claim) :
    review check_2bb447e90871_19 e c = .matchesText ↔ applies check_2bb447e90871_19 e c :=
  matches_iff check_2bb447e90871_19 e c
example : tests check_2bb447e90871_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第八条（节选）　鼓励社会力量按照国家有关规定参与电信设施的建设和保护。
鼓励事项
-/
def check_6a83c535926b_8 : Rule := ⟨.encourage, "", none, "社会力量按照国家有关规定参与电信设施的建设和保护"⟩
theorem rule_6a83c535926b_8 (e : Evidence) (c : Claim) :
    review check_6a83c535926b_8 e c = .matchesText ↔ applies check_6a83c535926b_8 e c :=
  matches_iff check_6a83c535926b_8 e c
example : tests check_6a83c535926b_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文节选
第十七条（节选）　支持盐业协会发挥协调沟通和行业自律的作用。
支持事项
-/
def check_1e9cd5f54d14_17 : Rule := ⟨.support, "", none, "盐业协会发挥协调沟通和行业自律的作用"⟩
theorem rule_1e9cd5f54d14_17 (e : Evidence) (c : Claim) :
    review check_1e9cd5f54d14_17 e c = .matchesText ↔ applies check_1e9cd5f54d14_17 e c :=
  matches_iff check_1e9cd5f54d14_17 e c
example : tests check_1e9cd5f54d14_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第七条（节选）　鼓励和支持各类社会组织依法开展知识产权国际合作与交流。
鼓励与支持事项
-/
def check_679f42f8e08b_7 : Rule := ⟨.both, "", none, "各类社会组织依法开展知识产权国际合作与交流"⟩
theorem rule_679f42f8e08b_7 (e : Evidence) (c : Claim) :
    review check_679f42f8e08b_7 e c = .matchesText ↔ applies check_679f42f8e08b_7 e c :=
  matches_iff check_679f42f8e08b_7 e c
example : tests check_679f42f8e08b_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第二十七条（节选）　鼓励市（州）人民政府对优秀知识产权项目和知识产权权利人给予奖励。
鼓励事项
-/
def check_679f42f8e08b_27 : Rule := ⟨.encourage, "", none, "市（州）人民政府对优秀知识产权项目和知识产权权利人给予奖励"⟩
theorem rule_679f42f8e08b_27 (e : Evidence) (c : Claim) :
    review check_679f42f8e08b_27 e c = .matchesText ↔ applies check_679f42f8e08b_27 e c :=
  matches_iff check_679f42f8e08b_27 e c
example : tests check_679f42f8e08b_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第四十五条（节选）　鼓励自然人、法人和非法人组织在交易、投资、合作等市场活动中作出不侵犯他人知识产权的承诺。
鼓励事项
-/
def check_679f42f8e08b_45 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织在交易、投资、合作等市场活动中作出不侵犯他人知识产权的承诺"⟩
theorem rule_679f42f8e08b_45 (e : Evidence) (c : Claim) :
    review check_679f42f8e08b_45 e c = .matchesText ↔ applies check_679f42f8e08b_45 e c :=
  matches_iff check_679f42f8e08b_45 e c
example : tests check_679f42f8e08b_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第十二条（节选）　鼓励有关部门和单位通过社会保障卡发放农民工工资、财政供养人员工资待遇、个人所得税退税款、住房公积金、农业保险赔款、农业保险工作费用等。
鼓励事项
-/
def check_8b2d32049fc0_12 : Rule := ⟨.encourage, "", none, "有关部门和单位通过社会保障卡发放农民工工资、财政供养人员工资待遇、个人所得税退税款、住房公积金、农业保险赔款、农业保险工作费用等"⟩
theorem rule_8b2d32049fc0_12 (e : Evidence) (c : Claim) :
    review check_8b2d32049fc0_12 e c = .matchesText ↔ applies check_8b2d32049fc0_12 e c :=
  matches_iff check_8b2d32049fc0_12 e c
example : tests check_8b2d32049fc0_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第十三条（节选）　鼓励市（州）、县（市、区）创新和拓展社会保障卡一卡通应用领域、应用事项。
鼓励事项
-/
def check_8b2d32049fc0_13 : Rule := ⟨.encourage, "", none, "市（州）、县（市、区）创新和拓展社会保障卡一卡通应用领域、应用事项"⟩
theorem rule_8b2d32049fc0_13 (e : Evidence) (c : Claim) :
    review check_8b2d32049fc0_13 e c = .matchesText ↔ applies check_8b2d32049fc0_13 e c :=
  matches_iff check_8b2d32049fc0_13 e c
example : tests check_8b2d32049fc0_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第四十五条（节选）　鼓励金融机构对守信主体在融资授信、利率费率、还款方式等方面给予优惠或者便利；
鼓励事项
-/
def check_cce8bf4aba01_45 : Rule := ⟨.encourage, "", none, "金融机构对守信主体在融资授信、利率费率、还款方式等方面给予优惠或者便利"⟩
theorem rule_cce8bf4aba01_45 (e : Evidence) (c : Claim) :
    review check_cce8bf4aba01_45 e c = .matchesText ↔ applies check_cce8bf4aba01_45 e c :=
  matches_iff check_cce8bf4aba01_45 e c
example : tests check_cce8bf4aba01_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第四十六条（节选）　鼓励非公共信用信息提供单位建立健全信息查询、异议处理、信用信息修复、投诉举报等制度。
鼓励事项
-/
def check_cce8bf4aba01_46 : Rule := ⟨.encourage, "", none, "非公共信用信息提供单位建立健全信息查询、异议处理、信用信息修复、投诉举报等制度"⟩
theorem rule_cce8bf4aba01_46 (e : Evidence) (c : Claim) :
    review check_cce8bf4aba01_46 e c = .matchesText ↔ applies check_cce8bf4aba01_46 e c :=
  matches_iff check_cce8bf4aba01_46 e c
example : tests check_cce8bf4aba01_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第八条（节选）　鼓励和支持社会工作者、志愿者参与禁毒宣传教育和戒毒社会服务等工作。
鼓励与支持事项
-/
def check_7458e3c7f8a3_8 : Rule := ⟨.both, "", none, "社会工作者、志愿者参与禁毒宣传教育和戒毒社会服务等工作"⟩
theorem rule_7458e3c7f8a3_8 (e : Evidence) (c : Claim) :
    review check_7458e3c7f8a3_8 e c = .matchesText ↔ applies check_7458e3c7f8a3_8 e c :=
  matches_iff check_7458e3c7f8a3_8 e c
example : tests check_7458e3c7f8a3_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第三十四条（节选）　鼓励社会力量参与科普基础设施建设。
鼓励事项
-/
def check_25cf2ed37aa3_34 : Rule := ⟨.encourage, "", none, "社会力量参与科普基础设施建设"⟩
theorem rule_25cf2ed37aa3_34 (e : Evidence) (c : Claim) :
    review check_25cf2ed37aa3_34 e c = .matchesText ↔ applies check_25cf2ed37aa3_34 e c :=
  matches_iff check_25cf2ed37aa3_34 e c
example : tests check_25cf2ed37aa3_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第四十八条（节选）　鼓励企业加大基础研究投入。
鼓励事项
-/
def check_f741a7a60715_48 : Rule := ⟨.encourage, "", none, "企业加大基础研究投入"⟩
theorem rule_f741a7a60715_48 (e : Evidence) (c : Claim) :
    review check_f741a7a60715_48 e c = .matchesText ↔ applies check_f741a7a60715_48 e c :=
  matches_iff check_f741a7a60715_48 e c
example : tests check_f741a7a60715_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第五十一条（节选）　鼓励融资担保公司为科技型企业提供融资担保服务。
鼓励事项
-/
def check_f741a7a60715_51 : Rule := ⟨.encourage, "", none, "融资担保公司为科技型企业提供融资担保服务"⟩
theorem rule_f741a7a60715_51 (e : Evidence) (c : Claim) :
    review check_f741a7a60715_51 e c = .matchesText ↔ applies check_f741a7a60715_51 e c :=
  matches_iff check_f741a7a60715_51 e c
example : tests check_f741a7a60715_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第九条（节选）　鼓励和支持工会、共产主义青年团、妇女联合会、红十字会、科学技术协会、社会科学界联合会等团体依法开展精神卫生工作。
鼓励与支持事项
-/
def check_04f118b6afa8_9 : Rule := ⟨.both, "", none, "工会、共产主义青年团、妇女联合会、红十字会、科学技术协会、社会科学界联合会等团体依法开展精神卫生工作"⟩
theorem rule_04f118b6afa8_9 (e : Evidence) (c : Claim) :
    review check_04f118b6afa8_9 e c = .matchesText ↔ applies check_04f118b6afa8_9 e c :=
  matches_iff check_04f118b6afa8_9 e c
example : tests check_04f118b6afa8_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第十五条（节选）　鼓励和支持相关社会组织、志愿者积极为老年人、残疾人等提供多层次心理健康服务。
鼓励与支持事项
-/
def check_04f118b6afa8_15 : Rule := ⟨.both, "", none, "相关社会组织、志愿者积极为老年人、残疾人等提供多层次心理健康服务"⟩
theorem rule_04f118b6afa8_15 (e : Evidence) (c : Claim) :
    review check_04f118b6afa8_15 e c = .matchesText ↔ applies check_04f118b6afa8_15 e c :=
  matches_iff check_04f118b6afa8_15 e c
example : tests check_04f118b6afa8_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第二十条（节选）　支持优秀人民调解员依托人民调解组织设立调解工作室调解纠纷；
支持事项
-/
def check_626c251a338b_20 : Rule := ⟨.support, "", none, "优秀人民调解员依托人民调解组织设立调解工作室调解纠纷"⟩
theorem rule_626c251a338b_20 (e : Evidence) (c : Claim) :
    review check_626c251a338b_20 e c = .matchesText ↔ applies check_626c251a338b_20 e c :=
  matches_iff check_626c251a338b_20 e c
example : tests check_626c251a338b_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第四十二条（节选）　鼓励县级以上地方红十字会与捐赠人依法共同设立专项人道救助基金。
鼓励事项
-/
def check_1228c84fcc44_42 : Rule := ⟨.encourage, "", none, "县级以上地方红十字会与捐赠人依法共同设立专项人道救助基金"⟩
theorem rule_1228c84fcc44_42 (e : Evidence) (c : Claim) :
    review check_1228c84fcc44_42 e c = .matchesText ↔ applies check_1228c84fcc44_42 e c :=
  matches_iff check_1228c84fcc44_42 e c
example : tests check_1228c84fcc44_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第八条（节选）　鼓励支持组织和个人通过捐赠、资助、志愿服务、文艺创作以及学术研究等方式参与红色资源保护传承工作。
鼓励与支持事项
-/
def check_0896c3aaf8a9_8 : Rule := ⟨.both, "", none, "组织和个人通过捐赠、资助、志愿服务、文艺创作以及学术研究等方式参与红色资源保护传承工作"⟩
theorem rule_0896c3aaf8a9_8 (e : Evidence) (c : Claim) :
    review check_0896c3aaf8a9_8 e c = .matchesText ↔ applies check_0896c3aaf8a9_8 e c :=
  matches_iff check_0896c3aaf8a9_8 e c
example : tests check_0896c3aaf8a9_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第九条（节选）　鼓励引导基层群众性自治组织、依法成立的志愿服务组织、老年人组织和慈善组织等组织和个人积极为老年人提供志愿服务。
鼓励事项
-/
def check_8a406e4094cf_9 : Rule := ⟨.encourage, "", none, "引导基层群众性自治组织、依法成立的志愿服务组织、老年人组织和慈善组织等组织和个人积极为老年人提供志愿服务"⟩
theorem rule_8a406e4094cf_9 (e : Evidence) (c : Claim) :
    review check_8a406e4094cf_9 e c = .matchesText ↔ applies check_8a406e4094cf_9 e c :=
  matches_iff check_8a406e4094cf_9 e c
example : tests check_8a406e4094cf_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第四十五条（节选）　鼓励符合条件的执业医师到养老机构、社区老年照料机构内设的医疗卫生机构多点执业。
鼓励事项
-/
def check_8a406e4094cf_45 : Rule := ⟨.encourage, "", some "符合条件的", "执业医师到养老机构、社区老年照料机构内设的医疗卫生机构多点执业"⟩
theorem rule_8a406e4094cf_45 (e : Evidence) (c : Claim) :
    review check_8a406e4094cf_45 e c = .matchesText ↔ applies check_8a406e4094cf_45 e c :=
  matches_iff check_8a406e4094cf_45 e c
example : tests check_8a406e4094cf_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第五十九条（节选）　鼓励学校在非教学时间向老年人开放体育设施。
鼓励事项
-/
def check_8a406e4094cf_59 : Rule := ⟨.encourage, "", none, "学校在非教学时间向老年人开放体育设施"⟩
theorem rule_8a406e4094cf_59 (e : Evidence) (c : Claim) :
    review check_8a406e4094cf_59 e c = .matchesText ↔ applies check_8a406e4094cf_59 e c :=
  matches_iff check_8a406e4094cf_59 e c
example : tests check_8a406e4094cf_59 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第八条（节选）　鼓励公民、法人和其他社会组织积极参与质量促进活动。
鼓励事项
-/
def check_c52b15759124_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他社会组织积极参与质量促进活动"⟩
theorem rule_c52b15759124_8 (e : Evidence) (c : Claim) :
    review check_c52b15759124_8 e c = .matchesText ↔ applies check_c52b15759124_8 e c :=
  matches_iff check_c52b15759124_8 e c
example : tests check_c52b15759124_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第九条（节选）　鼓励村规民约、居民公约对赤水河流域保护作出规定。
鼓励事项
-/
def check_f328f43bb027_9 : Rule := ⟨.encourage, "", none, "村规民约、居民公约对赤水河流域保护作出规定"⟩
theorem rule_f328f43bb027_9 (e : Evidence) (c : Claim) :
    review check_f328f43bb027_9 e c = .matchesText ↔ applies check_f328f43bb027_9 e c :=
  matches_iff check_f328f43bb027_9 e c
example : tests check_f328f43bb027_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第二十四条（节选）　鼓励酒类生产企业申请使用地理标志产品专用标志、注册商标专用标识和图案。
鼓励事项
-/
def check_c970b2b2d406_24 : Rule := ⟨.encourage, "", none, "酒类生产企业申请使用地理标志产品专用标志、注册商标专用标识和图案"⟩
theorem rule_c970b2b2d406_24 (e : Evidence) (c : Claim) :
    review check_c970b2b2d406_24 e c = .matchesText ↔ applies check_c970b2b2d406_24 e c :=
  matches_iff check_c970b2b2d406_24 e c
example : tests check_c970b2b2d406_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第二十条（节选）　鼓励和支持野生植物科学研究、野生植物的就地保护和迁地保护。
鼓励与支持事项
-/
def check_8672e15a2269_20 : Rule := ⟨.both, "", none, "野生植物科学研究、野生植物的就地保护和迁地保护"⟩
theorem rule_8672e15a2269_20 (e : Evidence) (c : Claim) :
    review check_8672e15a2269_20 e c = .matchesText ↔ applies check_8672e15a2269_20 e c :=
  matches_iff check_8672e15a2269_20 e c
example : tests check_8672e15a2269_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第十八条（节选）　鼓励节约用水和回收利用废水。
鼓励事项
-/
def check_7a3dcbde77b3_18 : Rule := ⟨.encourage, "", none, "节约用水和回收利用废水"⟩
theorem rule_7a3dcbde77b3_18 (e : Evidence) (c : Claim) :
    review check_7a3dcbde77b3_18 e c = .matchesText ↔ applies check_7a3dcbde77b3_18 e c :=
  matches_iff check_7a3dcbde77b3_18 e c
example : tests check_7a3dcbde77b3_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省防灾避险人员安全转移若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b
原文节选
第十三条（节选）　鼓励转移人员采取投亲靠友等方式主动避险。
鼓励事项
-/
def check_56826fc4c561_13 : Rule := ⟨.encourage, "", none, "转移人员采取投亲靠友等方式主动避险"⟩
theorem rule_56826fc4c561_13 (e : Evidence) (c : Claim) :
    review check_56826fc4c561_13 e c = .matchesText ↔ applies check_56826fc4c561_13 e c :=
  matches_iff check_56826fc4c561_13 e c
example : tests check_56826fc4c561_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第四十五条（节选）　鼓励县级以上地方人民政府有关部门、基层组织、企事业单位和社会团体建立地震灾害救援志愿者队伍。
鼓励事项
-/
def check_e6dde9287e30_45 : Rule := ⟨.encourage, "", none, "县级以上地方人民政府有关部门、基层组织、企事业单位和社会团体建立地震灾害救援志愿者队伍"⟩
theorem rule_e6dde9287e30_45 (e : Evidence) (c : Claim) :
    review check_e6dde9287e30_45 e c = .matchesText ↔ applies check_e6dde9287e30_45 e c :=
  matches_iff check_e6dde9287e30_45 e c
example : tests check_e6dde9287e30_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第九条（节选）　鼓励和支持公民、法人和其他组织依法参与非物质文化遗产保护工作。
鼓励与支持事项
-/
def check_250e377c926c_9 : Rule := ⟨.both, "", none, "公民、法人和其他组织依法参与非物质文化遗产保护工作"⟩
theorem rule_250e377c926c_9 (e : Evidence) (c : Claim) :
    review check_250e377c926c_9 e c = .matchesText ↔ applies check_250e377c926c_9 e c :=
  matches_iff check_250e377c926c_9 e c
example : tests check_250e377c926c_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第四十条（节选）　鼓励和支持保护单位和传承人参与学校开展的非物质文化遗产课程。
鼓励与支持事项
-/
def check_250e377c926c_40 : Rule := ⟨.both, "", none, "保护单位和传承人参与学校开展的非物质文化遗产课程"⟩
theorem rule_250e377c926c_40 (e : Evidence) (c : Claim) :
    review check_250e377c926c_40 e c = .matchesText ↔ applies check_250e377c926c_40 e c :=
  matches_iff check_250e377c926c_40 e c
example : tests check_250e377c926c_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第五十七条（节选）　鼓励食品摊贩进入划定区域经营。
鼓励事项
-/
def check_d040942681ff_57 : Rule := ⟨.encourage, "", none, "食品摊贩进入划定区域经营"⟩
theorem rule_d040942681ff_57 (e : Evidence) (c : Claim) :
    review check_d040942681ff_57 e c = .matchesText ↔ applies check_d040942681ff_57 e c :=
  matches_iff check_d040942681ff_57 e c
example : tests check_d040942681ff_57 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
