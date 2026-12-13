import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第十七条（节选）　全民健身场地设施管理维护责任单位按照以下规定确定：（一）政府投资建设的公共体育场地设施，由接收的社区居民委员会、村民委员会、公园（广场）管理机构、机关、企业事业单位等负责；（二）利用体育彩票公益金等资助建设的体育场地设施，由接收单位负责；（三）社会力量投资建设的体育场地设施，由产权人或者其确定的单位负责；（四）捐赠人捐赠兴建的体育场地设施，由捐赠协议约定的单位负责；（五）居民住宅区体育场地设施，按照合同约定或者物业管理法律法规确定；（六）学校体育场地设施，由学校或者其确定的单位负责；（七）国家机关、企业事业单位、其他组织向公众开放的体育场地设施，由产权人或者其确定的单位负责。
按项核对办理规定
-/
def check_0bd4a23a317b_17 : Rule :=
  ⟨"全民健身场地设施管理维护责任单位按照以下规定确定：", .standard, ["政府投资建设的公共体育场地设施，由接收的社区居民委员会、村民委员会、公园（广场）管理机构、机关、企业事业单位等负责", "利用体育彩票公益金等资助建设的体育场地设施，由接收单位负责", "社会力量投资建设的体育场地设施，由产权人或者其确定的单位负责", "捐赠人捐赠兴建的体育场地设施，由捐赠协议约定的单位负责", "居民住宅区体育场地设施，按照合同约定或者物业管理法律法规确定", "学校体育场地设施，由学校或者其确定的单位负责", "国家机关、企业事业单位、其他组织向公众开放的体育场地设施，由产权人或者其确定的单位负责"]⟩
theorem rule_0bd4a23a317b_17 (i : Nat) (e : Evidence) :
    review check_0bd4a23a317b_17 i e = positive check_0bd4a23a317b_17.mode ↔
    e.scope check_0bd4a23a317b_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0bd4a23a317b_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0bd4a23a317b_17 i e
example : tests check_0bd4a23a317b_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
