import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第五条（节选）　风景区规划应当纳入市城乡规划，并与市国民经济和社会发展规划相协调。
同案两步履行核对
-/
def check_1cd05361d3a9_5 : Rule :=
  ⟨"风景区规划应当", "纳入市城乡规划", "并", "与市国民经济和社会发展规划相协调", .must⟩
theorem rule_1cd05361d3a9_5 (e : Evidence) :
    review check_1cd05361d3a9_5 e = .met ↔ complete check_1cd05361d3a9_5 e :=
  met_iff check_1cd05361d3a9_5 e
example : tests check_1cd05361d3a9_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第十三条（节选）　深层地下空间应当作为远期开发资源加以保护，并预留开发利用条件。
同案两步履行核对
-/
def check_54790fd5b64a_13 : Rule :=
  ⟨"深层地下空间应当", "作为远期开发资源加以保护", "并", "预留开发利用条件", .must⟩
theorem rule_54790fd5b64a_13 (e : Evidence) :
    review check_54790fd5b64a_13 e = .met ↔ complete check_54790fd5b64a_13 e :=
  met_iff check_54790fd5b64a_13 e
example : tests check_54790fd5b64a_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第十五条（节选）　街道和公共场所的树木、绿篱、花坛（池）、草坪等，应当保持整洁，不得损毁、砍伐、攀折。
同案履行及禁止核对
-/
def check_17f102269b67_15 : Rule :=
  ⟨"街道和公共场所的树木、绿篱、花坛（池）、草坪等，应当", "保持整洁", "不得", "损毁、砍伐、攀折", .mustNot⟩
theorem rule_17f102269b67_15 (e : Evidence) :
    review check_17f102269b67_15 e = .met ↔ complete check_17f102269b67_15 e :=
  met_iff check_17f102269b67_15 e
example : tests check_17f102269b67_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第二十六条（节选）　在市区运行的交通运输车辆装载的液体和垃圾、粪便及煤炭、水泥、石子、黄沙等散装货物，应当密封或者覆盖，不得泄漏、遗撒。
同案履行及禁止核对
-/
def check_17f102269b67_26 : Rule :=
  ⟨"在市区运行的交通运输车辆装载的液体和垃圾、粪便及煤炭、水泥、石子、黄沙等散装货物，应当", "密封或者覆盖", "不得", "泄漏、遗撒", .mustNot⟩
theorem rule_17f102269b67_26 (e : Evidence) :
    review check_17f102269b67_26 e = .met ↔ complete check_17f102269b67_26 e :=
  met_iff check_17f102269b67_26 e
example : tests check_17f102269b67_26 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第八条（节选）　城市建筑外立面装饰装修应当使用安全、节能、环保的材料和工艺，不得使用国家禁用或者淘汰的建筑装饰、景观照明材料和施工工艺。
同案履行及禁止核对
-/
def check_c7341430f932_8 : Rule :=
  ⟨"城市建筑外立面装饰装修应当", "使用安全、节能、环保的材料和工艺", "不得", "使用国家禁用或者淘汰的建筑装饰、景观照明材料和施工工艺", .mustNot⟩
theorem rule_c7341430f932_8 (e : Evidence) :
    review check_c7341430f932_8 e = .met ↔ complete check_c7341430f932_8 e :=
  met_iff check_c7341430f932_8 e
example : tests check_c7341430f932_8 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第十三条（节选）　城市建筑外立面装饰装修，应当处理好排水、通行、通风、采光、安全等相邻关系，不得损害相邻权利人的合法权益。
同案履行及禁止核对
-/
def check_c7341430f932_13 : Rule :=
  ⟨"城市建筑外立面装饰装修，应当", "处理好排水、通行、通风、采光、安全等相邻关系", "不得", "损害相邻权利人的合法权益", .mustNot⟩
theorem rule_c7341430f932_13 (e : Evidence) :
    review check_c7341430f932_13 e = .met ↔ complete check_c7341430f932_13 e :=
  met_iff check_c7341430f932_13 e
example : tests check_c7341430f932_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第十一条（节选）　在堤坝上从事生产经营的单位和个人，应当服从水行政主管部门的安全监督管理，不得危害堤坝安全。
同案履行及禁止核对
-/
def check_84b1cc281337_11 : Rule :=
  ⟨"在堤坝上从事生产经营的单位和个人，应当", "服从水行政主管部门的安全监督管理", "不得", "危害堤坝安全", .mustNot⟩
theorem rule_84b1cc281337_11 (e : Evidence) :
    review check_84b1cc281337_11 e = .met ↔ complete check_84b1cc281337_11 e :=
  met_iff check_84b1cc281337_11 e
example : tests check_84b1cc281337_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第三十六条（节选）　经营快递业务的企业应当在快件处理场所配备栅栏或者隔离桩等设备，并设置人车分流标志；
同案两步履行核对
-/
def check_6d93102ff9e3_36 : Rule :=
  ⟨"经营快递业务的企业应当", "在快件处理场所配备栅栏或者隔离桩等设备", "并", "设置人车分流标志", .must⟩
theorem rule_6d93102ff9e3_36 (e : Evidence) :
    review check_6d93102ff9e3_36 e = .met ↔ complete check_6d93102ff9e3_36 e :=
  met_iff check_6d93102ff9e3_36 e
example : tests check_6d93102ff9e3_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第十六条（节选）　市、县（市）、区人民政府有关部门和残疾人联合会应当做好残疾人辅助性就业工作，扶持残疾人辅助性就业机构。
并列行动分别核对
-/
def check_77dfcd2e29d2_16 : Rule :=
  ⟨"市、县（市）、区人民政府有关部门和残疾人联合会应当", "做好残疾人辅助性就业工作", "", "扶持残疾人辅助性就业机构", .must⟩
theorem rule_77dfcd2e29d2_16 (e : Evidence) :
    review check_77dfcd2e29d2_16 e = .met ↔ complete check_77dfcd2e29d2_16 e :=
  met_iff check_77dfcd2e29d2_16 e
example : tests check_77dfcd2e29d2_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第二十条（节选）　残疾人携带必备的辅助器具以及盲人携带有识别标识的导盲犬出入公共场所、搭乘公共交通工具，应当给予便利，不得对辅助器具和导盲犬收费。
同案履行及禁止核对
-/
def check_77dfcd2e29d2_20 : Rule :=
  ⟨"残疾人携带必备的辅助器具以及盲人携带有识别标识的导盲犬出入公共场所、搭乘公共交通工具，应当", "给予便利", "不得", "对辅助器具和导盲犬收费", .mustNot⟩
theorem rule_77dfcd2e29d2_20 (e : Evidence) :
    review check_77dfcd2e29d2_20 e = .met ↔ complete check_77dfcd2e29d2_20 e :=
  met_iff check_77dfcd2e29d2_20 e
example : tests check_77dfcd2e29d2_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第二十三条（节选）　任何单位和个人都应当无偿为报警提供便利，不得阻拦报警。
同案履行及禁止核对
-/
def check_352ab8a51149_23 : Rule :=
  ⟨"任何单位和个人都应当", "无偿为报警提供便利", "不得", "阻拦报警", .mustNot⟩
theorem rule_352ab8a51149_23 (e : Evidence) :
    review check_352ab8a51149_23 e = .met ↔ complete check_352ab8a51149_23 e :=
  met_iff check_352ab8a51149_23 e
example : tests check_352ab8a51149_23 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第三十二条（节选）　对于跨行政区域、跨部门、跨行业或者涉及人数众多、新类型等重大疑难复杂矛盾纠纷，相关单位应当召开联席会议，加强会商研判、联动调处；
并列行动分别核对
-/
def check_a94ebaa7eec6_32 : Rule :=
  ⟨"对于跨行政区域、跨部门、跨行业或者涉及人数众多、新类型等重大疑难复杂矛盾纠纷，相关单位应当", "召开联席会议", "", "加强会商研判、联动调处", .must⟩
theorem rule_a94ebaa7eec6_32 (e : Evidence) :
    review check_a94ebaa7eec6_32 e = .met ↔ complete check_a94ebaa7eec6_32 e :=
  met_iff check_a94ebaa7eec6_32 e
example : tests check_a94ebaa7eec6_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
