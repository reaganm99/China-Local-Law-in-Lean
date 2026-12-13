import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第五条（节选）　下列事项可以作为代表议案提出：（一）制定、修改、废止地方性法规，解释地方性法规的事项；（二）对市人民政府和市监察委员会、市中级人民法院、市人民检察院监督工作中的有关事项；（三）应当由市人民代表大会及其常务委员会讨论、决定的经济建设、政治建设、文化建设、社会建设和生态文明建设等重大事项；（四）市人民代表大会职权范围内的其他事项。
列举事项的分项归属
-/
def check_6c0ccca11d67_5 : Rule :=
  ⟨"下列事项可以作为代表议案提出：", .candidate, ["制定、修改、废止地方性法规，解释地方性法规的事项", "对市人民政府和市监察委员会、市中级人民法院、市人民检察院监督工作中的有关事项", "应当由市人民代表大会及其常务委员会讨论、决定的经济建设、政治建设、文化建设、社会建设和生态文明建设等重大事项", "市人民代表大会职权范围内的其他事项"]⟩
theorem rule_6c0ccca11d67_5 (e : Evidence) :
    confirmed check_6c0ccca11d67_5 e = true ↔ e.sameCase = true ∧ e.common check_6c0ccca11d67_5.head = .yes ∧
      (∃ s ∈ check_6c0ccca11d67_5.items, matched check_6c0ccca11d67_5 e s = true) ∧
      (requiresAll check_6c0ccca11d67_5.mode = true → ∀ s ∈ check_6c0ccca11d67_5.items, accounted check_6c0ccca11d67_5 e s = true) :=
  confirmed_iff check_6c0ccca11d67_5 e
set_option maxRecDepth 4096 in
example : tests check_6c0ccca11d67_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第七条（节选）　乡镇人民政府、片区管委会负责组织实施下列工作：（一）组建社区居家养老服务中心和养老服务平台，运用养老信息网络开展居家养老服务；（二）指导社区工作委员会（居民委员会）、村民委员会、社区居家养老服务中心及专职养老工作者为老年人服务；（三）落实政府购买服务、设立项目资金、经费补贴等扶持政策措施，引导社会组织参与居家养老服务；（四）支持、引导企事业单位、社会组织和个人参与居家养老服务；（五）探索建立养老服务志愿者活动时间储蓄的互助机制。
列举事项的分项归属
-/
def check_8bd8b17d80c3_7 : Rule :=
  ⟨"乡镇人民政府、片区管委会负责组织实施下列工作：", .candidate, ["组建社区居家养老服务中心和养老服务平台，运用养老信息网络开展居家养老服务", "指导社区工作委员会（居民委员会）、村民委员会、社区居家养老服务中心及专职养老工作者为老年人服务", "落实政府购买服务、设立项目资金、经费补贴等扶持政策措施，引导社会组织参与居家养老服务", "支持、引导企事业单位、社会组织和个人参与居家养老服务", "探索建立养老服务志愿者活动时间储蓄的互助机制"]⟩
theorem rule_8bd8b17d80c3_7 (e : Evidence) :
    confirmed check_8bd8b17d80c3_7 e = true ↔ e.sameCase = true ∧ e.common check_8bd8b17d80c3_7.head = .yes ∧
      (∃ s ∈ check_8bd8b17d80c3_7.items, matched check_8bd8b17d80c3_7 e s = true) ∧
      (requiresAll check_8bd8b17d80c3_7.mode = true → ∀ s ∈ check_8bd8b17d80c3_7.items, accounted check_8bd8b17d80c3_7 e s = true) :=
  confirmed_iff check_8bd8b17d80c3_7 e
set_option maxRecDepth 4096 in
example : tests check_8bd8b17d80c3_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第八条（节选）　社区工作委员会（居民委员会）、村民委员会应发挥民主自治功能，组织社区老年人开展以下活动：（一）开展志愿者服务登记；（二）协助政府做好对辖区内老年人健康状况、家庭情况和服务需求等调查；（三）开展文体娱乐活动。
列举事项的分项归属
-/
def check_8bd8b17d80c3_8 : Rule :=
  ⟨"社区工作委员会（居民委员会）、村民委员会应发挥民主自治功能，组织社区老年人开展以下活动：", .candidate, ["开展志愿者服务登记", "协助政府做好对辖区内老年人健康状况、家庭情况和服务需求等调查", "开展文体娱乐活动"]⟩
theorem rule_8bd8b17d80c3_8 (e : Evidence) :
    confirmed check_8bd8b17d80c3_8 e = true ↔ e.sameCase = true ∧ e.common check_8bd8b17d80c3_8.head = .yes ∧
      (∃ s ∈ check_8bd8b17d80c3_8.items, matched check_8bd8b17d80c3_8 e s = true) ∧
      (requiresAll check_8bd8b17d80c3_8.mode = true → ∀ s ∈ check_8bd8b17d80c3_8.items, accounted check_8bd8b17d80c3_8 e s = true) :=
  confirmed_iff check_8bd8b17d80c3_8 e
set_option maxRecDepth 4096 in
example : tests check_8bd8b17d80c3_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第二十四条（节选）　投资者在高新区投资可采取下列方式：（一）中外合资经营企业；（二）中外合作经营企业；（三）外商独资企业；（四）国内独立经营企业或联合经营企业；（五）补偿贸易和技术先进的加工装配；（六）提供贷款、融资性租赁、设立投资基金；（七）购买高新区企业发行的债券和股票，兴办股份有限公司；受让高新区企业的股权、产权；（八）法律、法规允许的其他方式。
列举事项的分项归属
-/
def check_e0ec2a3c178f_24 : Rule :=
  ⟨"投资者在高新区投资可采取下列方式：", .candidate, ["中外合资经营企业", "中外合作经营企业", "外商独资企业", "国内独立经营企业或联合经营企业", "补偿贸易和技术先进的加工装配", "提供贷款、融资性租赁、设立投资基金", "购买高新区企业发行的债券和股票，兴办股份有限公司；受让高新区企业的股权、产权", "法律、法规允许的其他方式"]⟩
theorem rule_e0ec2a3c178f_24 (e : Evidence) :
    confirmed check_e0ec2a3c178f_24 e = true ↔ e.sameCase = true ∧ e.common check_e0ec2a3c178f_24.head = .yes ∧
      (∃ s ∈ check_e0ec2a3c178f_24.items, matched check_e0ec2a3c178f_24 e s = true) ∧
      (requiresAll check_e0ec2a3c178f_24.mode = true → ∀ s ∈ check_e0ec2a3c178f_24.items, accounted check_e0ec2a3c178f_24 e s = true) :=
  confirmed_iff check_e0ec2a3c178f_24 e
set_option maxRecDepth 4096 in
example : tests check_e0ec2a3c178f_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
