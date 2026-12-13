import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第四条（节选）　制定地方性法规应当遵循立法法规定的基本原则，
正向行为及其限定核对
-/
def check_f406f8e72cc4_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "遵循", "立法法规定的基本原则"⟩
theorem rule_f406f8e72cc4_4 (e : Evidence) :
    review check_f406f8e72cc4_4 e = .fulfilled ∨ review check_f406f8e72cc4_4 e = .exercised ∨
      review check_f406f8e72cc4_4 e = .prohibited ↔ occurred check_f406f8e72cc4_4 e :=
  event_iff check_f406f8e72cc4_4 e
example : tests check_f406f8e72cc4_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第五十二条（节选）　地方性法规应当明确规定施行日期。
正向行为及其限定核对
-/
def check_f406f8e72cc4_52 : Rule :=
  ⟨"地方性法规", .duty, none, "明确", "规定施行日期"⟩
theorem rule_f406f8e72cc4_52 (e : Evidence) :
    review check_f406f8e72cc4_52 e = .fulfilled ∨ review check_f406f8e72cc4_52 e = .exercised ∨
      review check_f406f8e72cc4_52 e = .prohibited ↔ occurred check_f406f8e72cc4_52 e :=
  event_iff check_f406f8e72cc4_52 e
example : tests check_f406f8e72cc4_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第五十四条（节选）　地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_f406f8e72cc4_54 : Rule :=
  ⟨"地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_f406f8e72cc4_54 (e : Evidence) :
    review check_f406f8e72cc4_54 e = .fulfilled ∨ review check_f406f8e72cc4_54 e = .exercised ∨
      review check_f406f8e72cc4_54 e = .prohibited ↔ occurred check_f406f8e72cc4_54 e :=
  event_iff check_f406f8e72cc4_54 e
example : tests check_f406f8e72cc4_54 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第七条（节选）　市及保护区所在地县(区)人民政府应当保障保护区规划、建设、管理、保护和利用等活动所需的资金。
正向行为及其限定核对
-/
def check_8ea69aa23dd1_7 : Rule :=
  ⟨"市及保护区所在地县(区)人民政府", .duty, none, "保障", "保护区规划、建设、管理、保护和利用等活动所需的资金"⟩
theorem rule_8ea69aa23dd1_7 (e : Evidence) :
    review check_8ea69aa23dd1_7 e = .fulfilled ∨ review check_8ea69aa23dd1_7 e = .exercised ∨
      review check_8ea69aa23dd1_7 e = .prohibited ↔ occurred check_8ea69aa23dd1_7 e :=
  event_iff check_8ea69aa23dd1_7 e
example : tests check_8ea69aa23dd1_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第二十三条（节选）　因开发利用造成保护区资源、生态环境、自然景观、水下文物、历史遗迹、自然地质地貌破坏和环境污染的单位和个人，应当承担损害赔偿和修复补偿责任以及法律、法规规定的其他责任。
正向行为及其限定核对
-/
def check_8ea69aa23dd1_23 : Rule :=
  ⟨"因开发利用造成保护区资源、生态环境、自然景观、水下文物、历史遗迹、自然地质地貌破坏和环境污染的单位和个人，", .duty, none, "承担", "损害赔偿和修复补偿责任以及法律、法规规定的其他责任"⟩
theorem rule_8ea69aa23dd1_23 (e : Evidence) :
    review check_8ea69aa23dd1_23 e = .fulfilled ∨ review check_8ea69aa23dd1_23 e = .exercised ∨
      review check_8ea69aa23dd1_23 e = .prohibited ↔ occurred check_8ea69aa23dd1_23 e :=
  event_iff check_8ea69aa23dd1_23 e
example : tests check_8ea69aa23dd1_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第十二条（节选）　城市绿化用水、景观用水应当采用节水技术，
正向行为及其限定核对
-/
def check_c4dc3e24eb88_12 : Rule :=
  ⟨"城市绿化用水、景观用水", .duty, none, "采用", "节水技术"⟩
theorem rule_c4dc3e24eb88_12 (e : Evidence) :
    review check_c4dc3e24eb88_12 e = .fulfilled ∨ review check_c4dc3e24eb88_12 e = .exercised ∨
      review check_c4dc3e24eb88_12 e = .prohibited ↔ occurred check_c4dc3e24eb88_12 e :=
  event_iff check_c4dc3e24eb88_12 e
example : tests check_c4dc3e24eb88_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第十四条（节选）　市中心城区应当规划二千至五千平方米的公园绿地三百米服务半径全覆盖，
正向行为及其限定核对
-/
def check_c4dc3e24eb88_14 : Rule :=
  ⟨"市中心城区", .duty, none, "规划", "二千至五千平方米的公园绿地三百米服务半径全覆盖"⟩
theorem rule_c4dc3e24eb88_14 (e : Evidence) :
    review check_c4dc3e24eb88_14 e = .fulfilled ∨ review check_c4dc3e24eb88_14 e = .exercised ∨
      review check_c4dc3e24eb88_14 e = .prohibited ↔ occurred check_c4dc3e24eb88_14 e :=
  event_iff check_c4dc3e24eb88_14 e
example : tests check_c4dc3e24eb88_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第十六条（节选）　行道树应当选择适宜的树种，
正向行为及其限定核对
-/
def check_c4dc3e24eb88_16 : Rule :=
  ⟨"行道树", .duty, none, "选择", "适宜的树种"⟩
theorem rule_c4dc3e24eb88_16 (e : Evidence) :
    review check_c4dc3e24eb88_16 e = .fulfilled ∨ review check_c4dc3e24eb88_16 e = .exercised ∨
      review check_c4dc3e24eb88_16 e = .prohibited ↔ occurred check_c4dc3e24eb88_16 e :=
  event_iff check_c4dc3e24eb88_16 e
example : tests check_c4dc3e24eb88_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第三十一条（节选）　树龄超过五十年或者具有特别价值的城市树木应当列入城市古树名木后备资源，
正向行为及其限定核对
-/
def check_c4dc3e24eb88_31 : Rule :=
  ⟨"树龄超过五十年或者具有特别价值的城市树木", .duty, none, "列入", "城市古树名木后备资源"⟩
theorem rule_c4dc3e24eb88_31 (e : Evidence) :
    review check_c4dc3e24eb88_31 e = .fulfilled ∨ review check_c4dc3e24eb88_31 e = .exercised ∨
      review check_c4dc3e24eb88_31 e = .prohibited ↔ occurred check_c4dc3e24eb88_31 e :=
  event_iff check_c4dc3e24eb88_31 e
example : tests check_c4dc3e24eb88_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第十四条（节选）　招牌设置应当符合招牌设置技术规范，
正向行为及其限定核对
-/
def check_ac2e5769b9c7_14 : Rule :=
  ⟨"招牌设置", .duty, none, "符合", "招牌设置技术规范"⟩
theorem rule_ac2e5769b9c7_14 (e : Evidence) :
    review check_ac2e5769b9c7_14 e = .fulfilled ∨ review check_ac2e5769b9c7_14 e = .exercised ∨
      review check_ac2e5769b9c7_14 e = .prohibited ↔ occurred check_ac2e5769b9c7_14 e :=
  event_iff check_ac2e5769b9c7_14 e
example : tests check_ac2e5769b9c7_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第三十条（节选）　其他电梯维护保养单位应当服从调度指令及时处置。
正向行为及其限定核对
-/
def check_c08b5b96b71b_30 : Rule :=
  ⟨"其他电梯维护保养单位", .duty, none, "服从", "调度指令及时处置"⟩
theorem rule_c08b5b96b71b_30 (e : Evidence) :
    review check_c08b5b96b71b_30 e = .fulfilled ∨ review check_c08b5b96b71b_30 e = .exercised ∨
      review check_c08b5b96b71b_30 e = .prohibited ↔ occurred check_c08b5b96b71b_30 e :=
  event_iff check_c08b5b96b71b_30 e
example : tests check_c08b5b96b71b_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第三十六条（节选）　电梯安装、改造、修理、维护保养等单位以及检验、检测机构不得采用更改软件程序、变动硬件设施、设置不公开的使用密码等手段设置技术障碍，
禁止行为与对象同案核对
-/
def check_c08b5b96b71b_36 : Rule :=
  ⟨"电梯安装、改造、修理、维护保养等单位以及检验、检测机构", .ban, none, "采用", "更改软件程序、变动硬件设施、设置不公开的使用密码等手段设置技术障碍"⟩
theorem rule_c08b5b96b71b_36 (e : Evidence) :
    review check_c08b5b96b71b_36 e = .fulfilled ∨ review check_c08b5b96b71b_36 e = .exercised ∨
      review check_c08b5b96b71b_36 e = .prohibited ↔ occurred check_c08b5b96b71b_36 e :=
  event_iff check_c08b5b96b71b_36 e
example : tests check_c08b5b96b71b_36 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第三十七条（节选）　市场监督管理部门应当采用双随机的方式对电梯进行日常监督检查，
正向行为及其限定核对
-/
def check_c08b5b96b71b_37 : Rule :=
  ⟨"市场监督管理部门", .duty, none, "采用", "双随机的方式对电梯进行日常监督检查"⟩
theorem rule_c08b5b96b71b_37 (e : Evidence) :
    review check_c08b5b96b71b_37 e = .fulfilled ∨ review check_c08b5b96b71b_37 e = .exercised ∨
      review check_c08b5b96b71b_37 e = .prohibited ↔ occurred check_c08b5b96b71b_37 e :=
  event_iff check_c08b5b96b71b_37 e
example : tests check_c08b5b96b71b_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第二十六条（节选）　对纳入网格化服务管理事项清单的事项,有关业务主管部门应当落实专门的人员进行业务指导、提供信息技术支持,配置相应的经费,并加强工作监督。
正向行为及其限定核对
-/
def check_17ccaf099dbb_26 : Rule :=
  ⟨"对纳入网格化服务管理事项清单的事项,有关业务主管部门", .duty, none, "落实", "专门的人员进行业务指导、提供信息技术支持,配置相应的经费,并加强工作监督"⟩
theorem rule_17ccaf099dbb_26 (e : Evidence) :
    review check_17ccaf099dbb_26 e = .fulfilled ∨ review check_17ccaf099dbb_26 e = .exercised ∨
      review check_17ccaf099dbb_26 e = .prohibited ↔ occurred check_17ccaf099dbb_26 e :=
  event_iff check_17ccaf099dbb_26 e
example : tests check_17ccaf099dbb_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
