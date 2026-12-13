import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第十一条（节选）　列入立法计划的地方性法规项目，按照下列规定组织起草：（一）属于规范行政管理事项的地方性法规草案，一般由市人民政府组织起草；（二）综合性、全局性、基础性的重要地方性法规草案，可以由市人民代表大会有关专门委员会或者常务委员会有关工作机构组织起草；（三）专业性较强的地方性法规草案，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草。
按项核对办理规定
-/
def check_68191288a642_11 : Rule :=
  ⟨"列入立法计划的地方性法规项目，按照下列规定组织起草：", .standard, ["属于规范行政管理事项的地方性法规草案，一般由市人民政府组织起草", "综合性、全局性、基础性的重要地方性法规草案，可以由市人民代表大会有关专门委员会或者常务委员会有关工作机构组织起草", "专业性较强的地方性法规草案，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草"]⟩
theorem rule_68191288a642_11 (i : Nat) (e : Evidence) :
    review check_68191288a642_11 i e = positive check_68191288a642_11.mode ↔
    e.scope check_68191288a642_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68191288a642_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_68191288a642_11 i e
example : tests check_68191288a642_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第二十三条（节选）　其责任主体按照下列规定确定：（一）单位范围内的，由所在单位负责；（二）市政道路、公共绿地、河道范围内的，由产权单位或者管理单位负责；（三）储备土地由土地储备机构或者土地实际管理者负责；（四）空闲土地由土地使用权人负责；（五）其他由所在地苏木乡镇人民政府、街道办事处负责。
按项核对办理规定
-/
def check_ae57c8ed8677_23 : Rule :=
  ⟨"其责任主体按照下列规定确定：", .standard, ["单位范围内的，由所在单位负责", "市政道路、公共绿地、河道范围内的，由产权单位或者管理单位负责", "储备土地由土地储备机构或者土地实际管理者负责", "空闲土地由土地使用权人负责", "其他由所在地苏木乡镇人民政府、街道办事处负责"]⟩
theorem rule_ae57c8ed8677_23 (i : Nat) (e : Evidence) :
    review check_ae57c8ed8677_23 i e = positive check_ae57c8ed8677_23.mode ↔
    e.scope check_ae57c8ed8677_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ae57c8ed8677_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ae57c8ed8677_23 i e
example : tests check_ae57c8ed8677_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第十一条（节选）　任何单位和个人不得拼装电动车，不得对出厂后的电动车实施下列加装、改装行为：（一）加装、改装电动机和蓄电池等动力装置，或者更换不符合国家标准的电动机和蓄电池等动力装置；（二）加装、改装车篷、车厢、座位或者挡风、遮阳、遮雨、高分贝音响等妨碍安全驾驶的装置；（三）拆除或者改动限速处理装置、脚踏骑行设备；（四）其他妨碍电动车安全性能的加装、改装行为。
按项核对明列禁止
-/
def check_0519e3739ad1_11 : Rule :=
  ⟨"任何单位和个人不得拼装电动车，不得对出厂后的电动车实施下列加装、改装行为：", .ban, ["加装、改装电动机和蓄电池等动力装置，或者更换不符合国家标准的电动机和蓄电池等动力装置", "加装、改装车篷、车厢、座位或者挡风、遮阳、遮雨、高分贝音响等妨碍安全驾驶的装置", "拆除或者改动限速处理装置、脚踏骑行设备", "其他妨碍电动车安全性能的加装、改装行为"]⟩
theorem rule_0519e3739ad1_11 (i : Nat) (e : Evidence) :
    review check_0519e3739ad1_11 i e = positive check_0519e3739ad1_11.mode ↔
    e.scope check_0519e3739ad1_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0519e3739ad1_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0519e3739ad1_11 i e
example : tests check_0519e3739ad1_11 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第九条（节选）　下列区域应当确定为禁牧范围：（一）重度退化、沙化草原；（二）不适宜放牧利用的中度退化、沙化草原；（三）自然保护区和重要湿地草原；（四）新建林业工程项目区、幼林地、公益林地和经济林地；（五）农区；（六）其他应当禁牧的区域。
按项核对办理要求
-/
def check_eb9d6bd10dd5_9 : Rule :=
  ⟨"下列区域应当确定为禁牧范围：", .duty, ["重度退化、沙化草原", "不适宜放牧利用的中度退化、沙化草原", "自然保护区和重要湿地草原", "新建林业工程项目区、幼林地、公益林地和经济林地", "农区", "其他应当禁牧的区域"]⟩
theorem rule_eb9d6bd10dd5_9 (i : Nat) (e : Evidence) :
    review check_eb9d6bd10dd5_9 i e = positive check_eb9d6bd10dd5_9.mode ↔
    e.scope check_eb9d6bd10dd5_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb9d6bd10dd5_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eb9d6bd10dd5_9 i e
example : tests check_eb9d6bd10dd5_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
