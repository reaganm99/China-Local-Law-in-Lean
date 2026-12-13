import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第五十七条（节选）　市人民代表大会及其常务委员会制定的地方性法规，一般应当在拟提请审议通过的两个月前将法规草案及相关资料送省人民代表大会常务委员会征求意见。
义务限定核对·时间地点或场合
-/
def check_293e5007a7be_57 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，一般应当", .occasion, "在拟提请审议通过的两个月前将法规草案及相关资料送省人民代表大会常务委员会征求意见"⟩
theorem rule_293e5007a7be_57 (e : Evidence) :
    (review check_293e5007a7be_57 e = .matched ↔
      e.scope check_293e5007a7be_57.context = .yes ∧ e.linked = .yes ∧
      e.action check_293e5007a7be_57.conduct = .yes ∧ e.qualification check_293e5007a7be_57.aspect check_293e5007a7be_57.conduct = .yes) ∧
    (review check_293e5007a7be_57 e = .wrongQualification ↔
      e.scope check_293e5007a7be_57.context = .yes ∧ e.linked = .yes ∧
      e.action check_293e5007a7be_57.conduct = .yes ∧ e.qualification check_293e5007a7be_57.aspect check_293e5007a7be_57.conduct = .no) :=
  outcomes check_293e5007a7be_57 e
example : tests check_293e5007a7be_57 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第六条（节选）　湿地保护专家委员会提供的决策咨询意见应当作为湿地保护规划编制、湿地名录认定、湿地资源评估以及其他涉及湿地保护、利用、修复及相关管理活动的重要参考。
义务限定核对·用途限定
-/
def check_9c2b30aeec61_6 : Rule :=
  ⟨"湿地保护专家委员会提供的决策咨询意见应当", .purpose, "作为湿地保护规划编制、湿地名录认定、湿地资源评估以及其他涉及湿地保护、利用、修复及相关管理活动的重要参考"⟩
theorem rule_9c2b30aeec61_6 (e : Evidence) :
    (review check_9c2b30aeec61_6 e = .matched ↔
      e.scope check_9c2b30aeec61_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_9c2b30aeec61_6.conduct = .yes ∧ e.qualification check_9c2b30aeec61_6.aspect check_9c2b30aeec61_6.conduct = .yes) ∧
    (review check_9c2b30aeec61_6 e = .wrongQualification ↔
      e.scope check_9c2b30aeec61_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_9c2b30aeec61_6.conduct = .yes ∧ e.qualification check_9c2b30aeec61_6.aspect check_9c2b30aeec61_6.conduct = .no) :=
  outcomes check_9c2b30aeec61_6 e
example : tests check_9c2b30aeec61_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第十一条（节选）　社会信用主体的身份识别信息、登记信息等应当作为基础信息记入其信用档案。
义务限定核对·用途限定
-/
def check_5079ded6f420_11 : Rule :=
  ⟨"社会信用主体的身份识别信息、登记信息等应当", .purpose, "作为基础信息记入其信用档案"⟩
theorem rule_5079ded6f420_11 (e : Evidence) :
    (review check_5079ded6f420_11 e = .matched ↔
      e.scope check_5079ded6f420_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_5079ded6f420_11.conduct = .yes ∧ e.qualification check_5079ded6f420_11.aspect check_5079ded6f420_11.conduct = .yes) ∧
    (review check_5079ded6f420_11 e = .wrongQualification ↔
      e.scope check_5079ded6f420_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_5079ded6f420_11.conduct = .yes ∧ e.qualification check_5079ded6f420_11.aspect check_5079ded6f420_11.conduct = .no) :=
  outcomes check_5079ded6f420_11 e
example : tests check_5079ded6f420_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

end LocalLaw.Supplement
