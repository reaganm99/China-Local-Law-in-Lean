import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第十八条（节选）　学校校舍建设和设备配置应当坚持勤俭办学的原则，体现资源节约、环境友好的要求。
义务限定核对·原则要求
-/
def check_823bd5d3c5d8_18 : Rule :=
  ⟨"学校校舍建设和设备配置应当", .principle, "坚持勤俭办学的原则，体现资源节约、环境友好的要求"⟩
theorem rule_823bd5d3c5d8_18 (e : Evidence) :
    (review check_823bd5d3c5d8_18 e = .matched ↔
      e.scope check_823bd5d3c5d8_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_823bd5d3c5d8_18.conduct = .yes ∧ e.qualification check_823bd5d3c5d8_18.aspect check_823bd5d3c5d8_18.conduct = .yes) ∧
    (review check_823bd5d3c5d8_18 e = .wrongQualification ↔
      e.scope check_823bd5d3c5d8_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_823bd5d3c5d8_18.conduct = .yes ∧ e.qualification check_823bd5d3c5d8_18.aspect check_823bd5d3c5d8_18.conduct = .no) :=
  outcomes check_823bd5d3c5d8_18 e
example : tests check_823bd5d3c5d8_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第十一条（节选）　市、县级市、区人民政府及其有关部门和见义勇为基金会应当对为见义勇为工作做出突出贡献的单位和个人给予表扬激励。
义务限定核对·所涉对象
-/
def check_58f8394d5e5b_11 : Rule :=
  ⟨"市、县级市、区人民政府及其有关部门和见义勇为基金会应当", .target, "对为见义勇为工作做出突出贡献的单位和个人给予表扬激励"⟩
theorem rule_58f8394d5e5b_11 (e : Evidence) :
    (review check_58f8394d5e5b_11 e = .matched ↔
      e.scope check_58f8394d5e5b_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_58f8394d5e5b_11.conduct = .yes ∧ e.qualification check_58f8394d5e5b_11.aspect check_58f8394d5e5b_11.conduct = .yes) ∧
    (review check_58f8394d5e5b_11 e = .wrongQualification ↔
      e.scope check_58f8394d5e5b_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_58f8394d5e5b_11.conduct = .yes ∧ e.qualification check_58f8394d5e5b_11.aspect check_58f8394d5e5b_11.conduct = .no) :=
  outcomes check_58f8394d5e5b_11 e
example : tests check_58f8394d5e5b_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第三十三条（节选）　有害垃圾、厨余垃圾和其他垃圾应当由依法取得相应许可的单位进行处理。
义务限定核对·实施方
-/
def check_9e42d22ba14c_33 : Rule :=
  ⟨"有害垃圾、厨余垃圾和其他垃圾应当", .executor, "由依法取得相应许可的单位进行处理"⟩
theorem rule_9e42d22ba14c_33 (e : Evidence) :
    (review check_9e42d22ba14c_33 e = .matched ↔
      e.scope check_9e42d22ba14c_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_9e42d22ba14c_33.conduct = .yes ∧ e.qualification check_9e42d22ba14c_33.aspect check_9e42d22ba14c_33.conduct = .yes) ∧
    (review check_9e42d22ba14c_33 e = .wrongQualification ↔
      e.scope check_9e42d22ba14c_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_9e42d22ba14c_33.conduct = .yes ∧ e.qualification check_9e42d22ba14c_33.aspect check_9e42d22ba14c_33.conduct = .no) :=
  outcomes check_9e42d22ba14c_33 e
example : tests check_9e42d22ba14c_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第十九条（节选）　蔬菜基地生产的蔬菜应当由生产经营者自行或者委托有资质的检测机构进行质量安全检测。
义务限定核对·实施方
-/
def check_94962c93f18d_19 : Rule :=
  ⟨"蔬菜基地生产的蔬菜应当", .executor, "由生产经营者自行或者委托有资质的检测机构进行质量安全检测"⟩
theorem rule_94962c93f18d_19 (e : Evidence) :
    (review check_94962c93f18d_19 e = .matched ↔
      e.scope check_94962c93f18d_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_94962c93f18d_19.conduct = .yes ∧ e.qualification check_94962c93f18d_19.aspect check_94962c93f18d_19.conduct = .yes) ∧
    (review check_94962c93f18d_19 e = .wrongQualification ↔
      e.scope check_94962c93f18d_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_94962c93f18d_19.conduct = .yes ∧ e.qualification check_94962c93f18d_19.aspect check_94962c93f18d_19.conduct = .no) :=
  outcomes check_94962c93f18d_19 e
example : tests check_94962c93f18d_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
