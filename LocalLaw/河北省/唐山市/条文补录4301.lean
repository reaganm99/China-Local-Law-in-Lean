import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第二十五条（节选）　用户享有下列权利：（一）安全、连续用水；（二）使用符合国家生活饮用水卫生标准的水；（三）查询用水业务办理、用水量、水质、水价和水费信息；（四）查询停止供水原因、恢复供水时间；（五）对供水服务有异议的，可以向城市供水单位或者供水主管部门投诉；（六）法律、法规规定的其他权利。
逐项权利核对
-/
def check_8f7c494d0a49_25 : Rule := ⟨.right, "用户享有下列权利：", ["安全、连续用水", "使用符合国家生活饮用水卫生标准的水", "查询用水业务办理、用水量、水质、水价和水费信息", "查询停止供水原因、恢复供水时间", "对供水服务有异议的，可以向城市供水单位或者供水主管部门投诉", "法律、法规规定的其他权利"]⟩
theorem rule_8f7c494d0a49_25 (e : Evidence) (k : Nat) (s : String) (h : check_8f7c494d0a49_25.items[k]? = some s) :
    (review check_8f7c494d0a49_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8f7c494d0a49_25 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_8f7c494d0a49_25 e k s h, applicable check_8f7c494d0a49_25 e k s h⟩
example : probes check_8f7c494d0a49_25 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第三十三条（节选）　城市绿化行政主管部门在监督检查中有权采取下列措施：（一）要求有关单位或者个人提供与处理事项有关的文件、资料；（二）要求有关单位或者个人就处理事项涉及的问题做出解释和说明；（三）根据需要进入现场进行勘测；（四）责令有关单位或者个人停止实施违法行为；（五）法律、法规规定的其他措施。
逐项权利核对
-/
def check_5a6112abb562_33 : Rule := ⟨.right, "城市绿化行政主管部门在监督检查中有权采取下列措施：", ["要求有关单位或者个人提供与处理事项有关的文件、资料", "要求有关单位或者个人就处理事项涉及的问题做出解释和说明", "根据需要进入现场进行勘测", "责令有关单位或者个人停止实施违法行为", "法律、法规规定的其他措施"]⟩
theorem rule_5a6112abb562_33 (e : Evidence) (k : Nat) (s : String) (h : check_5a6112abb562_33.items[k]? = some s) :
    (review check_5a6112abb562_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5a6112abb562_33 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_5a6112abb562_33 e k s h, applicable check_5a6112abb562_33 e k s h⟩
example : probes check_5a6112abb562_33 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第九条（节选）　志愿者享有下列权利：（一）获得志愿服务的相关信息；（二）获得志愿服务必需的条件和保障；（三）获得志愿服务所需的教育和培训；（四）对志愿服务活动提出批评和建议；（五）未经本人同意，不得公开志愿者个人信息；（六）自愿退出志愿服务组织；（七）法律、法规及志愿服务组织章程规定的其他权利。
逐项权利核对
-/
def check_871dc37d252a_9 : Rule := ⟨.right, "志愿者享有下列权利：", ["获得志愿服务的相关信息", "获得志愿服务必需的条件和保障", "获得志愿服务所需的教育和培训", "对志愿服务活动提出批评和建议", "未经本人同意，不得公开志愿者个人信息", "自愿退出志愿服务组织", "法律、法规及志愿服务组织章程规定的其他权利"]⟩
theorem rule_871dc37d252a_9 (e : Evidence) (k : Nat) (s : String) (h : check_871dc37d252a_9.items[k]? = some s) :
    (review check_871dc37d252a_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_871dc37d252a_9 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_871dc37d252a_9 e k s h, applicable check_871dc37d252a_9 e k s h⟩
example : probes check_871dc37d252a_9 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第十八条（节选）　房地产开发企业预售商品房的，应当在售房现场显著位置公示下列内容：（一）营业执照和资质证书；（二）国有土地不动产权属证书；（三）建设用地规划许可证；（四）建设工程规划许可证（附总平面图）；（五）建筑工程施工许可证；（六）商品房预售许可证；（七）商品房买卖合同格式文本及附加条款；（八）住宅质量保证书、使用说明书示范文本；（九）预售商品房涉及的房地产抵押信息；（十）每套预售商品房建筑面积及其价格或者套内建筑面积及其价格；（十一）预售资金监管协议；（十二）委托房地产经纪机构代理销售商品房的，还应当公示代理销售商品房委托书、房地产经纪机构营业执照、经纪服务项目、服务内容和收费标准；（十三）法律、法规规定的其他事项。
逐项履行核对
-/
def check_988c0010ec3c_18 : Rule := ⟨.duty, "房地产开发企业预售商品房的，应当在售房现场显著位置公示下列内容：", ["营业执照和资质证书", "国有土地不动产权属证书", "建设用地规划许可证", "建设工程规划许可证（附总平面图）", "建筑工程施工许可证", "商品房预售许可证", "商品房买卖合同格式文本及附加条款", "住宅质量保证书、使用说明书示范文本", "预售商品房涉及的房地产抵押信息", "每套预售商品房建筑面积及其价格或者套内建筑面积及其价格", "预售资金监管协议", "委托房地产经纪机构代理销售商品房的，还应当公示代理销售商品房委托书、房地产经纪机构营业执照、经纪服务项目、服务内容和收费标准", "法律、法规规定的其他事项"]⟩
theorem rule_988c0010ec3c_18 (e : Evidence) (k : Nat) (s : String) (h : check_988c0010ec3c_18.items[k]? = some s) :
    (review check_988c0010ec3c_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_988c0010ec3c_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_988c0010ec3c_18 e k s h, applicable check_988c0010ec3c_18 e k s h⟩
example : probes check_988c0010ec3c_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第四十四条（节选）　房地产中介服务机构和个体工商户应当在其经营场所显著位置公示下列内容：（一）营业执照；（二）服务项目、内容、标准、业务流程；（三）收费项目、依据、标准；（四）房地产中介服务示范合同文本；（五）信用档案查询方式、投诉举报电话；（六）法律、法规规定的其他事项。
逐项履行核对
-/
def check_988c0010ec3c_44 : Rule := ⟨.duty, "房地产中介服务机构和个体工商户应当在其经营场所显著位置公示下列内容：", ["营业执照", "服务项目、内容、标准、业务流程", "收费项目、依据、标准", "房地产中介服务示范合同文本", "信用档案查询方式、投诉举报电话", "法律、法规规定的其他事项"]⟩
theorem rule_988c0010ec3c_44 (e : Evidence) (k : Nat) (s : String) (h : check_988c0010ec3c_44.items[k]? = some s) :
    (review check_988c0010ec3c_44 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_988c0010ec3c_44 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_988c0010ec3c_44 e k s h, applicable check_988c0010ec3c_44 e k s h⟩
example : probes check_988c0010ec3c_44 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《唐山市消防车通道管理规定》
https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b
原文节选
第十一条（节选）　城市管理综合行政执法部门依法履行下列消防车通道管理职责：（一）对城市主次干道两侧临时市场、早夜市等市场外溢，违规占道经营影响消防救援车辆通行的行为，进行管理；（二）对擅自在消防车通道上加装地锁、围栏、私搭乱建等行为，配合相关部门进行整治；（三）对户外广告牌、灯箱、充气装置、实物造型等的设置，严格管理，避免影响消防救援车辆通行或者举高操作。
逐项分工核对
-/
def check_aabb976844c2_11 : Rule := ⟨.responsibility, "城市管理综合行政执法部门依法履行下列消防车通道管理职责：", ["对城市主次干道两侧临时市场、早夜市等市场外溢，违规占道经营影响消防救援车辆通行的行为，进行管理", "对擅自在消防车通道上加装地锁、围栏、私搭乱建等行为，配合相关部门进行整治", "对户外广告牌、灯箱、充气装置、实物造型等的设置，严格管理，避免影响消防救援车辆通行或者举高操作"]⟩
theorem rule_aabb976844c2_11 (e : Evidence) (k : Nat) (s : String) (h : check_aabb976844c2_11.items[k]? = some s) :
    (review check_aabb976844c2_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_aabb976844c2_11 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_aabb976844c2_11 e k s h, applicable check_aabb976844c2_11 e k s h⟩
example : probes check_aabb976844c2_11 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第二十四条（节选）　业主享有下列权利：（一）自行管理物业，也可以委托物业服务人管理物业；（二）要求物业服务人按照合同约定提供服务；（三）提议召开业主大会，就物业管理事项提出建议；（四）提出制定和修改管理规约、业主大会议事规则的建议；（五）参加业主大会会议，行使投票权；（六）选举业主委员会委员，享有选举权和被选举权；（七）监督业主大会筹备组、业主委员会的工作；（八）监督物业服务人履行服务合同；（九）对共用部位、共用设施设备和相关场地使用享有知情权、监督权和收益权；（十）监督住宅专项维修资金的管理和使用；（十一）法律、法规规定的其他权利。
逐项权利核对
-/
def check_25c00395baee_24 : Rule := ⟨.right, "业主享有下列权利：", ["自行管理物业，也可以委托物业服务人管理物业", "要求物业服务人按照合同约定提供服务", "提议召开业主大会，就物业管理事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会委员，享有选举权和被选举权", "监督业主大会筹备组、业主委员会的工作", "监督物业服务人履行服务合同", "对共用部位、共用设施设备和相关场地使用享有知情权、监督权和收益权", "监督住宅专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_25c00395baee_24 (e : Evidence) (k : Nat) (s : String) (h : check_25c00395baee_24.items[k]? = some s) :
    (review check_25c00395baee_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_25c00395baee_24 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_25c00395baee_24 e k s h, applicable check_25c00395baee_24 e k s h⟩
example : probes check_25c00395baee_24 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第三十八条（节选）　业主委员会应当及时向全体业主公开下列信息：（一）业主委员会成员和专职工作人员的姓名、职责分工、联系方式等信息；（二）管理规约、业主大会议事规则；（三）业主大会、业主委员会的决定；（四）物业服务合同；（五）住宅专项维修资金的筹集、使用情况；（六）物业共有部分的使用和收益情况；（七）占用业主共有的道路或者其他场地用于停放车辆车位的处分情况；（八）业主大会和业主委员会工作经费的收支、使用情况；（九）依照法律、法规规定以及按照管理规约、业主大会议事规则的约定，应当向业主公开的其他信息。
逐项履行核对
-/
def check_25c00395baee_38 : Rule := ⟨.duty, "业主委员会应当及时向全体业主公开下列信息：", ["业主委员会成员和专职工作人员的姓名、职责分工、联系方式等信息", "管理规约、业主大会议事规则", "业主大会、业主委员会的决定", "物业服务合同", "住宅专项维修资金的筹集、使用情况", "物业共有部分的使用和收益情况", "占用业主共有的道路或者其他场地用于停放车辆车位的处分情况", "业主大会和业主委员会工作经费的收支、使用情况", "依照法律、法规规定以及按照管理规约、业主大会议事规则的约定，应当向业主公开的其他信息"]⟩
theorem rule_25c00395baee_38 (e : Evidence) (k : Nat) (s : String) (h : check_25c00395baee_38.items[k]? = some s) :
    (review check_25c00395baee_38 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_25c00395baee_38 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_25c00395baee_38 e k s h, applicable check_25c00395baee_38 e k s h⟩
example : probes check_25c00395baee_38 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
