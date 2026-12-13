import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第三十七条（节选）　违反本条例第三十条规定，露天焚烧秸秆，不听工作人员劝阻的，由公安机关依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_4a6dbf91c731_37 : Rule :=
  ⟨"违反本条例第三十条规定，露天焚烧秸秆，不听工作人员劝阻的", "由公安机关依法予以处罚", .impose⟩
theorem rule_4a6dbf91c731_37 (e : Evidence) :
    inspectCase check_4a6dbf91c731_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a6dbf91c731_37.situation = .yes ∧ e.responseScope check_4a6dbf91c731_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a6dbf91c731_37.branch e = .yes ∧
    e.record check_4a6dbf91c731_37.branch check_4a6dbf91c731_37.response = .yes :=
  documented_iff check_4a6dbf91c731_37 e
example : tests check_4a6dbf91c731_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第四十一条（节选）　过渡期满后仍驾驶不符合强制性国家标准的电动自行车上道路行驶的，由公安机关交通管理部门处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_148d9875ddd9_41 : Rule :=
  ⟨"过渡期满后仍驾驶不符合强制性国家标准的电动自行车上道路行驶的", "由公安机关交通管理部门处五十元罚款", .impose⟩
theorem rule_148d9875ddd9_41 (e : Evidence) :
    inspectCase check_148d9875ddd9_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_148d9875ddd9_41.situation = .yes ∧ e.responseScope check_148d9875ddd9_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_148d9875ddd9_41.branch e = .yes ∧
    e.record check_148d9875ddd9_41.branch check_148d9875ddd9_41.response = .yes :=
  documented_iff check_148d9875ddd9_41 e
example : tests check_148d9875ddd9_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
