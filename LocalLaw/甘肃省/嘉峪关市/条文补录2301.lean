import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第九条（节选）　市、镇人民政府应当将市容和环境卫生管理工作纳入城市管理考评，建立市容和环境卫生管理考评制度并组织实施。
并列行为核对
-/
def check_67478a49b90c_9 : Rule := ⟨"市、镇人民政府", "将市容和环境卫生管理工作纳入城市管理考评，建立市容和环境卫生管理考评制度", .none, "组织实施"⟩
theorem rule_67478a49b90c_9 (e : Evidence) :
    review check_67478a49b90c_9 e = .met ↔ fulfilled check_67478a49b90c_9 e :=
  met_iff check_67478a49b90c_9 e
example : tests check_67478a49b90c_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第四十四条（节选）　物业服务管理相关主体应当遵守权责一致、质价相符、公开公平的物业服务市场规则，维护享受物业服务并依法付费的市场秩序，
并列依据核对
-/
def check_7aabbf2f887c_44 : Rule := ⟨"物业服务管理相关主体", "遵守权责一致、质价相符、公开公平的物业服务市场规则，维护享受物业服务", .legalBasis "依法", "付费的市场秩序"⟩
theorem rule_7aabbf2f887c_44 (e : Evidence) :
    review check_7aabbf2f887c_44 e = .met ↔ fulfilled check_7aabbf2f887c_44 e :=
  met_iff check_7aabbf2f887c_44 e
example : tests check_7aabbf2f887c_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第五十一条（节选）　向市人民代表大会及其常务委员会提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_212ad163d4c3_51 : Rule := ⟨"向市人民代表大会及其常务委员会提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_212ad163d4c3_51 (e : Evidence) :
    review check_212ad163d4c3_51 e = .met ↔ fulfilled check_212ad163d4c3_51 e :=
  met_iff check_212ad163d4c3_51 e
example : tests check_212ad163d4c3_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第五十四条（节选）　列入代表大会会议议程和常务委员会会议议程的地方性法规案应当先交有关专门委员会、常务委员会工作机构初审，并提出初审意见报告。
并列行为核对
-/
def check_212ad163d4c3_54 : Rule := ⟨"列入代表大会会议议程和常务委员会会议议程的地方性法规案", "先交有关专门委员会、常务委员会工作机构初审", .none, "提出初审意见报告"⟩
theorem rule_212ad163d4c3_54 (e : Evidence) :
    review check_212ad163d4c3_54 e = .met ↔ fulfilled check_212ad163d4c3_54 e :=
  met_iff check_212ad163d4c3_54 e
example : tests check_212ad163d4c3_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第三十八条（节选）　在城市公共绿地内开设商业、服务摊点的，应当持市场监管部门核发的营业执照，在公共绿地管理单位指定的地点从事经营活动，并遵守相关规定。
并列行为核对
-/
def check_8abb29f24d27_38 : Rule := ⟨"在城市公共绿地内开设商业、服务摊点的，", "持市场监管部门核发的营业执照，在公共绿地管理单位指定的地点从事经营活动", .none, "遵守相关规定"⟩
theorem rule_8abb29f24d27_38 (e : Evidence) :
    review check_8abb29f24d27_38 e = .met ↔ fulfilled check_8abb29f24d27_38 e :=
  met_iff check_8abb29f24d27_38 e
example : tests check_8abb29f24d27_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
