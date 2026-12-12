import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第十八条（节选）　市人大常委会任免的国家机关工作人员，由市人大常委会行文通知有关机关，有关机关接到任免通知后，应当及时通知被任免人员到职或者离职。
履行时间限定核对
-/
def check_01c31fa0278a_18 : Rule :=
  ⟨"市人大常委会任免的国家机关工作人员，由市人大常委会行文通知有关机关，有关机关接到任免通知后，应当", "通知被任免人员到职或者离职", .timely, none⟩
theorem rule_01c31fa0278a_18 (e : Evidence) :
    review check_01c31fa0278a_18 e = .met ↔ fulfilled check_01c31fa0278a_18 e :=
  met_iff check_01c31fa0278a_18 e
example : tests check_01c31fa0278a_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第五十二条（节选）　常务委员会发布的公告，常务委员会会议通过的地方性法规、决议、决定及其说明、修改情况的报告、审议结果的报告、审议意见的报告，以及任免国家机关工作人员等事项，应当及时在常务委员会公报和上海人大网上刊载。
履行时间限定核对
-/
def check_38835c5162f5_52 : Rule :=
  ⟨"常务委员会发布的公告，常务委员会会议通过的地方性法规、决议、决定及其说明、修改情况的报告、审议结果的报告、审议意见的报告，以及任免国家机关工作人员等事项，应当", "在常务委员会公报和上海人大网上刊载", .timely, none⟩
theorem rule_38835c5162f5_52 (e : Evidence) :
    review check_38835c5162f5_52 e = .met ↔ fulfilled check_38835c5162f5_52 e :=
  met_iff check_38835c5162f5_52 e
example : tests check_38835c5162f5_52 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第七十九条（节选）　市人民代表大会通过的地方性法规、决议、决定，发布的公告，以及法规草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报和上海人大网上刊载。
履行时间限定核对
-/
def check_7de648ef3620_79 : Rule :=
  ⟨"市人民代表大会通过的地方性法规、决议、决定，发布的公告，以及法规草案的说明、审议结果报告等，应当", "在市人民代表大会常务委员会公报和上海人大网上刊载", .timely, none⟩
theorem rule_7de648ef3620_79 (e : Evidence) :
    review check_7de648ef3620_79 e = .met ↔ fulfilled check_7de648ef3620_79 e :=
  met_iff check_7de648ef3620_79 e
example : tests check_7de648ef3620_79 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第十五条（节选）　使用财政资金出资购置、建设大型科学仪器设施的管理单位，在同等条件下，应当优先为国家、省部级重大科研项目、科技合作，
履行方式限定核对
-/
def check_3530722c2e52_15 : Rule :=
  ⟨"使用财政资金出资购置、建设大型科学仪器设施的管理单位，在同等条件下，应当", "为国家、省部级重大科研项目、科技合作", .priority, none⟩
theorem rule_3530722c2e52_15 (e : Evidence) :
    review check_3530722c2e52_15 e = .met ↔ fulfilled check_3530722c2e52_15 e :=
  met_iff check_3530722c2e52_15 e
example : tests check_3530722c2e52_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第八条（节选）　劳动者在订立劳动合同前，有权了解用人单位相关的规章制度、劳动条件、劳动报酬等情况，用人单位应当如实说明。
履行方式限定核对
-/
def check_0c5515efa38c_8 : Rule :=
  ⟨"劳动者在订立劳动合同前，有权了解用人单位相关的规章制度、劳动条件、劳动报酬等情况，用人单位应当", "说明", .truthful, none⟩
theorem rule_0c5515efa38c_8 (e : Evidence) :
    review check_0c5515efa38c_8 e = .met ↔ fulfilled check_0c5515efa38c_8 e :=
  met_iff check_0c5515efa38c_8 e
example : tests check_0c5515efa38c_8 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第二十八条（节选）　财政资金应当优先投向发展规划确定的重大任务和重大项目。
履行方式限定核对
-/
def check_0cdb7b1f3301_28 : Rule :=
  ⟨"财政资金应当", "投向发展规划确定的重大任务和重大项目", .priority, none⟩
theorem rule_0cdb7b1f3301_28 (e : Evidence) :
    review check_0cdb7b1f3301_28 e = .met ↔ fulfilled check_0cdb7b1f3301_28 e :=
  met_iff check_0cdb7b1f3301_28 e
example : tests check_0cdb7b1f3301_28 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第六条（节选）　任何单位和个人都有权对损害古树、名木和古树后续资源的行为予以制止或者举报，市绿化行政管理部门或者区管理古树名木的部门应当及时查处。
履行时间限定核对
-/
def check_494cf19965a3_6 : Rule :=
  ⟨"任何单位和个人都有权对损害古树、名木和古树后续资源的行为予以制止或者举报，市绿化行政管理部门或者区管理古树名木的部门应当", "查处", .timely, none⟩
theorem rule_494cf19965a3_6 (e : Evidence) :
    review check_494cf19965a3_6 e = .met ↔ fulfilled check_494cf19965a3_6 e :=
  met_iff check_494cf19965a3_6 e
example : tests check_494cf19965a3_6 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01662b011fe80272
原文节选
第二条（节选）　本市各级人民代表大会选举或者表决通过，市和区人民代表大会常务委员会决定任命或者任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
履行方式限定核对
-/
def check_4984a0d410fb_2 : Rule :=
  ⟨"本市各级人民代表大会选举或者表决通过，市和区人民代表大会常务委员会决定任命或者任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当", "进行宪法宣誓", .publicly, none⟩
theorem rule_4984a0d410fb_2 (e : Evidence) :
    review check_4984a0d410fb_2 e = .met ↔ fulfilled check_4984a0d410fb_2 e :=
  met_iff check_4984a0d410fb_2 e
example : tests check_4984a0d410fb_2 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第二十五条（节选）　审计决定需要有关主管部门、单位协助执行的，审计机关应当书面提请协助执行，
履行方式限定核对
-/
def check_6bc15019d46f_25 : Rule :=
  ⟨"审计决定需要有关主管部门、单位协助执行的，审计机关应当", "提请协助执行", .written, none⟩
theorem rule_6bc15019d46f_25 (e : Evidence) :
    review check_6bc15019d46f_25 e = .met ↔ fulfilled check_6bc15019d46f_25 e :=
  met_iff check_6bc15019d46f_25 e
example : tests check_6bc15019d46f_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第二十条（节选）　本市各级机关在采购活动中，在同等条件下，应当优先采购属于扶持发展产业的吸收与创新产品。
履行方式限定核对
-/
def check_c7d5c65f8696_20 : Rule :=
  ⟨"本市各级机关在采购活动中，在同等条件下，应当", "采购属于扶持发展产业的吸收与创新产品", .priority, none⟩
theorem rule_c7d5c65f8696_20 (e : Evidence) :
    review check_c7d5c65f8696_20 e = .met ↔ fulfilled check_c7d5c65f8696_20 e :=
  met_iff check_c7d5c65f8696_20 e
example : tests check_c7d5c65f8696_20 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
