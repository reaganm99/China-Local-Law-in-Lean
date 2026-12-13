import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第二十一条（节选）　城区道路、景观绿化地和市政工程应当按照海绵城市的要求逐步实施改造，防止水土流失和扬尘污染。
义务限定核对·依据或标准
-/
def check_141d49870ee7_21 : Rule :=
  ⟨"城区道路、景观绿化地和市政工程应当", .basis, "按照海绵城市的要求逐步实施改造，防止水土流失和扬尘污染"⟩
theorem rule_141d49870ee7_21 (e : Evidence) :
    (review check_141d49870ee7_21 e = .matched ↔
      e.scope check_141d49870ee7_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_141d49870ee7_21.conduct = .yes ∧ e.qualification check_141d49870ee7_21.aspect check_141d49870ee7_21.conduct = .yes) ∧
    (review check_141d49870ee7_21 e = .wrongQualification ↔
      e.scope check_141d49870ee7_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_141d49870ee7_21.conduct = .yes ∧ e.qualification check_141d49870ee7_21.aspect check_141d49870ee7_21.conduct = .no) :=
  outcomes check_141d49870ee7_21 e
example : tests check_141d49870ee7_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第五十八条（节选）　建设单位、物业服务人利用共有部分从事经营活动的,应当将公共收益单独列账，其用途、使用办法由业主共同决定。
义务限定核对·处置对象
-/
def check_979647aa11db_58 : Rule :=
  ⟨"建设单位、物业服务人利用共有部分从事经营活动的,应当", .subjectMatter, "将公共收益单独列账，其用途、使用办法由业主共同决定"⟩
theorem rule_979647aa11db_58 (e : Evidence) :
    (review check_979647aa11db_58 e = .matched ↔
      e.scope check_979647aa11db_58.context = .yes ∧ e.linked = .yes ∧
      e.action check_979647aa11db_58.conduct = .yes ∧ e.qualification check_979647aa11db_58.aspect check_979647aa11db_58.conduct = .yes) ∧
    (review check_979647aa11db_58 e = .wrongQualification ↔
      e.scope check_979647aa11db_58.context = .yes ∧ e.linked = .yes ∧
      e.action check_979647aa11db_58.conduct = .yes ∧ e.qualification check_979647aa11db_58.aspect check_979647aa11db_58.conduct = .no) :=
  outcomes check_979647aa11db_58 e
example : tests check_979647aa11db_58 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第二十二条（节选）　占用道路施工应当在经批准的路段和时间内施工作业。
义务限定核对·时间地点或场合
-/
def check_3b38080ff161_22 : Rule :=
  ⟨"占用道路施工应当", .occasion, "在经批准的路段和时间内施工作业"⟩
theorem rule_3b38080ff161_22 (e : Evidence) :
    (review check_3b38080ff161_22 e = .matched ↔
      e.scope check_3b38080ff161_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_3b38080ff161_22.conduct = .yes ∧ e.qualification check_3b38080ff161_22.aspect check_3b38080ff161_22.conduct = .yes) ∧
    (review check_3b38080ff161_22 e = .wrongQualification ↔
      e.scope check_3b38080ff161_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_3b38080ff161_22.conduct = .yes ∧ e.qualification check_3b38080ff161_22.aspect check_3b38080ff161_22.conduct = .no) :=
  outcomes check_3b38080ff161_22 e
example : tests check_3b38080ff161_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
