import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第二十九条（节选）　塞北管理区、察北管理区和张家口经济技术开发区依照本条例相关规定，做好本辖区文明行为促进工作。
按明文援引核对办理
-/
def check_29ecb65061d1_29 : Rule :=
  ⟨"塞北管理区、察北管理区和张家口经济技术开发区", "依照", "本条例相关规定", "做好本辖区文明行为促进工作", .direct⟩
theorem rule_29ecb65061d1_29 (e : Evidence) :
    review check_29ecb65061d1_29 e = success check_29ecb65061d1_29.mode ↔
    e.scope check_29ecb65061d1_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_29ecb65061d1_29.authority = .yes ∧ e.version check_29ecb65061d1_29.authority = .yes ∧
    route check_29ecb65061d1_29 e = .yes ∧ e.performed check_29ecb65061d1_29.act = .yes ∧
    e.conformity check_29ecb65061d1_29.authority check_29ecb65061d1_29.act = .yes :=
  success_iff check_29ecb65061d1_29 e
example : tests check_29ecb65061d1_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第四十六条（节选）　察北管理区、塞北管理区和张家口经济开发区，按照本条例规定对辖区内河道和水库进行管理。
按明文援引核对办理
-/
def check_2d43a677dec4_46 : Rule :=
  ⟨"察北管理区、塞北管理区和张家口经济开发区，", "按照", "本条例规定", "对辖区内河道和水库进行管理", .direct⟩
theorem rule_2d43a677dec4_46 (e : Evidence) :
    review check_2d43a677dec4_46 e = success check_2d43a677dec4_46.mode ↔
    e.scope check_2d43a677dec4_46.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2d43a677dec4_46.authority = .yes ∧ e.version check_2d43a677dec4_46.authority = .yes ∧
    route check_2d43a677dec4_46 e = .yes ∧ e.performed check_2d43a677dec4_46.act = .yes ∧
    e.conformity check_2d43a677dec4_46.authority check_2d43a677dec4_46.act = .yes :=
  success_iff check_2d43a677dec4_46 e
example : tests check_2d43a677dec4_46 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第三十条（节选）　鼓励和支持公民、法人和其他组织，对传统文化、艺术、民俗、工艺美术进行挖掘、收集、整理和研究，并按照有关规定设立展示和传习场所，宣传、展示和传习非物质文化遗产代表性项目，鼓励非物质文化遗产相关文化产业发展。
按明文援引核对办理
-/
def check_87f7cfd59687_30 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织，对传统文化、艺术、民俗、工艺美术进行挖掘、收集、整理和研究，并", "按照", "有关规定", "设立展示和传习场所，宣传、展示和传习非物质文化遗产代表性项目，鼓励非物质文化遗产相关文化产业发展", .direct⟩
theorem rule_87f7cfd59687_30 (e : Evidence) :
    review check_87f7cfd59687_30 e = success check_87f7cfd59687_30.mode ↔
    e.scope check_87f7cfd59687_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_87f7cfd59687_30.authority = .yes ∧ e.version check_87f7cfd59687_30.authority = .yes ∧
    route check_87f7cfd59687_30 e = .yes ∧ e.performed check_87f7cfd59687_30.act = .yes ∧
    e.conformity check_87f7cfd59687_30.authority check_87f7cfd59687_30.act = .yes :=
  success_iff check_87f7cfd59687_30 e
example : tests check_87f7cfd59687_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
