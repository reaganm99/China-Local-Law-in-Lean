import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第八条（节选）　州人民政府承担三海保护管理的主体责任，州水行政主管部门具体负责三海的保护管理工作，履行下列职责：（一）宣传贯彻有关法律法规和本条例；（二）实施三海保护管理规划、年度计划、保护管理措施；（三）负责三海水资源调度；（四）组织开展三海水生生物资源调查并建立档案；（五）实施渔业捕捞许可；（六）实施非机动船舶入湖许可，负责登记和检验船舶；（七）配合有关部门建立水质监测、预警制度；（八）对保护管理范围内的公共服务设施建设以及科学考察、影视拍摄、旅游服务等活动进行审查；（九）依法收取相关规费；（十）按照批准的范围和权限，相对集中行使部分行政处罚权；（十一）其他三海保护管理的相关职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_edd8197f25fa_8 : Rule :=
  ⟨"州人民政府承担三海保护管理的主体责任，州水行政主管部门具体负责三海的保护管理工作，履行下列职责：", .role, ["宣传贯彻有关法律法规和本条例", "实施三海保护管理规划、年度计划、保护管理措施", "负责三海水资源调度", "组织开展三海水生生物资源调查并建立档案", "实施渔业捕捞许可", "实施非机动船舶入湖许可，负责登记和检验船舶", "配合有关部门建立水质监测、预警制度", "对保护管理范围内的公共服务设施建设以及科学考察、影视拍摄、旅游服务等活动进行审查", "依法收取相关规费", "按照批准的范围和权限，相对集中行使部分行政处罚权", "其他三海保护管理的相关职责"]⟩
theorem rule_edd8197f25fa_8 (e : Evidence) :
    confirmed check_edd8197f25fa_8 e = true ↔ e.sameCase = true ∧ e.common check_edd8197f25fa_8.head = .yes ∧
      (∃ s ∈ check_edd8197f25fa_8.items, matched check_edd8197f25fa_8 e s = true) ∧
      (requiresAll check_edd8197f25fa_8.mode = true → ∀ s ∈ check_edd8197f25fa_8.items, accounted check_edd8197f25fa_8 e s = true) :=
  confirmed_iff check_edd8197f25fa_8 e
set_option maxRecDepth 4096 in
example : tests check_edd8197f25fa_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第十六条（节选）　三海保护管理范围内从事生产、经营活动的单位和个人应当采取下列措施，防治水体污染：（一）采取净化、无害化、回收利用等方式对生产废水进行处理，提升废水循环比例，实现达标排放；（二）制定应对水污染事件的应急预案；（三）造成环境污染的，应当主动报告并采取补救措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_edd8197f25fa_16 : Rule :=
  ⟨"三海保护管理范围内从事生产、经营活动的单位和个人应当采取下列措施，防治水体污染：", .duty, ["采取净化、无害化、回收利用等方式对生产废水进行处理，提升废水循环比例，实现达标排放", "制定应对水污染事件的应急预案", "造成环境污染的，应当主动报告并采取补救措施"]⟩
theorem rule_edd8197f25fa_16 (e : Evidence) :
    confirmed check_edd8197f25fa_16 e = true ↔ e.sameCase = true ∧ e.common check_edd8197f25fa_16.head = .yes ∧
      (∃ s ∈ check_edd8197f25fa_16.items, matched check_edd8197f25fa_16 e s = true) ∧
      (requiresAll check_edd8197f25fa_16.mode = true → ∀ s ∈ check_edd8197f25fa_16.items, accounted check_edd8197f25fa_16 e s = true) :=
  confirmed_iff check_edd8197f25fa_16 e
set_option maxRecDepth 4096 in
example : tests check_edd8197f25fa_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第六条（节选）　自治州、县级人民政府民政部门负责留守儿童关爱保护日常工作，履行下列职责：（一）建立留守儿童动态管理机制，组织做好留守儿童信息收集、录入、管理等工作；（二）研究拟订留守儿童关爱保护工作计划、制定工作措施、提出工作建议；（三）组织协调和指导留守儿童关爱保护工作，推动各部门联动协作；（四）加强留守儿童关爱保护政策衔接和工作对接，完善关爱服务体系，健全救助保护机制；（五）督促检查留守儿童关爱保护工作的落实，通报工作情况；（六）其他留守儿童关爱保护的相关职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_641f3b59ba48_6 : Rule :=
  ⟨"自治州、县级人民政府民政部门负责留守儿童关爱保护日常工作，履行下列职责：", .role, ["建立留守儿童动态管理机制，组织做好留守儿童信息收集、录入、管理等工作", "研究拟订留守儿童关爱保护工作计划、制定工作措施、提出工作建议", "组织协调和指导留守儿童关爱保护工作，推动各部门联动协作", "加强留守儿童关爱保护政策衔接和工作对接，完善关爱服务体系，健全救助保护机制", "督促检查留守儿童关爱保护工作的落实，通报工作情况", "其他留守儿童关爱保护的相关职责"]⟩
theorem rule_641f3b59ba48_6 (e : Evidence) :
    confirmed check_641f3b59ba48_6 e = true ↔ e.sameCase = true ∧ e.common check_641f3b59ba48_6.head = .yes ∧
      (∃ s ∈ check_641f3b59ba48_6.items, matched check_641f3b59ba48_6 e s = true) ∧
      (requiresAll check_641f3b59ba48_6.mode = true → ∀ s ∈ check_641f3b59ba48_6.items, accounted check_641f3b59ba48_6 e s = true) :=
  confirmed_iff check_641f3b59ba48_6 e
set_option maxRecDepth 4096 in
example : tests check_641f3b59ba48_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第十三条（节选）　州、县（市）人民政府文化行政主管部门负责非遗代表性传承人的保护工作，其职责是：（一）宣传贯彻本条例和有关法律法规；（二）制定非遗代表性传承人保护规划、计划；（三）建立非遗代表性传承人档案及相关数据库；（四）负责非遗代表性传承人队伍建设和管理；（五）组织非遗代表性传承人学习、交流和培训；（六）加强非物质文化遗产传承场所建设；（七）组织和支持非遗代表性传承人开展非物质文化遗产传承与传播活动；（八）管理非遗代表性传承人保护专项经费并监督使用；（九）特定非物质文化遗产技艺的保密工作；（十）开展与非遗代表性传承人保护相关的其他工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_9cd403870e4a_13 : Rule :=
  ⟨"州、县（市）人民政府文化行政主管部门负责非遗代表性传承人的保护工作，其职责是：", .role, ["宣传贯彻本条例和有关法律法规", "制定非遗代表性传承人保护规划、计划", "建立非遗代表性传承人档案及相关数据库", "负责非遗代表性传承人队伍建设和管理", "组织非遗代表性传承人学习、交流和培训", "加强非物质文化遗产传承场所建设", "组织和支持非遗代表性传承人开展非物质文化遗产传承与传播活动", "管理非遗代表性传承人保护专项经费并监督使用", "特定非物质文化遗产技艺的保密工作", "开展与非遗代表性传承人保护相关的其他工作"]⟩
theorem rule_9cd403870e4a_13 (e : Evidence) :
    confirmed check_9cd403870e4a_13 e = true ↔ e.sameCase = true ∧ e.common check_9cd403870e4a_13.head = .yes ∧
      (∃ s ∈ check_9cd403870e4a_13.items, matched check_9cd403870e4a_13 e s = true) ∧
      (requiresAll check_9cd403870e4a_13.mode = true → ∀ s ∈ check_9cd403870e4a_13.items, accounted check_9cd403870e4a_13 e s = true) :=
  confirmed_iff check_9cd403870e4a_13 e
set_option maxRecDepth 4096 in
example : tests check_9cd403870e4a_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第十四条（节选）　非遗项目保护责任单位在州、县（市）人民政府文化行政主管部门指导监督下，开展非遗项目及其代表性传承人保护工作，其职责是：（一）非遗项目的收集、挖掘、整理；（二）开展非物质文化遗产调查研究，对濒危非遗项目进行抢救性记录；（三）为非遗代表性传承人开展相关活动提供必要条件；（四）推荐非遗代表性传承人；（五）组织非遗代表性传承人开展传承传播活动，对非遗代表性传承人的传习活动进行指导、检查和评估；（六）采取文字、图片、录音、录像（声音、影像）等方式，记录非遗代表性传承人的技艺、作品；（七）培养非遗项目后继传承人才；（八）建立非遗代表性传承人信息数据库并及时更新信息。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_9cd403870e4a_14 : Rule :=
  ⟨"非遗项目保护责任单位在州、县（市）人民政府文化行政主管部门指导监督下，开展非遗项目及其代表性传承人保护工作，其职责是：", .role, ["非遗项目的收集、挖掘、整理", "开展非物质文化遗产调查研究，对濒危非遗项目进行抢救性记录", "为非遗代表性传承人开展相关活动提供必要条件", "推荐非遗代表性传承人", "组织非遗代表性传承人开展传承传播活动，对非遗代表性传承人的传习活动进行指导、检查和评估", "采取文字、图片、录音、录像（声音、影像）等方式，记录非遗代表性传承人的技艺、作品", "培养非遗项目后继传承人才", "建立非遗代表性传承人信息数据库并及时更新信息"]⟩
theorem rule_9cd403870e4a_14 (e : Evidence) :
    confirmed check_9cd403870e4a_14 e = true ↔ e.sameCase = true ∧ e.common check_9cd403870e4a_14.head = .yes ∧
      (∃ s ∈ check_9cd403870e4a_14.items, matched check_9cd403870e4a_14 e s = true) ∧
      (requiresAll check_9cd403870e4a_14.mode = true → ∀ s ∈ check_9cd403870e4a_14.items, accounted check_9cd403870e4a_14 e s = true) :=
  confirmed_iff check_9cd403870e4a_14 e
set_option maxRecDepth 4096 in
example : tests check_9cd403870e4a_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
