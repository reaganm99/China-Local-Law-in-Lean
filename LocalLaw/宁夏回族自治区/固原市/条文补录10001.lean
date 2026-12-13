import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第十二条（节选）　年度立法计划及其调整情况应当在主任会议通过后及时报送自治区人民代表大会常务委员会法制工作机构。
义务限定核对·时间地点或场合
-/
def check_c1a3abfdb4f8_12 : Rule :=
  ⟨"年度立法计划及其调整情况应当", .occasion, "在主任会议通过后及时报送自治区人民代表大会常务委员会法制工作机构"⟩
theorem rule_c1a3abfdb4f8_12 (e : Evidence) :
    (review check_c1a3abfdb4f8_12 e = .matched ↔
      e.scope check_c1a3abfdb4f8_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_c1a3abfdb4f8_12.conduct = .yes ∧ e.qualification check_c1a3abfdb4f8_12.aspect check_c1a3abfdb4f8_12.conduct = .yes) ∧
    (review check_c1a3abfdb4f8_12 e = .wrongQualification ↔
      e.scope check_c1a3abfdb4f8_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_c1a3abfdb4f8_12.conduct = .yes ∧ e.qualification check_c1a3abfdb4f8_12.aspect check_c1a3abfdb4f8_12.conduct = .no) :=
  outcomes check_c1a3abfdb4f8_12 e
example : tests check_c1a3abfdb4f8_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第十条（节选）　操办婚礼应当秉持婚事新办、嫁娶从简的理念，鼓励举办文明节俭的家庭婚礼、集体婚礼、公益婚礼等。
义务限定核对·原则要求
-/
def check_52b903b3ab1c_10 : Rule :=
  ⟨"操办婚礼应当", .principle, "秉持婚事新办、嫁娶从简的理念，鼓励举办文明节俭的家庭婚礼、集体婚礼、公益婚礼等"⟩
theorem rule_52b903b3ab1c_10 (e : Evidence) :
    (review check_52b903b3ab1c_10 e = .matched ↔
      e.scope check_52b903b3ab1c_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_52b903b3ab1c_10.conduct = .yes ∧ e.qualification check_52b903b3ab1c_10.aspect check_52b903b3ab1c_10.conduct = .yes) ∧
    (review check_52b903b3ab1c_10 e = .wrongQualification ↔
      e.scope check_52b903b3ab1c_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_52b903b3ab1c_10.conduct = .yes ∧ e.qualification check_52b903b3ab1c_10.aspect check_52b903b3ab1c_10.conduct = .no) :=
  outcomes check_52b903b3ab1c_10 e
example : tests check_52b903b3ab1c_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
