import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第十八条（节选）　本市倡导下列文明行为：（一）爱岗敬业、诚实守信，遵守文明规范；（二）尊师重教、崇智尚学，培育教育新风；（三）尊老爱幼、互敬互爱，弘扬家庭美德；（四）邻里团结、互帮互助，构建和谐邻里；（五）简约适度、绿色低碳，合理利用资源；（六）保护环境、关爱自然，促进人与自然和谐共生；（七）崇尚节俭、移风易俗，文明操办婚丧喜庆事宜；（八）友善交流、礼貌用语，在公共场合使用普通话；（九）国家倡导的其他文明行为。
按项核对政策支持
-/
def check_c5c7a528b6c9_18 : Rule :=
  ⟨"本市倡导下列文明行为：", .support, ["爱岗敬业、诚实守信，遵守文明规范", "尊师重教、崇智尚学，培育教育新风", "尊老爱幼、互敬互爱，弘扬家庭美德", "邻里团结、互帮互助，构建和谐邻里", "简约适度、绿色低碳，合理利用资源", "保护环境、关爱自然，促进人与自然和谐共生", "崇尚节俭、移风易俗，文明操办婚丧喜庆事宜", "友善交流、礼貌用语，在公共场合使用普通话", "国家倡导的其他文明行为"]⟩
theorem rule_c5c7a528b6c9_18 (i : Nat) (e : Evidence) :
    review check_c5c7a528b6c9_18 i e = positive check_c5c7a528b6c9_18.mode ↔
    e.scope check_c5c7a528b6c9_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c5c7a528b6c9_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c5c7a528b6c9_18 i e
example : tests check_c5c7a528b6c9_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第二十五条（节选）　海绵城市设施的运营维护责任主体应当按照下列方式确定：（一）政府投资建设的海绵城市设施，建设项目的管理单位负责运营维护；（二）社会资本投资建设的海绵城市设施，所有权人负责运营维护；（三）通过政府和社会资本合作、特许经营等模式建设的海绵城市设施，按照合同约定进行运营维护；（四）运营维护责任主体不明确的，由所在地县（市、区）人民政府确定。
按项核对办理要求
-/
def check_1dc2b558c1ff_25 : Rule :=
  ⟨"海绵城市设施的运营维护责任主体应当按照下列方式确定：", .duty, ["政府投资建设的海绵城市设施，建设项目的管理单位负责运营维护", "社会资本投资建设的海绵城市设施，所有权人负责运营维护", "通过政府和社会资本合作、特许经营等模式建设的海绵城市设施，按照合同约定进行运营维护", "运营维护责任主体不明确的，由所在地县（市、区）人民政府确定"]⟩
theorem rule_1dc2b558c1ff_25 (i : Nat) (e : Evidence) :
    review check_1dc2b558c1ff_25 i e = positive check_1dc2b558c1ff_25.mode ↔
    e.scope check_1dc2b558c1ff_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1dc2b558c1ff_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1dc2b558c1ff_25 i e
example : tests check_1dc2b558c1ff_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
