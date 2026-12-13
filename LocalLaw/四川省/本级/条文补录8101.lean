import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第四十四条（节选）　县级以上的地方各级人民代表大会常务委员会，应当为本行政区域内的代表执行代表职务提供必要的条件。
为字限定与同案行为核对
-/
def check_2b47bed82cb9_44 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会，", false, .forParty, "本行政区域内的代表执行代表职务", "提供", "必要的条件"⟩
theorem rule_2b47bed82cb9_44 (e : Evidence) :
    review check_2b47bed82cb9_44 e = .matched ↔ confirmed check_2b47bed82cb9_44 e :=
  matched_iff check_2b47bed82cb9_44 e
example : tests check_2b47bed82cb9_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第六十条（节选）　根据常务委员会监督工作计划的安排，执法检查报告内容与专项工作报告内容有关联的，可以将两个报告列入常务委员会同一次会议议程，
将字限定与同案行为核对
-/
def check_c8f68368cb0a_60 : Rule :=
  ⟨"根据常务委员会监督工作计划的安排，执法检查报告内容与专项工作报告内容有关联的，", true, .object, "两个报告", "列入", "常务委员会同一次会议议程"⟩
theorem rule_c8f68368cb0a_60 (e : Evidence) :
    review check_c8f68368cb0a_60 e = .matched ↔ confirmed check_c8f68368cb0a_60 e :=
  matched_iff check_c8f68368cb0a_60 e
example : tests check_c8f68368cb0a_60 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第三十七条（节选）　受理教师申诉案件的行政机关应当在收到申诉书的次日起30个工作日内作出处理。
在字限定与同案行为核对
-/
def check_76e25cb8a3bc_37 : Rule :=
  ⟨"受理教师申诉案件的行政机关", false, .setting, "收到申诉书的次日起30个工作日内", "作出", "处理"⟩
theorem rule_76e25cb8a3bc_37 (e : Evidence) :
    review check_76e25cb8a3bc_37 e = .matched ↔ confirmed check_76e25cb8a3bc_37 e :=
  matched_iff check_76e25cb8a3bc_37 e
example : tests check_76e25cb8a3bc_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第六十六条（节选）　省人民代表大会常务委员会对报请批准的地方性法规，应当对其合法性进行审查，
对字限定与同案行为核对
-/
def check_1760ab9b4aa8_66 : Rule :=
  ⟨"省人民代表大会常务委员会对报请批准的地方性法规，", false, .regarding, "其合法性", "进行", "审查"⟩
theorem rule_1760ab9b4aa8_66 (e : Evidence) :
    review check_1760ab9b4aa8_66 e = .matched ↔ confirmed check_1760ab9b4aa8_66 e :=
  matched_iff check_1760ab9b4aa8_66 e
example : tests check_1760ab9b4aa8_66 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第六条（节选）　人民调解委员会应当向村民委员会、社区居民委员会、所在单位和基层人民政府反映矛盾纠纷和调解工作的情况。
向字限定与同案行为核对
-/
def check_93e482a949c5_6 : Rule :=
  ⟨"人民调解委员会", false, .toward, "村民委员会、社区居民委员会、所在单位和基层人民政府", "反映", "矛盾纠纷和调解工作的情况"⟩
theorem rule_93e482a949c5_6 (e : Evidence) :
    review check_93e482a949c5_6 e = .matched ↔ confirmed check_93e482a949c5_6 e :=
  matched_iff check_93e482a949c5_6 e
example : tests check_93e482a949c5_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第二十二条（节选）　县级以上地方人民政府商务、知识产权等部门和相关单位应当为企业涉外维权提供指导和帮助。
为字限定与同案行为核对
-/
def check_858059421c4d_22 : Rule :=
  ⟨"县级以上地方人民政府商务、知识产权等部门和相关单位", false, .forParty, "企业涉外维权", "提供", "指导和帮助"⟩
theorem rule_858059421c4d_22 (e : Evidence) :
    review check_858059421c4d_22 e = .matched ↔ confirmed check_858059421c4d_22 e :=
  matched_iff check_858059421c4d_22 e
example : tests check_858059421c4d_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第七十一条（节选）　县级以上地方人民政府及其有关部门应当与同级监察委员会、人民法院、人民检察院建立联络沟通机制，
与字限定与同案行为核对
-/
def check_09cb5b8524e2_71 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门", false, .withParty, "同级监察委员会、人民法院、人民检察院", "建立", "联络沟通机制"⟩
theorem rule_09cb5b8524e2_71 (e : Evidence) :
    review check_09cb5b8524e2_71 e = .matched ↔ confirmed check_09cb5b8524e2_71 e :=
  matched_iff check_09cb5b8524e2_71 e
example : tests check_09cb5b8524e2_71 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第三条（节选）　公共图书馆是社会主义公共文化服务体系的重要组成部分，应当将推动、引导、服务全民阅读作为重要任务，
将字限定与同案行为核对
-/
def check_34b61cae5968_3 : Rule :=
  ⟨"公共图书馆是社会主义公共文化服务体系的重要组成部分，", false, .object, "推动、引导、服务全民阅读", "作为", "重要任务"⟩
theorem rule_34b61cae5968_3 (e : Evidence) :
    review check_34b61cae5968_3 e = .matched ↔ confirmed check_34b61cae5968_3 e :=
  matched_iff check_34b61cae5968_3 e
example : tests check_34b61cae5968_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第二十五条（节选）　种子使用者因种子质量问题与种子生产经营者产生纠纷的，可以与种子生产经营者协商解决，
与字限定与同案行为核对
-/
def check_8eec834cef52_25 : Rule :=
  ⟨"种子使用者因种子质量问题与种子生产经营者产生纠纷的，", true, .withParty, "种子生产经营者", "协商", "解决"⟩
theorem rule_8eec834cef52_25 (e : Evidence) :
    review check_8eec834cef52_25 e = .matched ↔ confirmed check_8eec834cef52_25 e :=
  matched_iff check_8eec834cef52_25 e
example : tests check_8eec834cef52_25 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第十四条（节选）　规划和新建村镇、开发区，应当与农村公路保持规定的距离，
与字限定与同案行为核对
-/
def check_a98e25c936a4_14 : Rule :=
  ⟨"规划和新建村镇、开发区，", false, .withParty, "农村公路", "保持", "规定的距离"⟩
theorem rule_a98e25c936a4_14 (e : Evidence) :
    review check_a98e25c936a4_14 e = .matched ↔ confirmed check_a98e25c936a4_14 e :=
  matched_iff check_a98e25c936a4_14 e
example : tests check_a98e25c936a4_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第四十七条（节选）　县级以上地方各级人民代表大会及其常务委员会、乡（镇）人民代表大会应当将农村扶贫开发工作作为监督的重要内容，
将字限定与同案行为核对
-/
def check_e3cbfb10407a_47 : Rule :=
  ⟨"县级以上地方各级人民代表大会及其常务委员会、乡（镇）人民代表大会", false, .object, "农村扶贫开发工作", "作为", "监督的重要内容"⟩
theorem rule_e3cbfb10407a_47 (e : Evidence) :
    review check_e3cbfb10407a_47 e = .matched ↔ confirmed check_e3cbfb10407a_47 e :=
  matched_iff check_e3cbfb10407a_47 e
example : tests check_e3cbfb10407a_47 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第六十一条（节选）　县级人民代表大会常务委员会应当对乡、民族乡、镇的人民代表大会备案审查工作进行指导，
对字限定与同案行为核对
-/
def check_7247cfc6f78e_61 : Rule :=
  ⟨"县级人民代表大会常务委员会", false, .regarding, "乡、民族乡、镇的人民代表大会备案审查工作", "进行", "指导"⟩
theorem rule_7247cfc6f78e_61 (e : Evidence) :
    review check_7247cfc6f78e_61 e = .matched ↔ confirmed check_7247cfc6f78e_61 e :=
  matched_iff check_7247cfc6f78e_61 e
example : tests check_7247cfc6f78e_61 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第四十八条（节选）　县（市、区）人民政府应当与村（居）民签订避险搬迁安置协议，
与字限定与同案行为核对
-/
def check_8e7ec063d542_48 : Rule :=
  ⟨"县（市、区）人民政府", false, .withParty, "村（居）民", "签订", "避险搬迁安置协议"⟩
theorem rule_8e7ec063d542_48 (e : Evidence) :
    review check_8e7ec063d542_48 e = .matched ↔ confirmed check_8e7ec063d542_48 e :=
  matched_iff check_8e7ec063d542_48 e
example : tests check_8e7ec063d542_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第四十一条（节选）　居民委员会成员可以向居民委员会提出书面辞职申请，
向字限定与同案行为核对
-/
def check_460ad363fe79_41 : Rule :=
  ⟨"居民委员会成员", true, .toward, "居民委员会", "提出", "书面辞职申请"⟩
theorem rule_460ad363fe79_41 (e : Evidence) :
    review check_460ad363fe79_41 e = .matched ↔ confirmed check_460ad363fe79_41 e :=
  matched_iff check_460ad363fe79_41 e
example : tests check_460ad363fe79_41 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第三十条（节选）　相关部门发现执法部门有违法执法行为，应当向执法部门提出书面建议，
向字限定与同案行为核对
-/
def check_4e3d0b87b23a_30 : Rule :=
  ⟨"相关部门发现执法部门有违法执法行为，", false, .toward, "执法部门", "提出", "书面建议"⟩
theorem rule_4e3d0b87b23a_30 (e : Evidence) :
    review check_4e3d0b87b23a_30 e = .matched ↔ confirmed check_4e3d0b87b23a_30 e :=
  matched_iff check_4e3d0b87b23a_30 e
example : tests check_4e3d0b87b23a_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第五十八条（节选）　毗邻陕西省、甘肃省的所在地人民政府及其有关部门应当与陕西省、甘肃省同级人民政府及其有关部门建立沟通协商工作机制，
与字限定与同案行为核对
-/
def check_a918762fe453_58 : Rule :=
  ⟨"毗邻陕西省、甘肃省的所在地人民政府及其有关部门", false, .withParty, "陕西省、甘肃省同级人民政府及其有关部门", "建立", "沟通协商工作机制"⟩
theorem rule_a918762fe453_58 (e : Evidence) :
    review check_a918762fe453_58 e = .matched ↔ confirmed check_a918762fe453_58 e :=
  matched_iff check_a918762fe453_58 e
example : tests check_a918762fe453_58 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第五十一条（节选）　县级以上劳动保障主管部门应当将工伤认定处理结果抄送同级安全生产监督管理部门。
将字限定与同案行为核对
-/
def check_57de30009e03_51 : Rule :=
  ⟨"县级以上劳动保障主管部门", false, .object, "工伤认定处理结果", "抄送", "同级安全生产监督管理部门"⟩
theorem rule_57de30009e03_51 (e : Evidence) :
    review check_57de30009e03_51 e = .matched ↔ confirmed check_57de30009e03_51 e :=
  matched_iff check_57de30009e03_51 e
example : tests check_57de30009e03_51 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第十七条（节选）　县级以上地方人民政府及有关部门推进区域经济发展与城镇化建设，应当将本地区农村劳动者就业作为重要内容，
将字限定与同案行为核对
-/
def check_d6911ad3f3a7_17 : Rule :=
  ⟨"县级以上地方人民政府及有关部门推进区域经济发展与城镇化建设，", false, .object, "本地区农村劳动者就业", "作为", "重要内容"⟩
theorem rule_d6911ad3f3a7_17 (e : Evidence) :
    review check_d6911ad3f3a7_17 e = .matched ↔ confirmed check_d6911ad3f3a7_17 e :=
  matched_iff check_d6911ad3f3a7_17 e
example : tests check_d6911ad3f3a7_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第二十一条（节选）　省和相关市（州）、县（市、区）人民政府应当将川剧保护传承纳入本地基本公共服务标准和公共文化服务目录，
将字限定与同案行为核对
-/
def check_4f733ee067d6_21 : Rule :=
  ⟨"省和相关市（州）、县（市、区）人民政府", false, .object, "川剧保护传承", "纳入", "本地基本公共服务标准和公共文化服务目录"⟩
theorem rule_4f733ee067d6_21 (e : Evidence) :
    review check_4f733ee067d6_21 e = .matched ↔ confirmed check_4f733ee067d6_21 e :=
  matched_iff check_4f733ee067d6_21 e
example : tests check_4f733ee067d6_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第五条（节选）　政府、社会、学校和家庭应当对未成年人进行理想信念、思想道德、科学、文化、体育、美育、劳动、国家安全、法治、健康、生态环境保护、国情省情等教育，
对字限定与同案行为核对
-/
def check_fc14fff78fca_5 : Rule :=
  ⟨"政府、社会、学校和家庭", false, .regarding, "未成年人", "进行", "理想信念、思想道德、科学、文化、体育、美育、劳动、国家安全、法治、健康、生态环境保护、国情省情等教育"⟩
theorem rule_fc14fff78fca_5 (e : Evidence) :
    review check_fc14fff78fca_5 e = .matched ↔ confirmed check_fc14fff78fca_5 e :=
  matched_iff check_fc14fff78fca_5 e
example : tests check_fc14fff78fca_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第十三条（节选）　各级承担未成年人保护工作的机构应当在显著位置设立未成年人保护标识，
在字限定与同案行为核对
-/
def check_fc14fff78fca_13 : Rule :=
  ⟨"各级承担未成年人保护工作的机构", false, .setting, "显著位置", "设立", "未成年人保护标识"⟩
theorem rule_fc14fff78fca_13 (e : Evidence) :
    review check_fc14fff78fca_13 e = .matched ↔ confirmed check_fc14fff78fca_13 e :=
  matched_iff check_fc14fff78fca_13 e
example : tests check_fc14fff78fca_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第四十三条（节选）　村民委员会成员可以向村民委员会提出书面辞职申请，
向字限定与同案行为核对
-/
def check_68b2532774be_43 : Rule :=
  ⟨"村民委员会成员", true, .toward, "村民委员会", "提出", "书面辞职申请"⟩
theorem rule_68b2532774be_43 (e : Evidence) :
    review check_68b2532774be_43 e = .matched ↔ confirmed check_68b2532774be_43 e :=
  matched_iff check_68b2532774be_43 e
example : tests check_68b2532774be_43 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第十条（节选）　城市规划控制区内的村镇规划，编制的主要内容和各项建设的整体部署，应当与城市总体规划衔接。
与字限定与同案行为核对
-/
def check_2ae89507143a_10 : Rule :=
  ⟨"城市规划控制区内的村镇规划，编制的主要内容和各项建设的整体部署，", false, .withParty, "城市总体规划", "衔接", ""⟩
theorem rule_2ae89507143a_10 (e : Evidence) :
    review check_2ae89507143a_10 e = .matched ↔ confirmed check_2ae89507143a_10 e :=
  matched_iff check_2ae89507143a_10 e
example : tests check_2ae89507143a_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第六十条（节选）　省、自治州、县人民政府应当与云南省同级人民政府建立健全泸沽湖生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统，
与字限定与同案行为核对
-/
def check_1c156a77d699_60 : Rule :=
  ⟨"省、自治州、县人民政府", false, .withParty, "云南省同级人民政府", "建立", "健全泸沽湖生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统"⟩
theorem rule_1c156a77d699_60 (e : Evidence) :
    review check_1c156a77d699_60 e = .matched ↔ confirmed check_1c156a77d699_60 e :=
  matched_iff check_1c156a77d699_60 e
example : tests check_1c156a77d699_60 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第六十四条（节选）　省、自治州、县人民代表大会常务委员会应当与云南省同级人民代表大会常务委员会协同开展法律监督和工作监督，
与字限定与同案行为核对
-/
def check_1c156a77d699_64 : Rule :=
  ⟨"省、自治州、县人民代表大会常务委员会", false, .withParty, "云南省同级人民代表大会常务委员会协同", "开展", "法律监督和工作监督"⟩
theorem rule_1c156a77d699_64 (e : Evidence) :
    review check_1c156a77d699_64 e = .matched ↔ confirmed check_1c156a77d699_64 e :=
  matched_iff check_1c156a77d699_64 e
example : tests check_1c156a77d699_64 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第六十五条（节选）　省、自治州、县、镇人民政府和有关方面应当与云南省同级人民政府和有关方面共同加强生态环境保护法律法规的宣传教育，
与字限定与同案行为核对
-/
def check_1c156a77d699_65 : Rule :=
  ⟨"省、自治州、县、镇人民政府和有关方面", false, .withParty, "云南省同级人民政府和有关方面", "共同", "加强生态环境保护法律法规的宣传教育"⟩
theorem rule_1c156a77d699_65 (e : Evidence) :
    review check_1c156a77d699_65 e = .matched ↔ confirmed check_1c156a77d699_65 e :=
  matched_iff check_1c156a77d699_65 e
example : tests check_1c156a77d699_65 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第十条（节选）　规划编制机关应当对生态环境影响评价文件的质量负责。
对字限定与同案行为核对
-/
def check_138321ee86d2_10 : Rule :=
  ⟨"规划编制机关", false, .regarding, "生态环境影响评价文件的质量", "负责", ""⟩
theorem rule_138321ee86d2_10 (e : Evidence) :
    review check_138321ee86d2_10 e = .matched ↔ confirmed check_138321ee86d2_10 e :=
  matched_iff check_138321ee86d2_10 e
example : tests check_138321ee86d2_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第十五条（节选）　娱乐场所和旅馆、洗浴、茶馆、酒吧、会所、网吧等场所的经营者，应当在显著位置设立禁毒警示标志，
在字限定与同案行为核对
-/
def check_7458e3c7f8a3_15 : Rule :=
  ⟨"娱乐场所和旅馆、洗浴、茶馆、酒吧、会所、网吧等场所的经营者，", false, .setting, "显著位置", "设立", "禁毒警示标志"⟩
theorem rule_7458e3c7f8a3_15 (e : Evidence) :
    review check_7458e3c7f8a3_15 e = .matched ↔ confirmed check_7458e3c7f8a3_15 e :=
  matched_iff check_7458e3c7f8a3_15 e
example : tests check_7458e3c7f8a3_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第十三条（节选）　安全监管、国土资源、环境保护、地震、气象等主管部门应当将安全生产和科学防灾减灾科普宣传作为重要科普专项活动，
将字限定与同案行为核对
-/
def check_25cf2ed37aa3_13 : Rule :=
  ⟨"安全监管、国土资源、环境保护、地震、气象等主管部门", false, .object, "安全生产和科学防灾减灾科普宣传", "作为", "重要科普专项活动"⟩
theorem rule_25cf2ed37aa3_13 (e : Evidence) :
    review check_25cf2ed37aa3_13 e = .matched ↔ confirmed check_25cf2ed37aa3_13 e :=
  matched_iff check_25cf2ed37aa3_13 e
example : tests check_25cf2ed37aa3_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第六十条（节选）　赤水河流域省、市、县级司法机关应当与邻省同级司法机关协同建立健全赤水河流域保护司法工作协作机制，
与字限定与同案行为核对
-/
def check_f328f43bb027_60 : Rule :=
  ⟨"赤水河流域省、市、县级司法机关", false, .withParty, "邻省同级司法机关协同", "建立", "健全赤水河流域保护司法工作协作机制"⟩
theorem rule_f328f43bb027_60 (e : Evidence) :
    review check_f328f43bb027_60 e = .matched ↔ confirmed check_f328f43bb027_60 e :=
  matched_iff check_f328f43bb027_60 e
example : tests check_f328f43bb027_60 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第二十五条（节选）　机关、企业事业单位、住宅小区物业管理单位等应当为邮政企业投递邮件提供便利。
为字限定与同案行为核对
-/
def check_128215ca4c03_25 : Rule :=
  ⟨"机关、企业事业单位、住宅小区物业管理单位等", false, .forParty, "邮政企业投递邮件", "提供", "便利"⟩
theorem rule_128215ca4c03_25 (e : Evidence) :
    review check_128215ca4c03_25 e = .matched ↔ confirmed check_128215ca4c03_25 e :=
  matched_iff check_128215ca4c03_25 e
example : tests check_128215ca4c03_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第十五条（节选）　有关单位拒绝接收或者无法确定接收单位的，铁路运输企业或者铁路建设单位应当向所在地县级以上地方人民政府报告，
向字限定与同案行为核对
-/
def check_48c372b2187b_15 : Rule :=
  ⟨"有关单位拒绝接收或者无法确定接收单位的，铁路运输企业或者铁路建设单位", false, .toward, "所在地县级以上地方人民政府", "报告", ""⟩
theorem rule_48c372b2187b_15 (e : Evidence) :
    review check_48c372b2187b_15 e = .matched ↔ confirmed check_48c372b2187b_15 e :=
  matched_iff check_48c372b2187b_15 e
example : tests check_48c372b2187b_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第三十四条（节选）　续签、重签集体合同，双方应当在合同期限届满前的六十日内进行协商。
在字限定与同案行为核对
-/
def check_88b13df21348_34 : Rule :=
  ⟨"续签、重签集体合同，双方", false, .setting, "合同期限届满前的六十日内", "进行", "协商"⟩
theorem rule_88b13df21348_34 (e : Evidence) :
    review check_88b13df21348_34 e = .matched ↔ confirmed check_88b13df21348_34 e :=
  matched_iff check_88b13df21348_34 e
example : tests check_88b13df21348_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第三十九条（节选）　三江新区应当与周边地区建立生态环境协同治理机制，
与字限定与同案行为核对
-/
def check_0f9fd624a703_39 : Rule :=
  ⟨"三江新区", false, .withParty, "周边地区", "建立", "生态环境协同治理机制"⟩
theorem rule_0f9fd624a703_39 (e : Evidence) :
    review check_0f9fd624a703_39 e = .matched ↔ confirmed check_0f9fd624a703_39 e :=
  matched_iff check_0f9fd624a703_39 e
example : tests check_0f9fd624a703_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第三十一条（节选）　管委会应当与金融监管部门、金融机构和企业沟通协调，
与字限定与同案行为核对
-/
def check_98d30541d00d_31 : Rule :=
  ⟨"管委会", false, .withParty, "金融监管部门、金融机构和企业沟通", "协调", ""⟩
theorem rule_98d30541d00d_31 (e : Evidence) :
    review check_98d30541d00d_31 e = .matched ↔ confirmed check_98d30541d00d_31 e :=
  matched_iff check_98d30541d00d_31 e
example : tests check_98d30541d00d_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第四十二条（节选）　示范区应当为科研人员提供公益性知识拓展、更新培训，
为字限定与同案行为核对
-/
def check_98d30541d00d_42 : Rule :=
  ⟨"示范区", false, .forParty, "科研人员", "提供", "公益性知识拓展、更新培训"⟩
theorem rule_98d30541d00d_42 (e : Evidence) :
    review check_98d30541d00d_42 e = .matched ↔ confirmed check_98d30541d00d_42 e :=
  matched_iff check_98d30541d00d_42 e
example : tests check_98d30541d00d_42 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
