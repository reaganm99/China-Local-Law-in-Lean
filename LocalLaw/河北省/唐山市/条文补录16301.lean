import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第十一条（节选）　下列事项，不属于12345热线受理范围：（一）不属于本市行政区域范围内的；（二）依法已经通过或者应当通过诉讼、仲裁、纪检监察、行政复议、政府信息公开等程序解决的；
按引导语核对前两项的归属
-/
def check_1880feb9a82f_11 : Rule :=
  ⟨"下列事项，不属于12345热线受理范围", .member, "不属于本市行政区域范围内的", "依法已经通过或者应当通过诉讼、仲裁、纪检监察、行政复议、政府信息公开等程序解决的"⟩
theorem rule_1880feb9a82f_11 (e : Evidence) (i : Position) :
    review check_1880feb9a82f_11 e i = .listed ↔
    e.applies check_1880feb9a82f_11 i (words check_1880feb9a82f_11 i) = .yes ∧
    e.fact check_1880feb9a82f_11 i (words check_1880feb9a82f_11 i) = .yes :=
  positive_iff check_1880feb9a82f_11 e i
example : tests check_1880feb9a82f_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第四十六条（节选）　12345热线工作机构、承办单位和其他参与诉求办理工作的单位及其工作人员有下列情形之一的，由有权机关责令改正，予以批评教育或者诫勉谈话；情节严重的，对直接负责的主管人员和其他直接责任人员依规依纪依法追究责任；构成犯罪的，依法追究刑事责任：（一）对诉求人服务态度恶劣粗暴；（二）不办理或者逾期办理诉求，且不说明正当理由；
按引导语核对前两项的归属
-/
def check_1880feb9a82f_46 : Rule :=
  ⟨"12345热线工作机构、承办单位和其他参与诉求办理工作的单位及其工作人员有下列情形之一的，由有权机关责令改正，予以批评教育或者诫勉谈话；情节严重的，对直接负责的主管人员和其他直接责任人员依规依纪依法追究责任；构成犯罪的，依法追究刑事责任", .member, "对诉求人服务态度恶劣粗暴", "不办理或者逾期办理诉求，且不说明正当理由"⟩
theorem rule_1880feb9a82f_46 (e : Evidence) (i : Position) :
    review check_1880feb9a82f_46 e i = .listed ↔
    e.applies check_1880feb9a82f_46 i (words check_1880feb9a82f_46 i) = .yes ∧
    e.fact check_1880feb9a82f_46 i (words check_1880feb9a82f_46 i) = .yes :=
  positive_iff check_1880feb9a82f_46 e i
example : tests check_1880feb9a82f_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第七条（节选）　市、县（市）区人民政府及其有关部门应当支持、鼓励和引导企业开展下列科技进步活动：(一)开发先进、拥有自主知识产权的新技术、新工艺、新产品、新材料，加强资源综合利用，提高企业的自主创新能力和行业技术水平；(二)开展行业领域内的关键共性技术攻关，利用高新技术和先进适用技术改造传统产业，为促进产业结构调整及经济可持续发展提供技术支撑；
按引导语核对前两项的归属
-/
def check_e5b6c16f48c5_7 : Rule :=
  ⟨"市、县（市）区人民政府及其有关部门应当支持、鼓励和引导企业开展下列科技进步活动", .member, "开发先进、拥有自主知识产权的新技术、新工艺、新产品、新材料，加强资源综合利用，提高企业的自主创新能力和行业技术水平", "开展行业领域内的关键共性技术攻关，利用高新技术和先进适用技术改造传统产业，为促进产业结构调整及经济可持续发展提供技术支撑"⟩
theorem rule_e5b6c16f48c5_7 (e : Evidence) (i : Position) :
    review check_e5b6c16f48c5_7 e i = .listed ↔
    e.applies check_e5b6c16f48c5_7 i (words check_e5b6c16f48c5_7 i) = .yes ∧
    e.fact check_e5b6c16f48c5_7 i (words check_e5b6c16f48c5_7 i) = .yes :=
  positive_iff check_e5b6c16f48c5_7 e i
example : tests check_e5b6c16f48c5_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第三十二条（节选）　健身设施管理单位违反本条例第二十二条、第二十三条规定有下列情形之一的，由体育行政部门或者有关主管部门依据各自职权责令限期改正，并按照有关法律、法规的规定处罚；造成人身损害或者其他严重后果的，依法承担相应的民事责任；涉嫌犯罪的，移交司法机关处理：（一）公共健身设施不按照规定的条件和最低时限对公众开放的；或者未公示其服务项目、开放时间等事项的；（二）未在醒目位置标明设施的使用方法或者注意事项的；
按引导语核对前两项的归属
-/
def check_3a09da08384f_32 : Rule :=
  ⟨"健身设施管理单位违反本条例第二十二条、第二十三条规定有下列情形之一的，由体育行政部门或者有关主管部门依据各自职权责令限期改正，并按照有关法律、法规的规定处罚；造成人身损害或者其他严重后果的，依法承担相应的民事责任；涉嫌犯罪的，移交司法机关处理", .member, "公共健身设施不按照规定的条件和最低时限对公众开放的；或者未公示其服务项目、开放时间等事项的", "未在醒目位置标明设施的使用方法或者注意事项的"⟩
theorem rule_3a09da08384f_32 (e : Evidence) (i : Position) :
    review check_3a09da08384f_32 e i = .listed ↔
    e.applies check_3a09da08384f_32 i (words check_3a09da08384f_32 i) = .yes ∧
    e.fact check_3a09da08384f_32 i (words check_3a09da08384f_32 i) = .yes :=
  positive_iff check_3a09da08384f_32 e i
example : tests check_3a09da08384f_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第五条（节选）　政府有关部门应当履行下列养犬管理工作职责：（一）公安机关是养犬管理工作的主管部门，对养犬负责实施登记管理、受理有关投诉、查处扰民行为；对养犬人遵守登记制度的情况进行监督检查，依法查处各类违法养犬行为；捕杀狂犬；组织收容和管理无主犬、流浪犬。（二）城市管理综合行政执法部门或者乡镇和街道综合行政执法机构（以下统称综合执法部门）负责在城市道路、广场等公共场所，查处售犬和不及时清除犬只排泄物等破坏市容环境卫生的行为，协助公安机关捕杀狂犬、收容无主犬和流浪犬；协助公安机关查处违法养犬和违法携犬外出等行为。
按引导语核对前两项义务
-/
def check_95c68c1d4b17_5 : Rule :=
  ⟨"政府有关部门应当履行下列养犬管理工作职责", .must, "公安机关是养犬管理工作的主管部门，对养犬负责实施登记管理、受理有关投诉、查处扰民行为；对养犬人遵守登记制度的情况进行监督检查，依法查处各类违法养犬行为；捕杀狂犬；组织收容和管理无主犬、流浪犬", "城市管理综合行政执法部门或者乡镇和街道综合行政执法机构（以下统称综合执法部门）负责在城市道路、广场等公共场所，查处售犬和不及时清除犬只排泄物等破坏市容环境卫生的行为，协助公安机关捕杀狂犬、收容无主犬和流浪犬；协助公安机关查处违法养犬和违法携犬外出等行为"⟩
theorem rule_95c68c1d4b17_5 (e : Evidence) (i : Position) :
    review check_95c68c1d4b17_5 e i = .fulfilled ↔
    e.applies check_95c68c1d4b17_5 i (words check_95c68c1d4b17_5 i) = .yes ∧
    e.fact check_95c68c1d4b17_5 i (words check_95c68c1d4b17_5 i) = .yes :=
  positive_iff check_95c68c1d4b17_5 e i
example : tests check_95c68c1d4b17_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第三十六条（节选）　养犬个人或者养犬单位负责人有下列行为之一的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚；涉嫌犯罪的，移送司法机关处理：（一）驱使犬只伤人或者干扰他人正常生活的;（二）阻碍执法人员执行职务的。
按引导语核对前两项的归属
-/
def check_95c68c1d4b17_36 : Rule :=
  ⟨"养犬个人或者养犬单位负责人有下列行为之一的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚；涉嫌犯罪的，移送司法机关处理", .member, "驱使犬只伤人或者干扰他人正常生活的", "阻碍执法人员执行职务的"⟩
theorem rule_95c68c1d4b17_36 (e : Evidence) (i : Position) :
    review check_95c68c1d4b17_36 e i = .listed ↔
    e.applies check_95c68c1d4b17_36 i (words check_95c68c1d4b17_36 i) = .yes ∧
    e.fact check_95c68c1d4b17_36 i (words check_95c68c1d4b17_36 i) = .yes :=
  positive_iff check_95c68c1d4b17_36 e i
example : tests check_95c68c1d4b17_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第三十九条（节选）　本条例下列用语的含义是：（一）县道是指除国道、省道以外的县际间公路以及连接县级人民政府所在地与乡级人民政府所在地和主要商品生产、集散地的公路。（二）乡道是指除县道及县道以上等级公路以外的乡际间公路以及连接乡级人民政府所在地与建制村的公路。
按引导语核对前两项的归属
-/
def check_ac3e881e7463_39 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "县道是指除国道、省道以外的县际间公路以及连接县级人民政府所在地与乡级人民政府所在地和主要商品生产、集散地的公路", "乡道是指除县道及县道以上等级公路以外的乡际间公路以及连接乡级人民政府所在地与建制村的公路"⟩
theorem rule_ac3e881e7463_39 (e : Evidence) (i : Position) :
    review check_ac3e881e7463_39 e i = .listed ↔
    e.applies check_ac3e881e7463_39 i (words check_ac3e881e7463_39 i) = .yes ∧
    e.fact check_ac3e881e7463_39 i (words check_ac3e881e7463_39 i) = .yes :=
  positive_iff check_ac3e881e7463_39 e i
example : tests check_ac3e881e7463_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第七条（节选）　禁止下列不文明行为：（一）在禁止吸烟的场所（区域）内吸烟；（二）随地吐痰、便溺，乱扔烟头、纸屑等杂物；
按引导语核对前两项禁止事项
-/
def check_0630051f09c8_7 : Rule :=
  ⟨"禁止下列不文明行为", .ban, "在禁止吸烟的场所（区域）内吸烟", "随地吐痰、便溺，乱扔烟头、纸屑等杂物"⟩
theorem rule_0630051f09c8_7 (e : Evidence) (i : Position) :
    review check_0630051f09c8_7 e i = .prohibited ↔
    e.applies check_0630051f09c8_7 i (words check_0630051f09c8_7 i) = .yes ∧
    e.fact check_0630051f09c8_7 i (words check_0630051f09c8_7 i) = .yes :=
  positive_iff check_0630051f09c8_7 e i
example : tests check_0630051f09c8_7 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《唐山市消防车通道管理规定》
https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b
原文节选
第十二条（节选）　公安机关对下列违法行为，依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任：（一）阻碍消防救援机构工作人员依法执行职务的；（二）阻碍执行紧急任务的消防救援车辆通行的。
按引导语核对前两项的归属
-/
def check_aabb976844c2_12 : Rule :=
  ⟨"公安机关对下列违法行为，依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任", .member, "阻碍消防救援机构工作人员依法执行职务的", "阻碍执行紧急任务的消防救援车辆通行的"⟩
theorem rule_aabb976844c2_12 (e : Evidence) (i : Position) :
    review check_aabb976844c2_12 e i = .listed ↔
    e.applies check_aabb976844c2_12 i (words check_aabb976844c2_12 i) = .yes ∧
    e.fact check_aabb976844c2_12 i (words check_aabb976844c2_12 i) = .yes :=
  positive_iff check_aabb976844c2_12 e i
example : tests check_aabb976844c2_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第二十三条（节选）　物业管理区域内的以下部分属于业主共有：（一）道路、绿地，但是属于城市公共道路、城市公共绿地或者明示属于个人的除外；（二）占用业主共有的道路或者其他场地设置的车位；
按引导语核对前两项的归属
-/
def check_25c00395baee_23 : Rule :=
  ⟨"物业管理区域内的以下部分属于业主共有", .member, "道路、绿地，但是属于城市公共道路、城市公共绿地或者明示属于个人的除外", "占用业主共有的道路或者其他场地设置的车位"⟩
theorem rule_25c00395baee_23 (e : Evidence) (i : Position) :
    review check_25c00395baee_23 e i = .listed ↔
    e.applies check_25c00395baee_23 i (words check_25c00395baee_23 i) = .yes ∧
    e.fact check_25c00395baee_23 i (words check_25c00395baee_23 i) = .yes :=
  positive_iff check_25c00395baee_23 e i
example : tests check_25c00395baee_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第六十四条（节选）　物业管理区域内禁止下列行为：（一）违法改变建筑物的使用用途；（二）违法搭建建筑物、构筑物及其他设施；
按引导语核对前两项禁止事项
-/
def check_25c00395baee_64 : Rule :=
  ⟨"物业管理区域内禁止下列行为", .ban, "违法改变建筑物的使用用途", "违法搭建建筑物、构筑物及其他设施"⟩
theorem rule_25c00395baee_64 (e : Evidence) (i : Position) :
    review check_25c00395baee_64 e i = .prohibited ↔
    e.applies check_25c00395baee_64 i (words check_25c00395baee_64 i) = .yes ∧
    e.fact check_25c00395baee_64 i (words check_25c00395baee_64 i) = .yes :=
  positive_iff check_25c00395baee_64 e i
example : tests check_25c00395baee_64 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第二十五条（节选）　严重失信主体名单的设列，应当以法律、法规为直接依据，不得擅自增加或者扩展，并限制在下列范围内：（一）严重危害人身健康和生命安全的；（二）严重破坏市场公平竞争秩序和社会正常秩序的；
按引导语核对前两项的归属
-/
def check_a34b40b41280_25 : Rule :=
  ⟨"严重失信主体名单的设列，应当以法律、法规为直接依据，不得擅自增加或者扩展，并限制在下列范围内", .member, "严重危害人身健康和生命安全的", "严重破坏市场公平竞争秩序和社会正常秩序的"⟩
theorem rule_a34b40b41280_25 (e : Evidence) (i : Position) :
    review check_a34b40b41280_25 e i = .listed ↔
    e.applies check_a34b40b41280_25 i (words check_a34b40b41280_25 i) = .yes ∧
    e.fact check_a34b40b41280_25 i (words check_a34b40b41280_25 i) = .yes :=
  positive_iff check_a34b40b41280_25 e i
example : tests check_a34b40b41280_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第三十四条（节选）　自然灾害进入预警期后，市、县级人民政府应当根据即将发生的自然灾害特点和可能造成的危害，按照有关法律法规的规定及时采取下列预警措施：（一）启动应急预案；（二）责令有关部门、机构和人员及时收集、报告有关信息，加强对自然灾害发生、发展情况的监测、预报和预警工作；
按引导语核对前两项的归属
-/
def check_bd806be771ec_34 : Rule :=
  ⟨"自然灾害进入预警期后，市、县级人民政府应当根据即将发生的自然灾害特点和可能造成的危害，按照有关法律法规的规定及时采取下列预警措施", .member, "启动应急预案", "责令有关部门、机构和人员及时收集、报告有关信息，加强对自然灾害发生、发展情况的监测、预报和预警工作"⟩
theorem rule_bd806be771ec_34 (e : Evidence) (i : Position) :
    review check_bd806be771ec_34 e i = .listed ↔
    e.applies check_bd806be771ec_34 i (words check_bd806be771ec_34 i) = .yes ∧
    e.fact check_bd806be771ec_34 i (words check_bd806be771ec_34 i) = .yes :=
  positive_iff check_bd806be771ec_34 e i
example : tests check_bd806be771ec_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第三十二条（节选）　下列部门和单位应当根据有关规定，结合实际情况制定地震应急预案：（一）市、县（市、区）、乡、镇人民政府及街道办事处；（二）市、县（市、区）人民政府有关部门；
按引导语核对前两项的归属
-/
def check_514c960d3cd1_32 : Rule :=
  ⟨"下列部门和单位应当根据有关规定，结合实际情况制定地震应急预案", .member, "市、县（市、区）、乡、镇人民政府及街道办事处", "市、县（市、区）人民政府有关部门"⟩
theorem rule_514c960d3cd1_32 (e : Evidence) (i : Position) :
    review check_514c960d3cd1_32 e i = .listed ↔
    e.applies check_514c960d3cd1_32 i (words check_514c960d3cd1_32 i) = .yes ∧
    e.fact check_514c960d3cd1_32 i (words check_514c960d3cd1_32 i) = .yes :=
  positive_iff check_514c960d3cd1_32 e i
example : tests check_514c960d3cd1_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第五十条（节选）　本条例中下列用语的含义：（一）不良行为，是指《中华人民共和国预防未成年人犯罪法》第二十八条规定的行为。（二）严重不良行为，是指《中华人民共和国预防未成年人犯罪法》第三十八条规定的行为。
按引导语核对前两项的归属
-/
def check_81ba530044de_50 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "不良行为，是指《中华人民共和国预防未成年人犯罪法》第二十八条规定的行为", "严重不良行为，是指《中华人民共和国预防未成年人犯罪法》第三十八条规定的行为"⟩
theorem rule_81ba530044de_50 (e : Evidence) (i : Position) :
    review check_81ba530044de_50 e i = .listed ↔
    e.applies check_81ba530044de_50 i (words check_81ba530044de_50 i) = .yes ∧
    e.fact check_81ba530044de_50 i (words check_81ba530044de_50 i) = .yes :=
  positive_iff check_81ba530044de_50 e i
example : tests check_81ba530044de_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
