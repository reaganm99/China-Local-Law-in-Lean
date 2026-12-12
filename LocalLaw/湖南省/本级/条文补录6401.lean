import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第十九条（节选）　鼓励建立企业研发财政奖补机制，引导中小企业建立研发准备金制度，有计划地、持续地增加研发投入。
单项政策用词核对
-/
def check_9df1f1e7481e_19 : Rule :=
  ⟨"", "建立企业研发财政奖补机制，引导中小企业建立研发准备金制度，有计划地、持续地增加研发投入", .encourage, none⟩
theorem rule_9df1f1e7481e_19 (e : Evidence) (t : Term) :
    review check_9df1f1e7481e_19 e t = .stated ↔
    e.applies check_9df1f1e7481e_19 = .yes ∧ e.matchesTopic check_9df1f1e7481e_19 = .yes ∧
    (t = check_9df1f1e7481e_19.main ∨ check_9df1f1e7481e_19.paired = some t) :=
  stated_iff check_9df1f1e7481e_19 e t
example : tests check_9df1f1e7481e_19 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第十一条（节选）　鼓励进行清洁生产国际技术交流与合作，引进国外先进的清洁生产技术、工艺、设备和产品。
单项政策用词核对
-/
def check_60933b87521f_11 : Rule :=
  ⟨"", "进行清洁生产国际技术交流与合作，引进国外先进的清洁生产技术、工艺、设备和产品", .encourage, none⟩
theorem rule_60933b87521f_11 (e : Evidence) (t : Term) :
    review check_60933b87521f_11 e t = .stated ↔
    e.applies check_60933b87521f_11 = .yes ∧ e.matchesTopic check_60933b87521f_11 = .yes ∧
    (t = check_60933b87521f_11.main ∨ check_60933b87521f_11.paired = some t) :=
  stated_iff check_60933b87521f_11 e t
example : tests check_60933b87521f_11 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第十二条（节选）　鼓励在具备条件的应急救援队伍驻地、高速公路服务区、医院、学校、体育场、城市核心商务区、交通枢纽站点、旅游景区以及一百米以上高层建筑等地点，根据实际需要设立直升机起降点。
单项政策用词核对
-/
def check_32d2c9be3bea_12 : Rule :=
  ⟨"", "在具备条件的应急救援队伍驻地、高速公路服务区、医院、学校、体育场、城市核心商务区、交通枢纽站点、旅游景区以及一百米以上高层建筑等地点，根据实际需要设立直升机起降点", .encourage, none⟩
theorem rule_32d2c9be3bea_12 (e : Evidence) (t : Term) :
    review check_32d2c9be3bea_12 e t = .stated ↔
    e.applies check_32d2c9be3bea_12 = .yes ∧ e.matchesTopic check_32d2c9be3bea_12 = .yes ∧
    (t = check_32d2c9be3bea_12.main ∨ check_32d2c9be3bea_12.paired = some t) :=
  stated_iff check_32d2c9be3bea_12 e t
example : tests check_32d2c9be3bea_12 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
