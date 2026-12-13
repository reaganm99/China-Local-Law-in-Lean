import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第二条（节选）　本规定所称农村人居环境整治，是指以村庄规划管理、农村厕所建设和改造、生活污水和垃圾治理、村容村貌提升等为主要内容，对农村人居环境进行规划、建设、管护和监督的活动。
定义的属类与限定语核对
-/
def check_11d69a996a9d_2 : Rule :=
  ⟨"农村人居环境整治", "以村庄规划管理、农村厕所建设和改造、生活污水和垃圾治理、村容村貌提升等为主要内容，对农村人居环境进行规划、建设、管护和监督", "活动", []⟩
theorem rule_11d69a996a9d_2 (e : Evidence) :
    review check_11d69a996a9d_2 e = .matched ↔ fits check_11d69a996a9d_2 e :=
  matched_iff check_11d69a996a9d_2 e
example : tests check_11d69a996a9d_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第二条（节选）　本条例所称的出租汽车，是指依法取得出租汽车运营资格，根据乘客要求提供运送服务，并按照行驶里程和时间收费的客运车辆。
定义的属类与限定语核对
-/
def check_eb2336caf7cb_2 : Rule :=
  ⟨"出租汽车", "依法取得出租汽车运营资格，根据乘客要求提供运送服务，并按照行驶里程和时间收费", "客运车辆", []⟩
theorem rule_eb2336caf7cb_2 (e : Evidence) :
    review check_eb2336caf7cb_2 e = .matched ↔ fits check_eb2336caf7cb_2 e :=
  matched_iff check_eb2336caf7cb_2 e
example : tests check_eb2336caf7cb_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第三条（节选）　本规定所称古树是指树龄在100年以上的树木。
定义的属类与限定语核对
-/
def check_d1ddec3364b8_3 : Rule :=
  ⟨"古树", "树龄在100年以上", "树木", []⟩
theorem rule_d1ddec3364b8_3 (e : Evidence) :
    review check_d1ddec3364b8_3 e = .matched ↔ fits check_d1ddec3364b8_3 e :=
  matched_iff check_d1ddec3364b8_3 e
example : tests check_d1ddec3364b8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第三条（节选）　本办法所称城市绿线是指城市各类绿地（公共绿地、防护绿地、生产绿地、居住区绿地、单位附属绿地、风景林地等）范围的控制线。
定义的属类与限定语核对
-/
def check_478a8727bc8a_3 : Rule :=
  ⟨"城市绿线", "城市各类绿地（公共绿地、防护绿地、生产绿地、居住区绿地、单位附属绿地、风景林地等）范围", "控制线", []⟩
theorem rule_478a8727bc8a_3 (e : Evidence) :
    review check_478a8727bc8a_3 e = .matched ↔ fits check_478a8727bc8a_3 e :=
  matched_iff check_478a8727bc8a_3 e
example : tests check_478a8727bc8a_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第二条（节选）　本条例所称志愿服务是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
定义的属类与限定语核对
-/
def check_fd2b0c6a2d57_2 : Rule :=
  ⟨"志愿服务", "志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供", "公益服务", []⟩
theorem rule_fd2b0c6a2d57_2 (e : Evidence) :
    review check_fd2b0c6a2d57_2 e = .matched ↔ fits check_fd2b0c6a2d57_2 e :=
  matched_iff check_fd2b0c6a2d57_2 e
example : tests check_fd2b0c6a2d57_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第九条（节选）　本条例所称志愿者，是指以自己的时间、知识、技能、体力等从事志愿服务的自然人。
定义的属类与限定语核对
-/
def check_fd2b0c6a2d57_9 : Rule :=
  ⟨"志愿者", "以自己的时间、知识、技能、体力等从事志愿服务", "自然人", []⟩
theorem rule_fd2b0c6a2d57_9 (e : Evidence) :
    review check_fd2b0c6a2d57_9 e = .matched ↔ fits check_fd2b0c6a2d57_9 e :=
  matched_iff check_fd2b0c6a2d57_9 e
example : tests check_fd2b0c6a2d57_9 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第十四条（节选）　本条例所称志愿服务组织，是指依法成立，以开展志愿服务为宗旨的非营利性组织。
定义的属类与限定语核对
-/
def check_fd2b0c6a2d57_14 : Rule :=
  ⟨"志愿服务组织", "依法成立，以开展志愿服务为宗旨", "非营利性组织", []⟩
theorem rule_fd2b0c6a2d57_14 (e : Evidence) :
    review check_fd2b0c6a2d57_14 e = .matched ↔ fits check_fd2b0c6a2d57_14 e :=
  matched_iff check_fd2b0c6a2d57_14 e
example : tests check_fd2b0c6a2d57_14 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第三条（节选）　本条例所称的房屋租赁，是指出租人将住宅、工商业用房、办公用房、仓库及其他用房交付承租人使用，由承租人向出租人支付租金的行为。
定义的属类与限定语核对
-/
def check_817aa7a2d896_3 : Rule :=
  ⟨"房屋租赁", "出租人将住宅、工商业用房、办公用房、仓库及其他用房交付承租人使用，由承租人向出租人支付租金", "行为", []⟩
theorem rule_817aa7a2d896_3 (e : Evidence) :
    review check_817aa7a2d896_3 e = .matched ↔ fits check_817aa7a2d896_3 e :=
  matched_iff check_817aa7a2d896_3 e
example : tests check_817aa7a2d896_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
