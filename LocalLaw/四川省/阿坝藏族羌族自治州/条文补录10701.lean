import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第六条（节选）　制定、修改和废止地方性法规、自治条例、单行条例应当维护社会主义法制统一，坚持科学立法、民主立法、依法立法，适应经济社会发展和全面深化改革的要求。
主语或事项与履行记录
-/
def check_73c48b1aaf1b_6 : Rule :=
  ⟨"制定、修改和废止地方性法规、自治条例、单行条例", .subject, "应当维护社会主义法制统一，坚持科学立法、民主立法、依法立法，适应经济社会发展和全面深化改革的要求"⟩
theorem rule_73c48b1aaf1b_6 (e : Evidence) :
    review check_73c48b1aaf1b_6 e = .supports ↔ e.scope check_73c48b1aaf1b_6.lead = .yes ∧
      e.subject check_73c48b1aaf1b_6.lead = .yes ∧ frameMatches check_73c48b1aaf1b_6 e = .yes ∧ e.excepted = .no ∧
      found check_73c48b1aaf1b_6 e true = true ∧ found check_73c48b1aaf1b_6 e false = false :=
  support_iff check_73c48b1aaf1b_6 e
example : tests check_73c48b1aaf1b_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第十四条（节选）　自治州制定或者公布的选举文件、选民名单、选民证、代表候选人名单、选票、代表当选证书和选举委员会印章等，应当同时使用藏文和国家通用文字。
主语或事项与履行记录
-/
def check_13bff76714e9_14 : Rule :=
  ⟨"自治州制定或者公布的选举文件、选民名单、选民证、代表候选人名单、选票、代表当选证书和选举委员会印章等，", .subject, "应当同时使用藏文和国家通用文字"⟩
theorem rule_13bff76714e9_14 (e : Evidence) :
    review check_13bff76714e9_14 e = .supports ↔ e.scope check_13bff76714e9_14.lead = .yes ∧
      e.subject check_13bff76714e9_14.lead = .yes ∧ frameMatches check_13bff76714e9_14 e = .yes ∧ e.excepted = .no ∧
      found check_13bff76714e9_14 e true = true ∧ found check_13bff76714e9_14 e false = false :=
  support_iff check_13bff76714e9_14 e
example : tests check_13bff76714e9_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第十五条（节选）　自治州各级人民代表大会的主要会议报告、决议、决定等，应当同时使用藏文和国家通用文字。
主语或事项与履行记录
-/
def check_13bff76714e9_15 : Rule :=
  ⟨"自治州各级人民代表大会的主要会议报告、决议、决定等，", .subject, "应当同时使用藏文和国家通用文字"⟩
theorem rule_13bff76714e9_15 (e : Evidence) :
    review check_13bff76714e9_15 e = .supports ↔ e.scope check_13bff76714e9_15.lead = .yes ∧
      e.subject check_13bff76714e9_15.lead = .yes ∧ frameMatches check_13bff76714e9_15 e = .yes ∧ e.excepted = .no ∧
      found check_13bff76714e9_15 e true = true ∧ found check_13bff76714e9_15 e false = false :=
  support_iff check_13bff76714e9_15 e
example : tests check_13bff76714e9_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第二十一条（节选）　自治州辖区内的公共场所或者公用设施名称、界牌、交通标识、车辆门徽和个体工商户的标牌、门牌、广告牌等社会用字，应当同时使用藏文和国家通用文字。
主语或事项与履行记录
-/
def check_13bff76714e9_21 : Rule :=
  ⟨"自治州辖区内的公共场所或者公用设施名称、界牌、交通标识、车辆门徽和个体工商户的标牌、门牌、广告牌等社会用字，", .subject, "应当同时使用藏文和国家通用文字"⟩
theorem rule_13bff76714e9_21 (e : Evidence) :
    review check_13bff76714e9_21 e = .supports ↔ e.scope check_13bff76714e9_21.lead = .yes ∧
      e.subject check_13bff76714e9_21.lead = .yes ∧ frameMatches check_13bff76714e9_21 e = .yes ∧ e.excepted = .no ∧
      found check_13bff76714e9_21 e true = true ∧ found check_13bff76714e9_21 e false = false :=
  support_iff check_13bff76714e9_21 e
example : tests check_13bff76714e9_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第二十四条（节选）　自治州各级国家机关出版、合作出版的图书名称，应当同时使用藏文和国家通用文字。
主语或事项与履行记录
-/
def check_13bff76714e9_24 : Rule :=
  ⟨"自治州各级国家机关出版、合作出版的图书名称，", .subject, "应当同时使用藏文和国家通用文字"⟩
theorem rule_13bff76714e9_24 (e : Evidence) :
    review check_13bff76714e9_24 e = .supports ↔ e.scope check_13bff76714e9_24.lead = .yes ∧
      e.subject check_13bff76714e9_24.lead = .yes ∧ frameMatches check_13bff76714e9_24 e = .yes ∧ e.excepted = .no ∧
      found check_13bff76714e9_24 e true = true ∧ found check_13bff76714e9_24 e false = false :=
  support_iff check_13bff76714e9_24 e
example : tests check_13bff76714e9_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
