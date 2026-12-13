import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第十四条（节选）　历史文化街区、历史文化名镇、历史文化名村的保护范围包括核心保护范围、建设控制地带，在保护范围内的建设活动应当遵循以下规定：（一）在核心保护范围内，除新增必要的公共基础设施和公共服务设施外，不得进行新建、扩建活动；确需新建、扩建的，应当报城乡规划主管部门批准，城乡规划主管部门在批准之前应当征求文物主管部门的意见；（二）在建设控制地带进行建设活动，应当符合保护规划确定的建筑控制要求，应当维护传统格局，延续历史风貌，在高度、体量、色彩等方面与历史风貌相协调。
逐项要求的履行记录
-/
def check_a45f5beba1f6_14 : Rule :=
  ⟨"历史文化街区、历史文化名镇、历史文化名村的保护范围包括核心保护范围、建设控制地带，在保护范围内的建设活动应当遵循以下规定：", .duty, ["在核心保护范围内，除新增必要的公共基础设施和公共服务设施外，不得进行新建、扩建活动；确需新建、扩建的，应当报城乡规划主管部门批准，城乡规划主管部门在批准之前应当征求文物主管部门的意见", "在建设控制地带进行建设活动，应当符合保护规划确定的建筑控制要求，应当维护传统格局，延续历史风貌，在高度、体量、色彩等方面与历史风貌相协调"]⟩
theorem rule_a45f5beba1f6_14 (e : Evidence) :
    confirmed check_a45f5beba1f6_14 e = true ↔ e.sameCase = true ∧ e.common check_a45f5beba1f6_14.head = .yes ∧
      (∃ s ∈ check_a45f5beba1f6_14.items, matched check_a45f5beba1f6_14 e s = true) ∧
      (requiresAll check_a45f5beba1f6_14.mode = true → ∀ s ∈ check_a45f5beba1f6_14.items, accounted check_a45f5beba1f6_14 e s = true) :=
  confirmed_iff check_a45f5beba1f6_14 e
set_option maxRecDepth 4096 in
example : tests check_a45f5beba1f6_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第二十四条（节选）　在公共秩序方面，重点治理下列不文明行为：（一）从建筑物中向外抛掷物品；（二）在公共场所开展商业促销、跳广场舞、打陀螺、唱歌、露天演出等活动，未采取有效措施造成噪声污染，干扰周围生活环境；（三）以谩骂、起哄、喝倒彩等不文明方式扰乱文化、体育等大型群众性活动秩序；（四）酒后在公共场所大吵大闹、寻衅滋事；（五）刻划、涂污或者以其他方式损坏文物古迹、旅游设施及其他公共设施。
列举事项的分项归属
-/
def check_3ac8cd2d41a5_24 : Rule :=
  ⟨"在公共秩序方面，重点治理下列不文明行为：", .candidate, ["从建筑物中向外抛掷物品", "在公共场所开展商业促销、跳广场舞、打陀螺、唱歌、露天演出等活动，未采取有效措施造成噪声污染，干扰周围生活环境", "以谩骂、起哄、喝倒彩等不文明方式扰乱文化、体育等大型群众性活动秩序", "酒后在公共场所大吵大闹、寻衅滋事", "刻划、涂污或者以其他方式损坏文物古迹、旅游设施及其他公共设施"]⟩
theorem rule_3ac8cd2d41a5_24 (e : Evidence) :
    confirmed check_3ac8cd2d41a5_24 e = true ↔ e.sameCase = true ∧ e.common check_3ac8cd2d41a5_24.head = .yes ∧
      (∃ s ∈ check_3ac8cd2d41a5_24.items, matched check_3ac8cd2d41a5_24 e s = true) ∧
      (requiresAll check_3ac8cd2d41a5_24.mode = true → ∀ s ∈ check_3ac8cd2d41a5_24.items, accounted check_3ac8cd2d41a5_24 e s = true) :=
  confirmed_iff check_3ac8cd2d41a5_24 e
set_option maxRecDepth 4096 in
example : tests check_3ac8cd2d41a5_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《永州市舜帝陵保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93
原文节选
第三条（节选）　舜帝陵保护对象包括：（一）舜帝庙遗址地上与地下建筑遗迹和附属文物；（二）九嶷山舜帝陵陵体和墓碑“帝舜有虞氏之陵”；（三）抚瑶颂碑、清朝祭祀碑、“奉宪禁采”碑、玉琯岩摩崖石刻，题词碑、追思敬悼文碑、公祭祭文碑等碑刻；（四）午门、拜殿、正殿、寝殿、钟楼、鼓楼，祭祀大殿（山门）、角楼、厢房、连廊等关联文物及标志性建筑；（五）文物藏品和重要文献资料；（六）保护范围和建设控制地带内的古树名木、山体、水系等自然环境；（七）舜帝祭典等非物质文化遗产；（八）其他具有保护价值的文化遗产和环境、历史风貌。
列举事项的分项归属
-/
def check_cf17ff6df55b_3 : Rule :=
  ⟨"舜帝陵保护对象包括：", .candidate, ["舜帝庙遗址地上与地下建筑遗迹和附属文物", "九嶷山舜帝陵陵体和墓碑“帝舜有虞氏之陵”", "抚瑶颂碑、清朝祭祀碑、“奉宪禁采”碑、玉琯岩摩崖石刻，题词碑、追思敬悼文碑、公祭祭文碑等碑刻", "午门、拜殿、正殿、寝殿、钟楼、鼓楼，祭祀大殿（山门）、角楼、厢房、连廊等关联文物及标志性建筑", "文物藏品和重要文献资料", "保护范围和建设控制地带内的古树名木、山体、水系等自然环境", "舜帝祭典等非物质文化遗产", "其他具有保护价值的文化遗产和环境、历史风貌"]⟩
theorem rule_cf17ff6df55b_3 (e : Evidence) :
    confirmed check_cf17ff6df55b_3 e = true ↔ e.sameCase = true ∧ e.common check_cf17ff6df55b_3.head = .yes ∧
      (∃ s ∈ check_cf17ff6df55b_3.items, matched check_cf17ff6df55b_3 e s = true) ∧
      (requiresAll check_cf17ff6df55b_3.mode = true → ∀ s ∈ check_cf17ff6df55b_3.items, accounted check_cf17ff6df55b_3 e s = true) :=
  confirmed_iff check_cf17ff6df55b_3 e
set_option maxRecDepth 4096 in
example : tests check_cf17ff6df55b_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
