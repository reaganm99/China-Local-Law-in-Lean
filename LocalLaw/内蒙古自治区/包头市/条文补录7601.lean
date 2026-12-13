import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文节选
第二十条（节选）　承担管护任务的单位和个人，应当确定专人培育管护，
正向行为及其限定核对
-/
def check_f22c9cd98c73_20 : Rule :=
  ⟨"承担管护任务的单位和个人，", .duty, none, "确定", "专人培育管护"⟩
theorem rule_f22c9cd98c73_20 (e : Evidence) :
    review check_f22c9cd98c73_20 e = .fulfilled ∨ review check_f22c9cd98c73_20 e = .exercised ∨
      review check_f22c9cd98c73_20 e = .prohibited ↔ occurred check_f22c9cd98c73_20 e :=
  event_iff check_f22c9cd98c73_20 e
example : tests check_f22c9cd98c73_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第二十三条（节选）　在五当召保护范围内的经营场所应当采用清洁燃料，
正向行为及其限定核对
-/
def check_4028106d266e_23 : Rule :=
  ⟨"在五当召保护范围内的经营场所", .duty, none, "采用", "清洁燃料"⟩
theorem rule_4028106d266e_23 (e : Evidence) :
    review check_4028106d266e_23 e = .fulfilled ∨ review check_4028106d266e_23 e = .exercised ∨
      review check_4028106d266e_23 e = .prohibited ↔ occurred check_4028106d266e_23 e :=
  event_iff check_4028106d266e_23 e
example : tests check_4028106d266e_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第六十二条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_3cb1c0258161_62 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_3cb1c0258161_62 (e : Evidence) :
    review check_3cb1c0258161_62 e = .fulfilled ∨ review check_3cb1c0258161_62 e = .exercised ∨
      review check_3cb1c0258161_62 e = .prohibited ↔ occurred check_3cb1c0258161_62 e :=
  event_iff check_3cb1c0258161_62 e
example : tests check_3cb1c0258161_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第十七条（节选）　市、旗县区人民政府及其有关部门应当优化创新服务体系，
正向行为及其限定核对
-/
def check_bdab6769688f_17 : Rule :=
  ⟨"市、旗县区人民政府及其有关部门", .duty, none, "优化", "创新服务体系"⟩
theorem rule_bdab6769688f_17 (e : Evidence) :
    review check_bdab6769688f_17 e = .fulfilled ∨ review check_bdab6769688f_17 e = .exercised ∨
      review check_bdab6769688f_17 e = .prohibited ↔ occurred check_bdab6769688f_17 e :=
  event_iff check_bdab6769688f_17 e
example : tests check_bdab6769688f_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第二十七条（节选）　供热单位收取热费，应当出具税务部门统一监制的票据或者银行代收费业务发票、网上电子发票。
正向行为及其限定核对
-/
def check_62d4cfe243e5_27 : Rule :=
  ⟨"供热单位收取热费，", .duty, none, "出具", "税务部门统一监制的票据或者银行代收费业务发票、网上电子发票"⟩
theorem rule_62d4cfe243e5_27 (e : Evidence) :
    review check_62d4cfe243e5_27 e = .fulfilled ∨ review check_62d4cfe243e5_27 e = .exercised ∨
      review check_62d4cfe243e5_27 e = .prohibited ↔ occurred check_62d4cfe243e5_27 e :=
  event_iff check_62d4cfe243e5_27 e
example : tests check_62d4cfe243e5_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第十二条（节选）　养犬人在年检时应当出示有效的养犬登记证和狂犬病免疫证明，
正向行为及其限定核对
-/
def check_b1f6bf4449de_12 : Rule :=
  ⟨"养犬人在年检时", .duty, none, "出示", "有效的养犬登记证和狂犬病免疫证明"⟩
theorem rule_b1f6bf4449de_12 (e : Evidence) :
    review check_b1f6bf4449de_12 e = .fulfilled ∨ review check_b1f6bf4449de_12 e = .exercised ∨
      review check_b1f6bf4449de_12 e = .prohibited ↔ occurred check_b1f6bf4449de_12 e :=
  event_iff check_b1f6bf4449de_12 e
example : tests check_b1f6bf4449de_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第十四条（节选）　再生水用水权可以纳入本市用水权交易平台。
可选行为及其限定核对
-/
def check_17accc1d7e15_14 : Rule :=
  ⟨"再生水用水权", .option, none, "纳入", "本市用水权交易平台"⟩
theorem rule_17accc1d7e15_14 (e : Evidence) :
    review check_17accc1d7e15_14 e = .fulfilled ∨ review check_17accc1d7e15_14 e = .exercised ∨
      review check_17accc1d7e15_14 e = .prohibited ↔ occurred check_17accc1d7e15_14 e :=
  event_iff check_17accc1d7e15_14 e
example : tests check_17accc1d7e15_14 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第二十五条（节选）　城乡规划组织编制机关，应当委托具有相应资质等级的单位承担城乡规划的具体编制工作。
正向行为及其限定核对
-/
def check_4bcc27febdad_25 : Rule :=
  ⟨"城乡规划组织编制机关，", .duty, none, "委托", "具有相应资质等级的单位承担城乡规划的具体编制工作"⟩
theorem rule_4bcc27febdad_25 (e : Evidence) :
    review check_4bcc27febdad_25 e = .fulfilled ∨ review check_4bcc27febdad_25 e = .exercised ∨
      review check_4bcc27febdad_25 e = .prohibited ↔ occurred check_4bcc27febdad_25 e :=
  event_iff check_4bcc27febdad_25 e
example : tests check_4bcc27febdad_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第三十一条（节选）　旧城区的改建，应当保护历史文化遗产和传统风貌，
正向行为及其限定核对
-/
def check_4bcc27febdad_31 : Rule :=
  ⟨"旧城区的改建，", .duty, none, "保护", "历史文化遗产和传统风貌"⟩
theorem rule_4bcc27febdad_31 (e : Evidence) :
    review check_4bcc27febdad_31 e = .fulfilled ∨ review check_4bcc27febdad_31 e = .exercised ∨
      review check_4bcc27febdad_31 e = .prohibited ↔ occurred check_4bcc27febdad_31 e :=
  event_iff check_4bcc27febdad_31 e
example : tests check_4bcc27febdad_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第七条（节选）　本市大力推广绿色公交，运营企业新增或者更换公共汽车应当采用新能源车，
正向行为及其限定核对
-/
def check_843d252c2bb0_7 : Rule :=
  ⟨"本市大力推广绿色公交，运营企业新增或者更换公共汽车", .duty, none, "采用", "新能源车"⟩
theorem rule_843d252c2bb0_7 (e : Evidence) :
    review check_843d252c2bb0_7 e = .fulfilled ∨ review check_843d252c2bb0_7 e = .exercised ∨
      review check_843d252c2bb0_7 e = .prohibited ↔ occurred check_843d252c2bb0_7 e :=
  event_iff check_843d252c2bb0_7 e
example : tests check_843d252c2bb0_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第十条（节选）　房地产开发企业的合法权益受法律保护，任何单位和个人不得侵占开发企业的正当收益，
禁止行为与对象同案核对
-/
def check_8b7e46a3ca14_10 : Rule :=
  ⟨"房地产开发企业的合法权益受法律保护，任何单位和个人", .ban, none, "侵占", "开发企业的正当收益"⟩
theorem rule_8b7e46a3ca14_10 (e : Evidence) :
    review check_8b7e46a3ca14_10 e = .fulfilled ∨ review check_8b7e46a3ca14_10 e = .exercised ∨
      review check_8b7e46a3ca14_10 e = .prohibited ↔ occurred check_8b7e46a3ca14_10 e :=
  event_iff check_8b7e46a3ca14_10 e
example : tests check_8b7e46a3ca14_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第十一条（节选）　房地产开发企业向市房产行政主管部门申报房地产开发项目时，必须填写《房地产开发项目建设条件意见书》，
正向行为及其限定核对
-/
def check_8b7e46a3ca14_11 : Rule :=
  ⟨"房地产开发企业向市房产行政主管部门申报房地产开发项目时，", .duty, none, "填写", "《房地产开发项目建设条件意见书》"⟩
theorem rule_8b7e46a3ca14_11 (e : Evidence) :
    review check_8b7e46a3ca14_11 e = .fulfilled ∨ review check_8b7e46a3ca14_11 e = .exercised ∨
      review check_8b7e46a3ca14_11 e = .prohibited ↔ occurred check_8b7e46a3ca14_11 e :=
  event_iff check_8b7e46a3ca14_11 e
example : tests check_8b7e46a3ca14_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第十四条（节选）　房地产开发项目必须严格履行基本建设程序，
正向行为及其限定核对
-/
def check_8b7e46a3ca14_14 : Rule :=
  ⟨"房地产开发项目", .duty, (some "严格"), "履行", "基本建设程序"⟩
theorem rule_8b7e46a3ca14_14 (e : Evidence) :
    review check_8b7e46a3ca14_14 e = .fulfilled ∨ review check_8b7e46a3ca14_14 e = .exercised ∨
      review check_8b7e46a3ca14_14 e = .prohibited ↔ occurred check_8b7e46a3ca14_14 e :=
  event_iff check_8b7e46a3ca14_14 e
example : tests check_8b7e46a3ca14_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第三十条（节选）　房地产开发企业自用或者出租的房地产，应当具有房地产权属证书。
正向行为及其限定核对
-/
def check_8b7e46a3ca14_30 : Rule :=
  ⟨"房地产开发企业自用或者出租的房地产，", .duty, none, "具有", "房地产权属证书"⟩
theorem rule_8b7e46a3ca14_30 (e : Evidence) :
    review check_8b7e46a3ca14_30 e = .fulfilled ∨ review check_8b7e46a3ca14_30 e = .exercised ∨
      review check_8b7e46a3ca14_30 e = .prohibited ↔ occurred check_8b7e46a3ca14_30 e :=
  event_iff check_8b7e46a3ca14_30 e
example : tests check_8b7e46a3ca14_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第二十七条（节选）　实施城市功能完善，应当优化城市空间结构和功能布局，
正向行为及其限定核对
-/
def check_ece0151f5db6_27 : Rule :=
  ⟨"实施城市功能完善，", .duty, none, "优化", "城市空间结构和功能布局"⟩
theorem rule_ece0151f5db6_27 (e : Evidence) :
    review check_ece0151f5db6_27 e = .fulfilled ∨ review check_ece0151f5db6_27 e = .exercised ∨
      review check_ece0151f5db6_27 e = .prohibited ↔ occurred check_ece0151f5db6_27 e :=
  event_iff check_ece0151f5db6_27 e
example : tests check_ece0151f5db6_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第二十九条（节选）　城市更新活动不得损害历史文化遗产的真实性和完整性，
禁止行为与对象同案核对
-/
def check_ece0151f5db6_29 : Rule :=
  ⟨"城市更新活动", .ban, none, "损害", "历史文化遗产的真实性和完整性"⟩
theorem rule_ece0151f5db6_29 (e : Evidence) :
    review check_ece0151f5db6_29 e = .fulfilled ∨ review check_ece0151f5db6_29 e = .exercised ∨
      review check_ece0151f5db6_29 e = .prohibited ↔ occurred check_ece0151f5db6_29 e :=
  event_iff check_ece0151f5db6_29 e
example : tests check_ece0151f5db6_29 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第九条（节选）　编制城市绿地系统规划，应当确定绿化目标和布局，
正向行为及其限定核对
-/
def check_fb6ea4ccd338_9 : Rule :=
  ⟨"编制城市绿地系统规划，", .duty, none, "确定", "绿化目标和布局"⟩
theorem rule_fb6ea4ccd338_9 (e : Evidence) :
    review check_fb6ea4ccd338_9 e = .fulfilled ∨ review check_fb6ea4ccd338_9 e = .exercised ∨
      review check_fb6ea4ccd338_9 e = .prohibited ↔ occurred check_fb6ea4ccd338_9 e :=
  event_iff check_fb6ea4ccd338_9 e
example : tests check_fb6ea4ccd338_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第三十一条（节选）　城市绿化用水、景观用水应当采用节水技术，
正向行为及其限定核对
-/
def check_fb6ea4ccd338_31 : Rule :=
  ⟨"城市绿化用水、景观用水", .duty, none, "采用", "节水技术"⟩
theorem rule_fb6ea4ccd338_31 (e : Evidence) :
    review check_fb6ea4ccd338_31 e = .fulfilled ∨ review check_fb6ea4ccd338_31 e = .exercised ∨
      review check_fb6ea4ccd338_31 e = .prohibited ↔ occurred check_fb6ea4ccd338_31 e :=
  event_iff check_fb6ea4ccd338_31 e
example : tests check_fb6ea4ccd338_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第二十一条（节选）　新建燃用天然气等能源的锅炉、窑炉等设施，应当采用低氮节能燃烧等氮氧化物控制技术。
正向行为及其限定核对
-/
def check_c5a1cc5473a8_21 : Rule :=
  ⟨"新建燃用天然气等能源的锅炉、窑炉等设施，", .duty, none, "采用", "低氮节能燃烧等氮氧化物控制技术"⟩
theorem rule_c5a1cc5473a8_21 (e : Evidence) :
    review check_c5a1cc5473a8_21 e = .fulfilled ∨ review check_c5a1cc5473a8_21 e = .exercised ∨
      review check_c5a1cc5473a8_21 e = .prohibited ↔ occurred check_c5a1cc5473a8_21 e :=
  event_iff check_c5a1cc5473a8_21 e
example : tests check_c5a1cc5473a8_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第二十四条（节选）　钢铁、有色、火电、稀土、焦化等工业企业应当采用协同处置技术，
正向行为及其限定核对
-/
def check_c5a1cc5473a8_24 : Rule :=
  ⟨"钢铁、有色、火电、稀土、焦化等工业企业", .duty, none, "采用", "协同处置技术"⟩
theorem rule_c5a1cc5473a8_24 (e : Evidence) :
    review check_c5a1cc5473a8_24 e = .fulfilled ∨ review check_c5a1cc5473a8_24 e = .exercised ∨
      review check_c5a1cc5473a8_24 e = .prohibited ↔ occurred check_c5a1cc5473a8_24 e :=
  event_iff check_c5a1cc5473a8_24 e
example : tests check_c5a1cc5473a8_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第十条（节选）　父母或者其他监护人应当保障适龄未成年人依法入学接受并完成义务教育。
正向行为及其限定核对
-/
def check_99d6c6655cee_10 : Rule :=
  ⟨"父母或者其他监护人", .duty, none, "保障", "适龄未成年人依法入学接受并完成义务教育"⟩
theorem rule_99d6c6655cee_10 (e : Evidence) :
    review check_99d6c6655cee_10 e = .fulfilled ∨ review check_99d6c6655cee_10 e = .exercised ∨
      review check_99d6c6655cee_10 e = .prohibited ↔ occurred check_99d6c6655cee_10 e :=
  event_iff check_99d6c6655cee_10 e
example : tests check_99d6c6655cee_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第三十三条（节选）　市、旗县区人民政府应当保障未成年人受教育的权利，
正向行为及其限定核对
-/
def check_99d6c6655cee_33 : Rule :=
  ⟨"市、旗县区人民政府", .duty, none, "保障", "未成年人受教育的权利"⟩
theorem rule_99d6c6655cee_33 (e : Evidence) :
    review check_99d6c6655cee_33 e = .fulfilled ∨ review check_99d6c6655cee_33 e = .exercised ∨
      review check_99d6c6655cee_33 e = .prohibited ↔ occurred check_99d6c6655cee_33 e :=
  event_iff check_99d6c6655cee_33 e
example : tests check_99d6c6655cee_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第三十八条（节选）　市、旗县区人民政府应当加强寄宿制学校建设，
正向行为及其限定核对
-/
def check_99d6c6655cee_38 : Rule :=
  ⟨"市、旗县区人民政府", .duty, none, "加强", "寄宿制学校建设"⟩
theorem rule_99d6c6655cee_38 (e : Evidence) :
    review check_99d6c6655cee_38 e = .fulfilled ∨ review check_99d6c6655cee_38 e = .exercised ∨
      review check_99d6c6655cee_38 e = .prohibited ↔ occurred check_99d6c6655cee_38 e :=
  event_iff check_99d6c6655cee_38 e
example : tests check_99d6c6655cee_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第二十五条（节选）　(四)符合购买经济适用住房或者租住廉租住房条件的残疾人家庭可以优先享受相关政策。
可选行为及其限定核对
-/
def check_b020486b7c59_25 : Rule :=
  ⟨"(四)符合购买经济适用住房或者租住廉租住房条件的残疾人家庭", .option, (some "优先"), "享受", "相关政策"⟩
theorem rule_b020486b7c59_25 (e : Evidence) :
    review check_b020486b7c59_25 e = .fulfilled ∨ review check_b020486b7c59_25 e = .exercised ∨
      review check_b020486b7c59_25 e = .prohibited ↔ occurred check_b020486b7c59_25 e :=
  event_iff check_b020486b7c59_25 e
example : tests check_b020486b7c59_25 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第二十二条（节选）　园林绿化应当优先选择耐旱品种，
正向行为及其限定核对
-/
def check_58721e56d333_22 : Rule :=
  ⟨"园林绿化", .duty, (some "优先"), "选择", "耐旱品种"⟩
theorem rule_58721e56d333_22 (e : Evidence) :
    review check_58721e56d333_22 e = .fulfilled ∨ review check_58721e56d333_22 e = .exercised ∨
      review check_58721e56d333_22 e = .prohibited ↔ occurred check_58721e56d333_22 e :=
  event_iff check_58721e56d333_22 e
example : tests check_58721e56d333_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第二十三条（节选）　洗浴、洗车、洗涤、宾馆等服务业应当安装节水器具、设备。
正向行为及其限定核对
-/
def check_58721e56d333_23 : Rule :=
  ⟨"洗浴、洗车、洗涤、宾馆等服务业", .duty, none, "安装", "节水器具、设备"⟩
theorem rule_58721e56d333_23 (e : Evidence) :
    review check_58721e56d333_23 e = .fulfilled ∨ review check_58721e56d333_23 e = .exercised ∨
      review check_58721e56d333_23 e = .prohibited ↔ occurred check_58721e56d333_23 e :=
  event_iff check_58721e56d333_23 e
example : tests check_58721e56d333_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第二十六条（节选）　工程施工可能影响堤防安全、河道行洪、排灌功能正常发挥的，建设单位应当采取补救措施或者停止施工，
正向行为及其限定核对
-/
def check_882f73f9d970_26 : Rule :=
  ⟨"工程施工可能影响堤防安全、河道行洪、排灌功能正常发挥的，建设单位", .duty, none, "采取", "补救措施或者停止施工"⟩
theorem rule_882f73f9d970_26 (e : Evidence) :
    review check_882f73f9d970_26 e = .fulfilled ∨ review check_882f73f9d970_26 e = .exercised ∨
      review check_882f73f9d970_26 e = .prohibited ↔ occurred check_882f73f9d970_26 e :=
  event_iff check_882f73f9d970_26 e
example : tests check_882f73f9d970_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1
原文节选
第十一条（节选）　禁牧区域和休牧期间的休牧区域内的羊、马、牛等草食性牲畜应当实行舍饲圈养。
正向行为及其限定核对
-/
def check_c10702ffd8f8_11 : Rule :=
  ⟨"禁牧区域和休牧期间的休牧区域内的羊、马、牛等草食性牲畜", .duty, none, "实行", "舍饲圈养"⟩
theorem rule_c10702ffd8f8_11 (e : Evidence) :
    review check_c10702ffd8f8_11 e = .fulfilled ∨ review check_c10702ffd8f8_11 e = .exercised ∨
      review check_c10702ffd8f8_11 e = .prohibited ↔ occurred check_c10702ffd8f8_11 e :=
  event_iff check_c10702ffd8f8_11 e
example : tests check_c10702ffd8f8_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第十七条（节选）　商业、服务业可以结合商品销售和服务项目开展科普工作。
可选行为及其限定核对
-/
def check_db1eac3e8e24_17 : Rule :=
  ⟨"商业、服务业", .option, none, "结合", "商品销售和服务项目开展科普工作"⟩
theorem rule_db1eac3e8e24_17 (e : Evidence) :
    review check_db1eac3e8e24_17 e = .fulfilled ∨ review check_db1eac3e8e24_17 e = .exercised ∨
      review check_db1eac3e8e24_17 e = .prohibited ↔ occurred check_db1eac3e8e24_17 e :=
  event_iff check_db1eac3e8e24_17 e
example : tests check_db1eac3e8e24_17 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
