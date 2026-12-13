import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第十七条（节选）　城市道路、桥梁、隧道及其附属设施的养护管理，应当符合下列要求：（一）保持设施完好、路面整洁；主干道有盲道、缘石等无障碍设施并保持完好通畅；地名标志等公共标志设置完好、整洁、规范；（二）因工程建设需要占用、挖掘道路，或者跨越、穿越道路架设、增设管线设施，应当按照批准的时间、范围作业并及时恢复原状；（三）桥梁下的空间不得违法开发利用。
逐项要求的履行记录
-/
def check_e574ee3bd24c_17 : Rule :=
  ⟨"城市道路、桥梁、隧道及其附属设施的养护管理，应当符合下列要求：", .duty, ["保持设施完好、路面整洁；主干道有盲道、缘石等无障碍设施并保持完好通畅；地名标志等公共标志设置完好、整洁、规范", "因工程建设需要占用、挖掘道路，或者跨越、穿越道路架设、增设管线设施，应当按照批准的时间、范围作业并及时恢复原状", "桥梁下的空间不得违法开发利用"]⟩
theorem rule_e574ee3bd24c_17 (e : Evidence) :
    confirmed check_e574ee3bd24c_17 e = true ↔ e.sameCase = true ∧ e.common check_e574ee3bd24c_17.head = .yes ∧
      (∃ s ∈ check_e574ee3bd24c_17.items, matched check_e574ee3bd24c_17 e s = true) ∧
      (requiresAll check_e574ee3bd24c_17.mode = true → ∀ s ∈ check_e574ee3bd24c_17.items, accounted check_e574ee3bd24c_17 e s = true) :=
  confirmed_iff check_e574ee3bd24c_17 e
set_option maxRecDepth 4096 in
example : tests check_e574ee3bd24c_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第九条（节选）　申报非遗代表性传承人应当提供下列材料：（一）申请人的基本情况，包括姓名、性别、民族、年龄、文化程度、职业及当前的工作和生活情况等；（二）非遗项目的传承谱系以及申请人的技艺与实践经历；（三）申请人的技艺内容、特点、成果及相关情况的证明材料；（四）申请人持有非遗项目的相关实物、文字和视听影视资料等情况；（五）申请人开展非遗项目传承活动获得的荣誉；（六）同意县级以上人民政府文化行政主管部门使用其申报材料，进行公益性宣传的授权书；（七）接受县级以上人民政府文化行政主管部门和非遗项目保护责任单位的管理，自觉履行项目保护、传承、传播等义务的承诺书；（八）其他有助于说明申请人具有非遗项目代表性和影响力的材料。
逐项要求的履行记录
-/
def check_9cd403870e4a_9 : Rule :=
  ⟨"申报非遗代表性传承人应当提供下列材料：", .duty, ["申请人的基本情况，包括姓名、性别、民族、年龄、文化程度、职业及当前的工作和生活情况等", "非遗项目的传承谱系以及申请人的技艺与实践经历", "申请人的技艺内容、特点、成果及相关情况的证明材料", "申请人持有非遗项目的相关实物、文字和视听影视资料等情况", "申请人开展非遗项目传承活动获得的荣誉", "同意县级以上人民政府文化行政主管部门使用其申报材料，进行公益性宣传的授权书", "接受县级以上人民政府文化行政主管部门和非遗项目保护责任单位的管理，自觉履行项目保护、传承、传播等义务的承诺书", "其他有助于说明申请人具有非遗项目代表性和影响力的材料"]⟩
theorem rule_9cd403870e4a_9 (e : Evidence) :
    confirmed check_9cd403870e4a_9 e = true ↔ e.sameCase = true ∧ e.common check_9cd403870e4a_9.head = .yes ∧
      (∃ s ∈ check_9cd403870e4a_9.items, matched check_9cd403870e4a_9 e s = true) ∧
      (requiresAll check_9cd403870e4a_9.mode = true → ∀ s ∈ check_9cd403870e4a_9.items, accounted check_9cd403870e4a_9 e s = true) :=
  confirmed_iff check_9cd403870e4a_9 e
set_option maxRecDepth 4096 in
example : tests check_9cd403870e4a_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第十八条（节选）　非遗代表性传承人依法享有下列权利：（一）在传承传播展示中享有署名权、表演权；（二）在商业活动中开展传承展示或者向有关单位、组织、社会团体和个人提供传统文化资料及相关服务，享有获得报酬权；（三）保护所代表的非遗项目完整权、修改作品权；（四）对传承的非物质文化遗产及创作作品有展览权、发表权；（五）选择学徒和传承方式；（六）从国家和社会获得帮助和支持；（七）法律法规规定的其他权利。
列举事项的分项归属
-/
def check_9cd403870e4a_18 : Rule :=
  ⟨"非遗代表性传承人依法享有下列权利：", .candidate, ["在传承传播展示中享有署名权、表演权", "在商业活动中开展传承展示或者向有关单位、组织、社会团体和个人提供传统文化资料及相关服务，享有获得报酬权", "保护所代表的非遗项目完整权、修改作品权", "对传承的非物质文化遗产及创作作品有展览权、发表权", "选择学徒和传承方式", "从国家和社会获得帮助和支持", "法律法规规定的其他权利"]⟩
theorem rule_9cd403870e4a_18 (e : Evidence) :
    confirmed check_9cd403870e4a_18 e = true ↔ e.sameCase = true ∧ e.common check_9cd403870e4a_18.head = .yes ∧
      (∃ s ∈ check_9cd403870e4a_18.items, matched check_9cd403870e4a_18 e s = true) ∧
      (requiresAll check_9cd403870e4a_18.mode = true → ∀ s ∈ check_9cd403870e4a_18.items, accounted check_9cd403870e4a_18 e s = true) :=
  confirmed_iff check_9cd403870e4a_18 e
set_option maxRecDepth 4096 in
example : tests check_9cd403870e4a_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
