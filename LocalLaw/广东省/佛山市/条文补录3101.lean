import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第五十二条（节选）　高等院校、职业技术学校和职业培训机构设置养老服务专业或者培训课程的，可以申请市本级福利彩票公益金专项资助，
可选申请及提议
-/
def check_cb2e96c044b7_52 : Rule := ⟨"高等院校、职业技术学校和职业培训机构设置养老服务专业或者培训课程的，", none, none, .request, "申请", "市本级福利彩票公益金专项资助"⟩
theorem rule_cb2e96c044b7_52 (e : Evidence) (c : Claim) :
    review check_cb2e96c044b7_52 e c = .supported ↔ supported check_cb2e96c044b7_52 e c :=
  supported_iff check_cb2e96c044b7_52 e c
example : tests check_cb2e96c044b7_52 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第十八条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_2dca31dee04a_18 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_2dca31dee04a_18 (e : Evidence) (c : Claim) :
    review check_2dca31dee04a_18 e c = .supported ↔ supported check_2dca31dee04a_18 e c :=
  supported_iff check_2dca31dee04a_18 e c
example : tests check_2dca31dee04a_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_2dca31dee04a_25 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_2dca31dee04a_25 (e : Evidence) (c : Claim) :
    review check_2dca31dee04a_25 e c = .supported ↔ supported check_2dca31dee04a_25 e c :=
  supported_iff check_2dca31dee04a_25 e c
example : tests check_2dca31dee04a_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第二十七条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_2dca31dee04a_27 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_2dca31dee04a_27 (e : Evidence) (c : Claim) :
    review check_2dca31dee04a_27 e c = .supported ↔ supported check_2dca31dee04a_27 e c :=
  supported_iff check_2dca31dee04a_27 e c
example : tests check_2dca31dee04a_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第三十三条（节选）　有关的专门委员会审议或者常务委员会工作机构初步审查地方性法规案时，可以邀请其他专门委员会的成员和常务委员会工作机构的人员列席会议，
可选委托、授权及邀请
-/
def check_2dca31dee04a_33 : Rule := ⟨"有关的专门委员会审议或者常务委员会工作机构初步审查地方性法规案时，", none, none, .entrust, "邀请", "其他专门委员会的成员和常务委员会工作机构的人员列席会议"⟩
theorem rule_2dca31dee04a_33 (e : Evidence) (c : Claim) :
    review check_2dca31dee04a_33 e c = .supported ↔ supported check_2dca31dee04a_33 e c :=
  supported_iff check_2dca31dee04a_33 e c
example : tests check_2dca31dee04a_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第三十五条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_2dca31dee04a_35 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_2dca31dee04a_35 (e : Evidence) (c : Claim) :
    review check_2dca31dee04a_35 e c = .supported ↔ supported check_2dca31dee04a_35 e c :=
  supported_iff check_2dca31dee04a_35 e c
example : tests check_2dca31dee04a_35 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第四十五条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经市人民代表大会常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_2dca31dee04a_45 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经市人民代表大会常务委员会主任会议决定，", some "经市人民代表大会常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_2dca31dee04a_45 (e : Evidence) (c : Claim) :
    review check_2dca31dee04a_45 e c = .supported ↔ supported check_2dca31dee04a_45 e c :=
  supported_iff check_2dca31dee04a_45 e c
example : tests check_2dca31dee04a_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第四十六条（节选）　列入市人民代表大会常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_2dca31dee04a_46 : Rule := ⟨"列入市人民代表大会常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_2dca31dee04a_46 (e : Evidence) (c : Claim) :
    review check_2dca31dee04a_46 e c = .supported ↔ supported check_2dca31dee04a_46 e c :=
  supported_iff check_2dca31dee04a_46 e c
example : tests check_2dca31dee04a_46 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第四十四条（节选）　保护责任人可以通过公开招标等方式选择符合历史建筑保护利用要求的单位和个人，
可选办理方式
-/
def check_998ca2410280_44 : Rule := ⟨"保护责任人", none, none, .method, "通过", "公开招标等方式选择符合历史建筑保护利用要求的单位和个人"⟩
theorem rule_998ca2410280_44 (e : Evidence) (c : Claim) :
    review check_998ca2410280_44 e c = .supported ↔ supported check_998ca2410280_44 e c :=
  supported_iff check_998ca2410280_44 e c
example : tests check_998ca2410280_44 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第二十五条（节选）　对参加普通高考并被录取的残疾学生，或者参加高等教育自学考试、电大现代远程开放教育、网络大学教育等成人高等教育并取得毕业证书的残疾学生，区人民政府可以给予财政补贴。
可选办理方式
-/
def check_ad368ed28607_25 : Rule := ⟨"对参加普通高考并被录取的残疾学生，或者参加高等教育自学考试、电大现代远程开放教育、网络大学教育等成人高等教育并取得毕业证书的残疾学生，区人民政府", none, none, .method, "给予", "财政补贴"⟩
theorem rule_ad368ed28607_25 (e : Evidence) (c : Claim) :
    review check_ad368ed28607_25 e c = .supported ↔ supported check_ad368ed28607_25 e c :=
  supported_iff check_ad368ed28607_25 e c
example : tests check_ad368ed28607_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第十五条（节选）　实行市场化运作的商事调解组织、律师调解中心、律师调解工作室等，征得当事人书面同意后，可以收取合理费用，
可选办理方式
-/
def check_2c8d2bc94a76_15 : Rule := ⟨"实行市场化运作的商事调解组织、律师调解中心、律师调解工作室等，征得当事人书面同意后，", none, none, .method, "收取", "合理费用"⟩
theorem rule_2c8d2bc94a76_15 (e : Evidence) (c : Claim) :
    review check_2c8d2bc94a76_15 e c = .supported ↔ supported check_2c8d2bc94a76_15 e c :=
  supported_iff check_2c8d2bc94a76_15 e c
example : tests check_2c8d2bc94a76_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第五条（节选）　村民委员会、居民委员会协助镇人民政府、街道办事处开展经营性自建房使用安全巡查工作，劝阻并及时报告危害经营性自建房使用安全的行为，可以根据实际需要建立经营性自建房使用安全管理队伍。
可选组织及规划
-/
def check_e9b4d559a1b3_5 : Rule := ⟨"村民委员会、居民委员会协助镇人民政府、街道办事处开展经营性自建房使用安全巡查工作，劝阻并及时报告危害经营性自建房使用安全的行为，", none, some "根据实际需要", .organization, "建立", "经营性自建房使用安全管理队伍"⟩
theorem rule_e9b4d559a1b3_5 (e : Evidence) (c : Claim) :
    review check_e9b4d559a1b3_5 e c = .supported ↔ supported check_e9b4d559a1b3_5 e c :=
  supported_iff check_e9b4d559a1b3_5 e c
example : tests check_e9b4d559a1b3_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
