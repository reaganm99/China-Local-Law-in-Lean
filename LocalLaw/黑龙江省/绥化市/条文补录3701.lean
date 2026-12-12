import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第二十四条（节选）　立法规划和立法计划需要调整的，应当由常务委员会法制工作机构提出，提请主任会议研究决定。
条件履责分支核对
-/
def check_6afa2c987780_24 : Rule := ⟨"立法规划和立法计划需要调整的", .caseFact, "", .duty, "由常务委员会法制工作机构提出，提请主任会议研究决定"⟩
theorem rule_6afa2c987780_24 (e : Evidence) :
    favorable (review check_6afa2c987780_24 e) ↔ supported check_6afa2c987780_24 e :=
  review_iff check_6afa2c987780_24 e
example : tests check_6afa2c987780_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第五十二条（节选）　列入常务委员会会议议程的地方性法规修正案、废止案、解释案、有关法规问题的决定案以及调整事项单一的地方性法规案，各方面的意见比较一致的，可以经一次常务委员会会议审议即交付表决。
条件授权分支核对
-/
def check_6afa2c987780_52 : Rule := ⟨"列入常务委员会会议议程的地方性法规修正案、废止案、解释案、有关法规问题的决定案以及调整事项单一的地方性法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经一次常务委员会会议审议即交付表决"⟩
theorem rule_6afa2c987780_52 (e : Evidence) :
    favorable (review check_6afa2c987780_52 e) ↔ supported check_6afa2c987780_52 e :=
  review_iff check_6afa2c987780_52 e
example : tests check_6afa2c987780_52 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第六十一条（节选）　拟提请常务委员会会议审议表决的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_6afa2c987780_61 : Rule := ⟨"拟提请常务委员会会议审议表决的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_6afa2c987780_61 (e : Evidence) :
    favorable (review check_6afa2c987780_61 e) ↔ supported check_6afa2c987780_61 e :=
  review_iff check_6afa2c987780_61 e
example : tests check_6afa2c987780_61 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第三十五条（节选）　用户需要改变用水性质以及中止或者终止用水的，应当到供水单位办理相关手续，结清所欠水费等费用。
条件履责分支核对
-/
def check_d8e0969f6ada_35 : Rule := ⟨"用户需要改变用水性质以及中止或者终止用水的", .caseFact, "", .duty, "到供水单位办理相关手续，结清所欠水费等费用"⟩
theorem rule_d8e0969f6ada_35 (e : Evidence) :
    favorable (review check_d8e0969f6ada_35 e) ↔ supported check_d8e0969f6ada_35 e :=
  review_iff check_d8e0969f6ada_35 e
example : tests check_d8e0969f6ada_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第十九条（节选）　在道路、广场、绿地、建（构）筑物墙体、机动车（船）外厢体、非机动车等处设置牌匾、广告标牌、条幅、霓虹灯、灯箱、射灯、旗帜、喷绘、画廊、电子显示屏、指示牌（字）、实物造型、空中漂浮物、充气模型等户外广告或标识设施的，应当符合城市容貌标准，并经市容环境主管部门同意。
条件履责分支核对
-/
def check_210b5451dcb0_19 : Rule := ⟨"在道路、广场、绿地、建（构）筑物墙体、机动车（船）外厢体、非机动车等处设置牌匾、广告标牌、条幅、霓虹灯、灯箱、射灯、旗帜、喷绘、画廊、电子显示屏、指示牌（字）、实物造型、空中漂浮物、充气模型等户外广告或标识设施的", .caseFact, "", .duty, "符合城市容貌标准，并经市容环境主管部门同意"⟩
theorem rule_210b5451dcb0_19 (e : Evidence) :
    favorable (review check_210b5451dcb0_19 e) ↔ supported check_210b5451dcb0_19 e :=
  review_iff check_210b5451dcb0_19 e
example : tests check_210b5451dcb0_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第三十六条（节选）　在非禁烧区域焚烧祭祀品的，应当按照规定的时间和地点，在指定容器内焚烧祭祀品。
条件履责分支核对
-/
def check_210b5451dcb0_36 : Rule := ⟨"在非禁烧区域焚烧祭祀品的", .caseFact, "", .duty, "按照规定的时间和地点，在指定容器内焚烧祭祀品"⟩
theorem rule_210b5451dcb0_36 (e : Evidence) :
    favorable (review check_210b5451dcb0_36 e) ↔ supported check_210b5451dcb0_36 e :=
  review_iff check_210b5451dcb0_36 e
example : tests check_210b5451dcb0_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第二十五条（节选）　旅游景区服务区、高速公路服务区等相对独立区域未接入城镇污水管网的，应当建设污水处理设施，或者将产生的污水收集并转运至污水集中处理设施。
条件履责分支核对
-/
def check_3807ba8aef1f_25 : Rule := ⟨"旅游景区服务区、高速公路服务区等相对独立区域未接入城镇污水管网的", .caseFact, "", .duty, "建设污水处理设施，或者将产生的污水收集并转运至污水集中处理设施"⟩
theorem rule_3807ba8aef1f_25 (e : Evidence) :
    favorable (review check_3807ba8aef1f_25 e) ↔ supported check_3807ba8aef1f_25 e :=
  review_iff check_3807ba8aef1f_25 e
example : tests check_3807ba8aef1f_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
