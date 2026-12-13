import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第二十四条（节选）　鼓励各类金融机构落实国家、省、市关于支持民营经济发展的规定，做好下列工作：（一）开发针对民营经济组织的信贷产品、增加信贷投入、创新金融服务、完善授信制度；（二）平等对待民营经济组织和国有企业，同等条件下在客户准入、授权管理、业务流程、信贷审查审批、贷后管理等方面保持一致；（三）合理确定贷款利率水平，实施优惠的差别化贷款利率定价机制，减少通道业务和融资中间环节，降低融资成本；（四）地方性商业银行应当加大对民营经济组织的支持力度，提高服务效率，发展普惠小微金融；（五）对暂时遇到流动性困难，但市场前景好、具备技术和竞争力的民营经济组织，不抽贷、不断贷，对信用状况良好的民营经济组织办理续贷手续；（六）对民营经济组织开展以应收账款、仓单、存单、股权、知识产权等进行质押融资；探索对民营经济组织以土地承包经营权、农房、大型农用生产设备、水域滩涂使用权等抵押贷款；（七）地方法人金融机构应当用好再贷款、再贴现等货币政策工具，增强服务民营经济组织的能力。
列举事项的分项归属
-/
def check_80aaaaa7d9dc_24 : Rule :=
  ⟨"鼓励各类金融机构落实国家、省、市关于支持民营经济发展的规定，做好下列工作：", .candidate, ["开发针对民营经济组织的信贷产品、增加信贷投入、创新金融服务、完善授信制度", "平等对待民营经济组织和国有企业，同等条件下在客户准入、授权管理、业务流程、信贷审查审批、贷后管理等方面保持一致", "合理确定贷款利率水平，实施优惠的差别化贷款利率定价机制，减少通道业务和融资中间环节，降低融资成本", "地方性商业银行应当加大对民营经济组织的支持力度，提高服务效率，发展普惠小微金融", "对暂时遇到流动性困难，但市场前景好、具备技术和竞争力的民营经济组织，不抽贷、不断贷，对信用状况良好的民营经济组织办理续贷手续", "对民营经济组织开展以应收账款、仓单、存单、股权、知识产权等进行质押融资；探索对民营经济组织以土地承包经营权、农房、大型农用生产设备、水域滩涂使用权等抵押贷款", "地方法人金融机构应当用好再贷款、再贴现等货币政策工具，增强服务民营经济组织的能力"]⟩
theorem rule_80aaaaa7d9dc_24 (e : Evidence) :
    confirmed check_80aaaaa7d9dc_24 e = true ↔ e.sameCase = true ∧ e.common check_80aaaaa7d9dc_24.head = .yes ∧
      (∃ s ∈ check_80aaaaa7d9dc_24.items, matched check_80aaaaa7d9dc_24 e s = true) ∧
      (requiresAll check_80aaaaa7d9dc_24.mode = true → ∀ s ∈ check_80aaaaa7d9dc_24.items, accounted check_80aaaaa7d9dc_24 e s = true) :=
  confirmed_iff check_80aaaaa7d9dc_24 e
set_option maxRecDepth 4096 in
example : tests check_80aaaaa7d9dc_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第八条（节选）　下列区域设定为水土流失重点预防区域，禁止从事取土、挖砂、采石等可能造成水土流失的活动：（一）大伙房饮用水水源一级保护区及其他水库管理区；（二）城市周边环城林带规划区，河流源头保护区，堤防、渠道保护范围；（三）铁路、高速公路、国道、省道等重要交通干线和重要旅游线路，浑河城市段、清原满族自治县县城段，苏子河新宾满族自治县县城段，东洲河城市段，社河南彰党至台沟段两侧外延五百米或者一重山迎面坡范围内；（四）重大基础设施管理和保护范围；（五）沟壑边坡，沟头上部，山脊地带；（六）法律、法规规定的其他禁止区域。
列举禁令的行为命中
-/
def check_6a6006ead327_8 : Rule :=
  ⟨"下列区域设定为水土流失重点预防区域，禁止从事取土、挖砂、采石等可能造成水土流失的活动：", .prohibited, ["大伙房饮用水水源一级保护区及其他水库管理区", "城市周边环城林带规划区，河流源头保护区，堤防、渠道保护范围", "铁路、高速公路、国道、省道等重要交通干线和重要旅游线路，浑河城市段、清原满族自治县县城段，苏子河新宾满族自治县县城段，东洲河城市段，社河南彰党至台沟段两侧外延五百米或者一重山迎面坡范围内", "重大基础设施管理和保护范围", "沟壑边坡，沟头上部，山脊地带", "法律、法规规定的其他禁止区域"]⟩
theorem rule_6a6006ead327_8 (e : Evidence) :
    confirmed check_6a6006ead327_8 e = true ↔ e.sameCase = true ∧ e.common check_6a6006ead327_8.head = .yes ∧
      (∃ s ∈ check_6a6006ead327_8.items, matched check_6a6006ead327_8 e s = true) ∧
      (requiresAll check_6a6006ead327_8.mode = true → ∀ s ∈ check_6a6006ead327_8.items, accounted check_6a6006ead327_8 e s = true) :=
  confirmed_iff check_6a6006ead327_8 e
set_option maxRecDepth 4096 in
example : tests check_6a6006ead327_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
