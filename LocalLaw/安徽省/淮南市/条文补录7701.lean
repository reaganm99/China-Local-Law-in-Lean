import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第五条（节选）　保护和奖励见义勇为人员，实行精神奖励、物质奖励和社会保障相结合的原则。
协同原则与两端核对
-/
def check_9043f43d9c55_5 : Rule :=
  ⟨"保护和奖励见义勇为人员，实行", "物质奖励", "社会保障", .combine⟩
theorem rule_9043f43d9c55_5 (e : Evidence) :
    review check_9043f43d9c55_5 e = .matched ↔ confirmed check_9043f43d9c55_5 e :=
  matched_iff check_9043f43d9c55_5 e
example : tests check_9043f43d9c55_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第三条（节选）　城市市容和环境卫生工作实行统一领导、分级管理、分工负责、专业人员管理与群众管理相结合的原则。
协同原则与两端核对
-/
def check_8c9f6a70c9f2_3 : Rule :=
  ⟨"城市市容和环境卫生工作实行", "专业人员管理", "群众管理", .combine⟩
theorem rule_8c9f6a70c9f2_3 (e : Evidence) :
    review check_8c9f6a70c9f2_3 e = .matched ↔ confirmed check_8c9f6a70c9f2_3 e :=
  matched_iff check_8c9f6a70c9f2_3 e
example : tests check_8c9f6a70c9f2_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第四条（节选）　学前教育应当坚持保育与教育相结合，
协同原则与两端核对
-/
def check_ce006ee71984_4 : Rule :=
  ⟨"学前教育应当坚持", "保育", "教育", .combine⟩
theorem rule_ce006ee71984_4 (e : Evidence) :
    review check_ce006ee71984_4 e = .matched ↔ confirmed check_ce006ee71984_4 e :=
  matched_iff check_ce006ee71984_4 e
example : tests check_ce006ee71984_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第五条（节选）　开发、利用水资源，应当首先满足城乡居民生活用水，兼顾农业、工业、生态环境用水以及航运等需要，并服从防洪的总体安排，实行兴利与除害相结合。
协同原则与两端核对
-/
def check_7faa80535d7c_5 : Rule :=
  ⟨"开发、利用水资源，应当首先满足城乡居民生活用水，兼顾农业、工业、生态环境用水以及航运等需要，并服从防洪的总体安排，实行", "兴利", "除害", .combine⟩
theorem rule_7faa80535d7c_5 (e : Evidence) :
    review check_7faa80535d7c_5 e = .matched ↔ confirmed check_7faa80535d7c_5 e :=
  matched_iff check_7faa80535d7c_5 e
example : tests check_7faa80535d7c_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第四条（节选）　法治宣传教育应当统一规划、分类实施，坚持经常教育与集中教育相结合、普及教育与重点教育相结合、法治宣传与法治实践相结合的原则，
协同原则与两端核对
-/
def check_ab71613475ed_4 : Rule :=
  ⟨"法治宣传教育应当统一规划、分类实施，坚持", "经常教育", "集中教育", .combine⟩
theorem rule_ab71613475ed_4 (e : Evidence) :
    review check_ab71613475ed_4 e = .matched ↔ confirmed check_ab71613475ed_4 e :=
  matched_iff check_ab71613475ed_4 e
example : tests check_ab71613475ed_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
