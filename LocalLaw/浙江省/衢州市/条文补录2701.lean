import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第六条（节选）　新闻媒体应当采取多种形式开展人大代表联络站工作的宣传报道，
明示途径核对
-/
def check_599152f2ac93_6 : Rule := ⟨"新闻媒体", .means, "采取", "多种形式", "开展人大代表联络站工作的宣传报道"⟩
theorem rule_599152f2ac93_6 (e : Evidence) :
    review check_599152f2ac93_6 e = .met ↔ fulfilled check_599152f2ac93_6 e :=
  met_iff check_599152f2ac93_6 e
example : tests check_599152f2ac93_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第二十六条（节选）　市、县（市、区）人民政府及其经济和信息化、财政、审计等有关部门应当通过预算管理、绩效考核、审计监督、督查和巡视等措施，建立国家机关、事业单位、国有企业及时兑付企业账款的长效机制和约束惩戒机制，
明示途径核对
-/
def check_99ca78556179_26 : Rule := ⟨"市、县（市、区）人民政府及其经济和信息化、财政、审计等有关部门", .means, "通过", "预算管理、绩效考核、审计监督、督查和巡视等措施", "建立国家机关、事业单位、国有企业及时兑付企业账款的长效机制和约束惩戒机制"⟩
theorem rule_99ca78556179_26 (e : Evidence) :
    review check_99ca78556179_26 e = .met ↔ fulfilled check_99ca78556179_26 e :=
  met_iff check_99ca78556179_26 e
example : tests check_99ca78556179_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第三十条（节选）　行政执法部门实施行政处罚时，应当按照教育与处罚相结合原则，推行告知、提醒、劝导等执法方式，
遵照依据核对
-/
def check_99ca78556179_30 : Rule := ⟨"行政执法部门实施行政处罚时，", .source, "按照", "教育与处罚相结合原则", "推行告知、提醒、劝导等执法方式"⟩
theorem rule_99ca78556179_30 (e : Evidence) :
    review check_99ca78556179_30 e = .met ↔ fulfilled check_99ca78556179_30 e :=
  met_iff check_99ca78556179_30 e
example : tests check_99ca78556179_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当按照特色化、差异化要求，对历史文化街区进行业态策划，
遵照依据核对
-/
def check_4b0f51f78fb4_37 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "特色化、差异化要求", "对历史文化街区进行业态策划"⟩
theorem rule_4b0f51f78fb4_37 (e : Evidence) :
    review check_4b0f51f78fb4_37 e = .met ↔ fulfilled check_4b0f51f78fb4_37 e :=
  met_iff check_4b0f51f78fb4_37 e
example : tests check_4b0f51f78fb4_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第十五条（节选）　市、县（市、区）新闻单位应当通过各类媒体平台，采用烂柯围棋文化研究成果发布、围棋赛事直播和开设围棋专题专栏等形式，
明示途径核对
-/
def check_1c458dddcc82_15 : Rule := ⟨"市、县（市、区）新闻单位", .means, "通过", "各类媒体平台", "采用烂柯围棋文化研究成果发布、围棋赛事直播和开设围棋专题专栏等形式"⟩
theorem rule_1c458dddcc82_15 (e : Evidence) :
    review check_1c458dddcc82_15 e = .met ↔ fulfilled check_1c458dddcc82_15 e :=
  met_iff check_1c458dddcc82_15 e
example : tests check_1c458dddcc82_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第十条（节选）　国家机关、企业事业单位、学校、新闻媒体、行业协会和其他社会组织应当通过各种形式开展电动自行车文明驾驶、道路交通安全法律法规等教育宣传活动，
明示途径核对
-/
def check_1fa2ea23285b_10 : Rule := ⟨"国家机关、企业事业单位、学校、新闻媒体、行业协会和其他社会组织", .means, "通过", "各种形式", "开展电动自行车文明驾驶、道路交通安全法律法规等教育宣传活动"⟩
theorem rule_1fa2ea23285b_10 (e : Evidence) :
    review check_1fa2ea23285b_10 e = .met ↔ fulfilled check_1fa2ea23285b_10 e :=
  met_iff check_1fa2ea23285b_10 e
example : tests check_1fa2ea23285b_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第三十一条（节选）　报刊杂志、广播电视、网络等新闻媒体和户外广告设施经营管理单位，应当通过开办文明行为宣传栏目、专题节目和刊登、播出文明行为公益广告等形式，开展文明行为宣传教育活动。
明示途径核对
-/
def check_96feec3a0e45_31 : Rule := ⟨"报刊杂志、广播电视、网络等新闻媒体和户外广告设施经营管理单位，", .means, "通过", "开办文明行为宣传栏目、专题节目和刊登、播出文明行为公益广告等形式", "开展文明行为宣传教育活动"⟩
theorem rule_96feec3a0e45_31 (e : Evidence) :
    review check_96feec3a0e45_31 e = .met ↔ fulfilled check_96feec3a0e45_31 e :=
  met_iff check_96feec3a0e45_31 e
example : tests check_96feec3a0e45_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第二十六条（节选）　市、县（市、区）人民政府及其有关部门应当通过支持产品研发和成果转化、优化产业发展市场环境等方式，推动科技助残产品产业发展。
明示途径核对
-/
def check_fd92070b0ad0_26 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .means, "通过", "支持产品研发和成果转化、优化产业发展市场环境等方式", "推动科技助残产品产业发展"⟩
theorem rule_fd92070b0ad0_26 (e : Evidence) :
    review check_fd92070b0ad0_26 e = .met ↔ fulfilled check_fd92070b0ad0_26 e :=
  met_iff check_fd92070b0ad0_26 e
example : tests check_fd92070b0ad0_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
