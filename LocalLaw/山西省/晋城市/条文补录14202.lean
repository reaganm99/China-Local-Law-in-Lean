import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第二十一条（节选）　全民健身场地设施管理维护责任单位按照下列规定确定：（一）政府投资建设的公共体育场地设施，由体育行政主管部门、其他有关部门或者由其确定的单位负责；（二）社会力量举办的体育场地设施，由产权人或者由其确定的单位负责；（三）利用体育彩票公益金等资助建设的全民健身场地设施，由受资助单位负责；（四）居民住宅区配套建设的体育场地设施，按照土地使用权出让合同等约定或者物业管理法律、法规确定；（五）学校的体育场地设施，由学校或者由其确定的单位负责；（六）国家机关、社会团体、企事业单位内部的体育场地设施，由产权人或者由受其委托的管理人负责；（七）村集体出资建设的体育场地设施，由村民委员会负责。
按项核对办理规定
-/
def check_3d0e9796345c_21 : Rule :=
  ⟨"全民健身场地设施管理维护责任单位按照下列规定确定：", .standard, ["政府投资建设的公共体育场地设施，由体育行政主管部门、其他有关部门或者由其确定的单位负责", "社会力量举办的体育场地设施，由产权人或者由其确定的单位负责", "利用体育彩票公益金等资助建设的全民健身场地设施，由受资助单位负责", "居民住宅区配套建设的体育场地设施，按照土地使用权出让合同等约定或者物业管理法律、法规确定", "学校的体育场地设施，由学校或者由其确定的单位负责", "国家机关、社会团体、企事业单位内部的体育场地设施，由产权人或者由受其委托的管理人负责", "村集体出资建设的体育场地设施，由村民委员会负责"]⟩
theorem rule_3d0e9796345c_21 (i : Nat) (e : Evidence) :
    review check_3d0e9796345c_21 i e = positive check_3d0e9796345c_21.mode ↔
    e.scope check_3d0e9796345c_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d0e9796345c_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3d0e9796345c_21 i e
example : tests check_3d0e9796345c_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
