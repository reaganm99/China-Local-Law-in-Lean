import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第十四条（节选）　单位和个人应当将生活垃圾投放到指定的垃圾容器或者收集场所。
并列主体的行为义务
-/
def check_6b0da92686d8_14 : Rule :=
  ⟨"单位和个人", [.unit, .individual], .duty, "将生活垃圾投放到指定的垃圾容器或者收集场所"⟩
theorem rule_6b0da92686d8_14 (e : Evidence) :
    assess check_6b0da92686d8_14 e = judge check_6b0da92686d8_14.mode .yes ↔ e.applied check_6b0da92686d8_14.context = .yes ∧
      (∃ c ∈ check_6b0da92686d8_14.categories, e.identity c = .yes) ∧ e.observed check_6b0da92686d8_14.action = .yes :=
  observed_iff check_6b0da92686d8_14 e
example : tests check_6b0da92686d8_14 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第十八条（节选）　单位和个人应当将装饰装修房屋过程中产生的建筑垃圾与生活垃圾分别收集，并按规定处理。
并列主体的行为义务
-/
def check_6b0da92686d8_18 : Rule :=
  ⟨"单位和个人", [.unit, .individual], .duty, "将装饰装修房屋过程中产生的建筑垃圾与生活垃圾分别收集，并按规定处理"⟩
theorem rule_6b0da92686d8_18 (e : Evidence) :
    assess check_6b0da92686d8_18 e = judge check_6b0da92686d8_18.mode .yes ↔ e.applied check_6b0da92686d8_18.context = .yes ∧
      (∃ c ∈ check_6b0da92686d8_18.categories, e.identity c = .yes) ∧ e.observed check_6b0da92686d8_18.action = .yes :=
  observed_iff check_6b0da92686d8_18 e
example : tests check_6b0da92686d8_18 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第二十二条（节选）　任何单位和个人不得冒用非物质文化遗产代表性项目代表性传承人和保护单位的名义开展活动。
并列主体的禁止行为
-/
def check_008e04bcb31b_22 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "冒用非物质文化遗产代表性项目代表性传承人和保护单位的名义开展活动"⟩
theorem rule_008e04bcb31b_22 (e : Evidence) :
    assess check_008e04bcb31b_22 e = judge check_008e04bcb31b_22.mode .yes ↔ e.applied check_008e04bcb31b_22.context = .yes ∧
      (∃ c ∈ check_008e04bcb31b_22.categories, e.identity c = .yes) ∧ e.observed check_008e04bcb31b_22.action = .yes :=
  observed_iff check_008e04bcb31b_22 e
example : tests check_008e04bcb31b_22 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
