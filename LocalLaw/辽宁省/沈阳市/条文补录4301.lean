import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第十条（节选）　志愿者享有下列权利：（一）选择参加志愿服务活动，拒绝提供超出其自身能力的志愿服务；（二）获得志愿服务活动真实、准确、完整的信息；（三）获得从事志愿服务工作必要的条件、保障；（四）获得志愿服务活动所需培训；（五）无偿获得本人的志愿服务记录证明；（六）未经本人同意，个人信息不得被公开或者泄露；（七）自愿加入或者退出志愿服务组织；（八）参加志愿服务组织的，对志愿服务组织的工作提出建议和意见；（九）法律、法规规定的其他权利。
逐项权利核对
-/
def check_f4a13763b3db_10 : Rule := ⟨.right, "志愿者享有下列权利：", ["选择参加志愿服务活动，拒绝提供超出其自身能力的志愿服务", "获得志愿服务活动真实、准确、完整的信息", "获得从事志愿服务工作必要的条件、保障", "获得志愿服务活动所需培训", "无偿获得本人的志愿服务记录证明", "未经本人同意，个人信息不得被公开或者泄露", "自愿加入或者退出志愿服务组织", "参加志愿服务组织的，对志愿服务组织的工作提出建议和意见", "法律、法规规定的其他权利"]⟩
theorem rule_f4a13763b3db_10 (e : Evidence) (k : Nat) (s : String) (h : check_f4a13763b3db_10.items[k]? = some s) :
    (review check_f4a13763b3db_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f4a13763b3db_10 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_f4a13763b3db_10 e k s h, applicable check_f4a13763b3db_10 e k s h⟩
example : probes check_f4a13763b3db_10 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第十条（节选）　教育督导机构或者专职督学具有下列职权：（一）列席被督导单位的有关会议；（二）要求被督导单位就督导事项汇报工作，提供有关的文件、资料；（三）对被督导单位进行调查；（四）对违反教育法律、法规的行为予以制止或者提出处理意见；（五）法律、法规规定的其他职权。
逐项职权核对
-/
def check_93e1e9685eff_10 : Rule := ⟨.power, "教育督导机构或者专职督学具有下列职权：", ["列席被督导单位的有关会议", "要求被督导单位就督导事项汇报工作，提供有关的文件、资料", "对被督导单位进行调查", "对违反教育法律、法规的行为予以制止或者提出处理意见", "法律、法规规定的其他职权"]⟩
theorem rule_93e1e9685eff_10 (e : Evidence) (k : Nat) (s : String) (h : check_93e1e9685eff_10.items[k]? = some s) :
    (review check_93e1e9685eff_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_93e1e9685eff_10 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_93e1e9685eff_10 e k s h, applicable check_93e1e9685eff_10 e k s h⟩
example : probes check_93e1e9685eff_10 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第二十九条（节选）　燃气用户及相关单位和个人不得有下列行为：（一）擅自操作公用燃气阀门、调压设施；（二）将燃气器具和设施作为负重支架或者电器设施的接地导体;（三）安装、使用直排式热水器、无熄火保护装置等不符合气源要求的燃气燃烧器具；（四）擅自拆卸、安装、改装、封闭燃气设施（含附属设施）和燃气计量器具；（五）在不具备安全条件的场所使用、储存燃气；（六）盗用燃气；（七）改变燃气用途或者转供燃气；（八）私自开栓通气；（九）擅自倾倒燃气气瓶残液；（十）其他违反法律、法规的行为。
逐项禁令核对
-/
def check_0c4013472330_29 : Rule := ⟨.prohibition, "燃气用户及相关单位和个人不得有下列行为：", ["擅自操作公用燃气阀门、调压设施", "将燃气器具和设施作为负重支架或者电器设施的接地导体", "安装、使用直排式热水器、无熄火保护装置等不符合气源要求的燃气燃烧器具", "擅自拆卸、安装、改装、封闭燃气设施（含附属设施）和燃气计量器具", "在不具备安全条件的场所使用、储存燃气", "盗用燃气", "改变燃气用途或者转供燃气", "私自开栓通气", "擅自倾倒燃气气瓶残液", "其他违反法律、法规的行为"]⟩
theorem rule_0c4013472330_29 (e : Evidence) (k : Nat) (s : String) (h : check_0c4013472330_29.items[k]? = some s) :
    (review check_0c4013472330_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0c4013472330_29 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0c4013472330_29 e k s h, applicable check_0c4013472330_29 e k s h⟩
example : probes check_0c4013472330_29 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第三十三条（节选）　物业服务企业享有下列权利：（一）根据业主大会决定对物业实施管理；（二）收取物业服务费；（三）委托专营企业承担专项物业服务；（四）法律、法规规定的其他权利。
逐项权利核对
-/
def check_81d0ef21968e_33 : Rule := ⟨.right, "物业服务企业享有下列权利：", ["根据业主大会决定对物业实施管理", "收取物业服务费", "委托专营企业承担专项物业服务", "法律、法规规定的其他权利"]⟩
theorem rule_81d0ef21968e_33 (e : Evidence) (k : Nat) (s : String) (h : check_81d0ef21968e_33.items[k]? = some s) :
    (review check_81d0ef21968e_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_81d0ef21968e_33 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_81d0ef21968e_33 e k s h, applicable check_81d0ef21968e_33 e k s h⟩
example : probes check_81d0ef21968e_33 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第二十七条（节选）　对社会信用状况良好的社会信用主体，有关部门和单位在法定权限范围内可以采取下列激励措施:（一）在行政管理和公共服务过程中，采取绿色通道、容缺受理等便利化措施;（二）在财政性资金和项目支持中，给予优先考虑；（三）在有关公共资源交易活动中，依法采取信用加分、提升信用等级、享受信用保函等措施;（四）在教育、就业、创业、社会保障等领域，给予重点支持和优先便利;（五）在信用网站或者相关媒体上宣传推介;（六）法律、法规以及国家规定的其他激励措施。
逐项权限核对
-/
def check_7964b1f8de6f_27 : Rule := ⟨.option, "对社会信用状况良好的社会信用主体，有关部门和单位在法定权限范围内可以采取下列激励措施:", ["在行政管理和公共服务过程中，采取绿色通道、容缺受理等便利化措施", "在财政性资金和项目支持中，给予优先考虑", "在有关公共资源交易活动中，依法采取信用加分、提升信用等级、享受信用保函等措施", "在教育、就业、创业、社会保障等领域，给予重点支持和优先便利", "在信用网站或者相关媒体上宣传推介", "法律、法规以及国家规定的其他激励措施"]⟩
theorem rule_7964b1f8de6f_27 (e : Evidence) (k : Nat) (s : String) (h : check_7964b1f8de6f_27.items[k]? = some s) :
    (review check_7964b1f8de6f_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7964b1f8de6f_27 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_7964b1f8de6f_27 e k s h, applicable check_7964b1f8de6f_27 e k s h⟩
example : probes check_7964b1f8de6f_27 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
