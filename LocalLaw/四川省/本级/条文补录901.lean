import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第十九条（节选）　市（州）人民政府可以根据需要,为具有预防未成年人犯罪法规定的严重不良行为的适龄少年设置专门的学校实施义务教育,并将其纳入普通学校序列。
主体许可行为
-/
def check_605d6b3b40ef_19 : Rule := ⟨.may, none, some "市（州）人民政府", "根据需要,为具有预防未成年人犯罪法规定的严重不良行为的适龄少年设置专门的学校实施义务教育,并将其纳入普通学校序列"⟩
theorem rule_605d6b3b40ef_19 (x : Request) :
    basis check_605d6b3b40ef_19 x = .allowed ↔ established check_605d6b3b40ef_19 x :=
  basis_iff check_605d6b3b40ef_19 x
example : tests check_605d6b3b40ef_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第十三条（节选）　代表在审议议案和报告时，有权向本级有关国家机关提出询问。
条件权利行使
-/
def check_2b47bed82cb9_13 : Rule := ⟨.right, some "代表在审议议案和报告时", none, "向本级有关国家机关提出询问"⟩
theorem rule_2b47bed82cb9_13 (x : Request) :
    basis check_2b47bed82cb9_13 x = .entitled ↔ established check_2b47bed82cb9_13 x :=
  basis_iff check_2b47bed82cb9_13 x
example : tests check_2b47bed82cb9_13 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第十四条（节选）　乡、民族乡、镇人民代表大会会议期间，代表有权依照法律规定的程序提出对本级人民政府的质询案。
条件权利行使
-/
def check_2b47bed82cb9_14 : Rule := ⟨.right, some "乡、民族乡、镇人民代表大会会议期间", some "代表", "依照法律规定的程序提出对本级人民政府的质询案"⟩
theorem rule_2b47bed82cb9_14 (x : Request) :
    basis check_2b47bed82cb9_14 x = .entitled ↔ established check_2b47bed82cb9_14 x :=
  basis_iff check_2b47bed82cb9_14 x
example : tests check_2b47bed82cb9_14 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第十五条（节选）　提出质询案的代表半数以上对答复不满意的，可以要求受质询机关再作答复。
条件许可行为
-/
def check_2b47bed82cb9_15 : Rule := ⟨.may, some "提出质询案的代表半数以上对答复不满意的", none, "要求受质询机关再作答复"⟩
theorem rule_2b47bed82cb9_15 (x : Request) :
    basis check_2b47bed82cb9_15 x = .allowed ↔ established check_2b47bed82cb9_15 x :=
  basis_iff check_2b47bed82cb9_15 x
example : tests check_2b47bed82cb9_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第十六条（节选）　乡、民族乡、镇的人民代表大会代表有权依照法律规定的程序提出对本级人民代表大会主席、副主席和人民政府领导人员的罢免案。
主体权利行使
-/
def check_2b47bed82cb9_16 : Rule := ⟨.right, none, some "乡、民族乡、镇的人民代表大会代表", "依照法律规定的程序提出对本级人民代表大会主席、副主席和人民政府领导人员的罢免案"⟩
theorem rule_2b47bed82cb9_16 (x : Request) :
    basis check_2b47bed82cb9_16 x = .entitled ↔ established check_2b47bed82cb9_16 x :=
  basis_iff check_2b47bed82cb9_16 x
example : tests check_2b47bed82cb9_16 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第十七条（节选）　县级以上的地方各级人民代表大会代表有权依法提议组织关于特定问题的调查委员会。
主体权利行使
-/
def check_2b47bed82cb9_17 : Rule := ⟨.right, none, some "县级以上的地方各级人民代表大会代表", "依法提议组织关于特定问题的调查委员会"⟩
theorem rule_2b47bed82cb9_17 (x : Request) :
    basis check_2b47bed82cb9_17 x = .entitled ↔ established check_2b47bed82cb9_17 x :=
  basis_iff check_2b47bed82cb9_17 x
example : tests check_2b47bed82cb9_17 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第十八条（节选）　代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_2b47bed82cb9_18 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_2b47bed82cb9_18 (x : Request) :
    basis check_2b47bed82cb9_18 x = .entitled ↔ established check_2b47bed82cb9_18 x :=
  basis_iff check_2b47bed82cb9_18 x
example : tests check_2b47bed82cb9_18 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第二十二条（节选）　代表可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求。
主体许可行为
-/
def check_2b47bed82cb9_22 : Rule := ⟨.may, none, some "代表", "通过多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_2b47bed82cb9_22 (x : Request) :
    basis check_2b47bed82cb9_22 x = .allowed ↔ established check_2b47bed82cb9_22 x :=
  basis_iff check_2b47bed82cb9_22 x
example : tests check_2b47bed82cb9_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第二十七条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_2b47bed82cb9_27 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_2b47bed82cb9_27 (x : Request) :
    basis check_2b47bed82cb9_27 x = .allowed ↔ established check_2b47bed82cb9_27 x :=
  basis_iff check_2b47bed82cb9_27 x
example : tests check_2b47bed82cb9_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第三十一条（节选）　代表有权依照法律规定的程序提议临时召集本级人民代表大会会议。
主体权利行使
-/
def check_2b47bed82cb9_31 : Rule := ⟨.right, none, some "代表", "依照法律规定的程序提议临时召集本级人民代表大会会议"⟩
theorem rule_2b47bed82cb9_31 (x : Request) :
    basis check_2b47bed82cb9_31 x = .entitled ↔ established check_2b47bed82cb9_31 x :=
  basis_iff check_2b47bed82cb9_31 x
example : tests check_2b47bed82cb9_31 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第三十三条（节选）　代表可以应邀参加本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团组织的对有关国家机关和单位办理代表建议、批评和意见工作情况的检查。
主体许可行为
-/
def check_2b47bed82cb9_33 : Rule := ⟨.may, none, some "代表", "应邀参加本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团组织的对有关国家机关和单位办理代表建议、批评和意见工作情况的检查"⟩
theorem rule_2b47bed82cb9_33 (x : Request) :
    basis check_2b47bed82cb9_33 x = .allowed ↔ established check_2b47bed82cb9_33 x :=
  basis_iff check_2b47bed82cb9_33 x
example : tests check_2b47bed82cb9_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第三十六条（节选）　人民代表大会闭会期间，代表有权依照法律规定的程序向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出属于本级人民代表大会职权范围内的议案。
条件权利行使
-/
def check_2b47bed82cb9_36 : Rule := ⟨.right, some "人民代表大会闭会期间", some "代表", "依照法律规定的程序向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出属于本级人民代表大会职权范围内的议案"⟩
theorem rule_2b47bed82cb9_36 (x : Request) :
    basis check_2b47bed82cb9_36 x = .entitled ↔ established check_2b47bed82cb9_36 x :=
  basis_iff check_2b47bed82cb9_36 x
example : tests check_2b47bed82cb9_36 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第三十七条（节选）　人民代表大会闭会期间，代表有权向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_2b47bed82cb9_37 : Rule := ⟨.right, some "人民代表大会闭会期间", some "代表", "向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_2b47bed82cb9_37 (x : Request) :
    basis check_2b47bed82cb9_37 x = .entitled ↔ established check_2b47bed82cb9_37 x :=
  basis_iff check_2b47bed82cb9_37 x
example : tests check_2b47bed82cb9_37 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第五十一条（节选）　对有义务协助代表执行代表职务而拒绝协助或者阻碍代表执行代表职务的，代表有权直接或者通过本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团向有关单位及其上级机关反映。
条件权利行使
-/
def check_2b47bed82cb9_51 : Rule := ⟨.right, some "对有义务协助代表执行代表职务而拒绝协助或者阻碍代表执行代表职务的", some "代表", "直接或者通过本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团向有关单位及其上级机关反映"⟩
theorem rule_2b47bed82cb9_51 (x : Request) :
    basis check_2b47bed82cb9_51 x = .entitled ↔ established check_2b47bed82cb9_51 x :=
  basis_iff check_2b47bed82cb9_51 x
example : tests check_2b47bed82cb9_51 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第十三条（节选）　乡级选举委员会可以在选区设立选举工作领导小组。
主体许可行为
-/
def check_9dd5f7b353fc_13 : Rule := ⟨.may, none, some "乡级选举委员会", "在选区设立选举工作领导小组"⟩
theorem rule_9dd5f7b353fc_13 (x : Request) :
    basis check_9dd5f7b353fc_13 x = .allowed ↔ established check_9dd5f7b353fc_13 x :=
  basis_iff check_9dd5f7b353fc_13 x
example : tests check_9dd5f7b353fc_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第三十一条（节选）　各政党、各人民团体可以联合或者单独推荐代表候选人。
主体许可行为
-/
def check_9dd5f7b353fc_31 : Rule := ⟨.may, none, some "各政党、各人民团体", "联合或者单独推荐代表候选人"⟩
theorem rule_9dd5f7b353fc_31 (x : Request) :
    basis check_9dd5f7b353fc_31 x = .allowed ↔ established check_9dd5f7b353fc_31 x :=
  basis_iff check_9dd5f7b353fc_31 x
example : tests check_9dd5f7b353fc_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第三十六条（节选）　推荐代表候选人的政党、人民团体和选民、代表可以在选民小组或者代表小组会议上介绍所推荐的代表候选人的情况。
主体许可行为
-/
def check_9dd5f7b353fc_36 : Rule := ⟨.may, none, some "推荐代表候选人的政党、人民团体和选民、代表", "在选民小组或者代表小组会议上介绍所推荐的代表候选人的情况"⟩
theorem rule_9dd5f7b353fc_36 (x : Request) :
    basis check_9dd5f7b353fc_36 x = .allowed ↔ established check_9dd5f7b353fc_36 x :=
  basis_iff check_9dd5f7b353fc_36 x
example : tests check_9dd5f7b353fc_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第四十四条（节选）　双方当事人经依法设立的调解组织调解达成调解协议的，可以共同向人民法院申请司法确认。
条件许可行为
-/
def check_80fe59cdfa5f_44 : Rule := ⟨.may, some "双方当事人经依法设立的调解组织调解达成调解协议的", none, "共同向人民法院申请司法确认"⟩
theorem rule_80fe59cdfa5f_44 (x : Request) :
    basis check_80fe59cdfa5f_44 x = .allowed ↔ established check_80fe59cdfa5f_44 x :=
  basis_iff check_80fe59cdfa5f_44 x
example : tests check_80fe59cdfa5f_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第十三条（节选）　成员不能亲自参加投票的，可以依法委托他人代为投票。
条件许可行为
-/
def check_9c84d3cee64d_13 : Rule := ⟨.may, some "成员不能亲自参加投票的", none, "依法委托他人代为投票"⟩
theorem rule_9c84d3cee64d_13 (x : Request) :
    basis check_9c84d3cee64d_13 x = .allowed ↔ established check_9c84d3cee64d_13 x :=
  basis_iff check_9c84d3cee64d_13 x
example : tests check_9c84d3cee64d_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第二十八条（节选）　县级以上地方人民政府可以对获得绿色食品认证、有机农产品认证和注册地理标志的农民专业合作社给予补助。
主体许可行为
-/
def check_9c84d3cee64d_28 : Rule := ⟨.may, none, some "县级以上地方人民政府", "对获得绿色食品认证、有机农产品认证和注册地理标志的农民专业合作社给予补助"⟩
theorem rule_9c84d3cee64d_28 (x : Request) :
    basis check_9c84d3cee64d_28 x = .allowed ↔ established check_9c84d3cee64d_28 x :=
  basis_iff check_9c84d3cee64d_28 x
example : tests check_9c84d3cee64d_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第二十四条（节选）　违反规定的，公安机关、国家安全机关、监狱管理机关以及担负警戒防卫任务的其他单位可以依法实施干扰、截控、捕获和摧毁等安全防范措施。
条件许可行为
-/
def check_2734ba00ba2a_24 : Rule := ⟨.may, some "违反规定的", some "公安机关、国家安全机关、监狱管理机关以及担负警戒防卫任务的其他单位", "依法实施干扰、截控、捕获和摧毁等安全防范措施"⟩
theorem rule_2734ba00ba2a_24 (x : Request) :
    basis check_2734ba00ba2a_24 x = .allowed ↔ established check_2734ba00ba2a_24 x :=
  basis_iff check_2734ba00ba2a_24 x
example : tests check_2734ba00ba2a_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第九条（节选）　台湾同胞投资企业可以公平参与政府采购。
主体许可行为
-/
def check_831bb188b522_9 : Rule := ⟨.may, none, some "台湾同胞投资企业", "公平参与政府采购"⟩
theorem rule_831bb188b522_9 (x : Request) :
    basis check_831bb188b522_9 x = .allowed ↔ established check_831bb188b522_9 x :=
  basis_iff check_831bb188b522_9 x
example : tests check_831bb188b522_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第十二条（节选）　台湾同胞投资企业符合国家有关法律、行政法规规定的，可以依法享受税收优惠政策。
条件许可行为
-/
def check_831bb188b522_12 : Rule := ⟨.may, some "台湾同胞投资企业符合国家有关法律、行政法规规定的", none, "依法享受税收优惠政策"⟩
theorem rule_831bb188b522_12 (x : Request) :
    basis check_831bb188b522_12 x = .allowed ↔ established check_831bb188b522_12 x :=
  basis_iff check_831bb188b522_12 x
example : tests check_831bb188b522_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第二十五条（节选）　常务委员会可以对审议意见的研究处理情况和决议的执行情况组织跟踪监督。
主体许可行为
-/
def check_c8f68368cb0a_25 : Rule := ⟨.may, none, some "常务委员会", "对审议意见的研究处理情况和决议的执行情况组织跟踪监督"⟩
theorem rule_c8f68368cb0a_25 (x : Request) :
    basis check_c8f68368cb0a_25 x = .allowed ↔ established check_c8f68368cb0a_25 x :=
  basis_iff check_c8f68368cb0a_25 x
example : tests check_c8f68368cb0a_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第三十二条（节选）　决算草案和预算调整方案涉及问题特别重大或者有关重大事实不清的，常务委员会可以依法组织特定问题调查委员会进行调查。
条件许可行为
-/
def check_c8f68368cb0a_32 : Rule := ⟨.may, some "决算草案和预算调整方案涉及问题特别重大或者有关重大事实不清的", some "常务委员会", "依法组织特定问题调查委员会进行调查"⟩
theorem rule_c8f68368cb0a_32 (x : Request) :
    basis check_c8f68368cb0a_32 x = .allowed ↔ established check_c8f68368cb0a_32 x :=
  basis_iff check_c8f68368cb0a_32 x
example : tests check_c8f68368cb0a_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第五十六条（节选）　审议意见交办时，可以根据需要附相关材料。
条件许可行为
-/
def check_c8f68368cb0a_56 : Rule := ⟨.may, some "审议意见交办时", none, "根据需要附相关材料"⟩
theorem rule_c8f68368cb0a_56 (x : Request) :
    basis check_c8f68368cb0a_56 x = .allowed ↔ established check_c8f68368cb0a_56 x :=
  basis_iff check_c8f68368cb0a_56 x
example : tests check_c8f68368cb0a_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第八十五条（节选）　常务委员会在本级人民代表大会闭会期间，可以决定撤销本级人民政府个别副省长、副市长、副州长、副县长、副区长的职务；
条件许可行为
-/
def check_c8f68368cb0a_85 : Rule := ⟨.may, some "常务委员会在本级人民代表大会闭会期间", none, "决定撤销本级人民政府个别副省长、副市长、副州长、副县长、副区长的职务"⟩
theorem rule_c8f68368cb0a_85 (x : Request) :
    basis check_c8f68368cb0a_85 x = .allowed ↔ established check_c8f68368cb0a_85 x :=
  basis_iff check_c8f68368cb0a_85 x
example : tests check_c8f68368cb0a_85 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第九十七条（节选）　县级人民代表大会常务委员会可以根据实际情况确定公布的内容和形式。
主体许可行为
-/
def check_c8f68368cb0a_97 : Rule := ⟨.may, none, some "县级人民代表大会常务委员会", "根据实际情况确定公布的内容和形式"⟩
theorem rule_c8f68368cb0a_97 (x : Request) :
    basis check_c8f68368cb0a_97 x = .allowed ↔ established check_c8f68368cb0a_97 x :=
  basis_iff check_c8f68368cb0a_97 x
example : tests check_c8f68368cb0a_97 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第三十二条（节选）　省人民政府可以授权市（州）人民政府批准县（市、区）人民政府拟订的上述农用地转用方案。
主体许可行为
-/
def check_151546df6503_32 : Rule := ⟨.may, none, some "省人民政府", "授权市（州）人民政府批准县（市、区）人民政府拟订的上述农用地转用方案"⟩
theorem rule_151546df6503_32 (x : Request) :
    basis check_151546df6503_32 x = .allowed ↔ established check_151546df6503_32 x :=
  basis_iff check_151546df6503_32 x
example : tests check_151546df6503_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第四十五条（节选）　企业、事业单位、社会组织拒不执行支付令的，申请人可以在支付令生效后依法向人民法院申请强制执行。
条件许可行为
-/
def check_77dc3832dd4d_45 : Rule := ⟨.may, some "企业、事业单位、社会组织拒不执行支付令的", some "申请人", "在支付令生效后依法向人民法院申请强制执行"⟩
theorem rule_77dc3832dd4d_45 (x : Request) :
    basis check_77dc3832dd4d_45 x = .allowed ↔ established check_77dc3832dd4d_45 x :=
  basis_iff check_77dc3832dd4d_45 x
example : tests check_77dc3832dd4d_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第三十五条（节选）　卫生行政部门可以委托县级以上卫生监督执法机构或者妇幼保健院承担本行政区域内母婴保健业务工作的质量监督、监测、技术指导与信息管理。
主体许可行为
-/
def check_9d360930a176_35 : Rule := ⟨.may, none, some "卫生行政部门", "委托县级以上卫生监督执法机构或者妇幼保健院承担本行政区域内母婴保健业务工作的质量监督、监测、技术指导与信息管理"⟩
theorem rule_9d360930a176_35 (x : Request) :
    basis check_9d360930a176_35 x = .allowed ↔ established check_9d360930a176_35 x :=
  basis_iff check_9d360930a176_35 x
example : tests check_9d360930a176_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第四十四条（节选）　当事人对行政处罚决定不服的，可以依照《中华人民共和国行政复议法》的规定申请行政复议。
条件许可行为
-/
def check_9d360930a176_44 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依照《中华人民共和国行政复议法》的规定申请行政复议"⟩
theorem rule_9d360930a176_44 (x : Request) :
    basis check_9d360930a176_44 x = .allowed ↔ established check_9d360930a176_44 x :=
  basis_iff check_9d360930a176_44 x
example : tests check_9d360930a176_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第二十七条（节选）　国有企事业单位可以将闲置的房产和设备设施等资源以国有资产投入形式与民办学校合作办学或依法优先出租、转让给非营利性民办学校使用。
主体许可行为
-/
def check_2d6dc5288e99_27 : Rule := ⟨.may, none, some "国有企事业单位", "将闲置的房产和设备设施等资源以国有资产投入形式与民办学校合作办学或依法优先出租、转让给非营利性民办学校使用"⟩
theorem rule_2d6dc5288e99_27 (x : Request) :
    basis check_2d6dc5288e99_27 x = .allowed ↔ established check_2d6dc5288e99_27 x :=
  basis_iff check_2d6dc5288e99_27 x
example : tests check_2d6dc5288e99_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第三十二条（节选）　金融机构可以在风险可控前提下开发适合民办学校特点的金融产品。
主体许可行为
-/
def check_2d6dc5288e99_32 : Rule := ⟨.may, none, some "金融机构", "在风险可控前提下开发适合民办学校特点的金融产品"⟩
theorem rule_2d6dc5288e99_32 (x : Request) :
    basis check_2d6dc5288e99_32 x = .allowed ↔ established check_2d6dc5288e99_32 x :=
  basis_iff check_2d6dc5288e99_32 x
example : tests check_2d6dc5288e99_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第三十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_d23a15aa40df_33 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_d23a15aa40df_33 (x : Request) :
    basis check_d23a15aa40df_33 x = .allowed ↔ established check_d23a15aa40df_33 x :=
  basis_iff check_d23a15aa40df_33 x
example : tests check_d23a15aa40df_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第六条（节选）　市、州人民政府可以确定重要经济区域的水资源和市、州人民政府所在地城市规划区范围内的水资源由本级水行政主管部门直接管理。
主体许可行为
-/
def check_86573cdf3649_6 : Rule := ⟨.may, none, some "市、州人民政府", "确定重要经济区域的水资源和市、州人民政府所在地城市规划区范围内的水资源由本级水行政主管部门直接管理"⟩
theorem rule_86573cdf3649_6 (x : Request) :
    basis check_86573cdf3649_6 x = .allowed ↔ established check_86573cdf3649_6 x :=
  basis_iff check_86573cdf3649_6 x
example : tests check_86573cdf3649_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第四条（节选）　县级以上渔业行政主管部门可以在重要渔业水域设置渔政监督管理机构。
主体许可行为
-/
def check_9fa4ccb2e777_4 : Rule := ⟨.may, none, some "县级以上渔业行政主管部门", "在重要渔业水域设置渔政监督管理机构"⟩
theorem rule_9fa4ccb2e777_4 (x : Request) :
    basis check_9fa4ccb2e777_4 x = .allowed ↔ established check_9fa4ccb2e777_4 x :=
  basis_iff check_9fa4ccb2e777_4 x
example : tests check_9fa4ccb2e777_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第四十条（节选）　当事人对渔业行政主管部门或渔政监督管理机构的具体行政行为不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_9fa4ccb2e777_40 : Rule := ⟨.may, some "当事人对渔业行政主管部门或渔政监督管理机构的具体行政行为不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_9fa4ccb2e777_40 (x : Request) :
    basis check_9fa4ccb2e777_40 x = .allowed ↔ established check_9fa4ccb2e777_40 x :=
  basis_iff check_9fa4ccb2e777_40 x
example : tests check_9fa4ccb2e777_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第三十二条（节选）　当事人对劳动行政部门依据本办法作出的行政处罚决定或其他具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_c96271d04ce1_32 : Rule := ⟨.may, some "当事人对劳动行政部门依据本办法作出的行政处罚决定或其他具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_c96271d04ce1_32 (x : Request) :
    basis check_c96271d04ce1_32 x = .allowed ↔ established check_c96271d04ce1_32 x :=
  basis_iff check_c96271d04ce1_32 x
example : tests check_c96271d04ce1_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第八条（节选）　任何单位与个人对道路及其附属设施、道路交通安全设施存在安全隐患或者设置不规范的，有权提出批评意见或者建议；
条件权利行使
-/
def check_89eb25c392be_8 : Rule := ⟨.right, some "任何单位与个人对道路及其附属设施、道路交通安全设施存在安全隐患或者设置不规范的", none, "提出批评意见或者建议"⟩
theorem rule_89eb25c392be_8 (x : Request) :
    basis check_89eb25c392be_8 x = .entitled ↔ established check_89eb25c392be_8 x :=
  basis_iff check_89eb25c392be_8 x
example : tests check_89eb25c392be_8 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第五十条（节选）　道路交通事故社会救助基金管理机构垫付抢救费后，有权依法追偿；
条件权利行使
-/
def check_89eb25c392be_50 : Rule := ⟨.right, some "道路交通事故社会救助基金管理机构垫付抢救费后", none, "依法追偿"⟩
theorem rule_89eb25c392be_50 (x : Request) :
    basis check_89eb25c392be_50 x = .entitled ↔ established check_89eb25c392be_50 x :=
  basis_iff check_89eb25c392be_50 x
example : tests check_89eb25c392be_50 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第十三条（节选）　对不具备划定自然保护地条件的，县级以上地方人民政府可以采取划定禁猎（渔）区、规定禁猎（渔）期等措施予以保护。
条件许可行为
-/
def check_03e2e02345c9_13 : Rule := ⟨.may, some "对不具备划定自然保护地条件的", some "县级以上地方人民政府", "采取划定禁猎（渔）区、规定禁猎（渔）期等措施予以保护"⟩
theorem rule_03e2e02345c9_13 (x : Request) :
    basis check_03e2e02345c9_13 x = .allowed ↔ established check_03e2e02345c9_13 x :=
  basis_iff check_03e2e02345c9_13 x
example : tests check_03e2e02345c9_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第十二条（节选）　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以依法申请行政复议。
条件许可行为
-/
def check_0e2e798f30d7_12 : Rule := ⟨.may, some "集会、游行、示威的负责人对主管机关不许可的决定不服的", none, "依法申请行政复议"⟩
theorem rule_0e2e798f30d7_12 (x : Request) :
    basis check_0e2e798f30d7_12 x = .allowed ↔ established check_0e2e798f30d7_12 x :=
  basis_iff check_0e2e798f30d7_12 x
example : tests check_0e2e798f30d7_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第九条（节选）　所在单位和专业技术人员可以就接受继续教育后为本单位服务年限和违约责任等事项签订书面协议。
主体许可行为
-/
def check_0330694142d5_9 : Rule := ⟨.may, none, some "所在单位和专业技术人员", "就接受继续教育后为本单位服务年限和违约责任等事项签订书面协议"⟩
theorem rule_0330694142d5_9 (x : Request) :
    basis check_0330694142d5_9 x = .allowed ↔ established check_0330694142d5_9 x :=
  basis_iff check_0330694142d5_9 x
example : tests check_0330694142d5_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第六十条（节选）　取得盲人医疗按摩人员资格的，可以以个人开业的方式或者在医疗机构内提供医疗按摩服务。
条件许可行为
-/
def check_269e820c5cf3_60 : Rule := ⟨.may, some "取得盲人医疗按摩人员资格的", none, "以个人开业的方式或者在医疗机构内提供医疗按摩服务"⟩
theorem rule_269e820c5cf3_60 (x : Request) :
    basis check_269e820c5cf3_60 x = .allowed ↔ established check_269e820c5cf3_60 x :=
  basis_iff check_269e820c5cf3_60 x
example : tests check_269e820c5cf3_60 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第三十七条（节选）　当事人对具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_cbb4cd943c9c_37 : Rule := ⟨.may, some "当事人对具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_cbb4cd943c9c_37 (x : Request) :
    basis check_cbb4cd943c9c_37 x = .allowed ↔ established check_cbb4cd943c9c_37 x :=
  basis_iff check_cbb4cd943c9c_37 x
example : tests check_cbb4cd943c9c_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第十一条（节选）　国家机关、社会团体、企业事业组织以及公民可以向省人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议。
主体许可行为
-/
def check_1760ab9b4aa8_11 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织以及公民", "向省人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议"⟩
theorem rule_1760ab9b4aa8_11 (x : Request) :
    basis check_1760ab9b4aa8_11 x = .allowed ↔ established check_1760ab9b4aa8_11 x :=
  basis_iff check_1760ab9b4aa8_11 x
example : tests check_1760ab9b4aa8_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第八十一条（节选）　省人民代表大会有关的专门委员会、常务委员会工作机构可以组织省人民代表大会代表、专家学者、执法部门等对重点领域的地方性法规或者法规中的重要制度进行立法后评估。
主体许可行为
-/
def check_1760ab9b4aa8_81 : Rule := ⟨.may, none, some "省人民代表大会有关的专门委员会、常务委员会工作机构", "组织省人民代表大会代表、专家学者、执法部门等对重点领域的地方性法规或者法规中的重要制度进行立法后评估"⟩
theorem rule_1760ab9b4aa8_81 (x : Request) :
    basis check_1760ab9b4aa8_81 x = .allowed ↔ established check_1760ab9b4aa8_81 x :=
  basis_iff check_1760ab9b4aa8_81 x
example : tests check_1760ab9b4aa8_81 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第十五条（节选）　省人民代表大会常务委员会讨论重大事项的议案或者报告、审议重大决策时，可以根据需要召开联组会议或者全体会议。
条件许可行为
-/
def check_efa39aeb7dc5_15 : Rule := ⟨.may, some "省人民代表大会常务委员会讨论重大事项的议案或者报告、审议重大决策时", none, "根据需要召开联组会议或者全体会议"⟩
theorem rule_efa39aeb7dc5_15 (x : Request) :
    basis check_efa39aeb7dc5_15 x = .allowed ↔ established check_efa39aeb7dc5_15 x :=
  basis_iff check_efa39aeb7dc5_15 x
example : tests check_efa39aeb7dc5_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第二十条（节选）　对不执行有关决议、决定或者执行决议、决定不力造成严重后果的，可以通过询问、质询、特定问题调查、罢免等方式进行监督。
条件许可行为
-/
def check_efa39aeb7dc5_20 : Rule := ⟨.may, some "对不执行有关决议、决定或者执行决议、决定不力造成严重后果的", none, "通过询问、质询、特定问题调查、罢免等方式进行监督"⟩
theorem rule_efa39aeb7dc5_20 (x : Request) :
    basis check_efa39aeb7dc5_20 x = .allowed ↔ established check_efa39aeb7dc5_20 x :=
  basis_iff check_efa39aeb7dc5_20 x
example : tests check_efa39aeb7dc5_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第六条（节选）　遇有特殊需要时，可以临时召集常务委员会会议。
条件许可行为
-/
def check_ccd1be703674_6 : Rule := ⟨.may, some "遇有特殊需要时", none, "临时召集常务委员会会议"⟩
theorem rule_ccd1be703674_6 (x : Request) :
    basis check_ccd1be703674_6 x = .allowed ↔ established check_ccd1be703674_6 x :=
  basis_iff check_ccd1be703674_6 x
example : tests check_ccd1be703674_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第二十七条（节选）　自治州、自治县的人民代表大会常务委员会可以向省人民代表大会常务委员会提出报请批准自治条例、单行条例的议案。
主体许可行为
-/
def check_ccd1be703674_27 : Rule := ⟨.may, none, some "自治州、自治县的人民代表大会常务委员会", "向省人民代表大会常务委员会提出报请批准自治条例、单行条例的议案"⟩
theorem rule_ccd1be703674_27 (x : Request) :
    basis check_ccd1be703674_27 x = .allowed ↔ established check_ccd1be703674_27 x :=
  basis_iff check_ccd1be703674_27 x
example : tests check_ccd1be703674_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第二十八条（节选）　设区的市、自治州的人民代表大会常务委员会可以向省人民代表大会常务委员会提出报请批准地方性法规的议案。
主体许可行为
-/
def check_ccd1be703674_28 : Rule := ⟨.may, none, some "设区的市、自治州的人民代表大会常务委员会", "向省人民代表大会常务委员会提出报请批准地方性法规的议案"⟩
theorem rule_ccd1be703674_28 (x : Request) :
    basis check_ccd1be703674_28 x = .allowed ↔ established check_ccd1be703674_28 x :=
  basis_iff check_ccd1be703674_28 x
example : tests check_ccd1be703674_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第四十六条（节选）　常务委员会组成人员和列席人员可以提出书面意见。
主体许可行为
-/
def check_ccd1be703674_46 : Rule := ⟨.may, none, some "常务委员会组成人员和列席人员", "提出书面意见"⟩
theorem rule_ccd1be703674_46 (x : Request) :
    basis check_ccd1be703674_46 x = .allowed ↔ established check_ccd1be703674_46 x :=
  basis_iff check_ccd1be703674_46 x
example : tests check_ccd1be703674_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第六十二条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_9e9f764b8b56_62 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_9e9f764b8b56_62 (x : Request) :
    basis check_9e9f764b8b56_62 x = .allowed ↔ established check_9e9f764b8b56_62 x :=
  basis_iff check_9e9f764b8b56_62 x
example : tests check_9e9f764b8b56_62 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第十三条（节选）　当事人可以协商选择人民调解委员会调解矛盾纠纷。
主体许可行为
-/
def check_93e482a949c5_13 : Rule := ⟨.may, none, some "当事人", "协商选择人民调解委员会调解矛盾纠纷"⟩
theorem rule_93e482a949c5_13 (x : Request) :
    basis check_93e482a949c5_13 x = .allowed ↔ established check_93e482a949c5_13 x :=
  basis_iff check_93e482a949c5_13 x
example : tests check_93e482a949c5_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第十五条（节选）　人民调解委员会可以对人民法院征得当事人同意后委托的、已经进入诉讼程序的民事案件进行调解。
主体许可行为
-/
def check_93e482a949c5_15 : Rule := ⟨.may, none, some "人民调解委员会", "对人民法院征得当事人同意后委托的、已经进入诉讼程序的民事案件进行调解"⟩
theorem rule_93e482a949c5_15 (x : Request) :
    basis check_93e482a949c5_15 x = .allowed ↔ established check_93e482a949c5_15 x :=
  basis_iff check_93e482a949c5_15 x
example : tests check_93e482a949c5_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第三十一条（节选）　一方当事人认为调解协议存在法律规定无效情形的，可以依法请求人民法院或者仲裁机构予以确认该调解协议无效；
条件许可行为
-/
def check_93e482a949c5_31 : Rule := ⟨.may, some "一方当事人认为调解协议存在法律规定无效情形的", none, "依法请求人民法院或者仲裁机构予以确认该调解协议无效"⟩
theorem rule_93e482a949c5_31 (x : Request) :
    basis check_93e482a949c5_31 x = .allowed ↔ established check_93e482a949c5_31 x :=
  basis_iff check_93e482a949c5_31 x
example : tests check_93e482a949c5_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第八条（节选）　单位和个人认为县级以上地方人民政府发布的规范性文件侵害企业或者企业经营者权益的，可以向本级人民代表大会常务委员会或者上一级人民政府提出审查建议。
条件许可行为
-/
def check_858059421c4d_8 : Rule := ⟨.may, some "单位和个人认为县级以上地方人民政府发布的规范性文件侵害企业或者企业经营者权益的", none, "向本级人民代表大会常务委员会或者上一级人民政府提出审查建议"⟩
theorem rule_858059421c4d_8 (x : Request) :
    basis check_858059421c4d_8 x = .allowed ↔ established check_858059421c4d_8 x :=
  basis_iff check_858059421c4d_8 x
example : tests check_858059421c4d_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第二十三条（节选）　技术创新中介机构可以向成员提供有关国内外技术创新信息、项目咨询与评估、知识产权保护、人力资源开发、申请政府资金、介绍技术与资金合作人、科技法律服务及其他服务。
主体许可行为
-/
def check_6672fb9fa0a5_23 : Rule := ⟨.may, none, some "技术创新中介机构", "向成员提供有关国内外技术创新信息、项目咨询与评估、知识产权保护、人力资源开发、申请政府资金、介绍技术与资金合作人、科技法律服务及其他服务"⟩
theorem rule_6672fb9fa0a5_23 (x : Request) :
    basis check_6672fb9fa0a5_23 x = .allowed ↔ established check_6672fb9fa0a5_23 x :=
  basis_iff check_6672fb9fa0a5_23 x
example : tests check_6672fb9fa0a5_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第十三条（节选）　企业对行政机关违法要求其履行义务或者对罚款等行政处罚不服的，可以依法申请行政复议或者向人民法院起诉。
条件许可行为
-/
def check_7cfa0f38d60f_13 : Rule := ⟨.may, some "企业对行政机关违法要求其履行义务或者对罚款等行政处罚不服的", none, "依法申请行政复议或者向人民法院起诉"⟩
theorem rule_7cfa0f38d60f_13 (x : Request) :
    basis check_7cfa0f38d60f_13 x = .allowed ↔ established check_7cfa0f38d60f_13 x :=
  basis_iff check_7cfa0f38d60f_13 x
example : tests check_7cfa0f38d60f_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第七条（节选）　市（州）、县（市、区）人民政府可以对在科技成果转化活动中作出重要贡献的组织、个人给予奖励。
主体许可行为
-/
def check_f0cd6d75015f_7 : Rule := ⟨.may, none, some "市（州）、县（市、区）人民政府", "对在科技成果转化活动中作出重要贡献的组织、个人给予奖励"⟩
theorem rule_f0cd6d75015f_7 (x : Request) :
    basis check_f0cd6d75015f_7 x = .allowed ↔ established check_f0cd6d75015f_7 x :=
  basis_iff check_f0cd6d75015f_7 x
example : tests check_f0cd6d75015f_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第二十一条（节选）　见义勇为人员的合法权益未得到保护的，可以向当地司法行政机关申请法律援助。
条件许可行为
-/
def check_4596a561c399_21 : Rule := ⟨.may, some "见义勇为人员的合法权益未得到保护的", none, "向当地司法行政机关申请法律援助"⟩
theorem rule_4596a561c399_21 (x : Request) :
    basis check_4596a561c399_21 x = .allowed ↔ established check_4596a561c399_21 x :=
  basis_iff check_4596a561c399_21 x
example : tests check_4596a561c399_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第二十一条（节选）　按照规划建设公共体育设施需要使用国有土地的，可以按照有关规定以划拨方式取得国有土地使用权。
条件许可行为
-/
def check_b9927828a38e_21 : Rule := ⟨.may, some "按照规划建设公共体育设施需要使用国有土地的", none, "按照有关规定以划拨方式取得国有土地使用权"⟩
theorem rule_b9927828a38e_21 (x : Request) :
    basis check_b9927828a38e_21 x = .allowed ↔ established check_b9927828a38e_21 x :=
  basis_iff check_b9927828a38e_21 x
example : tests check_b9927828a38e_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第十四条（节选）　有条件的，可以根据实际需要建设博物馆、美术馆、非物质文化遗产馆（展示场所）、青少年活动中心等公共文化设施。
条件许可行为
-/
def check_82476df2b9e5_14 : Rule := ⟨.may, some "有条件的", none, "根据实际需要建设博物馆、美术馆、非物质文化遗产馆（展示场所）、青少年活动中心等公共文化设施"⟩
theorem rule_82476df2b9e5_14 (x : Request) :
    basis check_82476df2b9e5_14 x = .allowed ↔ established check_82476df2b9e5_14 x :=
  basis_iff check_82476df2b9e5_14 x
example : tests check_82476df2b9e5_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第十五条（节选）　符合法律、法规规定的，当事人可以依法向法律援助机构申请法律援助。
条件许可行为
-/
def check_711c07427cd1_15 : Rule := ⟨.may, some "符合法律、法规规定的", some "当事人", "依法向法律援助机构申请法律援助"⟩
theorem rule_711c07427cd1_15 (x : Request) :
    basis check_711c07427cd1_15 x = .allowed ↔ established check_711c07427cd1_15 x :=
  basis_iff check_711c07427cd1_15 x
example : tests check_711c07427cd1_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第十六条（节选）　当事人可以就侵权、债务、婚姻家庭、相邻关系、物业管理等的民间纠纷申请人民调解。
主体许可行为
-/
def check_711c07427cd1_16 : Rule := ⟨.may, none, some "当事人", "就侵权、债务、婚姻家庭、相邻关系、物业管理等的民间纠纷申请人民调解"⟩
theorem rule_711c07427cd1_16 (x : Request) :
    basis check_711c07427cd1_16 x = .allowed ↔ established check_711c07427cd1_16 x :=
  basis_iff check_711c07427cd1_16 x
example : tests check_711c07427cd1_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第二十六条（节选）　对复议决定不服的，可以在15日内依法提起行政诉讼。
条件许可行为
-/
def check_ca6aba71fa52_26 : Rule := ⟨.may, some "对复议决定不服的", none, "在15日内依法提起行政诉讼"⟩
theorem rule_ca6aba71fa52_26 (x : Request) :
    basis check_ca6aba71fa52_26 x = .allowed ↔ established check_ca6aba71fa52_26 x :=
  basis_iff check_ca6aba71fa52_26 x
example : tests check_ca6aba71fa52_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第二十二条（节选）　县级以上地方人民政府可以通过政府购买服务等方式为符合条件的老年人设置家庭养老床位。
主体许可行为
-/
def check_45cf83735c66_22 : Rule := ⟨.may, none, some "县级以上地方人民政府", "通过政府购买服务等方式为符合条件的老年人设置家庭养老床位"⟩
theorem rule_45cf83735c66_22 (x : Request) :
    basis check_45cf83735c66_22 x = .allowed ↔ established check_45cf83735c66_22 x :=
  basis_iff check_45cf83735c66_22 x
example : tests check_45cf83735c66_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第十五条（节选）　单位可以根据内部审计工作需要和有关规定向社会购买审计服务。
主体许可行为
-/
def check_d6cd9254226c_15 : Rule := ⟨.may, none, some "单位", "根据内部审计工作需要和有关规定向社会购买审计服务"⟩
theorem rule_d6cd9254226c_15 (x : Request) :
    basis check_d6cd9254226c_15 x = .allowed ↔ established check_d6cd9254226c_15 x :=
  basis_iff check_d6cd9254226c_15 x
example : tests check_d6cd9254226c_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c019699b7dc8
原文节选
第二十条（节选）　军用铁路专用线管理单位可以派员对施工现场实行安全监督。
主体许可行为
-/
def check_3aff882d0371_20 : Rule := ⟨.may, none, some "军用铁路专用线管理单位", "派员对施工现场实行安全监督"⟩
theorem rule_3aff882d0371_20 (x : Request) :
    basis check_3aff882d0371_20 x = .allowed ↔ established check_3aff882d0371_20 x :=
  basis_iff check_3aff882d0371_20 x
example : tests check_3aff882d0371_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第十八条（节选）　因农业机械产品质量、维修质量或者作业质量发生争议的，当事人可以协商解决；
条件许可行为
-/
def check_bd4995be051a_18 : Rule := ⟨.may, some "因农业机械产品质量、维修质量或者作业质量发生争议的", some "当事人", "协商解决"⟩
theorem rule_bd4995be051a_18 (x : Request) :
    basis check_bd4995be051a_18 x = .allowed ↔ established check_bd4995be051a_18 x :=
  basis_iff check_bd4995be051a_18 x
example : tests check_bd4995be051a_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第二十四条（节选）　种子使用者与种子生产经营者对种子质量产生争议的，可以向田间现场所在地县级以上地方人民政府农业主管部门所属的种子管理机构申请田间现场鉴定。
条件许可行为
-/
def check_8eec834cef52_24 : Rule := ⟨.may, some "种子使用者与种子生产经营者对种子质量产生争议的", none, "向田间现场所在地县级以上地方人民政府农业主管部门所属的种子管理机构申请田间现场鉴定"⟩
theorem rule_8eec834cef52_24 (x : Request) :
    basis check_8eec834cef52_24 x = .allowed ↔ established check_8eec834cef52_24 x :=
  basis_iff check_8eec834cef52_24 x
example : tests check_8eec834cef52_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第十八条（节选）　当事人对县级以上人民政府决定不服的，可以向当地人民法院起诉。
条件许可行为
-/
def check_b6471b7a2ca4_18 : Rule := ⟨.may, some "当事人对县级以上人民政府决定不服的", none, "向当地人民法院起诉"⟩
theorem rule_b6471b7a2ca4_18 (x : Request) :
    basis check_b6471b7a2ca4_18 x = .allowed ↔ established check_b6471b7a2ca4_18 x :=
  basis_iff check_b6471b7a2ca4_18 x
example : tests check_b6471b7a2ca4_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第二十五条（节选）　集体经营的农村机电提灌站维持再生产发生困难时，可以从集体提留的公积金中确定适当的数额用于农村机电提灌站的建设。
条件许可行为
-/
def check_b6471b7a2ca4_25 : Rule := ⟨.may, some "集体经营的农村机电提灌站维持再生产发生困难时", none, "从集体提留的公积金中确定适当的数额用于农村机电提灌站的建设"⟩
theorem rule_b6471b7a2ca4_25 (x : Request) :
    basis check_b6471b7a2ca4_25 x = .allowed ↔ established check_b6471b7a2ca4_25 x :=
  basis_iff check_b6471b7a2ca4_25 x
example : tests check_b6471b7a2ca4_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第二十六条（节选）　发生严重旱涝灾害时，县级以上人民政府或乡（镇）人民政府可以统一调集农村机电提灌机械投人抗早排涝活动。
条件许可行为
-/
def check_b6471b7a2ca4_26 : Rule := ⟨.may, some "发生严重旱涝灾害时", some "县级以上人民政府或乡（镇）人民政府", "统一调集农村机电提灌机械投人抗早排涝活动"⟩
theorem rule_b6471b7a2ca4_26 (x : Request) :
    basis check_b6471b7a2ca4_26 x = .allowed ↔ established check_b6471b7a2ca4_26 x :=
  basis_iff check_b6471b7a2ca4_26 x
example : tests check_b6471b7a2ca4_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第八条（节选）　县级以上地方人民政府可以按照国家有关规定对发展农村集体经济组织、壮大农村集体经济做出突出贡献的单位和个人给予表彰奖励。
主体许可行为
-/
def check_54a20cbc41e7_8 : Rule := ⟨.may, none, some "县级以上地方人民政府", "按照国家有关规定对发展农村集体经济组织、壮大农村集体经济做出突出贡献的单位和个人给予表彰奖励"⟩
theorem rule_54a20cbc41e7_8 (x : Request) :
    basis check_54a20cbc41e7_8 x = .allowed ↔ established check_54a20cbc41e7_8 x :=
  basis_iff check_54a20cbc41e7_8 x
example : tests check_54a20cbc41e7_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第九条（节选）　县级人民政府可以制定本行政区域内农村集体经济组织成员身份确认具体程序、标准的指导意见。
主体许可行为
-/
def check_54a20cbc41e7_9 : Rule := ⟨.may, none, some "县级人民政府", "制定本行政区域内农村集体经济组织成员身份确认具体程序、标准的指导意见"⟩
theorem rule_54a20cbc41e7_9 (x : Request) :
    basis check_54a20cbc41e7_9 x = .allowed ↔ established check_54a20cbc41e7_9 x :=
  basis_iff check_54a20cbc41e7_9 x
example : tests check_54a20cbc41e7_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第九条（节选）　劳动和社会保障行政部门可以委托经同级人民政府批准设立的劳动和社会保障监察机构行使劳动和社会保障监察权。
主体许可行为
-/
def check_30f10677ce82_9 : Rule := ⟨.may, none, some "劳动和社会保障行政部门", "委托经同级人民政府批准设立的劳动和社会保障监察机构行使劳动和社会保障监察权"⟩
theorem rule_30f10677ce82_9 (x : Request) :
    basis check_30f10677ce82_9 x = .allowed ↔ established check_30f10677ce82_9 x :=
  basis_iff check_30f10677ce82_9 x
example : tests check_30f10677ce82_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第二十六条（节选）　当事人对行政处理决定或行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_30f10677ce82_26 : Rule := ⟨.may, some "当事人对行政处理决定或行政处罚决定不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_30f10677ce82_26 (x : Request) :
    basis check_30f10677ce82_26 x = .allowed ↔ established check_30f10677ce82_26 x :=
  basis_iff check_30f10677ce82_26 x
example : tests check_30f10677ce82_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第四十三条（节选）　营利性医疗机构可以按照规定自行制定医疗服务价格。
主体许可行为
-/
def check_c250768a7f1e_43 : Rule := ⟨.may, none, some "营利性医疗机构", "按照规定自行制定医疗服务价格"⟩
theorem rule_c250768a7f1e_43 (x : Request) :
    basis check_c250768a7f1e_43 x = .allowed ↔ established check_c250768a7f1e_43 x :=
  basis_iff check_c250768a7f1e_43 x
example : tests check_c250768a7f1e_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第六十六条（节选）　上级卫生健康主管部门有权纠正下级卫生健康主管部门违反法律法规规定作出的决定。
主体权利行使
-/
def check_c250768a7f1e_66 : Rule := ⟨.right, none, some "上级卫生健康主管部门", "纠正下级卫生健康主管部门违反法律法规规定作出的决定"⟩
theorem rule_c250768a7f1e_66 (x : Request) :
    basis check_c250768a7f1e_66 x = .entitled ↔ established check_c250768a7f1e_66 x :=
  basis_iff check_c250768a7f1e_66 x
example : tests check_c250768a7f1e_66 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第二十一条（节选）　在《中华人民共和国社会保险法》实施前参保、延长缴费五年后仍不足国家规定最低缴费年限的，可以一次性缴费至国家规定最低缴费年限。
条件许可行为
-/
def check_3b792411e3e0_21 : Rule := ⟨.may, some "在《中华人民共和国社会保险法》实施前参保、延长缴费五年后仍不足国家规定最低缴费年限的", none, "一次性缴费至国家规定最低缴费年限"⟩
theorem rule_3b792411e3e0_21 (x : Request) :
    basis check_3b792411e3e0_21 x = .allowed ↔ established check_3b792411e3e0_21 x :=
  basis_iff check_3b792411e3e0_21 x
example : tests check_3b792411e3e0_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第八条（节选）　捐资、认养古树名木的单位和个人可以享有一定期限的署名、义务植树尽责认证等权利。
主体许可行为
-/
def check_b4d576b45b1a_8 : Rule := ⟨.may, none, some "捐资、认养古树名木的单位和个人", "享有一定期限的署名、义务植树尽责认证等权利"⟩
theorem rule_b4d576b45b1a_8 (x : Request) :
    basis check_b4d576b45b1a_8 x = .allowed ↔ established check_b4d576b45b1a_8 x :=
  basis_iff check_b4d576b45b1a_8 x
example : tests check_b4d576b45b1a_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第二十一条（节选）　移送时，可以提出研究处理的意见和建议。
条件许可行为
-/
def check_7247cfc6f78e_21 : Rule := ⟨.may, some "移送时", none, "提出研究处理的意见和建议"⟩
theorem rule_7247cfc6f78e_21 (x : Request) :
    basis check_7247cfc6f78e_21 x = .allowed ↔ established check_7247cfc6f78e_21 x :=
  basis_iff check_7247cfc6f78e_21 x
example : tests check_7247cfc6f78e_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第四十四条（节选）　县级以上地方各级人民代表大会常务委员会对规范性文件的主动审查工作结束后，备案审查工作机构可以通过备案审查信息平台向制定机关反馈审查结果。
条件许可行为
-/
def check_7247cfc6f78e_44 : Rule := ⟨.may, some "县级以上地方各级人民代表大会常务委员会对规范性文件的主动审查工作结束后", some "备案审查工作机构", "通过备案审查信息平台向制定机关反馈审查结果"⟩
theorem rule_7247cfc6f78e_44 (x : Request) :
    basis check_7247cfc6f78e_44 x = .allowed ↔ established check_7247cfc6f78e_44 x :=
  basis_iff check_7247cfc6f78e_44 x
example : tests check_7247cfc6f78e_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第十三条（节选）　任何单位和个人有权依法劝阻、举报和控告破坏流域生态环境的行为。
主体权利行使
-/
def check_2776517efd7d_13 : Rule := ⟨.right, none, some "任何单位和个人", "依法劝阻、举报和控告破坏流域生态环境的行为"⟩
theorem rule_2776517efd7d_13 (x : Request) :
    basis check_2776517efd7d_13 x = .entitled ↔ established check_2776517efd7d_13 x :=
  basis_iff check_2776517efd7d_13 x
example : tests check_2776517efd7d_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第八十八条（节选）　协商不成的，可以报请上一级人民政府会同相邻省、直辖市同级人民政府处理。
条件许可行为
-/
def check_2776517efd7d_88 : Rule := ⟨.may, some "协商不成的", none, "报请上一级人民政府会同相邻省、直辖市同级人民政府处理"⟩
theorem rule_2776517efd7d_88 (x : Request) :
    basis check_2776517efd7d_88 x = .allowed ↔ established check_2776517efd7d_88 x :=
  basis_iff check_2776517efd7d_88 x
example : tests check_2776517efd7d_88 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第三十二条（节选）　协商不成的，可以委托已经选定或者确定的房地产价格评估机构通过评估确定。
条件许可行为
-/
def check_22082081f069_32 : Rule := ⟨.may, some "协商不成的", none, "委托已经选定或者确定的房地产价格评估机构通过评估确定"⟩
theorem rule_22082081f069_32 (x : Request) :
    basis check_22082081f069_32 x = .allowed ↔ established check_22082081f069_32 x :=
  basis_iff check_22082081f069_32 x
example : tests check_22082081f069_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第三十八条（节选）　协商不成的，可以委托具有相应资质的评估机构通过评估确定。
条件许可行为
-/
def check_22082081f069_38 : Rule := ⟨.may, some "协商不成的", none, "委托具有相应资质的评估机构通过评估确定"⟩
theorem rule_22082081f069_38 (x : Request) :
    basis check_22082081f069_38 x = .allowed ↔ established check_22082081f069_38 x :=
  basis_iff check_22082081f069_38 x
example : tests check_22082081f069_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第七条（节选）　上级国土资源行政主管部门发现下级国土资源行政主管部门不履行法定职责的，有权督促其依法履行职责。
条件权利行使
-/
def check_adafe324f6f5_7 : Rule := ⟨.right, some "上级国土资源行政主管部门发现下级国土资源行政主管部门不履行法定职责的", none, "督促其依法履行职责"⟩
theorem rule_adafe324f6f5_7 (x : Request) :
    basis check_adafe324f6f5_7 x = .entitled ↔ established check_adafe324f6f5_7 x :=
  basis_iff check_adafe324f6f5_7 x
example : tests check_adafe324f6f5_7 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第十一条（节选）　上级国土资源行政主管部门可以将自己管辖的土地违法案件指定下级国土资源行政主管部门查处。
主体许可行为
-/
def check_adafe324f6f5_11 : Rule := ⟨.may, none, some "上级国土资源行政主管部门", "将自己管辖的土地违法案件指定下级国土资源行政主管部门查处"⟩
theorem rule_adafe324f6f5_11 (x : Request) :
    basis check_adafe324f6f5_11 x = .allowed ↔ established check_adafe324f6f5_11 x :=
  basis_iff check_adafe324f6f5_11 x
example : tests check_adafe324f6f5_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第二十六条（节选）　上一级国土资源行政主管部门可以向下一级国土资源行政主管部门委派土地监察特派员。
主体许可行为
-/
def check_adafe324f6f5_26 : Rule := ⟨.may, none, some "上一级国土资源行政主管部门", "向下一级国土资源行政主管部门委派土地监察特派员"⟩
theorem rule_adafe324f6f5_26 (x : Request) :
    basis check_adafe324f6f5_26 x = .allowed ↔ established check_adafe324f6f5_26 x :=
  basis_iff check_adafe324f6f5_26 x
example : tests check_adafe324f6f5_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第四十六条（节选）　县（市、区）人民政府可以采取集中安置、货币化安置、分散安置和其他安置相结合的方式实施避险搬迁。
主体许可行为
-/
def check_8e7ec063d542_46 : Rule := ⟨.may, none, some "县（市、区）人民政府", "采取集中安置、货币化安置、分散安置和其他安置相结合的方式实施避险搬迁"⟩
theorem rule_8e7ec063d542_46 (x : Request) :
    basis check_8e7ec063d542_46 x = .allowed ↔ established check_8e7ec063d542_46 x :=
  basis_iff check_8e7ec063d542_46 x
example : tests check_8e7ec063d542_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第八十三条（节选）　逾期拒不改正的，城市、县人民政府城乡规划主管部门或者镇、乡人民政府可以依法组织拆除。
条件许可行为
-/
def check_8797dac80494_83 : Rule := ⟨.may, some "逾期拒不改正的", some "城市、县人民政府城乡规划主管部门或者镇、乡人民政府", "依法组织拆除"⟩
theorem rule_8797dac80494_83 (x : Request) :
    basis check_8797dac80494_83 x = .allowed ↔ established check_8797dac80494_83 x :=
  basis_iff check_8797dac80494_83 x
example : tests check_8797dac80494_83 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第二十八条（节选）　当事人未按规定履行行政处罚决定的，执法部门可以按照法律的规定强制执行或者申请人民法院强制执行。
条件许可行为
-/
def check_4e3d0b87b23a_28 : Rule := ⟨.may, some "当事人未按规定履行行政处罚决定的", some "执法部门", "按照法律的规定强制执行或者申请人民法院强制执行"⟩
theorem rule_4e3d0b87b23a_28 (x : Request) :
    basis check_4e3d0b87b23a_28 x = .allowed ↔ established check_4e3d0b87b23a_28 x :=
  basis_iff check_4e3d0b87b23a_28 x
example : tests check_4e3d0b87b23a_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第八条（节选）　优秀的基层法律服务工作者担任人民调解员的，可以依托人民调解组织成立调解工作室。
条件许可行为
-/
def check_fa60f12b1b44_8 : Rule := ⟨.may, some "优秀的基层法律服务工作者担任人民调解员的", none, "依托人民调解组织成立调解工作室"⟩
theorem rule_fa60f12b1b44_8 (x : Request) :
    basis check_fa60f12b1b44_8 x = .allowed ↔ established check_fa60f12b1b44_8 x :=
  basis_iff check_fa60f12b1b44_8 x
example : tests check_fa60f12b1b44_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第三十三条（节选）　情节严重的，可以并处停业整顿一个月至三个月的处罚。
条件许可行为
-/
def check_fa60f12b1b44_33 : Rule := ⟨.may, some "情节严重的", none, "并处停业整顿一个月至三个月的处罚"⟩
theorem rule_fa60f12b1b44_33 (x : Request) :
    basis check_fa60f12b1b44_33 x = .allowed ↔ established check_fa60f12b1b44_33 x :=
  basis_iff check_fa60f12b1b44_33 x
example : tests check_fa60f12b1b44_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第二十二条（节选）　市（州）人民政府可以制定考核实施细则。
主体许可行为
-/
def check_f8489137bad8_22 : Rule := ⟨.may, none, some "市（州）人民政府", "制定考核实施细则"⟩
theorem rule_f8489137bad8_22 (x : Request) :
    basis check_f8489137bad8_22 x = .allowed ↔ established check_f8489137bad8_22 x :=
  basis_iff check_f8489137bad8_22 x
example : tests check_f8489137bad8_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第二十六条（节选）　市（州）人民政府可以在本辖区其他非重点区域执行重点区域大气污染防治措施。
主体许可行为
-/
def check_f8489137bad8_26 : Rule := ⟨.may, none, some "市（州）人民政府", "在本辖区其他非重点区域执行重点区域大气污染防治措施"⟩
theorem rule_f8489137bad8_26 (x : Request) :
    basis check_f8489137bad8_26 x = .allowed ↔ established check_f8489137bad8_26 x :=
  basis_iff check_f8489137bad8_26 x
example : tests check_f8489137bad8_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第四十九条（节选）　县级以上地方人民政府可以采取经济补偿等措施淘汰高排放机动车、非道路移动机械。
主体许可行为
-/
def check_f8489137bad8_49 : Rule := ⟨.may, none, some "县级以上地方人民政府", "采取经济补偿等措施淘汰高排放机动车、非道路移动机械"⟩
theorem rule_f8489137bad8_49 (x : Request) :
    basis check_f8489137bad8_49 x = .allowed ↔ established check_f8489137bad8_49 x :=
  basis_iff check_f8489137bad8_49 x
example : tests check_f8489137bad8_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第五十四条（节选）　任何单位和个人有权对破坏大熊猫国家公园的违法行为进行举报和投诉。
主体权利行使
-/
def check_a918762fe453_54 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏大熊猫国家公园的违法行为进行举报和投诉"⟩
theorem rule_a918762fe453_54 (x : Request) :
    basis check_a918762fe453_54 x = .entitled ↔ established check_a918762fe453_54 x :=
  basis_iff check_a918762fe453_54 x
example : tests check_a918762fe453_54 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第十条（节选）　缴费单位、职工有权按照规定查询缴费记录。
主体权利行使
-/
def check_de1a15ab58c6_10 : Rule := ⟨.right, none, some "缴费单位、职工", "按照规定查询缴费记录"⟩
theorem rule_de1a15ab58c6_10 (x : Request) :
    basis check_de1a15ab58c6_10 x = .entitled ↔ established check_de1a15ab58c6_10 x :=
  basis_iff check_de1a15ab58c6_10 x
example : tests check_de1a15ab58c6_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第十三条（节选）　省人民政府可以根据实际情况调整省失业保险调剂金的上缴比例。
主体许可行为
-/
def check_de1a15ab58c6_13 : Rule := ⟨.may, none, some "省人民政府", "根据实际情况调整省失业保险调剂金的上缴比例"⟩
theorem rule_de1a15ab58c6_13 (x : Request) :
    basis check_de1a15ab58c6_13 x = .allowed ↔ established check_de1a15ab58c6_13 x :=
  basis_iff check_de1a15ab58c6_13 x
example : tests check_de1a15ab58c6_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第三十四条（节选）　生产经营单位有权拒绝无关人员进入生产施工场所。
主体权利行使
-/
def check_57de30009e03_34 : Rule := ⟨.right, none, some "生产经营单位", "拒绝无关人员进入生产施工场所"⟩
theorem rule_57de30009e03_34 (x : Request) :
    basis check_57de30009e03_34 x = .entitled ↔ established check_57de30009e03_34 x :=
  basis_iff check_57de30009e03_34 x
example : tests check_57de30009e03_34 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第三十条（节选）　县级以上地方人民政府可以对自主创业者给予奖励补贴。
主体许可行为
-/
def check_d6911ad3f3a7_30 : Rule := ⟨.may, none, some "县级以上地方人民政府", "对自主创业者给予奖励补贴"⟩
theorem rule_d6911ad3f3a7_30 (x : Request) :
    basis check_d6911ad3f3a7_30 x = .allowed ↔ established check_d6911ad3f3a7_30 x :=
  basis_iff check_d6911ad3f3a7_30 x
example : tests check_d6911ad3f3a7_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第二十六条（节选）　对初次鉴定或者复查鉴定结论不服的，可以向省劳动能力鉴定机构申请再次鉴定。
条件许可行为
-/
def check_0b3ea3538ae3_26 : Rule := ⟨.may, some "对初次鉴定或者复查鉴定结论不服的", none, "向省劳动能力鉴定机构申请再次鉴定"⟩
theorem rule_0b3ea3538ae3_26 (x : Request) :
    basis check_0b3ea3538ae3_26 x = .allowed ↔ established check_0b3ea3538ae3_26 x :=
  basis_iff check_0b3ea3538ae3_26 x
example : tests check_0b3ea3538ae3_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第八条（节选）　常务委员会认为必要的，可以将有关问题列入常务委员会的监督工作安排。
条件许可行为
-/
def check_ea068b789041_8 : Rule := ⟨.may, some "常务委员会认为必要的", none, "将有关问题列入常务委员会的监督工作安排"⟩
theorem rule_ea068b789041_8 (x : Request) :
    basis check_ea068b789041_8 x = .allowed ↔ established check_ea068b789041_8 x :=
  basis_iff check_ea068b789041_8 x
example : tests check_ea068b789041_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第十六条（节选）　广播电视播出机构有权自主选择有节目传输经营权的广播电视传输单位、企业为其传输广播电视节目信号。
主体权利行使
-/
def check_e334d9eded5e_16 : Rule := ⟨.right, none, some "广播电视播出机构", "自主选择有节目传输经营权的广播电视传输单位、企业为其传输广播电视节目信号"⟩
theorem rule_e334d9eded5e_16 (x : Request) :
    basis check_e334d9eded5e_16 x = .entitled ↔ established check_e334d9eded5e_16 x :=
  basis_iff check_e334d9eded5e_16 x
example : tests check_e334d9eded5e_16 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第二十八条（节选）　志愿者组织可以依法接受社会捐赠和资助。
主体许可行为
-/
def check_1daca8618902_28 : Rule := ⟨.may, none, some "志愿者组织", "依法接受社会捐赠和资助"⟩
theorem rule_1daca8618902_28 (x : Request) :
    basis check_1daca8618902_28 x = .allowed ↔ established check_1daca8618902_28 x :=
  basis_iff check_1daca8618902_28 x
example : tests check_1daca8618902_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第二十七条（节选）　政务服务管理机构可以组织开展代办、预约办理服务。
主体许可行为
-/
def check_30b9508c6962_27 : Rule := ⟨.may, none, some "政务服务管理机构", "组织开展代办、预约办理服务"⟩
theorem rule_30b9508c6962_27 (x : Request) :
    basis check_30b9508c6962_27 x = .allowed ↔ established check_30b9508c6962_27 x :=
  basis_iff check_30b9508c6962_27 x
example : tests check_30b9508c6962_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第三十三条（节选）　被审计单位对审计机关作出的政府投资建设项目有关财务收支的审计决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_cf9894ad5548_33 : Rule := ⟨.may, some "被审计单位对审计机关作出的政府投资建设项目有关财务收支的审计决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_cf9894ad5548_33 (x : Request) :
    basis check_cf9894ad5548_33 x = .allowed ↔ established check_cf9894ad5548_33 x :=
  basis_iff check_cf9894ad5548_33 x
example : tests check_cf9894ad5548_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第二十一条（节选）　自然人、法人和非法人组织可以通过合法、正当的方式收集非公共数据。
主体许可行为
-/
def check_183c35c39f87_21 : Rule := ⟨.may, none, some "自然人、法人和非法人组织", "通过合法、正当的方式收集非公共数据"⟩
theorem rule_183c35c39f87_21 (x : Request) :
    basis check_183c35c39f87_21 x = .allowed ↔ established check_183c35c39f87_21 x :=
  basis_iff check_183c35c39f87_21 x
example : tests check_183c35c39f87_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第二十七条（节选）　市（州）数据管理机构可以组织编制本行政区域公共数据开放子目录。
主体许可行为
-/
def check_183c35c39f87_27 : Rule := ⟨.may, none, some "市（州）数据管理机构", "组织编制本行政区域公共数据开放子目录"⟩
theorem rule_183c35c39f87_27 (x : Request) :
    basis check_183c35c39f87_27 x = .allowed ↔ established check_183c35c39f87_27 x :=
  basis_iff check_183c35c39f87_27 x
example : tests check_183c35c39f87_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第三十八条（节选）　自然人、法人和非法人组织可以依法使用、加工合法取得的数据；
主体许可行为
-/
def check_183c35c39f87_38 : Rule := ⟨.may, none, some "自然人、法人和非法人组织", "依法使用、加工合法取得的数据"⟩
theorem rule_183c35c39f87_38 (x : Request) :
    basis check_183c35c39f87_38 x = .allowed ↔ established check_183c35c39f87_38 x :=
  basis_iff check_183c35c39f87_38 x
example : tests check_183c35c39f87_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第十一条（节选）　旅游经营者可以依法成立或者加入旅游行业组织。
主体许可行为
-/
def check_c49cfdfca5ba_11 : Rule := ⟨.may, none, some "旅游经营者", "依法成立或者加入旅游行业组织"⟩
theorem rule_c49cfdfca5ba_11 (x : Request) :
    basis check_c49cfdfca5ba_11 x = .allowed ↔ established check_c49cfdfca5ba_11 x :=
  basis_iff check_c49cfdfca5ba_11 x
example : tests check_c49cfdfca5ba_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第十二条（节选）　未成年人遭受父母或者其他监护人遗弃、虐待的，可以向公安、民政、教育等有关部门以及所在学校、居民委员会、村民委员会、共产主义青年团、妇女联合会、残疾人联合会请求保护。
条件许可行为
-/
def check_fc14fff78fca_12 : Rule := ⟨.may, some "未成年人遭受父母或者其他监护人遗弃、虐待的", none, "向公安、民政、教育等有关部门以及所在学校、居民委员会、村民委员会、共产主义青年团、妇女联合会、残疾人联合会请求保护"⟩
theorem rule_fc14fff78fca_12 (x : Request) :
    basis check_fc14fff78fca_12 x = .allowed ↔ established check_fc14fff78fca_12 x :=
  basis_iff check_fc14fff78fca_12 x
example : tests check_fc14fff78fca_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第八十三条（节选）　人民法院审理离婚、抚养、收养、监护、探望等案件涉及未成年人的，可以自行或者委托社会组织等对未成年人的相关情况进行社会调查。
条件许可行为
-/
def check_fc14fff78fca_83 : Rule := ⟨.may, some "人民法院审理离婚、抚养、收养、监护、探望等案件涉及未成年人的", none, "自行或者委托社会组织等对未成年人的相关情况进行社会调查"⟩
theorem rule_fc14fff78fca_83 (x : Request) :
    basis check_fc14fff78fca_83 x = .allowed ↔ established check_fc14fff78fca_83 x :=
  basis_iff check_fc14fff78fca_83 x
example : tests check_fc14fff78fca_83 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第八十五条（节选）　公安机关、人民检察院、人民法院和司法行政部门可以根据需要通过购买服务方式鼓励和支持社会组织、社会工作者参与涉及未成年人案件中未成年人的心理干预、法律援助、社会调查、社会观护、教育矫治、社区矫正等工作。
主体许可行为
-/
def check_fc14fff78fca_85 : Rule := ⟨.may, none, some "公安机关、人民检察院、人民法院和司法行政部门", "根据需要通过购买服务方式鼓励和支持社会组织、社会工作者参与涉及未成年人案件中未成年人的心理干预、法律援助、社会调查、社会观护、教育矫治、社区矫正等工作"⟩
theorem rule_fc14fff78fca_85 (x : Request) :
    basis check_fc14fff78fca_85 x = .allowed ↔ established check_fc14fff78fca_85 x :=
  basis_iff check_fc14fff78fca_85 x
example : tests check_fc14fff78fca_85 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第二十六条（节选）　具备条件的，可以利用机关内部场所或者以电视电话、网络视频等方式举办。
条件许可行为
-/
def check_95d83ec817d1_26 : Rule := ⟨.may, some "具备条件的", none, "利用机关内部场所或者以电视电话、网络视频等方式举办"⟩
theorem rule_95d83ec817d1_26 (x : Request) :
    basis check_95d83ec817d1_26 x = .allowed ↔ established check_95d83ec817d1_26 x :=
  basis_iff check_95d83ec817d1_26 x
example : tests check_95d83ec817d1_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第十三条（节选）　当事人对否决有异议的，可以提交村民会议或者村民代表会议讨论决定。
条件许可行为
-/
def check_818dbe345820_13 : Rule := ⟨.may, some "当事人对否决有异议的", none, "提交村民会议或者村民代表会议讨论决定"⟩
theorem rule_818dbe345820_13 (x : Request) :
    basis check_818dbe345820_13 x = .allowed ↔ established check_818dbe345820_13 x :=
  basis_iff check_818dbe345820_13 x
example : tests check_818dbe345820_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第二十条（节选）　标准化行政主管部门在进行标准实施情况监督检查时，可以查阅、复制标准文本以及有关标准的实施文件和原始资料并对被检查者的技术和商业秘密予以保密。
条件许可行为
-/
def check_69bcf05b0150_20 : Rule := ⟨.may, some "标准化行政主管部门在进行标准实施情况监督检查时", none, "查阅、复制标准文本以及有关标准的实施文件和原始资料并对被检查者的技术和商业秘密予以保密"⟩
theorem rule_69bcf05b0150_20 (x : Request) :
    basis check_69bcf05b0150_20 x = .allowed ↔ established check_69bcf05b0150_20 x :=
  basis_iff check_69bcf05b0150_20 x
example : tests check_69bcf05b0150_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第十六条（节选）　土葬改革区内的公民死亡后，可以实行土葬。
条件许可行为
-/
def check_9ebfc8ee6000_16 : Rule := ⟨.may, some "土葬改革区内的公民死亡后", none, "实行土葬"⟩
theorem rule_9ebfc8ee6000_16 (x : Request) :
    basis check_9ebfc8ee6000_16 x = .allowed ↔ established check_9ebfc8ee6000_16 x :=
  basis_iff check_9ebfc8ee6000_16 x
example : tests check_9ebfc8ee6000_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第三十九条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或向人民法院提起诉讼。
条件许可行为
-/
def check_9ebfc8ee6000_39 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或向人民法院提起诉讼"⟩
theorem rule_9ebfc8ee6000_39 (x : Request) :
    basis check_9ebfc8ee6000_39 x = .allowed ↔ established check_9ebfc8ee6000_39 x :=
  basis_iff check_9ebfc8ee6000_39 x
example : tests check_9ebfc8ee6000_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文节选
第七条（节选）　省人民代表大会民族宗教委员会审议时，可以邀请省人民代表大会有关专门委员会的组成人员以及报请批准的民族自治地方人民代表大会常务委员会的组成人员列席会议。
条件许可行为
-/
def check_b079fe003397_7 : Rule := ⟨.may, some "省人民代表大会民族宗教委员会审议时", none, "邀请省人民代表大会有关专门委员会的组成人员以及报请批准的民族自治地方人民代表大会常务委员会的组成人员列席会议"⟩
theorem rule_b079fe003397_7 (x : Request) :
    basis check_b079fe003397_7 x = .allowed ↔ established check_b079fe003397_7 x :=
  basis_iff check_b079fe003397_7 x
example : tests check_b079fe003397_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第十二条（节选）　公民、法人和其他组织发现任何单位和个人有污染、破坏沱江流域水生态环境行为的，有权向负有水生态环境保护监督管理职责的部门举报、投诉。
条件权利行使
-/
def check_faf4e3e98b56_12 : Rule := ⟨.right, some "公民、法人和其他组织发现任何单位和个人有污染、破坏沱江流域水生态环境行为的", none, "向负有水生态环境保护监督管理职责的部门举报、投诉"⟩
theorem rule_faf4e3e98b56_12 (x : Request) :
    basis check_faf4e3e98b56_12 x = .entitled ↔ established check_faf4e3e98b56_12 x :=
  basis_iff check_faf4e3e98b56_12 x
example : tests check_faf4e3e98b56_12 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第十四条（节选）　县级以上地方人民政府可以聘请社会监督员对下级人民政府及其部门履行职责情况、河湖管理保护效果进行监督和评价。
主体许可行为
-/
def check_faf4e3e98b56_14 : Rule := ⟨.may, none, some "县级以上地方人民政府", "聘请社会监督员对下级人民政府及其部门履行职责情况、河湖管理保护效果进行监督和评价"⟩
theorem rule_faf4e3e98b56_14 (x : Request) :
    basis check_faf4e3e98b56_14 x = .allowed ↔ established check_faf4e3e98b56_14 x :=
  basis_iff check_faf4e3e98b56_14 x
example : tests check_faf4e3e98b56_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第三十五条（节选）　任何单位和个人有权对发现的河湖管理保护问题进行投诉、举报。
主体权利行使
-/
def check_f73a5d331b4b_35 : Rule := ⟨.right, none, some "任何单位和个人", "对发现的河湖管理保护问题进行投诉、举报"⟩
theorem rule_f73a5d331b4b_35 (x : Request) :
    basis check_f73a5d331b4b_35 x = .entitled ↔ established check_f73a5d331b4b_35 x :=
  basis_iff check_f73a5d331b4b_35 x
example : tests check_f73a5d331b4b_35 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文节选
第十一条（节选）　经济困难公民、符合法定条件的其他当事人为维护自身合法权益没有委托代理人或者辩护人的，可以申请法律援助。
条件许可行为
-/
def check_7debec27dd99_11 : Rule := ⟨.may, some "经济困难公民、符合法定条件的其他当事人为维护自身合法权益没有委托代理人或者辩护人的", none, "申请法律援助"⟩
theorem rule_7debec27dd99_11 (x : Request) :
    basis check_7debec27dd99_11 x = .allowed ↔ established check_7debec27dd99_11 x :=
  basis_iff check_7debec27dd99_11 x
example : tests check_7debec27dd99_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第四十九条（节选）　县、镇人民政府可以通过购买基层公共服务、设置环保公益岗位等形式加强泸沽湖生态环境保护工作。
主体许可行为
-/
def check_1c156a77d699_49 : Rule := ⟨.may, none, some "县、镇人民政府", "通过购买基层公共服务、设置环保公益岗位等形式加强泸沽湖生态环境保护工作"⟩
theorem rule_1c156a77d699_49 (x : Request) :
    basis check_1c156a77d699_49 x = .allowed ↔ established check_1c156a77d699_49 x :=
  basis_iff check_1c156a77d699_49 x
example : tests check_1c156a77d699_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第二十三条（节选）　省人民政府测绘地理信息主管部门可以委托市（州）人民政府测绘地理信息主管部门按照规定组织实施本行政区域内测绘成果汇交工作。
主体许可行为
-/
def check_1e26ca2df728_23 : Rule := ⟨.may, none, some "省人民政府测绘地理信息主管部门", "委托市（州）人民政府测绘地理信息主管部门按照规定组织实施本行政区域内测绘成果汇交工作"⟩
theorem rule_1e26ca2df728_23 (x : Request) :
    basis check_1e26ca2df728_23 x = .allowed ↔ established check_1e26ca2df728_23 x :=
  basis_iff check_1e26ca2df728_23 x
example : tests check_1e26ca2df728_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第三十五条（节选）　有地图审核权的测绘地理信息主管部门可以委托具有相应条件的地图审查工作机构审查地图内容。
主体许可行为
-/
def check_1e26ca2df728_35 : Rule := ⟨.may, none, some "有地图审核权的测绘地理信息主管部门", "委托具有相应条件的地图审查工作机构审查地图内容"⟩
theorem rule_1e26ca2df728_35 (x : Request) :
    basis check_1e26ca2df728_35 x = .allowed ↔ established check_1e26ca2df728_35 x :=
  basis_iff check_1e26ca2df728_35 x
example : tests check_1e26ca2df728_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第五十三条（节选）　县级以上保护消费者权益委员会可以根据需要建立基层分会、投诉站、服务站。
主体许可行为
-/
def check_4ba3cd5029e6_53 : Rule := ⟨.may, none, some "县级以上保护消费者权益委员会", "根据需要建立基层分会、投诉站、服务站"⟩
theorem rule_4ba3cd5029e6_53 (x : Request) :
    basis check_4ba3cd5029e6_53 x = .allowed ↔ established check_4ba3cd5029e6_53 x :=
  basis_iff check_4ba3cd5029e6_53 x
example : tests check_4ba3cd5029e6_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第五十八条（节选）　消费者与经营者发生消费争议时，可以依据仲裁协议依法申请仲裁。
条件许可行为
-/
def check_4ba3cd5029e6_58 : Rule := ⟨.may, some "消费者与经营者发生消费争议时", none, "依据仲裁协议依法申请仲裁"⟩
theorem rule_4ba3cd5029e6_58 (x : Request) :
    basis check_4ba3cd5029e6_58 x = .allowed ↔ established check_4ba3cd5029e6_58 x :=
  basis_iff check_4ba3cd5029e6_58 x
example : tests check_4ba3cd5029e6_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第五十九条（节选）　消费者与经营者发生消费争议时，可以向人民法院提起民事诉讼。
条件许可行为
-/
def check_4ba3cd5029e6_59 : Rule := ⟨.may, some "消费者与经营者发生消费争议时", none, "向人民法院提起民事诉讼"⟩
theorem rule_4ba3cd5029e6_59 (x : Request) :
    basis check_4ba3cd5029e6_59 x = .allowed ↔ established check_4ba3cd5029e6_59 x :=
  basis_iff check_4ba3cd5029e6_59 x
example : tests check_4ba3cd5029e6_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第九条（节选）　当事人对回避决定不服的，可以向价格鉴证机构的上一级价格主管部门提出复议。
条件许可行为
-/
def check_c5d6f5f885ee_9 : Rule := ⟨.may, some "当事人对回避决定不服的", none, "向价格鉴证机构的上一级价格主管部门提出复议"⟩
theorem rule_c5d6f5f885ee_9 (x : Request) :
    basis check_c5d6f5f885ee_9 x = .allowed ↔ established check_c5d6f5f885ee_9 x :=
  basis_iff check_c5d6f5f885ee_9 x
example : tests check_c5d6f5f885ee_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第十九条（节选）　经整改仍不符合要求或者多次出现施工质量问题的，可以依法依规采取纳入企业失信记录等措施。
条件许可行为
-/
def check_ce5c5d4d2554_19 : Rule := ⟨.may, some "经整改仍不符合要求或者多次出现施工质量问题的", none, "依法依规采取纳入企业失信记录等措施"⟩
theorem rule_ce5c5d4d2554_19 (x : Request) :
    basis check_ce5c5d4d2554_19 x = .allowed ↔ established check_ce5c5d4d2554_19 x :=
  basis_iff check_ce5c5d4d2554_19 x
example : tests check_ce5c5d4d2554_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第十九条（节选）　机关、社会团体、企业事业单位、村（居）民委员会以及其他组织可以通过多种形式广泛开展健康科普活动。
主体许可行为
-/
def check_8e0aa98900ac_19 : Rule := ⟨.may, none, some "机关、社会团体、企业事业单位、村（居）民委员会以及其他组织", "通过多种形式广泛开展健康科普活动"⟩
theorem rule_8e0aa98900ac_19 (x : Request) :
    basis check_8e0aa98900ac_19 x = .allowed ↔ established check_8e0aa98900ac_19 x :=
  basis_iff check_8e0aa98900ac_19 x
example : tests check_8e0aa98900ac_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第二十三条（节选）　业主可以委托他人参加业主大会会议。
主体许可行为
-/
def check_c3961b007c34_23 : Rule := ⟨.may, none, some "业主", "委托他人参加业主大会会议"⟩
theorem rule_c3961b007c34_23 (x : Request) :
    basis check_c3961b007c34_23 x = .allowed ↔ established check_c3961b007c34_23 x :=
  basis_iff check_c3961b007c34_23 x
example : tests check_c3961b007c34_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第二十九条（节选）　老旧小区以及建设单位已经不存在的物业服务区域筹备首次业主大会会议的，县（市、区）人民政府可以给予补助。
条件许可行为
-/
def check_c3961b007c34_29 : Rule := ⟨.may, some "老旧小区以及建设单位已经不存在的物业服务区域筹备首次业主大会会议的", some "县（市、区）人民政府", "给予补助"⟩
theorem rule_c3961b007c34_29 (x : Request) :
    basis check_c3961b007c34_29 x = .allowed ↔ established check_c3961b007c34_29 x :=
  basis_iff check_c3961b007c34_29 x
example : tests check_c3961b007c34_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
