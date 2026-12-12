import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第三条（节选）　办理代表建议、批评和意见是有关机关和组织的法定职责，有关机关和组织应当尊重代表的权利，认真研究办理，并负责答复代表。
并列行为核对
-/
def check_880eefcdc7c9_3 : Rule := ⟨"办理代表建议、批评和意见是有关机关和组织的法定职责，有关机关和组织", "尊重代表的权利，认真研究办理", .none, "负责答复代表"⟩
theorem rule_880eefcdc7c9_3 (e : Evidence) :
    review check_880eefcdc7c9_3 e = .met ↔ fulfilled check_880eefcdc7c9_3 e :=
  met_iff check_880eefcdc7c9_3 e
example : tests check_880eefcdc7c9_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第十五条（节选）　大会秘书处议案办公室收到代表议案后，应当先征求市人民代表大会有关专门委员会、市人大常委会相关工作机构的意见，再由议案审查委员会审查，并向主席团提出关于代表议案审查结果的报告。
并列行为核对
-/
def check_14f0b318237e_15 : Rule := ⟨"大会秘书处议案办公室收到代表议案后，", "先征求市人民代表大会有关专门委员会、市人大常委会相关工作机构的意见，再由议案审查委员会审查", .none, "向主席团提出关于代表议案审查结果的报告"⟩
theorem rule_14f0b318237e_15 (e : Evidence) :
    review check_14f0b318237e_15 e = .met ↔ fulfilled check_14f0b318237e_15 e :=
  met_iff check_14f0b318237e_15 e
example : tests check_14f0b318237e_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第三十六条（节选）　在每届市人民代表大会第一次会议上提出的工作报告，应当对上届工作进行总结，并对下届工作提出建议。
并列行为核对
-/
def check_6dfd6f3d15ff_36 : Rule := ⟨"在每届市人民代表大会第一次会议上提出的工作报告，", "对上届工作进行总结", .none, "对下届工作提出建议"⟩
theorem rule_6dfd6f3d15ff_36 (e : Evidence) :
    review check_6dfd6f3d15ff_36 e = .met ↔ fulfilled check_6dfd6f3d15ff_36 e :=
  met_iff check_6dfd6f3d15ff_36 e
example : tests check_6dfd6f3d15ff_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第二十条（节选）　建房人在农村自建房项目开工前,应当确定设计图,与施工方、监理方签订书面合同,约定房屋保修期限和相关责任,并报乡（镇）人民政府备案。
并列行为核对
-/
def check_32cec86be6e9_20 : Rule := ⟨"建房人在农村自建房项目开工前,", "确定设计图,与施工方、监理方签订书面合同,约定房屋保修期限和相关责任,", .none, "报乡（镇）人民政府备案"⟩
theorem rule_32cec86be6e9_20 (e : Evidence) :
    review check_32cec86be6e9_20 e = .met ↔ fulfilled check_32cec86be6e9_20 e :=
  met_iff check_32cec86be6e9_20 e
example : tests check_32cec86be6e9_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第二十四条（节选）　申请将自建房用作经营场所的，应当对该经营场所符合国家有关规定提出书面承诺，对承诺的真实性、合法性、完整性负责,并承担经营场所的安全主体责任。
并列行为核对
-/
def check_32cec86be6e9_24 : Rule := ⟨"申请将自建房用作经营场所的，", "对该经营场所符合国家有关规定提出书面承诺，对承诺的真实性、合法性、完整性负责,", .none, "承担经营场所的安全主体责任"⟩
theorem rule_32cec86be6e9_24 (e : Evidence) :
    review check_32cec86be6e9_24 e = .met ↔ fulfilled check_32cec86be6e9_24 e :=
  met_iff check_32cec86be6e9_24 e
example : tests check_32cec86be6e9_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第二十四条（节选）　提出法规案，应当在市人民代表大会、常务委员会会议举行的三十日前，向常务委员会提交法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_c616770fb9e7_24 : Rule := ⟨"提出法规案，", "在市人民代表大会、常务委员会会议举行的三十日前，向常务委员会提交法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_c616770fb9e7_24 (e : Evidence) :
    review check_c616770fb9e7_24 e = .met ↔ fulfilled check_c616770fb9e7_24 e :=
  met_iff check_c616770fb9e7_24 e
example : tests check_c616770fb9e7_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第九条（节选）　佛宫寺释迦塔保护资金应当专款专用，接受财政、审计的监督，并接受社会监督。
并列行为核对
-/
def check_f3dfb5f6dd55_9 : Rule := ⟨"佛宫寺释迦塔保护资金", "专款专用，接受财政、审计的监督", .none, "接受社会监督"⟩
theorem rule_f3dfb5f6dd55_9 (e : Evidence) :
    review check_f3dfb5f6dd55_9 e = .met ↔ fulfilled check_f3dfb5f6dd55_9 e :=
  met_iff check_f3dfb5f6dd55_9 e
example : tests check_f3dfb5f6dd55_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第十二条（节选）　市、县（市、区）人民政府应当将扬尘污染应急措施纳入重污染天气应急预案，依据重污染天气等级及时启动应急预案，向社会发布预警信息，并采取相应的应急措施。
并列行为核对
-/
def check_3aa44e4adc25_12 : Rule := ⟨"市、县（市、区）人民政府", "将扬尘污染应急措施纳入重污染天气应急预案，依据重污染天气等级及时启动应急预案，向社会发布预警信息", .none, "采取相应的应急措施"⟩
theorem rule_3aa44e4adc25_12 (e : Evidence) :
    review check_3aa44e4adc25_12 e = .met ↔ fulfilled check_3aa44e4adc25_12 e :=
  met_iff check_3aa44e4adc25_12 e
example : tests check_3aa44e4adc25_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第三十一条（节选）　桑干河流域水资源利用，应当优先满足城乡居民生活用水，保障基本生态用水，并统筹农业、工业用水等需要，
并列行为核对
-/
def check_adbd0f335c7d_31 : Rule := ⟨"桑干河流域水资源利用，", "优先满足城乡居民生活用水，保障基本生态用水", .none, "统筹农业、工业用水等需要"⟩
theorem rule_adbd0f335c7d_31 (e : Evidence) :
    review check_adbd0f335c7d_31 e = .met ↔ fulfilled check_adbd0f335c7d_31 e :=
  met_iff check_adbd0f335c7d_31 e
example : tests check_adbd0f335c7d_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第三十四条（节选）　水产养殖户应当按照依法批准的养殖规划从事养殖活动，并采取必要的污染防治措施。
并列行为核对
-/
def check_06ea2ab4fc2d_34 : Rule := ⟨"水产养殖户", "按照依法批准的养殖规划从事养殖活动", .none, "采取必要的污染防治措施"⟩
theorem rule_06ea2ab4fc2d_34 (e : Evidence) :
    review check_06ea2ab4fc2d_34 e = .met ↔ fulfilled check_06ea2ab4fc2d_34 e :=
  met_iff check_06ea2ab4fc2d_34 e
example : tests check_06ea2ab4fc2d_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
