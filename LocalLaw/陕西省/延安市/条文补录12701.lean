import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第三十三条（节选）　本条例所称的户外广告设施是指设置于城市公共空间内用于发布广告的霓虹灯、展示牌、电子显示装置、灯箱、实物造型等设施。
本法规术语与完整定义的双向比对
-/
def check_acb4bdf41d93_33 : Rule :=
  ⟨"户外广告设施", "设置于城市公共空间内用于发布广告的霓虹灯、展示牌、电子显示装置、灯箱、实物造型等设施"⟩
theorem rule_acb4bdf41d93_33 (e : Review) :
    assess check_acb4bdf41d93_33 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_acb4bdf41d93_33.term = .yes ∧
      ((e.description check_acb4bdf41d93_33.meaning = .yes ∧ e.usage check_acb4bdf41d93_33.term = .no) ∨
       (e.description check_acb4bdf41d93_33.meaning = .no ∧ e.usage check_acb4bdf41d93_33.term = .yes)) :=
  conflict_iff check_acb4bdf41d93_33 e
example : tests check_acb4bdf41d93_33 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第三条（节选）　本条例所称安塞腰鼓是指流传于安塞及其周边区域，并列入国家级非物质文化遗产名录的传统鼓舞艺术。
本法规术语与完整定义的双向比对
-/
def check_dc808ef86621_3 : Rule :=
  ⟨"安塞腰鼓", "流传于安塞及其周边区域，并列入国家级非物质文化遗产名录的传统鼓舞艺术"⟩
theorem rule_dc808ef86621_3 (e : Review) :
    assess check_dc808ef86621_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dc808ef86621_3.term = .yes ∧
      ((e.description check_dc808ef86621_3.meaning = .yes ∧ e.usage check_dc808ef86621_3.term = .no) ∨
       (e.description check_dc808ef86621_3.meaning = .no ∧ e.usage check_dc808ef86621_3.term = .yes)) :=
  conflict_iff check_dc808ef86621_3 e
example : tests check_dc808ef86621_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
