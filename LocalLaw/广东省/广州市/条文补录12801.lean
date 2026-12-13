import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第五条（节选）　下列事项不作为市人民代表大会代表议案的内容：（一）依法为中央、省和本市的区国家机关专属职权范围的事项；（二）依法为本级行政机关、司法机关专属职权范围的事项；（三）有关政党、社会团体、企业事业单位、其他组织的内部事务和公民个人事务的事项；（四）其他不属于市人民代表大会职权范围的事项。
列举事项的分项归属
-/
def check_9fcdfb0695fa_5 : Rule :=
  ⟨"下列事项不作为市人民代表大会代表议案的内容：", .candidate, ["依法为中央、省和本市的区国家机关专属职权范围的事项", "依法为本级行政机关、司法机关专属职权范围的事项", "有关政党、社会团体、企业事业单位、其他组织的内部事务和公民个人事务的事项", "其他不属于市人民代表大会职权范围的事项"]⟩
theorem rule_9fcdfb0695fa_5 (e : Evidence) :
    confirmed check_9fcdfb0695fa_5 e = true ↔ e.sameCase = true ∧ e.common check_9fcdfb0695fa_5.head = .yes ∧
      (∃ s ∈ check_9fcdfb0695fa_5.items, matched check_9fcdfb0695fa_5 e s = true) ∧
      (requiresAll check_9fcdfb0695fa_5.mode = true → ∀ s ∈ check_9fcdfb0695fa_5.items, accounted check_9fcdfb0695fa_5 e s = true) :=
  confirmed_iff check_9fcdfb0695fa_5 e
set_option maxRecDepth 4096 in
example : tests check_9fcdfb0695fa_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第二十一条（节选）　下列专项规划由市规划和自然资源行政主管部门根据需要组织编制审查：（一）耕地保护、生态廊道、生态修复、海岸带及海洋空间；（二）历史风貌区、历史建筑、传统风貌建筑；（三）城市更新、城中村改造；（四）综合交通体系、地下空间、竖向控制；（五）与规划和自然资源职责相关的战略发展重点地区、跨行政区域或者流域；（六）其他对空间开发保护利用作出专门安排或者以空间资源需求为主要内容的专项规划。
列举事项的分项归属
-/
def check_394abda6a156_21 : Rule :=
  ⟨"下列专项规划由市规划和自然资源行政主管部门根据需要组织编制审查：", .candidate, ["耕地保护、生态廊道、生态修复、海岸带及海洋空间", "历史风貌区、历史建筑、传统风貌建筑", "城市更新、城中村改造", "综合交通体系、地下空间、竖向控制", "与规划和自然资源职责相关的战略发展重点地区、跨行政区域或者流域", "其他对空间开发保护利用作出专门安排或者以空间资源需求为主要内容的专项规划"]⟩
theorem rule_394abda6a156_21 (e : Evidence) :
    confirmed check_394abda6a156_21 e = true ↔ e.sameCase = true ∧ e.common check_394abda6a156_21.head = .yes ∧
      (∃ s ∈ check_394abda6a156_21.items, matched check_394abda6a156_21 e s = true) ∧
      (requiresAll check_394abda6a156_21.mode = true → ∀ s ∈ check_394abda6a156_21.items, accounted check_394abda6a156_21 e s = true) :=
  confirmed_iff check_394abda6a156_21 e
set_option maxRecDepth 4096 in
example : tests check_394abda6a156_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第十九条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务人提供的服务；（二）提议召开业主大会会议，并就物业管理的有关事项提出建议；（三）参加业主大会会议，行使表决权；（四）推荐或者自荐业主委员会委员的候选人，选举业主委员会，并享有被选举权；推荐或者自荐物业管理委员会的业主代表；（五）监督业主委员会和物业管理委员会的工作；（六）监督物业服务人履行物业服务合同；（七）对专有部分以外的共有部分享有共有和共同管理的权利；（八）监督维修资金和共有资金的管理和使用；（九）法律、法规规定的其他权利。
列举事项的分项归属
-/
def check_0297df22a88d_19 : Rule :=
  ⟨"业主在物业管理活动中，享有下列权利：", .candidate, ["按照物业服务合同的约定，接受物业服务人提供的服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议", "参加业主大会会议，行使表决权", "推荐或者自荐业主委员会委员的候选人，选举业主委员会，并享有被选举权；推荐或者自荐物业管理委员会的业主代表", "监督业主委员会和物业管理委员会的工作", "监督物业服务人履行物业服务合同", "对专有部分以外的共有部分享有共有和共同管理的权利", "监督维修资金和共有资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_0297df22a88d_19 (e : Evidence) :
    confirmed check_0297df22a88d_19 e = true ↔ e.sameCase = true ∧ e.common check_0297df22a88d_19.head = .yes ∧
      (∃ s ∈ check_0297df22a88d_19.items, matched check_0297df22a88d_19 e s = true) ∧
      (requiresAll check_0297df22a88d_19.mode = true → ∀ s ∈ check_0297df22a88d_19.items, accounted check_0297df22a88d_19 e s = true) :=
  confirmed_iff check_0297df22a88d_19 e
set_option maxRecDepth 4096 in
example : tests check_0297df22a88d_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第十二条（节选）　下列区域（含所指路段）范围内禁止摩托车行驶：（一）东至黄埔区与增城区交界处；南至海珠区、黄埔区与番禺区交界处；西至荔湾区、白云区与佛山市交界处；北至北环高速公路（沙贝海至增槎路路口）、增槎路（北环高速公路路口至西槎路路口）、西槎路、石潭路、黄石西路、黄石东路、白云大道（黄石东路路口至同泰路路口）、同泰路、同宝路、沙太路（同宝路路口至中成路路口）、中成路、中元路、天源路（中元路以北）、广汕路（天源路路口至开创大道路口）、开创大道（广汕公路至广深高速公路路口）、广深高速公路（开创大道以东）；（二）广州大学城、广州火车南站；（三）市人民政府划定的其他区域或者路段。
列举禁令的行为命中
-/
def check_670724c0a563_12 : Rule :=
  ⟨"下列区域（含所指路段）范围内禁止摩托车行驶：", .prohibited, ["东至黄埔区与增城区交界处；南至海珠区、黄埔区与番禺区交界处；西至荔湾区、白云区与佛山市交界处；北至北环高速公路（沙贝海至增槎路路口）、增槎路（北环高速公路路口至西槎路路口）、西槎路、石潭路、黄石西路、黄石东路、白云大道（黄石东路路口至同泰路路口）、同泰路、同宝路、沙太路（同宝路路口至中成路路口）、中成路、中元路、天源路（中元路以北）、广汕路（天源路路口至开创大道路口）、开创大道（广汕公路至广深高速公路路口）、广深高速公路（开创大道以东）", "广州大学城、广州火车南站", "市人民政府划定的其他区域或者路段"]⟩
theorem rule_670724c0a563_12 (e : Evidence) :
    confirmed check_670724c0a563_12 e = true ↔ e.sameCase = true ∧ e.common check_670724c0a563_12.head = .yes ∧
      (∃ s ∈ check_670724c0a563_12.items, matched check_670724c0a563_12 e s = true) ∧
      (requiresAll check_670724c0a563_12.mode = true → ∀ s ∈ check_670724c0a563_12.items, accounted check_670724c0a563_12 e s = true) :=
  confirmed_iff check_670724c0a563_12 e
set_option maxRecDepth 4096 in
example : tests check_670724c0a563_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
