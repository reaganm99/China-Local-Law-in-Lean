import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第十六条（节选）　科技、经济和信息化、市场监督管理等部门应当支持企业自建或者并购研发机构，
正向行为及其限定核对
-/
def check_99ca78556179_16 : Rule :=
  ⟨"科技、经济和信息化、市场监督管理等部门", .duty, none, "支持", "企业自建或者并购研发机构"⟩
theorem rule_99ca78556179_16 (e : Evidence) :
    review check_99ca78556179_16 e = .fulfilled ∨ review check_99ca78556179_16 e = .exercised ∨
      review check_99ca78556179_16 e = .prohibited ↔ occurred check_99ca78556179_16 e :=
  event_iff check_99ca78556179_16 e
example : tests check_99ca78556179_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第十一条（节选）　信安湖水生态环境质量应当达到《地表水环境质量标准》Ⅲ类限值要求。
正向行为及其限定核对
-/
def check_13b9d075f0b8_11 : Rule :=
  ⟨"信安湖水生态环境质量", .duty, none, "达到", "《地表水环境质量标准》Ⅲ类限值要求"⟩
theorem rule_13b9d075f0b8_11 (e : Evidence) :
    review check_13b9d075f0b8_11 e = .fulfilled ∨ review check_13b9d075f0b8_11 e = .exercised ∨
      review check_13b9d075f0b8_11 e = .prohibited ↔ occurred check_13b9d075f0b8_11 e :=
  event_iff check_13b9d075f0b8_11 e
example : tests check_13b9d075f0b8_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第二十三条（节选）　码头应当设置含油污水、垃圾等船舶污染物、废弃物的接收与处理设施。
正向行为及其限定核对
-/
def check_13b9d075f0b8_23 : Rule :=
  ⟨"码头", .duty, none, "设置", "含油污水、垃圾等船舶污染物、废弃物的接收与处理设施"⟩
theorem rule_13b9d075f0b8_23 (e : Evidence) :
    review check_13b9d075f0b8_23 e = .fulfilled ∨ review check_13b9d075f0b8_23 e = .exercised ∨
      review check_13b9d075f0b8_23 e = .prohibited ↔ occurred check_13b9d075f0b8_23 e :=
  event_iff check_13b9d075f0b8_23 e
example : tests check_13b9d075f0b8_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第四条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》确定的基本原则，
正向行为及其限定核对
-/
def check_d830d133f043_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "遵循", "《中华人民共和国立法法》确定的基本原则"⟩
theorem rule_d830d133f043_4 (e : Evidence) :
    review check_d830d133f043_4 e = .fulfilled ∨ review check_d830d133f043_4 e = .exercised ∨
      review check_d830d133f043_4 e = .prohibited ↔ occurred check_d830d133f043_4 e :=
  event_iff check_d830d133f043_4 e
example : tests check_d830d133f043_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第五十二条（节选）　地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_d830d133f043_52 : Rule :=
  ⟨"地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_d830d133f043_52 (e : Evidence) :
    review check_d830d133f043_52 e = .fulfilled ∨ review check_d830d133f043_52 e = .exercised ∨
      review check_d830d133f043_52 e = .prohibited ↔ occurred check_d830d133f043_52 e :=
  event_iff check_d830d133f043_52 e
example : tests check_d830d133f043_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第三十九条（节选）　文化旅游、发展改革、财政、自然资源和规划等主管部门应当落实国家、省、市文化和旅游产业优惠扶持政策，
正向行为及其限定核对
-/
def check_a7216d840af1_39 : Rule :=
  ⟨"文化旅游、发展改革、财政、自然资源和规划等主管部门", .duty, none, "落实", "国家、省、市文化和旅游产业优惠扶持政策"⟩
theorem rule_a7216d840af1_39 (e : Evidence) :
    review check_a7216d840af1_39 e = .fulfilled ∨ review check_a7216d840af1_39 e = .exercised ∨
      review check_a7216d840af1_39 e = .prohibited ↔ occurred check_a7216d840af1_39 e :=
  event_iff check_a7216d840af1_39 e
example : tests check_a7216d840af1_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第十三条（节选）　网格长是所在网格的服务管理工作总责任人，应当组织专职网格员、兼职网格员做好本条例第十条第一款规定的工作事项。
正向行为及其限定核对
-/
def check_5846782de0c8_13 : Rule :=
  ⟨"网格长是所在网格的服务管理工作总责任人，", .duty, none, "组织", "专职网格员、兼职网格员做好本条例第十条第一款规定的工作事项"⟩
theorem rule_5846782de0c8_13 (e : Evidence) :
    review check_5846782de0c8_13 e = .fulfilled ∨ review check_5846782de0c8_13 e = .exercised ∨
      review check_5846782de0c8_13 e = .prohibited ↔ occurred check_5846782de0c8_13 e :=
  event_iff check_5846782de0c8_13 e
example : tests check_5846782de0c8_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文节选
第二十五条（节选）　城区水域管理单位，应当做好水面垃圾收集设施的日常维护保养工作，
正向行为及其限定核对
-/
def check_982e4f2c8726_25 : Rule :=
  ⟨"城区水域管理单位，", .duty, none, "做好", "水面垃圾收集设施的日常维护保养工作"⟩
theorem rule_982e4f2c8726_25 (e : Evidence) :
    review check_982e4f2c8726_25 e = .fulfilled ∨ review check_982e4f2c8726_25 e = .exercised ∨
      review check_982e4f2c8726_25 e = .prohibited ↔ occurred check_982e4f2c8726_25 e :=
  event_iff check_982e4f2c8726_25 e
example : tests check_982e4f2c8726_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第十四条（节选）　饲养宠物应当遵守市容环境卫生管理等有关规定，
正向行为及其限定核对
-/
def check_96feec3a0e45_14 : Rule :=
  ⟨"饲养宠物", .duty, none, "遵守", "市容环境卫生管理等有关规定"⟩
theorem rule_96feec3a0e45_14 (e : Evidence) :
    review check_96feec3a0e45_14 e = .fulfilled ∨ review check_96feec3a0e45_14 e = .exercised ∨
      review check_96feec3a0e45_14 e = .prohibited ↔ occurred check_96feec3a0e45_14 e :=
  event_iff check_96feec3a0e45_14 e
example : tests check_96feec3a0e45_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第三十六条（节选）　市、县（市、区）精神文明建设委员会办事机构应当设立不文明行为曝光平台，
正向行为及其限定核对
-/
def check_96feec3a0e45_36 : Rule :=
  ⟨"市、县（市、区）精神文明建设委员会办事机构", .duty, none, "设立", "不文明行为曝光平台"⟩
theorem rule_96feec3a0e45_36 (e : Evidence) :
    review check_96feec3a0e45_36 e = .fulfilled ∨ review check_96feec3a0e45_36 e = .exercised ∨
      review check_96feec3a0e45_36 e = .prohibited ↔ occurred check_96feec3a0e45_36 e :=
  event_iff check_96feec3a0e45_36 e
example : tests check_96feec3a0e45_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第十二条（节选）　建设单位、电梯管理责任人和通信运营商应当保障电梯井道、轿厢的通讯信号覆盖，
正向行为及其限定核对
-/
def check_3bfcc3faa787_12 : Rule :=
  ⟨"建设单位、电梯管理责任人和通信运营商", .duty, none, "保障", "电梯井道、轿厢的通讯信号覆盖"⟩
theorem rule_3bfcc3faa787_12 (e : Evidence) :
    review check_3bfcc3faa787_12 e = .fulfilled ∨ review check_3bfcc3faa787_12 e = .exercised ∨
      review check_3bfcc3faa787_12 e = .prohibited ↔ occurred check_3bfcc3faa787_12 e :=
  event_iff check_3bfcc3faa787_12 e
example : tests check_3bfcc3faa787_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第二十八条（节选）　商务、交通运输、住房和城乡建设、民政、国有资产监督管理等部门应当制定相关激励政策。
正向行为及其限定核对
-/
def check_4d16a80d1738_28 : Rule :=
  ⟨"商务、交通运输、住房和城乡建设、民政、国有资产监督管理等部门", .duty, none, "制定", "相关激励政策"⟩
theorem rule_4d16a80d1738_28 (e : Evidence) :
    review check_4d16a80d1738_28 e = .fulfilled ∨ review check_4d16a80d1738_28 e = .exercised ∨
      review check_4d16a80d1738_28 e = .prohibited ↔ occurred check_4d16a80d1738_28 e :=
  event_iff check_4d16a80d1738_28 e
example : tests check_4d16a80d1738_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
