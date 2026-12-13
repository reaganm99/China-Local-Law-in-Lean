import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第三条（节选）　法治乡村建设应当坚持党委领导、政府负责、村民主体、社会参与，因地制宜，法治与自治、德治相结合的原则。
义务限定核对·原则要求
-/
def check_64aa5dbb1016_3 : Rule :=
  ⟨"法治乡村建设应当", .principle, "坚持党委领导、政府负责、村民主体、社会参与，因地制宜，法治与自治、德治相结合的原则"⟩
theorem rule_64aa5dbb1016_3 (e : Evidence) :
    (review check_64aa5dbb1016_3 e = .matched ↔
      e.scope check_64aa5dbb1016_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_64aa5dbb1016_3.conduct = .yes ∧ e.qualification check_64aa5dbb1016_3.aspect check_64aa5dbb1016_3.conduct = .yes) ∧
    (review check_64aa5dbb1016_3 e = .wrongQualification ↔
      e.scope check_64aa5dbb1016_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_64aa5dbb1016_3.conduct = .yes ∧ e.qualification check_64aa5dbb1016_3.aspect check_64aa5dbb1016_3.conduct = .no) :=
  outcomes check_64aa5dbb1016_3 e
example : tests check_64aa5dbb1016_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第三十九条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，常务委员会法制工作委员会应当在会议举行的七日前将法规草案及相关材料发给常务委员会组成人员。
义务限定核对·时间地点或场合
-/
def check_ff8c0b74d175_39 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，除特殊情况外，常务委员会法制工作委员会应当", .occasion, "在会议举行的七日前将法规草案及相关材料发给常务委员会组成人员"⟩
theorem rule_ff8c0b74d175_39 (e : Evidence) :
    (review check_ff8c0b74d175_39 e = .matched ↔
      e.scope check_ff8c0b74d175_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff8c0b74d175_39.conduct = .yes ∧ e.qualification check_ff8c0b74d175_39.aspect check_ff8c0b74d175_39.conduct = .yes) ∧
    (review check_ff8c0b74d175_39 e = .wrongQualification ↔
      e.scope check_ff8c0b74d175_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff8c0b74d175_39.conduct = .yes ∧ e.qualification check_ff8c0b74d175_39.aspect check_ff8c0b74d175_39.conduct = .no) :=
  outcomes check_ff8c0b74d175_39 e
example : tests check_ff8c0b74d175_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第二十八条（节选）　绩效奖励应当坚持向基层倾斜的导向。
义务限定核对·原则要求
-/
def check_9e157b928472_28 : Rule :=
  ⟨"绩效奖励应当", .principle, "坚持向基层倾斜的导向"⟩
theorem rule_9e157b928472_28 (e : Evidence) :
    (review check_9e157b928472_28 e = .matched ↔
      e.scope check_9e157b928472_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_9e157b928472_28.conduct = .yes ∧ e.qualification check_9e157b928472_28.aspect check_9e157b928472_28.conduct = .yes) ∧
    (review check_9e157b928472_28 e = .wrongQualification ↔
      e.scope check_9e157b928472_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_9e157b928472_28.conduct = .yes ∧ e.qualification check_9e157b928472_28.aspect check_9e157b928472_28.conduct = .no) :=
  outcomes check_9e157b928472_28 e
example : tests check_9e157b928472_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
