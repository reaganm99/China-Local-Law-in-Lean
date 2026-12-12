import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第三十八条（节选）　拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_e412f7978218_38 : Rule := ⟨"拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_e412f7978218_38 (e : Evidence) :
    favorable (review check_e412f7978218_38 e) ↔ supported check_e412f7978218_38 e :=
  review_iff check_e412f7978218_38 e
example : tests check_e412f7978218_38 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第五十六条（节选）　国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与宪法、法律、行政法规和省的地方性法规相抵触，或者与本市其他地方性法规不协调，或者不适应新的形势要求的，可以向市人民代表大会常务委员会提出修改和废止的意见、建议。
条件授权分支核对
-/
def check_e412f7978218_56 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与宪法、法律、行政法规和省的地方性法规相抵触，或者与本市其他地方性法规不协调，或者不适应新的形势要求的", .caseFact, "", .permission, "向市人民代表大会常务委员会提出修改和废止的意见、建议"⟩
theorem rule_e412f7978218_56 (e : Evidence) :
    favorable (review check_e412f7978218_56 e) ↔ supported check_e412f7978218_56 e :=
  review_iff check_e412f7978218_56 e
example : tests check_e412f7978218_56 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第五十八条（节选）　修改地方性法规的条件尚不成熟的，可以按照程序延长授权的期限，或者恢复施行有关地方性法规的规定。
条件授权分支核对
-/
def check_e412f7978218_58 : Rule := ⟨"修改地方性法规的条件尚不成熟的", .caseFact, "", .permission, "按照程序延长授权的期限，或者恢复施行有关地方性法规的规定"⟩
theorem rule_e412f7978218_58 (e : Evidence) :
    favorable (review check_e412f7978218_58 e) ↔ supported check_e412f7978218_58 e :=
  review_iff check_e412f7978218_58 e
example : tests check_e412f7978218_58 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文节选
第二十一条（节选）　在南明湖内举办文化、体育等活动的，应当达到安全、环保等方面的要求，依法办理相应审批手续。
条件履责分支核对
-/
def check_2e6147f04e90_21 : Rule := ⟨"在南明湖内举办文化、体育等活动的", .caseFact, "", .duty, "达到安全、环保等方面的要求，依法办理相应审批手续"⟩
theorem rule_2e6147f04e90_21 (e : Evidence) :
    favorable (review check_2e6147f04e90_21 e) ↔ supported check_2e6147f04e90_21 e :=
  review_iff check_2e6147f04e90_21 e
example : tests check_2e6147f04e90_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第九条（节选）　遗址保护规划在实施过程中如需修订或调整的，应当由遗址所在地县（市）人民政府提出方案，并按原批准程序报批。
条件履责分支核对
-/
def check_81adc6cd3826_9 : Rule := ⟨"遗址保护规划在实施过程中如需修订或调整的", .caseFact, "", .duty, "由遗址所在地县（市）人民政府提出方案，并按原批准程序报批"⟩
theorem rule_81adc6cd3826_9 (e : Evidence) :
    favorable (review check_81adc6cd3826_9 e) ↔ supported check_81adc6cd3826_9 e :=
  review_iff check_81adc6cd3826_9 e
example : tests check_81adc6cd3826_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第八条（节选）　分期开发建设的物业，共有物业部分能够分割并独立使用的，可以划定为不同的物业管理区域，分别设立业主大会。
条件授权分支核对
-/
def check_515ba591fc22_8 : Rule := ⟨"分期开发建设的物业，共有物业部分能够分割并独立使用的", .caseFact, "", .permission, "划定为不同的物业管理区域，分别设立业主大会"⟩
theorem rule_515ba591fc22_8 (e : Evidence) :
    favorable (review check_515ba591fc22_8 e) ↔ supported check_515ba591fc22_8 e :=
  review_iff check_515ba591fc22_8 e
example : tests check_515ba591fc22_8 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第二十一条（节选）　县（市、区）物业主管部门接受业主委员会备案后，对备案材料齐全的，应当发放备案证明。
条件履责分支核对
-/
def check_515ba591fc22_21 : Rule := ⟨"县（市、区）物业主管部门接受业主委员会备案后，对备案材料齐全的", .caseFact, "", .duty, "发放备案证明"⟩
theorem rule_515ba591fc22_21 (e : Evidence) :
    favorable (review check_515ba591fc22_21 e) ↔ supported check_515ba591fc22_21 e :=
  review_iff check_515ba591fc22_21 e
example : tests check_515ba591fc22_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第九条（节选）　人民检察院、法律规定的机关和社会组织依法提起诉讼，或者因饮用水水源污染受到损害的公民、法人及其他组织向人民法院提起诉讼的，生态环境、水行政等有关监督管理部门和水质检测等社会组织应当在确定污染源、污染范围以及污染造成的损失等事故调查方面依法提供支持。
条件履责分支核对
-/
def check_e73df4ca2105_9 : Rule := ⟨"人民检察院、法律规定的机关和社会组织依法提起诉讼，或者因饮用水水源污染受到损害的公民、法人及其他组织向人民法院提起诉讼的", .caseFact, "生态环境、水行政等有关监督管理部门和水质检测等社会组织", .duty, "在确定污染源、污染范围以及污染造成的损失等事故调查方面依法提供支持"⟩
theorem rule_e73df4ca2105_9 (e : Evidence) :
    favorable (review check_e73df4ca2105_9 e) ↔ supported check_e73df4ca2105_9 e :=
  review_iff check_e73df4ca2105_9 e
example : tests check_e73df4ca2105_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
