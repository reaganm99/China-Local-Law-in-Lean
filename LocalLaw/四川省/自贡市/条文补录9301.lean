import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第二十二条（节选）　施工单位应当按照下列规定，合理布置施工现场：（一）明确划分施工作业区、临时办公区和生活区；（二）使用警示分隔线、引导线、进入标识等明显的分区标识，对出入口、主要通道、材料堆放区域进行标识；（三）设置排水设施，保证排水畅通，避免施工现场大面积积水。
按项核对办理要求
-/
def check_873902405857_22 : Rule :=
  ⟨"施工单位应当按照下列规定，合理布置施工现场：", .duty, ["明确划分施工作业区、临时办公区和生活区", "使用警示分隔线、引导线、进入标识等明显的分区标识，对出入口、主要通道、材料堆放区域进行标识", "设置排水设施，保证排水畅通，避免施工现场大面积积水"]⟩
theorem rule_873902405857_22 (i : Nat) (e : Evidence) :
    review check_873902405857_22 i e = positive check_873902405857_22.mode ↔
    e.scope check_873902405857_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_873902405857_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_873902405857_22 i e
example : tests check_873902405857_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第十二条（节选）　市、县级人民政府文化主管部门应当会同有关部门采取下列措施，对列入保护名录的彩灯文化资源进行保护：（一）对遗址、遗迹和建（构）筑物，应当依法划定保护范围，设立保护标志，健全保护管理制度；（二）对优秀彩灯作品和其他实物，应当做好保管、展示、研究、交流工作；（三）对反映彩灯文化的文献资料和文化艺术作品，应当做好整理、研究、修订、出版工作；（四）对彩灯文化民俗活动和彩灯传统制作技艺，应当组织采用活态演示、口述实录等方法，运用文字、图片、影像、数字化多媒体等方式进行记录、整理、建档、利用；（五）其他有利于彩灯文化保护的措施。
按项核对办理要求
-/
def check_0c4a4018ba94_12 : Rule :=
  ⟨"市、县级人民政府文化主管部门应当会同有关部门采取下列措施，对列入保护名录的彩灯文化资源进行保护：", .duty, ["对遗址、遗迹和建（构）筑物，应当依法划定保护范围，设立保护标志，健全保护管理制度", "对优秀彩灯作品和其他实物，应当做好保管、展示、研究、交流工作", "对反映彩灯文化的文献资料和文化艺术作品，应当做好整理、研究、修订、出版工作", "对彩灯文化民俗活动和彩灯传统制作技艺，应当组织采用活态演示、口述实录等方法，运用文字、图片、影像、数字化多媒体等方式进行记录、整理、建档、利用", "其他有利于彩灯文化保护的措施"]⟩
theorem rule_0c4a4018ba94_12 (i : Nat) (e : Evidence) :
    review check_0c4a4018ba94_12 i e = positive check_0c4a4018ba94_12.mode ↔
    e.scope check_0c4a4018ba94_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c4a4018ba94_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0c4a4018ba94_12 i e
example : tests check_0c4a4018ba94_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第二十三条（节选）　市、县级人民政府应当科学规划、合理布局、建设完善下列设施设备：（一）道路、桥梁、过街天桥、地下通道、停车场（位）、交通标志标线等交通设施；（二）农贸市场、公园、广场、公共卫生间等基础设施；（三）盲道、坡道、无障碍厕位、残疾人专用停车泊位、电梯等无障碍设施；（四）垃圾分类、收集、转运、处理以及污水收集处理等设施；（五）行政区域界位、城镇街巷、居民区、楼、院、自然村等地名标志设施；（六）广告栏、宣传栏等宣传设施；（七）其他与文明行为促进有关的公益设施。
按项核对办理要求
-/
def check_268e43b731d9_23 : Rule :=
  ⟨"市、县级人民政府应当科学规划、合理布局、建设完善下列设施设备：", .duty, ["道路、桥梁、过街天桥、地下通道、停车场（位）、交通标志标线等交通设施", "农贸市场、公园、广场、公共卫生间等基础设施", "盲道、坡道、无障碍厕位、残疾人专用停车泊位、电梯等无障碍设施", "垃圾分类、收集、转运、处理以及污水收集处理等设施", "行政区域界位、城镇街巷、居民区、楼、院、自然村等地名标志设施", "广告栏、宣传栏等宣传设施", "其他与文明行为促进有关的公益设施"]⟩
theorem rule_268e43b731d9_23 (i : Nat) (e : Evidence) :
    review check_268e43b731d9_23 i e = positive check_268e43b731d9_23.mode ↔
    e.scope check_268e43b731d9_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_268e43b731d9_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_268e43b731d9_23 i e
example : tests check_268e43b731d9_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
