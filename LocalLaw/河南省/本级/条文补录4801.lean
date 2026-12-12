import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第八条（节选）　对在乡村振兴促进工作中做出显著成绩的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_5f8b6588fa94_8 : Rule :=
  ⟨"对", "在乡村振兴促进工作中做出显著成绩的", true, true, "，按照有关规定给予", .both⟩
theorem rule_5f8b6588fa94_8 (e : Evidence) :
    review check_5f8b6588fa94_8 e = .both ↔ ready check_5f8b6588fa94_8 e :=
  ready_iff check_5f8b6588fa94_8 e
example : tests check_5f8b6588fa94_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ffe8e4f7143e
原文节选
第十二条（节选）　省人大常委会对承办代表建议、批评和意见工作成绩突出的单位、个人予以表彰；
表彰适用对象核对
-/
def check_a88871655d06_12 : Rule :=
  ⟨"省人大常委会对", "承办代表建议、批评和意见工作成绩突出的", true, true, "予以", .praise⟩
theorem rule_a88871655d06_12 (e : Evidence) :
    review check_a88871655d06_12 e = .praise ↔ ready check_a88871655d06_12 e :=
  ready_iff check_a88871655d06_12 e
example : tests check_a88871655d06_12 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第十条（节选）　县级以上人民政府和有关部门按照国家和本省有关规定，对在养老服务中作出突出贡献的单位和个人给予表彰奖励。
表彰奖励适用对象核对
-/
def check_6c7ad6bbc85f_10 : Rule :=
  ⟨"县级以上人民政府和有关部门按照国家和本省有关规定，对", "在养老服务中作出突出贡献的", true, true, "给予", .combined⟩
theorem rule_6c7ad6bbc85f_10 (e : Evidence) :
    review check_6c7ad6bbc85f_10 e = .combined ↔ ready check_6c7ad6bbc85f_10 e :=
  ready_iff check_6c7ad6bbc85f_10 e
example : tests check_6c7ad6bbc85f_10 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第七条（节选）　对在内河航运发展中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_35f68b6191dd_7 : Rule :=
  ⟨"对", "在内河航运发展中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_35f68b6191dd_7 (e : Evidence) :
    review check_35f68b6191dd_7 e = .listed ↔ ready check_35f68b6191dd_7 e :=
  ready_iff check_35f68b6191dd_7 e
example : tests check_35f68b6191dd_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第十条（节选）　对在支持、促进农民专业合作社发展工作中做出显著成绩的单位和个人，以及服务带动作用显著的农民专业合作社，按照有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_7d6005b5c16f_10 : Rule :=
  ⟨"对", "在支持、促进农民专业合作社发展工作中做出显著成绩的", true, true, "，以及服务带动作用显著的农民专业合作社，按照有关规定予以", .listed⟩
theorem rule_7d6005b5c16f_10 (e : Evidence) :
    review check_7d6005b5c16f_10 e = .listed ↔ ready check_7d6005b5c16f_10 e :=
  ready_iff check_7d6005b5c16f_10 e
example : tests check_7d6005b5c16f_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文节选
第十七条（节选）　县级以上人民政府按照国家和本省有关规定，对在老年助餐服务中做出突出贡献的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_29f7a5152ef7_17 : Rule :=
  ⟨"县级以上人民政府按照国家和本省有关规定，对", "在老年助餐服务中做出突出贡献的", true, true, "给予", .listed⟩
theorem rule_29f7a5152ef7_17 (e : Evidence) :
    review check_29f7a5152ef7_17 e = .listed ↔ ready check_29f7a5152ef7_17 e :=
  ready_iff check_29f7a5152ef7_17 e
example : tests check_29f7a5152ef7_17 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第八条（节选）　县级以上人民政府或土地管理部门，对在土地监察工作中有突出成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_da4667a964d0_8 : Rule :=
  ⟨"县级以上人民政府或土地管理部门，对", "在土地监察工作中有突出成绩的", true, true, "给予", .both⟩
theorem rule_da4667a964d0_8 (e : Evidence) :
    review check_da4667a964d0_8 e = .both ↔ ready check_da4667a964d0_8 e :=
  ready_iff check_da4667a964d0_8 e
example : tests check_da4667a964d0_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第八条（节选）　对在基本农田保护工作中取得显著成绩的单位和个人，由各级人民政府予以奖励。
奖励适用对象核对
-/
def check_f35c2731f1ab_8 : Rule :=
  ⟨"对", "在基本农田保护工作中取得显著成绩的", true, true, "，由各级人民政府予以", .reward⟩
theorem rule_f35c2731f1ab_8 (e : Evidence) :
    review check_f35c2731f1ab_8 e = .reward ↔ ready check_f35c2731f1ab_8 e :=
  ready_iff check_f35c2731f1ab_8 e
example : tests check_f35c2731f1ab_8 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第十条（节选）　安阳殷墟所在地县级以上人民政府或者文物主管部门按照规定，对安阳殷墟保护事业作出突出贡献的单位和个人给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_76fb7f13717f_10 : Rule :=
  ⟨"安阳殷墟所在地县级以上人民政府或者文物主管部门按照规定，对", "安阳殷墟保护事业作出突出贡献的", true, true, "给予", .either⟩
theorem rule_76fb7f13717f_10 (e : Evidence) :
    review check_76fb7f13717f_10 e = .either ↔ ready check_76fb7f13717f_10 e :=
  ready_iff check_76fb7f13717f_10 e
example : tests check_76fb7f13717f_10 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第七条（节选）　对坚持矿山安全生产，防止矿山事故，参加矿山抢险救护，进行矿山安全科学技术研究等方面取得显著成绩的单位和个人，给予奖励。
奖励适用对象核对
-/
def check_6ecc53321c72_7 : Rule :=
  ⟨"对", "坚持矿山安全生产，防止矿山事故，参加矿山抢险救护，进行矿山安全科学技术研究等方面取得显著成绩的", true, true, "，给予", .reward⟩
theorem rule_6ecc53321c72_7 (e : Evidence) :
    review check_6ecc53321c72_7 e = .reward ↔ ready check_6ecc53321c72_7 e :=
  ready_iff check_6ecc53321c72_7 e
example : tests check_6ecc53321c72_7 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第四十六条（节选）　对认真执行本条例，在促进民族团结，发展民族经济、文化教育等项事业中做出显著成绩的单位或个人，由各级人民政府或民族行政主管部门给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_07f843d22685_46 : Rule :=
  ⟨"对", "认真执行本条例，在促进民族团结，发展民族经济、文化教育等项事业中做出显著成绩的", true, true, "，由各级人民政府或民族行政主管部门给予", .either⟩
theorem rule_07f843d22685_46 (e : Evidence) :
    review check_07f843d22685_46 e = .either ↔ ready check_07f843d22685_46 e :=
  ready_iff check_07f843d22685_46 e
example : tests check_07f843d22685_46 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第七条（节选）　对在建筑业发展和建筑市场管理工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_7e283fb819b8_7 : Rule :=
  ⟨"对", "在建筑业发展和建筑市场管理工作中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_7e283fb819b8_7 (e : Evidence) :
    review check_7e283fb819b8_7 e = .listed ↔ ready check_7e283fb819b8_7 e :=
  ready_iff check_7e283fb819b8_7 e
example : tests check_7e283fb819b8_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第六十三条（节选）　对通过勤劳致富实现稳定脱贫的贫困人口以及在扶贫开发工作中成效显著、有突出贡献的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_67d22869f36d_63 : Rule :=
  ⟨"对", "通过勤劳致富实现稳定脱贫的贫困人口以及在扶贫开发工作中成效显著、有突出贡献的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_67d22869f36d_63 (e : Evidence) :
    review check_67d22869f36d_63 e = .both ↔ ready check_67d22869f36d_63 e :=
  ready_iff check_67d22869f36d_63 e
example : tests check_67d22869f36d_63 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第二十五条（节选）　对在技术市场和技术贸易工作中做出突出贡献的单位和个人，由人民政府或主管部门给予表彰或奖励。
表彰或奖励适用对象核对
-/
def check_d08c58887238_25 : Rule :=
  ⟨"对", "在技术市场和技术贸易工作中做出突出贡献的", true, true, "，由人民政府或主管部门给予", .either⟩
theorem rule_d08c58887238_25 (e : Evidence) :
    review check_d08c58887238_25 e = .either ↔ ready check_d08c58887238_25 e :=
  ready_iff check_d08c58887238_25 e
example : tests check_d08c58887238_25 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第六条（节选）　对机关运行保障工作中做出显著成绩的单位和个人，按照国家和本省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_adac27b83a11_6 : Rule :=
  ⟨"对", "机关运行保障工作中做出显著成绩的", true, true, "，按照国家和本省有关规定给予", .both⟩
theorem rule_adac27b83a11_6 (e : Evidence) :
    review check_adac27b83a11_6 e = .both ↔ ready check_adac27b83a11_6 e :=
  ready_iff check_adac27b83a11_6 e
example : tests check_adac27b83a11_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第八条（节选）　对在林地建设、保护、管理工作中做出突出成绩的单位和个人，由当地人民政府或者林业主管部门给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_d27e3fa95473_8 : Rule :=
  ⟨"对", "在林地建设、保护、管理工作中做出突出成绩的", true, true, "，由当地人民政府或者林业主管部门给予", .either⟩
theorem rule_d27e3fa95473_8 (e : Evidence) :
    review check_d27e3fa95473_8 e = .either ↔ ready check_d27e3fa95473_8 e :=
  ready_iff check_d27e3fa95473_8 e
example : tests check_d27e3fa95473_8 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第九条（节选）　对在标准化工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_e1751eec006a_9 : Rule :=
  ⟨"对", "在标准化工作中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_e1751eec006a_9 (e : Evidence) :
    review check_e1751eec006a_9 e = .both ↔ ready check_e1751eec006a_9 e :=
  ready_iff check_e1751eec006a_9 e
example : tests check_e1751eec006a_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第八条（节选）　对在气象灾害防御工作中做出突出贡献的单位和个人，由县级以上人民政府给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_c040931188e8_8 : Rule :=
  ⟨"对", "在气象灾害防御工作中做出突出贡献的", true, true, "，由县级以上人民政府给予", .either⟩
theorem rule_c040931188e8_8 (e : Evidence) :
    review check_c040931188e8_8 e = .either ↔ ready check_c040931188e8_8 e :=
  ready_iff check_c040931188e8_8 e
example : tests check_c040931188e8_8 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第十条（节选）　对在测绘工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_8d56befcd458_10 : Rule :=
  ⟨"对", "在测绘工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_8d56befcd458_10 (e : Evidence) :
    review check_8d56befcd458_10 e = .listed ↔ ready check_8d56befcd458_10 e :=
  ready_iff check_8d56befcd458_10 e
example : tests check_8d56befcd458_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第七条（节选）　对在开展爱国卫生活动、科研和管理工作中成绩显著的单位和个人，由各级人民政府或者爱国卫生运动委员会给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_7c426a115fcb_7 : Rule :=
  ⟨"对", "在开展爱国卫生活动、科研和管理工作中成绩显著的", true, true, "，由各级人民政府或者爱国卫生运动委员会给予", .both⟩
theorem rule_7c426a115fcb_7 (e : Evidence) :
    review check_7c426a115fcb_7 e = .both ↔ ready check_7c426a115fcb_7 e :=
  ready_iff check_7c426a115fcb_7 e
example : tests check_7c426a115fcb_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第八条（节选）　对在畜牧业发展中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f4d2cdaac189_8 : Rule :=
  ⟨"对", "在畜牧业发展中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_f4d2cdaac189_8 (e : Evidence) :
    review check_f4d2cdaac189_8 e = .both ↔ ready check_f4d2cdaac189_8 e :=
  ready_iff check_f4d2cdaac189_8 e
example : tests check_f4d2cdaac189_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第七十二条（节选）　对在社会治理工作中做出重大贡献、成绩突出的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_414b8e932f98_72 : Rule :=
  ⟨"对", "在社会治理工作中做出重大贡献、成绩突出的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_414b8e932f98_72 (e : Evidence) :
    review check_414b8e932f98_72 e = .listed ↔ ready check_414b8e932f98_72 e :=
  ready_iff check_414b8e932f98_72 e
example : tests check_414b8e932f98_72 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第八条（节选）　对在粮食安全保障工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0ff8642d12ef_8 : Rule :=
  ⟨"对", "在粮食安全保障工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_0ff8642d12ef_8 (e : Evidence) :
    review check_0ff8642d12ef_8 e = .listed ↔ ready check_0ff8642d12ef_8 e :=
  ready_iff check_0ff8642d12ef_8 e
example : tests check_0ff8642d12ef_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第九条（节选）　对在豫剧保护传承发展工作中做出突出贡献的单位和个人，按照国家和本省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_53b46cfad359_9 : Rule :=
  ⟨"对", "在豫剧保护传承发展工作中做出突出贡献的", true, true, "，按照国家和本省有关规定给予", .listed⟩
theorem rule_53b46cfad359_9 (e : Evidence) :
    review check_53b46cfad359_9 e = .listed ↔ ready check_53b46cfad359_9 e :=
  ready_iff check_53b46cfad359_9 e
example : tests check_53b46cfad359_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第七条（节选）　对在道路运输经营和管理中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_aaf8dcfed04b_7 : Rule :=
  ⟨"对", "在道路运输经营和管理中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_aaf8dcfed04b_7 (e : Evidence) :
    review check_aaf8dcfed04b_7 e = .listed ↔ ready check_aaf8dcfed04b_7 e :=
  ready_iff check_aaf8dcfed04b_7 e
example : tests check_aaf8dcfed04b_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第十一条（节选）　对在革命文物保护工作中做出突出贡献的单位和个人，由县级以上人民政府及其有关部门按照国家和本省有关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_79fafb9e3bc0_11 : Rule :=
  ⟨"对", "在革命文物保护工作中做出突出贡献的", true, true, "，由县级以上人民政府及其有关部门按照国家和本省有关规定给予", .either⟩
theorem rule_79fafb9e3bc0_11 (e : Evidence) :
    review check_79fafb9e3bc0_11 e = .either ↔ ready check_79fafb9e3bc0_11 e :=
  ready_iff check_79fafb9e3bc0_11 e
example : tests check_79fafb9e3bc0_11 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第六条（节选）　对在黄河防汛抗洪工作中做出突出成绩的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ae42efeacc0d_6 : Rule :=
  ⟨"对", "在黄河防汛抗洪工作中做出突出成绩的", true, true, "，按照有关规定给予", .both⟩
theorem rule_ae42efeacc0d_6 (e : Evidence) :
    review check_ae42efeacc0d_6 e = .both ↔ ready check_ae42efeacc0d_6 e :=
  ready_iff check_ae42efeacc0d_6 e
example : tests check_ae42efeacc0d_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
