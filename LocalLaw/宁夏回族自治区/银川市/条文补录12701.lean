import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第二条（节选）　本条例所称非公有制经济组织是指私营企业(个人独资企业、个人合伙企业、个人控股企业)，港、澳、台商和外商独资或控股的企业，个体工商户。
本法规术语与完整定义的双向比对
-/
def check_00995239f6f3_2 : Rule :=
  ⟨"非公有制经济组织", "私营企业(个人独资企业、个人合伙企业、个人控股企业)，港、澳、台商和外商独资或控股的企业，个体工商户"⟩
theorem rule_00995239f6f3_2 (e : Review) :
    assess check_00995239f6f3_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_00995239f6f3_2.term = .yes ∧
      ((e.description check_00995239f6f3_2.meaning = .yes ∧ e.usage check_00995239f6f3_2.term = .no) ∨
       (e.description check_00995239f6f3_2.meaning = .no ∧ e.usage check_00995239f6f3_2.term = .yes)) :=
  conflict_iff check_00995239f6f3_2 e
example : tests check_00995239f6f3_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第二十八条（节选）　本条例所称交通运输噪声，是指机动车、铁路机车车辆、城市轨道交通车辆、机动船舶、航空器等交通运输工具在运行时产生的干扰周围生活环境的声音。
本法规术语与完整定义的双向比对
-/
def check_7ce56fcc2d7c_28 : Rule :=
  ⟨"交通运输噪声", "机动车、铁路机车车辆、城市轨道交通车辆、机动船舶、航空器等交通运输工具在运行时产生的干扰周围生活环境的声音"⟩
theorem rule_7ce56fcc2d7c_28 (e : Review) :
    assess check_7ce56fcc2d7c_28 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7ce56fcc2d7c_28.term = .yes ∧
      ((e.description check_7ce56fcc2d7c_28.meaning = .yes ∧ e.usage check_7ce56fcc2d7c_28.term = .no) ∨
       (e.description check_7ce56fcc2d7c_28.meaning = .no ∧ e.usage check_7ce56fcc2d7c_28.term = .yes)) :=
  conflict_iff check_7ce56fcc2d7c_28 e
example : tests check_7ce56fcc2d7c_28 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第三十四条（节选）　本条例所称社会生活噪声，是指人为活动产生的除工业噪声、建筑施工噪声和交通运输噪声之外的干扰周围生活环境的声音。
本法规术语与完整定义的双向比对
-/
def check_7ce56fcc2d7c_34 : Rule :=
  ⟨"社会生活噪声", "人为活动产生的除工业噪声、建筑施工噪声和交通运输噪声之外的干扰周围生活环境的声音"⟩
theorem rule_7ce56fcc2d7c_34 (e : Review) :
    assess check_7ce56fcc2d7c_34 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7ce56fcc2d7c_34.term = .yes ∧
      ((e.description check_7ce56fcc2d7c_34.meaning = .yes ∧ e.usage check_7ce56fcc2d7c_34.term = .no) ∨
       (e.description check_7ce56fcc2d7c_34.meaning = .no ∧ e.usage check_7ce56fcc2d7c_34.term = .yes)) :=
  conflict_iff check_7ce56fcc2d7c_34 e
example : tests check_7ce56fcc2d7c_34 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第四十三条（节选）　本条例所称供热设施是指热源、供热管网、换热站、泵站、阀门室（井）、计量器具、室内管道、散热设备及附件等。
本法规术语与完整定义的双向比对
-/
def check_7643bc850a98_43 : Rule :=
  ⟨"供热设施", "热源、供热管网、换热站、泵站、阀门室（井）、计量器具、室内管道、散热设备及附件等"⟩
theorem rule_7643bc850a98_43 (e : Review) :
    assess check_7643bc850a98_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7643bc850a98_43.term = .yes ∧
      ((e.description check_7643bc850a98_43.meaning = .yes ∧ e.usage check_7643bc850a98_43.term = .no) ∨
       (e.description check_7643bc850a98_43.meaning = .no ∧ e.usage check_7643bc850a98_43.term = .yes)) :=
  conflict_iff check_7643bc850a98_43 e
example : tests check_7643bc850a98_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第三十条（节选）　本条例所称环境卫生设施，是指城市公共卫生设施和维护城市环境卫生作业的专用设施和工具，包括环境卫生专用标志、环境卫生专用车辆及其停车场、垃圾转运站、垃圾容器和垃圾、粪便处理厂（场）、公共厕所、公共张贴栏等。
本法规术语与完整定义的双向比对
-/
def check_0375b653bad7_30 : Rule :=
  ⟨"环境卫生设施", "城市公共卫生设施和维护城市环境卫生作业的专用设施和工具，包括环境卫生专用标志、环境卫生专用车辆及其停车场、垃圾转运站、垃圾容器和垃圾、粪便处理厂（场）、公共厕所、公共张贴栏等"⟩
theorem rule_0375b653bad7_30 (e : Review) :
    assess check_0375b653bad7_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0375b653bad7_30.term = .yes ∧
      ((e.description check_0375b653bad7_30.meaning = .yes ∧ e.usage check_0375b653bad7_30.term = .no) ∨
       (e.description check_0375b653bad7_30.meaning = .no ∧ e.usage check_0375b653bad7_30.term = .yes)) :=
  conflict_iff check_0375b653bad7_30 e
example : tests check_0375b653bad7_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第三条（节选）　本条例所称户外广告设施，是指利用建(构)筑物、市政设施、道路、广场、水域、空间以及公共交通设施等载体设立的户外电子显示屏(牌)、灯箱、霓虹灯、展示牌、招贴栏、实物模型、充气物、彩旗、布幔、横幅等用于发布商业广告和公益广告的设施(以下统称户外广告设施)。
本法规术语与完整定义的双向比对
-/
def check_eb1a1ed4a351_3 : Rule :=
  ⟨"户外广告设施", "利用建(构)筑物、市政设施、道路、广场、水域、空间以及公共交通设施等载体设立的户外电子显示屏(牌)、灯箱、霓虹灯、展示牌、招贴栏、实物模型、充气物、彩旗、布幔、横幅等用于发布商业广告和公益广告的设施(以下统称户外广告设施)"⟩
theorem rule_eb1a1ed4a351_3 (e : Review) :
    assess check_eb1a1ed4a351_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_eb1a1ed4a351_3.term = .yes ∧
      ((e.description check_eb1a1ed4a351_3.meaning = .yes ∧ e.usage check_eb1a1ed4a351_3.term = .no) ∨
       (e.description check_eb1a1ed4a351_3.meaning = .no ∧ e.usage check_eb1a1ed4a351_3.term = .yes)) :=
  conflict_iff check_eb1a1ed4a351_3 e
example : tests check_eb1a1ed4a351_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第三条（节选）　本条例所称智慧城市是指运用互联网、物联网、云计算、大数据、空间地理信息等信息技术，促进城市规划、建设、管理和服务智慧化，构建惠民、利民、便民的现代城市智慧式管理、运行和公共服务系统。
本法规术语与完整定义的双向比对
-/
def check_92b08fe211a7_3 : Rule :=
  ⟨"智慧城市", "运用互联网、物联网、云计算、大数据、空间地理信息等信息技术，促进城市规划、建设、管理和服务智慧化，构建惠民、利民、便民的现代城市智慧式管理、运行和公共服务系统"⟩
theorem rule_92b08fe211a7_3 (e : Review) :
    assess check_92b08fe211a7_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_92b08fe211a7_3.term = .yes ∧
      ((e.description check_92b08fe211a7_3.meaning = .yes ∧ e.usage check_92b08fe211a7_3.term = .no) ∨
       (e.description check_92b08fe211a7_3.meaning = .no ∧ e.usage check_92b08fe211a7_3.term = .yes)) :=
  conflict_iff check_92b08fe211a7_3 e
example : tests check_92b08fe211a7_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第十二条（节选）　本条例所称信息基础设施是指通信网、广播电视网、互联网、物联网、云计算基础设施、公共大数据平台、感知网络及其支持环境设施等。
本法规术语与完整定义的双向比对
-/
def check_92b08fe211a7_12 : Rule :=
  ⟨"信息基础设施", "通信网、广播电视网、互联网、物联网、云计算基础设施、公共大数据平台、感知网络及其支持环境设施等"⟩
theorem rule_92b08fe211a7_12 (e : Review) :
    assess check_92b08fe211a7_12 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_92b08fe211a7_12.term = .yes ∧
      ((e.description check_92b08fe211a7_12.meaning = .yes ∧ e.usage check_92b08fe211a7_12.term = .no) ∨
       (e.description check_92b08fe211a7_12.meaning = .no ∧ e.usage check_92b08fe211a7_12.term = .yes)) :=
  conflict_iff check_92b08fe211a7_12 e
example : tests check_92b08fe211a7_12 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第二条（节选）　本条例所称贺兰山岩画，是指分布在银川市行政区域内贺兰山东麓诸山口及荒漠草原上，由古代人类用石器、金属器磨刻、凿刻或者使用颜料绘制在岩石上的，反映当时人类活动及自然、社会形态的图画、符号等历史文化遗存。
本法规术语与完整定义的双向比对
-/
def check_00cc04e32c86_2 : Rule :=
  ⟨"贺兰山岩画", "分布在银川市行政区域内贺兰山东麓诸山口及荒漠草原上，由古代人类用石器、金属器磨刻、凿刻或者使用颜料绘制在岩石上的，反映当时人类活动及自然、社会形态的图画、符号等历史文化遗存"⟩
theorem rule_00cc04e32c86_2 (e : Review) :
    assess check_00cc04e32c86_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_00cc04e32c86_2.term = .yes ∧
      ((e.description check_00cc04e32c86_2.meaning = .yes ∧ e.usage check_00cc04e32c86_2.term = .no) ∨
       (e.description check_00cc04e32c86_2.meaning = .no ∧ e.usage check_00cc04e32c86_2.term = .yes)) :=
  conflict_iff check_00cc04e32c86_2 e
example : tests check_00cc04e32c86_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第四条（节选）　本条例所称青年志愿者组织是指从事志愿服务的公益性青年群众组织，包括各级青年志愿青协会及其下属的青年志愿者服务站(队)等。
本法规术语与完整定义的双向比对
-/
def check_c05034812ede_4 : Rule :=
  ⟨"青年志愿者组织", "从事志愿服务的公益性青年群众组织，包括各级青年志愿青协会及其下属的青年志愿者服务站(队)等"⟩
theorem rule_c05034812ede_4 (e : Review) :
    assess check_c05034812ede_4 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c05034812ede_4.term = .yes ∧
      ((e.description check_c05034812ede_4.meaning = .yes ∧ e.usage check_c05034812ede_4.term = .no) ∨
       (e.description check_c05034812ede_4.meaning = .no ∧ e.usage check_c05034812ede_4.term = .yes)) :=
  conflict_iff check_c05034812ede_4 e
example : tests check_c05034812ede_4 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
