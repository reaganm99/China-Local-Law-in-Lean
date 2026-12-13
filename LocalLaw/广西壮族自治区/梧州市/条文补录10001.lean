import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第十七条（节选）　行道树应当按照有关技术规范种植，符合行车视线、行车净空、道路照明和行人通行的要求。
义务限定核对·依据或标准
-/
def check_2f3a3e84ee96_17 : Rule :=
  ⟨"行道树应当", .basis, "按照有关技术规范种植，符合行车视线、行车净空、道路照明和行人通行的要求"⟩
theorem rule_2f3a3e84ee96_17 (e : Evidence) :
    (review check_2f3a3e84ee96_17 e = .matched ↔
      e.scope check_2f3a3e84ee96_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_2f3a3e84ee96_17.conduct = .yes ∧ e.qualification check_2f3a3e84ee96_17.aspect check_2f3a3e84ee96_17.conduct = .yes) ∧
    (review check_2f3a3e84ee96_17 e = .wrongQualification ↔
      e.scope check_2f3a3e84ee96_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_2f3a3e84ee96_17.conduct = .yes ∧ e.qualification check_2f3a3e84ee96_17.aspect check_2f3a3e84ee96_17.conduct = .no) :=
  outcomes check_2f3a3e84ee96_17 e
example : tests check_2f3a3e84ee96_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第十六条（节选）　公共停车场和大型居住区的停车场应当在出入方便的位置设置无障碍停车位和明显标志，配备必要的无障碍设施。
义务限定核对·时间地点或场合
-/
def check_7425016024ba_16 : Rule :=
  ⟨"公共停车场和大型居住区的停车场应当", .occasion, "在出入方便的位置设置无障碍停车位和明显标志，配备必要的无障碍设施"⟩
theorem rule_7425016024ba_16 (e : Evidence) :
    (review check_7425016024ba_16 e = .matched ↔
      e.scope check_7425016024ba_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_7425016024ba_16.conduct = .yes ∧ e.qualification check_7425016024ba_16.aspect check_7425016024ba_16.conduct = .yes) ∧
    (review check_7425016024ba_16 e = .wrongQualification ↔
      e.scope check_7425016024ba_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_7425016024ba_16.conduct = .yes ∧ e.qualification check_7425016024ba_16.aspect check_7425016024ba_16.conduct = .no) :=
  outcomes check_7425016024ba_16 e
example : tests check_7425016024ba_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第三条（节选）　重点管理区范围应当根据城市发展适时调整。
义务限定核对·依据或标准
-/
def check_de6a1a24cc7b_3 : Rule :=
  ⟨"重点管理区范围应当", .basis, "根据城市发展适时调整"⟩
theorem rule_de6a1a24cc7b_3 (e : Evidence) :
    (review check_de6a1a24cc7b_3 e = .matched ↔
      e.scope check_de6a1a24cc7b_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_de6a1a24cc7b_3.conduct = .yes ∧ e.qualification check_de6a1a24cc7b_3.aspect check_de6a1a24cc7b_3.conduct = .yes) ∧
    (review check_de6a1a24cc7b_3 e = .wrongQualification ↔
      e.scope check_de6a1a24cc7b_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_de6a1a24cc7b_3.conduct = .yes ∧ e.qualification check_de6a1a24cc7b_3.aspect check_de6a1a24cc7b_3.conduct = .no) :=
  outcomes check_de6a1a24cc7b_3 e
example : tests check_de6a1a24cc7b_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第五条（节选）　国家机关及其工作人员、教育工作者、社会公众人物应当在文明城市建设推进工作中发挥示范带头作用。
义务限定核对·时间地点或场合
-/
def check_1e87e22ea954_5 : Rule :=
  ⟨"国家机关及其工作人员、教育工作者、社会公众人物应当", .occasion, "在文明城市建设推进工作中发挥示范带头作用"⟩
theorem rule_1e87e22ea954_5 (e : Evidence) :
    (review check_1e87e22ea954_5 e = .matched ↔
      e.scope check_1e87e22ea954_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_1e87e22ea954_5.conduct = .yes ∧ e.qualification check_1e87e22ea954_5.aspect check_1e87e22ea954_5.conduct = .yes) ∧
    (review check_1e87e22ea954_5 e = .wrongQualification ↔
      e.scope check_1e87e22ea954_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_1e87e22ea954_5.conduct = .yes ∧ e.qualification check_1e87e22ea954_5.aspect check_1e87e22ea954_5.conduct = .no) :=
  outcomes check_1e87e22ea954_5 e
example : tests check_1e87e22ea954_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
