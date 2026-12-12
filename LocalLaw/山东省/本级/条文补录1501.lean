import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第二十八条（节选）　支持海关特殊监管区域外企业开展保税检测、维修和再制造等新业态。
支持事项
-/
def check_4568229a5cfb_28 : Rule := ⟨.support, "", none, "海关特殊监管区域外企业开展保税检测、维修和再制造等新业态"⟩
theorem rule_4568229a5cfb_28 (e : Evidence) (c : Claim) :
    review check_4568229a5cfb_28 e c = .matchesText ↔ applies check_4568229a5cfb_28 e c :=
  matches_iff check_4568229a5cfb_28 e c
example : tests check_4568229a5cfb_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第二十九条（节选）　支持符合条件的自贸试验区内机构自主开展直接投资、并购、债务工具、金融类投资等交易；
支持事项
-/
def check_4568229a5cfb_29 : Rule := ⟨.support, "", some "符合条件的", "自贸试验区内机构自主开展直接投资、并购、债务工具、金融类投资等交易"⟩
theorem rule_4568229a5cfb_29 (e : Evidence) (c : Claim) :
    review check_4568229a5cfb_29 e c = .matchesText ↔ applies check_4568229a5cfb_29 e c :=
  matches_iff check_4568229a5cfb_29 e c
example : tests check_4568229a5cfb_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第三十条（节选）　支持自贸试验区内金融机构和企业从境外借入人民币资金；
支持事项
-/
def check_4568229a5cfb_30 : Rule := ⟨.support, "", none, "自贸试验区内金融机构和企业从境外借入人民币资金"⟩
theorem rule_4568229a5cfb_30 (e : Evidence) (c : Claim) :
    review check_4568229a5cfb_30 e c = .matchesText ↔ applies check_4568229a5cfb_30 e c :=
  matches_iff check_4568229a5cfb_30 e c
example : tests check_4568229a5cfb_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第十四条（节选）　鼓励和支持银行等金融机构开展专利权质押融资、专利证券化等服务。
鼓励与支持事项
-/
def check_e0c05f06098e_14 : Rule := ⟨.both, "", none, "银行等金融机构开展专利权质押融资、专利证券化等服务"⟩
theorem rule_e0c05f06098e_14 (e : Evidence) (c : Claim) :
    review check_e0c05f06098e_14 e c = .matchesText ↔ applies check_e0c05f06098e_14 e c :=
  matches_iff check_e0c05f06098e_14 e c
example : tests check_e0c05f06098e_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第十八条（节选）　支持中小企业推行绿色设计、开发绿色产品、建设绿色工厂。
支持事项
-/
def check_6e5a65df1ffb_18 : Rule := ⟨.support, "", none, "中小企业推行绿色设计、开发绿色产品、建设绿色工厂"⟩
theorem rule_6e5a65df1ffb_18 (e : Evidence) (c : Claim) :
    review check_6e5a65df1ffb_18 e c = .matchesText ↔ applies check_6e5a65df1ffb_18 e c :=
  matches_iff check_6e5a65df1ffb_18 e c
example : tests check_6e5a65df1ffb_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第六十三条（节选）　鼓励社会组织和个人向义务教育捐赠；
鼓励事项
-/
def check_98ff8c4e68c3_63 : Rule := ⟨.encourage, "", none, "社会组织和个人向义务教育捐赠"⟩
theorem rule_98ff8c4e68c3_63 (e : Evidence) (c : Claim) :
    review check_98ff8c4e68c3_63 e c = .matchesText ↔ applies check_98ff8c4e68c3_63 e c :=
  matches_iff check_98ff8c4e68c3_63 e c
example : tests check_98ff8c4e68c3_63 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第三十二条（节选）　鼓励、支持具有先进技术的境外公司或者科研机构在本省建立研发中心、高新技术创业服务中心。
鼓励与支持事项
-/
def check_1322f8e03c76_32 : Rule := ⟨.both, "", none, "具有先进技术的境外公司或者科研机构在本省建立研发中心、高新技术创业服务中心"⟩
theorem rule_1322f8e03c76_32 (e : Evidence) (c : Claim) :
    review check_1322f8e03c76_32 e c = .matchesText ↔ applies check_1322f8e03c76_32 e c :=
  matches_iff check_1322f8e03c76_32 e c
example : tests check_1322f8e03c76_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省传承弘扬沂蒙精神条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197871b10bd2624
原文节选
第十一条（节选）　鼓励支持以沂蒙精神为主题的文学、影视剧、舞台剧、广播剧、纪录片、专题片等文艺作品的创作和传播。
鼓励与支持事项
-/
def check_6418edba96e6_11 : Rule := ⟨.both, "", none, "以沂蒙精神为主题的文学、影视剧、舞台剧、广播剧、纪录片、专题片等文艺作品的创作和传播"⟩
theorem rule_6418edba96e6_11 (e : Evidence) (c : Claim) :
    review check_6418edba96e6_11 e c = .matchesText ↔ applies check_6418edba96e6_11 e c :=
  matches_iff check_6418edba96e6_11 e c
example : tests check_6418edba96e6_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第九条（节选）　支持有条件的镇和农村社区配套建设供热设施。
支持事项
-/
def check_a01acc47c94e_9 : Rule := ⟨.support, "", some "有条件的", "镇和农村社区配套建设供热设施"⟩
theorem rule_a01acc47c94e_9 (e : Evidence) (c : Claim) :
    review check_a01acc47c94e_9 e c = .matchesText ↔ applies check_a01acc47c94e_9 e c :=
  matches_iff check_a01acc47c94e_9 e c
example : tests check_a01acc47c94e_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第二十条（节选）　鼓励、支持企业、科学技术研究开发机构、高等学校、行业组织等建设或者参与建设公共研究开发平台。
鼓励与支持事项
-/
def check_e048484a5eee_20 : Rule := ⟨.both, "", none, "企业、科学技术研究开发机构、高等学校、行业组织等建设或者参与建设公共研究开发平台"⟩
theorem rule_e048484a5eee_20 (e : Evidence) (c : Claim) :
    review check_e048484a5eee_20 e c = .matchesText ↔ applies check_e048484a5eee_20 e c :=
  matches_iff check_e048484a5eee_20 e c
example : tests check_e048484a5eee_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第二十二条（节选）　鼓励企业以及其他组织的科技人员到科学技术研究开发机构、高等学校兼职从事科研和教学工作。
鼓励事项
-/
def check_e048484a5eee_22 : Rule := ⟨.encourage, "", none, "企业以及其他组织的科技人员到科学技术研究开发机构、高等学校兼职从事科研和教学工作"⟩
theorem rule_e048484a5eee_22 (e : Evidence) (c : Claim) :
    review check_e048484a5eee_22 e c = .matchesText ↔ applies check_e048484a5eee_22 e c :=
  matches_iff check_e048484a5eee_22 e c
example : tests check_e048484a5eee_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第三十一条（节选）　鼓励企业建立健全科技成果转化奖励机制。
鼓励事项
-/
def check_e048484a5eee_31 : Rule := ⟨.encourage, "", none, "企业建立健全科技成果转化奖励机制"⟩
theorem rule_e048484a5eee_31 (e : Evidence) (c : Claim) :
    review check_e048484a5eee_31 e c = .matchesText ↔ applies check_e048484a5eee_31 e c :=
  matches_iff check_e048484a5eee_31 e c
example : tests check_e048484a5eee_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc5d94812728
原文节选
第十九条（节选）　支持制造业企业通过首发上市和发行公司债、企业债、非金融企业债务融资工具等方式融资。
支持事项
-/
def check_a2d56ebfc1c5_19 : Rule := ⟨.support, "", none, "制造业企业通过首发上市和发行公司债、企业债、非金融企业债务融资工具等方式融资"⟩
theorem rule_a2d56ebfc1c5_19 (e : Evidence) (c : Claim) :
    review check_a2d56ebfc1c5_19 e c = .matchesText ↔ applies check_a2d56ebfc1c5_19 e c :=
  matches_iff check_a2d56ebfc1c5_19 e c
example : tests check_a2d56ebfc1c5_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第三十二条（节选）　鼓励机关、团体、企业事业单位和其他组织举办职工运动会。
鼓励事项
-/
def check_e295a5e49ce0_32 : Rule := ⟨.encourage, "", none, "机关、团体、企业事业单位和其他组织举办职工运动会"⟩
theorem rule_e295a5e49ce0_32 (e : Evidence) (c : Claim) :
    review check_e295a5e49ce0_32 e c = .matchesText ↔ applies check_e295a5e49ce0_32 e c :=
  matches_iff check_e295a5e49ce0_32 e c
example : tests check_e295a5e49ce0_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第四十二条（节选）　鼓励机关、团体、企业事业单位和其他组织的健身设施免费或者低收费向公众开放。
鼓励事项
-/
def check_e295a5e49ce0_42 : Rule := ⟨.encourage, "", none, "机关、团体、企业事业单位和其他组织的健身设施免费或者低收费向公众开放"⟩
theorem rule_e295a5e49ce0_42 (e : Evidence) (c : Claim) :
    review check_e295a5e49ce0_42 e c = .matchesText ↔ applies check_e295a5e49ce0_42 e c :=
  matches_iff check_e295a5e49ce0_42 e c
example : tests check_e295a5e49ce0_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第二十三条（节选）　鼓励支持公民、法人和其他组织利用自身资源提供无偿公共法律服务。
鼓励与支持事项
-/
def check_ff516fa19743_23 : Rule := ⟨.both, "", none, "公民、法人和其他组织利用自身资源提供无偿公共法律服务"⟩
theorem rule_ff516fa19743_23 (e : Evidence) (c : Claim) :
    review check_ff516fa19743_23 e c = .matchesText ↔ applies check_ff516fa19743_23 e c :=
  matches_iff check_ff516fa19743_23 e c
example : tests check_ff516fa19743_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第四十七条（节选）　鼓励和支持符合条件的执业医师、注册护士到养老机构设立的医疗机构执业或者在养老机构内开办门诊部、医务室、护理站。
鼓励与支持事项
-/
def check_04240c5e77a3_47 : Rule := ⟨.both, "", some "符合条件的", "执业医师、注册护士到养老机构设立的医疗机构执业或者在养老机构内开办门诊部、医务室、护理站"⟩
theorem rule_04240c5e77a3_47 (e : Evidence) (c : Claim) :
    review check_04240c5e77a3_47 e c = .matchesText ↔ applies check_04240c5e77a3_47 e c :=
  matches_iff check_04240c5e77a3_47 e c
example : tests check_04240c5e77a3_47 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第十九条（节选）　鼓励农业机械生产单位对有技术缺陷的农业机械实行召回制度。
鼓励事项
-/
def check_5717aae8232a_19 : Rule := ⟨.encourage, "", none, "农业机械生产单位对有技术缺陷的农业机械实行召回制度"⟩
theorem rule_5717aae8232a_19 (e : Evidence) (c : Claim) :
    review check_5717aae8232a_19 e c = .matchesText ↔ applies check_5717aae8232a_19 e c :=
  matches_iff check_5717aae8232a_19 e c
example : tests check_5717aae8232a_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第三十三条（节选）　鼓励和支持农户等其他农产品生产者在农产品生产过程中承诺践诺。
鼓励与支持事项
-/
def check_f1aa2e44d4e4_33 : Rule := ⟨.both, "", none, "农户等其他农产品生产者在农产品生产过程中承诺践诺"⟩
theorem rule_f1aa2e44d4e4_33 (e : Evidence) (c : Claim) :
    review check_f1aa2e44d4e4_33 e c = .matchesText ↔ applies check_f1aa2e44d4e4_33 e c :=
  matches_iff check_f1aa2e44d4e4_33 e c
example : tests check_f1aa2e44d4e4_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第三十七条（节选）　鼓励农户等其他农产品生产者建立农产品生产记录、养殖档案。
鼓励事项
-/
def check_f1aa2e44d4e4_37 : Rule := ⟨.encourage, "", none, "农户等其他农产品生产者建立农产品生产记录、养殖档案"⟩
theorem rule_f1aa2e44d4e4_37 (e : Evidence) (c : Claim) :
    review check_f1aa2e44d4e4_37 e c = .matchesText ↔ applies check_f1aa2e44d4e4_37 e c :=
  matches_iff check_f1aa2e44d4e4_37 e c
example : tests check_f1aa2e44d4e4_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第二十三条（节选）　鼓励通过政府购买服务、沿线村民承包等方式开展农村公路日常养护工作。
鼓励事项
-/
def check_c8ff79c0c7bf_23 : Rule := ⟨.encourage, "", none, "通过政府购买服务、沿线村民承包等方式开展农村公路日常养护工作"⟩
theorem rule_c8ff79c0c7bf_23 (e : Evidence) (c : Claim) :
    review check_c8ff79c0c7bf_23 e c = .matchesText ↔ applies check_c8ff79c0c7bf_23 e c :=
  matches_iff check_c8ff79c0c7bf_23 e c
example : tests check_c8ff79c0c7bf_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第三十九条（节选）　鼓励社会力量捐助资金用于农村公路建设和养护工作。
鼓励事项
-/
def check_c8ff79c0c7bf_39 : Rule := ⟨.encourage, "", none, "社会力量捐助资金用于农村公路建设和养护工作"⟩
theorem rule_c8ff79c0c7bf_39 (e : Evidence) (c : Claim) :
    review check_c8ff79c0c7bf_39 e c = .matchesText ↔ applies check_c8ff79c0c7bf_39 e c :=
  matches_iff check_c8ff79c0c7bf_39 e c
example : tests check_c8ff79c0c7bf_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第十四条（节选）　鼓励单位与个人参与农村可再生能源新技术、新产品的推广活动。
鼓励事项
-/
def check_32692cda7987_14 : Rule := ⟨.encourage, "", none, "单位与个人参与农村可再生能源新技术、新产品的推广活动"⟩
theorem rule_32692cda7987_14 (e : Evidence) (c : Claim) :
    review check_32692cda7987_14 e c = .matchesText ↔ applies check_32692cda7987_14 e c :=
  matches_iff check_32692cda7987_14 e c
example : tests check_32692cda7987_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第四十九条（节选）　鼓励和支持高等院校、中等职业学校和科研院所与农民专业合作社联合开展技术合作。
鼓励与支持事项
-/
def check_902dd3cdc014_49 : Rule := ⟨.both, "", none, "高等院校、中等职业学校和科研院所与农民专业合作社联合开展技术合作"⟩
theorem rule_902dd3cdc014_49 (e : Evidence) (c : Claim) :
    review check_902dd3cdc014_49 e c = .matchesText ↔ applies check_902dd3cdc014_49 e c :=
  matches_iff check_902dd3cdc014_49 e c
example : tests check_902dd3cdc014_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第十六条（节选）　鼓励华侨捐赠兴办公益事业。
鼓励事项
-/
def check_bd37acf5fbc1_16 : Rule := ⟨.encourage, "", none, "华侨捐赠兴办公益事业"⟩
theorem rule_bd37acf5fbc1_16 (e : Evidence) (c : Claim) :
    review check_bd37acf5fbc1_16 e c = .matchesText ↔ applies check_bd37acf5fbc1_16 e c :=
  matches_iff check_bd37acf5fbc1_16 e c
example : tests check_bd37acf5fbc1_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第二十四条（节选）　鼓励、支持华侨和华侨投资企业在国内申请专利、商标注册、著作权登记。
鼓励与支持事项
-/
def check_bd37acf5fbc1_24 : Rule := ⟨.both, "", none, "华侨和华侨投资企业在国内申请专利、商标注册、著作权登记"⟩
theorem rule_bd37acf5fbc1_24 (e : Evidence) (c : Claim) :
    review check_bd37acf5fbc1_24 e c = .matchesText ↔ applies check_bd37acf5fbc1_24 e c :=
  matches_iff check_bd37acf5fbc1_24 e c
example : tests check_bd37acf5fbc1_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文节选
第六条（节选）　鼓励、支持志愿组织、志愿者开展反食品浪费的宣传教育。
鼓励与支持事项
-/
def check_8eb69f845e54_6 : Rule := ⟨.both, "", none, "志愿组织、志愿者开展反食品浪费的宣传教育"⟩
theorem rule_8eb69f845e54_6 (e : Evidence) (c : Claim) :
    review check_8eb69f845e54_6 e c = .matchesText ↔ applies check_8eb69f845e54_6 e c :=
  matches_iff check_8eb69f845e54_6 e c
example : tests check_8eb69f845e54_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第十一条（节选）　鼓励、支持台湾同胞投资企业在本省设立企业总部、地区总部、结算中心或者职能型总部机构；
鼓励与支持事项
-/
def check_78a160f67446_11 : Rule := ⟨.both, "", none, "台湾同胞投资企业在本省设立企业总部、地区总部、结算中心或者职能型总部机构"⟩
theorem rule_78a160f67446_11 (e : Evidence) (c : Claim) :
    review check_78a160f67446_11 e c = .matchesText ↔ applies check_78a160f67446_11 e c :=
  matches_iff check_78a160f67446_11 e c
example : tests check_78a160f67446_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第十四条（节选）　鼓励、支持本省产业发展引导基金投向台湾同胞投资的重大项目。
鼓励与支持事项
-/
def check_78a160f67446_14 : Rule := ⟨.both, "", none, "本省产业发展引导基金投向台湾同胞投资的重大项目"⟩
theorem rule_78a160f67446_14 (e : Evidence) (c : Claim) :
    review check_78a160f67446_14 e c = .matchesText ↔ applies check_78a160f67446_14 e c :=
  matches_iff check_78a160f67446_14 e c
example : tests check_78a160f67446_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第十五条（节选）　鼓励、支持台湾同胞投资企业积极参与丝绸之路经济带和21世纪海上丝绸之路建设；
鼓励与支持事项
-/
def check_78a160f67446_15 : Rule := ⟨.both, "", none, "台湾同胞投资企业积极参与丝绸之路经济带和21世纪海上丝绸之路建设"⟩
theorem rule_78a160f67446_15 (e : Evidence) (c : Claim) :
    review check_78a160f67446_15 e c = .matchesText ↔ applies check_78a160f67446_15 e c :=
  matches_iff check_78a160f67446_15 e c
example : tests check_78a160f67446_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第十三条（节选）　支持开发企业与住房租赁企业合作发展租赁地产。
支持事项
-/
def check_3bf4cc48da8f_13 : Rule := ⟨.support, "", none, "开发企业与住房租赁企业合作发展租赁地产"⟩
theorem rule_3bf4cc48da8f_13 (e : Evidence) (c : Claim) :
    review check_3bf4cc48da8f_13 e c = .matchesText ↔ applies check_3bf4cc48da8f_13 e c :=
  matches_iff check_3bf4cc48da8f_13 e c
example : tests check_3bf4cc48da8f_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第六条（节选）　鼓励、支持大气污染防治和减少温室气体排放新技术、新工艺、新设备的研究、推广。
鼓励与支持事项
-/
def check_3a96df763123_6 : Rule := ⟨.both, "", none, "大气污染防治和减少温室气体排放新技术、新工艺、新设备的研究、推广"⟩
theorem rule_3a96df763123_6 (e : Evidence) (c : Claim) :
    review check_3a96df763123_6 e c = .matchesText ↔ applies check_3a96df763123_6 e c :=
  matches_iff check_3a96df763123_6 e c
example : tests check_3a96df763123_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第五条（节选）　鼓励支持新经济组织、新社会组织、新就业群体建立妇女委员会、妇女工作委员会等妇女组织。
鼓励与支持事项
-/
def check_4a21d4f72ac0_5 : Rule := ⟨.both, "", none, "新经济组织、新社会组织、新就业群体建立妇女委员会、妇女工作委员会等妇女组织"⟩
theorem rule_4a21d4f72ac0_5 (e : Evidence) (c : Claim) :
    review check_4a21d4f72ac0_5 e c = .matchesText ↔ applies check_4a21d4f72ac0_5 e c :=
  matches_iff check_4a21d4f72ac0_5 e c
example : tests check_4a21d4f72ac0_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第九条（节选）　鼓励和支持企业事业单位、社会组织或者个人为维护妇女权益工作提供捐赠或者志愿服务。
鼓励与支持事项
-/
def check_4a21d4f72ac0_9 : Rule := ⟨.both, "", none, "企业事业单位、社会组织或者个人为维护妇女权益工作提供捐赠或者志愿服务"⟩
theorem rule_4a21d4f72ac0_9 (e : Evidence) (c : Claim) :
    review check_4a21d4f72ac0_9 e c = .matchesText ↔ applies check_4a21d4f72ac0_9 e c :=
  matches_iff check_4a21d4f72ac0_9 e c
example : tests check_4a21d4f72ac0_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第二十九条（节选）　鼓励自然人、法人和其他组织捐赠女性需要的物资和母婴用品。
鼓励事项
-/
def check_4a21d4f72ac0_29 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织捐赠女性需要的物资和母婴用品"⟩
theorem rule_4a21d4f72ac0_29 (e : Evidence) (c : Claim) :
    review check_4a21d4f72ac0_29 e c = .matchesText ↔ applies check_4a21d4f72ac0_29 e c :=
  matches_iff check_4a21d4f72ac0_29 e c
example : tests check_4a21d4f72ac0_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第四十二条（节选）　鼓励幼儿园利用当地自然资源自制玩具、教具。
鼓励事项
-/
def check_1aa457435d95_42 : Rule := ⟨.encourage, "", none, "幼儿园利用当地自然资源自制玩具、教具"⟩
theorem rule_1aa457435d95_42 (e : Evidence) (c : Claim) :
    review check_1aa457435d95_42 e c = .matchesText ↔ applies check_1aa457435d95_42 e c :=
  matches_iff check_1aa457435d95_42 e c
example : tests check_1aa457435d95_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第二十三条（节选）　鼓励技工学校、高等学校办理校方责任保险。
鼓励事项
-/
def check_a9a199b748f7_23 : Rule := ⟨.encourage, "", none, "技工学校、高等学校办理校方责任保险"⟩
theorem rule_a9a199b748f7_23 (e : Evidence) (c : Claim) :
    review check_a9a199b748f7_23 e c = .matchesText ↔ applies check_a9a199b748f7_23 e c :=
  matches_iff check_a9a199b748f7_23 e c
example : tests check_a9a199b748f7_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第十八条（节选）　鼓励父母或者其他监护人陪伴未成年学生共同进行体育锻炼。
鼓励事项
-/
def check_a63d5fe1ef8c_18 : Rule := ⟨.encourage, "", none, "父母或者其他监护人陪伴未成年学生共同进行体育锻炼"⟩
theorem rule_a63d5fe1ef8c_18 (e : Evidence) (c : Claim) :
    review check_a63d5fe1ef8c_18 e c = .matchesText ↔ applies check_a63d5fe1ef8c_18 e c :=
  matches_iff check_a63d5fe1ef8c_18 e c
example : tests check_a63d5fe1ef8c_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第四十一条（节选）　鼓励优秀教练员、退役运动员、社会体育指导员、有体育特长的志愿者参与学校体育教学、训练等工作。
鼓励事项
-/
def check_a63d5fe1ef8c_41 : Rule := ⟨.encourage, "", none, "优秀教练员、退役运动员、社会体育指导员、有体育特长的志愿者参与学校体育教学、训练等工作"⟩
theorem rule_a63d5fe1ef8c_41 (e : Evidence) (c : Claim) :
    review check_a63d5fe1ef8c_41 e c = .matchesText ↔ applies check_a63d5fe1ef8c_41 e c :=
  matches_iff check_a63d5fe1ef8c_41 e c
example : tests check_a63d5fe1ef8c_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第四十四条（节选）　鼓励单位和个人帮助残疾人学习使用计算机、移动通讯工具和残疾人专用软件。
鼓励事项
-/
def check_e6aa27b1e2a6_44 : Rule := ⟨.encourage, "", none, "单位和个人帮助残疾人学习使用计算机、移动通讯工具和残疾人专用软件"⟩
theorem rule_e6aa27b1e2a6_44 (e : Evidence) (c : Claim) :
    review check_e6aa27b1e2a6_44 e c = .matchesText ↔ applies check_e6aa27b1e2a6_44 e c :=
  matches_iff check_e6aa27b1e2a6_44 e c
example : tests check_e6aa27b1e2a6_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第二条（节选）　鼓励国家工作人员、现役军人和高等学校在校学生率先献血。
鼓励事项
-/
def check_0a7041358959_2 : Rule := ⟨.encourage, "", none, "国家工作人员、现役军人和高等学校在校学生率先献血"⟩
theorem rule_0a7041358959_2 (e : Evidence) (c : Claim) :
    review check_0a7041358959_2 e c = .matchesText ↔ applies check_0a7041358959_2 e c :=
  matches_iff check_0a7041358959_2 e c
example : tests check_0a7041358959_2 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第十四条（节选）　鼓励、支持保险机构开展野生动物致害赔偿保险业务。
鼓励与支持事项
-/
def check_4f44749c8740_14 : Rule := ⟨.both, "", none, "保险机构开展野生动物致害赔偿保险业务"⟩
theorem rule_4f44749c8740_14 (e : Evidence) (c : Claim) :
    review check_4f44749c8740_14 e c = .matchesText ↔ applies check_4f44749c8740_14 e c :=
  matches_iff check_4f44749c8740_14 e c
example : tests check_4f44749c8740_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第三十四条（节选）　鼓励和支持学校、幼儿园教师参加公益性家庭教育指导服务活动。
鼓励与支持事项
-/
def check_472da91e071c_34 : Rule := ⟨.both, "", none, "学校、幼儿园教师参加公益性家庭教育指导服务活动"⟩
theorem rule_472da91e071c_34 (e : Evidence) (c : Claim) :
    review check_472da91e071c_34 e c = .matchesText ↔ applies check_472da91e071c_34 e c :=
  matches_iff check_472da91e071c_34 e c
example : tests check_472da91e071c_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第四十二条（节选）　鼓励和支持企业事业单位、社会组织依法开展宣传科学家庭教育理念和知识方法等公益性家庭教育服务活动。
鼓励与支持事项
-/
def check_472da91e071c_42 : Rule := ⟨.both, "", none, "企业事业单位、社会组织依法开展宣传科学家庭教育理念和知识方法等公益性家庭教育服务活动"⟩
theorem rule_472da91e071c_42 (e : Evidence) (c : Claim) :
    review check_472da91e071c_42 e c = .matchesText ↔ applies check_472da91e071c_42 e c :=
  matches_iff check_472da91e071c_42 e c
example : tests check_472da91e071c_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第四十三条（节选）　鼓励用人单位招用就业困难人员。
鼓励事项
-/
def check_b44000a27e24_43 : Rule := ⟨.encourage, "", none, "用人单位招用就业困难人员"⟩
theorem rule_b44000a27e24_43 (e : Evidence) (c : Claim) :
    review check_b44000a27e24_43 e c = .matchesText ↔ applies check_b44000a27e24_43 e c :=
  matches_iff check_b44000a27e24_43 e c
example : tests check_b44000a27e24_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第六条（节选）　鼓励在建设工程勘察设计活动中采用先进技术、先进工艺、先进设备、新型材料和现代管理方法。
鼓励事项
-/
def check_a1f0a083c243_6 : Rule := ⟨.encourage, "", none, "在建设工程勘察设计活动中采用先进技术、先进工艺、先进设备、新型材料和现代管理方法"⟩
theorem rule_a1f0a083c243_6 (e : Evidence) (c : Claim) :
    review check_a1f0a083c243_6 e c = .matchesText ↔ applies check_a1f0a083c243_6 e c :=
  matches_iff check_a1f0a083c243_6 e c
example : tests check_a1f0a083c243_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第三十一条（节选）　鼓励房地产开发企业对其销售的商品住宅进行建筑与装饰装修一体化设计、施工。
鼓励事项
-/
def check_a1f0a083c243_31 : Rule := ⟨.encourage, "", none, "房地产开发企业对其销售的商品住宅进行建筑与装饰装修一体化设计、施工"⟩
theorem rule_a1f0a083c243_31 (e : Evidence) (c : Claim) :
    review check_a1f0a083c243_31 e c = .matchesText ↔ applies check_a1f0a083c243_31 e c :=
  matches_iff check_a1f0a083c243_31 e c
example : tests check_a1f0a083c243_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第二十四条（节选）　鼓励科技含量高、投资强度高、产出效益高、产业关联度高、具有自主知识产权的项目进入开发区。
鼓励事项
-/
def check_18d6218f977b_24 : Rule := ⟨.encourage, "", none, "科技含量高、投资强度高、产出效益高、产业关联度高、具有自主知识产权的项目进入开发区"⟩
theorem rule_18d6218f977b_24 (e : Evidence) (c : Claim) :
    review check_18d6218f977b_24 e c = .matchesText ↔ applies check_18d6218f977b_24 e c :=
  matches_iff check_18d6218f977b_24 e c
example : tests check_18d6218f977b_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第三十五条（节选）　支持开发区内企业建设境外经贸合作区。
支持事项
-/
def check_18d6218f977b_35 : Rule := ⟨.support, "", none, "开发区内企业建设境外经贸合作区"⟩
theorem rule_18d6218f977b_35 (e : Evidence) (c : Claim) :
    review check_18d6218f977b_35 e c = .matchesText ↔ applies check_18d6218f977b_35 e c :=
  matches_iff check_18d6218f977b_35 e c
example : tests check_18d6218f977b_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第二十三条（节选）　鼓励和支持志愿者、志愿服务组织优先为老年人、残疾人、未成年人和其他有特殊困难的社会群体以及个人提供志愿服务。
鼓励与支持事项
-/
def check_bc1e5508ad48_23 : Rule := ⟨.both, "", none, "志愿者、志愿服务组织优先为老年人、残疾人、未成年人和其他有特殊困难的社会群体以及个人提供志愿服务"⟩
theorem rule_bc1e5508ad48_23 (e : Evidence) (c : Claim) :
    review check_bc1e5508ad48_23 e c = .matchesText ↔ applies check_bc1e5508ad48_23 e c :=
  matches_iff check_bc1e5508ad48_23 e c
example : tests check_bc1e5508ad48_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第二十四条（节选）　鼓励老年人积极参与居家养老、邻里互助、社区治理、全民健身等力所能及的志愿服务活动。
鼓励事项
-/
def check_bc1e5508ad48_24 : Rule := ⟨.encourage, "", none, "老年人积极参与居家养老、邻里互助、社区治理、全民健身等力所能及的志愿服务活动"⟩
theorem rule_bc1e5508ad48_24 (e : Evidence) (c : Claim) :
    review check_bc1e5508ad48_24 e c = .matchesText ↔ applies check_bc1e5508ad48_24 e c :=
  matches_iff check_bc1e5508ad48_24 e c
example : tests check_bc1e5508ad48_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第三十二条（节选）　鼓励和支持企业事业单位、基层群众性自治组织和其他组织为开展志愿服务活动提供场所和其他便利条件。
鼓励与支持事项
-/
def check_bc1e5508ad48_32 : Rule := ⟨.both, "", none, "企业事业单位、基层群众性自治组织和其他组织为开展志愿服务活动提供场所和其他便利条件"⟩
theorem rule_bc1e5508ad48_32 (e : Evidence) (c : Claim) :
    review check_bc1e5508ad48_32 e c = .matchesText ↔ applies check_bc1e5508ad48_32 e c :=
  matches_iff check_bc1e5508ad48_32 e c
example : tests check_bc1e5508ad48_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第三十八条（节选）　鼓励企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者。
鼓励事项
-/
def check_bc1e5508ad48_38 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者"⟩
theorem rule_bc1e5508ad48_38 (e : Evidence) (c : Claim) :
    review check_bc1e5508ad48_38 e c = .matchesText ↔ applies check_bc1e5508ad48_38 e c :=
  matches_iff check_bc1e5508ad48_38 e c
example : tests check_bc1e5508ad48_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第七条（节选）　支持快递经营企业在本省建设快递物流园区、设立企业总部。
支持事项
-/
def check_95a1acd2776b_7 : Rule := ⟨.support, "", none, "快递经营企业在本省建设快递物流园区、设立企业总部"⟩
theorem rule_95a1acd2776b_7 (e : Evidence) (c : Claim) :
    review check_95a1acd2776b_7 e c = .matchesText ↔ applies check_95a1acd2776b_7 e c :=
  matches_iff check_95a1acd2776b_7 e c
example : tests check_95a1acd2776b_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第四十一条（节选）　鼓励快递经营企业为从业人员购买人身意外伤害保险等商业保险。
鼓励事项
-/
def check_95a1acd2776b_41 : Rule := ⟨.encourage, "", none, "快递经营企业为从业人员购买人身意外伤害保险等商业保险"⟩
theorem rule_95a1acd2776b_41 (e : Evidence) (c : Claim) :
    review check_95a1acd2776b_41 e c = .matchesText ↔ applies check_95a1acd2776b_41 e c :=
  matches_iff check_95a1acd2776b_41 e c
example : tests check_95a1acd2776b_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第十九条（节选）　鼓励、支持慈善组织依法成立慈善联合会等行业组织。
鼓励与支持事项
-/
def check_5f75e283cdf8_19 : Rule := ⟨.both, "", none, "慈善组织依法成立慈善联合会等行业组织"⟩
theorem rule_5f75e283cdf8_19 (e : Evidence) (c : Claim) :
    review check_5f75e283cdf8_19 e c = .matchesText ↔ applies check_5f75e283cdf8_19 e c :=
  matches_iff check_5f75e283cdf8_19 e c
example : tests check_5f75e283cdf8_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第二十二条（节选）　鼓励社会公众以电子支付或者其他合法的形式进行捐赠。
鼓励事项
-/
def check_5f75e283cdf8_22 : Rule := ⟨.encourage, "", none, "社会公众以电子支付或者其他合法的形式进行捐赠"⟩
theorem rule_5f75e283cdf8_22 (e : Evidence) (c : Claim) :
    review check_5f75e283cdf8_22 e c = .matchesText ↔ applies check_5f75e283cdf8_22 e c :=
  matches_iff check_5f75e283cdf8_22 e c
example : tests check_5f75e283cdf8_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第五十一条（节选）　鼓励慈善组织和其他社会力量兴办公益性医疗、教育、养老服务、残障康复等机构和设施。
鼓励事项
-/
def check_5f75e283cdf8_51 : Rule := ⟨.encourage, "", none, "慈善组织和其他社会力量兴办公益性医疗、教育、养老服务、残障康复等机构和设施"⟩
theorem rule_5f75e283cdf8_51 (e : Evidence) (c : Claim) :
    review check_5f75e283cdf8_51 e c = .matchesText ↔ applies check_5f75e283cdf8_51 e c :=
  matches_iff check_5f75e283cdf8_51 e c
example : tests check_5f75e283cdf8_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第八条（节选）　鼓励社会力量参与文物的保护、研究、活化利用等活动。
鼓励事项
-/
def check_bf4fbe9dcf81_8 : Rule := ⟨.encourage, "", none, "社会力量参与文物的保护、研究、活化利用等活动"⟩
theorem rule_bf4fbe9dcf81_8 (e : Evidence) (c : Claim) :
    review check_bf4fbe9dcf81_8 e c = .matchesText ↔ applies check_bf4fbe9dcf81_8 e c :=
  matches_iff check_bf4fbe9dcf81_8 e c
example : tests check_bf4fbe9dcf81_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第三十六条（节选）　鼓励社会力量设立非国有文物收藏单位。
鼓励事项
-/
def check_bf4fbe9dcf81_36 : Rule := ⟨.encourage, "", none, "社会力量设立非国有文物收藏单位"⟩
theorem rule_bf4fbe9dcf81_36 (e : Evidence) (c : Claim) :
    review check_bf4fbe9dcf81_36 e c = .matchesText ↔ applies check_bf4fbe9dcf81_36 e c :=
  matches_iff check_bf4fbe9dcf81_36 e c
example : tests check_bf4fbe9dcf81_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第四十六条（节选）　鼓励公民、法人和其他组织将收藏的文物捐赠、出借给文物收藏单位。
鼓励事项
-/
def check_bf4fbe9dcf81_46 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织将收藏的文物捐赠、出借给文物收藏单位"⟩
theorem rule_bf4fbe9dcf81_46 (e : Evidence) (c : Claim) :
    review check_bf4fbe9dcf81_46 e c = .matchesText ↔ applies check_bf4fbe9dcf81_46 e c :=
  matches_iff check_bf4fbe9dcf81_46 e c
example : tests check_bf4fbe9dcf81_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省新旧动能转换促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd74644961896
原文节选
第十五条（节选）　鼓励发展专业化技术转移体系与风险投资等相结合的科技成果转化模式。
鼓励事项
-/
def check_1de61ddd5cf9_15 : Rule := ⟨.encourage, "", none, "发展专业化技术转移体系与风险投资等相结合的科技成果转化模式"⟩
theorem rule_1de61ddd5cf9_15 (e : Evidence) (c : Claim) :
    review check_1de61ddd5cf9_15 e c = .matchesText ↔ applies check_1de61ddd5cf9_15 e c :=
  matches_iff check_1de61ddd5cf9_15 e c
example : tests check_1de61ddd5cf9_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第十九条（节选）　支持单位安排错峰休假；
支持事项
-/
def check_09bd5585ebde_19 : Rule := ⟨.support, "", none, "单位安排错峰休假"⟩
theorem rule_09bd5585ebde_19 (e : Evidence) (c : Claim) :
    review check_09bd5585ebde_19 e c = .matchesText ↔ applies check_09bd5585ebde_19 e c :=
  matches_iff check_09bd5585ebde_19 e c
example : tests check_09bd5585ebde_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第二十条（节选）　鼓励有关单位为旅游者购物提供金融、物流和咨询等便利服务。
鼓励事项
-/
def check_09bd5585ebde_20 : Rule := ⟨.encourage, "", none, "有关单位为旅游者购物提供金融、物流和咨询等便利服务"⟩
theorem rule_09bd5585ebde_20 (e : Evidence) (c : Claim) :
    review check_09bd5585ebde_20 e c = .matchesText ↔ applies check_09bd5585ebde_20 e c :=
  matches_iff check_09bd5585ebde_20 e c
example : tests check_09bd5585ebde_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第二十四条（节选）　鼓励符合条件的无线电台（站）的台址实行共建共享。
鼓励事项
-/
def check_64bbfdf49564_24 : Rule := ⟨.encourage, "", some "符合条件的", "无线电台（站）的台址实行共建共享"⟩
theorem rule_64bbfdf49564_24 (e : Evidence) (c : Claim) :
    review check_64bbfdf49564_24 e c = .matchesText ↔ applies check_64bbfdf49564_24 e c :=
  matches_iff check_64bbfdf49564_24 e c
example : tests check_64bbfdf49564_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织参与未成年人保护工作。
鼓励与支持事项
-/
def check_bb709dcc5de3_8 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与未成年人保护工作"⟩
theorem rule_bb709dcc5de3_8 (e : Evidence) (c : Claim) :
    review check_bb709dcc5de3_8 e c = .matchesText ↔ applies check_bb709dcc5de3_8 e c :=
  matches_iff check_bb709dcc5de3_8 e c
example : tests check_bb709dcc5de3_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第三十三条（节选）　鼓励创作、出版、制作和传播有利于未成年人健康成长的图书、报刊、电影、广播电视节目、舞台艺术作品、音像制品、电子出版物和网络信息等。
鼓励事项
-/
def check_bb709dcc5de3_33 : Rule := ⟨.encourage, "", none, "创作、出版、制作和传播有利于未成年人健康成长的图书、报刊、电影、广播电视节目、舞台艺术作品、音像制品、电子出版物和网络信息等"⟩
theorem rule_bb709dcc5de3_33 (e : Evidence) (c : Claim) :
    review check_bb709dcc5de3_33 e c = .matchesText ↔ applies check_bb709dcc5de3_33 e c :=
  matches_iff check_bb709dcc5de3_33 e c
example : tests check_bb709dcc5de3_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第五十八条（节选）　鼓励支持有关社会组织、社会工作者、律师、基层法律服务工作者、志愿者等参与涉及未成年人案件中未成年人的心理干预、法律援助、社会调查、社会观护、教育矫治、社区矫正、家庭教育指导等服务。
鼓励与支持事项
-/
def check_bb709dcc5de3_58 : Rule := ⟨.both, "", none, "有关社会组织、社会工作者、律师、基层法律服务工作者、志愿者等参与涉及未成年人案件中未成年人的心理干预、法律援助、社会调查、社会观护、教育矫治、社区矫正、家庭教育指导等服务"⟩
theorem rule_bb709dcc5de3_58 (e : Evidence) (c : Claim) :
    review check_bb709dcc5de3_58 e c = .matchesText ↔ applies check_bb709dcc5de3_58 e c :=
  matches_iff check_bb709dcc5de3_58 e c
example : tests check_bb709dcc5de3_58 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第六十六条（节选）　鼓励支持社会力量为残疾未成年人、孤独症未成年人提供教育、康复服务；
鼓励与支持事项
-/
def check_bb709dcc5de3_66 : Rule := ⟨.both, "", none, "社会力量为残疾未成年人、孤独症未成年人提供教育、康复服务"⟩
theorem rule_bb709dcc5de3_66 (e : Evidence) (c : Claim) :
    review check_bb709dcc5de3_66 e c = .matchesText ↔ applies check_bb709dcc5de3_66 e c :=
  matches_iff check_bb709dcc5de3_66 e c
example : tests check_bb709dcc5de3_66 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第二十九条（节选）　鼓励单位和个人对排放目视可见黑烟等排气污染物的机动车或者其他违法行为向生态环境主管部门举报。
鼓励事项
-/
def check_8020718a9deb_29 : Rule := ⟨.encourage, "", none, "单位和个人对排放目视可见黑烟等排气污染物的机动车或者其他违法行为向生态环境主管部门举报"⟩
theorem rule_8020718a9deb_29 (e : Evidence) (c : Claim) :
    review check_8020718a9deb_29 e c = .matchesText ↔ applies check_8020718a9deb_29 e c :=
  matches_iff check_8020718a9deb_29 e c
example : tests check_8020718a9deb_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第二十一条（节选）　鼓励将取得良好实施效益且符合地方标准管理要求的团体标准、企业标准转化为地方标准；
鼓励事项
-/
def check_9a2c971c9263_21 : Rule := ⟨.encourage, "", none, "将取得良好实施效益且符合地方标准管理要求的团体标准、企业标准转化为地方标准"⟩
theorem rule_9a2c971c9263_21 (e : Evidence) (c : Claim) :
    review check_9a2c971c9263_21 e c = .matchesText ↔ applies check_9a2c971c9263_21 e c :=
  matches_iff check_9a2c971c9263_21 e c
example : tests check_9a2c971c9263_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第二十六条（节选）　鼓励社会力量举办残疾人康复机构。
鼓励事项
-/
def check_3fb46c567450_26 : Rule := ⟨.encourage, "", none, "社会力量举办残疾人康复机构"⟩
theorem rule_3fb46c567450_26 (e : Evidence) (c : Claim) :
    review check_3fb46c567450_26 e c = .matchesText ↔ applies check_3fb46c567450_26 e c :=
  matches_iff check_3fb46c567450_26 e c
example : tests check_3fb46c567450_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第十一条（节选）　鼓励利用建筑垃圾、煤矸石、粉煤灰、炉渣、尾矿等固体废物为原料生产新型墙体材料和其他建筑材料。
鼓励事项
-/
def check_0962f592862f_11 : Rule := ⟨.encourage, "", none, "利用建筑垃圾、煤矸石、粉煤灰、炉渣、尾矿等固体废物为原料生产新型墙体材料和其他建筑材料"⟩
theorem rule_0962f592862f_11 (e : Evidence) (c : Claim) :
    review check_0962f592862f_11 e c = .matchesText ↔ applies check_0962f592862f_11 e c :=
  matches_iff check_0962f592862f_11 e c
example : tests check_0962f592862f_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第四十六条（节选）　鼓励有条件的民营经济组织建立完善中国特色现代企业制度。
鼓励事项
-/
def check_84990a8038d7_46 : Rule := ⟨.encourage, "", some "有条件的", "民营经济组织建立完善中国特色现代企业制度"⟩
theorem rule_84990a8038d7_46 (e : Evidence) (c : Claim) :
    review check_84990a8038d7_46 e c = .matchesText ↔ applies check_84990a8038d7_46 e c :=
  matches_iff check_84990a8038d7_46 e c
example : tests check_84990a8038d7_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文节选
第二十二条（节选）　鼓励和支持潮汐能、波浪能等其他海洋气候资源有序开发利用。
鼓励与支持事项
-/
def check_a4432ed75afa_22 : Rule := ⟨.both, "", none, "潮汐能、波浪能等其他海洋气候资源有序开发利用"⟩
theorem rule_a4432ed75afa_22 (e : Evidence) (c : Claim) :
    review check_a4432ed75afa_22 e c = .matchesText ↔ applies check_a4432ed75afa_22 e c :=
  matches_iff check_a4432ed75afa_22 e c
example : tests check_a4432ed75afa_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第六条（节选）　鼓励和支持企业事业单位和法律援助志愿者为经济困难的公民提供法律援助。
鼓励与支持事项
-/
def check_5df19917c446_6 : Rule := ⟨.both, "", none, "企业事业单位和法律援助志愿者为经济困难的公民提供法律援助"⟩
theorem rule_5df19917c446_6 (e : Evidence) (c : Claim) :
    review check_5df19917c446_6 e c = .matchesText ↔ applies check_5df19917c446_6 e c :=
  matches_iff check_5df19917c446_6 e c
example : tests check_5df19917c446_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第十六条（节选）　鼓励和支持社会力量建立海上搜寻救助志愿者队伍。
鼓励与支持事项
-/
def check_b778c354ebb3_16 : Rule := ⟨.both, "", none, "社会力量建立海上搜寻救助志愿者队伍"⟩
theorem rule_b778c354ebb3_16 (e : Evidence) (c : Claim) :
    review check_b778c354ebb3_16 e c = .matchesText ↔ applies check_b778c354ebb3_16 e c :=
  matches_iff check_b778c354ebb3_16 e c
example : tests check_b778c354ebb3_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第八条（节选）　鼓励海上牧场经营者吸纳转产转业渔民。
鼓励事项
-/
def check_76ff1c197754_8 : Rule := ⟨.encourage, "", none, "海上牧场经营者吸纳转产转业渔民"⟩
theorem rule_76ff1c197754_8 (e : Evidence) (c : Claim) :
    review check_76ff1c197754_8 e c = .matchesText ↔ applies check_76ff1c197754_8 e c :=
  matches_iff check_76ff1c197754_8 e c
example : tests check_76ff1c197754_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第九条（节选）　鼓励海上牧场经营者开展休闲垂钓、渔事体验、科普展示等休闲渔业活动。
鼓励事项
-/
def check_76ff1c197754_9 : Rule := ⟨.encourage, "", none, "海上牧场经营者开展休闲垂钓、渔事体验、科普展示等休闲渔业活动"⟩
theorem rule_76ff1c197754_9 (e : Evidence) (c : Claim) :
    review check_76ff1c197754_9 e c = .matchesText ↔ applies check_76ff1c197754_9 e c :=
  matches_iff check_76ff1c197754_9 e c
example : tests check_76ff1c197754_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第九条（节选）　鼓励和支持单位、个人依法通过社区共建、协议保护、志愿服务或者捐赠、资助等方式参与湿地保护活动。
鼓励与支持事项
-/
def check_e416b85a7b66_9 : Rule := ⟨.both, "", none, "单位、个人依法通过社区共建、协议保护、志愿服务或者捐赠、资助等方式参与湿地保护活动"⟩
theorem rule_e416b85a7b66_9 (e : Evidence) (c : Claim) :
    review check_e416b85a7b66_9 e c = .matchesText ↔ applies check_e416b85a7b66_9 e c :=
  matches_iff check_e416b85a7b66_9 e c
example : tests check_e416b85a7b66_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第七十八条（节选）　鼓励有条件的楼栋加装电梯。
鼓励事项
-/
def check_4a45af942e52_78 : Rule := ⟨.encourage, "", some "有条件的", "楼栋加装电梯"⟩
theorem rule_4a45af942e52_78 (e : Evidence) (c : Claim) :
    review check_4a45af942e52_78 e c = .matchesText ↔ applies check_4a45af942e52_78 e c :=
  matches_iff check_4a45af942e52_78 e c
example : tests check_4a45af942e52_78 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第四十九条（节选）　鼓励社会力量举办特殊教育机构或者捐资助学。
鼓励事项
-/
def check_8055cd1bac91_49 : Rule := ⟨.encourage, "", none, "社会力量举办特殊教育机构或者捐资助学"⟩
theorem rule_8055cd1bac91_49 (e : Evidence) (c : Claim) :
    review check_8055cd1bac91_49 e c = .matchesText ↔ applies check_8055cd1bac91_49 e c :=
  matches_iff check_8055cd1bac91_49 e c
example : tests check_8055cd1bac91_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第五十条（节选）　鼓励学校与企业事业单位合作开发适合特殊需要学生的就业岗位。
鼓励事项
-/
def check_8055cd1bac91_50 : Rule := ⟨.encourage, "", none, "学校与企业事业单位合作开发适合特殊需要学生的就业岗位"⟩
theorem rule_8055cd1bac91_50 (e : Evidence) (c : Claim) :
    review check_8055cd1bac91_50 e c = .matchesText ↔ applies check_8055cd1bac91_50 e c :=
  matches_iff check_8055cd1bac91_50 e c
example : tests check_8055cd1bac91_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第三十六条（节选）　鼓励跨区域共建共享生活垃圾处理设施。
鼓励事项
-/
def check_199caf521fb5_36 : Rule := ⟨.encourage, "", none, "跨区域共建共享生活垃圾处理设施"⟩
theorem rule_199caf521fb5_36 (e : Evidence) (c : Claim) :
    review check_199caf521fb5_36 e c = .matchesText ↔ applies check_199caf521fb5_36 e c :=
  matches_iff check_199caf521fb5_36 e c
example : tests check_199caf521fb5_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第四十条（节选）　鼓励志愿服务组织和志愿者开展生活垃圾分类的宣传、示范、指引等活动。
鼓励事项
-/
def check_199caf521fb5_40 : Rule := ⟨.encourage, "", none, "志愿服务组织和志愿者开展生活垃圾分类的宣传、示范、指引等活动"⟩
theorem rule_199caf521fb5_40 (e : Evidence) (c : Claim) :
    review check_199caf521fb5_40 e c = .matchesText ↔ applies check_199caf521fb5_40 e c :=
  matches_iff check_199caf521fb5_40 e c
example : tests check_199caf521fb5_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第十七条（节选）　鼓励设区的市、县（市、区）人民政府对优秀知识产权项目和知识产权权利人给予奖励。
鼓励事项
-/
def check_b7e696fad17c_17 : Rule := ⟨.encourage, "", none, "设区的市、县（市、区）人民政府对优秀知识产权项目和知识产权权利人给予奖励"⟩
theorem rule_b7e696fad17c_17 (e : Evidence) (c : Claim) :
    review check_b7e696fad17c_17 e c = .matchesText ↔ applies check_b7e696fad17c_17 e c :=
  matches_iff check_b7e696fad17c_17 e c
example : tests check_b7e696fad17c_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第十七条（节选）　鼓励信用主体向公共信用信息平台、市场信用信息采集单位提供自身市场信用信息。
鼓励事项
-/
def check_f9a29fdd18d4_17 : Rule := ⟨.encourage, "", none, "信用主体向公共信用信息平台、市场信用信息采集单位提供自身市场信用信息"⟩
theorem rule_f9a29fdd18d4_17 (e : Evidence) (c : Claim) :
    review check_f9a29fdd18d4_17 e c = .matchesText ↔ applies check_f9a29fdd18d4_17 e c :=
  matches_iff check_f9a29fdd18d4_17 e c
example : tests check_f9a29fdd18d4_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第二十三条（节选）　鼓励信用主体在市场交易、企业经营、行业管理、人才聘用、融资信贷、社会公益等活动中查询、使用社会信用信息。
鼓励事项
-/
def check_f9a29fdd18d4_23 : Rule := ⟨.encourage, "", none, "信用主体在市场交易、企业经营、行业管理、人才聘用、融资信贷、社会公益等活动中查询、使用社会信用信息"⟩
theorem rule_f9a29fdd18d4_23 (e : Evidence) (c : Claim) :
    review check_f9a29fdd18d4_23 e c = .matchesText ↔ applies check_f9a29fdd18d4_23 e c :=
  matches_iff check_f9a29fdd18d4_23 e c
example : tests check_f9a29fdd18d4_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第四十五条（节选）　鼓励有关部门和单位与信用服务机构在社会信用信息采集、归集、共享、大数据分析、风险预警、失信案例核查、失信行为跟踪监测等方面开展合作。
鼓励事项
-/
def check_f9a29fdd18d4_45 : Rule := ⟨.encourage, "", none, "有关部门和单位与信用服务机构在社会信用信息采集、归集、共享、大数据分析、风险预警、失信案例核查、失信行为跟踪监测等方面开展合作"⟩
theorem rule_f9a29fdd18d4_45 (e : Evidence) (c : Claim) :
    review check_f9a29fdd18d4_45 e c = .matchesText ↔ applies check_f9a29fdd18d4_45 e c :=
  matches_iff check_f9a29fdd18d4_45 e c
example : tests check_f9a29fdd18d4_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第三十六条（节选）　鼓励社会组织和个人依法捐赠财物用于社会科学普及事业。
鼓励事项
-/
def check_43925676c8d7_36 : Rule := ⟨.encourage, "", none, "社会组织和个人依法捐赠财物用于社会科学普及事业"⟩
theorem rule_43925676c8d7_36 (e : Evidence) (c : Claim) :
    review check_43925676c8d7_36 e c = .matchesText ↔ applies check_43925676c8d7_36 e c :=
  matches_iff check_43925676c8d7_36 e c
example : tests check_43925676c8d7_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第十条（节选）　鼓励和支持社会力量参与禁毒宣传教育、科学研究、戒毒康复服务等禁毒相关工作。
鼓励与支持事项
-/
def check_6858842852fa_10 : Rule := ⟨.both, "", none, "社会力量参与禁毒宣传教育、科学研究、戒毒康复服务等禁毒相关工作"⟩
theorem rule_6858842852fa_10 (e : Evidence) (c : Claim) :
    review check_6858842852fa_10 e c = .matchesText ↔ applies check_6858842852fa_10 e c :=
  matches_iff check_6858842852fa_10 e c
example : tests check_6858842852fa_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第五十一条（节选）　鼓励社会工作者组织、志愿服务组织以及其他单位和个人参与禁毒预防、宣传教育、科学研究和戒毒社会服务等工作。
鼓励事项
-/
def check_6858842852fa_51 : Rule := ⟨.encourage, "", none, "社会工作者组织、志愿服务组织以及其他单位和个人参与禁毒预防、宣传教育、科学研究和戒毒社会服务等工作"⟩
theorem rule_6858842852fa_51 (e : Evidence) (c : Claim) :
    review check_6858842852fa_51 e c = .matchesText ↔ applies check_6858842852fa_51 e c :=
  matches_iff check_6858842852fa_51 e c
example : tests check_6858842852fa_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文节选
第十条（节选）　鼓励境内外的社会组织和个人设立科普基金或者捐赠财产资助科普事业；
鼓励事项
-/
def check_26cb8dfb4534_10 : Rule := ⟨.encourage, "", none, "境内外的社会组织和个人设立科普基金或者捐赠财产资助科普事业"⟩
theorem rule_26cb8dfb4534_10 (e : Evidence) (c : Claim) :
    review check_26cb8dfb4534_10 e c = .matchesText ↔ applies check_26cb8dfb4534_10 e c :=
  matches_iff check_26cb8dfb4534_10 e c
example : tests check_26cb8dfb4534_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第七条（节选）　鼓励国内外的组织、个人依法在本省设立科学技术奖项。
鼓励事项
-/
def check_4b91f803c4ce_7 : Rule := ⟨.encourage, "", none, "国内外的组织、个人依法在本省设立科学技术奖项"⟩
theorem rule_4b91f803c4ce_7 (e : Evidence) (c : Claim) :
    review check_4b91f803c4ce_7 e c = .matchesText ↔ applies check_4b91f803c4ce_7 e c :=
  matches_iff check_4b91f803c4ce_7 e c
example : tests check_4b91f803c4ce_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第四十九条（节选）　鼓励法人、其他组织和家庭储备基本的应急自救物资和生活必需品。
鼓励事项
-/
def check_b3e14f148fa0_49 : Rule := ⟨.encourage, "", none, "法人、其他组织和家庭储备基本的应急自救物资和生活必需品"⟩
theorem rule_b3e14f148fa0_49 (e : Evidence) (c : Claim) :
    review check_b3e14f148fa0_49 e c = .matchesText ↔ applies check_b3e14f148fa0_49 e c :=
  matches_iff check_b3e14f148fa0_49 e c
example : tests check_b3e14f148fa0_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第十五条（节选）　支持企业、农村集体经济组织、新型农业经营主体等参与盐碱地综合利用。
支持事项
-/
def check_3d89f5a2f877_15 : Rule := ⟨.support, "", none, "企业、农村集体经济组织、新型农业经营主体等参与盐碱地综合利用"⟩
theorem rule_3d89f5a2f877_15 (e : Evidence) (c : Claim) :
    review check_3d89f5a2f877_15 e c = .matchesText ↔ applies check_3d89f5a2f877_15 e c :=
  matches_iff check_3d89f5a2f877_15 e c
example : tests check_3d89f5a2f877_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第七条（节选）　鼓励和支持工会、共产主义青年团、妇女联合会、红十字会、科学技术协会、社会科学界联合会等团体依法开展精神卫生服务活动。
鼓励与支持事项
-/
def check_2ea357cf28ea_7 : Rule := ⟨.both, "", none, "工会、共产主义青年团、妇女联合会、红十字会、科学技术协会、社会科学界联合会等团体依法开展精神卫生服务活动"⟩
theorem rule_2ea357cf28ea_7 (e : Evidence) (c : Claim) :
    review check_2ea357cf28ea_7 e c = .matchesText ↔ applies check_2ea357cf28ea_7 e c :=
  matches_iff check_2ea357cf28ea_7 e c
example : tests check_2ea357cf28ea_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第十九条（节选）　鼓励医疗机构和开展心理健康服务的机构提供心理评估服务和精神障碍的早期筛查。
鼓励事项
-/
def check_2ea357cf28ea_19 : Rule := ⟨.encourage, "", none, "医疗机构和开展心理健康服务的机构提供心理评估服务和精神障碍的早期筛查"⟩
theorem rule_2ea357cf28ea_19 (e : Evidence) (c : Claim) :
    review check_2ea357cf28ea_19 e c = .matchesText ↔ applies check_2ea357cf28ea_19 e c :=
  matches_iff check_2ea357cf28ea_19 e c
example : tests check_2ea357cf28ea_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第四十七条（节选）　鼓励社会力量举办精神卫生医疗机构和康复机构。
鼓励事项
-/
def check_2ea357cf28ea_47 : Rule := ⟨.encourage, "", none, "社会力量举办精神卫生医疗机构和康复机构"⟩
theorem rule_2ea357cf28ea_47 (e : Evidence) (c : Claim) :
    review check_2ea357cf28ea_47 e c = .matchesText ↔ applies check_2ea357cf28ea_47 e c :=
  matches_iff check_2ea357cf28ea_47 e c
example : tests check_2ea357cf28ea_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第九条（节选）　鼓励捐赠、资助、兴办老龄事业；
鼓励事项
-/
def check_e3e16226b9ab_9 : Rule := ⟨.encourage, "", none, "捐赠、资助、兴办老龄事业"⟩
theorem rule_e3e16226b9ab_9 (e : Evidence) (c : Claim) :
    review check_e3e16226b9ab_9 e c = .matchesText ↔ applies check_e3e16226b9ab_9 e c :=
  matches_iff check_e3e16226b9ab_9 e c
example : tests check_e3e16226b9ab_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第十条（节选）　鼓励国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织建立健全个人敬老诚信档案。
鼓励事项
-/
def check_e3e16226b9ab_10 : Rule := ⟨.encourage, "", none, "国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织建立健全个人敬老诚信档案"⟩
theorem rule_e3e16226b9ab_10 (e : Evidence) (c : Claim) :
    review check_e3e16226b9ab_10 e c = .matchesText ↔ applies check_e3e16226b9ab_10 e c :=
  matches_iff check_e3e16226b9ab_10 e c
example : tests check_e3e16226b9ab_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第二十六条（节选）　鼓励用人单位为职工办理补充养老保险。
鼓励事项
-/
def check_e3e16226b9ab_26 : Rule := ⟨.encourage, "", none, "用人单位为职工办理补充养老保险"⟩
theorem rule_e3e16226b9ab_26 (e : Evidence) (c : Claim) :
    review check_e3e16226b9ab_26 e c = .matchesText ↔ applies check_e3e16226b9ab_26 e c :=
  matches_iff check_e3e16226b9ab_26 e c
example : tests check_e3e16226b9ab_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第二十七条（节选）　鼓励用人单位为职工办理补充医疗保险。
鼓励事项
-/
def check_e3e16226b9ab_27 : Rule := ⟨.encourage, "", none, "用人单位为职工办理补充医疗保险"⟩
theorem rule_e3e16226b9ab_27 (e : Evidence) (c : Claim) :
    review check_e3e16226b9ab_27 e c = .matchesText ↔ applies check_e3e16226b9ab_27 e c :=
  matches_iff check_e3e16226b9ab_27 e c
example : tests check_e3e16226b9ab_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第三十六条（节选）　鼓励组织和个人为老年人购买老年人商业护理保险和意外伤害保险。
鼓励事项
-/
def check_e3e16226b9ab_36 : Rule := ⟨.encourage, "", none, "组织和个人为老年人购买老年人商业护理保险和意外伤害保险"⟩
theorem rule_e3e16226b9ab_36 (e : Evidence) (c : Claim) :
    review check_e3e16226b9ab_36 e c = .matchesText ↔ applies check_e3e16226b9ab_36 e c :=
  matches_iff check_e3e16226b9ab_36 e c
example : tests check_e3e16226b9ab_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第五十四条（节选）　鼓励老年人依法从事优良传统教育、传授文化科技知识、维护社会治安、调解民间纠纷、科技开发应用、咨询服务、生产经营、社会公益等活动。
鼓励事项
-/
def check_e3e16226b9ab_54 : Rule := ⟨.encourage, "", none, "老年人依法从事优良传统教育、传授文化科技知识、维护社会治安、调解民间纠纷、科技开发应用、咨询服务、生产经营、社会公益等活动"⟩
theorem rule_e3e16226b9ab_54 (e : Evidence) (c : Claim) :
    review check_e3e16226b9ab_54 e c = .matchesText ↔ applies check_e3e16226b9ab_54 e c :=
  matches_iff check_e3e16226b9ab_54 e c
example : tests check_e3e16226b9ab_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第八条（节选）　鼓励、支持志愿服务组织依法为老年教育提供服务。
鼓励与支持事项
-/
def check_eee2441a15a0_8 : Rule := ⟨.both, "", none, "志愿服务组织依法为老年教育提供服务"⟩
theorem rule_eee2441a15a0_8 (e : Evidence) (c : Claim) :
    review check_eee2441a15a0_8 e c = .matchesText ↔ applies check_eee2441a15a0_8 e c :=
  matches_iff check_eee2441a15a0_8 e c
example : tests check_eee2441a15a0_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第二十二条（节选）　鼓励社会力量通过多种形式参与老年教育活动。
鼓励事项
-/
def check_eee2441a15a0_22 : Rule := ⟨.encourage, "", none, "社会力量通过多种形式参与老年教育活动"⟩
theorem rule_eee2441a15a0_22 (e : Evidence) (c : Claim) :
    review check_eee2441a15a0_22 e c = .matchesText ↔ applies check_eee2441a15a0_22 e c :=
  matches_iff check_eee2441a15a0_22 e c
example : tests check_eee2441a15a0_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第十六条（节选）　鼓励支持企业发挥重要办学主体作用。
鼓励与支持事项
-/
def check_e10d17b81038_16 : Rule := ⟨.both, "", none, "企业发挥重要办学主体作用"⟩
theorem rule_e10d17b81038_16 (e : Evidence) (c : Claim) :
    review check_e10d17b81038_16 e c = .matchesText ↔ applies check_e10d17b81038_16 e c :=
  matches_iff check_e10d17b81038_16 e c
example : tests check_e10d17b81038_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第五十三条（节选）　支持企业面向高水平技术技能人才开展定向招聘。
支持事项
-/
def check_e10d17b81038_53 : Rule := ⟨.support, "", none, "企业面向高水平技术技能人才开展定向招聘"⟩
theorem rule_e10d17b81038_53 (e : Evidence) (c : Claim) :
    review check_e10d17b81038_53 e c = .matchesText ↔ applies check_e10d17b81038_53 e c :=
  matches_iff check_e10d17b81038_53 e c
example : tests check_e10d17b81038_53 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第十二条（节选）　鼓励有关社会团体、企业制定节水团体标准或者企业标准。
鼓励事项
-/
def check_227739402b9a_12 : Rule := ⟨.encourage, "", none, "有关社会团体、企业制定节水团体标准或者企业标准"⟩
theorem rule_227739402b9a_12 (e : Evidence) (c : Claim) :
    review check_227739402b9a_12 e c = .matchesText ↔ applies check_227739402b9a_12 e c :=
  matches_iff check_227739402b9a_12 e c
example : tests check_227739402b9a_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第十六条（节选）　鼓励消费者选用水效等级高的用水产品。
鼓励事项
-/
def check_227739402b9a_16 : Rule := ⟨.encourage, "", none, "消费者选用水效等级高的用水产品"⟩
theorem rule_227739402b9a_16 (e : Evidence) (c : Claim) :
    review check_227739402b9a_16 e c = .matchesText ↔ applies check_227739402b9a_16 e c :=
  matches_iff check_227739402b9a_16 e c
example : tests check_227739402b9a_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第十九条（节选）　鼓励行业协会在行业节能规划、节能标准的制定和实施、节能技术推广、能源消费统计、节能宣传培训和信息咨询等方面发挥作用。
鼓励事项
-/
def check_62624f09fc8b_19 : Rule := ⟨.encourage, "", none, "行业协会在行业节能规划、节能标准的制定和实施、节能技术推广、能源消费统计、节能宣传培训和信息咨询等方面发挥作用"⟩
theorem rule_62624f09fc8b_19 (e : Evidence) (c : Claim) :
    review check_62624f09fc8b_19 e c = .matchesText ↔ applies check_62624f09fc8b_19 e c :=
  matches_iff check_62624f09fc8b_19 e c
example : tests check_62624f09fc8b_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第六条（节选）　鼓励单位和个人向见义勇为基金会、见义勇为人员进行捐赠或者捐助。
鼓励事项
-/
def check_0e08a8f891a9_6 : Rule := ⟨.encourage, "", none, "单位和个人向见义勇为基金会、见义勇为人员进行捐赠或者捐助"⟩
theorem rule_0e08a8f891a9_6 (e : Evidence) (c : Claim) :
    review check_0e08a8f891a9_6 e c = .matchesText ↔ applies check_0e08a8f891a9_6 e c :=
  matches_iff check_0e08a8f891a9_6 e c
example : tests check_0e08a8f891a9_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第二十六条（节选）　鼓励医疗机构、康复机构减收或者免收见义勇为人员救治期间的医疗和康复费用。
鼓励事项
-/
def check_0e08a8f891a9_26 : Rule := ⟨.encourage, "", none, "医疗机构、康复机构减收或者免收见义勇为人员救治期间的医疗和康复费用"⟩
theorem rule_0e08a8f891a9_26 (e : Evidence) (c : Claim) :
    review check_0e08a8f891a9_26 e c = .matchesText ↔ applies check_0e08a8f891a9_26 e c :=
  matches_iff check_0e08a8f891a9_26 e c
example : tests check_0e08a8f891a9_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第四十二条（节选）　鼓励社会力量投资兴办的公共文化设施和公园、景区等为退役军人提供优待。
鼓励事项
-/
def check_264d51e8f2ad_42 : Rule := ⟨.encourage, "", none, "社会力量投资兴办的公共文化设施和公园、景区等为退役军人提供优待"⟩
theorem rule_264d51e8f2ad_42 (e : Evidence) (c : Claim) :
    review check_264d51e8f2ad_42 e c = .matchesText ↔ applies check_264d51e8f2ad_42 e c :=
  matches_iff check_264d51e8f2ad_42 e c
example : tests check_264d51e8f2ad_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第五十三条（节选）　鼓励企业、社会组织、个人等社会力量向退役军人关爱基金捐赠、捐助。
鼓励事项
-/
def check_264d51e8f2ad_53 : Rule := ⟨.encourage, "", none, "企业、社会组织、个人等社会力量向退役军人关爱基金捐赠、捐助"⟩
theorem rule_264d51e8f2ad_53 (e : Evidence) (c : Claim) :
    review check_264d51e8f2ad_53 e c = .matchesText ↔ applies check_264d51e8f2ad_53 e c :=
  matches_iff check_264d51e8f2ad_53 e c
example : tests check_264d51e8f2ad_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第七条（节选）　鼓励公民、法人和其他组织以志愿服务、捐赠等方式参与长岛海洋生态保护活动。
鼓励事项
-/
def check_14f0b1457cd0_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以志愿服务、捐赠等方式参与长岛海洋生态保护活动"⟩
theorem rule_14f0b1457cd0_7 (e : Evidence) (c : Claim) :
    review check_14f0b1457cd0_7 e c = .matchesText ↔ applies check_14f0b1457cd0_7 e c :=
  matches_iff check_14f0b1457cd0_7 e c
example : tests check_14f0b1457cd0_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第九条（节选）　鼓励急救（指挥）中心通过一键呼救、互联网呼救等方式提供便捷急救呼叫服务；
鼓励事项
-/
def check_3e6fad004101_9 : Rule := ⟨.encourage, "", none, "急救（指挥）中心通过一键呼救、互联网呼救等方式提供便捷急救呼叫服务"⟩
theorem rule_3e6fad004101_9 (e : Evidence) (c : Claim) :
    review check_3e6fad004101_9 e c = .matchesText ↔ applies check_3e6fad004101_9 e c :=
  matches_iff check_3e6fad004101_9 e c
example : tests check_3e6fad004101_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第十条（节选）　鼓励具备急救技能的人员实施现场紧急救护。
鼓励事项
-/
def check_3e6fad004101_10 : Rule := ⟨.encourage, "", none, "具备急救技能的人员实施现场紧急救护"⟩
theorem rule_3e6fad004101_10 (e : Evidence) (c : Claim) :
    review check_3e6fad004101_10 e c = .matchesText ↔ applies check_3e6fad004101_10 e c :=
  matches_iff check_3e6fad004101_10 e c
example : tests check_3e6fad004101_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第二十三条（节选）　鼓励医学科研机构、高等学校和医疗机构开展医疗急救技术方法、设施设备等研究。
鼓励事项
-/
def check_3e6fad004101_23 : Rule := ⟨.encourage, "", none, "医学科研机构、高等学校和医疗机构开展医疗急救技术方法、设施设备等研究"⟩
theorem rule_3e6fad004101_23 (e : Evidence) (c : Claim) :
    review check_3e6fad004101_23 e c = .matchesText ↔ applies check_3e6fad004101_23 e c :=
  matches_iff check_3e6fad004101_23 e c
example : tests check_3e6fad004101_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第四十五条（节选）　支持西海岸新区重点产业参与电力市场直接交易。
支持事项
-/
def check_6408202c07ad_45 : Rule := ⟨.support, "", none, "西海岸新区重点产业参与电力市场直接交易"⟩
theorem rule_6408202c07ad_45 (e : Evidence) (c : Claim) :
    review check_6408202c07ad_45 e c = .matchesText ↔ applies check_6408202c07ad_45 e c :=
  matches_iff check_6408202c07ad_45 e c
example : tests check_6408202c07ad_45 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第五十一条（节选）　鼓励和支持符合条件的专家在西海岸新区组建新型科研机构和主持科研项目。
鼓励与支持事项
-/
def check_6408202c07ad_51 : Rule := ⟨.both, "", some "符合条件的", "专家在西海岸新区组建新型科研机构和主持科研项目"⟩
theorem rule_6408202c07ad_51 (e : Evidence) (c : Claim) :
    review check_6408202c07ad_51 e c = .matchesText ↔ applies check_6408202c07ad_51 e c :=
  matches_iff check_6408202c07ad_51 e c
example : tests check_6408202c07ad_51 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织参与非物质文化遗产保护、保存工作。
鼓励与支持事项
-/
def check_362e5db5185c_8 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与非物质文化遗产保护、保存工作"⟩
theorem rule_362e5db5185c_8 (e : Evidence) (c : Claim) :
    review check_362e5db5185c_8 e c = .matchesText ↔ applies check_362e5db5185c_8 e c :=
  matches_iff check_362e5db5185c_8 e c
example : tests check_362e5db5185c_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织参与预防未成年人犯罪工作。
鼓励与支持事项
-/
def check_0384efc776c0_8 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与预防未成年人犯罪工作"⟩
theorem rule_0384efc776c0_8 (e : Evidence) (c : Claim) :
    review check_0384efc776c0_8 e c = .matchesText ↔ applies check_0384efc776c0_8 e c :=
  matches_iff check_0384efc776c0_8 e c
example : tests check_0384efc776c0_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第六条（节选）　鼓励食品小作坊、小餐饮和食品摊点组建或者加入相关行业协会、商会。
鼓励事项
-/
def check_9ca261700e48_6 : Rule := ⟨.encourage, "", none, "食品小作坊、小餐饮和食品摊点组建或者加入相关行业协会、商会"⟩
theorem rule_9ca261700e48_6 (e : Evidence) (c : Claim) :
    review check_9ca261700e48_6 e c = .matchesText ↔ applies check_9ca261700e48_6 e c :=
  matches_iff check_9ca261700e48_6 e c
example : tests check_9ca261700e48_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第三十七条（节选）　鼓励和支持在本省行政区域内黄河流域开展用水权市场化交易。
鼓励与支持事项
-/
def check_74cfe4940d55_37 : Rule := ⟨.both, "", none, "在本省行政区域内黄河流域开展用水权市场化交易"⟩
theorem rule_74cfe4940d55_37 (e : Evidence) (c : Claim) :
    review check_74cfe4940d55_37 e c = .matchesText ↔ applies check_74cfe4940d55_37 e c :=
  matches_iff check_74cfe4940d55_37 e c
example : tests check_74cfe4940d55_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第六十七条（节选）　鼓励、支持在黄河流域建设高标准农田。
鼓励与支持事项
-/
def check_74cfe4940d55_67 : Rule := ⟨.both, "", none, "在黄河流域建设高标准农田"⟩
theorem rule_74cfe4940d55_67 (e : Evidence) (c : Claim) :
    review check_74cfe4940d55_67 e c = .matchesText ↔ applies check_74cfe4940d55_67 e c :=
  matches_iff check_74cfe4940d55_67 e c
example : tests check_74cfe4940d55_67 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
