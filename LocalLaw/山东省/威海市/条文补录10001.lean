import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第二十八条（节选）　刘公岛的利用应当坚持保护和利用相互融合、相互促进，以历史文化和生态环境保护优先，将刘公岛建设成历史文化与自然景观协调的精致示范区。
义务限定核对·原则要求
-/
def check_c4c35e0d212c_28 : Rule :=
  ⟨"刘公岛的利用应当", .principle, "坚持保护和利用相互融合、相互促进，以历史文化和生态环境保护优先，将刘公岛建设成历史文化与自然景观协调的精致示范区"⟩
theorem rule_c4c35e0d212c_28 (e : Evidence) :
    (review check_c4c35e0d212c_28 e = .matched ↔
      e.scope check_c4c35e0d212c_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_c4c35e0d212c_28.conduct = .yes ∧ e.qualification check_c4c35e0d212c_28.aspect check_c4c35e0d212c_28.conduct = .yes) ∧
    (review check_c4c35e0d212c_28 e = .wrongQualification ↔
      e.scope check_c4c35e0d212c_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_c4c35e0d212c_28.conduct = .yes ∧ e.qualification check_c4c35e0d212c_28.aspect check_c4c35e0d212c_28.conduct = .no) :=
  outcomes check_c4c35e0d212c_28 e
example : tests check_c4c35e0d212c_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第四条（节选）　制定地方性法规应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本市经济发展和社会建设提供法治保障。
义务限定核对·原则要求
-/
def check_8dabf71afec6_4 : Rule :=
  ⟨"制定地方性法规应当", .principle, "坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本市经济发展和社会建设提供法治保障"⟩
theorem rule_8dabf71afec6_4 (e : Evidence) :
    (review check_8dabf71afec6_4 e = .matched ↔
      e.scope check_8dabf71afec6_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_8dabf71afec6_4.conduct = .yes ∧ e.qualification check_8dabf71afec6_4.aspect check_8dabf71afec6_4.conduct = .yes) ∧
    (review check_8dabf71afec6_4 e = .wrongQualification ↔
      e.scope check_8dabf71afec6_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_8dabf71afec6_4.conduct = .yes ∧ e.qualification check_8dabf71afec6_4.aspect check_8dabf71afec6_4.conduct = .no) :=
  outcomes check_8dabf71afec6_4 e
example : tests check_8dabf71afec6_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《威海市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fca79ed3435e
原文节选
第七条（节选）　客运出租汽车驾驶员应当依法经营、文明服务、自觉维护行业形象，保障乘客合法权益。
义务限定核对·依据或标准
-/
def check_3c95bba14146_7 : Rule :=
  ⟨"客运出租汽车驾驶员应当", .basis, "依法经营、文明服务、自觉维护行业形象，保障乘客合法权益"⟩
theorem rule_3c95bba14146_7 (e : Evidence) :
    (review check_3c95bba14146_7 e = .matched ↔
      e.scope check_3c95bba14146_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_3c95bba14146_7.conduct = .yes ∧ e.qualification check_3c95bba14146_7.aspect check_3c95bba14146_7.conduct = .yes) ∧
    (review check_3c95bba14146_7 e = .wrongQualification ↔
      e.scope check_3c95bba14146_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_3c95bba14146_7.conduct = .yes ∧ e.qualification check_3c95bba14146_7.aspect check_3c95bba14146_7.conduct = .no) :=
  outcomes check_3c95bba14146_7 e
example : tests check_3c95bba14146_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
