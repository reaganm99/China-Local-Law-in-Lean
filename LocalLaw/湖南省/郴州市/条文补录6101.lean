import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第九条（节选）　应当遵守的市容环境卫生文明行为规范：（一）养成良好卫生习惯，不得随地吐痰、便溺，乱扔果皮果渣、纸屑、烟头、口香糖、槟榔渣、塑料袋等废弃物，不乱倒垃圾、污水；（二）维护公共场所整洁，不得乱搭乱建，不得在建（构）筑物、电杆、行道树、电梯、楼道等公共设施上随意刻画、涂写或者张贴、挂置物品；
列举前两项分别核对
-/
def check_d2315485ce1c_9 : Rule :=
  ⟨"应当遵守的市容环境卫生文明行为规范", .must, "养成良好卫生习惯，不得随地吐痰、便溺，乱扔果皮果渣、纸屑、烟头、口香糖、槟榔渣、塑料袋等废弃物，不乱倒垃圾、污水", "维护公共场所整洁，不得乱搭乱建，不得在建（构）筑物、电杆、行道树、电梯、楼道等公共设施上随意刻画、涂写或者张贴、挂置物品"⟩
theorem rule_d2315485ce1c_9 (e : Evidence) (i : Position) :
    review check_d2315485ce1c_9 e i = .fulfilled ↔
    e.applies check_d2315485ce1c_9 i (words check_d2315485ce1c_9 i) = .yes ∧
    e.fact check_d2315485ce1c_9 i (words check_d2315485ce1c_9 i) = .yes :=
  positive_iff check_d2315485ce1c_9 e i
example : tests check_d2315485ce1c_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第十条（节选）　应当遵守的交通出行文明行为规范：（一）驾驶机动车时遵守交通规则，主动避让执行任务的警车、消防车、救护车、工程救险车和其他有紧急情况的车辆；（二）驾驶机动车礼让行人，低速通过积水路段，规范使用灯光、喇叭。
列举前两项分别核对
-/
def check_d2315485ce1c_10 : Rule :=
  ⟨"应当遵守的交通出行文明行为规范", .must, "驾驶机动车时遵守交通规则，主动避让执行任务的警车、消防车、救护车、工程救险车和其他有紧急情况的车辆", "驾驶机动车礼让行人，低速通过积水路段，规范使用灯光、喇叭"⟩
theorem rule_d2315485ce1c_10 (e : Evidence) (i : Position) :
    review check_d2315485ce1c_10 e i = .fulfilled ↔
    e.applies check_d2315485ce1c_10 i (words check_d2315485ce1c_10 i) = .yes ∧
    e.fact check_d2315485ce1c_10 i (words check_d2315485ce1c_10 i) = .yes :=
  positive_iff check_d2315485ce1c_10 e i
example : tests check_d2315485ce1c_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第十四条（节选）　应当遵守的家庭文明行为规范：（一）孝敬父母，尊重、关心和照料老年人，不得虐待老年人；（二）家庭和谐，夫妻和睦，勤劳节俭，培育和传承良好家风，不得实施家庭暴力；
列举前两项分别核对
-/
def check_d2315485ce1c_14 : Rule :=
  ⟨"应当遵守的家庭文明行为规范", .must, "孝敬父母，尊重、关心和照料老年人，不得虐待老年人", "家庭和谐，夫妻和睦，勤劳节俭，培育和传承良好家风，不得实施家庭暴力"⟩
theorem rule_d2315485ce1c_14 (e : Evidence) (i : Position) :
    review check_d2315485ce1c_14 e i = .fulfilled ↔
    e.applies check_d2315485ce1c_14 i (words check_d2315485ce1c_14 i) = .yes ∧
    e.fact check_d2315485ce1c_14 i (words check_d2315485ce1c_14 i) = .yes :=
  positive_iff check_d2315485ce1c_14 e i
example : tests check_d2315485ce1c_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第十六条（节选）　应当遵守的经营文明行为规范：（一）诚信经营，不得欺诈和强制交易；（二）保护顾客隐私和个人信息；
列举前两项分别核对
-/
def check_d2315485ce1c_16 : Rule :=
  ⟨"应当遵守的经营文明行为规范", .must, "诚信经营，不得欺诈和强制交易", "保护顾客隐私和个人信息"⟩
theorem rule_d2315485ce1c_16 (e : Evidence) (i : Position) :
    review check_d2315485ce1c_16 e i = .fulfilled ↔
    e.applies check_d2315485ce1c_16 i (words check_d2315485ce1c_16 i) = .yes ∧
    e.fact check_d2315485ce1c_16 i (words check_d2315485ce1c_16 i) = .yes :=
  positive_iff check_d2315485ce1c_16 e i
example : tests check_d2315485ce1c_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第十七条（节选）　应当遵守的旅游文明行为规范：（一）尊重当地风俗习惯、文化传统和宗教信仰；（二）爱护英雄烈士纪念设施，不得从事有损纪念英雄烈士环境和氛围的活动；
列举前两项分别核对
-/
def check_d2315485ce1c_17 : Rule :=
  ⟨"应当遵守的旅游文明行为规范", .must, "尊重当地风俗习惯、文化传统和宗教信仰", "爱护英雄烈士纪念设施，不得从事有损纪念英雄烈士环境和氛围的活动"⟩
theorem rule_d2315485ce1c_17 (e : Evidence) (i : Position) :
    review check_d2315485ce1c_17 e i = .fulfilled ↔
    e.applies check_d2315485ce1c_17 i (words check_d2315485ce1c_17 i) = .yes ∧
    e.fact check_d2315485ce1c_17 i (words check_d2315485ce1c_17 i) = .yes :=
  positive_iff check_d2315485ce1c_17 e i
example : tests check_d2315485ce1c_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
