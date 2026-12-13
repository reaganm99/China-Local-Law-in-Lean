import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第四条（节选）　代表可以就下列事项提出议案：（一）保证宪法、法律、行政法规、地方性法规和全国、省人民代表大会及其常务委员会决议、决定在本市范围内遵守和执行的事项；（二）制定、修改、废止市地方性法规的事项；（三）应当由市人民代表大会作出决议、决定的重大事项；（四）市人民代表大会对市人民代表大会常务委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院工作实施监督的事项；（五）宪法、法律规定的属于市人民代表大会职权范围内的其他事项。
按项核对可选方式
-/
def check_c2046ba81427_4 : Rule :=
  ⟨"代表可以就下列事项提出议案：", .option, ["保证宪法、法律、行政法规、地方性法规和全国、省人民代表大会及其常务委员会决议、决定在本市范围内遵守和执行的事项", "制定、修改、废止市地方性法规的事项", "应当由市人民代表大会作出决议、决定的重大事项", "市人民代表大会对市人民代表大会常务委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院工作实施监督的事项", "宪法、法律规定的属于市人民代表大会职权范围内的其他事项"]⟩
theorem rule_c2046ba81427_4 (i : Nat) (e : Evidence) :
    review check_c2046ba81427_4 i e = positive check_c2046ba81427_4.mode ↔
    e.scope check_c2046ba81427_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c2046ba81427_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c2046ba81427_4 i e
example : tests check_c2046ba81427_4 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第十七条（节选）　审议或者研究意见可以提出下列处理建议：（一）将代表议案列入下次市人民代表大会会议议程；（二）将代表议案涉及事项列入市人民代表大会常务委员会的会议议程或者相关工作规划、计划，或者作为常务委员会工作参考；（三）将代表议案涉及事项交有关机关、组织办理或者作为工作参考。
按项核对可选方式
-/
def check_c2046ba81427_17 : Rule :=
  ⟨"审议或者研究意见可以提出下列处理建议：", .option, ["将代表议案列入下次市人民代表大会会议议程", "将代表议案涉及事项列入市人民代表大会常务委员会的会议议程或者相关工作规划、计划，或者作为常务委员会工作参考", "将代表议案涉及事项交有关机关、组织办理或者作为工作参考"]⟩
theorem rule_c2046ba81427_17 (i : Nat) (e : Evidence) :
    review check_c2046ba81427_17 i e = positive check_c2046ba81427_17.mode ↔
    e.scope check_c2046ba81427_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c2046ba81427_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c2046ba81427_17 i e
example : tests check_c2046ba81427_17 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第六条（节选）　市人民代表大会在立法权限内对下列事项制定地方性法规：（一）本市特别重大事项；（二）市人民代表大会及其常务委员会立法制度；（三）市人民代表大会议事规则；（四）市人民代表大会、常务委员会和专门委员会具体职责；（五）法律规定由市人民代表大会制定地方性法规的；（六）市人民代表大会认为应当由其制定地方性法规的。
按项核对地方立法事项
-/
def check_87603b381bc0_6 : Rule :=
  ⟨"市人民代表大会在立法权限内对下列事项制定地方性法规：", .legislation, ["本市特别重大事项", "市人民代表大会及其常务委员会立法制度", "市人民代表大会议事规则", "市人民代表大会、常务委员会和专门委员会具体职责", "法律规定由市人民代表大会制定地方性法规的", "市人民代表大会认为应当由其制定地方性法规的"]⟩
theorem rule_87603b381bc0_6 (i : Nat) (e : Evidence) :
    review check_87603b381bc0_6 i e = positive check_87603b381bc0_6.mode ↔
    e.scope check_87603b381bc0_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_87603b381bc0_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_87603b381bc0_6 i e
example : tests check_87603b381bc0_6 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第二十九条（节选）　风景区内下列活动，应当经风景区管理机构审核后，依照有关法律、法规的规定报主管部门批准：（一）设置户外广告设施；（二）举办游乐、户外演出、影视拍摄等大型群众性活动；（三）改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_a3db6795d574_29 : Rule :=
  ⟨"风景区内下列活动，应当经风景区管理机构审核后，依照有关法律、法规的规定报主管部门批准：", .duty, ["设置户外广告设施", "举办游乐、户外演出、影视拍摄等大型群众性活动", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_a3db6795d574_29 (i : Nat) (e : Evidence) :
    review check_a3db6795d574_29 i e = positive check_a3db6795d574_29.mode ↔
    e.scope check_a3db6795d574_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3db6795d574_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a3db6795d574_29 i e
example : tests check_a3db6795d574_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
