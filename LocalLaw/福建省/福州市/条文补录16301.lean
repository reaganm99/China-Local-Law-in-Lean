import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第九条（节选）　下列物业的业主应当交存住宅专项维修资金：（一）住宅，但一个业主所有且与其他物业不具有共用部位、共用设施设备的除外；（二）住宅小区内的非住宅；
按引导语核对前两项的归属
-/
def check_a7b399073dfb_9 : Rule :=
  ⟨"下列物业的业主应当交存住宅专项维修资金", .member, "住宅，但一个业主所有且与其他物业不具有共用部位、共用设施设备的除外", "住宅小区内的非住宅"⟩
theorem rule_a7b399073dfb_9 (e : Evidence) (i : Position) :
    review check_a7b399073dfb_9 e i = .listed ↔
    e.applies check_a7b399073dfb_9 i (words check_a7b399073dfb_9 i) = .yes ∧
    e.fact check_a7b399073dfb_9 i (words check_a7b399073dfb_9 i) = .yes :=
  positive_iff check_a7b399073dfb_9 e i
example : tests check_a7b399073dfb_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第三十条（节选）　违反本规定，有下列情形之一的，由教育行政部门责令限期改正，并予以警告；有违法所得的，退还所收费用后没收违法所得；情节严重的，责令停止招生，吊销办学许可证：(一)民办学校在筹设期间招生的；(二)民办学校收取公示项目以外的费用或者超标准、跨学年收费的；
按引导语核对前两项的归属
-/
def check_03b79c1e8901_30 : Rule :=
  ⟨"违反本规定，有下列情形之一的，由教育行政部门责令限期改正，并予以警告；有违法所得的，退还所收费用后没收违法所得；情节严重的，责令停止招生，吊销办学许可证", .member, "民办学校在筹设期间招生的", "民办学校收取公示项目以外的费用或者超标准、跨学年收费的"⟩
theorem rule_03b79c1e8901_30 (e : Evidence) (i : Position) :
    review check_03b79c1e8901_30 e i = .listed ↔
    e.applies check_03b79c1e8901_30 i (words check_03b79c1e8901_30 i) = .yes ∧
    e.fact check_03b79c1e8901_30 i (words check_03b79c1e8901_30 i) = .yes :=
  positive_iff check_03b79c1e8901_30 e i
example : tests check_03b79c1e8901_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文节选
第九条（节选）　下列公共场所，可以设置固定的吸烟点，吸烟点以外的室内区域禁止吸烟，没有设置吸烟点的，属于全面禁止吸烟场所：（一）经营场所使用面积在一百五十平方米以上或者餐位在七十五座以上的餐饮场所；（二）营业性歌舞、游艺等娱乐场所；
按引导语核对前两项的归属
-/
def check_c628b85c2c8b_9 : Rule :=
  ⟨"下列公共场所，可以设置固定的吸烟点，吸烟点以外的室内区域禁止吸烟，没有设置吸烟点的，属于全面禁止吸烟场所", .member, "经营场所使用面积在一百五十平方米以上或者餐位在七十五座以上的餐饮场所", "营业性歌舞、游艺等娱乐场所"⟩
theorem rule_c628b85c2c8b_9 (e : Evidence) (i : Position) :
    review check_c628b85c2c8b_9 e i = .listed ↔
    e.applies check_c628b85c2c8b_9 i (words check_c628b85c2c8b_9 i) = .yes ∧
    e.fact check_c628b85c2c8b_9 i (words check_c628b85c2c8b_9 i) = .yes :=
  positive_iff check_c628b85c2c8b_9 e i
example : tests check_c628b85c2c8b_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第十二条（节选）　有下列成绩之一的单位或个人，经农业技术推广行政部门申报，市农科教统筹协调指导机构组织评定，报市人民政府予以奖励：(一)在农业技术推广中引用先进、适用技术快、推广面积广，经济效益或社会效益高的；(二)在生产中接受先进实用技术快，应用效果好，示范带动群众显著的；
按引导语核对前两项的归属
-/
def check_10ebe3a58610_12 : Rule :=
  ⟨"有下列成绩之一的单位或个人，经农业技术推广行政部门申报，市农科教统筹协调指导机构组织评定，报市人民政府予以奖励", .member, "在农业技术推广中引用先进、适用技术快、推广面积广，经济效益或社会效益高的", "在生产中接受先进实用技术快，应用效果好，示范带动群众显著的"⟩
theorem rule_10ebe3a58610_12 (e : Evidence) (i : Position) :
    review check_10ebe3a58610_12 e i = .listed ↔
    e.applies check_10ebe3a58610_12 i (words check_10ebe3a58610_12 i) = .yes ∧
    e.fact check_10ebe3a58610_12 i (words check_10ebe3a58610_12 i) = .yes :=
  positive_iff check_10ebe3a58610_12 e i
example : tests check_10ebe3a58610_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第二十六条（节选）　违反本办法，有下列情形之一的，视情节轻重，予以吊销《施工许可证》或《温泉取用证》、强行制止施工、封井、没收非法所得或处以五千元至一万元罚款的处罚；各项行政处罚可以单独或者合并适用；构成犯罪的，由司法机关追究刑事责任：(一)未经批准擅自钻凿温泉水井或在一级温泉保护区内钻凿冷水机井的；(二)未经批准或超越规定范围，擅自铺设热水管道或进行其他与温泉有关的施工活动的；
按引导语核对前两项的归属
-/
def check_dd06532b5e90_26 : Rule :=
  ⟨"违反本办法，有下列情形之一的，视情节轻重，予以吊销《施工许可证》或《温泉取用证》、强行制止施工、封井、没收非法所得或处以五千元至一万元罚款的处罚；各项行政处罚可以单独或者合并适用；构成犯罪的，由司法机关追究刑事责任", .member, "未经批准擅自钻凿温泉水井或在一级温泉保护区内钻凿冷水机井的", "未经批准或超越规定范围，擅自铺设热水管道或进行其他与温泉有关的施工活动的"⟩
theorem rule_dd06532b5e90_26 (e : Evidence) (i : Position) :
    review check_dd06532b5e90_26 e i = .listed ↔
    e.applies check_dd06532b5e90_26 i (words check_dd06532b5e90_26 i) = .yes ∧
    e.fact check_dd06532b5e90_26 i (words check_dd06532b5e90_26 i) = .yes :=
  positive_iff check_dd06532b5e90_26 e i
example : tests check_dd06532b5e90_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第十一条（节选）　公民应当自觉遵守下列公共环境卫生文明行为规范：（一）爱护野生动物，革除滥食野生动物陋习；（二）推行分餐制，聚餐时主动使用公筷公勺；
按引导语核对前两项义务
-/
def check_f90cb62a7e56_11 : Rule :=
  ⟨"公民应当自觉遵守下列公共环境卫生文明行为规范", .must, "爱护野生动物，革除滥食野生动物陋习", "推行分餐制，聚餐时主动使用公筷公勺"⟩
theorem rule_f90cb62a7e56_11 (e : Evidence) (i : Position) :
    review check_f90cb62a7e56_11 e i = .fulfilled ↔
    e.applies check_f90cb62a7e56_11 i (words check_f90cb62a7e56_11 i) = .yes ∧
    e.fact check_f90cb62a7e56_11 i (words check_f90cb62a7e56_11 i) = .yes :=
  positive_iff check_f90cb62a7e56_11 e i
example : tests check_f90cb62a7e56_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第十二条（节选）　公民应当自觉遵守下列公共秩序文明行为规范：（一）在公共场所衣着整洁、举止得体、用语文明，不大声喧哗，共同维护公共秩序；（二）观看展览、文艺演出、体育比赛、电影等，服从现场管理，遵守礼仪规范；
按引导语核对前两项义务
-/
def check_f90cb62a7e56_12 : Rule :=
  ⟨"公民应当自觉遵守下列公共秩序文明行为规范", .must, "在公共场所衣着整洁、举止得体、用语文明，不大声喧哗，共同维护公共秩序", "观看展览、文艺演出、体育比赛、电影等，服从现场管理，遵守礼仪规范"⟩
theorem rule_f90cb62a7e56_12 (e : Evidence) (i : Position) :
    review check_f90cb62a7e56_12 e i = .fulfilled ↔
    e.applies check_f90cb62a7e56_12 i (words check_f90cb62a7e56_12 i) = .yes ∧
    e.fact check_f90cb62a7e56_12 i (words check_f90cb62a7e56_12 i) = .yes :=
  positive_iff check_f90cb62a7e56_12 e i
example : tests check_f90cb62a7e56_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第五条（节选）　市、县（市、区）相关主管部门应当将下列单位中气象灾害风险等级高的列为本行政区域重点单位建议名单：（一）学校、医疗机构、养老机构、客运车站、城市轨道交通车站等人员密集场所的管理单位；（二）劳动密集型企业；
按引导语核对前两项的归属
-/
def check_f0340ce2a788_5 : Rule :=
  ⟨"市、县（市、区）相关主管部门应当将下列单位中气象灾害风险等级高的列为本行政区域重点单位建议名单", .member, "学校、医疗机构、养老机构、客运车站、城市轨道交通车站等人员密集场所的管理单位", "劳动密集型企业"⟩
theorem rule_f0340ce2a788_5 (e : Evidence) (i : Position) :
    review check_f0340ce2a788_5 e i = .listed ↔
    e.applies check_f0340ce2a788_5 i (words check_f0340ce2a788_5 i) = .yes ∧
    e.fact check_f0340ce2a788_5 i (words check_f0340ce2a788_5 i) = .yes :=
  positive_iff check_f0340ce2a788_5 e i
example : tests check_f0340ce2a788_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第二十四条（节选）　有下列天气情形之一的，海事管理机构应当对客船采取停航等交通管制措施，并向社会公告：（一）闽江口内港区水域能见距离不足五百米的；（二）罗源湾港区、松下港区、江阴港区水域能见距离不足一千米的；
按引导语核对前两项的归属
-/
def check_229fb5a4feb6_24 : Rule :=
  ⟨"有下列天气情形之一的，海事管理机构应当对客船采取停航等交通管制措施，并向社会公告", .member, "闽江口内港区水域能见距离不足五百米的", "罗源湾港区、松下港区、江阴港区水域能见距离不足一千米的"⟩
theorem rule_229fb5a4feb6_24 (e : Evidence) (i : Position) :
    review check_229fb5a4feb6_24 e i = .listed ↔
    e.applies check_229fb5a4feb6_24 i (words check_229fb5a4feb6_24 i) = .yes ∧
    e.fact check_229fb5a4feb6_24 i (words check_229fb5a4feb6_24 i) = .yes :=
  positive_iff check_229fb5a4feb6_24 e i
example : tests check_229fb5a4feb6_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第四十条（节选）　消防救援机构在灭火救援和火灾调查中发现下列情形的，由有关主管部门按照法定职责调查处理：（一）道路交通事故引发的火灾；（二）通航水域内船舶以及设施发生的火灾；
按引导语核对前两项的归属
-/
def check_31bbeea1599a_40 : Rule :=
  ⟨"消防救援机构在灭火救援和火灾调查中发现下列情形的，由有关主管部门按照法定职责调查处理", .member, "道路交通事故引发的火灾", "通航水域内船舶以及设施发生的火灾"⟩
theorem rule_31bbeea1599a_40 (e : Evidence) (i : Position) :
    review check_31bbeea1599a_40 e i = .listed ↔
    e.applies check_31bbeea1599a_40 i (words check_31bbeea1599a_40 i) = .yes ∧
    e.fact check_31bbeea1599a_40 i (words check_31bbeea1599a_40 i) = .yes :=
  positive_iff check_31bbeea1599a_40 e i
example : tests check_31bbeea1599a_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第二十七条（节选）　瓶装液化气经营企业应按照国家《气瓶安全监察规程》和下列要求进行管理：(一)禁止钢瓶在不同经营企业之间流动使用。(二)瓶装液化气必须在经过批准的供应基地充装；严禁简易充装，严禁利用槽车直接充装。
按引导语核对前两项的归属
-/
def check_101afdfa5aa6_27 : Rule :=
  ⟨"瓶装液化气经营企业应按照国家《气瓶安全监察规程》和下列要求进行管理", .member, "禁止钢瓶在不同经营企业之间流动使用", "瓶装液化气必须在经过批准的供应基地充装；严禁简易充装，严禁利用槽车直接充装"⟩
theorem rule_101afdfa5aa6_27 (e : Evidence) (i : Position) :
    review check_101afdfa5aa6_27 e i = .listed ↔
    e.applies check_101afdfa5aa6_27 i (words check_101afdfa5aa6_27 i) = .yes ∧
    e.fact check_101afdfa5aa6_27 i (words check_101afdfa5aa6_27 i) = .yes :=
  positive_iff check_101afdfa5aa6_27 e i
example : tests check_101afdfa5aa6_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第二十二条（节选）　物业服务合同应当约定下列基本内容：（一）房屋及其附属设施的维修、养护；（二）卫生保洁及公共花木绿地管护；
按引导语核对前两项的归属
-/
def check_e2cc5eec283e_22 : Rule :=
  ⟨"物业服务合同应当约定下列基本内容", .member, "房屋及其附属设施的维修、养护", "卫生保洁及公共花木绿地管护"⟩
theorem rule_e2cc5eec283e_22 (e : Evidence) (i : Position) :
    review check_e2cc5eec283e_22 e i = .listed ↔
    e.applies check_e2cc5eec283e_22 i (words check_e2cc5eec283e_22 i) = .yes ∧
    e.fact check_e2cc5eec283e_22 i (words check_e2cc5eec283e_22 i) = .yes :=
  positive_iff check_e2cc5eec283e_22 e i
example : tests check_e2cc5eec283e_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
原文节选
第九条（节选）　下列人员应当按照国家规定接受肺结核病预防性体检：(一)中学、大中专院校新入学学生；(二)新就业的人员；
按引导语核对前两项的归属
-/
def check_e0c2c02e092c_9 : Rule :=
  ⟨"下列人员应当按照国家规定接受肺结核病预防性体检", .member, "中学、大中专院校新入学学生", "新就业的人员"⟩
theorem rule_e0c2c02e092c_9 (e : Evidence) (i : Position) :
    review check_e0c2c02e092c_9 e i = .listed ↔
    e.applies check_e0c2c02e092c_9 i (words check_e0c2c02e092c_9 i) = .yes ∧
    e.fact check_e0c2c02e092c_9 i (words check_e0c2c02e092c_9 i) = .yes :=
  positive_iff check_e0c2c02e092c_9 e i
example : tests check_e0c2c02e092c_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
原文节选
第十八条（节选）　对不需要住院的肺结核病人，按下列规定对病人进行诊疗：(一)各区范围内的肺结核病人由市、区结核病防治机构负责确诊和实施治疗方案，由区结核病防治机构组织基层医疗保健人员和家属对肺结核病人实施全程督导化疗管理；(二)县(市)肺结核病人由当地结核病防治机构负责确诊和实施治疗方案，由县(市)卫生行政主管部门指定的医疗保健机构具体指导基层医疗保健人员和家属对肺结核病人实施全程督导化疗管理。
按引导语核对前两项的归属
-/
def check_e0c2c02e092c_18 : Rule :=
  ⟨"对不需要住院的肺结核病人，按下列规定对病人进行诊疗", .member, "各区范围内的肺结核病人由市、区结核病防治机构负责确诊和实施治疗方案，由区结核病防治机构组织基层医疗保健人员和家属对肺结核病人实施全程督导化疗管理", "县(市)肺结核病人由当地结核病防治机构负责确诊和实施治疗方案，由县(市)卫生行政主管部门指定的医疗保健机构具体指导基层医疗保健人员和家属对肺结核病人实施全程督导化疗管理"⟩
theorem rule_e0c2c02e092c_18 (e : Evidence) (i : Position) :
    review check_e0c2c02e092c_18 e i = .listed ↔
    e.applies check_e0c2c02e092c_18 i (words check_e0c2c02e092c_18 i) = .yes ∧
    e.fact check_e0c2c02e092c_18 i (words check_e0c2c02e092c_18 i) = .yes :=
  positive_iff check_e0c2c02e092c_18 e i
example : tests check_e0c2c02e092c_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第二条（节选）　下列区域的森林、林木、林地列为绿化保护带：（一）鼓楼区洪山镇、鼓西街道、五凤街道；仓山区仓山镇、建新镇、盖山镇、城门镇、螺洲镇；晋安区鼓山镇、新店镇、岳峰镇；马尾区马尾镇、罗星街道。（二）闽江两岸，铁路、国道以及峡南至漳港公路两侧1000米，福州经济技术开发区、福清融侨经济技术开发区、福兴投资区、长乐国际机场周边外延1000米，在此范围内有山脊的，以第一层山脊为界。
按引导语核对前两项的归属
-/
def check_f7de1b83eb1d_2 : Rule :=
  ⟨"下列区域的森林、林木、林地列为绿化保护带", .member, "鼓楼区洪山镇、鼓西街道、五凤街道；仓山区仓山镇、建新镇、盖山镇、城门镇、螺洲镇；晋安区鼓山镇、新店镇、岳峰镇；马尾区马尾镇、罗星街道", "闽江两岸，铁路、国道以及峡南至漳港公路两侧1000米，福州经济技术开发区、福清融侨经济技术开发区、福兴投资区、长乐国际机场周边外延1000米，在此范围内有山脊的，以第一层山脊为界"⟩
theorem rule_f7de1b83eb1d_2 (e : Evidence) (i : Position) :
    review check_f7de1b83eb1d_2 e i = .listed ↔
    e.applies check_f7de1b83eb1d_2 i (words check_f7de1b83eb1d_2 i) = .yes ∧
    e.fact check_f7de1b83eb1d_2 i (words check_f7de1b83eb1d_2 i) = .yes :=
  positive_iff check_f7de1b83eb1d_2 e i
example : tests check_f7de1b83eb1d_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第二十四条（节选）　本规定所称的软木画精品是指：（一）国务院负责传统工艺美术保护工作的部门命名为中国工艺美术珍品的作品；（二）省传统工艺美术主管部门认定为福建省工艺美术精品的作品；
按引导语核对前两项的归属
-/
def check_458bcebead27_24 : Rule :=
  ⟨"本规定所称的软木画精品是指", .member, "国务院负责传统工艺美术保护工作的部门命名为中国工艺美术珍品的作品", "省传统工艺美术主管部门认定为福建省工艺美术精品的作品"⟩
theorem rule_458bcebead27_24 (e : Evidence) (i : Position) :
    review check_458bcebead27_24 e i = .listed ↔
    e.applies check_458bcebead27_24 i (words check_458bcebead27_24 i) = .yes ∧
    e.fact check_458bcebead27_24 i (words check_458bcebead27_24 i) = .yes :=
  positive_iff check_458bcebead27_24 e i
example : tests check_458bcebead27_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第十条（节选）　市、县（市、区）教育主管部门应当采取下列措施，培养闽剧后继人才：（一）支持有条件的学校通过编写闽剧艺术和福州方言校本教材、开办闽剧兴趣班、建立闽剧传承示范学校、邀请闽剧代表性传承人、闽剧名家进校园等方式，开展校园闽剧艺术教育；（二）支持高等院校和中等职业学校加大闽剧相关专业招生力度，按照规定给予助学金、奖学金或者减免学费等资金保障；
按引导语核对前两项义务
-/
def check_1087593c9d7e_10 : Rule :=
  ⟨"市、县（市、区）教育主管部门应当采取下列措施，培养闽剧后继人才", .must, "支持有条件的学校通过编写闽剧艺术和福州方言校本教材、开办闽剧兴趣班、建立闽剧传承示范学校、邀请闽剧代表性传承人、闽剧名家进校园等方式，开展校园闽剧艺术教育", "支持高等院校和中等职业学校加大闽剧相关专业招生力度，按照规定给予助学金、奖学金或者减免学费等资金保障"⟩
theorem rule_1087593c9d7e_10 (e : Evidence) (i : Position) :
    review check_1087593c9d7e_10 e i = .fulfilled ↔
    e.applies check_1087593c9d7e_10 i (words check_1087593c9d7e_10 i) = .yes ∧
    e.fact check_1087593c9d7e_10 i (words check_1087593c9d7e_10 i) = .yes :=
  positive_iff check_1087593c9d7e_10 e i
example : tests check_1087593c9d7e_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第二十三条（节选）　电力行政执法人员在预防和查处窃电工作中有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：(一)玩忽职守、滥用职权，给国家、企业或者用户造成损失的；(二)利用职务上的便利，索取、非法收受他人财物，为他人窃电提供条件的。
按引导语核对前两项的归属
-/
def check_3bb53ac0bd19_23 : Rule :=
  ⟨"电力行政执法人员在预防和查处窃电工作中有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "玩忽职守、滥用职权，给国家、企业或者用户造成损失的", "利用职务上的便利，索取、非法收受他人财物，为他人窃电提供条件的"⟩
theorem rule_3bb53ac0bd19_23 (e : Evidence) (i : Position) :
    review check_3bb53ac0bd19_23 e i = .listed ↔
    e.applies check_3bb53ac0bd19_23 i (words check_3bb53ac0bd19_23 i) = .yes ∧
    e.fact check_3bb53ac0bd19_23 i (words check_3bb53ac0bd19_23 i) = .yes :=
  positive_iff check_3bb53ac0bd19_23 e i
example : tests check_3bb53ac0bd19_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
