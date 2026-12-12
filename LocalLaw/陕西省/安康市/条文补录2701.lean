import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第八条（节选）　市、县（市、区）人民政府及其相关部门应当通过多种方式开展中小学劳动教育宣传活动。
明示途径核对
-/
def check_5861900f2674_8 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .means, "通过", "多种方式", "开展中小学劳动教育宣传活动"⟩
theorem rule_5861900f2674_8 (e : Evidence) :
    review check_5861900f2674_8 e = .met ↔ fulfilled check_5861900f2674_8 e :=
  met_iff check_5861900f2674_8 e
example : tests check_5861900f2674_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第二十八条（节选）　镇坪县、平利县人民政府在编制规划时，涉及化龙山保护区的，应当与化龙山保护区总体规划和专项规划相衔接，
衔接关系核对
-/
def check_bc198767c740_28 : Rule := ⟨"镇坪县、平利县人民政府在编制规划时，涉及化龙山保护区的，", .relation, "与", "化龙山保护区总体规划和专项规划", "相衔接"⟩
theorem rule_bc198767c740_28 (e : Evidence) :
    review check_bc198767c740_28 e = .met ↔ fulfilled check_bc198767c740_28 e :=
  met_iff check_bc198767c740_28 e
example : tests check_bc198767c740_28 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第二十一条（节选）　历史文化街区保护范围内临街建筑外立面的修缮，应当按照存真复貌、修旧如旧的原则，维持原有建筑的构件以及装饰件，
遵照依据核对
-/
def check_32044757cabb_21 : Rule := ⟨"历史文化街区保护范围内临街建筑外立面的修缮，", .source, "按照", "存真复貌、修旧如旧的原则", "维持原有建筑的构件以及装饰件"⟩
theorem rule_32044757cabb_21 (e : Evidence) :
    review check_32044757cabb_21 e = .met ↔ fulfilled check_32044757cabb_21 e :=
  met_iff check_32044757cabb_21 e
example : tests check_32044757cabb_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第六十八条（节选）　市人民政府年度立法计划中的地方性法规项目应当与市人民代表大会常务委员会的立法规划、年度立法计划相衔接。
衔接关系核对
-/
def check_3ecba978946f_68 : Rule := ⟨"市人民政府年度立法计划中的地方性法规项目", .relation, "与", "市人民代表大会常务委员会的立法规划、年度立法计划", "相衔接"⟩
theorem rule_3ecba978946f_68 (e : Evidence) :
    review check_3ecba978946f_68 e = .met ↔ fulfilled check_3ecba978946f_68 e :=
  met_iff check_3ecba978946f_68 e
example : tests check_3ecba978946f_68 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第七十九条（节选）　市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_3ecba978946f_79 : Rule := ⟨"市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_3ecba978946f_79 (e : Evidence) :
    review check_3ecba978946f_79 e = .met ↔ fulfilled check_3ecba978946f_79 e :=
  met_iff check_3ecba978946f_79 e
example : tests check_3ecba978946f_79 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第八十一条（节选）　对地方性法规、政府规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_3ecba978946f_81 : Rule := ⟨"对地方性法规、政府规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_3ecba978946f_81 (e : Evidence) :
    review check_3ecba978946f_81 e = .met ↔ fulfilled check_3ecba978946f_81 e :=
  met_iff check_3ecba978946f_81 e
example : tests check_3ecba978946f_81 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第十五条（节选）　对城镇居住区配套社区养老服务设施，房地产开发项目建设条件意见书确定养老服务设施权属归政府的，建设单位应当按照约定的移交方式，将设施和有关建设资料无偿移交所在地县（市、区）民政部门，
遵照依据核对
-/
def check_7b9186209e1a_15 : Rule := ⟨"对城镇居住区配套社区养老服务设施，房地产开发项目建设条件意见书确定养老服务设施权属归政府的，建设单位", .source, "按照", "约定的移交方式", "将设施和有关建设资料无偿移交所在地县（市、区）民政部门"⟩
theorem rule_7b9186209e1a_15 (e : Evidence) :
    review check_7b9186209e1a_15 e = .met ↔ fulfilled check_7b9186209e1a_15 e :=
  met_iff check_7b9186209e1a_15 e
example : tests check_7b9186209e1a_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第十五条（节选）　汉阴县人民政府文化和旅游广电、文物、水利、农业农村、住房和城乡建设等部门应当结合各自职责，保护与凤堰梯田有关的文物、灌溉体系等物质文化遗产；
结合情形核对
-/
def check_f31e7a2909a0_15 : Rule := ⟨"汉阴县人民政府文化和旅游广电、文物、水利、农业农村、住房和城乡建设等部门", .circumstance, "结合", "各自职责", "保护与凤堰梯田有关的文物、灌溉体系等物质文化遗产"⟩
theorem rule_f31e7a2909a0_15 (e : Evidence) :
    review check_f31e7a2909a0_15 e = .met ↔ fulfilled check_f31e7a2909a0_15 e :=
  met_iff check_f31e7a2909a0_15 e
example : tests check_f31e7a2909a0_15 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第十一条（节选）　生态环境、农业农村、林业、水利、交通运输、文化和旅游等各类专项规划应当与生态文明建设规划相衔接。
衔接关系核对
-/
def check_5d7e0c0b3893_11 : Rule := ⟨"生态环境、农业农村、林业、水利、交通运输、文化和旅游等各类专项规划", .relation, "与", "生态文明建设规划", "相衔接"⟩
theorem rule_5d7e0c0b3893_11 (e : Evidence) :
    review check_5d7e0c0b3893_11 e = .met ↔ fulfilled check_5d7e0c0b3893_11 e :=
  met_iff check_5d7e0c0b3893_11 e
example : tests check_5d7e0c0b3893_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第八条（节选）　市、县（市、区）人民政府应当按照有关规定，对在陕南民歌保护传承发展中做出突出贡献的单位和个人给予表彰、奖励。
遵照依据核对
-/
def check_335dc8225a58_8 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "有关规定", "对在陕南民歌保护传承发展中做出突出贡献的单位和个人给予表彰、奖励"⟩
theorem rule_335dc8225a58_8 (e : Evidence) :
    review check_335dc8225a58_8 e = .met ↔ fulfilled check_335dc8225a58_8 e :=
  met_iff check_335dc8225a58_8 e
example : tests check_335dc8225a58_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
