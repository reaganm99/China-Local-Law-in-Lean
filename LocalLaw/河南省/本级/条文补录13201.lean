import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第二十七条（节选）　违反本条例第二十条第一款规定，人工影响天气作业组织擅自购置人工影响天气作业和实验用专用装备的，由省气象主管机构按有关规定处理。
完整前件与指定办理分支
-/
def check_8d38401746cb_27 : Rule :=
  ⟨"违反本条例第二十条第一款规定，人工影响天气作业组织擅自购置人工影响天气作业和实验用专用装备的", "由省气象主管机构按有关规定处理", .assignment⟩
theorem rule_8d38401746cb_27 (e : Evidence) :
    applyRule check_8d38401746cb_27 e = result check_8d38401746cb_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d38401746cb_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d38401746cb_27.response = .yes :=
  triggered_iff check_8d38401746cb_27 e
example : tests check_8d38401746cb_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第三十条（节选）　土地使用权和地上建筑物、其他附着物转让增值的，按《中华人民共和国土地增值税暂行条例》缴纳增值税。
完整前件与适用依据分支
-/
def check_169e13b00238_30 : Rule :=
  ⟨"土地使用权和地上建筑物、其他附着物转让增值的", "按《中华人民共和国土地增值税暂行条例》缴纳增值税", .referral⟩
theorem rule_169e13b00238_30 (e : Evidence) :
    applyRule check_169e13b00238_30 e = result check_169e13b00238_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_169e13b00238_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_169e13b00238_30.response = .yes :=
  triggered_iff check_169e13b00238_30 e
example : tests check_169e13b00238_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第三十一条（节选）　土地使用权转让后，需要改变土地使用权出让合同约定的土地用途的，依照本规定第二十二条的规定办理。
完整前件与适用依据分支
-/
def check_169e13b00238_31 : Rule :=
  ⟨"土地使用权转让后，需要改变土地使用权出让合同约定的土地用途的", "依照本规定第二十二条的规定办理", .referral⟩
theorem rule_169e13b00238_31 (e : Evidence) :
    applyRule check_169e13b00238_31 e = result check_169e13b00238_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_169e13b00238_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_169e13b00238_31.response = .yes :=
  triggered_iff check_169e13b00238_31 e
example : tests check_169e13b00238_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第三十六条（节选）　投标人在投标有效期内撤回投标的，投标保证金不予退回。
完整前件与排除分支
-/
def check_25a91bd07b24_36 : Rule :=
  ⟨"投标人在投标有效期内撤回投标的", "投标保证金不予退回", .exclusion⟩
theorem rule_25a91bd07b24_36 (e : Evidence) :
    applyRule check_25a91bd07b24_36 e = result check_25a91bd07b24_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25a91bd07b24_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25a91bd07b24_36.response = .yes :=
  triggered_iff check_25a91bd07b24_36 e
example : tests check_25a91bd07b24_36 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第二十二条（节选）　非国有不可移动文物转让的，所在地人民政府在同等条件下有权优先受让。
完整前件与行权分支
-/
def check_25ba3f7da0ea_22 : Rule :=
  ⟨"非国有不可移动文物转让的", "所在地人民政府在同等条件下有权优先受让", .right⟩
theorem rule_25ba3f7da0ea_22 (e : Evidence) :
    applyRule check_25ba3f7da0ea_22 e = result check_25ba3f7da0ea_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25ba3f7da0ea_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25ba3f7da0ea_22.response = .yes :=
  triggered_iff check_25ba3f7da0ea_22 e
example : tests check_25ba3f7da0ea_22 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第四十三条（节选）　工会对违反本条例规定侵犯其合法权益的，有权提请人民政府或者有关部门予以处理，或者向人民法院提起诉讼。
完整前件与行权分支
-/
def check_7ed7c9915be5_43 : Rule :=
  ⟨"工会对违反本条例规定侵犯其合法权益的", "有权提请人民政府或者有关部门予以处理，或者向人民法院提起诉讼", .right⟩
theorem rule_7ed7c9915be5_43 (e : Evidence) :
    applyRule check_7ed7c9915be5_43 e = result check_7ed7c9915be5_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7ed7c9915be5_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7ed7c9915be5_43.response = .yes :=
  triggered_iff check_7ed7c9915be5_43 e
example : tests check_7ed7c9915be5_43 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第三十七条（节选）　职工因工致残被鉴定为七级至十级伤残的，按照国务院《工伤保险条例》规定享受相关待遇，从工伤保险基金按照伤残等级支付一次性伤残补助金。
完整前件与适用依据分支
-/
def check_8c347c7af640_37 : Rule :=
  ⟨"职工因工致残被鉴定为七级至十级伤残的", "按照国务院《工伤保险条例》规定享受相关待遇，从工伤保险基金按照伤残等级支付一次性伤残补助金", .referral⟩
theorem rule_8c347c7af640_37 (e : Evidence) :
    applyRule check_8c347c7af640_37 e = result check_8c347c7af640_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c347c7af640_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c347c7af640_37.response = .yes :=
  triggered_iff check_8c347c7af640_37 e
example : tests check_8c347c7af640_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第三十五条（节选）　拒不补种树木或者补种不符合国家有关规定的，由林业主管部门代为补种，所需费用由违法者支付。
完整前件与指定办理分支
-/
def check_d27e3fa95473_35 : Rule :=
  ⟨"拒不补种树木或者补种不符合国家有关规定的", "由林业主管部门代为补种，所需费用由违法者支付", .assignment⟩
theorem rule_d27e3fa95473_35 (e : Evidence) :
    applyRule check_d27e3fa95473_35 e = result check_d27e3fa95473_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d27e3fa95473_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d27e3fa95473_35.response = .yes :=
  triggered_iff check_d27e3fa95473_35 e
example : tests check_d27e3fa95473_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第二十三条（节选）　本省制定的地方标准、团体标准、企业标准，经自愿申请和第三方机构评价，符合国内领先、国际先进要求的，可以在标准文本上使用“河南标准”标识。
完整前件与可选分支
-/
def check_e1751eec006a_23 : Rule :=
  ⟨"本省制定的地方标准、团体标准、企业标准，经自愿申请和第三方机构评价，符合国内领先、国际先进要求的", "可以在标准文本上使用“河南标准”标识", .option⟩
theorem rule_e1751eec006a_23 (e : Evidence) :
    applyRule check_e1751eec006a_23 e = result check_e1751eec006a_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e1751eec006a_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e1751eec006a_23.response = .yes :=
  triggered_iff check_e1751eec006a_23 e
example : tests check_e1751eec006a_23 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
