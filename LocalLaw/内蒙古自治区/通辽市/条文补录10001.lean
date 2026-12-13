import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第三十七条（节选）　生活垃圾应当按照规定的时间、地点、方式分类投放。
义务限定核对·依据或标准
-/
def check_a49dbf7bc2f6_37 : Rule :=
  ⟨"生活垃圾应当", .basis, "按照规定的时间、地点、方式分类投放"⟩
theorem rule_a49dbf7bc2f6_37 (e : Evidence) :
    (review check_a49dbf7bc2f6_37 e = .matched ↔
      e.scope check_a49dbf7bc2f6_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_a49dbf7bc2f6_37.conduct = .yes ∧ e.qualification check_a49dbf7bc2f6_37.aspect check_a49dbf7bc2f6_37.conduct = .yes) ∧
    (review check_a49dbf7bc2f6_37 e = .wrongQualification ↔
      e.scope check_a49dbf7bc2f6_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_a49dbf7bc2f6_37.conduct = .yes ∧ e.qualification check_a49dbf7bc2f6_37.aspect check_a49dbf7bc2f6_37.conduct = .no) :=
  outcomes check_a49dbf7bc2f6_37 e
example : tests check_a49dbf7bc2f6_37 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第七条（节选）　市、旗县级人民政府排水主管部门应当会同发展改革、自然资源、生态环境、水务、气象等有关部门，根据国土空间总体规划和水资源综合规划，编制本行政区域的城市排水专项规划，经本级人民政府批准后组织实施，并报上一级人民政府排水主管部门备案。
义务限定核对·共同参与
-/
def check_b81ffa0b4bf9_7 : Rule :=
  ⟨"市、旗县级人民政府排水主管部门应当", .joint, "会同发展改革、自然资源、生态环境、水务、气象等有关部门，根据国土空间总体规划和水资源综合规划，编制本行政区域的城市排水专项规划，经本级人民政府批准后组织实施，并报上一级人民政府排水主管部门备案"⟩
theorem rule_b81ffa0b4bf9_7 (e : Evidence) :
    (review check_b81ffa0b4bf9_7 e = .matched ↔
      e.scope check_b81ffa0b4bf9_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_b81ffa0b4bf9_7.conduct = .yes ∧ e.qualification check_b81ffa0b4bf9_7.aspect check_b81ffa0b4bf9_7.conduct = .yes) ∧
    (review check_b81ffa0b4bf9_7 e = .wrongQualification ↔
      e.scope check_b81ffa0b4bf9_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_b81ffa0b4bf9_7.conduct = .yes ∧ e.qualification check_b81ffa0b4bf9_7.aspect check_b81ffa0b4bf9_7.conduct = .no) :=
  outcomes check_b81ffa0b4bf9_7 e
example : tests check_b81ffa0b4bf9_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第十七条（节选）　新建、改建、扩建排水设施的，排水户应当在接入公共排水管网前申请办理排水许可证。
义务限定核对·时间地点或场合
-/
def check_b81ffa0b4bf9_17 : Rule :=
  ⟨"新建、改建、扩建排水设施的，排水户应当", .occasion, "在接入公共排水管网前申请办理排水许可证"⟩
theorem rule_b81ffa0b4bf9_17 (e : Evidence) :
    (review check_b81ffa0b4bf9_17 e = .matched ↔
      e.scope check_b81ffa0b4bf9_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_b81ffa0b4bf9_17.conduct = .yes ∧ e.qualification check_b81ffa0b4bf9_17.aspect check_b81ffa0b4bf9_17.conduct = .yes) ∧
    (review check_b81ffa0b4bf9_17 e = .wrongQualification ↔
      e.scope check_b81ffa0b4bf9_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_b81ffa0b4bf9_17.conduct = .yes ∧ e.qualification check_b81ffa0b4bf9_17.aspect check_b81ffa0b4bf9_17.conduct = .no) :=
  outcomes check_b81ffa0b4bf9_17 e
example : tests check_b81ffa0b4bf9_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第十九条（节选）　排水户应当按照排水许可证规定的排水种类、总量、时限、排放口的位置和数量、排放的污染物种类和浓度等要求排水。
义务限定核对·依据或标准
-/
def check_b81ffa0b4bf9_19 : Rule :=
  ⟨"排水户应当", .basis, "按照排水许可证规定的排水种类、总量、时限、排放口的位置和数量、排放的污染物种类和浓度等要求排水"⟩
theorem rule_b81ffa0b4bf9_19 (e : Evidence) :
    (review check_b81ffa0b4bf9_19 e = .matched ↔
      e.scope check_b81ffa0b4bf9_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_b81ffa0b4bf9_19.conduct = .yes ∧ e.qualification check_b81ffa0b4bf9_19.aspect check_b81ffa0b4bf9_19.conduct = .yes) ∧
    (review check_b81ffa0b4bf9_19 e = .wrongQualification ↔
      e.scope check_b81ffa0b4bf9_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_b81ffa0b4bf9_19.conduct = .yes ∧ e.qualification check_b81ffa0b4bf9_19.aspect check_b81ffa0b4bf9_19.conduct = .no) :=
  outcomes check_b81ffa0b4bf9_19 e
example : tests check_b81ffa0b4bf9_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第三条（节选）　极端天气应对应当坚持以人为本、科学防治、属地管理、政府主导、部门联动、社会参与的原则。
义务限定核对·原则要求
-/
def check_aaaf00b61ab1_3 : Rule :=
  ⟨"极端天气应对应当", .principle, "坚持以人为本、科学防治、属地管理、政府主导、部门联动、社会参与的原则"⟩
theorem rule_aaaf00b61ab1_3 (e : Evidence) :
    (review check_aaaf00b61ab1_3 e = .matched ↔
      e.scope check_aaaf00b61ab1_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_aaaf00b61ab1_3.conduct = .yes ∧ e.qualification check_aaaf00b61ab1_3.aspect check_aaaf00b61ab1_3.conduct = .yes) ∧
    (review check_aaaf00b61ab1_3 e = .wrongQualification ↔
      e.scope check_aaaf00b61ab1_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_aaaf00b61ab1_3.conduct = .yes ∧ e.qualification check_aaaf00b61ab1_3.aspect check_aaaf00b61ab1_3.conduct = .no) :=
  outcomes check_aaaf00b61ab1_3 e
example : tests check_aaaf00b61ab1_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第九条（节选）　国家机关工作人员、人大代表、政协委员、教育工作者、先进模范、社会公众人物等应当在移风易俗中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_bb92fda25d60_9 : Rule :=
  ⟨"国家机关工作人员、人大代表、政协委员、教育工作者、先进模范、社会公众人物等应当", .occasion, "在移风易俗中发挥表率作用"⟩
theorem rule_bb92fda25d60_9 (e : Evidence) :
    (review check_bb92fda25d60_9 e = .matched ↔
      e.scope check_bb92fda25d60_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_bb92fda25d60_9.conduct = .yes ∧ e.qualification check_bb92fda25d60_9.aspect check_bb92fda25d60_9.conduct = .yes) ∧
    (review check_bb92fda25d60_9 e = .wrongQualification ↔
      e.scope check_bb92fda25d60_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_bb92fda25d60_9.conduct = .yes ∧ e.qualification check_bb92fda25d60_9.aspect check_bb92fda25d60_9.conduct = .no) :=
  outcomes check_bb92fda25d60_9 e
example : tests check_bb92fda25d60_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
