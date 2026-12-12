import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第三十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会有关工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_68191288a642_35 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会有关工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_68191288a642_35 (e : Evidence) :
    favorable (review check_68191288a642_35 e) ↔ supported check_68191288a642_35 e :=
  review_iff check_68191288a642_35 e
example : tests check_68191288a642_35 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第三十四条（节选）　制定和修改地方政府规章、行政规范性文件，对涉企政策进行调整的，应当根据实际为市场主体留出必要的适应调整期。
条件履责分支核对
-/
def check_f5e52353b555_34 : Rule := ⟨"制定和修改地方政府规章、行政规范性文件，对涉企政策进行调整的", .caseFact, "", .duty, "根据实际为市场主体留出必要的适应调整期"⟩
theorem rule_f5e52353b555_34 (e : Evidence) :
    favorable (review check_f5e52353b555_34 e) ↔ supported check_f5e52353b555_34 e :=
  review_iff check_f5e52353b555_34 e
example : tests check_f5e52353b555_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第八条（节选）　编制国民经济和社会发展规划、土地利用总体规划、城市总体规划和产业园区、城市新区等专项规划以及其他相关专业规划，涉及地下水开发利用或者对地下水补给保护有影响的，应当进行规划水资源论证，并与地下水规划相协调。
条件履责分支核对
-/
def check_793c0398bb33_8 : Rule := ⟨"编制国民经济和社会发展规划、土地利用总体规划、城市总体规划和产业园区、城市新区等专项规划以及其他相关专业规划，涉及地下水开发利用或者对地下水补给保护有影响的", .caseFact, "", .duty, "进行规划水资源论证，并与地下水规划相协调"⟩
theorem rule_793c0398bb33_8 (e : Evidence) :
    favorable (review check_793c0398bb33_8 e) ↔ supported check_793c0398bb33_8 e :=
  review_iff check_793c0398bb33_8 e
example : tests check_793c0398bb33_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第十六条（节选）　不属于国家战略性矿产资源，在开采矿藏过程中需要抽取大量地下水，存在可能导致周边地区地下水水位下降或者环境污染隐患的，不得批准开采矿藏的取水许可申请。
条件禁令分支核对
-/
def check_793c0398bb33_16 : Rule := ⟨"不属于国家战略性矿产资源，在开采矿藏过程中需要抽取大量地下水，存在可能导致周边地区地下水水位下降或者环境污染隐患的", .caseFact, "", .ban, "批准开采矿藏的取水许可申请"⟩
theorem rule_793c0398bb33_16 (e : Evidence) :
    favorable (review check_793c0398bb33_16 e) ↔ supported check_793c0398bb33_16 e :=
  review_iff check_793c0398bb33_16 e
example : tests check_793c0398bb33_16 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
