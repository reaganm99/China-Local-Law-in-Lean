import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第二十五条（节选）　被授予专利权的单位应当按照约定或者其依法制定的规章制度相关规定，给予发明人或者设计人奖励，且不得低于法律、法规规定的最低数额。
对应履行行为与禁止行为
-/
def check_44591fc634ca_25 : Rule :=
  ⟨"被授予专利权的单位", "按照约定或者其依法制定的规章制度相关规定，给予发明人或者设计人奖励", "低于法律、法规规定的最低数额"⟩
theorem rule_44591fc634ca_25 (e : Evidence) :
    (review check_44591fc634ca_25 e = .bothMet ↔
      e.scope check_44591fc634ca_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_44591fc634ca_25.required = .yes ∧ e.occurred check_44591fc634ca_25.forbidden = .no) ∧
    (review check_44591fc634ca_25 e = .bothFailed ↔
      e.scope check_44591fc634ca_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_44591fc634ca_25.required = .no ∧ e.occurred check_44591fc634ca_25.forbidden = .yes) :=
  outcomes check_44591fc634ca_25 e
example : tests check_44591fc634ca_25 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第二十五条（节选）　公用企事业单位应当进驻政务服务中心，公开服务范围、标准、收费、流程、办理时限等信息，简化报装程序、压缩报装时间、降低报装成本，不得强迫市场主体接受不合理的服务条件和费用。
对应履行行为与禁止行为
-/
def check_aafa900937ca_25 : Rule :=
  ⟨"公用企事业单位", "进驻政务服务中心，公开服务范围、标准、收费、流程、办理时限等信息，简化报装程序、压缩报装时间、降低报装成本", "强迫市场主体接受不合理的服务条件和费用"⟩
theorem rule_aafa900937ca_25 (e : Evidence) :
    (review check_aafa900937ca_25 e = .bothMet ↔
      e.scope check_aafa900937ca_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_aafa900937ca_25.required = .yes ∧ e.occurred check_aafa900937ca_25.forbidden = .no) ∧
    (review check_aafa900937ca_25 e = .bothFailed ↔
      e.scope check_aafa900937ca_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_aafa900937ca_25.required = .no ∧ e.occurred check_aafa900937ca_25.forbidden = .yes) :=
  outcomes check_aafa900937ca_25 e
example : tests check_aafa900937ca_25 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第三十八条（节选）　饲养宠物应当遵守公共场所文明行为规范，不得影响环境卫生或者他人正常生活。
对应履行行为与禁止行为
-/
def check_20990d653258_38 : Rule :=
  ⟨"饲养宠物", "遵守公共场所文明行为规范", "影响环境卫生或者他人正常生活"⟩
theorem rule_20990d653258_38 (e : Evidence) :
    (review check_20990d653258_38 e = .bothMet ↔
      e.scope check_20990d653258_38.context = .yes ∧ e.linked = .yes ∧
      e.performed check_20990d653258_38.required = .yes ∧ e.occurred check_20990d653258_38.forbidden = .no) ∧
    (review check_20990d653258_38 e = .bothFailed ↔
      e.scope check_20990d653258_38.context = .yes ∧ e.linked = .yes ∧
      e.performed check_20990d653258_38.required = .no ∧ e.occurred check_20990d653258_38.forbidden = .yes) :=
  outcomes check_20990d653258_38 e
example : tests check_20990d653258_38 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第五十一条（节选）　从事市容和环境卫生作业服务的企业，应当合法经营，文明服务，遵守市容和环境卫生作业规范及作业服务合同，按照城市容貌标准和环境卫生质量标准在规定时间内完成道路清扫、冲洗除尘和生活垃圾收运作业，不得在交通高峰时段从事影响交通的环卫作业。
对应履行行为与禁止行为
-/
def check_20990d653258_51 : Rule :=
  ⟨"从事市容和环境卫生作业服务的企业，", "合法经营，文明服务，遵守市容和环境卫生作业规范及作业服务合同，按照城市容貌标准和环境卫生质量标准在规定时间内完成道路清扫、冲洗除尘和生活垃圾收运作业", "在交通高峰时段从事影响交通的环卫作业"⟩
theorem rule_20990d653258_51 (e : Evidence) :
    (review check_20990d653258_51 e = .bothMet ↔
      e.scope check_20990d653258_51.context = .yes ∧ e.linked = .yes ∧
      e.performed check_20990d653258_51.required = .yes ∧ e.occurred check_20990d653258_51.forbidden = .no) ∧
    (review check_20990d653258_51 e = .bothFailed ↔
      e.scope check_20990d653258_51.context = .yes ∧ e.linked = .yes ∧
      e.performed check_20990d653258_51.required = .no ∧ e.occurred check_20990d653258_51.forbidden = .yes) :=
  outcomes check_20990d653258_51 e
example : tests check_20990d653258_51 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第七十二条（节选）　业主、物业使用人应当按照规划和自然资源部门批准或者不动产登记簿载明的用途使用住宅，不得擅自将其改变为经营性用房。
对应履行行为与禁止行为
-/
def check_82d30cd49249_72 : Rule :=
  ⟨"业主、物业使用人", "按照规划和自然资源部门批准或者不动产登记簿载明的用途使用住宅", "擅自将其改变为经营性用房"⟩
theorem rule_82d30cd49249_72 (e : Evidence) :
    (review check_82d30cd49249_72 e = .bothMet ↔
      e.scope check_82d30cd49249_72.context = .yes ∧ e.linked = .yes ∧
      e.performed check_82d30cd49249_72.required = .yes ∧ e.occurred check_82d30cd49249_72.forbidden = .no) ∧
    (review check_82d30cd49249_72 e = .bothFailed ↔
      e.scope check_82d30cd49249_72.context = .yes ∧ e.linked = .yes ∧
      e.performed check_82d30cd49249_72.required = .no ∧ e.occurred check_82d30cd49249_72.forbidden = .yes) :=
  outcomes check_82d30cd49249_72 e
example : tests check_82d30cd49249_72 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
