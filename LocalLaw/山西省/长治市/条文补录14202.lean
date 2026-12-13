import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第十四条（节选）　新建、改建、扩建建设工程项目应当按照下列规定配套建设海绵城市设施：（一）大型新建、改建、扩建公共建筑及工业企业应当配套建设再生水回用设施，实行再生水回用；（二）建筑与住宅小区应当按照低影响开发要求规划建设雨水系统，提高对雨水的积存和滞蓄能力；（三）道路、广场和停车场通过低影响开发设施改变雨水快排、直排方式，增强绿色空间对雨水的消纳功能；（四）公园和绿地应当采取低影响开发措施，消纳自身雨水，并为滞蓄周边区域雨水提供空间；（五）城市排水防涝实施雨污分流，科学布局雨水调蓄利用设施，因地制宜建设行泄通道，提高内涝防治水平；（六）城市坑塘、河湖、湿地等水体优先采用蓝绿技术措施，统筹灰色设施，合理有序开展水系连通，增强水体流动性，提高雨洪径流的调蓄调配能力；（七）公共服务设施减少硬质铺装面积，应当配套建设雨水收集利用设施；（八）工矿企业和工业厂区应当建设雨水收集、净化、蓄存和利用设施。
按项核对办理要求
-/
def check_f0ec535b201b_14 : Rule :=
  ⟨"新建、改建、扩建建设工程项目应当按照下列规定配套建设海绵城市设施：", .duty, ["大型新建、改建、扩建公共建筑及工业企业应当配套建设再生水回用设施，实行再生水回用", "建筑与住宅小区应当按照低影响开发要求规划建设雨水系统，提高对雨水的积存和滞蓄能力", "道路、广场和停车场通过低影响开发设施改变雨水快排、直排方式，增强绿色空间对雨水的消纳功能", "公园和绿地应当采取低影响开发措施，消纳自身雨水，并为滞蓄周边区域雨水提供空间", "城市排水防涝实施雨污分流，科学布局雨水调蓄利用设施，因地制宜建设行泄通道，提高内涝防治水平", "城市坑塘、河湖、湿地等水体优先采用蓝绿技术措施，统筹灰色设施，合理有序开展水系连通，增强水体流动性，提高雨洪径流的调蓄调配能力", "公共服务设施减少硬质铺装面积，应当配套建设雨水收集利用设施", "工矿企业和工业厂区应当建设雨水收集、净化、蓄存和利用设施"]⟩
theorem rule_f0ec535b201b_14 (i : Nat) (e : Evidence) :
    review check_f0ec535b201b_14 i e = positive check_f0ec535b201b_14.mode ↔
    e.scope check_f0ec535b201b_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0ec535b201b_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0ec535b201b_14 i e
example : tests check_f0ec535b201b_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
