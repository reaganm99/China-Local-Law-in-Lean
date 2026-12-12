import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第二十八条（节选）　被检查、视察单位应当如实向代表汇报情况，
如实提供
-/
def check_880eefcdc7c9_28 : Rule := ⟨.truthful, "被检查、视察单位", "如实", "向代表汇报情况"⟩
theorem rule_880eefcdc7c9_28 (e : Evidence) :
    review check_880eefcdc7c9_28 e = .complete ↔ fulfilled check_880eefcdc7c9_28 e :=
  complete_iff check_880eefcdc7c9_28 e
example : tests check_880eefcdc7c9_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第十条（节选）　分组会议审议过程中，有重大意见分歧或者其他重要情况的，召集人应当及时向常务委员会秘书长报告。
及时办理
-/
def check_75b84e53d7f9_10 : Rule := ⟨.time, "分组会议审议过程中，有重大意见分歧或者其他重要情况的，召集人", "及时", "向常务委员会秘书长报告"⟩
theorem rule_75b84e53d7f9_10 (e : Evidence) :
    review check_75b84e53d7f9_10 e = .complete ↔ fulfilled check_75b84e53d7f9_10 e :=
  complete_iff check_75b84e53d7f9_10 e
example : tests check_75b84e53d7f9_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第三十七条（节选）　专题询问提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_75b84e53d7f9_37 : Rule := ⟨.time, "专题询问提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_75b84e53d7f9_37 (e : Evidence) :
    review check_75b84e53d7f9_37 e = .complete ↔ fulfilled check_75b84e53d7f9_37 e :=
  complete_iff check_75b84e53d7f9_37 e
example : tests check_75b84e53d7f9_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第二十四条（节选）　列席人员应当按时参加会议，
按时办理
-/
def check_6dfd6f3d15ff_24 : Rule := ⟨.time, "列席人员", "按时", "参加会议"⟩
theorem rule_6dfd6f3d15ff_24 (e : Evidence) :
    review check_6dfd6f3d15ff_24 e = .complete ↔ fulfilled check_6dfd6f3d15ff_24 e :=
  complete_iff check_6dfd6f3d15ff_24 e
example : tests check_6dfd6f3d15ff_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第十三条（节选）　对不能确定是否属于固体废物的物质，应当根据有关规定开展固体废物鉴别工作。
依指定依据办理
-/
def check_ed87aab0dcb2_13 : Rule := ⟨.basis, "对不能确定是否属于固体废物的物质，", "根据有关规定", "开展固体废物鉴别工作"⟩
theorem rule_ed87aab0dcb2_13 (e : Evidence) :
    review check_ed87aab0dcb2_13 e = .complete ↔ fulfilled check_ed87aab0dcb2_13 e :=
  complete_iff check_ed87aab0dcb2_13 e
example : tests check_ed87aab0dcb2_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会制定、修改、废止的法规和对法规作出的立法解释公布后，法规文本以及草案说明、审议结果报告等，应当及时在常务委员会公报和《朔州日报》上刊登，
及时办理
-/
def check_c616770fb9e7_68 : Rule := ⟨.time, "市人民代表大会及其常务委员会制定、修改、废止的法规和对法规作出的立法解释公布后，法规文本以及草案说明、审议结果报告等，", "及时", "在常务委员会公报和《朔州日报》上刊登"⟩
theorem rule_c616770fb9e7_68 (e : Evidence) :
    review check_c616770fb9e7_68 e = .complete ↔ fulfilled check_c616770fb9e7_68 e :=
  complete_iff check_c616770fb9e7_68 e
example : tests check_c616770fb9e7_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第八条（节选）　市、县（市、区）人民政府环境卫生主管部门和其他负有监督管理职责的部门应当向社会公布举报和投诉方式，
社会公开
-/
def check_266a91480f88_8 : Rule := ⟨.publicNotice, "市、县（市、区）人民政府环境卫生主管部门和其他负有监督管理职责的部门", "向社会", "公布举报和投诉方式"⟩
theorem rule_266a91480f88_8 (e : Evidence) :
    review check_266a91480f88_8 e = .complete ↔ fulfilled check_266a91480f88_8 e :=
  complete_iff check_266a91480f88_8 e
example : tests check_266a91480f88_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第十九条（节选）　市、县（市、区）生态环境主管部门应当会同有关部门对机动车和非道路移动机械排气污染防治进行监督管理。
会同办理
-/
def check_65fbfef5b1cd_19 : Rule := ⟨.joint, "市、县（市、区）生态环境主管部门", "会同有关部门", "对机动车和非道路移动机械排气污染防治进行监督管理"⟩
theorem rule_65fbfef5b1cd_19 (e : Evidence) :
    review check_65fbfef5b1cd_19 e = .complete ↔ fulfilled check_65fbfef5b1cd_19 e :=
  complete_iff check_65fbfef5b1cd_19 e
example : tests check_65fbfef5b1cd_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第十六条（节选）　发现安全隐患应当立即采取控制措施，
立即办理
-/
def check_f3dfb5f6dd55_16 : Rule := ⟨.time, "发现安全隐患", "立即", "采取控制措施"⟩
theorem rule_f3dfb5f6dd55_16 (e : Evidence) :
    review check_f3dfb5f6dd55_16 e = .complete ↔ fulfilled check_f3dfb5f6dd55_16 e :=
  complete_iff check_f3dfb5f6dd55_16 e
example : tests check_f3dfb5f6dd55_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第十条（节选）　对在桑干河流域生态修复与保护工作中作出突出贡献的单位和个人，市、县（市、区）人民政府应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_adbd0f335c7d_10 : Rule := ⟨.basis, "对在桑干河流域生态修复与保护工作中作出突出贡献的单位和个人，市、县（市、区）人民政府", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_adbd0f335c7d_10 (e : Evidence) :
    review check_adbd0f335c7d_10 e = .complete ↔ fulfilled check_adbd0f335c7d_10 e :=
  complete_iff check_adbd0f335c7d_10 e
example : tests check_adbd0f335c7d_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第三十三条（节选）　市、县（市、区）人民政府水行政主管部门应当会同发展和改革、规划和自然资源、能源等部门加强地下水超采区综合治理，
会同办理
-/
def check_adbd0f335c7d_33 : Rule := ⟨.joint, "市、县（市、区）人民政府水行政主管部门", "会同发展和改革、规划和自然资源、能源等部门", "加强地下水超采区综合治理"⟩
theorem rule_adbd0f335c7d_33 (e : Evidence) :
    review check_adbd0f335c7d_33 e = .complete ↔ fulfilled check_adbd0f335c7d_33 e :=
  complete_iff check_adbd0f335c7d_33 e
example : tests check_adbd0f335c7d_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第四十七条（节选）　市、县（市、区）人民政府应当定期向本级人民代表大会常务委员会报告桑干河流域生态修复与保护工作情况。
周期办理
-/
def check_adbd0f335c7d_47 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "向本级人民代表大会常务委员会报告桑干河流域生态修复与保护工作情况"⟩
theorem rule_adbd0f335c7d_47 (e : Evidence) :
    review check_adbd0f335c7d_47 e = .complete ↔ fulfilled check_adbd0f335c7d_47 e :=
  complete_iff check_adbd0f335c7d_47 e
example : tests check_adbd0f335c7d_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第十三条（节选）　因各类建设项目占用林地减少的公益林林地面积，应当按照国家和省有关规定进行调整补充。
依指定依据办理
-/
def check_dc6d3b0dbf17_13 : Rule := ⟨.basis, "因各类建设项目占用林地减少的公益林林地面积，", "按照国家和省有关规定", "进行调整补充"⟩
theorem rule_dc6d3b0dbf17_13 (e : Evidence) :
    review check_dc6d3b0dbf17_13 e = .complete ↔ fulfilled check_dc6d3b0dbf17_13 e :=
  complete_iff check_dc6d3b0dbf17_13 e
example : tests check_dc6d3b0dbf17_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第十七条（节选）　建设活动结束后应当及时清理场地，
及时办理
-/
def check_e0fcf0415bfe_17 : Rule := ⟨.time, "建设活动结束后", "及时", "清理场地"⟩
theorem rule_e0fcf0415bfe_17 (e : Evidence) :
    review check_e0fcf0415bfe_17 e = .complete ↔ fulfilled check_e0fcf0415bfe_17 e :=
  complete_iff check_e0fcf0415bfe_17 e
example : tests check_e0fcf0415bfe_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第三十九条（节选）　公安机关交通管理部门扣留电动自行车，应当当场出具凭证，
当场办理
-/
def check_1ccf96265737_39 : Rule := ⟨.time, "公安机关交通管理部门扣留电动自行车，", "当场", "出具凭证"⟩
theorem rule_1ccf96265737_39 (e : Evidence) :
    review check_1ccf96265737_39 e = .complete ↔ fulfilled check_1ccf96265737_39 e :=
  complete_iff check_1ccf96265737_39 e
example : tests check_1ccf96265737_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第十条（节选）　对在神头泉域水资源保护和管理工作中做出突出贡献的单位和个人，应当按照国家和省有关规定给予表彰或者奖励。
依指定依据办理
-/
def check_06ea2ab4fc2d_10 : Rule := ⟨.basis, "对在神头泉域水资源保护和管理工作中做出突出贡献的单位和个人，", "按照国家和省有关规定", "给予表彰或者奖励"⟩
theorem rule_06ea2ab4fc2d_10 (e : Evidence) :
    review check_06ea2ab4fc2d_10 e = .complete ↔ fulfilled check_06ea2ab4fc2d_10 e :=
  complete_iff check_06ea2ab4fc2d_10 e
example : tests check_06ea2ab4fc2d_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第十二条（节选）　市人民政府水行政主管部门应当会同有关部门编制神头泉域水资源保护规划和保护方案，
会同办理
-/
def check_06ea2ab4fc2d_12 : Rule := ⟨.joint, "市人民政府水行政主管部门", "会同有关部门", "编制神头泉域水资源保护规划和保护方案"⟩
theorem rule_06ea2ab4fc2d_12 (e : Evidence) :
    review check_06ea2ab4fc2d_12 e = .complete ↔ fulfilled check_06ea2ab4fc2d_12 e :=
  complete_iff check_06ea2ab4fc2d_12 e
example : tests check_06ea2ab4fc2d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第二十八条（节选）　公共供水管网覆盖区域或者有替代水源已解决供水问题的区域，市、所在县（市、区）人民政府应当及时采取关井压采措施，
及时办理
-/
def check_06ea2ab4fc2d_28 : Rule := ⟨.time, "公共供水管网覆盖区域或者有替代水源已解决供水问题的区域，市、所在县（市、区）人民政府", "及时", "采取关井压采措施"⟩
theorem rule_06ea2ab4fc2d_28 (e : Evidence) :
    review check_06ea2ab4fc2d_28 e = .complete ↔ fulfilled check_06ea2ab4fc2d_28 e :=
  complete_iff check_06ea2ab4fc2d_28 e
example : tests check_06ea2ab4fc2d_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第二十一条（节选）　辟为参观游览区的长城及古堡，出现危及长城及古堡安全的情况，其管理者或者经营者应当立即暂停使用，
立即办理
-/
def check_daef48505913_21 : Rule := ⟨.time, "辟为参观游览区的长城及古堡，出现危及长城及古堡安全的情况，其管理者或者经营者", "立即", "暂停使用"⟩
theorem rule_daef48505913_21 (e : Evidence) :
    review check_daef48505913_21 e = .complete ↔ fulfilled check_daef48505913_21 e :=
  complete_iff check_daef48505913_21 e
example : tests check_daef48505913_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第二十四条（节选）　县（市、区）人民政府文物主管部门应当定期开展长城及古堡执法巡查工作，
周期办理
-/
def check_daef48505913_24 : Rule := ⟨.period, "县（市、区）人民政府文物主管部门", "定期", "开展长城及古堡执法巡查工作"⟩
theorem rule_daef48505913_24 (e : Evidence) :
    review check_daef48505913_24 e = .complete ↔ fulfilled check_daef48505913_24 e :=
  complete_iff check_daef48505913_24 e
example : tests check_daef48505913_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第二十五条（节选）　县（市、区）人民政府文物主管部门开展执法巡查工作，应当如实做好工作记录，
如实提供
-/
def check_daef48505913_25 : Rule := ⟨.truthful, "县（市、区）人民政府文物主管部门开展执法巡查工作，", "如实", "做好工作记录"⟩
theorem rule_daef48505913_25 (e : Evidence) :
    review check_daef48505913_25 e = .complete ↔ fulfilled check_daef48505913_25 e :=
  complete_iff check_daef48505913_25 e
example : tests check_daef48505913_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
