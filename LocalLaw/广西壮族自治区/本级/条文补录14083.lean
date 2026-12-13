import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第九条（节选）　自然资源行政主管部门履行下列土地监察职责：（一）监督检查土地法律、法规贯彻实施；（二）调查处理土地违法案件，纠正土地违法行为；（三）受理对土地违法行为的检举、控告、申诉；（四）协助有关部门调查处理土地监察人员依法执行公务遭受打击报复的案件；（五）监督检查下级自然资源行政主管部门和土地监察人员的行政执法活动；（六）协助有关部门调查处理与土地有关的案件；（七）法律、法规规定的其他职责。
逐项分工核对
-/
def check_0955e979829f_9 : Rule := ⟨.responsibility, "自然资源行政主管部门履行下列土地监察职责：", ["监督检查土地法律、法规贯彻实施", "调查处理土地违法案件，纠正土地违法行为", "受理对土地违法行为的检举、控告、申诉", "协助有关部门调查处理土地监察人员依法执行公务遭受打击报复的案件", "监督检查下级自然资源行政主管部门和土地监察人员的行政执法活动", "协助有关部门调查处理与土地有关的案件", "法律、法规规定的其他职责"]⟩
theorem rule_0955e979829f_9 (e : Evidence) (k : Nat) (s : String) (h : check_0955e979829f_9.items[k]? = some s) :
    (review check_0955e979829f_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0955e979829f_9 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_0955e979829f_9 e k s h, applicable check_0955e979829f_9 e k s h⟩
example : probes check_0955e979829f_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第四条（节选）　多元化解矛盾纠纷工作应当公平、公正、便民、高效，遵循下列原则：（一）遵守法律、法规和国家政策，尊重公序良俗；（二）尊重当事人意愿；（三）和解、调解优先；（四）预防与化解相结合；（五）属地管理、分级负责，谁主管谁负责。
逐项履行核对
-/
def check_e482dc81a3c5_4 : Rule := ⟨.duty, "多元化解矛盾纠纷工作应当公平、公正、便民、高效，遵循下列原则：", ["遵守法律、法规和国家政策，尊重公序良俗", "尊重当事人意愿", "和解、调解优先", "预防与化解相结合", "属地管理、分级负责，谁主管谁负责"]⟩
theorem rule_e482dc81a3c5_4 (e : Evidence) (k : Nat) (s : String) (h : check_e482dc81a3c5_4.items[k]? = some s) :
    (review check_e482dc81a3c5_4 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e482dc81a3c5_4 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e482dc81a3c5_4 e k s h, applicable check_e482dc81a3c5_4 e k s h⟩
example : probes check_e482dc81a3c5_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第十三条（节选）　法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：（一）法律咨询；（二）代拟法律文书；（三）刑事辩护和代理；（四）民事案件、行政案件、国家赔偿案件的诉讼代理以及非诉讼代理；（五）值班律师法律帮助；（六）劳动争议调解与仲裁代理；（七）行政复议案件代理；（八）法律、法规、规章规定的其他形式。
逐项权限核对
-/
def check_0418f6275e43_13 : Rule := ⟨.option, "法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：", ["法律咨询", "代拟法律文书", "刑事辩护和代理", "民事案件、行政案件、国家赔偿案件的诉讼代理以及非诉讼代理", "值班律师法律帮助", "劳动争议调解与仲裁代理", "行政复议案件代理", "法律、法规、规章规定的其他形式"]⟩
theorem rule_0418f6275e43_13 (e : Evidence) (k : Nat) (s : String) (h : check_0418f6275e43_13.items[k]? = some s) :
    (review check_0418f6275e43_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0418f6275e43_13 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_0418f6275e43_13 e k s h, applicable check_0418f6275e43_13 e k s h⟩
example : probes check_0418f6275e43_13 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
