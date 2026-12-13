import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第二十七条（节选）　事故发生后，当事人可以选择下列途径解决：（一）自行协商；（二）向学校所属教育主管部门申请行政调解；（三）向学校所在地学生人身伤害事故纠纷人民调解委员会申请调解；（四）向人民法院提起诉讼；（五）法律、法规规定的其他途径。
逐项可选行为核对
-/
def check_96a78d067c72_27 : Rule :=
  ⟨"事故发生后，当事人可以选择下列途径解决：", .option, "自行协商", "向学校所属教育主管部门申请行政调解", ["向学校所在地学生人身伤害事故纠纷人民调解委员会申请调解",
   "向人民法院提起诉讼",
   "法律、法规规定的其他途径"]⟩
theorem rule_96a78d067c72_27 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_96a78d067c72_27 s xs = hit check_96a78d067c72_27.mode ↔
      s = .yes ∧ xs.length = count check_96a78d067c72_27 ∧ witness check_96a78d067c72_27.mode ∈ xs :=
  hit_iff check_96a78d067c72_27 s xs
example : tests check_96a78d067c72_27 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第三十条（节选）　热用户不得有下列损害供热设施或者影响供热效果的行为：（一）关闭供热阀门或隔断供热设施；（二）增加供热面积；（三）改变供热设计采暖方式；（四）改动热计量及温控装置；（五）安装热循环装置、换热装置和放水装置；（六）室内装修或者其他设施严重遮挡散热器；（七）其他损害供热设施或影响供热质量的行为。
逐项禁止与行为发生核对
-/
def check_196f303b1151_30 : Rule :=
  ⟨"热用户不得有下列损害供热设施或者影响供热效果的行为：", .ban, "关闭供热阀门或隔断供热设施", "增加供热面积", ["改变供热设计采暖方式",
   "改动热计量及温控装置",
   "安装热循环装置、换热装置和放水装置",
   "室内装修或者其他设施严重遮挡散热器",
   "其他损害供热设施或影响供热质量的行为"]⟩
theorem rule_196f303b1151_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_196f303b1151_30 s xs = hit check_196f303b1151_30.mode ↔
      s = .yes ∧ xs.length = count check_196f303b1151_30 ∧ witness check_196f303b1151_30.mode ∈ xs :=
  hit_iff check_196f303b1151_30 s xs
example : tests check_196f303b1151_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第二十条（节选）　禁止下列损害公共汽车客运设施或者妨碍公共汽车客运正常运行的行为:（一）损坏、窃取公共汽车及客运设施；（二）擅自关闭、拆除公共汽车客运设施或者改变公共汽车客运设施用途；（三）在公共汽车客运车站前后三十米路段内停放非公共交通车辆、设置摊点、堆放物品；（四）遮盖、涂改、污损、毁坏或者擅自迁移、拆除公共汽车客运站牌；（五）其他影响公共汽车及客运设施正常、安全使用的行为。
逐项禁止与行为发生核对
-/
def check_22902c37acd9_20 : Rule :=
  ⟨"禁止下列损害公共汽车客运设施或者妨碍公共汽车客运正常运行的行为:", .ban, "损坏、窃取公共汽车及客运设施", "擅自关闭、拆除公共汽车客运设施或者改变公共汽车客运设施用途", ["在公共汽车客运车站前后三十米路段内停放非公共交通车辆、设置摊点、堆放物品",
   "遮盖、涂改、污损、毁坏或者擅自迁移、拆除公共汽车客运站牌",
   "其他影响公共汽车及客运设施正常、安全使用的行为"]⟩
theorem rule_22902c37acd9_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_22902c37acd9_20 s xs = hit check_22902c37acd9_20.mode ↔
      s = .yes ∧ xs.length = count check_22902c37acd9_20 ∧ witness check_22902c37acd9_20.mode ∈ xs :=
  hit_iff check_22902c37acd9_20 s xs
example : tests check_22902c37acd9_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第十条（节选）　申请从事巡游车经营的，应当在取得巡游车车辆经营权后向相应的人民政府交通运输主管部门提出申请，并具备下列条件：（一）具有企业法人资格；（二）具有符合规定的巡游出租汽车技术条件的车辆或者提供保证满足规定条件的车辆承诺书，并有取得符合要求的从业资格证件的驾驶人员；（三）具有与经营规模相适应的管理人员、经营场所和停车场地；（四）具有健全的经营管理、车辆维护、安全生产管理、服务质量保障等制度；（五）法律、法规和国家规定的其他条件。
逐项履行和适用性核对
-/
def check_b5f79c8eeb78_10 : Rule :=
  ⟨"申请从事巡游车经营的，应当在取得巡游车车辆经营权后向相应的人民政府交通运输主管部门提出申请，并具备下列条件：", .joint, "具有企业法人资格", "具有符合规定的巡游出租汽车技术条件的车辆或者提供保证满足规定条件的车辆承诺书，并有取得符合要求的从业资格证件的驾驶人员", ["具有与经营规模相适应的管理人员、经营场所和停车场地",
   "具有健全的经营管理、车辆维护、安全生产管理、服务质量保障等制度",
   "法律、法规和国家规定的其他条件"]⟩
theorem rule_b5f79c8eeb78_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b5f79c8eeb78_10 s xs = hit check_b5f79c8eeb78_10.mode ↔
      s = .yes ∧ xs.length = count check_b5f79c8eeb78_10 ∧ witness check_b5f79c8eeb78_10.mode ∈ xs :=
  hit_iff check_b5f79c8eeb78_10 s xs
example : tests check_b5f79c8eeb78_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第三十条（节选）　瓶装燃气经营企业、瓶装燃气服务点，除遵守法律、行政法规和国家标准有关气瓶充装的规定外，还应当遵守下列规定:（一）不得为非自有气瓶充装燃气；（二）不得用非法制造、报废、改装的气瓶和超期限未检验或者检验不合格的气瓶充装燃气；（三）不得用贮罐、槽车直接向气瓶充装燃气或者用气瓶相互倒灌燃气；（四）存放气瓶的场所与公共建筑和居民住宅建筑的距离必须符合安全要求和有关规定；（五）充装燃气不得超过国家规定的允许误差；（六）先抽出残液后再充装燃气；（七）按照国家规定对燃气设施定期进行检测、检修、更新，保障设施安全运行；（八）对充装后的燃气气瓶进行角阀塑封，标明充装单位和投诉电话，并做好出站登记；（九）公示服务标准和收费标准；（十）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_5e104a6dae02_30 : Rule :=
  ⟨"瓶装燃气经营企业、瓶装燃气服务点，除遵守法律、行政法规和国家标准有关气瓶充装的规定外，还应当遵守下列规定:", .joint, "不得为非自有气瓶充装燃气", "不得用非法制造、报废、改装的气瓶和超期限未检验或者检验不合格的气瓶充装燃气", ["不得用贮罐、槽车直接向气瓶充装燃气或者用气瓶相互倒灌燃气",
   "存放气瓶的场所与公共建筑和居民住宅建筑的距离必须符合安全要求和有关规定",
   "充装燃气不得超过国家规定的允许误差",
   "先抽出残液后再充装燃气",
   "按照国家规定对燃气设施定期进行检测、检修、更新，保障设施安全运行",
   "对充装后的燃气气瓶进行角阀塑封，标明充装单位和投诉电话，并做好出站登记",
   "公示服务标准和收费标准",
   "法律、法规的其他规定"]⟩
theorem rule_5e104a6dae02_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5e104a6dae02_30 s xs = hit check_5e104a6dae02_30.mode ↔
      s = .yes ∧ xs.length = count check_5e104a6dae02_30 ∧ witness check_5e104a6dae02_30.mode ∈ xs :=
  hit_iff check_5e104a6dae02_30 s xs
example : tests check_5e104a6dae02_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
