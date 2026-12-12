import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文节选
第十一条（节选）　自治州内[的]{.mark}各民族公民人身自由和人格尊严受法律保护，不得因地域、族别、宗教信仰和风俗习惯及其他因素受任何组织或者个人侵犯。
直接禁止行为
-/
def check_663943060dda_11 : Rule := ⟨.direct, "自治州内[的]{.mark}各民族公民人身自由和人格尊严受法律保护，", "", "因地域、族别、宗教信仰和风俗习惯及其他因素受任何组织或者个人侵犯"⟩
theorem rule_663943060dda_11 (e : Evidence) :
    review check_663943060dda_11 e = .conflict ↔ conflictFacts check_663943060dda_11 e :=
  conflict_iff check_663943060dda_11 e
example : tests check_663943060dda_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文节选
第十六条（节选）　自治州内的机场、车站、港口、宾馆、饭店、商场、旅游景区（点）、公共交通工具、医院等公共服务场所或者单位，不得因地域、族别和风俗习惯不同而歧视少数民族公民或者拒绝向其提供经营范围内的服务。
直接禁止行为
-/
def check_663943060dda_16 : Rule := ⟨.direct, "自治州内的机场、车站、港口、宾馆、饭店、商场、旅游景区（点）、公共交通工具、医院等公共服务场所或者单位，", "", "因地域、族别和风俗习惯不同而歧视少数民族公民或者拒绝向其提供经营范围内的服务"⟩
theorem rule_663943060dda_16 (e : Evidence) :
    review check_663943060dda_16 e = .conflict ↔ conflictFacts check_663943060dda_16 e :=
  conflict_iff check_663943060dda_16 e
example : tests check_663943060dda_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文节选
第十七条（节选）　自治州内的各民族公民享有婚姻自由的权利，任何组织或者个人不得利用民族风俗习惯、家支或者其他因素干涉婚姻自由。
直接禁止行为
-/
def check_663943060dda_17 : Rule := ⟨.direct, "自治州内的各民族公民享有婚姻自由的权利，任何组织或者个人", "", "利用民族风俗习惯、家支或者其他因素干涉婚姻自由"⟩
theorem rule_663943060dda_17 (e : Evidence) :
    review check_663943060dda_17 e = .conflict ↔ conflictFacts check_663943060dda_17 e :=
  conflict_iff check_663943060dda_17 e
example : tests check_663943060dda_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
