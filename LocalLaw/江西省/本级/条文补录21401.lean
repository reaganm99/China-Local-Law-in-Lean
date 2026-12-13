import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第二十条（节选）　其他企业工会主席享受企业行政副职待遇。
特定人享有权益或待遇的条件
-/
def check_12f2dd1ceadb_20 : Rule :=
  ⟨"其他企业工会主席", "本分句依上下文确定的适用主体", "", "企业行政副职待遇", .right⟩
theorem rule_12f2dd1ceadb_20 (e : Evidence) :
    review check_12f2dd1ceadb_20 e = outcome check_12f2dd1ceadb_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_12f2dd1ceadb_20.context = .yes ∧ e.party check_12f2dd1ceadb_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12f2dd1ceadb_20.action = .yes ∧ qualification check_12f2dd1ceadb_20 e = .yes :=
  review_iff check_12f2dd1ceadb_20 e
example : tests check_12f2dd1ceadb_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第二十一条（节选）　教师享受当地国家公务员的同等医疗待遇。
特定人享有权益或待遇的条件
-/
def check_653be1cb680f_21 : Rule :=
  ⟨"教师", "本分句依上下文确定的适用主体", "", "当地国家公务员的同等医疗待遇", .right⟩
theorem rule_653be1cb680f_21 (e : Evidence) :
    review check_653be1cb680f_21 e = outcome check_653be1cb680f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_653be1cb680f_21.context = .yes ∧ e.party check_653be1cb680f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_653be1cb680f_21.action = .yes ∧ qualification check_653be1cb680f_21 e = .yes :=
  review_iff check_653be1cb680f_21 e
example : tests check_653be1cb680f_21 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第七条（节选）　消费者享有消费者权益保护法和有关法律、法规规定的各项权利。
特定人享有权益或待遇的条件
-/
def check_35382b1984c0_7 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "消费者权益保护法和有关法律、法规规定的各项权利", .right⟩
theorem rule_35382b1984c0_7 (e : Evidence) :
    review check_35382b1984c0_7 e = outcome check_35382b1984c0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_35382b1984c0_7.context = .yes ∧ e.party check_35382b1984c0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35382b1984c0_7.action = .yes ∧ qualification check_35382b1984c0_7 e = .yes :=
  review_iff check_35382b1984c0_7 e
example : tests check_35382b1984c0_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第十二条（节选）　消费者享有获得有关消费者的权利、经营者的义务以及消费争议处理方式等消费者合法权益保护方面知识的权利。
特定人享有权益或待遇的条件
-/
def check_35382b1984c0_12 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "获得有关消费者的权利、经营者的义务以及消费争议处理方式等消费者合法权益保护方面知识的权利", .right⟩
theorem rule_35382b1984c0_12 (e : Evidence) :
    review check_35382b1984c0_12 e = outcome check_35382b1984c0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_35382b1984c0_12.context = .yes ∧ e.party check_35382b1984c0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35382b1984c0_12.action = .yes ∧ qualification check_35382b1984c0_12 e = .yes :=
  review_iff check_35382b1984c0_12 e
example : tests check_35382b1984c0_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第十五条（节选）　依法享有政治权利并与企业、事业单位以及其他组织建立劳动关系的职工，均可当选为职工代表。
特定人享有权益或待遇的条件
-/
def check_e4717c4274ad_15 : Rule :=
  ⟨"依法", "本分句依上下文确定的适用主体", "", "政治权利并与企业、事业单位以及其他组织建立劳动关系的职工，均可当选为职工代表", .right⟩
theorem rule_e4717c4274ad_15 (e : Evidence) :
    review check_e4717c4274ad_15 e = outcome check_e4717c4274ad_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4717c4274ad_15.context = .yes ∧ e.party check_e4717c4274ad_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4717c4274ad_15.action = .yes ∧ qualification check_e4717c4274ad_15 e = .yes :=
  review_iff check_e4717c4274ad_15 e
example : tests check_e4717c4274ad_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第三十四条（节选）　对违反本条例的单位和个人，企业、事业单位以及其他组织工会及职工有权向县级以上人民政府有关部门和上级工会申诉，县级以上人民政府有关部门和上级工会应当依法进行处理。
特定人享有权益或待遇的条件
-/
def check_e4717c4274ad_34 : Rule :=
  ⟨"对违反本条例的单位和个人，企业、事业单位以及其他组织工会及职工", "本分句依上下文确定的适用主体", "", "向县级以上人民政府有关部门和上级工会申诉", .right⟩
theorem rule_e4717c4274ad_34 (e : Evidence) :
    review check_e4717c4274ad_34 e = outcome check_e4717c4274ad_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4717c4274ad_34.context = .yes ∧ e.party check_e4717c4274ad_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4717c4274ad_34.action = .yes ∧ qualification check_e4717c4274ad_34 e = .yes :=
  review_iff check_e4717c4274ad_34 e
example : tests check_e4717c4274ad_34 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
