import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第九条（节选）　燃气经营企业应当按照法律、法规和国家有关标准、规范，向居民用户提供服务，并遵守下列规定：（一）公布服务项目、收费标准、办事程序等事项，设立并公布二十四小时用户服务电话；（二）对居民用户用气、增加用气量、暂停用气、终止用气，安装、改装燃气设施等服务事项，按照公开承诺的时限完成；（三）畅通居民用户咨询、投诉服务渠道，二十四小时受理居民用户燃气故障报修，并按照承诺的时限或者约定的时间到场维修；（四）建立入户检查工作制度并组织实施；（五）上门服务人员着工装，并出示有效工作证件；（六）法律法规、规章规定的其他服务内容。
按项核对办理要求
-/
def check_2604c7f7ecb3_9 : Rule :=
  ⟨"燃气经营企业应当按照法律、法规和国家有关标准、规范，向居民用户提供服务，并遵守下列规定：", .duty, ["公布服务项目、收费标准、办事程序等事项，设立并公布二十四小时用户服务电话", "对居民用户用气、增加用气量、暂停用气、终止用气，安装、改装燃气设施等服务事项，按照公开承诺的时限完成", "畅通居民用户咨询、投诉服务渠道，二十四小时受理居民用户燃气故障报修，并按照承诺的时限或者约定的时间到场维修", "建立入户检查工作制度并组织实施", "上门服务人员着工装，并出示有效工作证件", "法律法规、规章规定的其他服务内容"]⟩
theorem rule_2604c7f7ecb3_9 (i : Nat) (e : Evidence) :
    review check_2604c7f7ecb3_9 i e = positive check_2604c7f7ecb3_9.mode ↔
    e.scope check_2604c7f7ecb3_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2604c7f7ecb3_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2604c7f7ecb3_9 i e
example : tests check_2604c7f7ecb3_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
