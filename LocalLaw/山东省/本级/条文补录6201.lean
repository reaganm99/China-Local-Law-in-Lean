import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第四十四条（节选）　电子商务、快递、外卖等行业应当优先采用可重复使用、易回收利用的包装物，
履行方式限定核对
-/
def check_0655d78b77ae_44 : Rule :=
  ⟨"电子商务、快递、外卖等行业应当", "采用可重复使用、易回收利用的包装物", .priority, none⟩
theorem rule_0655d78b77ae_44 (e : Evidence) :
    review check_0655d78b77ae_44 e = .met ↔ fulfilled check_0655d78b77ae_44 e :=
  met_iff check_0655d78b77ae_44 e
example : tests check_0655d78b77ae_44 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第三十九条（节选）　收支账目应当及时公布，
履行时间限定核对
-/
def check_4af06e34dada_39 : Rule :=
  ⟨"收支账目应当", "公布", .timely, none⟩
theorem rule_4af06e34dada_39 (e : Evidence) :
    review check_4af06e34dada_39 e = .met ↔ fulfilled check_4af06e34dada_39 e :=
  met_iff check_4af06e34dada_39 e
example : tests check_4af06e34dada_39 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第四十九条（节选）　非机动车、行人遇有障碍借用机动车道时，机动车应当主动让行。
履行方式限定核对
-/
def check_f8d99323e4e3_49 : Rule :=
  ⟨"非机动车、行人遇有障碍借用机动车道时，机动车应当", "让行", .proactive, none⟩
theorem rule_f8d99323e4e3_49 (e : Evidence) :
    review check_f8d99323e4e3_49 e = .met ↔ fulfilled check_f8d99323e4e3_49 e :=
  met_iff check_f8d99323e4e3_49 e
example : tests check_f8d99323e4e3_49 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第十四条（节选）　政府投资兴办的各类经营性市场的摊位和商铺在同等条件下应当优先向就业困难人员出租、出售。
履行方式限定核对
-/
def check_b44000a27e24_14 : Rule :=
  ⟨"政府投资兴办的各类经营性市场的摊位和商铺在同等条件下应当", "向就业困难人员出租、出售", .priority, none⟩
theorem rule_b44000a27e24_14 (e : Evidence) :
    review check_b44000a27e24_14 e = .met ↔ fulfilled check_b44000a27e24_14 e :=
  met_iff check_b44000a27e24_14 e
example : tests check_b44000a27e24_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第五十九条（节选）　依托文物保护单位设立的国有旅游景区的经营收入，应当优先用于文物保护。
履行方式限定核对
-/
def check_bf4fbe9dcf81_59 : Rule :=
  ⟨"依托文物保护单位设立的国有旅游景区的经营收入，应当", "用于文物保护", .priority, none⟩
theorem rule_bf4fbe9dcf81_59 (e : Evidence) :
    review check_bf4fbe9dcf81_59 e = .met ↔ fulfilled check_bf4fbe9dcf81_59 e :=
  met_iff check_bf4fbe9dcf81_59 e
example : tests check_bf4fbe9dcf81_59 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第二十五条（节选）　消费者索要发票等购货凭证、服务单据或者费用明细的，经营者应当及时出具。
履行时间限定核对
-/
def check_4ff885f9e29d_25 : Rule :=
  ⟨"消费者索要发票等购货凭证、服务单据或者费用明细的，经营者应当", "出具", .timely, none⟩
theorem rule_4ff885f9e29d_25 (e : Evidence) :
    review check_4ff885f9e29d_25 e = .met ↔ fulfilled check_4ff885f9e29d_25 e :=
  met_iff check_4ff885f9e29d_25 e
example : tests check_4ff885f9e29d_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第十一条（节选）　县级以上人民政府及其有关部门在科技立项、成果产业化、创新基金使用等方面，应当优先支持具有自主知识产权的项目或者产品，
履行方式限定核对
-/
def check_b7e696fad17c_11 : Rule :=
  ⟨"县级以上人民政府及其有关部门在科技立项、成果产业化、创新基金使用等方面，应当", "支持具有自主知识产权的项目或者产品", .priority, none⟩
theorem rule_b7e696fad17c_11 (e : Evidence) :
    review check_b7e696fad17c_11 e = .met ↔ fulfilled check_b7e696fad17c_11 e :=
  met_iff check_b7e696fad17c_11 e
example : tests check_b7e696fad17c_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第三十三条（节选）　税务机关以及有关部门和单位，应当主动接受社会团体、企业事业单位、个人以及新闻媒体对税收保障工作的监督。
履行方式限定核对
-/
def check_9dc624140249_33 : Rule :=
  ⟨"税务机关以及有关部门和单位，应当", "接受社会团体、企业事业单位、个人以及新闻媒体对税收保障工作的监督", .proactive, none⟩
theorem rule_9dc624140249_33 (e : Evidence) :
    review check_9dc624140249_33 e = .met ↔ fulfilled check_9dc624140249_33 e :=
  met_iff check_9dc624140249_33 e
example : tests check_9dc624140249_33 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第三十三条（节选）　各级红十字会应当优先为参与自然灾害、事故灾难、公共卫生事件等突发事件处置工作的医务工作者、社区工作者、志愿者等一线人员开展心理疏导、家庭支持等关爱活动，
履行方式限定核对
-/
def check_4a2b9f1a077d_33 : Rule :=
  ⟨"各级红十字会应当", "为参与自然灾害、事故灾难、公共卫生事件等突发事件处置工作的医务工作者、社区工作者、志愿者等一线人员开展心理疏导、家庭支持等关爱活动", .priority, none⟩
theorem rule_4a2b9f1a077d_33 (e : Evidence) :
    review check_4a2b9f1a077d_33 e = .met ↔ fulfilled check_4a2b9f1a077d_33 e :=
  met_iff check_4a2b9f1a077d_33 e
example : tests check_4a2b9f1a077d_33 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第二十一条（节选）　子女或者其他亲属使用老年人房屋的，约定使用期满应当及时归还；
履行时间限定核对
-/
def check_e3e16226b9ab_21 : Rule :=
  ⟨"子女或者其他亲属使用老年人房屋的，约定使用期满应当", "归还", .timely, none⟩
theorem rule_e3e16226b9ab_21 (e : Evidence) :
    review check_e3e16226b9ab_21 e = .met ↔ fulfilled check_e3e16226b9ab_21 e :=
  met_iff check_e3e16226b9ab_21 e
example : tests check_e3e16226b9ab_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第五十二条（节选）　对高速公路造成损害的车辆，必须立即停车，
履行时间限定核对
-/
def check_f7c97ebb36e0_52 : Rule :=
  ⟨"对高速公路造成损害的车辆，必须", "停车", .immediate, none⟩
theorem rule_f7c97ebb36e0_52 (e : Evidence) :
    review check_f7c97ebb36e0_52 e = .met ↔ fulfilled check_f7c97ebb36e0_52 e :=
  met_iff check_f7c97ebb36e0_52 e
example : tests check_f7c97ebb36e0_52 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
