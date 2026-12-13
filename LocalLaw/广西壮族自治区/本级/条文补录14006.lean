import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第五十四条（节选）　常委会会议通过的地方性法规、决议、决定、人事任免名单和发布的公告等，应当及时在常委会公报上刊载，
履行时间限定核对
-/
def check_20a0ab9dc7a3_54 : Rule :=
  ⟨"常委会会议通过的地方性法规、决议、决定、人事任免名单和发布的公告等，应当", "在常委会公报上刊载", .timely, none⟩
theorem rule_20a0ab9dc7a3_54 (e : Evidence) :
    review check_20a0ab9dc7a3_54 e = .met ↔ fulfilled check_20a0ab9dc7a3_54 e :=
  met_iff check_20a0ab9dc7a3_54 e
example : tests check_20a0ab9dc7a3_54 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第二十八条（节选）　发生突发性事件造成生活垃圾无法正常收集、运输或者处理的，有关单位应当立即向环境卫生主管部门报告，
履行时间限定核对
-/
def check_1bb91f5e4999_28 : Rule :=
  ⟨"发生突发性事件造成生活垃圾无法正常收集、运输或者处理的，有关单位应当", "向环境卫生主管部门报告", .immediate, none⟩
theorem rule_1bb91f5e4999_28 (e : Evidence) :
    review check_1bb91f5e4999_28 e = .met ↔ fulfilled check_1bb91f5e4999_28 e :=
  met_iff check_1bb91f5e4999_28 e
example : tests check_1bb91f5e4999_28 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第二十八条（节选）　城市管理综合执法部门实施查封、扣押措施后，应当及时查清事实，
履行时间限定核对
-/
def check_168518b7c9d2_28 : Rule :=
  ⟨"城市管理综合执法部门实施查封、扣押措施后，应当", "查清事实", .timely, none⟩
theorem rule_168518b7c9d2_28 (e : Evidence) :
    review check_168518b7c9d2_28 e = .met ↔ fulfilled check_168518b7c9d2_28 e :=
  met_iff check_168518b7c9d2_28 e
example : tests check_168518b7c9d2_28 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第四十三条（节选）　有关运输经营单位应当及时协调运力，
履行时间限定核对
-/
def check_1f21668d2bba_43 : Rule :=
  ⟨"有关运输经营单位应当", "协调运力", .timely, none⟩
theorem rule_1f21668d2bba_43 (e : Evidence) :
    review check_1f21668d2bba_43 e = .met ↔ fulfilled check_1f21668d2bba_43 e :=
  met_iff check_1f21668d2bba_43 e
example : tests check_1f21668d2bba_43 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第二十二条（节选）　在林区依托森林资源从事旅游服务的景区景点经营单位和个人，应当及时清理经营范围内的道路两旁、活动场所周围的枯枝落叶等可燃物，
履行时间限定核对
-/
def check_5b45c14116b7_22 : Rule :=
  ⟨"在林区依托森林资源从事旅游服务的景区景点经营单位和个人，应当", "清理经营范围内的道路两旁、活动场所周围的枯枝落叶等可燃物", .timely, none⟩
theorem rule_5b45c14116b7_22 (e : Evidence) :
    review check_5b45c14116b7_22 e = .met ↔ fulfilled check_5b45c14116b7_22 e :=
  met_iff check_5b45c14116b7_22 e
example : tests check_5b45c14116b7_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第三十五条（节选）　对依法没收的烟草专卖品，有关执法机关应当及时移交自治区烟草拍卖行进行拍卖或者交由当地烟草公司收购，
履行时间限定核对
-/
def check_4d61dcf6cbba_35 : Rule :=
  ⟨"对依法没收的烟草专卖品，有关执法机关应当", "移交自治区烟草拍卖行进行拍卖或者交由当地烟草公司收购", .timely, none⟩
theorem rule_4d61dcf6cbba_35 (e : Evidence) :
    review check_4d61dcf6cbba_35 e = .met ↔ fulfilled check_4d61dcf6cbba_35 e :=
  met_iff check_4d61dcf6cbba_35 e
example : tests check_4d61dcf6cbba_35 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第二十一条（节选）　财政部门在监督过程中发现的影响财政税收政策或者政府预算执行方面的重大问题，应当及时向本级人民政府和上级财政部门报告，
履行时间限定核对
-/
def check_39c6fad0c7ba_21 : Rule :=
  ⟨"财政部门在监督过程中发现的影响财政税收政策或者政府预算执行方面的重大问题，应当", "向本级人民政府和上级财政部门报告", .timely, none⟩
theorem rule_39c6fad0c7ba_21 (e : Evidence) :
    review check_39c6fad0c7ba_21 e = .met ↔ fulfilled check_39c6fad0c7ba_21 e :=
  met_iff check_39c6fad0c7ba_21 e
example : tests check_39c6fad0c7ba_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
