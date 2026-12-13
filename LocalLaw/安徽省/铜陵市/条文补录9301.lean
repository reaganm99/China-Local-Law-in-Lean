import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第十六条（节选）　城市建筑物装饰装修工程除应当符合一般防治措施规定外，还应当符合下列要求:（一）装饰工程现场确需切割、钻孔作业的，应当采用湿法作业或者采取其他有效的防尘措施。（二）施工现场涂料、油漆施工过程中应当设置有效遮挡，减少粉尘飞扬。（三）确需在现场切割配置岩棉、玻璃棉板等易产生扬尘污染材料的，应当在封闭的空间内进行，并采用布袋式吸尘器等器具防止碎屑、纤维飘散。（四）装饰装修过程中产生的各种固体、可燃液体等废料，应当按照规定的位置、方式和时间堆放和清运。
按项核对办理要求
-/
def check_94eb813a40e6_16 : Rule :=
  ⟨"城市建筑物装饰装修工程除应当符合一般防治措施规定外，还应当符合下列要求:", .duty, ["装饰工程现场确需切割、钻孔作业的，应当采用湿法作业或者采取其他有效的防尘措施", "施工现场涂料、油漆施工过程中应当设置有效遮挡，减少粉尘飞扬", "确需在现场切割配置岩棉、玻璃棉板等易产生扬尘污染材料的，应当在封闭的空间内进行，并采用布袋式吸尘器等器具防止碎屑、纤维飘散", "装饰装修过程中产生的各种固体、可燃液体等废料，应当按照规定的位置、方式和时间堆放和清运"]⟩
theorem rule_94eb813a40e6_16 (i : Nat) (e : Evidence) :
    review check_94eb813a40e6_16 i e = positive check_94eb813a40e6_16.mode ↔
    e.scope check_94eb813a40e6_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_94eb813a40e6_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_94eb813a40e6_16 i e
example : tests check_94eb813a40e6_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第十八条（节选）　道路建设工程除应当符合一般防治措施规定外，还应当符合下列要求:（一）道路路肩、边坡等裸露地面应当根据场地使用情况，进行硬化、绿化或者覆盖防尘材料等。（二）施工期间应当按照施工现场临时交通封闭方案的要求做好现场围蔽工作。（三）工程开挖作业应当采取分段开挖、回填等方式，开挖产生的土石、破碎物以及已回填的沟槽，应当采取洒水、覆盖、硬化等措施。
按项核对办理要求
-/
def check_94eb813a40e6_18 : Rule :=
  ⟨"道路建设工程除应当符合一般防治措施规定外，还应当符合下列要求:", .duty, ["道路路肩、边坡等裸露地面应当根据场地使用情况，进行硬化、绿化或者覆盖防尘材料等", "施工期间应当按照施工现场临时交通封闭方案的要求做好现场围蔽工作", "工程开挖作业应当采取分段开挖、回填等方式，开挖产生的土石、破碎物以及已回填的沟槽，应当采取洒水、覆盖、硬化等措施"]⟩
theorem rule_94eb813a40e6_18 (i : Nat) (e : Evidence) :
    review check_94eb813a40e6_18 i e = positive check_94eb813a40e6_18.mode ↔
    e.scope check_94eb813a40e6_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_94eb813a40e6_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_94eb813a40e6_18 i e
example : tests check_94eb813a40e6_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第十九条（节选）　砂浆混凝土搅拌除应当符合一般防治措施规定外，还应当符合下列要求:（一）砂浆混凝土搅拌应当采取密闭、围挡、洒水、冲洗等防尘措施。（二）搅拌主机除与各类材料枰体和除尘设备连接口外，不应有其他出口。（三）混凝土搅拌运输车应当安装卫星定位系统，配备使用防滴漏、遗撒装置。
按项核对办理要求
-/
def check_94eb813a40e6_19 : Rule :=
  ⟨"砂浆混凝土搅拌除应当符合一般防治措施规定外，还应当符合下列要求:", .duty, ["砂浆混凝土搅拌应当采取密闭、围挡、洒水、冲洗等防尘措施", "搅拌主机除与各类材料枰体和除尘设备连接口外，不应有其他出口", "混凝土搅拌运输车应当安装卫星定位系统，配备使用防滴漏、遗撒装置"]⟩
theorem rule_94eb813a40e6_19 (i : Nat) (e : Evidence) :
    review check_94eb813a40e6_19 i e = positive check_94eb813a40e6_19.mode ↔
    e.scope check_94eb813a40e6_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_94eb813a40e6_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_94eb813a40e6_19 i e
example : tests check_94eb813a40e6_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第二十条（节选）　贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘的物料除应当符合一般防治措施规定外，还应当符合下列要求:（一）物料堆场应当保持物料堆放区域和道路整洁。（二）港口码头、矿山、填埋场和消纳场应当实施分区作业，并采取密闭、围挡、遮盖、清扫、洒水等有效抑尘控尘措施。
按项核对办理要求
-/
def check_94eb813a40e6_20 : Rule :=
  ⟨"贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘的物料除应当符合一般防治措施规定外，还应当符合下列要求:", .duty, ["物料堆场应当保持物料堆放区域和道路整洁", "港口码头、矿山、填埋场和消纳场应当实施分区作业，并采取密闭、围挡、遮盖、清扫、洒水等有效抑尘控尘措施"]⟩
theorem rule_94eb813a40e6_20 (i : Nat) (e : Evidence) :
    review check_94eb813a40e6_20 i e = positive check_94eb813a40e6_20.mode ↔
    e.scope check_94eb813a40e6_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_94eb813a40e6_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_94eb813a40e6_20 i e
example : tests check_94eb813a40e6_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第二十一条（节选）　装卸、运输易产生扬尘污染的物料除应当符合一般防治措施规定外，还应当符合下列要求:（一）运输车辆应当洁净上路，车身外侧不得夹带物料、泥砂。（二）运输车辆应当安装卫星定位系统，并按照规定的路线行驶。
按项核对办理要求
-/
def check_94eb813a40e6_21 : Rule :=
  ⟨"装卸、运输易产生扬尘污染的物料除应当符合一般防治措施规定外，还应当符合下列要求:", .duty, ["运输车辆应当洁净上路，车身外侧不得夹带物料、泥砂", "运输车辆应当安装卫星定位系统，并按照规定的路线行驶"]⟩
theorem rule_94eb813a40e6_21 (i : Nat) (e : Evidence) :
    review check_94eb813a40e6_21 i e = positive check_94eb813a40e6_21.mode ↔
    e.scope check_94eb813a40e6_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_94eb813a40e6_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_94eb813a40e6_21 i e
example : tests check_94eb813a40e6_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第十五条（节选）　既有多层住宅加装电梯所需资金可以通过下列方式筹集：（一）申请人协商分摊；（二）提取住房公积金、住宅专项维修资金；（三）符合条件的财政补贴；（四）社会投资、社会捐赠等其他合法资金。
按项核对可选方式
-/
def check_39a349172ede_15 : Rule :=
  ⟨"既有多层住宅加装电梯所需资金可以通过下列方式筹集：", .option, ["申请人协商分摊", "提取住房公积金、住宅专项维修资金", "符合条件的财政补贴", "社会投资、社会捐赠等其他合法资金"]⟩
theorem rule_39a349172ede_15 (i : Nat) (e : Evidence) :
    review check_39a349172ede_15 i e = positive check_39a349172ede_15.mode ↔
    e.scope check_39a349172ede_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_39a349172ede_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_39a349172ede_15 i e
example : tests check_39a349172ede_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
