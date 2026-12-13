import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第二十三条（节选）　历史城区的保护利用应当符合保护规划要求，并遵守下列规定：（一）保持历史城区整体格局，保护湘江河及堤岸和凤凰山、府后山、老鸦山山体生态环境；（二）控制传统街巷的尺度、体量与建筑肌理，保护好具有特点的树木、古井、围墙、铺地、街道等；（三）保持视线通廊的通畅性，控制沿线风貌景观和建筑高度；（四）广场、人行道、街巷的地面铺装采用体现传统风貌的建筑材料及形式；（五）不得新建架空线路，具备合并入地条件的同类管线应当合并入地；（六）不得新增工业、仓储用地；（七）不得违反规划新建、改建、扩建建（构）筑物；（八）法律、法规规定的其他要求。
逐项履行和适用性核对
-/
def check_44cd8f29d895_23 : Rule :=
  ⟨"历史城区的保护利用应当符合保护规划要求，并遵守下列规定：", .joint, "保持历史城区整体格局，保护湘江河及堤岸和凤凰山、府后山、老鸦山山体生态环境", "控制传统街巷的尺度、体量与建筑肌理，保护好具有特点的树木、古井、围墙、铺地、街道等", ["保持视线通廊的通畅性，控制沿线风貌景观和建筑高度",
   "广场、人行道、街巷的地面铺装采用体现传统风貌的建筑材料及形式",
   "不得新建架空线路，具备合并入地条件的同类管线应当合并入地",
   "不得新增工业、仓储用地",
   "不得违反规划新建、改建、扩建建（构）筑物",
   "法律、法规规定的其他要求"]⟩
theorem rule_44cd8f29d895_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_44cd8f29d895_23 s xs = hit check_44cd8f29d895_23.mode ↔
      s = .yes ∧ xs.length = count check_44cd8f29d895_23 ∧ witness check_44cd8f29d895_23.mode ∈ xs :=
  hit_iff check_44cd8f29d895_23 s xs
example : tests check_44cd8f29d895_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第二十四条（节选）　历史文化街区、名镇、名村的保护，应当符合保护规划，并遵守下列规定：（一）控制周边的景观环境，保持原有的空间格局与尺度，不得改变街巷肌理；（二）保持保护范围内建（构）筑物原有的高度、体量、风格及色彩等；（三）核心保护范围内，除新建、扩建必要的基础设施和公共服务设施外，不得新建、扩建建（构）筑物；（四）建设控制地带内，新建、改建、扩建建（构）筑物应当符合历史文化街区、名镇、名村的风貌保护和视觉景观要求，其高度、形式、体量、色彩和风格应当与历史文化街区、名镇、名村的风貌特色相协调；（五）保持历史文化街区内部道路通畅，倡导慢行交通，设立步行道路，严格限制机动车进入街区核心保护范围；（六）法律、法规规定的其他要求。
逐项履行和适用性核对
-/
def check_44cd8f29d895_24 : Rule :=
  ⟨"历史文化街区、名镇、名村的保护，应当符合保护规划，并遵守下列规定：", .joint, "控制周边的景观环境，保持原有的空间格局与尺度，不得改变街巷肌理", "保持保护范围内建（构）筑物原有的高度、体量、风格及色彩等", ["核心保护范围内，除新建、扩建必要的基础设施和公共服务设施外，不得新建、扩建建（构）筑物",
   "建设控制地带内，新建、改建、扩建建（构）筑物应当符合历史文化街区、名镇、名村的风貌保护和视觉景观要求，其高度、形式、体量、色彩和风格应当与历史文化街区、名镇、名村的风貌特色相协调",
   "保持历史文化街区内部道路通畅，倡导慢行交通，设立步行道路，严格限制机动车进入街区核心保护范围",
   "法律、法规规定的其他要求"]⟩
theorem rule_44cd8f29d895_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_44cd8f29d895_24 s xs = hit check_44cd8f29d895_24.mode ↔
      s = .yes ∧ xs.length = count check_44cd8f29d895_24 ∧ witness check_44cd8f29d895_24.mode ∈ xs :=
  hit_iff check_44cd8f29d895_24 s xs
example : tests check_44cd8f29d895_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第九条（节选）　餐饮服务经营者应当建立健全制止餐饮浪费制度，执行国家、地方和行业有关标准，自觉遵守下列规定：（一）在餐饮服务场所醒目位置设置制止餐饮浪费标识标牌，开展制止餐饮浪费行为的宣传；（二）明示收费标准，不得设置最低消费额；（三）充实菜单信息，如实标注餐品主要原料名称、规格、参考份量、口味等内容；（四）提示消费者适量点餐、取餐，不得诱导、误导消费者过量点餐；（五）主动提醒、劝导明显过量点餐、取餐的行为；（六）配备公勺公筷，主动提示消费者餐后打包，提供安全、卫生、环保、便携的打包餐具；（七）根据消费者需求提供半份、小份、小量组合等不同规格、不同份量的菜品、主食和饮品，实行半份半价、小份适价的经营方式；（八）加强食品原材料采购、储存管理，定期对厨余垃圾进行统计分析，改进配餐、加工、烹制工艺，提升原材料利用率。
逐项履行和适用性核对
-/
def check_ae4a7c487d4c_9 : Rule :=
  ⟨"餐饮服务经营者应当建立健全制止餐饮浪费制度，执行国家、地方和行业有关标准，自觉遵守下列规定：", .joint, "在餐饮服务场所醒目位置设置制止餐饮浪费标识标牌，开展制止餐饮浪费行为的宣传", "明示收费标准，不得设置最低消费额", ["充实菜单信息，如实标注餐品主要原料名称、规格、参考份量、口味等内容",
   "提示消费者适量点餐、取餐，不得诱导、误导消费者过量点餐",
   "主动提醒、劝导明显过量点餐、取餐的行为",
   "配备公勺公筷，主动提示消费者餐后打包，提供安全、卫生、环保、便携的打包餐具",
   "根据消费者需求提供半份、小份、小量组合等不同规格、不同份量的菜品、主食和饮品，实行半份半价、小份适价的经营方式",
   "加强食品原材料采购、储存管理，定期对厨余垃圾进行统计分析，改进配餐、加工、烹制工艺，提升原材料利用率"]⟩
theorem rule_ae4a7c487d4c_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ae4a7c487d4c_9 s xs = hit check_ae4a7c487d4c_9.mode ↔
      s = .yes ∧ xs.length = count check_ae4a7c487d4c_9 ∧ witness check_ae4a7c487d4c_9.mode ∈ xs :=
  hit_iff check_ae4a7c487d4c_9 s xs
example : tests check_ae4a7c487d4c_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
