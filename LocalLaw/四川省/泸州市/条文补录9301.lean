import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第五十一条（节选）　鼓励、支持单位和个人依法投资，参与历史风貌建筑和历史风貌建筑区的保护利用和修复重建，开展下列有利于历史文化保护和传播的项目和活动：（一）传统文化研究;（二）兴建博物馆、民俗客栈;（三）传统手工作坊、民间工艺及旅游产品制作和经营;（四）传统饮食文化研究和开发经营;（五）传统娱乐业及民间艺术表演活动;（六）民间工艺品开发、收藏、展示、交易活动；（七）其他与保护要求相适应的特色经营活动。
按项核对政策支持
-/
def check_05671ee0ffd9_51 : Rule :=
  ⟨"鼓励、支持单位和个人依法投资，参与历史风貌建筑和历史风貌建筑区的保护利用和修复重建，开展下列有利于历史文化保护和传播的项目和活动：", .support, ["传统文化研究", "兴建博物馆、民俗客栈", "传统手工作坊、民间工艺及旅游产品制作和经营", "传统饮食文化研究和开发经营", "传统娱乐业及民间艺术表演活动", "民间工艺品开发、收藏、展示、交易活动", "其他与保护要求相适应的特色经营活动"]⟩
theorem rule_05671ee0ffd9_51 (i : Nat) (e : Evidence) :
    review check_05671ee0ffd9_51 i e = positive check_05671ee0ffd9_51.mode ↔
    e.scope check_05671ee0ffd9_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_05671ee0ffd9_51 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_05671ee0ffd9_51 i e
example : tests check_05671ee0ffd9_51 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第十一条（节选）　市、县（区）人民政府应当按照全国文明城市和国家卫生城市的标准，科学规划、合理布局，建设完善下列设施：（一）道路、桥梁和交通标志标线等交通设施;（二）人行横道、过街天桥、地下通道、绿化照明和停车场（位）等市政设施;（三）盲道、坡道、厕位、残疾人专用停车泊位和电梯等无障碍设施;（四）商场、超市、农贸市场和集市市场等生活设施;（五）公共厕所、垃圾存放清运和污水收集处理等环卫设施;（六）体育场（馆）、图书馆和影剧院等公共文化设施；（七）公园、广场等休闲娱乐设施;（八）行政区划、自然地理、住宅小区、街道、楼栋和门牌等地名标志设施;（九）广告栏、宣传栏等广告宣传设施;（十）其他与文明行为促进有关的设施。
按项核对办理要求
-/
def check_7271edafc76c_11 : Rule :=
  ⟨"市、县（区）人民政府应当按照全国文明城市和国家卫生城市的标准，科学规划、合理布局，建设完善下列设施：", .duty, ["道路、桥梁和交通标志标线等交通设施", "人行横道、过街天桥、地下通道、绿化照明和停车场（位）等市政设施", "盲道、坡道、厕位、残疾人专用停车泊位和电梯等无障碍设施", "商场、超市、农贸市场和集市市场等生活设施", "公共厕所、垃圾存放清运和污水收集处理等环卫设施", "体育场（馆）、图书馆和影剧院等公共文化设施", "公园、广场等休闲娱乐设施", "行政区划、自然地理、住宅小区、街道、楼栋和门牌等地名标志设施", "广告栏、宣传栏等广告宣传设施", "其他与文明行为促进有关的设施"]⟩
theorem rule_7271edafc76c_11 (i : Nat) (e : Evidence) :
    review check_7271edafc76c_11 i e = positive check_7271edafc76c_11.mode ↔
    e.scope check_7271edafc76c_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7271edafc76c_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7271edafc76c_11 i e
example : tests check_7271edafc76c_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第十五条（节选）　市、县人民政府住房城乡建设主管部门应当会同同级自然资源和规划主管部门，组织相关部门和专家对下列建设项目的海绵城市初步设计方案进行论证：（一）国家、省、市级重点建设项目；（二）对排水流域影响重大的河、湖、渠、公园、绿地的建设项目；（三）对原有自然生态、地形地貌影响较大的建设项目；（四）占地面积超过5公顷的建设项目。
按项核对办理要求
-/
def check_23566d75acb0_15 : Rule :=
  ⟨"市、县人民政府住房城乡建设主管部门应当会同同级自然资源和规划主管部门，组织相关部门和专家对下列建设项目的海绵城市初步设计方案进行论证：", .duty, ["国家、省、市级重点建设项目", "对排水流域影响重大的河、湖、渠、公园、绿地的建设项目", "对原有自然生态、地形地貌影响较大的建设项目", "占地面积超过5公顷的建设项目"]⟩
theorem rule_23566d75acb0_15 (i : Nat) (e : Evidence) :
    review check_23566d75acb0_15 i e = positive check_23566d75acb0_15.mode ↔
    e.scope check_23566d75acb0_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_23566d75acb0_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_23566d75acb0_15 i e
example : tests check_23566d75acb0_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
