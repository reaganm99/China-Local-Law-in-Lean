import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第五十六条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并安装卫星定位系统，按照规定的时间、区域和线路行驶。
义务限定核对·行为方式
-/
def check_01c5111672d9_56 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当", .means, "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并安装卫星定位系统，按照规定的时间、区域和线路行驶"⟩
theorem rule_01c5111672d9_56 (e : Evidence) :
    (review check_01c5111672d9_56 e = .matched ↔
      e.scope check_01c5111672d9_56.context = .yes ∧ e.linked = .yes ∧
      e.action check_01c5111672d9_56.conduct = .yes ∧ e.qualification check_01c5111672d9_56.aspect check_01c5111672d9_56.conduct = .yes) ∧
    (review check_01c5111672d9_56 e = .wrongQualification ↔
      e.scope check_01c5111672d9_56.context = .yes ∧ e.linked = .yes ∧
      e.action check_01c5111672d9_56.conduct = .yes ∧ e.qualification check_01c5111672d9_56.aspect check_01c5111672d9_56.conduct = .no) :=
  outcomes check_01c5111672d9_56 e
example : tests check_01c5111672d9_56 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第六条（节选）　统计机构和统计人员应当依法履行职责，如实搜集、报送统计资料，准确、及时完成统计工作任务。
义务限定核对·依据或标准
-/
def check_842985b7e795_6 : Rule :=
  ⟨"统计机构和统计人员应当", .basis, "依法履行职责，如实搜集、报送统计资料，准确、及时完成统计工作任务"⟩
theorem rule_842985b7e795_6 (e : Evidence) :
    (review check_842985b7e795_6 e = .matched ↔
      e.scope check_842985b7e795_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_842985b7e795_6.conduct = .yes ∧ e.qualification check_842985b7e795_6.aspect check_842985b7e795_6.conduct = .yes) ∧
    (review check_842985b7e795_6 e = .wrongQualification ↔
      e.scope check_842985b7e795_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_842985b7e795_6.conduct = .yes ∧ e.qualification check_842985b7e795_6.aspect check_842985b7e795_6.conduct = .no) :=
  outcomes check_842985b7e795_6 e
example : tests check_842985b7e795_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
