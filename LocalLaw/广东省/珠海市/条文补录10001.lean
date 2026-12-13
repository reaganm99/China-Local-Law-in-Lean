import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第六条（节选）　制定法规应当坚持和发展全过程人民民主，体现人民的意志，坚持立法公开，保障人民通过多种途径参与立法活动。
义务限定核对·原则要求
-/
def check_4bf95396d49a_6 : Rule :=
  ⟨"制定法规应当", .principle, "坚持和发展全过程人民民主，体现人民的意志，坚持立法公开，保障人民通过多种途径参与立法活动"⟩
theorem rule_4bf95396d49a_6 (e : Evidence) :
    (review check_4bf95396d49a_6 e = .matched ↔
      e.scope check_4bf95396d49a_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_4bf95396d49a_6.conduct = .yes ∧ e.qualification check_4bf95396d49a_6.aspect check_4bf95396d49a_6.conduct = .yes) ∧
    (review check_4bf95396d49a_6 e = .wrongQualification ↔
      e.scope check_4bf95396d49a_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_4bf95396d49a_6.conduct = .yes ∧ e.qualification check_4bf95396d49a_6.aspect check_4bf95396d49a_6.conduct = .no) :=
  outcomes check_4bf95396d49a_6 e
example : tests check_4bf95396d49a_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第十七条（节选）　市场开办者应当按照公开、公平的原则和划行归市的要求，采取分类抽签等方式，安排经营场地。
义务限定核对·依据或标准
-/
def check_301cf70e3713_17 : Rule :=
  ⟨"市场开办者应当", .basis, "按照公开、公平的原则和划行归市的要求，采取分类抽签等方式，安排经营场地"⟩
theorem rule_301cf70e3713_17 (e : Evidence) :
    (review check_301cf70e3713_17 e = .matched ↔
      e.scope check_301cf70e3713_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_301cf70e3713_17.conduct = .yes ∧ e.qualification check_301cf70e3713_17.aspect check_301cf70e3713_17.conduct = .yes) ∧
    (review check_301cf70e3713_17 e = .wrongQualification ↔
      e.scope check_301cf70e3713_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_301cf70e3713_17.conduct = .yes ∧ e.qualification check_301cf70e3713_17.aspect check_301cf70e3713_17.conduct = .no) :=
  outcomes check_301cf70e3713_17 e
example : tests check_301cf70e3713_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第十二条（节选）　市档案馆是中心档案馆，区档案馆应当向市档案馆报送档案目录及其电子文件。
义务限定核对·接收方
-/
def check_fe9a5c343e04_12 : Rule :=
  ⟨"市档案馆是中心档案馆，区档案馆应当", .recipient, "向市档案馆报送档案目录及其电子文件"⟩
theorem rule_fe9a5c343e04_12 (e : Evidence) :
    (review check_fe9a5c343e04_12 e = .matched ↔
      e.scope check_fe9a5c343e04_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_fe9a5c343e04_12.conduct = .yes ∧ e.qualification check_fe9a5c343e04_12.aspect check_fe9a5c343e04_12.conduct = .yes) ∧
    (review check_fe9a5c343e04_12 e = .wrongQualification ↔
      e.scope check_fe9a5c343e04_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_fe9a5c343e04_12.conduct = .yes ∧ e.qualification check_fe9a5c343e04_12.aspect check_fe9a5c343e04_12.conduct = .no) :=
  outcomes check_fe9a5c343e04_12 e
example : tests check_fe9a5c343e04_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第三十八条（节选）　市海上搜救中心应当及时、准确、全面地向社会发布海上搜救信息。
义务限定核对·时机与频次
-/
def check_3c4dcfe661fa_38 : Rule :=
  ⟨"市海上搜救中心应当", .timing, "及时、准确、全面地向社会发布海上搜救信息"⟩
theorem rule_3c4dcfe661fa_38 (e : Evidence) :
    (review check_3c4dcfe661fa_38 e = .matched ↔
      e.scope check_3c4dcfe661fa_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_3c4dcfe661fa_38.conduct = .yes ∧ e.qualification check_3c4dcfe661fa_38.aspect check_3c4dcfe661fa_38.conduct = .yes) ∧
    (review check_3c4dcfe661fa_38 e = .wrongQualification ↔
      e.scope check_3c4dcfe661fa_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_3c4dcfe661fa_38.conduct = .yes ∧ e.qualification check_3c4dcfe661fa_38.aspect check_3c4dcfe661fa_38.conduct = .no) :=
  outcomes check_3c4dcfe661fa_38 e
example : tests check_3c4dcfe661fa_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

end LocalLaw.Supplement
