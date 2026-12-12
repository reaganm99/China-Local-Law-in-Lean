import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第六十条（节选）　进城落户的农民可以依法自愿有偿退出宅基地，鼓励农村集体经济组织及其成员依法利用闲置宅基地和闲置住宅。
许可条件与完整事项
-/
def check_e980e999d395_60 : Rule := ⟨.may, none, some "进城落户的农民", .none, "依法自愿有偿退出宅基地，鼓励农村集体经济组织及其成员依法利用闲置宅基地和闲置住宅"⟩
theorem rule_e980e999d395_60 (e : Evidence) :
    review check_e980e999d395_60 e = .allowed ↔ established check_e980e999d395_60 e :=
  established_iff check_e980e999d395_60 e
example : tests check_e980e999d395_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第六条（节选）　乡镇人民代表大会有权罢免本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长。
行使条件与完整事项
-/
def check_520d7301fdcd_6 : Rule := ⟨.right, none, some "乡镇人民代表大会", .none, "罢免本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长"⟩
theorem rule_520d7301fdcd_6 (e : Evidence) :
    review check_520d7301fdcd_6 e = .entitled ↔ established check_520d7301fdcd_6 e :=
  established_iff check_520d7301fdcd_6 e
example : tests check_520d7301fdcd_6 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第十三条（节选）　乡镇人民代表大会会议期间，代表有权依法提出议案、质询案、罢免案，提出本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的人选；
行使条件与完整事项
-/
def check_520d7301fdcd_13 : Rule := ⟨.right, some "乡镇人民代表大会会议期间", some "代表", .none, "依法提出议案、质询案、罢免案，提出本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的人选"⟩
theorem rule_520d7301fdcd_13 (e : Evidence) :
    review check_520d7301fdcd_13 e = .entitled ↔ established check_520d7301fdcd_13 e :=
  established_iff check_520d7301fdcd_13 e
example : tests check_520d7301fdcd_13 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第二十四条（节选）　专门委员会审议议案、讨论问题时，可以通知省人民政府有关部门、省监察委员会、省高级人民法院、省人民检察院有关负责人到会听取意见，回答询问。
许可条件与完整事项
-/
def check_d82efa15a255_24 : Rule := ⟨.may, some "专门委员会审议议案、讨论问题时", none, .none, "通知省人民政府有关部门、省监察委员会、省高级人民法院、省人民检察院有关负责人到会听取意见，回答询问"⟩
theorem rule_d82efa15a255_24 (e : Evidence) :
    review check_d82efa15a255_24 e = .allowed ↔ established check_d82efa15a255_24 e :=
  established_iff check_d82efa15a255_24 e
example : tests check_d82efa15a255_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第三十二条（节选）　专门委员会根据工作需要，可以制定本委员会工作规则。
许可条件与完整事项
-/
def check_d82efa15a255_32 : Rule := ⟨.may, some "专门委员会根据工作需要", none, .none, "制定本委员会工作规则"⟩
theorem rule_d82efa15a255_32 (e : Evidence) :
    review check_d82efa15a255_32 e = .allowed ↔ established check_d82efa15a255_32 e :=
  established_iff check_d82efa15a255_32 e
example : tests check_d82efa15a255_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第十一条（节选）　省和设区的市、自治州的人民代表大会及其常务委员会可以根据区域、流域协调发展的需要，建立协同立法工作机制，协同制定地方性法规、法规性决定，在有关区域、流域内实施。
许可条件与依据
-/
def check_52bf21deac90_11 : Rule := ⟨.may, none, some "省和设区的市、自治州的人民代表大会及其常务委员会", .basis "根据区域、流域协调发展的需要", "建立协同立法工作机制，协同制定地方性法规、法规性决定，在有关区域、流域内实施"⟩
theorem rule_52bf21deac90_11 (e : Evidence) :
    review check_52bf21deac90_11 e = .allowed ↔ established check_52bf21deac90_11 e :=
  established_iff check_52bf21deac90_11 e
example : tests check_52bf21deac90_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第二十二条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_52bf21deac90_22 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_52bf21deac90_22 (e : Evidence) :
    review check_52bf21deac90_22 e = .allowed ↔ established check_52bf21deac90_22 e :=
  established_iff check_52bf21deac90_22 e
example : tests check_52bf21deac90_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第三十九条（节选）　有关专门委员会审议法规案时，可以邀请其他专门委员会的成员、人民代表大会代表列席会议，发表意见。
许可条件与完整事项
-/
def check_52bf21deac90_39 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员、人民代表大会代表列席会议，发表意见"⟩
theorem rule_52bf21deac90_39 (e : Evidence) :
    review check_52bf21deac90_39 e = .allowed ↔ established check_52bf21deac90_39 e :=
  established_iff check_52bf21deac90_39 e
example : tests check_52bf21deac90_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第六十六条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院、专门委员会以及设区的市、自治州的人民代表大会常务委员会可以向常务委员会提出法规解释要求。
许可条件与完整事项
-/
def check_52bf21deac90_66 : Rule := ⟨.may, none, some "省人民政府、省监察委员会、省高级人民法院、省人民检察院、专门委员会以及设区的市、自治州的人民代表大会常务委员会", .none, "向常务委员会提出法规解释要求"⟩
theorem rule_52bf21deac90_66 (e : Evidence) :
    review check_52bf21deac90_66 e = .allowed ↔ established check_52bf21deac90_66 e :=
  established_iff check_52bf21deac90_66 e
example : tests check_52bf21deac90_66 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第二十一条（节选）　主任会议根据工作需要，可以委托常委会的工作机构拟定议案草案，并向常委会会议作说明。
许可条件与完整事项
-/
def check_38997af1f283_21 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常委会的工作机构拟定议案草案，并向常委会会议作说明"⟩
theorem rule_38997af1f283_21 (e : Evidence) :
    review check_38997af1f283_21 e = .allowed ↔ established check_38997af1f283_21 e :=
  established_iff check_38997af1f283_21 e
example : tests check_38997af1f283_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第二十四条（节选）　联组会议可以听取和审议专门委员会对议案审议意见的汇报以及提案单位负责人对议案的补充说明。
许可条件与完整事项
-/
def check_38997af1f283_24 : Rule := ⟨.may, none, some "联组会议", .none, "听取和审议专门委员会对议案审议意见的汇报以及提案单位负责人对议案的补充说明"⟩
theorem rule_38997af1f283_24 (e : Evidence) :
    review check_38997af1f283_24 e = .allowed ↔ established check_38997af1f283_24 e :=
  established_iff check_38997af1f283_24 e
example : tests check_38997af1f283_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第二十二条（节选）　大会全体会议可以通过网络、电视、广播等媒体进行公开报道。
许可条件与完整事项
-/
def check_84590a6880d3_22 : Rule := ⟨.may, none, some "大会全体会议", .none, "通过网络、电视、广播等媒体进行公开报道"⟩
theorem rule_84590a6880d3_22 (e : Evidence) :
    review check_84590a6880d3_22 e = .allowed ↔ established check_84590a6880d3_22 e :=
  established_iff check_84590a6880d3_22 e
example : tests check_84590a6880d3_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第四十二条（节选）　省人民代表大会会议可以依法罢免省人民政府其他组成人员。
许可条件与完整事项
-/
def check_84590a6880d3_42 : Rule := ⟨.may, none, some "省人民代表大会会议", .none, "依法罢免省人民政府其他组成人员"⟩
theorem rule_84590a6880d3_42 (e : Evidence) :
    review check_84590a6880d3_42 e = .allowed ↔ established check_84590a6880d3_42 e :=
  established_iff check_84590a6880d3_42 e
example : tests check_84590a6880d3_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第十三条（节选）　职工二百人以上的企业工会可以设置专职工会主席。
许可条件与完整事项
-/
def check_a5e0560f81e7_13 : Rule := ⟨.may, none, some "职工二百人以上的企业工会", .none, "设置专职工会主席"⟩
theorem rule_a5e0560f81e7_13 (e : Evidence) :
    review check_a5e0560f81e7_13 e = .allowed ↔ established check_a5e0560f81e7_13 e :=
  established_iff check_a5e0560f81e7_13 e
example : tests check_a5e0560f81e7_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第五十七条（节选）　县级以上人民代表大会常务委员会可以采取听取和审议工作报告、执法检查、专题询问、代表视察等方式，对优化营商环境工作进行监督。
许可条件与方式
-/
def check_fccf89162cd6_57 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", .method "采取听取和审议工作报告、执法检查、专题询问、代表视察等方式", "对优化营商环境工作进行监督"⟩
theorem rule_fccf89162cd6_57 (e : Evidence) :
    review check_fccf89162cd6_57 e = .allowed ↔ established check_fccf89162cd6_57 e :=
  established_iff check_fccf89162cd6_57 e
example : tests check_fccf89162cd6_57 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第十二条（节选）　内部审计机构履行内部审计职责时，有权要求被审计对象提供与审计事项相关的财务、会计、业务、管理等资料（含电子数据，下同）；
行使条件与完整事项
-/
def check_2db6416b9e89_12 : Rule := ⟨.right, some "内部审计机构履行内部审计职责时", none, .none, "要求被审计对象提供与审计事项相关的财务、会计、业务、管理等资料（含电子数据，下同）"⟩
theorem rule_2db6416b9e89_12 (e : Evidence) :
    review check_2db6416b9e89_12 e = .entitled ↔ established check_2db6416b9e89_12 e :=
  established_iff check_2db6416b9e89_12 e
example : tests check_2db6416b9e89_12 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第三十五条（节选）　审计机关可以采取日常监督、结合审计项目监督、专项检查等方式，对单位内部审计项目质量、社会审计机构出具的相关审计报告质量以及内部审计查出问题整改情况等进行监督检查。
许可条件与方式
-/
def check_2db6416b9e89_35 : Rule := ⟨.may, none, some "审计机关", .method "采取日常监督、结合审计项目监督、专项检查等方式", "对单位内部审计项目质量、社会审计机构出具的相关审计报告质量以及内部审计查出问题整改情况等进行监督检查"⟩
theorem rule_2db6416b9e89_35 (e : Evidence) :
    review check_2db6416b9e89_35 e = .allowed ↔ established check_2db6416b9e89_35 e :=
  established_iff check_2db6416b9e89_35 e
example : tests check_2db6416b9e89_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第十六条（节选）　村集体经济组织不健全的，可以由村民委员会代行管理权；
许可条件与完整事项
-/
def check_bf2ee9bb75b2_16 : Rule := ⟨.may, some "村集体经济组织不健全的", none, .none, "由村民委员会代行管理权"⟩
theorem rule_bf2ee9bb75b2_16 (e : Evidence) :
    review check_bf2ee9bb75b2_16 e = .allowed ↔ established check_bf2ee9bb75b2_16 e :=
  established_iff check_bf2ee9bb75b2_16 e
example : tests check_bf2ee9bb75b2_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第六条（节选）　华侨在本省定居的，可以依法成立社会团体，并依照法律法规和章程开展活动。
许可条件与完整事项
-/
def check_e4b29cf23f13_6 : Rule := ⟨.may, some "华侨在本省定居的", none, .none, "依法成立社会团体，并依照法律法规和章程开展活动"⟩
theorem rule_e4b29cf23f13_6 (e : Evidence) :
    review check_e4b29cf23f13_6 e = .allowed ↔ established check_e4b29cf23f13_6 e :=
  established_iff check_e4b29cf23f13_6 e
example : tests check_e4b29cf23f13_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第二十条（节选）　华侨为慈善事业捐赠资金、物资的，有权了解捐赠资金、物资的使用和管理情况，提出意见和建议；
行使条件与完整事项
-/
def check_e4b29cf23f13_20 : Rule := ⟨.right, some "华侨为慈善事业捐赠资金、物资的", none, .none, "了解捐赠资金、物资的使用和管理情况，提出意见和建议"⟩
theorem rule_e4b29cf23f13_20 (e : Evidence) :
    review check_e4b29cf23f13_20 e = .entitled ↔ established check_e4b29cf23f13_20 e :=
  established_iff check_e4b29cf23f13_20 e
example : tests check_e4b29cf23f13_20 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第二十一条（节选）　根据工作需要，可以对规范性文件进行联合审查。
许可条件与完整事项
-/
def check_062169a98956_21 : Rule := ⟨.may, some "根据工作需要", none, .none, "对规范性文件进行联合审查"⟩
theorem rule_062169a98956_21 (e : Evidence) :
    review check_062169a98956_21 e = .allowed ↔ established check_062169a98956_21 e :=
  established_iff check_062169a98956_21 e
example : tests check_062169a98956_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第三十三条（节选）　市、县人民政府可以在上述限额内，根据本地人均耕地情况确定本行政区域内农民住宅占地标准。
许可条件与完整事项
-/
def check_4631bcea6ac5_33 : Rule := ⟨.may, none, some "市、县人民政府", .none, "在上述限额内，根据本地人均耕地情况确定本行政区域内农民住宅占地标准"⟩
theorem rule_4631bcea6ac5_33 (e : Evidence) :
    review check_4631bcea6ac5_33 e = .allowed ↔ established check_4631bcea6ac5_33 e :=
  established_iff check_4631bcea6ac5_33 e
example : tests check_4631bcea6ac5_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第三十九条（节选）　县级以上人民政府可以根据土壤环境保护的实际，在农产品产地外围划出一定范围的隔离带，采取植树造林、湿地修复等生态保护措施，预防和控制土壤污染。
许可条件与依据
-/
def check_b306c911ce54_39 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据土壤环境保护的实际", "在农产品产地外围划出一定范围的隔离带，采取植树造林、湿地修复等生态保护措施，预防和控制土壤污染"⟩
theorem rule_b306c911ce54_39 (e : Evidence) :
    review check_b306c911ce54_39 e = .allowed ↔ established check_b306c911ce54_39 e :=
  established_iff check_b306c911ce54_39 e
example : tests check_b306c911ce54_39 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第六条（节选）　社区、居民委员会可以组织居民制订维护市容环境卫生的公约，鼓励居民积极参加市容环境卫生治理工作，创建整洁、优美、文明的社区。
许可条件与完整事项
-/
def check_9cd7a1ce2d4c_6 : Rule := ⟨.may, none, some "社区、居民委员会", .none, "组织居民制订维护市容环境卫生的公约，鼓励居民积极参加市容环境卫生治理工作，创建整洁、优美、文明的社区"⟩
theorem rule_9cd7a1ce2d4c_6 (e : Evidence) :
    review check_9cd7a1ce2d4c_6 e = .allowed ↔ established check_9cd7a1ce2d4c_6 e :=
  established_iff check_9cd7a1ce2d4c_6 e
example : tests check_9cd7a1ce2d4c_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第四十三条（节选）　县级以上人民政府有关部门可以设立学校安全事故人民调解委员会，依法调解学校安全事故纠纷。
许可条件与完整事项
-/
def check_baff3bd55a11_43 : Rule := ⟨.may, none, some "县级以上人民政府有关部门", .none, "设立学校安全事故人民调解委员会，依法调解学校安全事故纠纷"⟩
theorem rule_baff3bd55a11_43 (e : Evidence) :
    review check_baff3bd55a11_43 e = .allowed ↔ established check_baff3bd55a11_43 e :=
  established_iff check_baff3bd55a11_43 e
example : tests check_baff3bd55a11_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第三十七条（节选）　宗教教职人员可以按照当地有关规定，享受基本公共服务和便利。
许可条件与依据
-/
def check_eb60720ae008_37 : Rule := ⟨.may, none, some "宗教教职人员", .basis "按照当地有关规定", "享受基本公共服务和便利"⟩
theorem rule_eb60720ae008_37 (e : Evidence) :
    review check_eb60720ae008_37 e = .allowed ↔ established check_eb60720ae008_37 e :=
  established_iff check_eb60720ae008_37 e
example : tests check_eb60720ae008_37 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第十五条（节选）　乡、民族乡、镇的人民代表大会代表根据实际需要，可以组成代表团。
许可条件与完整事项
-/
def check_8ce4bcdbcd26_15 : Rule := ⟨.may, some "乡、民族乡、镇的人民代表大会代表根据实际需要", none, .none, "组成代表团"⟩
theorem rule_8ce4bcdbcd26_15 (e : Evidence) :
    review check_8ce4bcdbcd26_15 e = .allowed ↔ established check_8ce4bcdbcd26_15 e :=
  established_iff check_8ce4bcdbcd26_15 e
example : tests check_8ce4bcdbcd26_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第十七条（节选）　专门委员会审议代表提出的议案时，可以邀请提出议案的代表列席会议，发表意见。
许可条件与完整事项
-/
def check_8ce4bcdbcd26_17 : Rule := ⟨.may, some "专门委员会审议代表提出的议案时", none, .none, "邀请提出议案的代表列席会议，发表意见"⟩
theorem rule_8ce4bcdbcd26_17 (e : Evidence) :
    review check_8ce4bcdbcd26_17 e = .allowed ↔ established check_8ce4bcdbcd26_17 e :=
  established_iff check_8ce4bcdbcd26_17 e
example : tests check_8ce4bcdbcd26_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第五十二条（节选）　常务委员会举行会议时，可以邀请上一级和本级人民代表大会代表、下一级常务委员会负责人列席，参与讨论，提出意见。
许可条件与完整事项
-/
def check_7398f4c8ec8c_52 : Rule := ⟨.may, some "常务委员会举行会议时", none, .none, "邀请上一级和本级人民代表大会代表、下一级常务委员会负责人列席，参与讨论，提出意见"⟩
theorem rule_7398f4c8ec8c_52 (e : Evidence) :
    review check_7398f4c8ec8c_52 e = .allowed ↔ established check_7398f4c8ec8c_52 e :=
  established_iff check_7398f4c8ec8c_52 e
example : tests check_7398f4c8ec8c_52 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第十三条（节选）　县级以上地方总工会可以为基层工会选派、聘用社会化工会工作者等工作人员。
许可条件与完整事项
-/
def check_6d2ca807370c_13 : Rule := ⟨.may, none, some "县级以上地方总工会", .none, "为基层工会选派、聘用社会化工会工作者等工作人员"⟩
theorem rule_6d2ca807370c_13 (e : Evidence) :
    review check_6d2ca807370c_13 e = .allowed ↔ established check_6d2ca807370c_13 e :=
  established_iff check_6d2ca807370c_13 e
example : tests check_6d2ca807370c_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第二十七条（节选）　工会可以依照有关法律法规提出工伤认定申请。
许可条件与完整事项
-/
def check_6d2ca807370c_27 : Rule := ⟨.may, none, some "工会", .none, "依照有关法律法规提出工伤认定申请"⟩
theorem rule_6d2ca807370c_27 (e : Evidence) :
    review check_6d2ca807370c_27 e = .allowed ↔ established check_6d2ca807370c_27 e :=
  established_iff check_6d2ca807370c_27 e
example : tests check_6d2ca807370c_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第三十三条（节选）　工会可以通过建设服务站点、购买社会服务、开展志愿活动等为职工提供普惠性服务。
许可条件与完整事项
-/
def check_6d2ca807370c_33 : Rule := ⟨.may, none, some "工会", .none, "通过建设服务站点、购买社会服务、开展志愿活动等为职工提供普惠性服务"⟩
theorem rule_6d2ca807370c_33 (e : Evidence) :
    review check_6d2ca807370c_33 e = .allowed ↔ established check_6d2ca807370c_33 e :=
  established_iff check_6d2ca807370c_33 e
example : tests check_6d2ca807370c_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第三十九条（节选）　教育行政部门可以根据实际情况，鼓励中小学校参加学校责任保险。
许可条件与依据
-/
def check_e363feb4d1f9_39 : Rule := ⟨.may, none, some "教育行政部门", .basis "根据实际情况", "鼓励中小学校参加学校责任保险"⟩
theorem rule_e363feb4d1f9_39 (e : Evidence) :
    review check_e363feb4d1f9_39 e = .allowed ↔ established check_e363feb4d1f9_39 e :=
  established_iff check_e363feb4d1f9_39 e
example : tests check_e363feb4d1f9_39 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第十四条（节选）　省烟草公司可以根据市场、效益和消费者消费习惯，制定卷烟、雪茄烟的省内计划。
许可条件与完整事项
-/
def check_2ebef7767791_14 : Rule := ⟨.may, none, some "省烟草公司", .none, "根据市场、效益和消费者消费习惯，制定卷烟、雪茄烟的省内计划"⟩
theorem rule_2ebef7767791_14 (e : Evidence) :
    review check_2ebef7767791_14 e = .allowed ↔ established check_2ebef7767791_14 e :=
  established_iff check_2ebef7767791_14 e
example : tests check_2ebef7767791_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第九条（节选）　用人单位尚未建立工会的，可以由上级工会在该用人单位聘请职工担任工会劳动法律监督员，承担所在单位工会劳动法律监督工作。
许可条件与完整事项
-/
def check_72726385ed4a_9 : Rule := ⟨.may, some "用人单位尚未建立工会的", none, .none, "由上级工会在该用人单位聘请职工担任工会劳动法律监督员，承担所在单位工会劳动法律监督工作"⟩
theorem rule_72726385ed4a_9 (e : Evidence) :
    review check_72726385ed4a_9 e = .allowed ↔ established check_72726385ed4a_9 e :=
  established_iff check_72726385ed4a_9 e
example : tests check_72726385ed4a_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第十条（节选）　工会根据工作需要，可以聘请人大代表、政协委员、专家学者、社会人士等担任特邀工会劳动法律监督员。
许可条件与完整事项
-/
def check_72726385ed4a_10 : Rule := ⟨.may, some "工会根据工作需要", none, .none, "聘请人大代表、政协委员、专家学者、社会人士等担任特邀工会劳动法律监督员"⟩
theorem rule_72726385ed4a_10 (e : Evidence) :
    review check_72726385ed4a_10 e = .allowed ↔ established check_72726385ed4a_10 e :=
  established_iff check_72726385ed4a_10 e
example : tests check_72726385ed4a_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第三十三条（节选）　工程造价管理机构可以接受发包承包双方委托，进行建设工程造价纠纷的调解。
许可条件与完整事项
-/
def check_6f4ef5f0be3e_33 : Rule := ⟨.may, none, some "工程造价管理机构", .none, "接受发包承包双方委托，进行建设工程造价纠纷的调解"⟩
theorem rule_6f4ef5f0be3e_33 (e : Evidence) :
    review check_6f4ef5f0be3e_33 e = .allowed ↔ established check_6f4ef5f0be3e_33 e :=
  established_iff check_6f4ef5f0be3e_33 e
example : tests check_6f4ef5f0be3e_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第三十条（节选）　开发区可以按照市场化原则设立科技创新发展基金、产业投资基金、创业投资基金，建立基金规模动态补充机制。
许可条件与完整事项
-/
def check_6bc1d3a5fdd7_30 : Rule := ⟨.may, none, some "开发区", .none, "按照市场化原则设立科技创新发展基金、产业投资基金、创业投资基金，建立基金规模动态补充机制"⟩
theorem rule_6bc1d3a5fdd7_30 (e : Evidence) :
    review check_6bc1d3a5fdd7_30 e = .allowed ↔ established check_6bc1d3a5fdd7_30 e :=
  established_iff check_6bc1d3a5fdd7_30 e
example : tests check_6bc1d3a5fdd7_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第十八条（节选）　国家机关、企业事业单位、人民团体、基层群众性自治组织可以结合工作特点，发挥自身优势，组织本单位职工、社区居民开展志愿服务活动；
许可条件与依据
-/
def check_2ea001829bc1_18 : Rule := ⟨.may, none, some "国家机关、企业事业单位、人民团体、基层群众性自治组织", .basis "结合工作特点", "发挥自身优势，组织本单位职工、社区居民开展志愿服务活动"⟩
theorem rule_2ea001829bc1_18 (e : Evidence) :
    review check_2ea001829bc1_18 e = .allowed ↔ established check_2ea001829bc1_18 e :=
  established_iff check_2ea001829bc1_18 e
example : tests check_2ea001829bc1_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第三十二条（节选）　县级以上人民政府及其有关部门、群团组织可以通过政府购买公共服务等方式支持开展志愿服务，并依照有关规定将相关情况向社会公开。
许可条件与完整事项
-/
def check_2ea001829bc1_32 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门、群团组织", .none, "通过政府购买公共服务等方式支持开展志愿服务，并依照有关规定将相关情况向社会公开"⟩
theorem rule_2ea001829bc1_32 (e : Evidence) :
    review check_2ea001829bc1_32 e = .allowed ↔ established check_2ea001829bc1_32 e :=
  established_iff check_2ea001829bc1_32 e
example : tests check_2ea001829bc1_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第三十五条（节选）　县级以上人民政府可以采取购买服务等方式，加大对慈善组织的扶持力度；
许可条件与方式
-/
def check_43035e93b678_35 : Rule := ⟨.may, none, some "县级以上人民政府", .method "采取购买服务等方式", "加大对慈善组织的扶持力度"⟩
theorem rule_43035e93b678_35 (e : Evidence) :
    review check_43035e93b678_35 e = .allowed ↔ established check_43035e93b678_35 e :=
  established_iff check_43035e93b678_35 e
example : tests check_43035e93b678_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文节选
第五条（节选）　出现干燥、高温、大风等高火险天气时，县级以上人民政府可以确定森林防火戒严期和戒严区，发布戒严令。
许可条件与完整事项
-/
def check_92b41408f060_5 : Rule := ⟨.may, some "出现干燥、高温、大风等高火险天气时", some "县级以上人民政府", .none, "确定森林防火戒严期和戒严区，发布戒严令"⟩
theorem rule_92b41408f060_5 (e : Evidence) :
    review check_92b41408f060_5 e = .allowed ↔ established check_92b41408f060_5 e :=
  established_iff check_92b41408f060_5 e
example : tests check_92b41408f060_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第五十八条（节选）　水环境质量因严重干旱等不可抗力达不到功能区水质要求时，县级以上人民政府可以根据水污染物排放情况，要求排污者采取限制生产、停止生产等措施，减少水污染物排放，保障功能区的水环境质量达标。
许可条件与依据
-/
def check_11584eabb1f8_58 : Rule := ⟨.may, some "水环境质量因严重干旱等不可抗力达不到功能区水质要求时", some "县级以上人民政府", .basis "根据水污染物排放情况", "要求排污者采取限制生产、停止生产等措施，减少水污染物排放，保障功能区的水环境质量达标"⟩
theorem rule_11584eabb1f8_58 (e : Evidence) :
    review check_11584eabb1f8_58 e = .allowed ↔ established check_11584eabb1f8_58 e :=
  established_iff check_11584eabb1f8_58 e
example : tests check_11584eabb1f8_58 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第十四条（节选）　流动人口符合居住地规定条件的，可以申请政府提供的公共租赁住房，购买商品住房。
许可条件与完整事项
-/
def check_176346ce7c47_14 : Rule := ⟨.may, some "流动人口符合居住地规定条件的", none, .none, "申请政府提供的公共租赁住房，购买商品住房"⟩
theorem rule_176346ce7c47_14 (e : Evidence) :
    review check_176346ce7c47_14 e = .allowed ↔ established check_176346ce7c47_14 e :=
  established_iff check_176346ce7c47_14 e
example : tests check_176346ce7c47_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第五十一条（节选）　任何单位和个人有权对清江流域水生态环境保护工作提出意见和建议，对污染水生态环境的行为进行投诉、举报。
行使条件与完整事项
-/
def check_c29499afb362_51 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对清江流域水生态环境保护工作提出意见和建议，对污染水生态环境的行为进行投诉、举报"⟩
theorem rule_c29499afb362_51 (e : Evidence) :
    review check_c29499afb362_51 e = .entitled ↔ established check_c29499afb362_51 e :=
  established_iff check_c29499afb362_51 e
example : tests check_c29499afb362_51 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第十九条（节选）　相关设区的市和县（市、区）人民政府可以按照磷石膏综合利用产品的运输距离，根据实际情况给予支持和奖励。
许可条件与完整事项
-/
def check_218f6b4eadcd_19 : Rule := ⟨.may, none, some "相关设区的市和县（市、区）人民政府", .none, "按照磷石膏综合利用产品的运输距离，根据实际情况给予支持和奖励"⟩
theorem rule_218f6b4eadcd_19 (e : Evidence) :
    review check_218f6b4eadcd_19 e = .allowed ↔ established check_218f6b4eadcd_19 e :=
  established_iff check_218f6b4eadcd_19 e
example : tests check_218f6b4eadcd_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第二十一条（节选）　信用服务机构、行业协会、其他企业事业单位和组织可以根据与省人民政府发展改革部门签订的协议，共享省信用信息中心归集的公共信用信息；
许可条件与完整事项
-/
def check_6b9207781be9_21 : Rule := ⟨.may, none, some "信用服务机构、行业协会、其他企业事业单位和组织", .none, "根据与省人民政府发展改革部门签订的协议，共享省信用信息中心归集的公共信用信息"⟩
theorem rule_6b9207781be9_21 (e : Evidence) :
    review check_6b9207781be9_21 e = .allowed ↔ established check_6b9207781be9_21 e :=
  established_iff check_6b9207781be9_21 e
example : tests check_6b9207781be9_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第五十条（节选）　县级以上人民政府可以采取保险费补贴等措施，鼓励和支持保险机构开展种子生产保险业务，促进种业发展。
许可条件与方式
-/
def check_359a14a5b043_50 : Rule := ⟨.may, none, some "县级以上人民政府", .method "采取保险费补贴等措施", "鼓励和支持保险机构开展种子生产保险业务，促进种业发展"⟩
theorem rule_359a14a5b043_50 (e : Evidence) :
    review check_359a14a5b043_50 e = .allowed ↔ established check_359a14a5b043_50 e :=
  established_iff check_359a14a5b043_50 e
example : tests check_359a14a5b043_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第三十二条（节选）　科学技术研究开发机构以及其他科学技术组织根据创新工作需要，可以自主设置流动岗位，用于引进与单位不建立人事关系的高层次紧缺人才。
许可条件与完整事项
-/
def check_b5e8166d7f08_32 : Rule := ⟨.may, some "科学技术研究开发机构以及其他科学技术组织根据创新工作需要", none, .none, "自主设置流动岗位，用于引进与单位不建立人事关系的高层次紧缺人才"⟩
theorem rule_b5e8166d7f08_32 (e : Evidence) :
    review check_b5e8166d7f08_32 e = .allowed ↔ established check_b5e8166d7f08_32 e :=
  established_iff check_b5e8166d7f08_32 e
example : tests check_b5e8166d7f08_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第三十四条（节选）　设区的市、自治州人民政府可以依据本地实际情况制定其他扶持政策。
许可条件与完整事项
-/
def check_eae75f59858a_34 : Rule := ⟨.may, none, some "设区的市、自治州人民政府", .none, "依据本地实际情况制定其他扶持政策"⟩
theorem rule_eae75f59858a_34 (e : Evidence) :
    review check_eae75f59858a_34 e = .allowed ↔ established check_eae75f59858a_34 e :=
  established_iff check_eae75f59858a_34 e
example : tests check_eae75f59858a_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第二十二条（节选）　老年教育机构可以根据办学成本、当地经济发展状况等，按照有关规定收取费用。
许可条件与完整事项
-/
def check_f8543bf344ec_22 : Rule := ⟨.may, none, some "老年教育机构", .none, "根据办学成本、当地经济发展状况等，按照有关规定收取费用"⟩
theorem rule_f8543bf344ec_22 (e : Evidence) :
    review check_f8543bf344ec_22 e = .allowed ↔ established check_f8543bf344ec_22 e :=
  established_iff check_f8543bf344ec_22 e
example : tests check_f8543bf344ec_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第二十七条（节选）　各级人民政府可以通过政府购买服务、项目合作等方式，支持社会力量举办老年教育机构、提供老年教育服务，发展老年教育事业。
许可条件与方式
-/
def check_f8543bf344ec_27 : Rule := ⟨.may, none, some "各级人民政府", .method "通过政府购买服务、项目合作等方式", "支持社会力量举办老年教育机构、提供老年教育服务，发展老年教育事业"⟩
theorem rule_f8543bf344ec_27 (e : Evidence) :
    review check_f8543bf344ec_27 e = .allowed ↔ established check_f8543bf344ec_27 e :=
  established_iff check_f8543bf344ec_27 e
example : tests check_f8543bf344ec_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第二十条（节选）　用人单位和职工一方产生协商代表时，可以各自确定候补协商代表一至两名，候补协商代表的产生程序、任期与协商代表相同。
许可条件与完整事项
-/
def check_a22c73038ed0_20 : Rule := ⟨.may, some "用人单位和职工一方产生协商代表时", none, .none, "各自确定候补协商代表一至两名，候补协商代表的产生程序、任期与协商代表相同"⟩
theorem rule_a22c73038ed0_20 (e : Evidence) :
    review check_a22c73038ed0_20 e = .allowed ↔ established check_a22c73038ed0_20 e :=
  established_iff check_a22c73038ed0_20 e
example : tests check_a22c73038ed0_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第二十六条（节选）　尚未建立行业工会的，可以由行业所在区域内工会向用人单位代表组织提出集体协商的要求。
许可条件与完整事项
-/
def check_a22c73038ed0_26 : Rule := ⟨.may, some "尚未建立行业工会的", none, .none, "由行业所在区域内工会向用人单位代表组织提出集体协商的要求"⟩
theorem rule_a22c73038ed0_26 (e : Evidence) :
    review check_a22c73038ed0_26 e = .allowed ↔ established check_a22c73038ed0_26 e :=
  established_iff check_a22c73038ed0_26 e
example : tests check_a22c73038ed0_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
