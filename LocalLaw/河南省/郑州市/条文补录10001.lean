import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第二十六条（节选）　公有房屋交易应当按照有关规定到房产管理部门办理过户手续，到不动产登记部门办理登记手续。
义务限定核对·依据或标准
-/
def check_412aa4014a8c_26 : Rule :=
  ⟨"公有房屋交易应当", .basis, "按照有关规定到房产管理部门办理过户手续，到不动产登记部门办理登记手续"⟩
theorem rule_412aa4014a8c_26 (e : Evidence) :
    (review check_412aa4014a8c_26 e = .matched ↔
      e.scope check_412aa4014a8c_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_412aa4014a8c_26.conduct = .yes ∧ e.qualification check_412aa4014a8c_26.aspect check_412aa4014a8c_26.conduct = .yes) ∧
    (review check_412aa4014a8c_26 e = .wrongQualification ↔
      e.scope check_412aa4014a8c_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_412aa4014a8c_26.conduct = .yes ∧ e.qualification check_412aa4014a8c_26.aspect check_412aa4014a8c_26.conduct = .no) :=
  outcomes check_412aa4014a8c_26 e
example : tests check_412aa4014a8c_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第二十三条（节选）　户外广告设施拆除后，原审批机关应当依法注销户外广告设置许可证。
义务限定核对·依据或标准
-/
def check_f317c6cba3f7_23 : Rule :=
  ⟨"户外广告设施拆除后，原审批机关应当", .basis, "依法注销户外广告设置许可证"⟩
theorem rule_f317c6cba3f7_23 (e : Evidence) :
    (review check_f317c6cba3f7_23 e = .matched ↔
      e.scope check_f317c6cba3f7_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_f317c6cba3f7_23.conduct = .yes ∧ e.qualification check_f317c6cba3f7_23.aspect check_f317c6cba3f7_23.conduct = .yes) ∧
    (review check_f317c6cba3f7_23 e = .wrongQualification ↔
      e.scope check_f317c6cba3f7_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_f317c6cba3f7_23.conduct = .yes ∧ e.qualification check_f317c6cba3f7_23.aspect check_f317c6cba3f7_23.conduct = .no) :=
  outcomes check_f317c6cba3f7_23 e
example : tests check_f317c6cba3f7_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第二十八条（节选）　科学技术普及专项经费应当用于普及科技知识、科学思想和科学方法的活动。
义务限定核对·用途限定
-/
def check_f1bcee1d83e9_28 : Rule :=
  ⟨"科学技术普及专项经费应当", .purpose, "用于普及科技知识、科学思想和科学方法的活动"⟩
theorem rule_f1bcee1d83e9_28 (e : Evidence) :
    (review check_f1bcee1d83e9_28 e = .matched ↔
      e.scope check_f1bcee1d83e9_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_f1bcee1d83e9_28.conduct = .yes ∧ e.qualification check_f1bcee1d83e9_28.aspect check_f1bcee1d83e9_28.conduct = .yes) ∧
    (review check_f1bcee1d83e9_28 e = .wrongQualification ↔
      e.scope check_f1bcee1d83e9_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_f1bcee1d83e9_28.conduct = .yes ∧ e.qualification check_f1bcee1d83e9_28.aspect check_f1bcee1d83e9_28.conduct = .no) :=
  outcomes check_f1bcee1d83e9_28 e
example : tests check_f1bcee1d83e9_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第二十六条（节选）　科技馆等专业科普场所和负有科普义务的场所，在节假日期间应当向青少年减费或免费开放。
义务限定核对·接收方
-/
def check_0ed205d25778_26 : Rule :=
  ⟨"科技馆等专业科普场所和负有科普义务的场所，在节假日期间应当", .recipient, "向青少年减费或免费开放"⟩
theorem rule_0ed205d25778_26 (e : Evidence) :
    (review check_0ed205d25778_26 e = .matched ↔
      e.scope check_0ed205d25778_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ed205d25778_26.conduct = .yes ∧ e.qualification check_0ed205d25778_26.aspect check_0ed205d25778_26.conduct = .yes) ∧
    (review check_0ed205d25778_26 e = .wrongQualification ↔
      e.scope check_0ed205d25778_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ed205d25778_26.conduct = .yes ∧ e.qualification check_0ed205d25778_26.aspect check_0ed205d25778_26.conduct = .no) :=
  outcomes check_0ed205d25778_26 e
example : tests check_0ed205d25778_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
