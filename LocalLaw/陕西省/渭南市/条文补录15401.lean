import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第十五条（节选）　北部山区范围下列区域，除国土空间规划确定的城镇开发边界范围外，应当划为核心保护区：（一）自然保护区的核心保护区；（二）饮用水水源一级保护区；（三）自然保护区一般控制区中珍稀濒危野生动物栖息地与其他重要生态功能区集中连片，需要整体性、系统性保护的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_0373655375c3_15 : Rule :=
  ⟨"北部山区范围下列区域，除国土空间规划确定的城镇开发边界范围外，应当划为核心保护区：", .candidate, ["自然保护区的核心保护区", "饮用水水源一级保护区", "自然保护区一般控制区中珍稀濒危野生动物栖息地与其他重要生态功能区集中连片，需要整体性、系统性保护的区域"]⟩
theorem rule_0373655375c3_15 (e : Evidence) :
    confirmed check_0373655375c3_15 e = true ↔ e.sameCase = true ∧ e.common check_0373655375c3_15.head = .yes ∧
      (∃ s ∈ check_0373655375c3_15.items, matched check_0373655375c3_15 e s = true) ∧
      (requiresAll check_0373655375c3_15.mode = true → ∀ s ∈ check_0373655375c3_15.items, accounted check_0373655375c3_15 e s = true) :=
  confirmed_iff check_0373655375c3_15 e
set_option maxRecDepth 4096 in
example : tests check_0373655375c3_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第十三条（节选）　市、县（市、区）人民政府有关部门按照下列规定履行燃煤和工业污染防治相关职责：（一）生态环境行政主管部门负责工业企业大气污染防治的监督管理；（二）发展和改革行政主管部门负责规模以上工业非电煤消费总量控制，协调能源供应，推进天然气产供储销体系建设；（三）行政审批行政主管部门负责依法严格审批高耗能项目；（四）工业和信息化行政主管部门负责落实钢铁、水泥、电解铝、平板玻璃等重点行业产能置换及落后产能淘汰等工作；（五）市场监督管理行政主管部门负责对生产、销售的煤炭、油品、天然气、生物质成型燃料等能源，以及机动车、非道路移动机械的燃料、发动机油、氮氧化物还原剂和其他添加剂的质量实施监督管理。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_baec4ad0fda2_13 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门按照下列规定履行燃煤和工业污染防治相关职责：", .role, ["生态环境行政主管部门负责工业企业大气污染防治的监督管理", "发展和改革行政主管部门负责规模以上工业非电煤消费总量控制，协调能源供应，推进天然气产供储销体系建设", "行政审批行政主管部门负责依法严格审批高耗能项目", "工业和信息化行政主管部门负责落实钢铁、水泥、电解铝、平板玻璃等重点行业产能置换及落后产能淘汰等工作", "市场监督管理行政主管部门负责对生产、销售的煤炭、油品、天然气、生物质成型燃料等能源，以及机动车、非道路移动机械的燃料、发动机油、氮氧化物还原剂和其他添加剂的质量实施监督管理"]⟩
theorem rule_baec4ad0fda2_13 (e : Evidence) :
    confirmed check_baec4ad0fda2_13 e = true ↔ e.sameCase = true ∧ e.common check_baec4ad0fda2_13.head = .yes ∧
      (∃ s ∈ check_baec4ad0fda2_13.items, matched check_baec4ad0fda2_13 e s = true) ∧
      (requiresAll check_baec4ad0fda2_13.mode = true → ∀ s ∈ check_baec4ad0fda2_13.items, accounted check_baec4ad0fda2_13 e s = true) :=
  confirmed_iff check_baec4ad0fda2_13 e
set_option maxRecDepth 4096 in
example : tests check_baec4ad0fda2_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第十九条（节选）　韩城市人民政府应当采取下列措施，完善古城基础和公共服务设施：（一）健全古城地下管网，适度建设通信、供水、供电、供气、供热和污水处理等设施；（二）配套完善教育、医疗、养老、社区服务等公共服务设施；（三）配套建设公共绿地、庭院绿化，改善居住环境；（四）依法规范设置消防、防洪、排涝等设施。
连续编号分项核对·逐项要求的履行记录
-/
def check_8710586137b1_19 : Rule :=
  ⟨"韩城市人民政府应当采取下列措施，完善古城基础和公共服务设施：", .duty, ["健全古城地下管网，适度建设通信、供水、供电、供气、供热和污水处理等设施", "配套完善教育、医疗、养老、社区服务等公共服务设施", "配套建设公共绿地、庭院绿化，改善居住环境", "依法规范设置消防、防洪、排涝等设施"]⟩
theorem rule_8710586137b1_19 (e : Evidence) :
    confirmed check_8710586137b1_19 e = true ↔ e.sameCase = true ∧ e.common check_8710586137b1_19.head = .yes ∧
      (∃ s ∈ check_8710586137b1_19.items, matched check_8710586137b1_19 e s = true) ∧
      (requiresAll check_8710586137b1_19.mode = true → ∀ s ∈ check_8710586137b1_19.items, accounted check_8710586137b1_19 e s = true) :=
  confirmed_iff check_8710586137b1_19 e
set_option maxRecDepth 4096 in
example : tests check_8710586137b1_19 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
