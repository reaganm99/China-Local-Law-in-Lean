import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第十一条（节选）　片区管理机构应当与驻区工作机构建立联动互通机制，
与字限定与同案行为核对
-/
def check_42a3bf1a96dd_11 : Rule :=
  ⟨"片区管理机构", false, .withParty, "驻区工作机构", "建立", "联动互通机制"⟩
theorem rule_42a3bf1a96dd_11 (e : Evidence) :
    review check_42a3bf1a96dd_11 e = .matched ↔ confirmed check_42a3bf1a96dd_11 e :=
  matched_iff check_42a3bf1a96dd_11 e
example : tests check_42a3bf1a96dd_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第七十一条（节选）　县级以上人民政府及其财政、审计部门应当对乡村振兴资金管理、使用和绩效等情况进行监督检查，
对字限定与同案行为核对
-/
def check_e980e999d395_71 : Rule :=
  ⟨"县级以上人民政府及其财政、审计部门", false, .regarding, "乡村振兴资金管理、使用和绩效等情况", "进行", "监督检查"⟩
theorem rule_e980e999d395_71 (e : Evidence) :
    review check_e980e999d395_71 e = .matched ↔ confirmed check_e980e999d395_71 e :=
  matched_iff check_e980e999d395_71 e
example : tests check_e980e999d395_71 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第五十六条（节选）　常务委员会对报请批准的地方性法规，应当对其合法性进行审查，
对字限定与同案行为核对
-/
def check_52bf21deac90_56 : Rule :=
  ⟨"常务委员会对报请批准的地方性法规，", false, .regarding, "其合法性", "进行", "审查"⟩
theorem rule_52bf21deac90_56 (e : Evidence) :
    review check_52bf21deac90_56 e = .matched ↔ confirmed check_52bf21deac90_56 e :=
  matched_iff check_52bf21deac90_56 e
example : tests check_52bf21deac90_56 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第二十四条（节选）　评估结果可以向社会公布，
向字限定与同案行为核对
-/
def check_48e33b1633c8_24 : Rule :=
  ⟨"评估结果", true, .toward, "社会", "公布", ""⟩
theorem rule_48e33b1633c8_24 (e : Evidence) :
    review check_48e33b1633c8_24 e = .matched ↔ confirmed check_48e33b1633c8_24 e :=
  matched_iff check_48e33b1633c8_24 e
example : tests check_48e33b1633c8_24 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第四条（节选）　公共图书馆是社会主义现代公共文化服务体系的重要组成部分，应当将推动、引导、服务全民阅读作为重要任务。
将字限定与同案行为核对
-/
def check_50741d75a530_4 : Rule :=
  ⟨"公共图书馆是社会主义现代公共文化服务体系的重要组成部分，", false, .object, "推动、引导、服务全民阅读", "作为", "重要任务"⟩
theorem rule_50741d75a530_4 (e : Evidence) :
    review check_50741d75a530_4 e = .matched ↔ confirmed check_50741d75a530_4 e :=
  matched_iff check_50741d75a530_4 e
example : tests check_50741d75a530_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第二十七条（节选）　广播、电视、报刊、网络等新闻媒体应当对重点公共文化产品创作生产和重大公共文化活动品牌进行策划报道、动态跟踪、专题访谈和热点评论，
对字限定与同案行为核对
-/
def check_944564c8d6fe_27 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体", false, .regarding, "重点公共文化产品创作生产和重大公共文化活动品牌", "进行", "策划报道、动态跟踪、专题访谈和热点评论"⟩
theorem rule_944564c8d6fe_27 (e : Evidence) :
    review check_944564c8d6fe_27 e = .matched ↔ confirmed check_944564c8d6fe_27 e :=
  matched_iff check_944564c8d6fe_27 e
example : tests check_944564c8d6fe_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第二十三条（节选）　农机监理机构应当对符合国家规定的驾驶许可条件的申请人进行考试。
对字限定与同案行为核对
-/
def check_8b7b746f2e6a_23 : Rule :=
  ⟨"农机监理机构", false, .regarding, "符合国家规定的驾驶许可条件的申请人", "进行", "考试"⟩
theorem rule_8b7b746f2e6a_23 (e : Evidence) :
    review check_8b7b746f2e6a_23 e = .matched ↔ confirmed check_8b7b746f2e6a_23 e :=
  matched_iff check_8b7b746f2e6a_23 e
example : tests check_8b7b746f2e6a_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第十四条（节选）　以招标、拍卖、公开协商等方式发包的，发包方应当对承包申请人的资信情况和经营能力进行审查，
对字限定与同案行为核对
-/
def check_5f82e110aae9_14 : Rule :=
  ⟨"以招标、拍卖、公开协商等方式发包的，发包方", false, .regarding, "承包申请人的资信情况和经营能力", "进行", "审查"⟩
theorem rule_5f82e110aae9_14 (e : Evidence) :
    review check_5f82e110aae9_14 e = .matched ↔ confirmed check_5f82e110aae9_14 e :=
  matched_iff check_5f82e110aae9_14 e
example : tests check_5f82e110aae9_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第十六条（节选）　发包方应当与承包方签订书面承包合同。
与字限定与同案行为核对
-/
def check_5f82e110aae9_16 : Rule :=
  ⟨"发包方", false, .withParty, "承包方", "签订", "书面承包合同"⟩
theorem rule_5f82e110aae9_16 (e : Evidence) :
    review check_5f82e110aae9_16 e = .matched ↔ confirmed check_5f82e110aae9_16 e :=
  matched_iff check_5f82e110aae9_16 e
example : tests check_5f82e110aae9_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第四条（节选）　农村扶贫工作应当将国务院和省人民政府确定的重点区域列为扶贫重点范围。
将字限定与同案行为核对
-/
def check_26c40f5c1c83_4 : Rule :=
  ⟨"农村扶贫工作", false, .object, "国务院和省人民政府确定的重点区域", "列为", "扶贫重点范围"⟩
theorem rule_26c40f5c1c83_4 (e : Evidence) :
    review check_26c40f5c1c83_4 e = .matched ↔ confirmed check_26c40f5c1c83_4 e :=
  matched_iff check_26c40f5c1c83_4 e
example : tests check_26c40f5c1c83_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第四十三条（节选）　县级人民代表大会常务委员会应当对乡镇人民代表大会备案审查工作进行指导，
对字限定与同案行为核对
-/
def check_062169a98956_43 : Rule :=
  ⟨"县级人民代表大会常务委员会", false, .regarding, "乡镇人民代表大会备案审查工作", "进行", "指导"⟩
theorem rule_062169a98956_43 (e : Evidence) :
    review check_062169a98956_43 e = .matched ↔ confirmed check_062169a98956_43 e :=
  matched_iff check_062169a98956_43 e
example : tests check_062169a98956_43 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第十三条（节选）　县以上人民政府应当将土地利用年度计划执行情况列为国民经济和社会发展计划执行情况的内容，
将字限定与同案行为核对
-/
def check_4631bcea6ac5_13 : Rule :=
  ⟨"县以上人民政府", false, .object, "土地利用年度计划执行情况", "列为", "国民经济和社会发展计划执行情况的内容"⟩
theorem rule_4631bcea6ac5_13 (e : Evidence) :
    review check_4631bcea6ac5_13 e = .matched ↔ confirmed check_4631bcea6ac5_13 e :=
  matched_iff check_4631bcea6ac5_13 e
example : tests check_4631bcea6ac5_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第三十二条（节选）　已确认权属的房地产发生转让（买卖、赠与、交换、继承）、析产和合并或者由企业投资入股、联营、兼并等变更及现状变更时，应当向市、县房产管理部门申请房产变更登记，
向字限定与同案行为核对
-/
def check_fda55aeaff0f_32 : Rule :=
  ⟨"已确认权属的房地产发生转让（买卖、赠与、交换、继承）、析产和合并或者由企业投资入股、联营、兼并等变更及现状变更时，", false, .toward, "市、县房产管理部门", "申请", "房产变更登记"⟩
theorem rule_fda55aeaff0f_32 (e : Evidence) :
    review check_fda55aeaff0f_32 e = .matched ↔ confirmed check_fda55aeaff0f_32 e :=
  matched_iff check_fda55aeaff0f_32 e
example : tests check_fda55aeaff0f_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第十二条（节选）　广告经营者、广告发布者应当对广告内容进行审查。
对字限定与同案行为核对
-/
def check_926344260f0c_12 : Rule :=
  ⟨"广告经营者、广告发布者", false, .regarding, "广告内容", "进行", "审查"⟩
theorem rule_926344260f0c_12 (e : Evidence) :
    review check_926344260f0c_12 e = .matched ↔ confirmed check_926344260f0c_12 e :=
  matched_iff check_926344260f0c_12 e
example : tests check_926344260f0c_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第十六条（节选）　各级人民政府处理涉及散居少数民族的特殊问题，应当与散居少数民族的代表人物协商。
与字限定与同案行为核对
-/
def check_862d13e5b518_16 : Rule :=
  ⟨"各级人民政府处理涉及散居少数民族的特殊问题，", false, .withParty, "散居少数民族的代表人物", "协商", ""⟩
theorem rule_862d13e5b518_16 (e : Evidence) :
    review check_862d13e5b518_16 e = .matched ↔ confirmed check_862d13e5b518_16 e :=
  matched_iff check_862d13e5b518_16 e
example : tests check_862d13e5b518_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第十七条（节选）　设置、使用无线电台（站）的单位或者个人应当对无线电台（站）进行定期维护，
对字限定与同案行为核对
-/
def check_f4f7a9a06d81_17 : Rule :=
  ⟨"设置、使用无线电台（站）的单位或者个人", false, .regarding, "无线电台（站）", "进行", "定期维护"⟩
theorem rule_f4f7a9a06d81_17 (e : Evidence) :
    review check_f4f7a9a06d81_17 e = .matched ↔ confirmed check_f4f7a9a06d81_17 e :=
  matched_iff check_f4f7a9a06d81_17 e
example : tests check_f4f7a9a06d81_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第四十九条（节选）　清江流域各级人民政府应当对本行政区域内水体进行排查，
对字限定与同案行为核对
-/
def check_c29499afb362_49 : Rule :=
  ⟨"清江流域各级人民政府", false, .regarding, "本行政区域内水体", "进行", "排查"⟩
theorem rule_c29499afb362_49 (e : Evidence) :
    review check_c29499afb362_49 e = .matched ↔ confirmed check_c29499afb362_49 e :=
  matched_iff check_c29499afb362_49 e
example : tests check_c29499afb362_49 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第十五条（节选）　因特殊情况可申请延期，但必须在期满前三十日内提出申请。
在字限定与同案行为核对
-/
def check_5816917c217b_15 : Rule :=
  ⟨"因特殊情况可申请延期，但", false, .setting, "期满前三十日内", "提出", "申请"⟩
theorem rule_5816917c217b_15 (e : Evidence) :
    review check_5816917c217b_15 e = .matched ↔ confirmed check_5816917c217b_15 e :=
  matched_iff check_5816917c217b_15 e
example : tests check_5816917c217b_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第二十一条（节选）　各部门及其所属单位发生分立、合并、改制、撤销、隶属关系改变等情形，应当对国有资产进行清查，
对字限定与同案行为核对
-/
def check_c95021a4b8fc_21 : Rule :=
  ⟨"各部门及其所属单位发生分立、合并、改制、撤销、隶属关系改变等情形，", false, .regarding, "国有资产", "进行", "清查"⟩
theorem rule_c95021a4b8fc_21 (e : Evidence) :
    review check_c95021a4b8fc_21 e = .matched ↔ confirmed check_c95021a4b8fc_21 e :=
  matched_iff check_c95021a4b8fc_21 e
example : tests check_c95021a4b8fc_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第三十九条（节选）　县级以上人民政府审计部门依法对行政事业性国有资产管理情况进行审计监督，根据需要可以对有关部门、单位国有资产管理情况开展专项审计，
对字限定与同案行为核对
-/
def check_c95021a4b8fc_39 : Rule :=
  ⟨"县级以上人民政府审计部门依法对行政事业性国有资产管理情况进行审计监督，根据需要", true, .regarding, "有关部门、单位国有资产管理情况", "开展", "专项审计"⟩
theorem rule_c95021a4b8fc_39 (e : Evidence) :
    review check_c95021a4b8fc_39 e = .matched ↔ confirmed check_c95021a4b8fc_39 e :=
  matched_iff check_c95021a4b8fc_39 e
example : tests check_c95021a4b8fc_39 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第七条（节选）　制造计量器具，应当对制造的计量器具进行检定，
对字限定与同案行为核对
-/
def check_419863ec2cee_7 : Rule :=
  ⟨"制造计量器具，", false, .regarding, "制造的计量器具", "进行", "检定"⟩
theorem rule_419863ec2cee_7 (e : Evidence) :
    review check_419863ec2cee_7 e = .matched ↔ confirmed check_419863ec2cee_7 e :=
  matched_iff check_419863ec2cee_7 e
example : tests check_419863ec2cee_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第三十九条（节选）　邮政企业、快递企业应当对收寄的信件以外的邮件、快件依法进行验视，
对字限定与同案行为核对
-/
def check_2c9507505cfe_39 : Rule :=
  ⟨"邮政企业、快递企业", false, .regarding, "收寄的信件以外的邮件、快件", "依法进行", "验视"⟩
theorem rule_2c9507505cfe_39 (e : Evidence) :
    review check_2c9507505cfe_39 e = .matched ↔ confirmed check_2c9507505cfe_39 e :=
  matched_iff check_2c9507505cfe_39 e
example : tests check_2c9507505cfe_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
