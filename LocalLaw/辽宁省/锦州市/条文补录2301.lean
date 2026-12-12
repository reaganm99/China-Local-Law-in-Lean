import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第三十六条（节选）　向常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_66e50e816a9c_36 : Rule := ⟨"向常务委员会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_66e50e816a9c_36 (e : Evidence) :
    review check_66e50e816a9c_36 e = .met ↔ fulfilled check_66e50e816a9c_36 e :=
  met_iff check_66e50e816a9c_36 e
example : tests check_66e50e816a9c_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《锦州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
原文节选
第八条（节选）　市、县（市、区）人民政府应当依法及时编制本行政区域大气环境质量限期达标规划，采取有效措施，按期达到规定的大气环境质量标准并逐步改善。
并列行为核对
-/
def check_a29ee4c416a5_8 : Rule := ⟨"市、县（市、区）人民政府", "依法及时编制本行政区域大气环境质量限期达标规划，采取有效措施，按期达到规定的大气环境质量标准", .none, "逐步改善"⟩
theorem rule_a29ee4c416a5_8 (e : Evidence) :
    review check_a29ee4c416a5_8 e = .met ↔ fulfilled check_a29ee4c416a5_8 e :=
  met_iff check_a29ee4c416a5_8 e
example : tests check_a29ee4c416a5_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
原文节选
第八条（节选）　饲养信鸽应当符合体育行政部门的有关规定，具备相应的条件，并采取措施防止扰民和影响环境卫生；
并列行为核对
-/
def check_83f7e081f7a3_8 : Rule := ⟨"饲养信鸽", "符合体育行政部门的有关规定，具备相应的条件", .none, "采取措施防止扰民和影响环境卫生"⟩
theorem rule_83f7e081f7a3_8 (e : Evidence) :
    review check_83f7e081f7a3_8 e = .met ↔ fulfilled check_83f7e081f7a3_8 e :=
  met_iff check_83f7e081f7a3_8 e
example : tests check_83f7e081f7a3_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第八条（节选）　市、县（市、区）人民政府应当根据本行政区域内森林资源分布状况和森林火灾发生规律，划定森林防火区，规定森林防火期，并向社会公布。
并列公开核对
-/
def check_05dff3cf953a_8 : Rule := ⟨"市、县（市、区）人民政府", "根据本行政区域内森林资源分布状况和森林火灾发生规律，划定森林防火区，规定森林防火期", .audience "向社会", "公布"⟩
theorem rule_05dff3cf953a_8 (e : Evidence) :
    review check_05dff3cf953a_8 e = .met ↔ fulfilled check_05dff3cf953a_8 e :=
  met_iff check_05dff3cf953a_8 e
example : tests check_05dff3cf953a_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第九条（节选）　森林防火期内，预报有高温、干旱、大风等高火险天气的，市、县（市、区）人民政府应当划定森林高火险区，规定森林高火险期，并向社会公布。
并列公开核对
-/
def check_05dff3cf953a_9 : Rule := ⟨"森林防火期内，预报有高温、干旱、大风等高火险天气的，市、县（市、区）人民政府", "划定森林高火险区，规定森林高火险期", .audience "向社会", "公布"⟩
theorem rule_05dff3cf953a_9 (e : Evidence) :
    review check_05dff3cf953a_9 e = .met ↔ fulfilled check_05dff3cf953a_9 e :=
  met_iff check_05dff3cf953a_9 e
example : tests check_05dff3cf953a_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第五条（节选）　从事畜禽养殖以及畜禽养殖废弃物无害化处理和资源化利用活动，应当依法履行畜禽养殖污染防治义务，并接受有关主管部门的监督检查。
并列行为核对
-/
def check_8141e4b42705_5 : Rule := ⟨"从事畜禽养殖以及畜禽养殖废弃物无害化处理和资源化利用活动，", "依法履行畜禽养殖污染防治义务", .none, "接受有关主管部门的监督检查"⟩
theorem rule_8141e4b42705_5 (e : Evidence) :
    review check_8141e4b42705_5 e = .met ↔ fulfilled check_8141e4b42705_5 e :=
  met_iff check_8141e4b42705_5 e
example : tests check_8141e4b42705_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第七条（节选）　污染防治配套设施应当符合相关标准，并保证其正常使用。
并列行为核对
-/
def check_8141e4b42705_7 : Rule := ⟨"污染防治配套设施", "符合相关标准", .none, "保证其正常使用"⟩
theorem rule_8141e4b42705_7 (e : Evidence) :
    review check_8141e4b42705_7 e = .met ↔ fulfilled check_8141e4b42705_7 e :=
  met_iff check_8141e4b42705_7 e
example : tests check_8141e4b42705_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
