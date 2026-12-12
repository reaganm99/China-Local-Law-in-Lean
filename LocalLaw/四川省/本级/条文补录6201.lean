import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第四十条（节选）　代表在被逮捕、受刑事审判或者被采取法律规定的其他限制人身自由的措施时，应当主动表明代表身份，
履行方式限定核对
-/
def check_2b47bed82cb9_40 : Rule :=
  ⟨"代表在被逮捕、受刑事审判或者被采取法律规定的其他限制人身自由的措施时，应当", "表明代表身份", .proactive, none⟩
theorem rule_2b47bed82cb9_40 (e : Evidence) :
    review check_2b47bed82cb9_40 e = .met ↔ fulfilled check_2b47bed82cb9_40 e :=
  met_iff check_2b47bed82cb9_40 e
example : tests check_2b47bed82cb9_40 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第四十六条（节选）　被征用的物资、设备或设施在使用完毕或者公路突发事件应急处置工作结束后应当及时返还，
履行时间限定核对
-/
def check_2767d51d3de0_46 : Rule :=
  ⟨"被征用的物资、设备或设施在使用完毕或者公路突发事件应急处置工作结束后应当", "返还", .timely, none⟩
theorem rule_2767d51d3de0_46 (e : Evidence) :
    review check_2767d51d3de0_46 e = .met ↔ fulfilled check_2767d51d3de0_46 e :=
  met_iff check_2767d51d3de0_46 e
example : tests check_2767d51d3de0_46 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第二十八条（节选）　对殴打、虐待、侮辱、歧视妇女的，有关部门对于投诉应当及时查处。
履行时间限定核对
-/
def check_b7a8eaecd83d_28 : Rule :=
  ⟨"对殴打、虐待、侮辱、歧视妇女的，有关部门对于投诉应当", "查处", .timely, none⟩
theorem rule_b7a8eaecd83d_28 (e : Evidence) :
    review check_b7a8eaecd83d_28 e = .met ↔ fulfilled check_b7a8eaecd83d_28 e :=
  met_iff check_b7a8eaecd83d_28 e
example : tests check_b7a8eaecd83d_28 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第十七条（节选）　省人民代表大会常务委员会组成人员联系代表过程中提出和转交的建议、批评和意见，省人民代表大会常务委员会代表工作机构应当及时交办。
履行时间限定核对
-/
def check_fd90b509d8b8_17 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员联系代表过程中提出和转交的建议、批评和意见，省人民代表大会常务委员会代表工作机构应当", "交办", .timely, none⟩
theorem rule_fd90b509d8b8_17 (e : Evidence) :
    review check_fd90b509d8b8_17 e = .met ↔ fulfilled check_fd90b509d8b8_17 e :=
  met_iff check_fd90b509d8b8_17 e
example : tests check_fd90b509d8b8_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第二十四条（节选）　人民调解委员会调解矛盾纠纷，除当事人不同意公开或者涉及国家秘密、商业秘密和个人隐私的以外，应当公开进行。
履行方式限定核对
-/
def check_93e482a949c5_24 : Rule :=
  ⟨"人民调解委员会调解矛盾纠纷，除当事人不同意公开或者涉及国家秘密、商业秘密和个人隐私的以外，应当", "进行", .publicly, none⟩
theorem rule_93e482a949c5_24 (e : Evidence) :
    review check_93e482a949c5_24 e = .met ↔ fulfilled check_93e482a949c5_24 e :=
  met_iff check_93e482a949c5_24 e
example : tests check_93e482a949c5_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第五十条（节选）　民用航空器、机动船舶靠港后应当优先使用岸电，
履行方式限定核对
-/
def check_f8489137bad8_50 : Rule :=
  ⟨"民用航空器、机动船舶靠港后应当", "使用岸电", .priority, none⟩
theorem rule_f8489137bad8_50 (e : Evidence) :
    review check_f8489137bad8_50 e = .met ↔ fulfilled check_f8489137bad8_50 e :=
  met_iff check_f8489137bad8_50 e
example : tests check_f8489137bad8_50 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第十二条（节选）　村镇供水工程建设用地作为公益性基础设施用地，应当优先安排，
履行方式限定核对
-/
def check_1bf635de57c3_12 : Rule :=
  ⟨"村镇供水工程建设用地作为公益性基础设施用地，应当", "安排", .priority, none⟩
theorem rule_1bf635de57c3_12 (e : Evidence) :
    review check_1bf635de57c3_12 e = .met ↔ fulfilled check_1bf635de57c3_12 e :=
  met_iff check_1bf635de57c3_12 e
example : tests check_1bf635de57c3_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第六十条（节选）　被施救单位参加保险的，保险公司支付的施救费用应当优先用于补偿外单位专职消防队、志愿消防队的损耗。
履行方式限定核对
-/
def check_f0d06874fe7c_60 : Rule :=
  ⟨"被施救单位参加保险的，保险公司支付的施救费用应当", "用于补偿外单位专职消防队、志愿消防队的损耗", .priority, none⟩
theorem rule_f0d06874fe7c_60 (e : Evidence) :
    review check_f0d06874fe7c_60 e = .met ↔ fulfilled check_f0d06874fe7c_60 e :=
  met_iff check_f0d06874fe7c_60 e
example : tests check_f0d06874fe7c_60 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第十七条（节选）　任期届满应当按时换届。
履行时间限定核对
-/
def check_74559b725473_17 : Rule :=
  ⟨"任期届满应当", "换届", .onTime, none⟩
theorem rule_74559b725473_17 (e : Evidence) :
    review check_74559b725473_17 e = .met ↔ fulfilled check_74559b725473_17 e :=
  met_iff check_74559b725473_17 e
example : tests check_74559b725473_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第三条（节选）　赤水河流域经济社会发展应当主动服务和融入长江经济带发展战略，
履行方式限定核对
-/
def check_f328f43bb027_3 : Rule :=
  ⟨"赤水河流域经济社会发展应当", "服务和融入长江经济带发展战略", .proactive, none⟩
theorem rule_f328f43bb027_3 (e : Evidence) :
    review check_f328f43bb027_3 e = .met ↔ fulfilled check_f328f43bb027_3 e :=
  met_iff check_f328f43bb027_3 e
example : tests check_f328f43bb027_3 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第三十六条（节选）　涉及非税收入征收管理的单位和个人应当主动接受和配合监督机关的监督检查，
履行方式限定核对
-/
def check_9285a0a8458d_36 : Rule :=
  ⟨"涉及非税收入征收管理的单位和个人应当", "接受和配合监督机关的监督检查", .proactive, none⟩
theorem rule_9285a0a8458d_36 (e : Evidence) :
    review check_9285a0a8458d_36 e = .met ↔ fulfilled check_9285a0a8458d_36 e :=
  met_iff check_9285a0a8458d_36 e
example : tests check_9285a0a8458d_36 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
