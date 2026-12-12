import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第十二条（节选）　市（州）、县（市、区）人民政府可以根据实际情况，设立中小企业发展基金。
许可条件与依据
-/
def check_34ba5e16deec_12 : Rule := ⟨.may, none, some "市（州）、县（市、区）人民政府", .basis "根据实际情况", "设立中小企业发展基金"⟩
theorem rule_34ba5e16deec_12 (e : Evidence) :
    review check_34ba5e16deec_12 e = .allowed ↔ established check_34ba5e16deec_12 e :=
  established_iff check_34ba5e16deec_12 e
example : tests check_34ba5e16deec_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第十条（节选）　代表有权依照法律规定的程序，向本级人民代表大会提出属于本级人民代表大会职权范围内的议案。
行使条件与依据
-/
def check_2b47bed82cb9_10 : Rule := ⟨.right, none, some "代表", .basis "依照法律规定的程序", "向本级人民代表大会提出属于本级人民代表大会职权范围内的议案"⟩
theorem rule_2b47bed82cb9_10 (e : Evidence) :
    review check_2b47bed82cb9_10 e = .entitled ↔ established check_2b47bed82cb9_10 e :=
  established_iff check_2b47bed82cb9_10 e
example : tests check_2b47bed82cb9_10 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第十一条（节选）　代表有权对本级人民代表大会主席团的人选，提出意见。
行使条件与完整事项
-/
def check_2b47bed82cb9_11 : Rule := ⟨.right, none, some "代表", .none, "对本级人民代表大会主席团的人选，提出意见"⟩
theorem rule_2b47bed82cb9_11 (e : Evidence) :
    review check_2b47bed82cb9_11 e = .entitled ↔ established check_2b47bed82cb9_11 e :=
  established_iff check_2b47bed82cb9_11 e
example : tests check_2b47bed82cb9_11 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第三十二条（节选）　县级以上的地方各级人民代表大会代表可以应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议，参加本级人民代表大会常务委员会组织的执法检查和其他活动。
许可条件与完整事项
-/
def check_2b47bed82cb9_32 : Rule := ⟨.may, none, some "县级以上的地方各级人民代表大会代表", .none, "应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议，参加本级人民代表大会常务委员会组织的执法检查和其他活动"⟩
theorem rule_2b47bed82cb9_32 (e : Evidence) :
    review check_2b47bed82cb9_32 e = .allowed ↔ established check_2b47bed82cb9_32 e :=
  established_iff check_2b47bed82cb9_32 e
example : tests check_2b47bed82cb9_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第四十一条（节选）　选民居住比较集中的，可以召开选举大会，进行选举。
许可条件与完整事项
-/
def check_9dd5f7b353fc_41 : Rule := ⟨.may, some "选民居住比较集中的", none, .none, "召开选举大会，进行选举"⟩
theorem rule_9dd5f7b353fc_41 (e : Evidence) :
    review check_9dd5f7b353fc_41 e = .allowed ↔ established check_9dd5f7b353fc_41 e :=
  established_iff check_9dd5f7b353fc_41 e
example : tests check_9dd5f7b353fc_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第五十八条（节选）　县级以上的地方各级人民代表大会闭会期间，可以由本级人民代表大会常务委员会补选上一级人民代表大会代表。
许可条件与完整事项
-/
def check_9dd5f7b353fc_58 : Rule := ⟨.may, some "县级以上的地方各级人民代表大会闭会期间", none, .none, "由本级人民代表大会常务委员会补选上一级人民代表大会代表"⟩
theorem rule_9dd5f7b353fc_58 (e : Evidence) :
    review check_9dd5f7b353fc_58 e = .allowed ↔ established check_9dd5f7b353fc_58 e :=
  established_iff check_9dd5f7b353fc_58 e
example : tests check_9dd5f7b353fc_58 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第十七条（节选）　国家农业技术推广机构以外的单位及科技人员以技术转让等形式提供农业技术的，可以实行有偿服务，其合法收入、知识产权受法律保护。
许可条件与完整事项
-/
def check_ad07597c7608_17 : Rule := ⟨.may, some "国家农业技术推广机构以外的单位及科技人员以技术转让等形式提供农业技术的", none, .none, "实行有偿服务，其合法收入、知识产权受法律保护"⟩
theorem rule_ad07597c7608_17 (e : Evidence) :
    review check_ad07597c7608_17 e = .allowed ↔ established check_ad07597c7608_17 e :=
  established_iff check_ad07597c7608_17 e
example : tests check_ad07597c7608_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第五十三条（节选）　未设立农村集体经济组织的，村（居）民委员会、村（居）民小组可以依法代行本实施办法规定的农村集体经济组织职能。
许可条件与完整事项
-/
def check_80fe59cdfa5f_53 : Rule := ⟨.may, some "未设立农村集体经济组织的", some "村（居）民委员会、村（居）民小组", .none, "依法代行本实施办法规定的农村集体经济组织职能"⟩
theorem rule_80fe59cdfa5f_53 (e : Evidence) :
    review check_80fe59cdfa5f_53 e = .allowed ↔ established check_80fe59cdfa5f_53 e :=
  established_iff check_80fe59cdfa5f_53 e
example : tests check_80fe59cdfa5f_53 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第二十四条（节选）　主任会议可以决定将执行决议情况的报告提请常务委员会审议。
许可条件与完整事项
-/
def check_c8f68368cb0a_24 : Rule := ⟨.may, none, some "主任会议", .none, "决定将执行决议情况的报告提请常务委员会审议"⟩
theorem rule_c8f68368cb0a_24 (e : Evidence) :
    review check_c8f68368cb0a_24 e = .allowed ↔ established check_c8f68368cb0a_24 e :=
  established_iff check_c8f68368cb0a_24 e
example : tests check_c8f68368cb0a_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第三十七条（节选）　主任会议可以决定提请常务委员会会议对本级人民政府、被审计单位审计查出问题整改情况进行满意度测评。
许可条件与完整事项
-/
def check_c8f68368cb0a_37 : Rule := ⟨.may, none, some "主任会议", .none, "决定提请常务委员会会议对本级人民政府、被审计单位审计查出问题整改情况进行满意度测评"⟩
theorem rule_c8f68368cb0a_37 (e : Evidence) :
    review check_c8f68368cb0a_37 e = .allowed ↔ established check_c8f68368cb0a_37 e :=
  established_iff check_c8f68368cb0a_37 e
example : tests check_c8f68368cb0a_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第五十三条（节选）　执法检查组根据实际情况，可以采取向社会公开征求意见、听取汇报、召开座谈会、个别走访、抽样调查、实地检查、第三方评估、问卷调查、设立专线电话和网络电子信箱以及调阅有关档案、材料等方式深入了解情况，广泛听取意见。
许可条件与完整事项
-/
def check_c8f68368cb0a_53 : Rule := ⟨.may, some "执法检查组根据实际情况", none, .none, "采取向社会公开征求意见、听取汇报、召开座谈会、个别走访、抽样调查、实地检查、第三方评估、问卷调查、设立专线电话和网络电子信箱以及调阅有关档案、材料等方式深入了解情况，广泛听取意见"⟩
theorem rule_c8f68368cb0a_53 (e : Evidence) :
    review check_c8f68368cb0a_53 e = .allowed ↔ established check_c8f68368cb0a_53 e :=
  established_iff check_c8f68368cb0a_53 e
example : tests check_c8f68368cb0a_53 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第七十八条（节选）　主任会议可以向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会会议审议。
许可条件与完整事项
-/
def check_c8f68368cb0a_78 : Rule := ⟨.may, none, some "主任会议", .none, "向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会会议审议"⟩
theorem rule_c8f68368cb0a_78 (e : Evidence) :
    review check_c8f68368cb0a_78 e = .allowed ↔ established check_c8f68368cb0a_78 e :=
  established_iff check_c8f68368cb0a_78 e
example : tests check_c8f68368cb0a_78 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第三十八条（节选）　夫妻离婚后女方发现男方在离婚时隐瞒夫妻共有财产的，可以向人民法院提起诉讼，要求再次分割夫妻共同财产。
许可条件与完整事项
-/
def check_b7a8eaecd83d_38 : Rule := ⟨.may, some "夫妻离婚后女方发现男方在离婚时隐瞒夫妻共有财产的", none, .none, "向人民法院提起诉讼，要求再次分割夫妻共同财产"⟩
theorem rule_b7a8eaecd83d_38 (e : Evidence) :
    review check_b7a8eaecd83d_38 e = .allowed ↔ established check_b7a8eaecd83d_38 e :=
  established_iff check_b7a8eaecd83d_38 e
example : tests check_b7a8eaecd83d_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第二十八条（节选）　上级工会可以跟踪相关处理情况。
许可条件与完整事项
-/
def check_77dc3832dd4d_28 : Rule := ⟨.may, none, some "上级工会", .none, "跟踪相关处理情况"⟩
theorem rule_77dc3832dd4d_28 (e : Evidence) :
    review check_77dc3832dd4d_28 e = .allowed ↔ established check_77dc3832dd4d_28 e :=
  established_iff check_77dc3832dd4d_28 e
example : tests check_77dc3832dd4d_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第四十八条（节选）　各级工会可以依法兴办为职工服务的企业、事业单位。
许可条件与完整事项
-/
def check_77dc3832dd4d_48 : Rule := ⟨.may, none, some "各级工会", .none, "依法兴办为职工服务的企业、事业单位"⟩
theorem rule_77dc3832dd4d_48 (e : Evidence) :
    review check_77dc3832dd4d_48 e = .allowed ↔ established check_77dc3832dd4d_48 e :=
  established_iff check_77dc3832dd4d_48 e
example : tests check_77dc3832dd4d_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第三十九条（节选）　村民委员会或其成员做出的决定侵害村民合法权益的，受侵害的村民可以申请人民法院予以撤销，责任人依法承担法律责任。
许可条件与完整事项
-/
def check_e485c6895669_39 : Rule := ⟨.may, some "村民委员会或其成员做出的决定侵害村民合法权益的", some "受侵害的村民", .none, "申请人民法院予以撤销，责任人依法承担法律责任"⟩
theorem rule_e485c6895669_39 (e : Evidence) :
    review check_e485c6895669_39 e = .allowed ↔ established check_e485c6895669_39 e :=
  established_iff check_e485c6895669_39 e
example : tests check_e485c6895669_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第二十七条（节选）　受人力资源和社会保障部门委托的残疾人就业服务机构可以办理就业和失业登记。
许可条件与完整事项
-/
def check_37f5db8a9828_27 : Rule := ⟨.may, none, some "受人力资源和社会保障部门委托的残疾人就业服务机构", .none, "办理就业和失业登记"⟩
theorem rule_37f5db8a9828_27 (e : Evidence) :
    review check_37f5db8a9828_27 e = .allowed ↔ established check_37f5db8a9828_27 e :=
  established_iff check_37f5db8a9828_27 e
example : tests check_37f5db8a9828_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第二十六条（节选）　县级以上地方各级人民政府可以根据本行政区域的具体情况，设立民办教育发展专项资金，用于支持民办学校提高教育质量和办学水平、奖励举办者等。
许可条件与依据
-/
def check_2d6dc5288e99_26 : Rule := ⟨.may, none, some "县级以上地方各级人民政府", .basis "根据本行政区域的具体情况", "设立民办教育发展专项资金，用于支持民办学校提高教育质量和办学水平、奖励举办者等"⟩
theorem rule_2d6dc5288e99_26 (e : Evidence) :
    review check_2d6dc5288e99_26 e = .allowed ↔ established check_2d6dc5288e99_26 e :=
  established_iff check_2d6dc5288e99_26 e
example : tests check_2d6dc5288e99_26 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第三十三条（节选）　县级以上地方各级人民政府可以从超计划、超定额加价水费中提取一定比例资金，专门用于推广节水技术等工作。
许可条件与完整事项
-/
def check_86573cdf3649_33 : Rule := ⟨.may, none, some "县级以上地方各级人民政府", .none, "从超计划、超定额加价水费中提取一定比例资金，专门用于推广节水技术等工作"⟩
theorem rule_86573cdf3649_33 (e : Evidence) :
    review check_86573cdf3649_33 e = .allowed ↔ established check_86573cdf3649_33 e :=
  established_iff check_86573cdf3649_33 e
example : tests check_86573cdf3649_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第四十七条（节选）　民族自治地方的人民代表大会可以依照《中华人民共和国水法》和本实施办法确定的原则，制定单行条例，经省人民代表大会常务委员会批准后施行。
许可条件与依据
-/
def check_86573cdf3649_47 : Rule := ⟨.may, none, some "民族自治地方的人民代表大会", .basis "依照《中华人民共和国水法》和本实施办法确定的原则", "制定单行条例，经省人民代表大会常务委员会批准后施行"⟩
theorem rule_86573cdf3649_47 (e : Evidence) :
    review check_86573cdf3649_47 e = .allowed ↔ established check_86573cdf3649_47 e :=
  established_iff check_86573cdf3649_47 e
example : tests check_86573cdf3649_47 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第九条（节选）　三星堆遗址所在地的教育主管部门和学校可以将文物保护常识纳入中小学教育内容，并依托三星堆遗址建立、完善中小学生长效学习机制。
许可条件与完整事项
-/
def check_510d09dfe268_9 : Rule := ⟨.may, none, some "三星堆遗址所在地的教育主管部门和学校", .none, "将文物保护常识纳入中小学教育内容，并依托三星堆遗址建立、完善中小学生长效学习机制"⟩
theorem rule_510d09dfe268_9 (e : Evidence) :
    review check_510d09dfe268_9 e = .allowed ↔ established check_510d09dfe268_9 e :=
  established_iff check_510d09dfe268_9 e
example : tests check_510d09dfe268_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第二十二条（节选）　省管理专利工作的部门可以根据当事人申请，组织专门从事知识产权研究的学术团体、鉴证类社会中介机构进行专利技术鉴定工作。
许可条件与完整事项
-/
def check_f1f6318e690d_22 : Rule := ⟨.may, none, some "省管理专利工作的部门", .none, "根据当事人申请，组织专门从事知识产权研究的学术团体、鉴证类社会中介机构进行专利技术鉴定工作"⟩
theorem rule_f1f6318e690d_22 (e : Evidence) :
    review check_f1f6318e690d_22 e = .allowed ↔ established check_f1f6318e690d_22 e :=
  established_iff check_f1f6318e690d_22 e
example : tests check_f1f6318e690d_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第十八条（节选）　世界遗产保护管理机构可以根据保护管理需要，编制世界遗产地及其缓冲区巡护监测、科学研究、教育展示、游憩体验、能力建设等世界遗产保护管理专项规划。
许可条件与依据
-/
def check_bd567fc22f64_18 : Rule := ⟨.may, none, some "世界遗产保护管理机构", .basis "根据保护管理需要", "编制世界遗产地及其缓冲区巡护监测、科学研究、教育展示、游憩体验、能力建设等世界遗产保护管理专项规划"⟩
theorem rule_bd567fc22f64_18 (e : Evidence) :
    review check_bd567fc22f64_18 e = .allowed ↔ established check_bd567fc22f64_18 e :=
  established_iff check_bd567fc22f64_18 e
example : tests check_bd567fc22f64_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第四十条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院可以在本单位承办的代表建议、批评和意见中，确定一定数量的代表建议、批评和意见予以重点督办。
许可条件与完整事项
-/
def check_fd90b509d8b8_40 : Rule := ⟨.may, none, some "省人民政府、省监察委员会、省高级人民法院、省人民检察院", .none, "在本单位承办的代表建议、批评和意见中，确定一定数量的代表建议、批评和意见予以重点督办"⟩
theorem rule_fd90b509d8b8_40 (e : Evidence) :
    review check_fd90b509d8b8_40 e = .allowed ↔ established check_fd90b509d8b8_40 e :=
  established_iff check_fd90b509d8b8_40 e
example : tests check_fd90b509d8b8_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第四十四条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员和省人民代表大会代表列席会议，发表意见。
许可条件与完整事项
-/
def check_1760ab9b4aa8_44 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员和省人民代表大会代表列席会议，发表意见"⟩
theorem rule_1760ab9b4aa8_44 (e : Evidence) :
    review check_1760ab9b4aa8_44 e = .allowed ↔ established check_1760ab9b4aa8_44 e :=
  established_iff check_1760ab9b4aa8_44 e
example : tests check_1760ab9b4aa8_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第十条（节选）　省人民代表大会有关的专门委员会、常务委员会办事工作机构可以提前参与草案的起草工作，对相关工作进行专题调研。
许可条件与完整事项
-/
def check_efa39aeb7dc5_10 : Rule := ⟨.may, none, some "省人民代表大会有关的专门委员会、常务委员会办事工作机构", .none, "提前参与草案的起草工作，对相关工作进行专题调研"⟩
theorem rule_efa39aeb7dc5_10 (e : Evidence) :
    review check_efa39aeb7dc5_10 e = .allowed ↔ established check_efa39aeb7dc5_10 e :=
  established_iff check_efa39aeb7dc5_10 e
example : tests check_efa39aeb7dc5_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第四十五条（节选）　在专门委员会会议上答复的，提质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_ccd1be703674_45 : Rule := ⟨.right, some "在专门委员会会议上答复的", some "提质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_ccd1be703674_45 (e : Evidence) :
    review check_ccd1be703674_45 e = .entitled ↔ established check_ccd1be703674_45 e :=
  established_iff check_ccd1be703674_45 e
example : tests check_ccd1be703674_45 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第八条（节选）　各代表团可以分设代表小组，各代表小组会议推选小组召集人。
许可条件与完整事项
-/
def check_9e9f764b8b56_8 : Rule := ⟨.may, none, some "各代表团", .none, "分设代表小组，各代表小组会议推选小组召集人"⟩
theorem rule_9e9f764b8b56_8 (e : Evidence) :
    review check_9e9f764b8b56_8 e = .allowed ↔ established check_9e9f764b8b56_8 e :=
  established_iff check_9e9f764b8b56_8 e
example : tests check_9e9f764b8b56_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第十八条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_9e9f764b8b56_18 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_9e9f764b8b56_18 (e : Evidence) :
    review check_9e9f764b8b56_18 e = .allowed ↔ established check_9e9f764b8b56_18 e :=
  established_iff check_9e9f764b8b56_18 e
example : tests check_9e9f764b8b56_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第二十条（节选）　省人民代表大会会议可以举行新闻发布会、记者会。
许可条件与完整事项
-/
def check_9e9f764b8b56_20 : Rule := ⟨.may, none, some "省人民代表大会会议", .none, "举行新闻发布会、记者会"⟩
theorem rule_9e9f764b8b56_20 (e : Evidence) :
    review check_9e9f764b8b56_20 e = .allowed ↔ established check_9e9f764b8b56_20 e :=
  established_iff check_9e9f764b8b56_20 e
example : tests check_9e9f764b8b56_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第二十六条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_9e9f764b8b56_26 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_9e9f764b8b56_26 (e : Evidence) :
    review check_9e9f764b8b56_26 e = .allowed ↔ established check_9e9f764b8b56_26 e :=
  established_iff check_9e9f764b8b56_26 e
example : tests check_9e9f764b8b56_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第二十九条（节选）　专门委员会审议议案时，可以邀请有关方面的代表和专家参加，发表意见。
许可条件与完整事项
-/
def check_9e9f764b8b56_29 : Rule := ⟨.may, some "专门委员会审议议案时", none, .none, "邀请有关方面的代表和专家参加，发表意见"⟩
theorem rule_9e9f764b8b56_29 (e : Evidence) :
    review check_9e9f764b8b56_29 e = .allowed ↔ established check_9e9f764b8b56_29 e :=
  established_iff check_9e9f764b8b56_29 e
example : tests check_9e9f764b8b56_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第四十四条（节选）　省人民代表大会会议有权罢免省人民政府其他组成人员。
行使条件与完整事项
-/
def check_9e9f764b8b56_44 : Rule := ⟨.right, none, some "省人民代表大会会议", .none, "罢免省人民政府其他组成人员"⟩
theorem rule_9e9f764b8b56_44 (e : Evidence) :
    review check_9e9f764b8b56_44 e = .entitled ↔ established check_9e9f764b8b56_44 e :=
  established_iff check_9e9f764b8b56_44 e
example : tests check_9e9f764b8b56_44 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第十四条（节选）　征得当事人同意，人民调解委员会可以主动调解矛盾纠纷。
许可条件与完整事项
-/
def check_93e482a949c5_14 : Rule := ⟨.may, some "征得当事人同意", some "人民调解委员会", .none, "主动调解矛盾纠纷"⟩
theorem rule_93e482a949c5_14 (e : Evidence) :
    review check_93e482a949c5_14 e = .allowed ↔ established check_93e482a949c5_14 e :=
  established_iff check_93e482a949c5_14 e
example : tests check_93e482a949c5_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第三十六条（节选）　县级人民政府可以建立人民调解工作协调机构，对人民调解工作中的重大事项进行协调、督促。
许可条件与完整事项
-/
def check_93e482a949c5_36 : Rule := ⟨.may, none, some "县级人民政府", .none, "建立人民调解工作协调机构，对人民调解工作中的重大事项进行协调、督促"⟩
theorem rule_93e482a949c5_36 (e : Evidence) :
    review check_93e482a949c5_36 e = .allowed ↔ established check_93e482a949c5_36 e :=
  established_iff check_93e482a949c5_36 e
example : tests check_93e482a949c5_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第十九条（节选）　有条件的县级以上地方人民政府可以探索建立健全融资担保风险分担补偿机制，推动政府性融资担保机构增加注册资本，扩大业务规模。
许可条件与完整事项
-/
def check_09cb5b8524e2_19 : Rule := ⟨.may, none, some "有条件的县级以上地方人民政府", .none, "探索建立健全融资担保风险分担补偿机制，推动政府性融资担保机构增加注册资本，扩大业务规模"⟩
theorem rule_09cb5b8524e2_19 (e : Evidence) :
    review check_09cb5b8524e2_19 e = .allowed ↔ established check_09cb5b8524e2_19 e :=
  established_iff check_09cb5b8524e2_19 e
example : tests check_09cb5b8524e2_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第八条（节选）　供销合作社根据为农服务需要，可以依法出资设立社有企业。
许可条件与完整事项
-/
def check_cb02cc99a150_8 : Rule := ⟨.may, some "供销合作社根据为农服务需要", none, .none, "依法出资设立社有企业"⟩
theorem rule_cb02cc99a150_8 (e : Evidence) :
    review check_cb02cc99a150_8 e = .allowed ↔ established check_cb02cc99a150_8 e :=
  established_iff check_cb02cc99a150_8 e
example : tests check_cb02cc99a150_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第九条（节选）　社员人数较多的，可以设立社员代表大会，行使社员大会的部分职权；
许可条件与完整事项
-/
def check_cb02cc99a150_9 : Rule := ⟨.may, some "社员人数较多的", none, .none, "设立社员代表大会，行使社员大会的部分职权"⟩
theorem rule_cb02cc99a150_9 (e : Evidence) :
    review check_cb02cc99a150_9 e = .allowed ↔ established check_cb02cc99a150_9 e :=
  established_iff check_cb02cc99a150_9 e
example : tests check_cb02cc99a150_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第五十二条（节选）　县级以上地方人民政府可以通过风险补偿、贷款贴息等方式，鼓励银行业金融机构在组织形式、管理机制、金融产品和服务等方面进行创新，开展知识产权质押贷款、股权质押贷款等业务，为科技成果转化提供金融支持。
许可条件与方式
-/
def check_f0cd6d75015f_52 : Rule := ⟨.may, none, some "县级以上地方人民政府", .method "通过风险补偿、贷款贴息等方式", "鼓励银行业金融机构在组织形式、管理机制、金融产品和服务等方面进行创新，开展知识产权质押贷款、股权质押贷款等业务，为科技成果转化提供金融支持"⟩
theorem rule_f0cd6d75015f_52 (e : Evidence) :
    review check_f0cd6d75015f_52 e = .allowed ↔ established check_f0cd6d75015f_52 e :=
  established_iff check_f0cd6d75015f_52 e
example : tests check_f0cd6d75015f_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第五十三条（节选）　省、市（州）和有条件的县（市、区）人民政府可以建立科技成果转化项目风险补偿制度，对银行业金融机构、保险机构和担保机构开展科技成果转化知识产权质押贷款、信用贷款、信用保险、担保等业务所发生的损失予以适当补偿。
许可条件与完整事项
-/
def check_f0cd6d75015f_53 : Rule := ⟨.may, none, some "省、市（州）和有条件的县（市、区）人民政府", .none, "建立科技成果转化项目风险补偿制度，对银行业金融机构、保险机构和担保机构开展科技成果转化知识产权质押贷款、信用贷款、信用保险、担保等业务所发生的损失予以适当补偿"⟩
theorem rule_f0cd6d75015f_53 (e : Evidence) :
    review check_f0cd6d75015f_53 e = .allowed ↔ established check_f0cd6d75015f_53 e :=
  established_iff check_f0cd6d75015f_53 e
example : tests check_f0cd6d75015f_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第十六条（节选）　地方各级人民政府可以采取新建、改建、扩建、合建、租赁、利用现有公共设施等多种方式，加强基层综合性文化服务中心建设，推动基层有关公共设施的统一管理、综合利用，并保障其正常运行。
许可条件与方式
-/
def check_82476df2b9e5_16 : Rule := ⟨.may, none, some "地方各级人民政府", .method "采取新建、改建、扩建、合建、租赁、利用现有公共设施等多种方式", "加强基层综合性文化服务中心建设，推动基层有关公共设施的统一管理、综合利用，并保障其正常运行"⟩
theorem rule_82476df2b9e5_16 (e : Evidence) :
    review check_82476df2b9e5_16 e = .allowed ↔ established check_82476df2b9e5_16 e :=
  established_iff check_82476df2b9e5_16 e
example : tests check_82476df2b9e5_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第四十三条（节选）　县级以上地方人民政府可以通过政府购买服务等方式提供基本公共法律服务，纳入本地政府购买服务指导性目录。
许可条件与完整事项
-/
def check_711c07427cd1_43 : Rule := ⟨.may, none, some "县级以上地方人民政府", .none, "通过政府购买服务等方式提供基本公共法律服务，纳入本地政府购买服务指导性目录"⟩
theorem rule_711c07427cd1_43 (e : Evidence) :
    review check_711c07427cd1_43 e = .allowed ↔ established check_711c07427cd1_43 e :=
  established_iff check_711c07427cd1_43 e
example : tests check_711c07427cd1_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第三十五条（节选）　审计机关可以通过制定内部审计工作实务指引、业务培训、交流研讨等方式，开展内部审计业务指导。
许可条件与方式
-/
def check_d6cd9254226c_35 : Rule := ⟨.may, none, some "审计机关", .method "通过制定内部审计工作实务指引、业务培训、交流研讨等方式", "开展内部审计业务指导"⟩
theorem rule_d6cd9254226c_35 (e : Evidence) :
    review check_d6cd9254226c_35 e = .allowed ↔ established check_d6cd9254226c_35 e :=
  established_iff check_d6cd9254226c_35 e
example : tests check_d6cd9254226c_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第十九条（节选）　市（州）、县（市、区）人民政府可以根据本行政区域农业机械化发展需要，补充确定、公布本市（州）、县（市、区）人民政府支持推广的农业机械产品目录（种类范围），并定期调整。
许可条件与依据
-/
def check_bd4995be051a_19 : Rule := ⟨.may, none, some "市（州）、县（市、区）人民政府", .basis "根据本行政区域农业机械化发展需要", "补充确定、公布本市（州）、县（市、区）人民政府支持推广的农业机械产品目录（种类范围），并定期调整"⟩
theorem rule_bd4995be051a_19 (e : Evidence) :
    review check_bd4995be051a_19 e = .allowed ↔ established check_bd4995be051a_19 e :=
  established_iff check_bd4995be051a_19 e
example : tests check_bd4995be051a_19 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第二十三条（节选）　县级以上地方人民政府可以结合本区域实际，建立农业机械化推广应用基地，并鼓励农业机械生产者、经营者等建立农业机械化推广应用点，加快农业机械新机具、新技术的引进、试验、示范和推广。
许可条件与依据
-/
def check_bd4995be051a_23 : Rule := ⟨.may, none, some "县级以上地方人民政府", .basis "结合本区域实际", "建立农业机械化推广应用基地，并鼓励农业机械生产者、经营者等建立农业机械化推广应用点，加快农业机械新机具、新技术的引进、试验、示范和推广"⟩
theorem rule_bd4995be051a_23 (e : Evidence) :
    review check_bd4995be051a_23 e = .allowed ↔ established check_bd4995be051a_23 e :=
  established_iff check_bd4995be051a_23 e
example : tests check_bd4995be051a_23 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第三十条（节选）　农业机械生产者、经营者、维修者和社会化服务组织可以依法成立行业协会，实行行业自律。
许可条件与完整事项
-/
def check_bd4995be051a_30 : Rule := ⟨.may, none, some "农业机械生产者、经营者、维修者和社会化服务组织", .none, "依法成立行业协会，实行行业自律"⟩
theorem rule_bd4995be051a_30 (e : Evidence) :
    review check_bd4995be051a_30 e = .allowed ↔ established check_bd4995be051a_30 e :=
  established_iff check_bd4995be051a_30 e
example : tests check_bd4995be051a_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第二十二条（节选）　理事会可以根据本集体经济组织发展需要，聘请职业经理。
许可条件与依据
-/
def check_54a20cbc41e7_22 : Rule := ⟨.may, none, some "理事会", .basis "根据本集体经济组织发展需要", "聘请职业经理"⟩
theorem rule_54a20cbc41e7_22 (e : Evidence) :
    review check_54a20cbc41e7_22 e = .allowed ↔ established check_54a20cbc41e7_22 e :=
  established_iff check_54a20cbc41e7_22 e
example : tests check_54a20cbc41e7_22 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第二十七条（节选）　华侨学生可以按照国家有关规定报考本省联合招收华侨、香港和澳门特别行政区、台湾地区学生的普通高等学校。
许可条件与完整事项
-/
def check_3b792411e3e0_27 : Rule := ⟨.may, none, some "华侨学生", .none, "按照国家有关规定报考本省联合招收华侨、香港和澳门特别行政区、台湾地区学生的普通高等学校"⟩
theorem rule_3b792411e3e0_27 (e : Evidence) :
    review check_3b792411e3e0_27 e = .allowed ↔ established check_3b792411e3e0_27 e :=
  established_iff check_3b792411e3e0_27 e
example : tests check_3b792411e3e0_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第二十四条（节选）　司法鉴定机构可以根据司法鉴定业务需要聘用司法鉴定人助理，辅助司法鉴定人在相应司法鉴定业务范围内开展工作。
许可条件与完整事项
-/
def check_7268988f6dfc_24 : Rule := ⟨.may, none, some "司法鉴定机构", .none, "根据司法鉴定业务需要聘用司法鉴定人助理，辅助司法鉴定人在相应司法鉴定业务范围内开展工作"⟩
theorem rule_7268988f6dfc_24 (e : Evidence) :
    review check_7268988f6dfc_24 e = .allowed ↔ established check_7268988f6dfc_24 e :=
  established_iff check_7268988f6dfc_24 e
example : tests check_7268988f6dfc_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第四十一条（节选）　司法行政部门可以建立司法鉴定专家库，组织开展司法鉴定登记专家评审、司法鉴定质量专家评估和司法鉴定监督管理专家咨询等工作。
许可条件与完整事项
-/
def check_7268988f6dfc_41 : Rule := ⟨.may, none, some "司法行政部门", .none, "建立司法鉴定专家库，组织开展司法鉴定登记专家评审、司法鉴定质量专家评估和司法鉴定监督管理专家咨询等工作"⟩
theorem rule_7268988f6dfc_41 (e : Evidence) :
    review check_7268988f6dfc_41 e = .allowed ↔ established check_7268988f6dfc_41 e :=
  established_iff check_7268988f6dfc_41 e
example : tests check_7268988f6dfc_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第二十三条（节选）　根据工作需要，可以对规范性文件开展联合审查。
许可条件与完整事项
-/
def check_7247cfc6f78e_23 : Rule := ⟨.may, some "根据工作需要", none, .none, "对规范性文件开展联合审查"⟩
theorem rule_7247cfc6f78e_23 (e : Evidence) :
    review check_7247cfc6f78e_23 e = .allowed ↔ established check_7247cfc6f78e_23 e :=
  established_iff check_7247cfc6f78e_23 e
example : tests check_7247cfc6f78e_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第五十二条（节选）　县级以上地方各级人民代表大会常务委员会可以采取召开规范性文件备案审查工作会议、举办备案审查工作培训、开展备案审查案例交流和理论研究等形式，定期研究和部署备案审查工作，加强工作联系和指导。
许可条件与方式
-/
def check_7247cfc6f78e_52 : Rule := ⟨.may, none, some "县级以上地方各级人民代表大会常务委员会", .method "采取召开规范性文件备案审查工作会议、举办备案审查工作培训、开展备案审查案例交流和理论研究等形式", "定期研究和部署备案审查工作，加强工作联系和指导"⟩
theorem rule_7247cfc6f78e_52 (e : Evidence) :
    review check_7247cfc6f78e_52 e = .allowed ↔ established check_7247cfc6f78e_52 e :=
  established_iff check_7247cfc6f78e_52 e
example : tests check_7247cfc6f78e_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第五十八条（节选）　县级以上地方各级监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的，可以向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人民代表大会常务委员会。
许可条件与完整事项
-/
def check_7247cfc6f78e_58 : Rule := ⟨.may, some "县级以上地方各级监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的", none, .none, "向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人民代表大会常务委员会"⟩
theorem rule_7247cfc6f78e_58 (e : Evidence) :
    review check_7247cfc6f78e_58 e = .allowed ↔ established check_7247cfc6f78e_58 e :=
  established_iff check_7247cfc6f78e_58 e
example : tests check_7247cfc6f78e_58 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第五条（节选）　房屋征收部门可以依法委托房屋征收实施单位，承担房屋征收与补偿的具体工作。
许可条件与完整事项
-/
def check_22082081f069_5 : Rule := ⟨.may, none, some "房屋征收部门", .none, "依法委托房屋征收实施单位，承担房屋征收与补偿的具体工作"⟩
theorem rule_22082081f069_5 (e : Evidence) :
    review check_22082081f069_5 e = .allowed ↔ established check_22082081f069_5 e :=
  established_iff check_22082081f069_5 e
example : tests check_22082081f069_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第五十七条（节选）　县级以上地方人民政府可以通过购买第三方服务的方式，开展土壤环境监测、调查评估、污染风险管控和修复等工作。
许可条件与方式
-/
def check_bc2c28dcaf05_57 : Rule := ⟨.may, none, some "县级以上地方人民政府", .method "通过购买第三方服务的方式", "开展土壤环境监测、调查评估、污染风险管控和修复等工作"⟩
theorem rule_bc2c28dcaf05_57 (e : Evidence) :
    review check_bc2c28dcaf05_57 e = .allowed ↔ established check_bc2c28dcaf05_57 e :=
  established_iff check_bc2c28dcaf05_57 e
example : tests check_bc2c28dcaf05_57 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第六十条（节选）　地方人民政府生态环境主管部门和其他负有土壤污染防治监督管理职责的部门可以采用天基卫星、空基遥感、航空无人机、移动监测车、地面观测等监管手段，建立定期检查机制，加强对污染地块开发利用活动的监督管理。
许可条件与方式
-/
def check_bc2c28dcaf05_60 : Rule := ⟨.may, none, some "地方人民政府生态环境主管部门和其他负有土壤污染防治监督管理职责的部门", .method "采用天基卫星、空基遥感、航空无人机、移动监测车、地面观测等监管手段", "建立定期检查机制，加强对污染地块开发利用活动的监督管理"⟩
theorem rule_bc2c28dcaf05_60 (e : Evidence) :
    review check_bc2c28dcaf05_60 e = .allowed ↔ established check_bc2c28dcaf05_60 e :=
  established_iff check_bc2c28dcaf05_60 e
example : tests check_bc2c28dcaf05_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第二十三条（节选）　该案进入二审、审判监督程序的，可以继续接受原当事人的委托，担任诉讼代理人。
许可条件与完整事项
-/
def check_fa60f12b1b44_23 : Rule := ⟨.may, some "该案进入二审、审判监督程序的", none, .none, "继续接受原当事人的委托，担任诉讼代理人"⟩
theorem rule_fa60f12b1b44_23 (e : Evidence) :
    review check_fa60f12b1b44_23 e = .allowed ↔ established check_fa60f12b1b44_23 e :=
  established_iff check_fa60f12b1b44_23 e
example : tests check_fa60f12b1b44_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第四十四条（节选）　项目法人在大中型水电工程建成投产后，可以从发电收益中提取库区发展资金，专项用于项目所在地移民区和移民安置区经济社会发展。
许可条件与完整事项
-/
def check_eec87d4dc73c_44 : Rule := ⟨.may, some "项目法人在大中型水电工程建成投产后", none, .none, "从发电收益中提取库区发展资金，专项用于项目所在地移民区和移民安置区经济社会发展"⟩
theorem rule_eec87d4dc73c_44 (e : Evidence) :
    review check_eec87d4dc73c_44 e = .allowed ↔ established check_eec87d4dc73c_44 e :=
  established_iff check_eec87d4dc73c_44 e
example : tests check_eec87d4dc73c_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第五条（节选）　地方人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门可以聘任社会监督员，协助开展大气污染防治监督管理工作。
许可条件与完整事项
-/
def check_f8489137bad8_5 : Rule := ⟨.may, none, some "地方人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门", .none, "聘任社会监督员，协助开展大气污染防治监督管理工作"⟩
theorem rule_f8489137bad8_5 (e : Evidence) :
    review check_f8489137bad8_5 e = .allowed ↔ established check_f8489137bad8_5 e :=
  established_iff check_f8489137bad8_5 e
example : tests check_f8489137bad8_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第十一条（节选）　紧急情况下，可以责令生产经营单位暂停作业；
许可条件与完整事项
-/
def check_57de30009e03_11 : Rule := ⟨.may, some "紧急情况下", none, .none, "责令生产经营单位暂停作业"⟩
theorem rule_57de30009e03_11 (e : Evidence) :
    review check_57de30009e03_11 e = .allowed ↔ established check_57de30009e03_11 e :=
  established_iff check_57de30009e03_11 e
example : tests check_57de30009e03_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第十七条（节选）　县级以上地方人民政府可以结合当地实际情况和需要，通过多种途径和方式确定家庭教育指导机构。
许可条件与依据
-/
def check_d190300b76ac_17 : Rule := ⟨.may, none, some "县级以上地方人民政府", .basis "结合当地实际情况和需要", "通过多种途径和方式确定家庭教育指导机构"⟩
theorem rule_d190300b76ac_17 (e : Evidence) :
    review check_d190300b76ac_17 e = .allowed ↔ established check_d190300b76ac_17 e :=
  established_iff check_d190300b76ac_17 e
example : tests check_d190300b76ac_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第九条（节选）　县级以上地方人民政府人力资源社会保障行政部门可以成立由人大代表、专家学者、劳动者代表以及企业、教育培训机构、金融机构代表等组成的促进就业创业咨询委员会，为政府促进就业创业工作提供咨询建议。
许可条件与完整事项
-/
def check_d6911ad3f3a7_9 : Rule := ⟨.may, none, some "县级以上地方人民政府人力资源社会保障行政部门", .none, "成立由人大代表、专家学者、劳动者代表以及企业、教育培训机构、金融机构代表等组成的促进就业创业咨询委员会，为政府促进就业创业工作提供咨询建议"⟩
theorem rule_d6911ad3f3a7_9 (e : Evidence) :
    review check_d6911ad3f3a7_9 e = .allowed ↔ established check_d6911ad3f3a7_9 e :=
  established_iff check_d6911ad3f3a7_9 e
example : tests check_d6911ad3f3a7_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第五十二条（节选）　县级以上地方人民政府可以认定就业援助基地，安置就业困难人员就业。
许可条件与完整事项
-/
def check_d6911ad3f3a7_52 : Rule := ⟨.may, none, some "县级以上地方人民政府", .none, "认定就业援助基地，安置就业困难人员就业"⟩
theorem rule_d6911ad3f3a7_52 (e : Evidence) :
    review check_d6911ad3f3a7_52 e = .allowed ↔ established check_d6911ad3f3a7_52 e :=
  established_iff check_d6911ad3f3a7_52 e
example : tests check_d6911ad3f3a7_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第二十九条（节选）　县级以上地方人民政府可以采取购买人身意外伤害保险等措施，为应征公民提供相应的权益保障。
许可条件与方式
-/
def check_426e0aff018a_29 : Rule := ⟨.may, none, some "县级以上地方人民政府", .method "采取购买人身意外伤害保险等措施", "为应征公民提供相应的权益保障"⟩
theorem rule_426e0aff018a_29 (e : Evidence) :
    review check_426e0aff018a_29 e = .allowed ↔ established check_426e0aff018a_29 e :=
  established_iff check_426e0aff018a_29 e
example : tests check_426e0aff018a_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第十三条（节选）　志愿者组织可以依据自己的章程，招募志愿者，组织开展志愿服务活动。
许可条件与完整事项
-/
def check_1daca8618902_13 : Rule := ⟨.may, none, some "志愿者组织", .none, "依据自己的章程，招募志愿者，组织开展志愿服务活动"⟩
theorem rule_1daca8618902_13 (e : Evidence) :
    review check_1daca8618902_13 e = .allowed ↔ established check_1daca8618902_13 e :=
  established_iff check_1daca8618902_13 e
example : tests check_1daca8618902_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第十四条（节选）　国家机关、人民团体、企业、事业单位、基层群众性自治组织和其他社会组织可以根据社会公益活动的需要，依法组织开展相关的志愿服务活动。
许可条件与依据
-/
def check_1daca8618902_14 : Rule := ⟨.may, none, some "国家机关、人民团体、企业、事业单位、基层群众性自治组织和其他社会组织", .basis "根据社会公益活动的需要", "依法组织开展相关的志愿服务活动"⟩
theorem rule_1daca8618902_14 (e : Evidence) :
    review check_1daca8618902_14 e = .allowed ↔ established check_1daca8618902_14 e :=
  established_iff check_1daca8618902_14 e
example : tests check_1daca8618902_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第十五条（节选）　志愿者组织可以接受国家机关、人民团体、企业、事业单位、基层群众性自治组织和其他社会组织委托的志愿服务项目，组织开展志愿服务活动。
许可条件与完整事项
-/
def check_1daca8618902_15 : Rule := ⟨.may, none, some "志愿者组织", .none, "接受国家机关、人民团体、企业、事业单位、基层群众性自治组织和其他社会组织委托的志愿服务项目，组织开展志愿服务活动"⟩
theorem rule_1daca8618902_15 (e : Evidence) :
    review check_1daca8618902_15 e = .allowed ↔ established check_1daca8618902_15 e :=
  established_iff check_1daca8618902_15 e
example : tests check_1daca8618902_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第三十六条（节选）　有关单位在招录公务员、学生和招聘员工时，有良好志愿服务记录的志愿者可以享受国家和地方有关的优惠政策。
许可条件与完整事项
-/
def check_1daca8618902_36 : Rule := ⟨.may, some "有关单位在招录公务员、学生和招聘员工时", some "有良好志愿服务记录的志愿者", .none, "享受国家和地方有关的优惠政策"⟩
theorem rule_1daca8618902_36 (e : Evidence) :
    review check_1daca8618902_36 e = .allowed ↔ established check_1daca8618902_36 e :=
  established_iff check_1daca8618902_36 e
example : tests check_1daca8618902_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第十二条（节选）　省有关行业主管部门可以根据国家和省公共数据分类分级的相关规定，制定本行业公共数据分类分级实施细则。
许可条件与依据
-/
def check_183c35c39f87_12 : Rule := ⟨.may, none, some "省有关行业主管部门", .basis "根据国家和省公共数据分类分级的相关规定", "制定本行业公共数据分类分级实施细则"⟩
theorem rule_183c35c39f87_12 (e : Evidence) :
    review check_183c35c39f87_12 e = .allowed ↔ established check_183c35c39f87_12 e :=
  established_iff check_183c35c39f87_12 e
example : tests check_183c35c39f87_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第十四条（节选）　地方各级国家机关、使用行政编制的群团组织机关可以将属于自身职责范围且适合通过市场化方式提供的未成年人保护服务事项，按照政府采购方式和程序，交由符合条件的服务供应商承担。
许可条件与完整事项
-/
def check_fc14fff78fca_14 : Rule := ⟨.may, none, some "地方各级国家机关、使用行政编制的群团组织机关", .none, "将属于自身职责范围且适合通过市场化方式提供的未成年人保护服务事项，按照政府采购方式和程序，交由符合条件的服务供应商承担"⟩
theorem rule_fc14fff78fca_14 (e : Evidence) :
    review check_fc14fff78fca_14 e = .allowed ↔ established check_fc14fff78fca_14 e :=
  established_iff check_fc14fff78fca_14 e
example : tests check_fc14fff78fca_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第三十五条（节选）　各级机关可以结合实际，推动办公场所便民利用，向社会有序开放停车位、卫生间等机关公共设施，实现资源共享。
许可条件与完整事项
-/
def check_95d83ec817d1_35 : Rule := ⟨.may, none, some "各级机关", .none, "结合实际，推动办公场所便民利用，向社会有序开放停车位、卫生间等机关公共设施，实现资源共享"⟩
theorem rule_95d83ec817d1_35 (e : Evidence) :
    review check_95d83ec817d1_35 e = .allowed ↔ established check_95d83ec817d1_35 e :=
  established_iff check_95d83ec817d1_35 e
example : tests check_95d83ec817d1_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第二十八条（节选）　根据需要，可以设置流动票箱。
许可条件与完整事项
-/
def check_68b2532774be_28 : Rule := ⟨.may, some "根据需要", none, .none, "设置流动票箱"⟩
theorem rule_68b2532774be_28 (e : Evidence) :
    review check_68b2532774be_28 e = .allowed ↔ established check_68b2532774be_28 e :=
  established_iff check_68b2532774be_28 e
example : tests check_68b2532774be_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第四十四条（节选）　县级以上地方各级档案主管部门依照法律、行政法规有关档案管理的规定，可以对档案馆和机关、团体、企业事业单位以及其他组织的档案工作进行监督检查。
许可条件与完整事项
-/
def check_0228fd29d47e_44 : Rule := ⟨.may, some "县级以上地方各级档案主管部门依照法律、行政法规有关档案管理的规定", none, .none, "对档案馆和机关、团体、企业事业单位以及其他组织的档案工作进行监督检查"⟩
theorem rule_0228fd29d47e_44 (e : Evidence) :
    review check_0228fd29d47e_44 e = .allowed ↔ established check_0228fd29d47e_44 e :=
  established_iff check_0228fd29d47e_44 e
example : tests check_0228fd29d47e_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第十六条（节选）　省人民政府可以根据沱江流域水污染防治需要和经济、技术条件，制定严于国家标准的水污染物排放标准，执行水污染物特别排放限值；
许可条件与依据
-/
def check_faf4e3e98b56_16 : Rule := ⟨.may, none, some "省人民政府", .basis "根据沱江流域水污染防治需要和经济、技术条件", "制定严于国家标准的水污染物排放标准，执行水污染物特别排放限值"⟩
theorem rule_faf4e3e98b56_16 (e : Evidence) :
    review check_faf4e3e98b56_16 e = .allowed ↔ established check_faf4e3e98b56_16 e :=
  established_iff check_faf4e3e98b56_16 e
example : tests check_faf4e3e98b56_16 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文节选
第十八条（节选）　申请人可以通过信息网络平台网上提出法律援助申请，查询办理情况，进行满意度评价。
许可条件与完整事项
-/
def check_7debec27dd99_18 : Rule := ⟨.may, none, some "申请人", .none, "通过信息网络平台网上提出法律援助申请，查询办理情况，进行满意度评价"⟩
theorem rule_7debec27dd99_18 (e : Evidence) :
    review check_7debec27dd99_18 e = .allowed ↔ established check_7debec27dd99_18 e :=
  established_iff check_7debec27dd99_18 e
example : tests check_7debec27dd99_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第二十六条（节选）　省人民政府住房城乡建设主管部门可以会同交通运输、水利、能源、铁路等主管部门，建立专业建设工程消防设计审查验收工作机制。
许可条件与完整事项
-/
def check_f0d06874fe7c_26 : Rule := ⟨.may, none, some "省人民政府住房城乡建设主管部门", .none, "会同交通运输、水利、能源、铁路等主管部门，建立专业建设工程消防设计审查验收工作机制"⟩
theorem rule_f0d06874fe7c_26 (e : Evidence) :
    review check_f0d06874fe7c_26 e = .allowed ↔ established check_f0d06874fe7c_26 e :=
  established_iff check_f0d06874fe7c_26 e
example : tests check_f0d06874fe7c_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第二十三条（节选）　县级以上地方人民政府可以采取资金补助、委托管理、定向扶持、产业转移、吸引社会资金、社区共建等方式，加强湿地保护，推动湿地周边地区绿色发展，促进经济发展与湿地保护相协调。
许可条件与方式
-/
def check_885e8e373a45_23 : Rule := ⟨.may, none, some "县级以上地方人民政府", .method "采取资金补助、委托管理、定向扶持、产业转移、吸引社会资金、社区共建等方式", "加强湿地保护，推动湿地周边地区绿色发展，促进经济发展与湿地保护相协调"⟩
theorem rule_885e8e373a45_23 (e : Evidence) :
    review check_885e8e373a45_23 e = .allowed ↔ established check_885e8e373a45_23 e :=
  established_iff check_885e8e373a45_23 e
example : tests check_885e8e373a45_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第四十六条（节选）　市（州）人民政府可以结合本地实际，制定业主委员会成员工作补贴标准的指导意见。
许可条件与依据
-/
def check_c3961b007c34_46 : Rule := ⟨.may, none, some "市（州）人民政府", .basis "结合本地实际", "制定业主委员会成员工作补贴标准的指导意见"⟩
theorem rule_c3961b007c34_46 (e : Evidence) :
    review check_c3961b007c34_46 e = .allowed ↔ established check_c3961b007c34_46 e :=
  established_iff check_c3961b007c34_46 e
example : tests check_c3961b007c34_46 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第二十一条（节选）　地方各级人民政府可以采取政府购买环境保护公共服务等方式，培育环境保护市场主体，形成政府、企业、公众多元共治的环境治理体系。
许可条件与方式
-/
def check_e344322d1fe5_21 : Rule := ⟨.may, none, some "地方各级人民政府", .method "采取政府购买环境保护公共服务等方式", "培育环境保护市场主体，形成政府、企业、公众多元共治的环境治理体系"⟩
theorem rule_e344322d1fe5_21 (e : Evidence) :
    review check_e344322d1fe5_21 e = .allowed ↔ established check_e344322d1fe5_21 e :=
  established_iff check_e344322d1fe5_21 e
example : tests check_e344322d1fe5_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第四十三条（节选）　人民检察院可以通过诉前检察建议、督促起诉、支持起诉等方式，依法开展知识产权公益诉讼工作。
许可条件与方式
-/
def check_679f42f8e08b_43 : Rule := ⟨.may, none, some "人民检察院", .method "通过诉前检察建议、督促起诉、支持起诉等方式", "依法开展知识产权公益诉讼工作"⟩
theorem rule_679f42f8e08b_43 (e : Evidence) :
    review check_679f42f8e08b_43 e = .allowed ↔ established check_679f42f8e08b_43 e :=
  established_iff check_679f42f8e08b_43 e
example : tests check_679f42f8e08b_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第十八条（节选）　市（州）、县（市、区）人民政府可以与重庆市的区、县（自治县）人民政府协同推进区域内社会保障卡一卡通工作，创新拓展社会保障卡一卡通应用领域、应用事项，并统筹纳入川渝社会保障卡一卡通协同应用事项清单。
许可条件与完整事项
-/
def check_8b2d32049fc0_18 : Rule := ⟨.may, none, some "市（州）、县（市、区）人民政府", .none, "与重庆市的区、县（自治县）人民政府协同推进区域内社会保障卡一卡通工作，创新拓展社会保障卡一卡通应用领域、应用事项，并统筹纳入川渝社会保障卡一卡通协同应用事项清单"⟩
theorem rule_8b2d32049fc0_18 (e : Evidence) :
    review check_8b2d32049fc0_18 e = .allowed ↔ established check_8b2d32049fc0_18 e :=
  established_iff check_8b2d32049fc0_18 e
example : tests check_8b2d32049fc0_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第三十一条（节选）　县级以上地方人民政府发展改革部门可以根据国家有关规定，对市场主体开展公共信用综合评价。
许可条件与依据
-/
def check_cce8bf4aba01_31 : Rule := ⟨.may, none, some "县级以上地方人民政府发展改革部门", .basis "根据国家有关规定", "对市场主体开展公共信用综合评价"⟩
theorem rule_cce8bf4aba01_31 (e : Evidence) :
    review check_cce8bf4aba01_31 e = .allowed ↔ established check_cce8bf4aba01_31 e :=
  established_iff check_cce8bf4aba01_31 e
example : tests check_cce8bf4aba01_31 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第三十五条（节选）　自愿戒毒、社区戒毒、社区康复人员可以自愿与戒毒康复场所签订协议，到戒毒康复场所戒毒康复、生活和劳动。
许可条件与完整事项
-/
def check_7458e3c7f8a3_35 : Rule := ⟨.may, none, some "自愿戒毒、社区戒毒、社区康复人员", .none, "自愿与戒毒康复场所签订协议，到戒毒康复场所戒毒康复、生活和劳动"⟩
theorem rule_7458e3c7f8a3_35 (e : Evidence) :
    review check_7458e3c7f8a3_35 e = .allowed ↔ established check_7458e3c7f8a3_35 e :=
  established_iff check_7458e3c7f8a3_35 e
example : tests check_7458e3c7f8a3_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第四十九条（节选）　有条件的市（州）、县（市、区）人民政府结合本地区经济社会实际情况和发展需要，可以设立自然科学基金，支持基础研究。
许可条件与完整事项
-/
def check_f741a7a60715_49 : Rule := ⟨.may, some "有条件的市（州）、县（市、区）人民政府结合本地区经济社会实际情况和发展需要", none, .none, "设立自然科学基金，支持基础研究"⟩
theorem rule_f741a7a60715_49 (e : Evidence) :
    review check_f741a7a60715_49 e = .allowed ↔ established check_f741a7a60715_49 e :=
  established_iff check_f741a7a60715_49 e
example : tests check_f741a7a60715_49 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第十九条（节选）　商会、商事仲裁机构、社会服务机构等社会组织可以依法设立商事调解组织，调解投资、贸易、金融、证券、保险、房地产、知识产权、技术转让等领域的民商事纠纷。
许可条件与完整事项
-/
def check_626c251a338b_19 : Rule := ⟨.may, none, some "商会、商事仲裁机构、社会服务机构等社会组织", .none, "依法设立商事调解组织，调解投资、贸易、金融、证券、保险、房地产、知识产权、技术转让等领域的民商事纠纷"⟩
theorem rule_626c251a338b_19 (e : Evidence) :
    review check_626c251a338b_19 e = .allowed ↔ established check_626c251a338b_19 e :=
  established_iff check_626c251a338b_19 e
example : tests check_626c251a338b_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第二十七条（节选）　县级以上地方各级人民政府根据统计工作需要，可以对有关部门和下级人民政府的统计工作进行巡查。
许可条件与完整事项
-/
def check_931a7814ace7_27 : Rule := ⟨.may, some "县级以上地方各级人民政府根据统计工作需要", none, .none, "对有关部门和下级人民政府的统计工作进行巡查"⟩
theorem rule_931a7814ace7_27 (e : Evidence) :
    review check_931a7814ace7_27 e = .allowed ↔ established check_931a7814ace7_27 e :=
  established_iff check_931a7814ace7_27 e
example : tests check_931a7814ace7_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第三十九条（节选）　成都市、资阳市人民政府以及水源所在地的生态环境主管部门和其他负有水源保护监督管理职责的部门可以聘任社会监督员，协助开展老鹰水库饮用水水源保护监督管理工作。
许可条件与完整事项
-/
def check_e9444439b58a_39 : Rule := ⟨.may, none, some "成都市、资阳市人民政府以及水源所在地的生态环境主管部门和其他负有水源保护监督管理职责的部门", .none, "聘任社会监督员，协助开展老鹰水库饮用水水源保护监督管理工作"⟩
theorem rule_e9444439b58a_39 (e : Evidence) :
    review check_e9444439b58a_39 e = .allowed ↔ established check_e9444439b58a_39 e :=
  established_iff check_e9444439b58a_39 e
example : tests check_e9444439b58a_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第二十九条（节选）　经批准，自然保护区管理机构可以通过多种渠道筹集资金，用于自然保护区的建设和管理。
许可条件与完整事项
-/
def check_b90efb018fd0_29 : Rule := ⟨.may, some "经批准", some "自然保护区管理机构", .none, "通过多种渠道筹集资金，用于自然保护区的建设和管理"⟩
theorem rule_b90efb018fd0_29 (e : Evidence) :
    review check_b90efb018fd0_29 e = .allowed ↔ established check_b90efb018fd0_29 e :=
  established_iff check_b90efb018fd0_29 e
example : tests check_b90efb018fd0_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第三十条（节选）　县级以上人民政府可以根据本地实际，建立自然保护区专项资金，用于自然保护区的保护、建设和管理。
许可条件与依据
-/
def check_b90efb018fd0_30 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据本地实际", "建立自然保护区专项资金，用于自然保护区的保护、建设和管理"⟩
theorem rule_b90efb018fd0_30 (e : Evidence) :
    review check_b90efb018fd0_30 e = .allowed ↔ established check_b90efb018fd0_30 e :=
  established_iff check_b90efb018fd0_30 e
example : tests check_b90efb018fd0_30 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第二十一条（节选）　省人民政府可以根据产业分布和不同的生态区域，建立知名品牌酒类食品资源保护区，加强对知名酒类品牌企业周边生态环境的保护和管理。
许可条件与完整事项
-/
def check_c970b2b2d406_21 : Rule := ⟨.may, none, some "省人民政府", .none, "根据产业分布和不同的生态区域，建立知名品牌酒类食品资源保护区，加强对知名酒类品牌企业周边生态环境的保护和管理"⟩
theorem rule_c970b2b2d406_21 (e : Evidence) :
    review check_c970b2b2d406_21 e = .allowed ↔ established check_c970b2b2d406_21 e :=
  established_iff check_c970b2b2d406_21 e
example : tests check_c970b2b2d406_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第十三条（节选）　县级以上地方人民代表大会有关专门委员会、常务委员会有关工作机构可以组织本级人民代表大会代表、专家，对本级预算编制工作情况进行调研。
许可条件与完整事项
-/
def check_d224da2c6165_13 : Rule := ⟨.may, none, some "县级以上地方人民代表大会有关专门委员会、常务委员会有关工作机构", .none, "组织本级人民代表大会代表、专家，对本级预算编制工作情况进行调研"⟩
theorem rule_d224da2c6165_13 (e : Evidence) :
    review check_d224da2c6165_13 e = .allowed ↔ established check_d224da2c6165_13 e :=
  established_iff check_d224da2c6165_13 e
example : tests check_d224da2c6165_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第四十六条（节选）　县级以上地方人民代表大会常务委员会可以要求本级人民政府对预算安排的重点支出、重大投资项目以及政府性债务等进行专项审计，并听取和审议关于专项审计的工作报告。
许可条件与完整事项
-/
def check_d224da2c6165_46 : Rule := ⟨.may, none, some "县级以上地方人民代表大会常务委员会", .none, "要求本级人民政府对预算安排的重点支出、重大投资项目以及政府性债务等进行专项审计，并听取和审议关于专项审计的工作报告"⟩
theorem rule_d224da2c6165_46 (e : Evidence) :
    review check_d224da2c6165_46 e = .allowed ↔ established check_d224da2c6165_46 e :=
  established_iff check_d224da2c6165_46 e
example : tests check_d224da2c6165_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第九条（节选）　省人民政府交通运输主管部门可以会同发展改革等部门在高速公路建设、养护、经营、服务、使用等方面推行以信用为基础的新型监管机制，按照国家和省有关规定实施守信激励和失信惩戒。
许可条件与完整事项
-/
def check_e5669cdbddaf_9 : Rule := ⟨.may, none, some "省人民政府交通运输主管部门", .none, "会同发展改革等部门在高速公路建设、养护、经营、服务、使用等方面推行以信用为基础的新型监管机制，按照国家和省有关规定实施守信激励和失信惩戒"⟩
theorem rule_e5669cdbddaf_9 (e : Evidence) :
    review check_e5669cdbddaf_9 e = .allowed ↔ established check_e5669cdbddaf_9 e :=
  established_iff check_e5669cdbddaf_9 e
example : tests check_e5669cdbddaf_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第十条（节选）　三江新区管委会可以按照规定创新符合三江新区发展实际的选人用人、人才交流和薪酬激励机制，实施分类管理等人事管理制度。
许可条件与完整事项
-/
def check_0f9fd624a703_10 : Rule := ⟨.may, none, some "三江新区管委会", .none, "按照规定创新符合三江新区发展实际的选人用人、人才交流和薪酬激励机制，实施分类管理等人事管理制度"⟩
theorem rule_0f9fd624a703_10 (e : Evidence) :
    review check_0f9fd624a703_10 e = .allowed ↔ established check_0f9fd624a703_10 e :=
  established_iff check_0f9fd624a703_10 e
example : tests check_0f9fd624a703_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第五十一条（节选）　东部新区管委会可以依法将有关县级政务服务事项委托街道办事处和镇人民政府办理。
许可条件与完整事项
-/
def check_422eb1c415b2_51 : Rule := ⟨.may, none, some "东部新区管委会", .none, "依法将有关县级政务服务事项委托街道办事处和镇人民政府办理"⟩
theorem rule_422eb1c415b2_51 (e : Evidence) :
    review check_422eb1c415b2_51 e = .allowed ↔ established check_422eb1c415b2_51 e :=
  established_iff check_422eb1c415b2_51 e
example : tests check_422eb1c415b2_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
