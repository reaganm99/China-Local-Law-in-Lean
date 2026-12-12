import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第三十八条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_59eb8441898c_38 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_59eb8441898c_38 (e : Evidence) :
    review check_59eb8441898c_38 e = .refer ↔ directs check_59eb8441898c_38 e :=
  refer_iff check_59eb8441898c_38 e
example : tests check_59eb8441898c_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第三十九条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5861900f2674_39 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_5861900f2674_39 (e : Evidence) :
    review check_5861900f2674_39 e = .refer ↔ directs check_5861900f2674_39 e :=
  refer_iff check_5861900f2674_39 e
example : tests check_5861900f2674_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_bc198767c740_38 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_bc198767c740_38 (e : Evidence) :
    review check_bc198767c740_38 e = .refer ↔ directs check_bc198767c740_38 e :=
  refer_iff check_bc198767c740_38 e
example : tests check_bc198767c740_38 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第七条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_3ecba978946f_7 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_3ecba978946f_7 (e : Evidence) :
    review check_3ecba978946f_7 e = .refer ↔ directs check_3ecba978946f_7 e :=
  refer_iff check_3ecba978946f_7 e
example : tests check_3ecba978946f_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第四十五条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_9aef9bf942a0_45 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_9aef9bf942a0_45 (e : Evidence) :
    review check_9aef9bf942a0_45 e = .refer ↔ directs check_9aef9bf942a0_45 e :=
  refer_iff check_9aef9bf942a0_45 e
example : tests check_9aef9bf942a0_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_8bed1bcc9ebe_40 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_8bed1bcc9ebe_40 (e : Evidence) :
    review check_8bed1bcc9ebe_40 e = .refer ↔ directs check_8bed1bcc9ebe_40 e :=
  refer_iff check_8bed1bcc9ebe_40 e
example : tests check_8bed1bcc9ebe_40 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第二条（节选）　法律、法规对公路和公路用地范围内户外广告设施的设置、管理另有规定的，从其规定。
另有规定转致核对
-/
def check_551502af1f56_2 : Rule := ⟨"", "法律、法规对公路和公路用地范围内户外广告设施的设置、管理", "另有规定", .alternative⟩
theorem rule_551502af1f56_2 (e : Evidence) :
    review check_551502af1f56_2 e = .refer ↔ directs check_551502af1f56_2 e :=
  refer_iff check_551502af1f56_2 e
example : tests check_551502af1f56_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第三十条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_70263bde4585_30 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_70263bde4585_30 (e : Evidence) :
    review check_70263bde4585_30 e = .refer ↔ directs check_70263bde4585_30 e :=
  refer_iff check_70263bde4585_30 e
example : tests check_70263bde4585_30 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第二条（节选）　汉江流域内自然保护区、湿地、饮用水水源保护区等重点区域的水质保护，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_cd8b0bce80e4_2 : Rule := ⟨"汉江流域内自然保护区、湿地、饮用水水源保护区等重点区域的水质保护，", "法律法规", "有规定", .existing⟩
theorem rule_cd8b0bce80e4_2 (e : Evidence) :
    review check_cd8b0bce80e4_2 e = .refer ↔ directs check_cd8b0bce80e4_2 e :=
  refer_iff check_cd8b0bce80e4_2 e
example : tests check_cd8b0bce80e4_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第五十三条（节选）　违反本条例的其他破坏、污染汉江流域水质的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_cd8b0bce80e4_53 : Rule := ⟨"违反本条例的其他破坏、污染汉江流域水质的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_cd8b0bce80e4_53 (e : Evidence) :
    review check_cd8b0bce80e4_53 e = .refer ↔ directs check_cd8b0bce80e4_53 e :=
  refer_iff check_cd8b0bce80e4_53 e
example : tests check_cd8b0bce80e4_53 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f31e7a2909a0_37 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_f31e7a2909a0_37 (e : Evidence) :
    review check_f31e7a2909a0_37 e = .refer ↔ directs check_f31e7a2909a0_37 e :=
  refer_iff check_f31e7a2909a0_37 e
example : tests check_f31e7a2909a0_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
原文节选
第二十四条（节选）　违反本条例规定的其他行为，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_47d8b8d954ee_24 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_47d8b8d954ee_24 (e : Evidence) :
    review check_47d8b8d954ee_24 e = .refer ↔ directs check_47d8b8d954ee_24 e :=
  refer_iff check_47d8b8d954ee_24 e
example : tests check_47d8b8d954ee_24 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第十一条（节选）　法律、法规对物业服务用房另有规定的，从其规定。
另有规定转致核对
-/
def check_653562bb8a03_11 : Rule := ⟨"", "法律、法规对物业服务用房", "另有规定", .alternative⟩
theorem rule_653562bb8a03_11 (e : Evidence) :
    review check_653562bb8a03_11 e = .refer ↔ directs check_653562bb8a03_11 e :=
  refer_iff check_653562bb8a03_11 e
example : tests check_653562bb8a03_11 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第五十四条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5d7e0c0b3893_54 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_5d7e0c0b3893_54 (e : Evidence) :
    review check_5d7e0c0b3893_54 e = .refer ↔ directs check_5d7e0c0b3893_54 e :=
  refer_iff check_5d7e0c0b3893_54 e
example : tests check_5d7e0c0b3893_54 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_cb192b0190a6_29 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_cb192b0190a6_29 (e : Evidence) :
    review check_cb192b0190a6_29 e = .refer ↔ directs check_cb192b0190a6_29 e :=
  refer_iff check_cb192b0190a6_29 e
example : tests check_cb192b0190a6_29 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_279066df337a_36 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_279066df337a_36 (e : Evidence) :
    review check_279066df337a_36 e = .refer ↔ directs check_279066df337a_36 e :=
  refer_iff check_279066df337a_36 e
example : tests check_279066df337a_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第二十六条（节选）　其他违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_335dc8225a58_26 : Rule := ⟨"其他违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_335dc8225a58_26 (e : Evidence) :
    review check_335dc8225a58_26 e = .refer ↔ directs check_335dc8225a58_26 e :=
  refer_iff check_335dc8225a58_26 e
example : tests check_335dc8225a58_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
