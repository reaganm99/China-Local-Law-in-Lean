import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第十一条（节选）　请求市专利管理部门处理本规定第十条所列的专利纠纷的,应当符合下列条件:（一）请求人是与本案有直接利害关系的公民、法人和其他组织;（二）有明确的被请求人;（三）有具体的请求事项和事实、理由;（四）属于市专利管理部门的受理事项;（五）当事人均未向人民法院提起诉讼。
逐项履行核对
-/
def check_46af0c27b3cf_11 : Rule := ⟨.duty, "请求市专利管理部门处理本规定第十条所列的专利纠纷的,应当符合下列条件:", ["请求人是与本案有直接利害关系的公民、法人和其他组织", "有明确的被请求人", "有具体的请求事项和事实、理由", "属于市专利管理部门的受理事项", "当事人均未向人民法院提起诉讼"]⟩
theorem rule_46af0c27b3cf_11 (e : Evidence) (k : Nat) (s : String) (h : check_46af0c27b3cf_11.items[k]? = some s) :
    (review check_46af0c27b3cf_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_46af0c27b3cf_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_46af0c27b3cf_11 e k s h, applicable check_46af0c27b3cf_11 e k s h⟩
example : probes check_46af0c27b3cf_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第十四条（节选）　从事城市公共汽车客运经营,应当具备下列条件,并取得城市公共汽车客运线路经营权:（一）依法注册的企业法人资格;（二）有与经营规模相适应的客运车辆或者相应的车辆购置资金;（三）有与经营业务相适应的从业人员;（四）有符合要求的专用停车场地;（五）有可行的运营方案和健全的管理制度;（六）法律、法规规定的其他条件。
逐项履行核对
-/
def check_aad1d9883f2f_14 : Rule := ⟨.duty, "从事城市公共汽车客运经营,应当具备下列条件,并取得城市公共汽车客运线路经营权:", ["依法注册的企业法人资格", "有与经营规模相适应的客运车辆或者相应的车辆购置资金", "有与经营业务相适应的从业人员", "有符合要求的专用停车场地", "有可行的运营方案和健全的管理制度", "法律、法规规定的其他条件"]⟩
theorem rule_aad1d9883f2f_14 (e : Evidence) (k : Nat) (s : String) (h : check_aad1d9883f2f_14.items[k]? = some s) :
    (review check_aad1d9883f2f_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_aad1d9883f2f_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_aad1d9883f2f_14 e k s h, applicable check_aad1d9883f2f_14 e k s h⟩
example : probes check_aad1d9883f2f_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第九条（节选）　房屋使用和装修过程中，禁止下列行为：（一）超过设计标准、规范增加房屋使用荷载；（二）拆除承重墙；（三）改动承重梁、柱结构;（四）开挖地面影响房屋地基以及基础结构；（五）在保温外墙打孔、开挖洞口（含门窗，下同）等；（六）擅自改造屋面、平台或者在屋面、平台上搭建；（七）擅自改变房屋使用性质；（八）损坏、擅自改动房屋原有消防、电力、供水、排水、供热、排烟、燃气、节能等设施以及其他妨碍正常使用的行为；（九）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_967f3f687f43_9 : Rule := ⟨.prohibition, "房屋使用和装修过程中，禁止下列行为：", ["超过设计标准、规范增加房屋使用荷载", "拆除承重墙", "改动承重梁、柱结构", "开挖地面影响房屋地基以及基础结构", "在保温外墙打孔、开挖洞口（含门窗，下同）等", "擅自改造屋面、平台或者在屋面、平台上搭建", "擅自改变房屋使用性质", "损坏、擅自改动房屋原有消防、电力、供水、排水、供热、排烟、燃气、节能等设施以及其他妨碍正常使用的行为", "法律、法规禁止的其他行为"]⟩
theorem rule_967f3f687f43_9 (e : Evidence) (k : Nat) (s : String) (h : check_967f3f687f43_9.items[k]? = some s) :
    (review check_967f3f687f43_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_967f3f687f43_9 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_967f3f687f43_9 e k s h, applicable check_967f3f687f43_9 e k s h⟩
example : probes check_967f3f687f43_9 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第八条（节选）　申请领取养殖证,应当符合下列条件:（一）符合海域、滩涂养殖规划的要求;（二）养殖品种和养殖方式符合规定;（三）申请海域、滩涂的界址清楚;（四）符合区域养殖容量和海洋环境保护规定。
逐项履行核对
-/
def check_0072a0012f50_8 : Rule := ⟨.duty, "申请领取养殖证,应当符合下列条件:", ["符合海域、滩涂养殖规划的要求", "养殖品种和养殖方式符合规定", "申请海域、滩涂的界址清楚", "符合区域养殖容量和海洋环境保护规定"]⟩
theorem rule_0072a0012f50_8 (e : Evidence) (k : Nat) (s : String) (h : check_0072a0012f50_8.items[k]? = some s) :
    (review check_0072a0012f50_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0072a0012f50_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0072a0012f50_8 e k s h, applicable check_0072a0012f50_8 e k s h⟩
example : probes check_0072a0012f50_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第十八条（节选）　申请捕捞许可证,应当符合下列条件:（一）有渔业船舶检验证书;（二）有渔业船舶登记证书;（三）国家规定的其他条件。
逐项履行核对
-/
def check_0072a0012f50_18 : Rule := ⟨.duty, "申请捕捞许可证,应当符合下列条件:", ["有渔业船舶检验证书", "有渔业船舶登记证书", "国家规定的其他条件"]⟩
theorem rule_0072a0012f50_18 (e : Evidence) (k : Nat) (s : String) (h : check_0072a0012f50_18.items[k]? = some s) :
    (review check_0072a0012f50_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0072a0012f50_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0072a0012f50_18 e k s h, applicable check_0072a0012f50_18 e k s h⟩
example : probes check_0072a0012f50_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第十七条（节选）　业主在物业管理活动中，享有下列权利：（一）要求物业服务人按照物业服务合同的约定提供服务；（二）提议召开业主大会会议，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员，并享有被选举权；（六）监督业主大会筹备组、业主委员会的工作；（七）监督物业服务人履行物业服务合同；（八）对共有部分使用、收益享有知情权、监督权；（九）监督房屋专项维修资金的管理和使用；（十）法律、法规规定的其他权利。
逐项权利核对
-/
def check_8eaa158c8689_17 : Rule := ⟨.right, "业主在物业管理活动中，享有下列权利：", ["要求物业服务人按照物业服务合同的约定提供服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督业主大会筹备组、业主委员会的工作", "监督物业服务人履行物业服务合同", "对共有部分使用、收益享有知情权、监督权", "监督房屋专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_8eaa158c8689_17 (e : Evidence) (k : Nat) (s : String) (h : check_8eaa158c8689_17.items[k]? = some s) :
    (review check_8eaa158c8689_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8eaa158c8689_17 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_8eaa158c8689_17 e k s h, applicable check_8eaa158c8689_17 e k s h⟩
example : probes check_8eaa158c8689_17 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第三十条（节选）　职业学校应当根据经济社会发展和市场需求，与企业事业单位及其他组织开展下列事项的合作：（一）构建课程体系，优化教学内容，开发专业课程与教材；（二）实施多形式人才培养，为合作企业培养所需人才和优先推荐毕业生；（三）共建实习实训基地；（四）开展教师、高技能人才双向互动交流；（五）参与企业技术改造、产品研发、科技项目攻关和促进科技成果转化；（六）提供职工培训和继续教育服务；（七）双方约定的其他事项。
逐项履行核对
-/
def check_7b4a8b7eb0a5_30 : Rule := ⟨.duty, "职业学校应当根据经济社会发展和市场需求，与企业事业单位及其他组织开展下列事项的合作：", ["构建课程体系，优化教学内容，开发专业课程与教材", "实施多形式人才培养，为合作企业培养所需人才和优先推荐毕业生", "共建实习实训基地", "开展教师、高技能人才双向互动交流", "参与企业技术改造、产品研发、科技项目攻关和促进科技成果转化", "提供职工培训和继续教育服务", "双方约定的其他事项"]⟩
theorem rule_7b4a8b7eb0a5_30 (e : Evidence) (k : Nat) (s : String) (h : check_7b4a8b7eb0a5_30.items[k]? = some s) :
    (review check_7b4a8b7eb0a5_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7b4a8b7eb0a5_30 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7b4a8b7eb0a5_30 e k s h, applicable check_7b4a8b7eb0a5_30 e k s h⟩
example : probes check_7b4a8b7eb0a5_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
