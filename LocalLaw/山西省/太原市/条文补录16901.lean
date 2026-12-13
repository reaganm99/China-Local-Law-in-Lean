import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第十四条（节选）　申请养犬登记，申请人应当按照下列规定到住所所在地的公安派出所办理:（一）单位申请养犬的，持单位主体资格证明、单位法定代表人身份证明、犬只免疫证明、犬只数量清单以及符合本条例第十二条规定条件的相关证明;（二）个人申请养犬的，携带犬只并持养犬人身份证明、犬只免疫证明以及符合本条例第十三条规定条件的相关证明。
按共同前提逐项核对前两项归属
-/
def check_8d9d6755b5dc_14 : Rule :=
  ⟨"申请养犬登记，申请人应当按照下列规定到住所所在地的公安派出所办理", .member, "单位申请养犬的，持单位主体资格证明、单位法定代表人身份证明、犬只免疫证明、犬只数量清单以及符合本条例第十二条规定条件的相关证明", "个人申请养犬的，携带犬只并持养犬人身份证明、犬只免疫证明以及符合本条例第十三条规定条件的相关证明"⟩
theorem rule_8d9d6755b5dc_14 (e : Evidence) (i : Position) :
    review check_8d9d6755b5dc_14 e i = .listed ↔
    e.applies check_8d9d6755b5dc_14 i (words check_8d9d6755b5dc_14 i) = .yes ∧
    e.fact check_8d9d6755b5dc_14 i (words check_8d9d6755b5dc_14 i) = .yes :=
  positive_iff check_8d9d6755b5dc_14 e i
example : tests check_8d9d6755b5dc_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第五十二条（节选）　违反本条例规定，在重点管理区域内有下列行为之一的，由公安机关责令改正；拒不改正的，处五百元罚款：（一）在楼道、通道、公寓、集体宿舍等公共空间饲养犬只的；（二）未按照规定要求携带犬只乘坐电梯的。
按共同前提逐项核对前两项归属
-/
def check_8d9d6755b5dc_52 : Rule :=
  ⟨"违反本条例规定，在重点管理区域内有下列行为之一的，由公安机关责令改正；拒不改正的，处五百元罚款", .member, "在楼道、通道、公寓、集体宿舍等公共空间饲养犬只的", "未按照规定要求携带犬只乘坐电梯的"⟩
theorem rule_8d9d6755b5dc_52 (e : Evidence) (i : Position) :
    review check_8d9d6755b5dc_52 e i = .listed ↔
    e.applies check_8d9d6755b5dc_52 i (words check_8d9d6755b5dc_52 i) = .yes ∧
    e.fact check_8d9d6755b5dc_52 i (words check_8d9d6755b5dc_52 i) = .yes :=
  positive_iff check_8d9d6755b5dc_52 e i
example : tests check_8d9d6755b5dc_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第五十三条（节选）　违反本条例规定，在一般管理区域内饲养烈性犬只、大型犬只，有下列行为之一的，由公安机关责令改正；拒不改正的，处五百元罚款，可以没收犬只：（一）未实行圈养、拴养的；（二）外出不束牵引带或者牵引带长度超过1.2米的；
按共同前提逐项核对前两项归属
-/
def check_8d9d6755b5dc_53 : Rule :=
  ⟨"违反本条例规定，在一般管理区域内饲养烈性犬只、大型犬只，有下列行为之一的，由公安机关责令改正；拒不改正的，处五百元罚款，可以没收犬只", .member, "未实行圈养、拴养的", "外出不束牵引带或者牵引带长度超过1.2米的"⟩
theorem rule_8d9d6755b5dc_53 (e : Evidence) (i : Position) :
    review check_8d9d6755b5dc_53 e i = .listed ↔
    e.applies check_8d9d6755b5dc_53 i (words check_8d9d6755b5dc_53 i) = .yes ∧
    e.fact check_8d9d6755b5dc_53 i (words check_8d9d6755b5dc_53 i) = .yes :=
  positive_iff check_8d9d6755b5dc_53 e i
example : tests check_8d9d6755b5dc_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第十八条（节选）　养护作业应当符合下列规定：（一）养护维修单位应当具有与养护规模相适应的专业技术人员和养护维修队伍，配备专用养护维修车辆和机械设备。（二）养护维修人员进行养护维修作业时，应当穿着统一的安全标识服，按照规定设置作业现场标志，采取安全措施，保障车辆、行人交通安全。
按共同前提逐项核对前两项归属
-/
def check_51625aff058f_18 : Rule :=
  ⟨"养护作业应当符合下列规定", .member, "养护维修单位应当具有与养护规模相适应的专业技术人员和养护维修队伍，配备专用养护维修车辆和机械设备", "养护维修人员进行养护维修作业时，应当穿着统一的安全标识服，按照规定设置作业现场标志，采取安全措施，保障车辆、行人交通安全"⟩
theorem rule_51625aff058f_18 (e : Evidence) (i : Position) :
    review check_51625aff058f_18 e i = .listed ↔
    e.applies check_51625aff058f_18 i (words check_51625aff058f_18 i) = .yes ∧
    e.fact check_51625aff058f_18 i (words check_51625aff058f_18 i) = .yes :=
  positive_iff check_51625aff058f_18 e i
example : tests check_51625aff058f_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第四十一条（节选）　本办法中下列用语的含义：（一）非道路移动机械，是指不在道路上行驶的工程、农业等机械，包括工业钻探设备，工程机械（装载机、推土机、压路机、挖掘机、打桩机、沥青摊铺机、非公路用卡车、平地机、叉车等），农业机械（大型拖拉机、联合收割机等），林业机械，材料装卸机械，机场地勤设备等。（二）排放控制系统，是指装载于机动车船、非道路移动机械等的污染控制、排放诊断、远程排放管理终端等系统。
按共同前提逐项核对前两项归属
-/
def check_6ba9e0822b7a_41 : Rule :=
  ⟨"本办法中下列用语的含义", .member, "非道路移动机械，是指不在道路上行驶的工程、农业等机械，包括工业钻探设备，工程机械（装载机、推土机、压路机、挖掘机、打桩机、沥青摊铺机、非公路用卡车、平地机、叉车等），农业机械（大型拖拉机、联合收割机等），林业机械，材料装卸机械，机场地勤设备等", "排放控制系统，是指装载于机动车船、非道路移动机械等的污染控制、排放诊断、远程排放管理终端等系统"⟩
theorem rule_6ba9e0822b7a_41 (e : Evidence) (i : Position) :
    review check_6ba9e0822b7a_41 e i = .listed ↔
    e.applies check_6ba9e0822b7a_41 i (words check_6ba9e0822b7a_41 i) = .yes ∧
    e.fact check_6ba9e0822b7a_41 i (words check_6ba9e0822b7a_41 i) = .yes :=
  positive_iff check_6ba9e0822b7a_41 e i
example : tests check_6ba9e0822b7a_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第四十七条（节选）　森林火灾分为：（一）一般森林火灾：受害森林面积在1公顷以下或者其他林地起火的，或者死亡1人以上3人以下的，或者重伤1人以上10人以下的；（二）较大森林火灾：受害森林面积在1公顷以上100公顷以下的，或者死亡3人以上10人以下的，或者重伤10人以上50人以下的；
按共同前提逐项核对前两项归属
-/
def check_79e935a19015_47 : Rule :=
  ⟨"森林火灾分为", .member, "一般森林火灾：受害森林面积在1公顷以下或者其他林地起火的，或者死亡1人以上3人以下的，或者重伤1人以上10人以下的", "较大森林火灾：受害森林面积在1公顷以上100公顷以下的，或者死亡3人以上10人以下的，或者重伤10人以上50人以下的"⟩
theorem rule_79e935a19015_47 (e : Evidence) (i : Position) :
    review check_79e935a19015_47 e i = .listed ↔
    e.applies check_79e935a19015_47 i (words check_79e935a19015_47 i) = .yes ∧
    e.fact check_79e935a19015_47 i (words check_79e935a19015_47 i) = .yes :=
  positive_iff check_79e935a19015_47 e i
example : tests check_79e935a19015_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
