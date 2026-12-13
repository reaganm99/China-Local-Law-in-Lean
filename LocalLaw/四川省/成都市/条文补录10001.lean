import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第十六条（节选）　管委会应当对三岔湖湖区船舶实行总量控制。
义务限定核对·所涉对象
-/
def check_fd93cda3a578_16 : Rule :=
  ⟨"管委会应当", .target, "对三岔湖湖区船舶实行总量控制"⟩
theorem rule_fd93cda3a578_16 (e : Evidence) :
    (review check_fd93cda3a578_16 e = .matched ↔
      e.scope check_fd93cda3a578_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_fd93cda3a578_16.conduct = .yes ∧ e.qualification check_fd93cda3a578_16.aspect check_fd93cda3a578_16.conduct = .yes) ∧
    (review check_fd93cda3a578_16 e = .wrongQualification ↔
      e.scope check_fd93cda3a578_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_fd93cda3a578_16.conduct = .yes ∧ e.qualification check_fd93cda3a578_16.aspect check_fd93cda3a578_16.conduct = .no) :=
  outcomes check_fd93cda3a578_16 e
example : tests check_fd93cda3a578_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第十条（节选）　深层地下空间应当作为远期开发资源加以保护，并预留开发利用条件。
义务限定核对·用途限定
-/
def check_0b453f2f8185_10 : Rule :=
  ⟨"深层地下空间应当", .purpose, "作为远期开发资源加以保护，并预留开发利用条件"⟩
theorem rule_0b453f2f8185_10 (e : Evidence) :
    (review check_0b453f2f8185_10 e = .matched ↔
      e.scope check_0b453f2f8185_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_0b453f2f8185_10.conduct = .yes ∧ e.qualification check_0b453f2f8185_10.aspect check_0b453f2f8185_10.conduct = .yes) ∧
    (review check_0b453f2f8185_10 e = .wrongQualification ↔
      e.scope check_0b453f2f8185_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_0b453f2f8185_10.conduct = .yes ∧ e.qualification check_0b453f2f8185_10.aspect check_0b453f2f8185_10.conduct = .no) :=
  outcomes check_0b453f2f8185_10 e
example : tests check_0b453f2f8185_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第十五条（节选）　市政工程设施养护和维修经费应当按照市政工程设施的数量以及养护和维修的定额等，逐年核定，统一安排，并依法纳入财政预算。
义务限定核对·依据或标准
-/
def check_9d62371b0773_15 : Rule :=
  ⟨"市政工程设施养护和维修经费应当", .basis, "按照市政工程设施的数量以及养护和维修的定额等，逐年核定，统一安排，并依法纳入财政预算"⟩
theorem rule_9d62371b0773_15 (e : Evidence) :
    (review check_9d62371b0773_15 e = .matched ↔
      e.scope check_9d62371b0773_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_9d62371b0773_15.conduct = .yes ∧ e.qualification check_9d62371b0773_15.aspect check_9d62371b0773_15.conduct = .yes) ∧
    (review check_9d62371b0773_15 e = .wrongQualification ↔
      e.scope check_9d62371b0773_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_9d62371b0773_15.conduct = .yes ∧ e.qualification check_9d62371b0773_15.aspect check_9d62371b0773_15.conduct = .no) :=
  outcomes check_9d62371b0773_15 e
example : tests check_9d62371b0773_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第十九条（节选）　社区治理应当在基层党组织领导下，构建自治为基础、法治为根本、德治为支撑的共建共治共享机制，注重发挥居民和社会力量作用，推动各类主体参与社区公共事务，实现政府治理与社会调节、居民自治的良性互动。
义务限定核对·时间地点或场合
-/
def check_67152250d4cb_19 : Rule :=
  ⟨"社区治理应当", .occasion, "在基层党组织领导下，构建自治为基础、法治为根本、德治为支撑的共建共治共享机制，注重发挥居民和社会力量作用，推动各类主体参与社区公共事务，实现政府治理与社会调节、居民自治的良性互动"⟩
theorem rule_67152250d4cb_19 (e : Evidence) :
    (review check_67152250d4cb_19 e = .matched ↔
      e.scope check_67152250d4cb_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_67152250d4cb_19.conduct = .yes ∧ e.qualification check_67152250d4cb_19.aspect check_67152250d4cb_19.conduct = .yes) ∧
    (review check_67152250d4cb_19 e = .wrongQualification ↔
      e.scope check_67152250d4cb_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_67152250d4cb_19.conduct = .yes ∧ e.qualification check_67152250d4cb_19.aspect check_67152250d4cb_19.conduct = .no) :=
  outcomes check_67152250d4cb_19 e
example : tests check_67152250d4cb_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第二十八条（节选）　公园城市形态塑造应当坚持景观化、景区化、可进入、可参与的理念，以绿色空间为底色、功能组团为单元、绿道体系为脉络、山水田园为景观、历史人文为特质、公园街区为场景，呈现新型城市空间形态。
义务限定核对·原则要求
-/
def check_959632bbfd68_28 : Rule :=
  ⟨"公园城市形态塑造应当", .principle, "坚持景观化、景区化、可进入、可参与的理念，以绿色空间为底色、功能组团为单元、绿道体系为脉络、山水田园为景观、历史人文为特质、公园街区为场景，呈现新型城市空间形态"⟩
theorem rule_959632bbfd68_28 (e : Evidence) :
    (review check_959632bbfd68_28 e = .matched ↔
      e.scope check_959632bbfd68_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_959632bbfd68_28.conduct = .yes ∧ e.qualification check_959632bbfd68_28.aspect check_959632bbfd68_28.conduct = .yes) ∧
    (review check_959632bbfd68_28 e = .wrongQualification ↔
      e.scope check_959632bbfd68_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_959632bbfd68_28.conduct = .yes ∧ e.qualification check_959632bbfd68_28.aspect check_959632bbfd68_28.conduct = .no) :=
  outcomes check_959632bbfd68_28 e
example : tests check_959632bbfd68_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
