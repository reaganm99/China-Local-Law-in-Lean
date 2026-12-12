import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第七条（节选）　自贸试验区应当建立事权划分科学、管理高效统一、运行公开透明的行政管理体制。
同一记录办理事项核对
-/
def check_ad3144615eaa_7 : Rule :=
  ⟨"自贸试验区应当", false, .actBuild, "事权划分科学、管理高效统一、运行公开透明的行政管理体制"⟩
theorem rule_ad3144615eaa_7 (e : Evidence) :
    review check_ad3144615eaa_7 e = .matched ↔ backed check_ad3144615eaa_7 e :=
  matched_iff check_ad3144615eaa_7 e
example : tests check_ad3144615eaa_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第三十八条（节选）　天府新区应当开展水资源承载能力评价，
同一记录办理事项核对
-/
def check_58ca21d3338a_38 : Rule :=
  ⟨"天府新区应当", false, .actCarryOut, "水资源承载能力评价"⟩
theorem rule_58ca21d3338a_38 (e : Evidence) :
    review check_58ca21d3338a_38 e = .matched ↔ backed check_58ca21d3338a_38 e :=
  matched_iff check_58ca21d3338a_38 e
example : tests check_58ca21d3338a_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第十三条（节选）　县级人民政府教育行政部门、乡镇人民政府、街道办事处和学校,应当建立健全防止学生辍学和辍学学生复学制度。
同一记录办理事项核对
-/
def check_605d6b3b40ef_13 : Rule :=
  ⟨"县级人民政府教育行政部门、乡镇人民政府、街道办事处和学校,应当", false, .actBuildAndImprove, "防止学生辍学和辍学学生复学制度"⟩
theorem rule_605d6b3b40ef_13 (e : Evidence) :
    review check_605d6b3b40ef_13 e = .matched ↔ backed check_605d6b3b40ef_13 e :=
  matched_iff check_605d6b3b40ef_13 e
example : tests check_605d6b3b40ef_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第三十条（节选）　教师应当遵守职业道德规范,关心和爱护学生,尊重学生的人格,平等对待学生,关注学生的个体差异,促进学生全面发展。
同一记录办理事项核对
-/
def check_605d6b3b40ef_30 : Rule :=
  ⟨"教师应当", false, .actObserve, "职业道德规范,关心和爱护学生,尊重学生的人格,平等对待学生,关注学生的个体差异,促进学生全面发展"⟩
theorem rule_605d6b3b40ef_30 (e : Evidence) :
    review check_605d6b3b40ef_30 e = .matched ↔ backed check_605d6b3b40ef_30 e :=
  matched_iff check_605d6b3b40ef_30 e
example : tests check_605d6b3b40ef_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第五条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_2b47bed82cb9_5 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_2b47bed82cb9_5 (e : Evidence) :
    review check_2b47bed82cb9_5 e = .matched ↔ backed check_2b47bed82cb9_5 e :=
  matched_iff check_2b47bed82cb9_5 e
example : tests check_2b47bed82cb9_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第二十三条（节选）　县级以上的地方各级人民代表大会代表，可以参加下级人民代表大会代表的代表小组活动。
同一记录可选事项核对
-/
def check_2b47bed82cb9_23 : Rule :=
  ⟨"县级以上的地方各级人民代表大会代表，可以", true, .actAttend, "下级人民代表大会代表的代表小组活动"⟩
theorem rule_2b47bed82cb9_23 (e : Evidence) :
    review check_2b47bed82cb9_23 e = .matched ↔ backed check_2b47bed82cb9_23 e :=
  matched_iff check_2b47bed82cb9_23 e
example : tests check_2b47bed82cb9_23 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第三十五条（节选）　县级以上的地方各级人民代表大会常务委员会听取和审议专项工作报告，可以组织人民代表大会代表对同级人民政府、人民法院、人民检察院的专项工作进行评议。
同一记录可选事项核对
-/
def check_2b47bed82cb9_35 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会听取和审议专项工作报告，可以", true, .actOrganize, "人民代表大会代表对同级人民政府、人民法院、人民检察院的专项工作进行评议"⟩
theorem rule_2b47bed82cb9_35 (e : Evidence) :
    review check_2b47bed82cb9_35 e = .matched ↔ backed check_2b47bed82cb9_35 e :=
  matched_iff check_2b47bed82cb9_35 e
example : tests check_2b47bed82cb9_35 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第二十五条（节选）　农业技术推广专项资金的筹集、安排、使用及管理情况应当接受审计机关的审计监督。
同一记录办理事项核对
-/
def check_ad07597c7608_25 : Rule :=
  ⟨"农业技术推广专项资金的筹集、安排、使用及管理情况应当", false, .actUndergo, "审计机关的审计监督"⟩
theorem rule_ad07597c7608_25 (e : Evidence) :
    review check_ad07597c7608_25 e = .matched ↔ backed check_ad07597c7608_25 e :=
  matched_iff check_ad07597c7608_25 e
example : tests check_ad07597c7608_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第三十七条（节选）　承包方自愿委托发包方、中介组织或者其他人流转土地经营权的，应当出具委托书，
同一记录办理事项核对
-/
def check_80fe59cdfa5f_37 : Rule :=
  ⟨"承包方自愿委托发包方、中介组织或者其他人流转土地经营权的，应当", false, .actProvide, "委托书"⟩
theorem rule_80fe59cdfa5f_37 (e : Evidence) :
    review check_80fe59cdfa5f_37 e = .matched ↔ backed check_80fe59cdfa5f_37 e :=
  matched_iff check_80fe59cdfa5f_37 e
example : tests check_80fe59cdfa5f_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第八条（节选）　专门委员会或者常务委员会工作机构、办事机构与本级人民政府、监察委员会、人民法院、人民检察院应当建立日常工作联系制度，
同一记录办理事项核对
-/
def check_c8f68368cb0a_8 : Rule :=
  ⟨"专门委员会或者常务委员会工作机构、办事机构与本级人民政府、监察委员会、人民法院、人民检察院应当", false, .actBuild, "日常工作联系制度"⟩
theorem rule_c8f68368cb0a_8 (e : Evidence) :
    review check_c8f68368cb0a_8 e = .matched ↔ backed check_c8f68368cb0a_8 e :=
  matched_iff check_c8f68368cb0a_8 e
example : tests check_c8f68368cb0a_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第十五条（节选）　视察或者专题调查研究可以采取向社会公开征集意见、座谈走访、听取汇报、抽样调查、问卷调查、实地察看、查阅有关资料等形式进行。
同一记录可选事项核对
-/
def check_c8f68368cb0a_15 : Rule :=
  ⟨"视察或者专题调查研究可以", true, .actTake, "向社会公开征集意见、座谈走访、听取汇报、抽样调查、问卷调查、实地察看、查阅有关资料等形式进行"⟩
theorem rule_c8f68368cb0a_15 (e : Evidence) :
    review check_c8f68368cb0a_15 e = .matched ↔ backed check_c8f68368cb0a_15 e :=
  matched_iff check_c8f68368cb0a_15 e
example : tests check_c8f68368cb0a_15 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第三十八条（节选）　对审计工作报告中反映的重要问题以及审计查出问题整改情况，应当开展跟踪监督。
同一记录办理事项核对
-/
def check_c8f68368cb0a_38 : Rule :=
  ⟨"对审计工作报告中反映的重要问题以及审计查出问题整改情况，应当", false, .actCarryOut, "跟踪监督"⟩
theorem rule_c8f68368cb0a_38 (e : Evidence) :
    review check_c8f68368cb0a_38 e = .matched ↔ backed check_c8f68368cb0a_38 e :=
  matched_iff check_c8f68368cb0a_38 e
example : tests check_c8f68368cb0a_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第六十三条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_c8f68368cb0a_63 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_c8f68368cb0a_63 (e : Evidence) :
    review check_c8f68368cb0a_63 e = .matched ↔ backed check_c8f68368cb0a_63 e :=
  matched_iff check_c8f68368cb0a_63 e
example : tests check_c8f68368cb0a_63 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第三十二条（节选）　全体居民应当遵守居民公约。
同一记录办理事项核对
-/
def check_28a1b24ab163_32 : Rule :=
  ⟨"全体居民应当", false, .actObserve, "居民公约"⟩
theorem rule_28a1b24ab163_32 (e : Evidence) :
    review check_28a1b24ab163_32 e = .matched ↔ backed check_28a1b24ab163_32 e :=
  matched_iff check_28a1b24ab163_32 e
example : tests check_28a1b24ab163_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第二十六条（节选）　任何单位在制定涉及女职工的劳动保护、生活福利、社会保险等规章制度时，在辞退女职工或者给予女职工行政处分时，应当征求本单位妇女组织的意见。
同一记录办理事项核对
-/
def check_b7a8eaecd83d_26 : Rule :=
  ⟨"任何单位在制定涉及女职工的劳动保护、生活福利、社会保险等规章制度时，在辞退女职工或者给予女职工行政处分时，应当", false, .actSeek, "本单位妇女组织的意见"⟩
theorem rule_b7a8eaecd83d_26 (e : Evidence) :
    review check_b7a8eaecd83d_26 e = .matched ↔ backed check_b7a8eaecd83d_26 e :=
  matched_iff check_b7a8eaecd83d_26 e
example : tests check_b7a8eaecd83d_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第十九条（节选）　国家机关和国有企业事业单位的归侨、侨眷出境探亲应当履行相关手续，
同一记录办理事项核对
-/
def check_140b3322df49_19 : Rule :=
  ⟨"国家机关和国有企业事业单位的归侨、侨眷出境探亲应当", false, .actFulfill, "相关手续"⟩
theorem rule_140b3322df49_19 (e : Evidence) :
    review check_140b3322df49_19 e = .matched ↔ backed check_140b3322df49_19 e :=
  matched_iff check_140b3322df49_19 e
example : tests check_140b3322df49_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第二十五条（节选）　村应当制定村民自治章程和村规民约。
同一记录办理事项核对
-/
def check_e485c6895669_25 : Rule :=
  ⟨"村应当", false, .actMake, "村民自治章程和村规民约"⟩
theorem rule_e485c6895669_25 (e : Evidence) :
    review check_e485c6895669_25 e = .matched ↔ backed check_e485c6895669_25 e :=
  matched_iff check_e485c6895669_25 e
example : tests check_e485c6895669_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第三条（节选）　乡（镇）人民政府、城市街道办事处、城乡基层群众性自治组织应当配备专（兼）职人员做好残疾人服务工作。
同一记录办理事项核对
-/
def check_37f5db8a9828_3 : Rule :=
  ⟨"乡（镇）人民政府、城市街道办事处、城乡基层群众性自治组织应当", false, .actEquip, "专（兼）职人员做好残疾人服务工作"⟩
theorem rule_37f5db8a9828_3 (e : Evidence) :
    review check_37f5db8a9828_3 e = .matched ↔ backed check_37f5db8a9828_3 e :=
  matched_iff check_37f5db8a9828_3 e
example : tests check_37f5db8a9828_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第五条（节选）　制定涉及残疾人权益保障事业工作的地方性法规、政府规章或者政策规划以及开展其他重大工作事项，应当听取残疾人组织和残疾人代表的意见。
同一记录办理事项核对
-/
def check_37f5db8a9828_5 : Rule :=
  ⟨"制定涉及残疾人权益保障事业工作的地方性法规、政府规章或者政策规划以及开展其他重大工作事项，应当", false, .actHear, "残疾人组织和残疾人代表的意见"⟩
theorem rule_37f5db8a9828_5 (e : Evidence) :
    review check_37f5db8a9828_5 e = .matched ↔ backed check_37f5db8a9828_5 e :=
  matched_iff check_37f5db8a9828_5 e
example : tests check_37f5db8a9828_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第二十二条（节选）　依法应当编制水土保持方案的生产建设项目，
同一记录办理事项核对
-/
def check_6442fbee8fb4_22 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目"⟩
theorem rule_6442fbee8fb4_22 (e : Evidence) :
    review check_6442fbee8fb4_22 e = .matched ↔ backed check_6442fbee8fb4_22 e :=
  matched_iff check_6442fbee8fb4_22 e
example : tests check_6442fbee8fb4_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第十一条（节选）　工程业主单位和被委托的管理单位应当接受水行政主管部门监督。
同一记录办理事项核对
-/
def check_45377f78dd0a_11 : Rule :=
  ⟨"工程业主单位和被委托的管理单位应当", false, .actUndergo, "水行政主管部门监督"⟩
theorem rule_45377f78dd0a_11 (e : Evidence) :
    review check_45377f78dd0a_11 e = .matched ↔ backed check_45377f78dd0a_11 e :=
  matched_iff check_45377f78dd0a_11 e
example : tests check_45377f78dd0a_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第四条（节选）　公民在行使集会、游行、示威的权利的时候，必须遵守宪法、法律、法规，
同一记录办理事项核对
-/
def check_0e2e798f30d7_4 : Rule :=
  ⟨"公民在行使集会、游行、示威的权利的时候，必须", false, .actObserve, "宪法、法律、法规"⟩
theorem rule_0e2e798f30d7_4 (e : Evidence) :
    review check_0e2e798f30d7_4 e = .matched ↔ backed check_0e2e798f30d7_4 e :=
  matched_iff check_0e2e798f30d7_4 e
example : tests check_0e2e798f30d7_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第二十六条（节选）　管理专利工作的部门在展会期间应当组织开展专利保护相关法律、法规的宣传，
同一记录办理事项核对
-/
def check_f1f6318e690d_26 : Rule :=
  ⟨"管理专利工作的部门在展会期间应当", false, .actOrganizeWork, "专利保护相关法律、法规的宣传"⟩
theorem rule_f1f6318e690d_26 (e : Evidence) :
    review check_f1f6318e690d_26 e = .matched ↔ backed check_f1f6318e690d_26 e :=
  matched_iff check_f1f6318e690d_26 e
example : tests check_f1f6318e690d_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第四十六条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_1760ab9b4aa8_46 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_1760ab9b4aa8_46 (e : Evidence) :
    review check_1760ab9b4aa8_46 e = .matched ↔ backed check_1760ab9b4aa8_46 e :=
  matched_iff check_1760ab9b4aa8_46 e
example : tests check_1760ab9b4aa8_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第七十七条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_1760ab9b4aa8_77 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_1760ab9b4aa8_77 (e : Evidence) :
    review check_1760ab9b4aa8_77 e = .matched ↔ backed check_1760ab9b4aa8_77 e :=
  matched_iff check_1760ab9b4aa8_77 e
example : tests check_1760ab9b4aa8_77 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第三十条（节选）　省人民代表大会常务委员会任命的国家机关工作人员，应当接受省人民代表大会、省人民代表大会常务委员会、省人大代表和人民群众的监督。
同一记录办理事项核对
-/
def check_18882679a19f_30 : Rule :=
  ⟨"省人民代表大会常务委员会任命的国家机关工作人员，应当", false, .actUndergo, "省人民代表大会、省人民代表大会常务委员会、省人大代表和人民群众的监督"⟩
theorem rule_18882679a19f_30 (e : Evidence) :
    review check_18882679a19f_30 e = .matched ↔ backed check_18882679a19f_30 e :=
  matched_iff check_18882679a19f_30 e
example : tests check_18882679a19f_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第十二条（节选）　常务委员会举行会议时，召开全体会议、分组会议，也可以召开联组会议。
同一记录可选事项核对
-/
def check_ccd1be703674_12 : Rule :=
  ⟨"常务委员会举行会议时，召开全体会议、分组会议，也可以", true, .actConvene, "联组会议"⟩
theorem rule_ccd1be703674_12 (e : Evidence) :
    review check_ccd1be703674_12 e = .matched ↔ backed check_ccd1be703674_12 e :=
  matched_iff check_ccd1be703674_12 e
example : tests check_ccd1be703674_12 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第二十八条（节选）　列入会议议程的议案，提案人和省人民代表大会有关的专门委员会、省人民代表大会常务委员会有关的办事机构和工作机构应当提供有关的资料。
同一记录办理事项核对
-/
def check_9e9f764b8b56_28 : Rule :=
  ⟨"列入会议议程的议案，提案人和省人民代表大会有关的专门委员会、省人民代表大会常务委员会有关的办事机构和工作机构应当", false, .actSupply, "有关的资料"⟩
theorem rule_9e9f764b8b56_28 (e : Evidence) :
    review check_9e9f764b8b56_28 e = .matched ↔ backed check_9e9f764b8b56_28 e :=
  matched_iff check_9e9f764b8b56_28 e
example : tests check_9e9f764b8b56_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第二十三条（节选）　传统村落保护范围内传统建筑、历史环境要素的维护修缮，应当遵循保持原有形态的原则，
同一记录办理事项核对
-/
def check_2faf9ab3acd2_23 : Rule :=
  ⟨"传统村落保护范围内传统建筑、历史环境要素的维护修缮，应当", false, .actFollow, "保持原有形态的原则"⟩
theorem rule_2faf9ab3acd2_23 (e : Evidence) :
    review check_2faf9ab3acd2_23 e = .matched ↔ backed check_2faf9ab3acd2_23 e :=
  matched_iff check_2faf9ab3acd2_23 e
example : tests check_2faf9ab3acd2_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第二十八条（节选）　政府在民族地区设立的公共图书馆应当配备熟悉民族语言文字的专业人员。
同一记录办理事项核对
-/
def check_34b61cae5968_28 : Rule :=
  ⟨"政府在民族地区设立的公共图书馆应当", false, .actEquip, "熟悉民族语言文字的专业人员"⟩
theorem rule_34b61cae5968_28 (e : Evidence) :
    review check_34b61cae5968_28 e = .matched ↔ backed check_34b61cae5968_28 e :=
  matched_iff check_34b61cae5968_28 e
example : tests check_34b61cae5968_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第十六条（节选）　社会公共墓地工作人员，应当遵守职业道德，
同一记录办理事项核对
-/
def check_1c5f20a953df_16 : Rule :=
  ⟨"社会公共墓地工作人员，应当", false, .actObserve, "职业道德"⟩
theorem rule_1c5f20a953df_16 (e : Evidence) :
    review check_1c5f20a953df_16 e = .matched ↔ backed check_1c5f20a953df_16 e :=
  matched_iff check_1c5f20a953df_16 e
example : tests check_1c5f20a953df_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省公民旁听省人民代表大会及其常务委员会会议规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0b8104325fc
原文节选
第九条（节选）　旁听公民应当遵守有关法律法规和会场纪律，
同一记录办理事项核对
-/
def check_b5e5433c1ca5_9 : Rule :=
  ⟨"旁听公民应当", false, .actObserve, "有关法律法规和会场纪律"⟩
theorem rule_b5e5433c1ca5_9 (e : Evidence) :
    review check_b5e5433c1ca5_9 e = .matched ↔ backed check_b5e5433c1ca5_9 e :=
  matched_iff check_b5e5433c1ca5_9 e
example : tests check_b5e5433c1ca5_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第二条（节选）　在四川省行政区域内从事商品生产、经营或者提供服务（以下所称商品包括服务）的自然人、法人和非法人组织（以下统称经营者）在生产经营活动中，应当遵循自愿、平等、公平、诚信的原则，
同一记录办理事项核对
-/
def check_4b3d5bda42de_2 : Rule :=
  ⟨"在四川省行政区域内从事商品生产、经营或者提供服务（以下所称商品包括服务）的自然人、法人和非法人组织（以下统称经营者）在生产经营活动中，应当", false, .actFollow, "自愿、平等、公平、诚信的原则"⟩
theorem rule_4b3d5bda42de_2 (e : Evidence) :
    review check_4b3d5bda42de_2 e = .matched ↔ backed check_4b3d5bda42de_2 e :=
  matched_iff check_4b3d5bda42de_2 e
example : tests check_4b3d5bda42de_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第七条（节选）　经营者应当落实主体责任，
同一记录办理事项核对
-/
def check_4b3d5bda42de_7 : Rule :=
  ⟨"经营者应当", false, .actImplement, "主体责任"⟩
theorem rule_4b3d5bda42de_7 (e : Evidence) :
    review check_4b3d5bda42de_7 e = .matched ↔ backed check_4b3d5bda42de_7 e :=
  matched_iff check_4b3d5bda42de_7 e
example : tests check_4b3d5bda42de_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第二十二条（节选）　经营者利用网络从事生产经营活动，应当遵守法律法规和商业道德，
同一记录办理事项核对
-/
def check_4b3d5bda42de_22 : Rule :=
  ⟨"经营者利用网络从事生产经营活动，应当", false, .actObserve, "法律法规和商业道德"⟩
theorem rule_4b3d5bda42de_22 (e : Evidence) :
    review check_4b3d5bda42de_22 e = .matched ↔ backed check_4b3d5bda42de_22 e :=
  matched_iff check_4b3d5bda42de_22 e
example : tests check_4b3d5bda42de_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第二十八条（节选）　重点排污单位应当接受社会监督，
同一记录办理事项核对
-/
def check_2776517efd7d_28 : Rule :=
  ⟨"重点排污单位应当", false, .actUndergo, "社会监督"⟩
theorem rule_2776517efd7d_28 (e : Evidence) :
    review check_2776517efd7d_28 e = .matched ↔ backed check_2776517efd7d_28 e :=
  matched_iff check_2776517efd7d_28 e
example : tests check_2776517efd7d_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第三十八条（节选）　依法收缴的假冒伪劣或者禁止流通的物品需要销毁的，应当采取符合生态环境保护规定的方式销毁，
同一记录办理事项核对
-/
def check_4c3f3d7c25e8_38 : Rule :=
  ⟨"依法收缴的假冒伪劣或者禁止流通的物品需要销毁的，应当", false, .actTake, "符合生态环境保护规定的方式销毁"⟩
theorem rule_4c3f3d7c25e8_38 (e : Evidence) :
    review check_4c3f3d7c25e8_38 e = .matched ↔ backed check_4c3f3d7c25e8_38 e :=
  matched_iff check_4c3f3d7c25e8_38 e
example : tests check_4c3f3d7c25e8_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第八条（节选）　公开招标应当发布招标公告。
同一记录办理事项核对
-/
def check_14484e8f536d_8 : Rule :=
  ⟨"公开招标应当", false, .actIssue, "招标公告"⟩
theorem rule_14484e8f536d_8 (e : Evidence) :
    review check_14484e8f536d_8 e = .matched ↔ backed check_14484e8f536d_8 e :=
  matched_iff check_14484e8f536d_8 e
example : tests check_14484e8f536d_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第三条（节选）　房屋征收与补偿应当遵循决策科学民主，
同一记录办理事项核对
-/
def check_22082081f069_3 : Rule :=
  ⟨"房屋征收与补偿应当", false, .actFollow, "决策科学民主"⟩
theorem rule_22082081f069_3 (e : Evidence) :
    review check_22082081f069_3 e = .matched ↔ backed check_22082081f069_3 e :=
  matched_iff check_22082081f069_3 e
example : tests check_22082081f069_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第十四条（节选）　查处土地违法案件的程序，应当遵守《中华人民共和国行政处罚法》等有关法律的规定。
同一记录办理事项核对
-/
def check_adafe324f6f5_14 : Rule :=
  ⟨"查处土地违法案件的程序，应当", false, .actObserve, "《中华人民共和国行政处罚法》等有关法律的规定"⟩
theorem rule_adafe324f6f5_14 (e : Evidence) :
    review check_adafe324f6f5_14 e = .matched ↔ backed check_adafe324f6f5_14 e :=
  matched_iff check_adafe324f6f5_14 e
example : tests check_adafe324f6f5_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第八条（节选）　古城、古迹拆迁和名称变更，管理部门、所有权单位或者个人应当告知同级人民政府负责地方志工作的机构，
同一记录办理事项核对
-/
def check_aae3b2e48026_8 : Rule :=
  ⟨"古城、古迹拆迁和名称变更，管理部门、所有权单位或者个人应当", false, .actInform, "同级人民政府负责地方志工作的机构"⟩
theorem rule_aae3b2e48026_8 (e : Evidence) :
    review check_aae3b2e48026_8 e = .matched ↔ backed check_aae3b2e48026_8 e :=
  matched_iff check_aae3b2e48026_8 e
example : tests check_aae3b2e48026_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第三十四条（节选）　责任区责任人应当履行责任书规定的义务，
同一记录办理事项核对
-/
def check_3b3cf57934b0_34 : Rule :=
  ⟨"责任区责任人应当", false, .actFulfill, "责任书规定的义务"⟩
theorem rule_3b3cf57934b0_34 (e : Evidence) :
    review check_3b3cf57934b0_34 e = .matched ↔ backed check_3b3cf57934b0_34 e :=
  matched_iff check_3b3cf57934b0_34 e
example : tests check_3b3cf57934b0_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第五十二条（节选）　城镇街道两侧、繁华地区及人流密集地区，应当设置垃圾分类收集容器。
同一记录办理事项核对
-/
def check_3b3cf57934b0_52 : Rule :=
  ⟨"城镇街道两侧、繁华地区及人流密集地区，应当", false, .actSetUp, "垃圾分类收集容器"⟩
theorem rule_3b3cf57934b0_52 (e : Evidence) :
    review check_3b3cf57934b0_52 e = .matched ↔ backed check_3b3cf57934b0_52 e :=
  matched_iff check_3b3cf57934b0_52 e
example : tests check_3b3cf57934b0_52 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第五条（节选）　基层法律服务所和基层法律服务工作者应当接受国家、社会和当事人的监督。
同一记录办理事项核对
-/
def check_fa60f12b1b44_5 : Rule :=
  ⟨"基层法律服务所和基层法律服务工作者应当", false, .actUndergo, "国家、社会和当事人的监督"⟩
theorem rule_fa60f12b1b44_5 (e : Evidence) :
    review check_fa60f12b1b44_5 e = .matched ↔ backed check_fa60f12b1b44_5 e :=
  matched_iff check_fa60f12b1b44_5 e
example : tests check_fa60f12b1b44_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第十一条（节选）　项目法人或者项目主管部门应当编制实物调查细则及工作方案，
同一记录办理事项核对
-/
def check_eec87d4dc73c_11 : Rule :=
  ⟨"项目法人或者项目主管部门应当", false, .actPrepare, "实物调查细则及工作方案"⟩
theorem rule_eec87d4dc73c_11 (e : Evidence) :
    review check_eec87d4dc73c_11 e = .matched ↔ backed check_eec87d4dc73c_11 e :=
  matched_iff check_eec87d4dc73c_11 e
example : tests check_eec87d4dc73c_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第二十四条（节选）　履行监护责任的寄养、助养机构或者家庭，应当履行家庭教育义务。
同一记录办理事项核对
-/
def check_d190300b76ac_24 : Rule :=
  ⟨"履行监护责任的寄养、助养机构或者家庭，应当", false, .actFulfill, "家庭教育义务"⟩
theorem rule_d190300b76ac_24 (e : Evidence) :
    review check_d190300b76ac_24 e = .matched ↔ backed check_d190300b76ac_24 e :=
  matched_iff check_d190300b76ac_24 e
example : tests check_d190300b76ac_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第四条（节选）　射钉器材安全管理工作应当遵循预防为主、防治结合、综合治理的方针，
同一记录办理事项核对
-/
def check_2ec83db58aa3_4 : Rule :=
  ⟨"射钉器材安全管理工作应当", false, .actFollow, "预防为主、防治结合、综合治理的方针"⟩
theorem rule_2ec83db58aa3_4 (e : Evidence) :
    review check_2ec83db58aa3_4 e = .matched ↔ backed check_2ec83db58aa3_4 e :=
  matched_iff check_2ec83db58aa3_4 e
example : tests check_2ec83db58aa3_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第十六条（节选）　地方各级人民政府、人民法院、人民检察院，应当落实普法责任，
同一记录办理事项核对
-/
def check_2ec83db58aa3_16 : Rule :=
  ⟨"地方各级人民政府、人民法院、人民检察院，应当", false, .actImplement, "普法责任"⟩
theorem rule_2ec83db58aa3_16 (e : Evidence) :
    review check_2ec83db58aa3_16 e = .matched ↔ backed check_2ec83db58aa3_16 e :=
  matched_iff check_2ec83db58aa3_16 e
example : tests check_2ec83db58aa3_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第二条（节选）　四川省行政区域内企业、事业单位、社会团体、社会服务机构、基金会、律师事务所、会计师事务所等组织和有雇工的个体工商户（以下称用人单位）应当参加工伤保险，
同一记录办理事项核对
-/
def check_0b3ea3538ae3_2 : Rule :=
  ⟨"四川省行政区域内企业、事业单位、社会团体、社会服务机构、基金会、律师事务所、会计师事务所等组织和有雇工的个体工商户（以下称用人单位）应当", false, .actAttend, "工伤保险"⟩
theorem rule_0b3ea3538ae3_2 (e : Evidence) :
    review check_0b3ea3538ae3_2 e = .matched ↔ backed check_0b3ea3538ae3_2 e :=
  matched_iff check_0b3ea3538ae3_2 e
example : tests check_0b3ea3538ae3_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第二十七条（节选）　全部使用国有资金投资或者以国有资金投资为主的建设工程项目应当执行国家和省统一制定的各类定额及计价规则，
同一记录办理事项核对
-/
def check_c7d575a98049_27 : Rule :=
  ⟨"全部使用国有资金投资或者以国有资金投资为主的建设工程项目应当", false, .actExecute, "国家和省统一制定的各类定额及计价规则"⟩
theorem rule_c7d575a98049_27 (e : Evidence) :
    review check_c7d575a98049_27 e = .matched ↔ backed check_c7d575a98049_27 e :=
  matched_iff check_c7d575a98049_27 e
example : tests check_c7d575a98049_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第二十八条（节选）　在建筑活动中执行定额，编制工程预算、结算、编审工程标底、确定工程中标价等，应当接受住房城乡建设主管部门的监督检查。
同一记录办理事项核对
-/
def check_c7d575a98049_28 : Rule :=
  ⟨"在建筑活动中执行定额，编制工程预算、结算、编审工程标底、确定工程中标价等，应当", false, .actUndergo, "住房城乡建设主管部门的监督检查"⟩
theorem rule_c7d575a98049_28 (e : Evidence) :
    review check_c7d575a98049_28 e = .matched ↔ backed check_c7d575a98049_28 e :=
  matched_iff check_c7d575a98049_28 e
example : tests check_c7d575a98049_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第三十一条（节选）　新建、扩建、改建的建设工程，建设单位应当接受建设工程质量监督机构的监督管理。
同一记录办理事项核对
-/
def check_c7d575a98049_31 : Rule :=
  ⟨"新建、扩建、改建的建设工程，建设单位应当", false, .actUndergo, "建设工程质量监督机构的监督管理"⟩
theorem rule_c7d575a98049_31 (e : Evidence) :
    review check_c7d575a98049_31 e = .matched ↔ backed check_c7d575a98049_31 e :=
  matched_iff check_c7d575a98049_31 e
example : tests check_c7d575a98049_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第四条（节选）　志愿服务活动应当遵循自愿、无偿、平等、诚信、合法的原则。
同一记录办理事项核对
-/
def check_1daca8618902_4 : Rule :=
  ⟨"志愿服务活动应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_1daca8618902_4 (e : Evidence) :
    review check_1daca8618902_4 e = .matched ↔ backed check_1daca8618902_4 e :=
  matched_iff check_1daca8618902_4 e
example : tests check_1daca8618902_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第十二条（节选）　审计机关应当遵循公开、公平、公正的原则依法选择参与政府投资建设项目审计工作的社会中介机构。
同一记录办理事项核对
-/
def check_cf9894ad5548_12 : Rule :=
  ⟨"审计机关应当", false, .actFollow, "公开、公平、公正的原则依法选择参与政府投资建设项目审计工作的社会中介机构"⟩
theorem rule_cf9894ad5548_12 (e : Evidence) :
    review check_cf9894ad5548_12 e = .matched ↔ backed check_cf9894ad5548_12 e :=
  matched_iff check_cf9894ad5548_12 e
example : tests check_cf9894ad5548_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第七十三条（节选）　制定或者调整利用公共资源建设的景区的门票以及景区内的游览场所、交通运输服务等另行收费项目的价格时，应当开展价格、成本调查，
同一记录办理事项核对
-/
def check_c49cfdfca5ba_73 : Rule :=
  ⟨"制定或者调整利用公共资源建设的景区的门票以及景区内的游览场所、交通运输服务等另行收费项目的价格时，应当", false, .actCarryOut, "价格、成本调查"⟩
theorem rule_c49cfdfca5ba_73 (e : Evidence) :
    review check_c49cfdfca5ba_73 e = .matched ↔ backed check_c49cfdfca5ba_73 e :=
  matched_iff check_c49cfdfca5ba_73 e
example : tests check_c49cfdfca5ba_73 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第二十九条（节选）　承担建筑工程施工的企业和技术工匠，必须遵守有关施工技术规程和规范，
同一记录办理事项核对
-/
def check_2ae89507143a_29 : Rule :=
  ⟨"承担建筑工程施工的企业和技术工匠，必须", false, .actObserve, "有关施工技术规程和规范"⟩
theorem rule_2ae89507143a_29 (e : Evidence) :
    review check_2ae89507143a_29 e = .matched ↔ backed check_2ae89507143a_29 e :=
  matched_iff check_2ae89507143a_29 e
example : tests check_2ae89507143a_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第十四条（节选）　对于进入民用机场围界内的任何鸟禽、牲畜，机场管理机构应当采取驱赶或击毙等措施。
同一记录办理事项核对
-/
def check_1547c0c6a78f_14 : Rule :=
  ⟨"对于进入民用机场围界内的任何鸟禽、牲畜，机场管理机构应当", false, .actTake, "驱赶或击毙等措施"⟩
theorem rule_1547c0c6a78f_14 (e : Evidence) :
    review check_1547c0c6a78f_14 e = .matched ↔ backed check_1547c0c6a78f_14 e :=
  matched_iff check_1547c0c6a78f_14 e
example : tests check_1547c0c6a78f_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第三十一条（节选）　渡口应当设置安全通道，
同一记录办理事项核对
-/
def check_034771c40f9d_31 : Rule :=
  ⟨"渡口应当", false, .actSetUp, "安全通道"⟩
theorem rule_034771c40f9d_31 (e : Evidence) :
    review check_034771c40f9d_31 e = .matched ↔ backed check_034771c40f9d_31 e :=
  matched_iff check_034771c40f9d_31 e
example : tests check_034771c40f9d_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第四十三条（节选）　对检查中发现的安全隐患和作出的处理决定，应当通知当事人，
同一记录办理事项核对
-/
def check_034771c40f9d_43 : Rule :=
  ⟨"对检查中发现的安全隐患和作出的处理决定，应当", false, .actNotify, "当事人"⟩
theorem rule_034771c40f9d_43 (e : Evidence) :
    review check_034771c40f9d_43 e = .matched ↔ backed check_034771c40f9d_43 e :=
  matched_iff check_034771c40f9d_43 e
example : tests check_034771c40f9d_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第四十五条（节选）　与取用水相关的规划和建设项目应当开展节水评价，
同一记录办理事项核对
-/
def check_f870708159c4_45 : Rule :=
  ⟨"与取用水相关的规划和建设项目应当", false, .actCarryOut, "节水评价"⟩
theorem rule_f870708159c4_45 (e : Evidence) :
    review check_f870708159c4_45 e = .matched ↔ backed check_f870708159c4_45 e :=
  matched_iff check_f870708159c4_45 e
example : tests check_f870708159c4_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第二十六条（节选）　重点排污单位应当接受社会监督，
同一记录办理事项核对
-/
def check_faf4e3e98b56_26 : Rule :=
  ⟨"重点排污单位应当", false, .actUndergo, "社会监督"⟩
theorem rule_faf4e3e98b56_26 (e : Evidence) :
    review check_faf4e3e98b56_26 e = .matched ↔ backed check_faf4e3e98b56_26 e :=
  matched_iff check_faf4e3e98b56_26 e
example : tests check_faf4e3e98b56_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第五十五条（节选）　从事河道采砂的单位或者个人应当遵循河道采砂许可证规定的范围、作业方式等要求，
同一记录办理事项核对
-/
def check_faf4e3e98b56_55 : Rule :=
  ⟨"从事河道采砂的单位或者个人应当", false, .actFollow, "河道采砂许可证规定的范围、作业方式等要求"⟩
theorem rule_faf4e3e98b56_55 (e : Evidence) :
    review check_faf4e3e98b56_55 e = .matched ↔ backed check_faf4e3e98b56_55 e :=
  matched_iff check_faf4e3e98b56_55 e
example : tests check_faf4e3e98b56_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第四条（节选）　经营者与消费者进行交易，应当遵循自愿、平等、公平、诚实信用的原则。
同一记录办理事项核对
-/
def check_4ba3cd5029e6_4 : Rule :=
  ⟨"经营者与消费者进行交易，应当", false, .actFollow, "自愿、平等、公平、诚实信用的原则"⟩
theorem rule_4ba3cd5029e6_4 (e : Evidence) :
    review check_4ba3cd5029e6_4 e = .matched ↔ backed check_4ba3cd5029e6_4 e :=
  matched_iff check_4ba3cd5029e6_4 e
example : tests check_4ba3cd5029e6_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第十三条（节选）　办案机关提出涉案财物价格鉴证时，应当出具价格鉴证委托书，
同一记录办理事项核对
-/
def check_c5d6f5f885ee_13 : Rule :=
  ⟨"办案机关提出涉案财物价格鉴证时，应当", false, .actProvide, "价格鉴证委托书"⟩
theorem rule_c5d6f5f885ee_13 (e : Evidence) :
    review check_c5d6f5f885ee_13 e = .matched ↔ backed check_c5d6f5f885ee_13 e :=
  matched_iff check_c5d6f5f885ee_13 e
example : tests check_c5d6f5f885ee_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第四十四条（节选）　社区卫生服务中心、乡镇卫生院应当完善家庭医生签约服务，
同一记录办理事项核对
-/
def check_8e0aa98900ac_44 : Rule :=
  ⟨"社区卫生服务中心、乡镇卫生院应当", false, .actImprove, "家庭医生签约服务"⟩
theorem rule_8e0aa98900ac_44 (e : Evidence) :
    review check_8e0aa98900ac_44 e = .matched ↔ backed check_8e0aa98900ac_44 e :=
  matched_iff check_8e0aa98900ac_44 e
example : tests check_8e0aa98900ac_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第七十三条（节选）　重点排污单位应当接受社会监督，
同一记录办理事项核对
-/
def check_e344322d1fe5_73 : Rule :=
  ⟨"重点排污单位应当", false, .actUndergo, "社会监督"⟩
theorem rule_e344322d1fe5_73 (e : Evidence) :
    review check_e344322d1fe5_73 e = .matched ↔ backed check_e344322d1fe5_73 e :=
  matched_iff check_e344322d1fe5_73 e
example : tests check_e344322d1fe5_73 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文节选
第十八条（节选）　盐业主管部门和市场监管部门在依法履行监督检查职责过程中应当开展必要的行政指导，
同一记录办理事项核对
-/
def check_1e9cd5f54d14_18 : Rule :=
  ⟨"盐业主管部门和市场监管部门在依法履行监督检查职责过程中应当", false, .actCarryOut, "必要的行政指导"⟩
theorem rule_1e9cd5f54d14_18 (e : Evidence) :
    review check_1e9cd5f54d14_18 e = .matched ↔ backed check_1e9cd5f54d14_18 e :=
  matched_iff check_1e9cd5f54d14_18 e
example : tests check_1e9cd5f54d14_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第二十二条（节选）　纳入补充目录的公共信用信息应当明确具体行为、公开属性、共享范围、归集来源和渠道、更新频次等内容。
同一记录办理事项核对
-/
def check_cce8bf4aba01_22 : Rule :=
  ⟨"纳入补充目录的公共信用信息应当", false, .actSpecify, "具体行为、公开属性、共享范围、归集来源和渠道、更新频次等内容"⟩
theorem rule_cce8bf4aba01_22 (e : Evidence) :
    review check_cce8bf4aba01_22 e = .matched ↔ backed check_cce8bf4aba01_22 e :=
  matched_iff check_cce8bf4aba01_22 e
example : tests check_cce8bf4aba01_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第十四条（节选）　公路、铁路、水路、航空等交通运输经营单位以及邮政、快递、物流等经营单位应当采取播放禁毒宣传视频、发放禁毒宣传资料、张贴禁毒标语、设立禁毒警示标志、公布举报方式等措施开展禁毒宣传。
同一记录办理事项核对
-/
def check_7458e3c7f8a3_14 : Rule :=
  ⟨"公路、铁路、水路、航空等交通运输经营单位以及邮政、快递、物流等经营单位应当", false, .actTake, "播放禁毒宣传视频、发放禁毒宣传资料、张贴禁毒标语、设立禁毒警示标志、公布举报方式等措施开展禁毒宣传"⟩
theorem rule_7458e3c7f8a3_14 (e : Evidence) :
    review check_7458e3c7f8a3_14 e = .matched ↔ backed check_7458e3c7f8a3_14 e :=
  matched_iff check_7458e3c7f8a3_14 e
example : tests check_7458e3c7f8a3_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第九条（节选）　县级以上地方红十字会应当设立理事会、监事会。
同一记录办理事项核对
-/
def check_1228c84fcc44_9 : Rule :=
  ⟨"县级以上地方红十字会应当", false, .actCreate, "理事会、监事会"⟩
theorem rule_1228c84fcc44_9 (e : Evidence) :
    review check_1228c84fcc44_9 e = .matched ↔ backed check_1228c84fcc44_9 e :=
  matched_iff check_1228c84fcc44_9 e
example : tests check_1228c84fcc44_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第二十五条（节选）　采伐木竹必须申请采伐许可证，
同一记录办理事项核对
-/
def check_1da57659e7a6_25 : Rule :=
  ⟨"采伐木竹必须", false, .actApplyFor, "采伐许可证"⟩
theorem rule_1da57659e7a6_25 (e : Evidence) :
    review check_1da57659e7a6_25 e = .matched ↔ backed check_1da57659e7a6_25 e :=
  matched_iff check_1da57659e7a6_25 e
example : tests check_1da57659e7a6_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第二十五条（节选）　商品交易市场和大型商场应当设置公平秤、尺等计量器具。
同一记录办理事项核对
-/
def check_1cb93e0d50bb_25 : Rule :=
  ⟨"商品交易市场和大型商场应当", false, .actSetUp, "公平秤、尺等计量器具"⟩
theorem rule_1cb93e0d50bb_25 (e : Evidence) :
    review check_1cb93e0d50bb_25 e = .matched ↔ backed check_1cb93e0d50bb_25 e :=
  matched_iff check_1cb93e0d50bb_25 e
example : tests check_1cb93e0d50bb_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第五十三条（节选）　用于道路运输监督检查的专用车辆，应当设置统一的标志和示警灯。
同一记录办理事项核对
-/
def check_64d4165d6897_53 : Rule :=
  ⟨"用于道路运输监督检查的专用车辆，应当", false, .actSetUp, "统一的标志和示警灯"⟩
theorem rule_64d4165d6897_53 (e : Evidence) :
    review check_64d4165d6897_53 e = .matched ↔ backed check_64d4165d6897_53 e :=
  matched_iff check_64d4165d6897_53 e
example : tests check_64d4165d6897_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第三十一条（节选）　酒类生产经营者应当接受监督检查，
同一记录办理事项核对
-/
def check_c970b2b2d406_31 : Rule :=
  ⟨"酒类生产经营者应当", false, .actUndergo, "监督检查"⟩
theorem rule_c970b2b2d406_31 (e : Evidence) :
    review check_c970b2b2d406_31 e = .matched ↔ backed check_c970b2b2d406_31 e :=
  matched_iff check_c970b2b2d406_31 e
example : tests check_c970b2b2d406_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第三十八条（节选）　特种用途林应适时进行促进林木生长的抚育伐、卫生伐、更新伐，可以采取以充分发挥林木特定用途为目的的修枝、整形等措施，
同一记录可选事项核对
-/
def check_e5ac3e7d973e_38 : Rule :=
  ⟨"特种用途林应适时进行促进林木生长的抚育伐、卫生伐、更新伐，可以", true, .actTake, "以充分发挥林木特定用途为目的的修枝、整形等措施"⟩
theorem rule_e5ac3e7d973e_38 (e : Evidence) :
    review check_e5ac3e7d973e_38 e = .matched ↔ backed check_e5ac3e7d973e_38 e :=
  matched_iff check_e5ac3e7d973e_38 e
example : tests check_e5ac3e7d973e_38 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第十四条（节选）　县级以上地方人民政府文化主管部门应当建立非物质文化遗产濒危项目目录，
同一记录办理事项核对
-/
def check_250e377c926c_14 : Rule :=
  ⟨"县级以上地方人民政府文化主管部门应当", false, .actBuild, "非物质文化遗产濒危项目目录"⟩
theorem rule_250e377c926c_14 (e : Evidence) :
    review check_250e377c926c_14 e = .matched ↔ backed check_250e377c926c_14 e :=
  matched_iff check_250e377c926c_14 e
example : tests check_250e377c926c_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第十五条（节选）　省人民政府农业农村主管部门应当明确高标准农田分区建设重点，
同一记录办理事项核对
-/
def check_fb28649ae4bb_15 : Rule :=
  ⟨"省人民政府农业农村主管部门应当", false, .actSpecify, "高标准农田分区建设重点"⟩
theorem rule_fb28649ae4bb_15 (e : Evidence) :
    review check_fb28649ae4bb_15 e = .matched ↔ backed check_fb28649ae4bb_15 e :=
  matched_iff check_fb28649ae4bb_15 e
example : tests check_fb28649ae4bb_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第十七条（节选）　三江新区应当实施创新驱动战略，
同一记录办理事项核对
-/
def check_0f9fd624a703_17 : Rule :=
  ⟨"三江新区应当", false, .actApply, "创新驱动战略"⟩
theorem rule_0f9fd624a703_17 (e : Evidence) :
    review check_0f9fd624a703_17 e = .matched ↔ backed check_0f9fd624a703_17 e :=
  matched_iff check_0f9fd624a703_17 e
example : tests check_0f9fd624a703_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
