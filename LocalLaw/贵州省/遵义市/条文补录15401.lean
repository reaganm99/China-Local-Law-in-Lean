import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第四十一条（节选）　鼓励和支持单位、个人以下列方式参与历史文化名城的保护和利用：（一）设立民间博物馆、陈列馆、纪念馆；（二）开展地方传统文化研究、民间艺术表演活动；（三）展示、经营传统手工业；（四）设置非物质文化遗产大师工作室、传习所等；（五）开办文化客栈；（六）开发文化创意产品，打造文化创意品牌；（七）其他保护性利用活动。
连续编号分项核对·列举事项的分项归属
-/
def check_44cd8f29d895_41 : Rule :=
  ⟨"鼓励和支持单位、个人以下列方式参与历史文化名城的保护和利用：", .candidate, ["设立民间博物馆、陈列馆、纪念馆", "开展地方传统文化研究、民间艺术表演活动", "展示、经营传统手工业", "设置非物质文化遗产大师工作室、传习所等", "开办文化客栈", "开发文化创意产品，打造文化创意品牌", "其他保护性利用活动"]⟩
theorem rule_44cd8f29d895_41 (e : Evidence) :
    confirmed check_44cd8f29d895_41 e = true ↔ e.sameCase = true ∧ e.common check_44cd8f29d895_41.head = .yes ∧
      (∃ s ∈ check_44cd8f29d895_41.items, matched check_44cd8f29d895_41 e s = true) ∧
      (requiresAll check_44cd8f29d895_41.mode = true → ∀ s ∈ check_44cd8f29d895_41.items, accounted check_44cd8f29d895_41 e s = true) :=
  confirmed_iff check_44cd8f29d895_41 e
set_option maxRecDepth 4096 in
example : tests check_44cd8f29d895_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第二十四条（节选）　同时满足下列条件的，属于尚可采取改正措施消除对规划实施影响的情形：（一）违法建设位于城乡规划确定的建设用地范围内，且不影响近期建设规划和控制性详细规划实施；（二）违法建设不危害公共卫生、公共安全，不影响基础设施和公共服务设施正常运行；（三）违法建设不违反城乡规划确定的自然与历史文化资源保护要求；（四）违法建设没有引起相邻纠纷和不良社会影响或者相邻纠纷和不良社会影响可以消除；（五）违法建设经过改正后符合规划要求。
连续编号分项核对·列举事项的分项归属
-/
def check_a47651b214d0_24 : Rule :=
  ⟨"同时满足下列条件的，属于尚可采取改正措施消除对规划实施影响的情形：", .candidate, ["违法建设位于城乡规划确定的建设用地范围内，且不影响近期建设规划和控制性详细规划实施", "违法建设不危害公共卫生、公共安全，不影响基础设施和公共服务设施正常运行", "违法建设不违反城乡规划确定的自然与历史文化资源保护要求", "违法建设没有引起相邻纠纷和不良社会影响或者相邻纠纷和不良社会影响可以消除", "违法建设经过改正后符合规划要求"]⟩
theorem rule_a47651b214d0_24 (e : Evidence) :
    confirmed check_a47651b214d0_24 e = true ↔ e.sameCase = true ∧ e.common check_a47651b214d0_24.head = .yes ∧
      (∃ s ∈ check_a47651b214d0_24.items, matched check_a47651b214d0_24 e s = true) ∧
      (requiresAll check_a47651b214d0_24.mode = true → ∀ s ∈ check_a47651b214d0_24.items, accounted check_a47651b214d0_24 e s = true) :=
  confirmed_iff check_a47651b214d0_24 e
set_option maxRecDepth 4096 in
example : tests check_a47651b214d0_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
