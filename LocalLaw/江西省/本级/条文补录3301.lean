import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第二条（节选）　法律、行政法规和国务院另有规定的，从其规定。
另有规定转致核对
-/
def check_c2c209d22cd7_2 : Rule := ⟨"", "法律、行政法规和国务院", "另有规定", .alternative⟩
theorem rule_c2c209d22cd7_2 (e : Evidence) :
    review check_c2c209d22cd7_2 e = .refer ↔ directs check_c2c209d22cd7_2 e :=
  refer_iff check_c2c209d22cd7_2 e
example : tests check_c2c209d22cd7_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第二十六条（节选）　法律、行政法规对计算机软件著作权另有规定的，从其规定。
另有规定转致核对
-/
def check_496b06ea21d0_26 : Rule := ⟨"", "法律、行政法规对计算机软件著作权", "另有规定", .alternative⟩
theorem rule_496b06ea21d0_26 (e : Evidence) :
    review check_496b06ea21d0_26 e = .refer ↔ directs check_496b06ea21d0_26 e :=
  refer_iff check_496b06ea21d0_26 e
example : tests check_496b06ea21d0_26 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第三条（节选）　对黄金矿种的管理，国家另有规定的，从其规定。
另有规定转致核对
-/
def check_8c0f1066c9fe_3 : Rule := ⟨"对黄金矿种的管理，", "国家", "另有规定", .alternative⟩
theorem rule_8c0f1066c9fe_3 (e : Evidence) :
    review check_8c0f1066c9fe_3 e = .refer ↔ directs check_8c0f1066c9fe_3 e :=
  refer_iff check_8c0f1066c9fe_3 e
example : tests check_8c0f1066c9fe_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第四十四条（节选）　法律、行政法规对高速公路的收费标准、期限另有规定的，从其规定。
另有规定转致核对
-/
def check_831da815302e_44 : Rule := ⟨"", "法律、行政法规对高速公路的收费标准、期限", "另有规定", .alternative⟩
theorem rule_831da815302e_44 (e : Evidence) :
    review check_831da815302e_44 e = .refer ↔ directs check_831da815302e_44 e :=
  refer_iff check_831da815302e_44 e
example : tests check_831da815302e_44 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第二条（节选）　法律、行政法规、《江西省公路条例》对高速公路路政管理另有规定的，从其规定。
另有规定转致核对
-/
def check_ce5dd1c93fb7_2 : Rule := ⟨"", "法律、行政法规、《江西省公路条例》对高速公路路政管理", "另有规定", .alternative⟩
theorem rule_ce5dd1c93fb7_2 (e : Evidence) :
    review check_ce5dd1c93fb7_2 e = .refer ↔ directs check_ce5dd1c93fb7_2 e :=
  refer_iff check_ce5dd1c93fb7_2 e
example : tests check_ce5dd1c93fb7_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第四十四条（节选）　违反本条例的规定，有关法律、行政法规有法律责任规定的，从其规定。
责任转致核对
-/
def check_ce5dd1c93fb7_44 : Rule := ⟨"违反本条例的规定，", "有关法律、行政法规", "有法律责任规定", .liability⟩
theorem rule_ce5dd1c93fb7_44 (e : Evidence) :
    review check_ce5dd1c93fb7_44 e = .refer ↔ directs check_ce5dd1c93fb7_44 e :=
  refer_iff check_ce5dd1c93fb7_44 e
example : tests check_ce5dd1c93fb7_44 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第三十八条（节选）　《江西省森林资源转让条例》对林地的流转另有规定的，从其规定。
另有规定转致核对
-/
def check_e091b4510f99_38 : Rule := ⟨"", "《江西省森林资源转让条例》对林地的流转", "另有规定", .alternative⟩
theorem rule_e091b4510f99_38 (e : Evidence) :
    review check_e091b4510f99_38 e = .refer ↔ directs check_e091b4510f99_38 e :=
  refer_iff check_e091b4510f99_38 e
example : tests check_e091b4510f99_38 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第四十七条（节选）　国家对土地承包经营权证、林权证的颁发、变更、收回、注销等具体程序另有规定的，从其规定。
另有规定转致核对
-/
def check_e091b4510f99_47 : Rule := ⟨"", "国家对土地承包经营权证、林权证的颁发、变更、收回、注销等具体程序", "另有规定", .alternative⟩
theorem rule_e091b4510f99_47 (e : Evidence) :
    review check_e091b4510f99_47 e = .refer ↔ directs check_e091b4510f99_47 e :=
  refer_iff check_e091b4510f99_47 e
example : tests check_e091b4510f99_47 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第二条（节选）　法律、行政法规、国务院决定另有规定的，从其规定。
另有规定转致核对
-/
def check_21da0d8f9015_2 : Rule := ⟨"", "法律、行政法规、国务院决定", "另有规定", .alternative⟩
theorem rule_21da0d8f9015_2 (e : Evidence) :
    review check_21da0d8f9015_2 e = .refer ↔ directs check_21da0d8f9015_2 e :=
  refer_iff check_21da0d8f9015_2 e
example : tests check_21da0d8f9015_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第六十一条（节选）　违反本条例规定的其他违法行为，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_44737141bb83_61 : Rule := ⟨"违反本条例规定的其他违法行为，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_44737141bb83_61 (e : Evidence) :
    review check_44737141bb83_61 e = .refer ↔ directs check_44737141bb83_61 e :=
  refer_iff check_44737141bb83_61 e
example : tests check_44737141bb83_61 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第二条（节选）　本省行政区域内的长江河段和其他跨省河道的管理，国家有规定的，从其规定。
已有规定转致核对
-/
def check_228549236539_2 : Rule := ⟨"本省行政区域内的长江河段和其他跨省河道的管理，", "国家", "有规定", .existing⟩
theorem rule_228549236539_2 (e : Evidence) :
    review check_228549236539_2 e = .refer ↔ directs check_228549236539_2 e :=
  refer_iff check_228549236539_2 e
example : tests check_228549236539_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第二条（节选）　法律、法规对鄱阳湖、湿地、风景名胜区内湖泊以及自然保护区内湖泊的保护另有规定的，从其规定。
另有规定转致核对
-/
def check_9fd83f97aa05_2 : Rule := ⟨"", "法律、法规对鄱阳湖、湿地、风景名胜区内湖泊以及自然保护区内湖泊的保护", "另有规定", .alternative⟩
theorem rule_9fd83f97aa05_2 (e : Evidence) :
    review check_9fd83f97aa05_2 e = .refer ↔ directs check_9fd83f97aa05_2 e :=
  refer_iff check_9fd83f97aa05_2 e
example : tests check_9fd83f97aa05_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第五十条（节选）　违反本条例规定，有关法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e12f1ac97a7b_50 : Rule := ⟨"违反本条例规定，", "有关法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_e12f1ac97a7b_50 (e : Evidence) :
    review check_e12f1ac97a7b_50 e = .refer ↔ directs check_e12f1ac97a7b_50 e :=
  refer_iff check_e12f1ac97a7b_50 e
example : tests check_e12f1ac97a7b_50 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第八十条（节选）　法律、法规对河道采砂、采石取土以及勘查、开采保护性开采的特定矿种另有规定的，从其规定。
另有规定转致核对
-/
def check_bf45389dc0e3_80 : Rule := ⟨"", "法律、法规对河道采砂、采石取土以及勘查、开采保护性开采的特定矿种", "另有规定", .alternative⟩
theorem rule_bf45389dc0e3_80 (e : Evidence) :
    review check_bf45389dc0e3_80 e = .refer ↔ directs check_bf45389dc0e3_80 e :=
  refer_iff check_bf45389dc0e3_80 e
example : tests check_bf45389dc0e3_80 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第三条（节选）　法律、行政法规或者国务院另有规定的，从其规定。
另有规定转致核对
-/
def check_1732def05704_3 : Rule := ⟨"", "法律、行政法规或者国务院", "另有规定", .alternative⟩
theorem rule_1732def05704_3 (e : Evidence) :
    review check_1732def05704_3 e = .refer ↔ directs check_1732def05704_3 e :=
  refer_iff check_1732def05704_3 e
example : tests check_1732def05704_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
