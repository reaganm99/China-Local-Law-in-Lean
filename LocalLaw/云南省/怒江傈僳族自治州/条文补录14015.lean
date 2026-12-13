import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第十一条（节选）　州、县（市）人民政府应当对濒临消失、传承困难的非物质文化遗产代表性项目，采取下列措施：（一）采用文字、录音、录像、图谱等方式真实、完整记录；（二）征集、收购和保存相关资料、实物，保护相关场所等；（三）对非物质文化遗产代表性项目的代表性传承人年事已高的，及时拍摄其表演、制作等活动的影音资料，认定、建档、建立传承谱系等；（四）通过真人朗读单词、词组、讲故事、日常对话等形式，实地采集并建立真实语言及其转写文本，建立怒江少数民族濒危语言数据库；（五）对传承人给予支持和帮助，帮助其寻找符合传承条件的徒弟，提供必要的传承场所，提供必要经费资助其开展收徒传艺活动等。
按项核对办理要求
-/
def check_008e04bcb31b_11 : Rule :=
  ⟨"州、县（市）人民政府应当对濒临消失、传承困难的非物质文化遗产代表性项目，采取下列措施：", .duty, ["采用文字、录音、录像、图谱等方式真实、完整记录", "征集、收购和保存相关资料、实物，保护相关场所等", "对非物质文化遗产代表性项目的代表性传承人年事已高的，及时拍摄其表演、制作等活动的影音资料，认定、建档、建立传承谱系等", "通过真人朗读单词、词组、讲故事、日常对话等形式，实地采集并建立真实语言及其转写文本，建立怒江少数民族濒危语言数据库", "对传承人给予支持和帮助，帮助其寻找符合传承条件的徒弟，提供必要的传承场所，提供必要经费资助其开展收徒传艺活动等"]⟩
theorem rule_008e04bcb31b_11 (i : Nat) (e : Evidence) :
    review check_008e04bcb31b_11 i e = positive check_008e04bcb31b_11.mode ↔
    e.scope check_008e04bcb31b_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_008e04bcb31b_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_008e04bcb31b_11 i e
example : tests check_008e04bcb31b_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第十二条（节选）　州、县（市）人民政府对存续状态好、有一定消费群体、具有市场潜力和发展优势的非物质文化遗产代表性项目，应当在保持其传统工艺流程整体性和核心技艺真实性的基础上，采取下列措施：（一）制定生产性保护规划和扶持政策；（二）建设生产性保护示范基地；（三）挖掘、记录、整理和研究传统工艺；（四）开展传统技艺类代表性传承人研修研习培训；（五）鼓励、引导社会力量兴办传统工艺企业；（六）支持和指导传承基地、代表性传承人、农户与行业协会、合作社、公司等合作发展相关产业。
按项核对办理要求
-/
def check_008e04bcb31b_12 : Rule :=
  ⟨"州、县（市）人民政府对存续状态好、有一定消费群体、具有市场潜力和发展优势的非物质文化遗产代表性项目，应当在保持其传统工艺流程整体性和核心技艺真实性的基础上，采取下列措施：", .duty, ["制定生产性保护规划和扶持政策", "建设生产性保护示范基地", "挖掘、记录、整理和研究传统工艺", "开展传统技艺类代表性传承人研修研习培训", "鼓励、引导社会力量兴办传统工艺企业", "支持和指导传承基地、代表性传承人、农户与行业协会、合作社、公司等合作发展相关产业"]⟩
theorem rule_008e04bcb31b_12 (i : Nat) (e : Evidence) :
    review check_008e04bcb31b_12 i e = positive check_008e04bcb31b_12.mode ↔
    e.scope check_008e04bcb31b_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_008e04bcb31b_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_008e04bcb31b_12 i e
example : tests check_008e04bcb31b_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第十三条（节选）　州、县（市）人民政府应当对受众广泛、活态传承好的非物质文化遗产代表性项目，采取下列措施：（一）培育或者扶持建设传承基地；（二）提供必要的传承场所；（三）记录、整理、出版有关技艺资料；（四）组织开展研讨、宣传、展示、展演、交流等活动。
按项核对办理要求
-/
def check_008e04bcb31b_13 : Rule :=
  ⟨"州、县（市）人民政府应当对受众广泛、活态传承好的非物质文化遗产代表性项目，采取下列措施：", .duty, ["培育或者扶持建设传承基地", "提供必要的传承场所", "记录、整理、出版有关技艺资料", "组织开展研讨、宣传、展示、展演、交流等活动"]⟩
theorem rule_008e04bcb31b_13 (i : Nat) (e : Evidence) :
    review check_008e04bcb31b_13 i e = positive check_008e04bcb31b_13.mode ↔
    e.scope check_008e04bcb31b_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_008e04bcb31b_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_008e04bcb31b_13 i e
example : tests check_008e04bcb31b_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
