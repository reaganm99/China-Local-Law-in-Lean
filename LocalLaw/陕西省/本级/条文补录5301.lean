import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第十八条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照本条例第十七条规定的程序另行提名、确定候选人。
两条可选路径核对
-/
def check_3a51a5bc3d4f_18 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照本条例第十七条规定的程序另行提名、确定候选人"⟩
theorem rule_3a51a5bc3d4f_18 (e : Evidence) (choice : Selection) :
    review check_3a51a5bc3d4f_18 e choice = .available ↔ fitsOption check_3a51a5bc3d4f_18 e choice :=
  review_iff check_3a51a5bc3d4f_18 e choice
example : tests check_3a51a5bc3d4f_18 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第四十三条（节选）　补选出缺的代表，代表候选人数可以多于应选代表人数，也可以同应选代表人数相等。
两条可选路径核对
-/
def check_3a51a5bc3d4f_43 : Rule := ⟨"补选出缺的代表，代表候选人数", "多于应选代表人数", "同应选代表人数相等"⟩
theorem rule_3a51a5bc3d4f_43 (e : Evidence) (choice : Selection) :
    review check_3a51a5bc3d4f_43 e choice = .available ↔ fitsOption check_3a51a5bc3d4f_43 e choice :=
  review_iff check_3a51a5bc3d4f_43 e choice
example : tests check_3a51a5bc3d4f_43 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第十一条（节选）　村民委员会、居民委员会的人民调解委员会成员可以由村民委员会、居民委员会的成员兼任，也可以由村民委员会、居民委员会组织群众推举产生。
两条可选路径核对
-/
def check_5f75d21c9deb_11 : Rule := ⟨"村民委员会、居民委员会的人民调解委员会成员", "由村民委员会、居民委员会的成员兼任", "由村民委员会、居民委员会组织群众推举产生"⟩
theorem rule_5f75d21c9deb_11 (e : Evidence) (choice : Selection) :
    review check_5f75d21c9deb_11 e choice = .available ↔ fitsOption check_5f75d21c9deb_11 e choice :=
  review_iff check_5f75d21c9deb_11 e choice
example : tests check_5f75d21c9deb_11 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第十三条（节选）　因农业机械存在缺陷造成他人损害的，受害人可以向农业机械的生产者要求赔偿，也可以向农业机械的销售者要求赔偿。
两条可选路径核对
-/
def check_711a5c838513_13 : Rule := ⟨"因农业机械存在缺陷造成他人损害的，受害人", "向农业机械的生产者要求赔偿", "向农业机械的销售者要求赔偿"⟩
theorem rule_711a5c838513_13 (e : Evidence) (choice : Selection) :
    review check_711a5c838513_13 e choice = .available ↔ fitsOption check_711a5c838513_13 e choice :=
  review_iff check_711a5c838513_13 e choice
example : tests check_711a5c838513_13 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第二十二条（节选）　经营出租汽车的个体工商户可以自主经营，也可以依法组成或者加入合伙企业。
两条可选路径核对
-/
def check_10a1aa0ae19d_22 : Rule := ⟨"经营出租汽车的个体工商户", "自主经营", "依法组成或者加入合伙企业"⟩
theorem rule_10a1aa0ae19d_22 (e : Evidence) (choice : Selection) :
    review check_10a1aa0ae19d_22 e choice = .available ↔ fitsOption check_10a1aa0ae19d_22 e choice :=
  review_iff check_10a1aa0ae19d_22 e choice
example : tests check_10a1aa0ae19d_22 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第三十七条（节选）　对复议决定不服的，可以在接到复议决定通知书之日起十五日内向人民法院起诉，也可以直接向人民法院起诉。
两条可选路径核对
-/
def check_550fe6edd2e0_37 : Rule := ⟨"对复议决定不服的，", "在接到复议决定通知书之日起十五日内向人民法院起诉", "直接向人民法院起诉"⟩
theorem rule_550fe6edd2e0_37 (e : Evidence) (choice : Selection) :
    review check_550fe6edd2e0_37 e choice = .available ↔ fitsOption check_550fe6edd2e0_37 e choice :=
  review_iff check_550fe6edd2e0_37 e choice
example : tests check_550fe6edd2e0_37 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第四十条（节选）　公民、法人或者其他组织认为城市管理综合执法主管部门及其工作人员的行政行为侵犯其合法权益的，可以向有关机关提出申诉、控告或者检举，也可以依法申请行政复议或者提起行政诉讼。
两条可选路径核对
-/
def check_472d861e4bd9_40 : Rule := ⟨"公民、法人或者其他组织认为城市管理综合执法主管部门及其工作人员的行政行为侵犯其合法权益的，", "向有关机关提出申诉、控告或者检举", "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_472d861e4bd9_40 (e : Evidence) (choice : Selection) :
    review check_472d861e4bd9_40 e choice = .available ↔ fitsOption check_472d861e4bd9_40 e choice :=
  review_iff check_472d861e4bd9_40 e choice
example : tests check_472d861e4bd9_40 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第二十条（节选）　农业科研单位和农业院校的科研成果可以通过农业技术推广机构推广，也可以由该农业科研单位或农业院校直接向农业劳动者和农业生产经营组织推广。
两条可选路径核对
-/
def check_62363bf19671_20 : Rule := ⟨"农业科研单位和农业院校的科研成果", "通过农业技术推广机构推广", "由该农业科研单位或农业院校直接向农业劳动者和农业生产经营组织推广"⟩
theorem rule_62363bf19671_20 (e : Evidence) (choice : Selection) :
    review check_62363bf19671_20 e choice = .available ↔ fitsOption check_62363bf19671_20 e choice :=
  review_iff check_62363bf19671_20 e choice
example : tests check_62363bf19671_20 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第三十二条（节选）　种子使用者因种子质量问题，或者种子的标签和使用说明标注内容不真实而遭受损失的，种子使用者可以向出售种子的经营者要求赔偿，也可以向种子生产者或者其他经营者要求赔偿。
两条可选路径核对
-/
def check_ca61f025824a_32 : Rule := ⟨"种子使用者因种子质量问题，或者种子的标签和使用说明标注内容不真实而遭受损失的，种子使用者", "向出售种子的经营者要求赔偿", "向种子生产者或者其他经营者要求赔偿"⟩
theorem rule_ca61f025824a_32 (e : Evidence) (choice : Selection) :
    review check_ca61f025824a_32 e choice = .available ↔ fitsOption check_ca61f025824a_32 e choice :=
  review_iff check_ca61f025824a_32 e choice
example : tests check_ca61f025824a_32 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第十二条（节选）　依法确定给全民所有制单位使用的草原，可以由单位统一经营，也可以由职工承包经营。
两条可选路径核对
-/
def check_f7d01ea47b07_12 : Rule := ⟨"依法确定给全民所有制单位使用的草原，", "由单位统一经营", "由职工承包经营"⟩
theorem rule_f7d01ea47b07_12 (e : Evidence) (choice : Selection) :
    review check_f7d01ea47b07_12 e choice = .available ↔ fitsOption check_f7d01ea47b07_12 e choice :=
  review_iff check_f7d01ea47b07_12 e choice
example : tests check_f7d01ea47b07_12 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第三十九条（节选）　业主大会会议可以采用现场讨论或者书面征求意见的方式，也可以通过业主决策网络信息系统等互联网方式进行。
两条可选路径核对
-/
def check_8fbd45f5ed53_39 : Rule := ⟨"业主大会会议", "采用现场讨论或者书面征求意见的方式", "通过业主决策网络信息系统等互联网方式进行"⟩
theorem rule_8fbd45f5ed53_39 (e : Evidence) (choice : Selection) :
    review check_8fbd45f5ed53_39 e choice = .available ↔ fitsOption check_8fbd45f5ed53_39 e choice :=
  review_iff check_8fbd45f5ed53_39 e choice
example : tests check_8fbd45f5ed53_39 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第六十一条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议，也可以依法直接向人民法院起诉。
两条可选路径核对
-/
def check_eca64a133a9b_61 : Rule := ⟨"当事人对行政处罚决定不服的，", "依法申请行政复议", "依法直接向人民法院起诉"⟩
theorem rule_eca64a133a9b_61 (e : Evidence) (choice : Selection) :
    review check_eca64a133a9b_61 e choice = .available ↔ fitsOption check_eca64a133a9b_61 e choice :=
  review_iff check_eca64a133a9b_61 e choice
example : tests check_eca64a133a9b_61 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第十四条（节选）　法定代表人持有职工个人股可以占普通股总股份的百分之五至百分之十，也可以由企业章程规定。
两条可选路径核对
-/
def check_10fc39ce3a38_14 : Rule := ⟨"法定代表人持有职工个人股", "占普通股总股份的百分之五至百分之十", "由企业章程规定"⟩
theorem rule_10fc39ce3a38_14 (e : Evidence) (choice : Selection) :
    review check_10fc39ce3a38_14 e choice = .available ↔ fitsOption check_10fc39ce3a38_14 e choice :=
  review_iff check_10fc39ce3a38_14 e choice
example : tests check_10fc39ce3a38_14 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第十九条（节选）　各行政管理部门对质量检验机构进行资质确认时，资质确认的条件和计量认证的条件雷同的，可以简化资质确认程序，也可以与计量认证合并进行。
两条可选路径核对
-/
def check_de5a51cdc7f9_19 : Rule := ⟨"各行政管理部门对质量检验机构进行资质确认时，资质确认的条件和计量认证的条件雷同的，", "简化资质确认程序", "与计量认证合并进行"⟩
theorem rule_de5a51cdc7f9_19 (e : Evidence) (choice : Selection) :
    review check_de5a51cdc7f9_19 e choice = .available ↔ fitsOption check_de5a51cdc7f9_19 e choice :=
  review_iff check_de5a51cdc7f9_19 e choice
example : tests check_de5a51cdc7f9_19 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
