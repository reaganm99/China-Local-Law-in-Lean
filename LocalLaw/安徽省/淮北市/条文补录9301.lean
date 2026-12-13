import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第二十二条（节选）　排水设施维护运营单位按照下列规定确定：（一）公共排水设施由市、县（区）城镇排水主管部门或者委托专业单位维护管理，已建成尚未移交的，由建设单位负责维护管理；（二）自建排水设施由产权人负责维护管理，产权人可以委托有关专业单位维护管理。
按项核对办理规定
-/
def check_2a9b5e9f7e0f_22 : Rule :=
  ⟨"排水设施维护运营单位按照下列规定确定：", .standard, ["公共排水设施由市、县（区）城镇排水主管部门或者委托专业单位维护管理，已建成尚未移交的，由建设单位负责维护管理", "自建排水设施由产权人负责维护管理，产权人可以委托有关专业单位维护管理"]⟩
theorem rule_2a9b5e9f7e0f_22 (i : Nat) (e : Evidence) :
    review check_2a9b5e9f7e0f_22 i e = positive check_2a9b5e9f7e0f_22.mode ↔
    e.scope check_2a9b5e9f7e0f_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a9b5e9f7e0f_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2a9b5e9f7e0f_22 i e
example : tests check_2a9b5e9f7e0f_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第二十七条（节选）　城镇排水设施的保护范围按照下列规定确定：（一）直径六百毫米以上（含六百毫米）的排水管道和污水输送干线管道两侧各五米以内的区域；（二）直径六百毫米以下的排水管道两侧各一米以内的区域；（三）排水渠护坡边缘两侧各三米以内的区域；（四）泵站、污水处理设施、雨水和再生水利用设施规划红线以内的区域。
按项核对办理规定
-/
def check_2a9b5e9f7e0f_27 : Rule :=
  ⟨"城镇排水设施的保护范围按照下列规定确定：", .standard, ["直径六百毫米以上（含六百毫米）的排水管道和污水输送干线管道两侧各五米以内的区域", "直径六百毫米以下的排水管道两侧各一米以内的区域", "排水渠护坡边缘两侧各三米以内的区域", "泵站、污水处理设施、雨水和再生水利用设施规划红线以内的区域"]⟩
theorem rule_2a9b5e9f7e0f_27 (i : Nat) (e : Evidence) :
    review check_2a9b5e9f7e0f_27 i e = positive check_2a9b5e9f7e0f_27.mode ↔
    e.scope check_2a9b5e9f7e0f_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a9b5e9f7e0f_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2a9b5e9f7e0f_27 i e
example : tests check_2a9b5e9f7e0f_27 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第八条（节选）　提倡下列文明行为：（一）文明用餐，不劝酒，合理消费，不讲排场，聚餐使用公筷公勺，讲究公共卫生；（二）节约资源，低碳、环保、绿色生活，循环利用水资源；（三）移风易俗，文明节庆，婚丧嫁娶不大操大办、不铺张浪费，文明祭扫、厚养薄葬，实行节地生态安葬；（四）保护乡村自然风貌，保持房前屋后卫生整洁，优化人居环境；（五）行人遇机动车礼让时安全、快速通过；（六）文明乘坐公共交通工具，主动为老、弱、病、残、孕和怀抱婴儿的乘客让座；（七）爱护文物古迹，保护隋唐大运河柳孜遗址等历史文化遗产，弘扬优秀传统文化；（八）保护淮海战役总前委旧址等革命遗址遗迹，传承和弘扬英雄烈士精神；（九）其他有益于自然、社会、家庭和谐发展的行为。
按项核对政策支持
-/
def check_b46706248e9c_8 : Rule :=
  ⟨"提倡下列文明行为：", .support, ["文明用餐，不劝酒，合理消费，不讲排场，聚餐使用公筷公勺，讲究公共卫生", "节约资源，低碳、环保、绿色生活，循环利用水资源", "移风易俗，文明节庆，婚丧嫁娶不大操大办、不铺张浪费，文明祭扫、厚养薄葬，实行节地生态安葬", "保护乡村自然风貌，保持房前屋后卫生整洁，优化人居环境", "行人遇机动车礼让时安全、快速通过", "文明乘坐公共交通工具，主动为老、弱、病、残、孕和怀抱婴儿的乘客让座", "爱护文物古迹，保护隋唐大运河柳孜遗址等历史文化遗产，弘扬优秀传统文化", "保护淮海战役总前委旧址等革命遗址遗迹，传承和弘扬英雄烈士精神", "其他有益于自然、社会、家庭和谐发展的行为"]⟩
theorem rule_b46706248e9c_8 (i : Nat) (e : Evidence) :
    review check_b46706248e9c_8 i e = positive check_b46706248e9c_8.mode ↔
    e.scope check_b46706248e9c_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b46706248e9c_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b46706248e9c_8 i e
example : tests check_b46706248e9c_8 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第十八条（节选）　电梯使用单位按照以下原则确定：（一）新安装电梯未移交电梯产权所有人的，建设单位为使用单位；（二）电梯产权所有人委托物业服务企业或者其他管理人管理的，受托人为使用单位；（三）未委托他人管理的电梯，只有一个所有权人的，该所有权人为电梯使用单位，有多个所有权人的，应当协商并达成书面协议，确定电梯使用单位；（四）出租、出借或者以其他方式转移配有电梯的场所使用权的，可以约定使用人为使用单位，没有约定的，电梯所有权人为使用单位。
按项核对办理规定
-/
def check_daae9d32e122_18 : Rule :=
  ⟨"电梯使用单位按照以下原则确定：", .standard, ["新安装电梯未移交电梯产权所有人的，建设单位为使用单位", "电梯产权所有人委托物业服务企业或者其他管理人管理的，受托人为使用单位", "未委托他人管理的电梯，只有一个所有权人的，该所有权人为电梯使用单位，有多个所有权人的，应当协商并达成书面协议，确定电梯使用单位", "出租、出借或者以其他方式转移配有电梯的场所使用权的，可以约定使用人为使用单位，没有约定的，电梯所有权人为使用单位"]⟩
theorem rule_daae9d32e122_18 (i : Nat) (e : Evidence) :
    review check_daae9d32e122_18 i e = positive check_daae9d32e122_18.mode ↔
    e.scope check_daae9d32e122_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_daae9d32e122_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_daae9d32e122_18 i e
example : tests check_daae9d32e122_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第八条（节选）　任何单位和个人不得对上道路行驶的非机动车实施下列行为：（一）加装、改装电动机和蓄电池等动力装置，或者更换不符合国家标准的电动机和蓄电池等动力装置；（二）违反规定加装座位、车篷、车厢、支架等改变外形结构影响驾驶安全的；（三）其他更改非机动车定型技术参数，影响非机动车通行安全的拼装、加装、改装行为。
按项核对明列禁止
-/
def check_b6fb4ffae0f5_8 : Rule :=
  ⟨"任何单位和个人不得对上道路行驶的非机动车实施下列行为：", .ban, ["加装、改装电动机和蓄电池等动力装置，或者更换不符合国家标准的电动机和蓄电池等动力装置", "违反规定加装座位、车篷、车厢、支架等改变外形结构影响驾驶安全的", "其他更改非机动车定型技术参数，影响非机动车通行安全的拼装、加装、改装行为"]⟩
theorem rule_b6fb4ffae0f5_8 (i : Nat) (e : Evidence) :
    review check_b6fb4ffae0f5_8 i e = positive check_b6fb4ffae0f5_8.mode ↔
    e.scope check_b6fb4ffae0f5_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b6fb4ffae0f5_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b6fb4ffae0f5_8 i e
example : tests check_b6fb4ffae0f5_8 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
