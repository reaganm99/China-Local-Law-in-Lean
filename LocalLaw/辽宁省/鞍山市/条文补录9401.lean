import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第五条（节选）　严格执行请示报告制度，立法工作中的重大事项，按照党领导立法工作的有关规定及时请示报告。
按明文援引核对办理
-/
def check_f9df89fcc933_5 : Rule :=
  ⟨"严格执行请示报告制度，立法工作中的重大事项，", "按照", "党领导立法工作的有关规定", "及时请示报告", .direct⟩
theorem rule_f9df89fcc933_5 (e : Evidence) :
    review check_f9df89fcc933_5 e = success check_f9df89fcc933_5.mode ↔
    e.scope check_f9df89fcc933_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f9df89fcc933_5.authority = .yes ∧ e.version check_f9df89fcc933_5.authority = .yes ∧
    route check_f9df89fcc933_5 e = .yes ∧ e.performed check_f9df89fcc933_5.act = .yes ∧
    e.conformity check_f9df89fcc933_5.authority check_f9df89fcc933_5.act = .yes :=
  success_iff check_f9df89fcc933_5 e
example : tests check_f9df89fcc933_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第二十三条（节选）　省人民政府确定的镇人民政府按照《城乡规划法》和《省实施办法》的规定，负责核发镇规划区内的建设工程规划许可证和施工放线验线管理。
按明文援引核对办理
-/
def check_57c46b0142f8_23 : Rule :=
  ⟨"省人民政府确定的镇人民政府", "按照", "《城乡规划法》和《省实施办法》的规定", "负责核发镇规划区内的建设工程规划许可证和施工放线验线管理", .direct⟩
theorem rule_57c46b0142f8_23 (e : Evidence) :
    review check_57c46b0142f8_23 e = success check_57c46b0142f8_23.mode ↔
    e.scope check_57c46b0142f8_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_57c46b0142f8_23.authority = .yes ∧ e.version check_57c46b0142f8_23.authority = .yes ∧
    route check_57c46b0142f8_23 e = .yes ∧ e.performed check_57c46b0142f8_23.act = .yes ∧
    e.conformity check_57c46b0142f8_23.authority check_57c46b0142f8_23.act = .yes :=
  success_iff check_57c46b0142f8_23 e
example : tests check_57c46b0142f8_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第二十条（节选）　在城市公共供水管网覆盖范围内，严格控制开采地下水，确需开采的，由市水行政主管部门依照有关法律法规的规定提出审批意见，报市人民政府决定。
按明文援引核对办理
-/
def check_28f13bc2917b_20 : Rule :=
  ⟨"在城市公共供水管网覆盖范围内，严格控制开采地下水，确需开采的，由市水行政主管部门", "依照", "有关法律法规的规定", "提出审批意见，报市人民政府决定", .direct⟩
theorem rule_28f13bc2917b_20 (e : Evidence) :
    review check_28f13bc2917b_20 e = success check_28f13bc2917b_20.mode ↔
    e.scope check_28f13bc2917b_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_28f13bc2917b_20.authority = .yes ∧ e.version check_28f13bc2917b_20.authority = .yes ∧
    route check_28f13bc2917b_20 e = .yes ∧ e.performed check_28f13bc2917b_20.act = .yes ∧
    e.conformity check_28f13bc2917b_20.authority check_28f13bc2917b_20.act = .yes :=
  success_iff check_28f13bc2917b_20 e
example : tests check_28f13bc2917b_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
