import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第六条（节选）　对在自贸试验区制度创新和建设发展中做出重大贡献的单位和个人，可以依照有关规定给予表彰奖励。
可选办理方式
-/
def check_d2f6b02d9abf_6 : Rule := ⟨"对在自贸试验区制度创新和建设发展中做出重大贡献的单位和个人，", none, some "依照有关规定", .method, "给予", "表彰奖励"⟩
theorem rule_d2f6b02d9abf_6 (e : Evidence) (c : Claim) :
    review check_d2f6b02d9abf_6 e c = .supported ↔ supported check_d2f6b02d9abf_6 e c :=
  supported_iff check_d2f6b02d9abf_6 e c
example : tests check_d2f6b02d9abf_6 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第三十一条（节选）　必要时，可以临时举行会议。
可选议事与提交程序
-/
def check_42ec4a660a56_31 : Rule := ⟨"必要时，", some "必要时", some "临时", .convene, "举行", "会议"⟩
theorem rule_42ec4a660a56_31 (e : Evidence) (c : Claim) :
    review check_42ec4a660a56_31 e c = .supported ↔ supported check_42ec4a660a56_31 e c :=
  supported_iff check_42ec4a660a56_31 e c
example : tests check_42ec4a660a56_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第十六条（节选）　主任可以委托副主任召集并主持。
可选委托、授权及邀请
-/
def check_af71b7de1f3a_16 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任召集并主持"⟩
theorem rule_af71b7de1f3a_16 (e : Evidence) (c : Claim) :
    review check_af71b7de1f3a_16 e c = .supported ↔ supported check_af71b7de1f3a_16 e c :=
  supported_iff check_af71b7de1f3a_16 e c
example : tests check_af71b7de1f3a_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文节选
第十七条（节选）　中小学校可以设立专（兼）职教练员岗位，
可选组织及规划
-/
def check_0014102361e9_17 : Rule := ⟨"中小学校", none, none, .organization, "设立", "专（兼）职教练员岗位"⟩
theorem rule_0014102361e9_17 (e : Evidence) (c : Claim) :
    review check_0014102361e9_17 e c = .supported ↔ supported check_0014102361e9_17 e c :=
  supported_iff check_0014102361e9_17 e c
example : tests check_0014102361e9_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第六条（节选）　依法成立的红十字会、慈善会、公募基金会按照法律、法规规定可以开展与其宗旨相适应的募捐活动。
可选组织及规划
-/
def check_34028403cd11_6 : Rule := ⟨"依法成立的红十字会、慈善会、公募基金会按照法律、法规规定", none, none, .organization, "开展", "与其宗旨相适应的募捐活动"⟩
theorem rule_34028403cd11_6 (e : Evidence) (c : Claim) :
    review check_34028403cd11_6 e c = .supported ↔ supported check_34028403cd11_6 e c :=
  supported_iff check_34028403cd11_6 e c
example : tests check_34028403cd11_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第二十八条（节选）　根据需要，可以听取审计查出突出问题的责任部门、单位的整改情况报告，
可选议事与提交程序
-/
def check_937e2cef25da_28 : Rule := ⟨"根据需要，", some "根据需要", none, .convene, "听取", "审计查出突出问题的责任部门、单位的整改情况报告"⟩
theorem rule_937e2cef25da_28 (e : Evidence) (c : Claim) :
    review check_937e2cef25da_28 e c = .supported ↔ supported check_937e2cef25da_28 e c :=
  supported_iff check_937e2cef25da_28 e c
example : tests check_937e2cef25da_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第三十九条（节选）　必要时，常务委员会可以作出相应的决议。
可选决策程序
-/
def check_937e2cef25da_39 : Rule := ⟨"必要时，常务委员会", some "必要时", none, .decision, "作出", "相应的决议"⟩
theorem rule_937e2cef25da_39 (e : Evidence) (c : Claim) :
    review check_937e2cef25da_39 e c = .supported ↔ supported check_937e2cef25da_39 e c :=
  supported_iff check_937e2cef25da_39 e c
example : tests check_937e2cef25da_39 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第十八条（节选）　驻在乡、民族乡、镇的企业事业单位的职工，可以参加县级人民代表大会代表的选举；
可选议事与提交程序
-/
def check_27397d0c188a_18 : Rule := ⟨"驻在乡、民族乡、镇的企业事业单位的职工，", none, none, .convene, "参加", "县级人民代表大会代表的选举"⟩
theorem rule_27397d0c188a_18 (e : Evidence) (c : Claim) :
    review check_27397d0c188a_18 e c = .supported ↔ supported check_27397d0c188a_18 e c :=
  supported_iff check_27397d0c188a_18 e c
example : tests check_27397d0c188a_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第四十七条（节选）　各政党、各人民团体或者选民十人以上联名可以推荐补选的代表候选人。
可选申请及提议
-/
def check_27397d0c188a_47 : Rule := ⟨"各政党、各人民团体或者选民十人以上联名", none, none, .request, "推荐", "补选的代表候选人"⟩
theorem rule_27397d0c188a_47 (e : Evidence) (c : Claim) :
    review check_27397d0c188a_47 e c = .supported ↔ supported check_27397d0c188a_47 e c :=
  supported_iff check_27397d0c188a_47 e c
example : tests check_27397d0c188a_47 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第十一条（节选）　对地方性法规案中的重大问题或者重大的专门性问题，主席团常务主席可以召开各代表团团长会议或者各代表团推荐的有关代表会议进行讨论，
可选议事与提交程序
-/
def check_fc8a9b27dd84_11 : Rule := ⟨"对地方性法规案中的重大问题或者重大的专门性问题，主席团常务主席", none, none, .convene, "召开", "各代表团团长会议或者各代表团推荐的有关代表会议进行讨论"⟩
theorem rule_fc8a9b27dd84_11 (e : Evidence) (c : Claim) :
    review check_fc8a9b27dd84_11 e c = .supported ↔ supported check_fc8a9b27dd84_11 e c :=
  supported_iff check_fc8a9b27dd84_11 e c
example : tests check_fc8a9b27dd84_11 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第十三条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_fc8a9b27dd84_13 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_fc8a9b27dd84_13 (e : Evidence) (c : Claim) :
    review check_fc8a9b27dd84_13 e c = .supported ↔ supported check_fc8a9b27dd84_13 e c :=
  supported_iff check_fc8a9b27dd84_13 e c
example : tests check_fc8a9b27dd84_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第十九条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_fc8a9b27dd84_19 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_fc8a9b27dd84_19 (e : Evidence) (c : Claim) :
    review check_fc8a9b27dd84_19 e c = .supported ↔ supported check_fc8a9b27dd84_19 e c :=
  supported_iff check_fc8a9b27dd84_19 e c
example : tests check_fc8a9b27dd84_19 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第三十二条（节选）　列入常务委员会会议审议的地方性法规案，因对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_fc8a9b27dd84_32 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_fc8a9b27dd84_32 (e : Evidence) (c : Claim) :
    review check_fc8a9b27dd84_32 e c = .supported ↔ supported check_fc8a9b27dd84_32 e c :=
  supported_iff check_fc8a9b27dd84_32 e c
example : tests check_fc8a9b27dd84_32 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第二十四条（节选）　地方金融组织可以依法建立行业自律组织，
可选组织及规划
-/
def check_3267d4dc36fb_24 : Rule := ⟨"地方金融组织", none, some "依法", .organization, "建立", "行业自律组织"⟩
theorem rule_3267d4dc36fb_24 (e : Evidence) (c : Claim) :
    review check_3267d4dc36fb_24 e c = .supported ↔ supported check_3267d4dc36fb_24 e c :=
  supported_iff check_3267d4dc36fb_24 e c
example : tests check_3267d4dc36fb_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第二十一条（节选）　中小学校、幼儿园可以根据实际需要，建立家长委员会制度，
可选组织及规划
-/
def check_9d2f422ff47c_21 : Rule := ⟨"中小学校、幼儿园", none, some "根据实际需要", .organization, "建立", "家长委员会制度"⟩
theorem rule_9d2f422ff47c_21 (e : Evidence) (c : Claim) :
    review check_9d2f422ff47c_21 e c = .supported ↔ supported check_9d2f422ff47c_21 e c :=
  supported_iff check_9d2f422ff47c_21 e c
example : tests check_9d2f422ff47c_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第三十三条（节选）　小型、微型企业、个体工商户等规模较小的生产经营单位，可以根据本单位实际，制定综合性的安全生产规章制度。
可选组织及规划
-/
def check_a33ab50857a3_33 : Rule := ⟨"小型、微型企业、个体工商户等规模较小的生产经营单位，", none, some "根据本单位实际", .organization, "制定", "综合性的安全生产规章制度"⟩
theorem rule_a33ab50857a3_33 (e : Evidence) (c : Claim) :
    review check_a33ab50857a3_33 e c = .supported ↔ supported check_a33ab50857a3_33 e c :=
  supported_iff check_a33ab50857a3_33 e c
example : tests check_a33ab50857a3_33 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第三十条（节选）　符合最低生活保障条件或者特困人员救助供养条件的宗教教职人员，可以按照规定申请相应保障。
可选申请及提议
-/
def check_39a4b2aab65b_30 : Rule := ⟨"符合最低生活保障条件或者特困人员救助供养条件的宗教教职人员，", none, some "按照规定", .request, "申请", "相应保障"⟩
theorem rule_39a4b2aab65b_30 (e : Evidence) (c : Claim) :
    review check_39a4b2aab65b_30 e c = .supported ↔ supported check_39a4b2aab65b_30 e c :=
  supported_iff check_39a4b2aab65b_30 e c
example : tests check_39a4b2aab65b_30 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第二十七条（节选）　其他担任领导职务的科技人员，是科技成果的主要完成人或者对科技成果转化作出重要贡献的，可以依法给予现金、股份或者出资比例等奖励和报酬。
可选办理方式
-/
def check_47414119b925_27 : Rule := ⟨"其他担任领导职务的科技人员，是科技成果的主要完成人或者对科技成果转化作出重要贡献的，", none, some "依法", .method, "给予", "现金、股份或者出资比例等奖励和报酬"⟩
theorem rule_47414119b925_27 (e : Evidence) (c : Claim) :
    review check_47414119b925_27 e c = .supported ↔ supported check_47414119b925_27 e c :=
  supported_iff check_47414119b925_27 e c
example : tests check_47414119b925_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第四十条（节选）　以国有土地使用权作价出资或者入股形成的股权，可以委托有资格的国有股权管理单位持有，
可选委托、授权及邀请
-/
def check_291b9d3cfd4d_40 : Rule := ⟨"以国有土地使用权作价出资或者入股形成的股权，", none, none, .entrust, "委托", "有资格的国有股权管理单位持有"⟩
theorem rule_291b9d3cfd4d_40 (e : Evidence) (c : Claim) :
    review check_291b9d3cfd4d_40 e c = .supported ↔ supported check_291b9d3cfd4d_40 e c :=
  supported_iff check_291b9d3cfd4d_40 e c
example : tests check_291b9d3cfd4d_40 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第八条（节选）　各级归国华侨联合会可以依法推荐本级人民代表大会归侨、侨眷代表候选人。
可选申请及提议
-/
def check_b1fc0502039e_8 : Rule := ⟨"各级归国华侨联合会", none, some "依法", .request, "推荐", "本级人民代表大会归侨、侨眷代表候选人"⟩
theorem rule_b1fc0502039e_8 (e : Evidence) (c : Claim) :
    review check_b1fc0502039e_8 e c = .supported ↔ supported check_b1fc0502039e_8 e c :=
  supported_iff check_b1fc0502039e_8 e c
example : tests check_b1fc0502039e_8 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189fbe203782b4d
原文节选
第八条（节选）　县级以上红十字会可以按照《中华人民共和国红十字会法》《中华人民共和国慈善法》《湖南省募捐条例》的规定开展募捐活动，
可选组织及规划
-/
def check_d16895b023b7_8 : Rule := ⟨"县级以上红十字会", none, some "按照《中华人民共和国红十字会法》《中华人民共和国慈善法》《湖南省募捐条例》的规定", .organization, "开展", "募捐活动"⟩
theorem rule_d16895b023b7_8 (e : Evidence) (c : Claim) :
    review check_d16895b023b7_8 e c = .supported ↔ supported check_d16895b023b7_8 e c :=
  supported_iff check_d16895b023b7_8 e c
example : tests check_d16895b023b7_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第十八条（节选）　县级以上人民政府对非物质文化遗产资源丰富、集中且保存比较完整的特定区域，可以实行区域性整体保护。
可选办理方式
-/
def check_026da5afed9f_18 : Rule := ⟨"县级以上人民政府对非物质文化遗产资源丰富、集中且保存比较完整的特定区域，", none, none, .method, "实行", "区域性整体保护"⟩
theorem rule_026da5afed9f_18 (e : Evidence) (c : Claim) :
    review check_026da5afed9f_18 e c = .supported ↔ supported check_026da5afed9f_18 e c :=
  supported_iff check_026da5afed9f_18 e c
example : tests check_026da5afed9f_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第八条（节选）　设立管理机构的开发区，开发区所在地人民政府及其有关部门可以建立与开发区管理机构的沟通协作机制，
可选组织及规划
-/
def check_119c4f63454a_8 : Rule := ⟨"设立管理机构的开发区，开发区所在地人民政府及其有关部门", none, none, .organization, "建立", "与开发区管理机构的沟通协作机制"⟩
theorem rule_119c4f63454a_8 (e : Evidence) (c : Claim) :
    review check_119c4f63454a_8 e c = .supported ↔ supported check_119c4f63454a_8 e c :=
  supported_iff check_119c4f63454a_8 e c
example : tests check_119c4f63454a_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第二十三条（节选）　志愿服务活动组织者、志愿者、志愿服务对象在志愿服务活动中发生争议的，当事人可以协商解决，
可选办理方式
-/
def check_5f2c037b88ce_23 : Rule := ⟨"志愿服务活动组织者、志愿者、志愿服务对象在志愿服务活动中发生争议的，当事人", none, none, .method, "协商", "解决"⟩
theorem rule_5f2c037b88ce_23 (e : Evidence) (c : Claim) :
    review check_5f2c037b88ce_23 e c = .supported ↔ supported check_5f2c037b88ce_23 e c :=
  supported_iff check_5f2c037b88ce_23 e c
example : tests check_5f2c037b88ce_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第二十八条（节选）　具备条件的地方，可以按照《基金会管理条例》的规定设立志愿服务基金会，
可选组织及规划
-/
def check_5f2c037b88ce_28 : Rule := ⟨"具备条件的地方，", none, some "按照《基金会管理条例》的规定", .organization, "设立", "志愿服务基金会"⟩
theorem rule_5f2c037b88ce_28 (e : Evidence) (c : Claim) :
    review check_5f2c037b88ce_28 e c = .supported ↔ supported check_5f2c037b88ce_28 e c :=
  supported_iff check_5f2c037b88ce_28 e c
example : tests check_5f2c037b88ce_28 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第十八条（节选）　根据县（市、区）的实际需要，承担初中起点农村初中、小学、幼儿园教师公费定向培养工作的省属普通高校，可以安排一定数量的招生计划，
可选组织及规划
-/
def check_1f3a8252a692_18 : Rule := ⟨"根据县（市、区）的实际需要，承担初中起点农村初中、小学、幼儿园教师公费定向培养工作的省属普通高校，", none, none, .organization, "安排", "一定数量的招生计划"⟩
theorem rule_1f3a8252a692_18 (e : Evidence) (c : Claim) :
    review check_1f3a8252a692_18 e c = .supported ↔ supported check_1f3a8252a692_18 e c :=
  supported_iff check_1f3a8252a692_18 e c
example : tests check_1f3a8252a692_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第八条（节选）　对其合法持有的数据，依法或者按照约定享有数据使用权益，可以进行开发利用；
可选办理方式
-/
def check_466adab482f1_8 : Rule := ⟨"对其合法持有的数据，依法或者按照约定享有数据使用权益，", none, none, .method, "进行", "开发利用"⟩
theorem rule_466adab482f1_8 (e : Evidence) (c : Claim) :
    review check_466adab482f1_8 e c = .supported ↔ supported check_466adab482f1_8 e c :=
  supported_iff check_466adab482f1_8 e c
example : tests check_466adab482f1_8 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第二十一条（节选）　单位和个人依照相关法律、法规的规定，在确保水利工程安全、生态安全、水质不降低、主要功能不改变、服从防汛抗旱指挥调度和水资源调度的前提下，可以开展供水、旅游、科普、文化教育等综合利用活动。
可选组织及规划
-/
def check_d4af416641b6_21 : Rule := ⟨"单位和个人依照相关法律、法规的规定，在确保水利工程安全、生态安全、水质不降低、主要功能不改变、服从防汛抗旱指挥调度和水资源调度的前提下，", none, none, .organization, "开展", "供水、旅游、科普、文化教育等综合利用活动"⟩
theorem rule_d4af416641b6_21 (e : Evidence) (c : Claim) :
    review check_d4af416641b6_21 e c = .supported ↔ supported check_d4af416641b6_21 e c :=
  supported_iff check_d4af416641b6_21 e c
example : tests check_d4af416641b6_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第十八条（节选）　县级以上人民政府爱卫会可以聘任爱国卫生监督员。
可选办理方式
-/
def check_e37cac71110d_18 : Rule := ⟨"县级以上人民政府爱卫会", none, none, .method, "聘任", "爱国卫生监督员"⟩
theorem rule_e37cac71110d_18 (e : Evidence) (c : Claim) :
    review check_e37cac71110d_18 e c = .supported ↔ supported check_e37cac71110d_18 e c :=
  supported_iff check_e37cac71110d_18 e c
example : tests check_e37cac71110d_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第十五条（节选）　县以上科协和具有社会团体法人资格的学会、科协基层组织，可以依法设立企业法人或者非法人经营机构从事技术开发、技术转让、技术咨询等经营活动，
可选组织及规划
-/
def check_fd3023166bb4_15 : Rule := ⟨"县以上科协和具有社会团体法人资格的学会、科协基层组织，", none, some "依法", .organization, "设立", "企业法人或者非法人经营机构从事技术开发、技术转让、技术咨询等经营活动"⟩
theorem rule_fd3023166bb4_15 (e : Evidence) (c : Claim) :
    review check_fd3023166bb4_15 e c = .supported ↔ supported check_fd3023166bb4_15 e c :=
  supported_iff check_fd3023166bb4_15 e c
example : tests check_fd3023166bb4_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第二十五条（节选）　职工代表大会可以设立若干职工代表团(组)、专门委员会或者专门小组，
可选组织及规划
-/
def check_ea90f1dccf19_25 : Rule := ⟨"职工代表大会", none, none, .organization, "设立", "若干职工代表团(组)、专门委员会或者专门小组"⟩
theorem rule_ea90f1dccf19_25 (e : Evidence) (c : Claim) :
    review check_ea90f1dccf19_25 e c = .supported ↔ supported check_ea90f1dccf19_25 e c :=
  supported_iff check_ea90f1dccf19_25 e c
example : tests check_ea90f1dccf19_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第三十五条（节选）　小型非公有制企业、个体经济组织集中的区域，可以建立联合职工代表大会制度或者行业职工代表大会制度。
可选组织及规划
-/
def check_ea90f1dccf19_35 : Rule := ⟨"小型非公有制企业、个体经济组织集中的区域，", none, none, .organization, "建立", "联合职工代表大会制度或者行业职工代表大会制度"⟩
theorem rule_ea90f1dccf19_35 (e : Evidence) (c : Claim) :
    review check_ea90f1dccf19_35 e c = .supported ↔ supported check_ea90f1dccf19_35 e c :=
  supported_iff check_ea90f1dccf19_35 e c
example : tests check_ea90f1dccf19_35 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第十条（节选）　对行政执法机关办理的重大行政执法案件，行政执法监督机构可以进行督办。
可选办理方式
-/
def check_2212b37bff8f_10 : Rule := ⟨"对行政执法机关办理的重大行政执法案件，行政执法监督机构", none, none, .method, "进行", "督办"⟩
theorem rule_2212b37bff8f_10 (e : Evidence) (c : Claim) :
    review check_2212b37bff8f_10 e c = .supported ↔ supported check_2212b37bff8f_10 e c :=
  supported_iff check_2212b37bff8f_10 e c
example : tests check_2212b37bff8f_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第二十六条（节选）　自创区科技成果研发和产业化项目可以通过出让、出租、入股等方式依法使用集体经营性建设用地。
可选办理方式
-/
def check_92f6502760a3_26 : Rule := ⟨"自创区科技成果研发和产业化项目", none, none, .method, "通过", "出让、出租、入股等方式依法使用集体经营性建设用地"⟩
theorem rule_92f6502760a3_26 (e : Evidence) (c : Claim) :
    review check_92f6502760a3_26 e c = .supported ↔ supported check_92f6502760a3_26 e c :=
  supported_iff check_92f6502760a3_26 e c
example : tests check_92f6502760a3_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第二十八条（节选）　对创新过程中出现的问题，在坚守质量和安全底线的前提下，可以设置一定的观察期，
可选组织及规划
-/
def check_92f6502760a3_28 : Rule := ⟨"对创新过程中出现的问题，在坚守质量和安全底线的前提下，", none, none, .organization, "设置", "一定的观察期"⟩
theorem rule_92f6502760a3_28 (e : Evidence) (c : Claim) :
    review check_92f6502760a3_28 e c = .supported ↔ supported check_92f6502760a3_28 e c :=
  supported_iff check_92f6502760a3_28 e c
example : tests check_92f6502760a3_28 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第三条（节选）　村（居）民委员会协助乡镇人民政府、街道办事处做好食品安全监督管理相关工作，可以通过村规民约等方式加强食品安全管理和宣传。
可选办理方式
-/
def check_8f5076f2d086_3 : Rule := ⟨"村（居）民委员会协助乡镇人民政府、街道办事处做好食品安全监督管理相关工作，", none, none, .method, "通过", "村规民约等方式加强食品安全管理和宣传"⟩
theorem rule_8f5076f2d086_3 (e : Evidence) (c : Claim) :
    review check_8f5076f2d086_3 e c = .supported ↔ supported check_8f5076f2d086_3 e c :=
  supported_iff check_8f5076f2d086_3 e c
example : tests check_8f5076f2d086_3 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第十六条（节选）　符合省人民政府科学技术行政部门规定条件的主要为高新技术发展服务的科技中介服务机构、担保机构、风险投资机构和其他投资机构，经省人民政府科学技术行政部门认定，可以取得高新技术企业资格。
可选办理方式
-/
def check_416b856e0530_16 : Rule := ⟨"符合省人民政府科学技术行政部门规定条件的主要为高新技术发展服务的科技中介服务机构、担保机构、风险投资机构和其他投资机构，经省人民政府科学技术行政部门认定，", none, none, .method, "取得", "高新技术企业资格"⟩
theorem rule_416b856e0530_16 (e : Evidence) (c : Claim) :
    review check_416b856e0530_16 e c = .supported ↔ supported check_416b856e0530_16 e c :=
  supported_iff check_416b856e0530_16 e c
example : tests check_416b856e0530_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第三十五条（节选）　有条件的服务区可以提供住宿等经营性服务以及气象预警、旅游等信息服务，
可选办理方式
-/
def check_d85874de50f2_35 : Rule := ⟨"有条件的服务区", none, none, .method, "提供", "住宿等经营性服务以及气象预警、旅游等信息服务"⟩
theorem rule_d85874de50f2_35 (e : Evidence) (c : Claim) :
    review check_d85874de50f2_35 e c = .supported ↔ supported check_d85874de50f2_35 e c :=
  supported_iff check_d85874de50f2_35 e c
example : tests check_d85874de50f2_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
