import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第十五条（节选）　线路经营权竞标者应当具备下列条件:（一）依法注册的企业法人；（二）有与其经营规模相适应的客运车辆或者相应的车辆购置资金；（三）有与经营业务相适应的从业人员；（四）有合理、可行的营运方案和健全的管理制度；（五）法律、法规规定的其他条件。
逐项履行核对
-/
def check_0c395085d9ab_15 : Rule := ⟨.duty, "线路经营权竞标者应当具备下列条件:", ["依法注册的企业法人", "有与其经营规模相适应的客运车辆或者相应的车辆购置资金", "有与经营业务相适应的从业人员", "有合理、可行的营运方案和健全的管理制度", "法律、法规规定的其他条件"]⟩
theorem rule_0c395085d9ab_15 (e : Evidence) (k : Nat) (s : String) (h : check_0c395085d9ab_15.items[k]? = some s) :
    (review check_0c395085d9ab_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0c395085d9ab_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0c395085d9ab_15 e k s h, applicable check_0c395085d9ab_15 e k s h⟩
example : probes check_0c395085d9ab_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第二十三条（节选）　公共汽车客运车辆应当符合下列要求:（一）车辆技术性能和尾气排放必须符合国家规定的技术标准；（二）在规定的位置标明公共汽车乘坐规则、线路走向示意图、警示标志、服务和投诉电话号码、票价；（三）在规定的位置设置线路编码牌、电子读卡机、特许经营企业名称；（四）设置老、弱、病、残、孕和怀抱婴幼儿的乘客专用座位；（五）车辆整洁卫生，设施完好，车身广告的位置、图案和车身色彩、标志符合管理部门的规定要求，车身广告的设置符合国家有关广告管理的规定。
逐项履行核对
-/
def check_0c395085d9ab_23 : Rule := ⟨.duty, "公共汽车客运车辆应当符合下列要求:", ["车辆技术性能和尾气排放必须符合国家规定的技术标准", "在规定的位置标明公共汽车乘坐规则、线路走向示意图、警示标志、服务和投诉电话号码、票价", "在规定的位置设置线路编码牌、电子读卡机、特许经营企业名称", "设置老、弱、病、残、孕和怀抱婴幼儿的乘客专用座位", "车辆整洁卫生，设施完好，车身广告的位置、图案和车身色彩、标志符合管理部门的规定要求，车身广告的设置符合国家有关广告管理的规定"]⟩
theorem rule_0c395085d9ab_23 (e : Evidence) (k : Nat) (s : String) (h : check_0c395085d9ab_23.items[k]? = some s) :
    (review check_0c395085d9ab_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0c395085d9ab_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0c395085d9ab_23 e k s h, applicable check_0c395085d9ab_23 e k s h⟩
example : probes check_0c395085d9ab_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第二十五条（节选）　公共汽车驾驶员应当符合下列条件:（一）取得相应的机动车驾驶证；（二）三年内无死亡或重伤三人以上且负同等以上责任的交通事故记录；（三）经市级公共汽车客运管理机构培训，考试合格。
逐项履行核对
-/
def check_0c395085d9ab_25 : Rule := ⟨.duty, "公共汽车驾驶员应当符合下列条件:", ["取得相应的机动车驾驶证", "三年内无死亡或重伤三人以上且负同等以上责任的交通事故记录", "经市级公共汽车客运管理机构培训，考试合格"]⟩
theorem rule_0c395085d9ab_25 (e : Evidence) (k : Nat) (s : String) (h : check_0c395085d9ab_25.items[k]? = some s) :
    (review check_0c395085d9ab_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0c395085d9ab_25 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0c395085d9ab_25 e k s h, applicable check_0c395085d9ab_25 e k s h⟩
example : probes check_0c395085d9ab_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《宁波市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d
原文节选
第七条（节选）　教育督导机构应当对本级人民政府相关职能部门、下级人民政府履行下列教育工作职责实施督导：（一）贯彻落实国家教育方针政策以及执行落实教育法律、法规情况；（二）制定和实施教育发展规划情况；（三）统筹推进学前教育优质普惠、义务教育优质均衡、普通高中特色多样、职业教育提质培优、高等教育内涵提升、民办教育规范建设、特殊教育多元融合、终身教育开放便捷、校外培训机构诚信办学等情况；（四）教育综合评价改革、教育民生项目实施、教育执法以及突发事件处置等情况；（五）教育经费的投入、管理与使用情况，办学条件的保障与改善情况；（六）校长队伍建设、教师配备以及待遇保障情况；（七）协调推进学校教育、社会教育、家庭教育情况；（八）社会广泛关注的教育热点难点问题解决情况；（九）高质量教育体系建设等情况；（十）法律、法规和国家教育方针政策规定的其他事项。
逐项履行核对
-/
def check_d3bba3643b31_7 : Rule := ⟨.duty, "教育督导机构应当对本级人民政府相关职能部门、下级人民政府履行下列教育工作职责实施督导：", ["贯彻落实国家教育方针政策以及执行落实教育法律、法规情况", "制定和实施教育发展规划情况", "统筹推进学前教育优质普惠、义务教育优质均衡、普通高中特色多样、职业教育提质培优、高等教育内涵提升、民办教育规范建设、特殊教育多元融合、终身教育开放便捷、校外培训机构诚信办学等情况", "教育综合评价改革、教育民生项目实施、教育执法以及突发事件处置等情况", "教育经费的投入、管理与使用情况，办学条件的保障与改善情况", "校长队伍建设、教师配备以及待遇保障情况", "协调推进学校教育、社会教育、家庭教育情况", "社会广泛关注的教育热点难点问题解决情况", "高质量教育体系建设等情况", "法律、法规和国家教育方针政策规定的其他事项"]⟩
theorem rule_d3bba3643b31_7 (e : Evidence) (k : Nat) (s : String) (h : check_d3bba3643b31_7.items[k]? = some s) :
    (review check_d3bba3643b31_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d3bba3643b31_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d3bba3643b31_7 e k s h, applicable check_d3bba3643b31_7 e k s h⟩
example : probes check_d3bba3643b31_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第二十条（节选）　旅游景区的经营管理者不得向旅游者提供下列游览项目：（一）含有损害国家利益内容的；（二）含有民族、种族、宗教、性别歧视等内容的；（三）含有淫秽、低俗、迷信、赌博内容的；（四）进行恐怖、残忍表演的；（五）法律、法规禁止的其他游览项目。
逐项禁令核对
-/
def check_3973bc4a6843_20 : Rule := ⟨.prohibition, "旅游景区的经营管理者不得向旅游者提供下列游览项目：", ["含有损害国家利益内容的", "含有民族、种族、宗教、性别歧视等内容的", "含有淫秽、低俗、迷信、赌博内容的", "进行恐怖、残忍表演的", "法律、法规禁止的其他游览项目"]⟩
theorem rule_3973bc4a6843_20 (e : Evidence) (k : Nat) (s : String) (h : check_3973bc4a6843_20.items[k]? = some s) :
    (review check_3973bc4a6843_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3973bc4a6843_20 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_3973bc4a6843_20 e k s h, applicable check_3973bc4a6843_20 e k s h⟩
example : probes check_3973bc4a6843_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第十八条（节选）　村民委员会可以采取下列措施开展村民说事：（一）提供便于开展说事的场地，受理群众诉求；（二）编制说事清单，并向村民公布；（三）通过村民信箱、说事热线、手机客户端等途径畅通村民说事渠道；（四）建立村民诉求分流承办机制，明确责任人和办理时限，并听取参与说事的村民对办结情况的评价和意见反馈；（五）建立村民说事台账，记录村民说事的主要内容、商议过程、办理情况和评议结果。
逐项权限核对
-/
def check_baaeaea0ec70_18 : Rule := ⟨.option, "村民委员会可以采取下列措施开展村民说事：", ["提供便于开展说事的场地，受理群众诉求", "编制说事清单，并向村民公布", "通过村民信箱、说事热线、手机客户端等途径畅通村民说事渠道", "建立村民诉求分流承办机制，明确责任人和办理时限，并听取参与说事的村民对办结情况的评价和意见反馈", "建立村民说事台账，记录村民说事的主要内容、商议过程、办理情况和评议结果"]⟩
theorem rule_baaeaea0ec70_18 (e : Evidence) (k : Nat) (s : String) (h : check_baaeaea0ec70_18.items[k]? = some s) :
    (review check_baaeaea0ec70_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_baaeaea0ec70_18 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_baaeaea0ec70_18 e k s h, applicable check_baaeaea0ec70_18 e k s h⟩
example : probes check_baaeaea0ec70_18 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
