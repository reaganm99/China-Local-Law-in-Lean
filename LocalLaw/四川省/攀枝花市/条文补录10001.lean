import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第二十一条（节选）　运行使用垃圾收集、转运和道路清扫、冲洗、洒水等城市公共服务设施设备，管理者或者使用者应当采取有效措施，防止、减轻噪声污染。
义务限定核对·行为方式
-/
def check_c131f019448e_21 : Rule :=
  ⟨"运行使用垃圾收集、转运和道路清扫、冲洗、洒水等城市公共服务设施设备，管理者或者使用者应当", .means, "采取有效措施，防止、减轻噪声污染"⟩
theorem rule_c131f019448e_21 (e : Evidence) :
    (review check_c131f019448e_21 e = .matched ↔
      e.scope check_c131f019448e_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_c131f019448e_21.conduct = .yes ∧ e.qualification check_c131f019448e_21.aspect check_c131f019448e_21.conduct = .yes) ∧
    (review check_c131f019448e_21 e = .wrongQualification ↔
      e.scope check_c131f019448e_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_c131f019448e_21.conduct = .yes ∧ e.qualification check_c131f019448e_21.aspect check_c131f019448e_21.conduct = .no) :=
  outcomes check_c131f019448e_21 e
example : tests check_c131f019448e_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第十六条（节选）　架空线缆和杆架应当按照规划逐步改造入地埋设或者采取隐蔽措施。
义务限定核对·依据或标准
-/
def check_f6dbdcda5567_16 : Rule :=
  ⟨"架空线缆和杆架应当", .basis, "按照规划逐步改造入地埋设或者采取隐蔽措施"⟩
theorem rule_f6dbdcda5567_16 (e : Evidence) :
    (review check_f6dbdcda5567_16 e = .matched ↔
      e.scope check_f6dbdcda5567_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_f6dbdcda5567_16.conduct = .yes ∧ e.qualification check_f6dbdcda5567_16.aspect check_f6dbdcda5567_16.conduct = .yes) ∧
    (review check_f6dbdcda5567_16 e = .wrongQualification ↔
      e.scope check_f6dbdcda5567_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_f6dbdcda5567_16.conduct = .yes ∧ e.qualification check_f6dbdcda5567_16.aspect check_f6dbdcda5567_16.conduct = .no) :=
  outcomes check_f6dbdcda5567_16 e
example : tests check_f6dbdcda5567_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第二十一条（节选）　城市绿地养护应当按照国家、省和市绿化养护技术规范和标准进行。
义务限定核对·依据或标准
-/
def check_7d6264079e64_21 : Rule :=
  ⟨"城市绿地养护应当", .basis, "按照国家、省和市绿化养护技术规范和标准进行"⟩
theorem rule_7d6264079e64_21 (e : Evidence) :
    (review check_7d6264079e64_21 e = .matched ↔
      e.scope check_7d6264079e64_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_7d6264079e64_21.conduct = .yes ∧ e.qualification check_7d6264079e64_21.aspect check_7d6264079e64_21.conduct = .yes) ∧
    (review check_7d6264079e64_21 e = .wrongQualification ↔
      e.scope check_7d6264079e64_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_7d6264079e64_21.conduct = .yes ∧ e.qualification check_7d6264079e64_21.aspect check_7d6264079e64_21.conduct = .no) :=
  outcomes check_7d6264079e64_21 e
example : tests check_7d6264079e64_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第十九条（节选）　河道采砂应当依法取得安宁河流域县级以上地方人民政府水行政主管部门的许可。
义务限定核对·依据或标准
-/
def check_bfeb50896226_19 : Rule :=
  ⟨"河道采砂应当", .basis, "依法取得安宁河流域县级以上地方人民政府水行政主管部门的许可"⟩
theorem rule_bfeb50896226_19 (e : Evidence) :
    (review check_bfeb50896226_19 e = .matched ↔
      e.scope check_bfeb50896226_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_bfeb50896226_19.conduct = .yes ∧ e.qualification check_bfeb50896226_19.aspect check_bfeb50896226_19.conduct = .yes) ∧
    (review check_bfeb50896226_19 e = .wrongQualification ↔
      e.scope check_bfeb50896226_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_bfeb50896226_19.conduct = .yes ∧ e.qualification check_bfeb50896226_19.aspect check_bfeb50896226_19.conduct = .no) :=
  outcomes check_bfeb50896226_19 e
example : tests check_bfeb50896226_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
