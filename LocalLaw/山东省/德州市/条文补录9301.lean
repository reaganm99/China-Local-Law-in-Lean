import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第十九条（节选）　下列条件下，供热企业应当保证采暖供热期内热用户卧室、起居室的温度不低于十八摄氏度：（一）室外温度不低于供热系统最低设计温度；（二）建筑围护结构符合当时采暖设计规范标准；（三）室内采暖系统正常运行。
按项核对办理要求
-/
def check_43aa2e61ea56_19 : Rule :=
  ⟨"下列条件下，供热企业应当保证采暖供热期内热用户卧室、起居室的温度不低于十八摄氏度：", .duty, ["室外温度不低于供热系统最低设计温度", "建筑围护结构符合当时采暖设计规范标准", "室内采暖系统正常运行"]⟩
theorem rule_43aa2e61ea56_19 (i : Nat) (e : Evidence) :
    review check_43aa2e61ea56_19 i e = positive check_43aa2e61ea56_19.mode ↔
    e.scope check_43aa2e61ea56_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_43aa2e61ea56_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_43aa2e61ea56_19 i e
example : tests check_43aa2e61ea56_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第四十四条（节选）　热用户室内温度达不到规定标准，属供热企业责任的，按照以下规定执行：（一）卧室、起居室温度在十六摄氏度以上、不满十八摄氏度的，退还温度不达标天数热费的百分之三十；（二）卧室、起居室温度在十四摄氏度以上、不满十六摄氏度的，退还温度不达标天数热费的百分之六十；（三）卧室、起居室温度不满十四摄氏度的，退还温度不达标天数的全额热费。
按项核对办理规定
-/
def check_43aa2e61ea56_44 : Rule :=
  ⟨"热用户室内温度达不到规定标准，属供热企业责任的，按照以下规定执行：", .standard, ["卧室、起居室温度在十六摄氏度以上、不满十八摄氏度的，退还温度不达标天数热费的百分之三十", "卧室、起居室温度在十四摄氏度以上、不满十六摄氏度的，退还温度不达标天数热费的百分之六十", "卧室、起居室温度不满十四摄氏度的，退还温度不达标天数的全额热费"]⟩
theorem rule_43aa2e61ea56_44 (i : Nat) (e : Evidence) :
    review check_43aa2e61ea56_44 i e = positive check_43aa2e61ea56_44.mode ↔
    e.scope check_43aa2e61ea56_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_43aa2e61ea56_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_43aa2e61ea56_44 i e
example : tests check_43aa2e61ea56_44 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第十七条（节选）　全民健身场地设施管理维护责任单位按照下列规定确定：（一）政府投资建设的公共体育场地设施，由政府或者体育主管部门确定的单位负责；（二）社会捐赠或者体育彩票公益金等资助建设的体育场地设施，由接受捐赠或者接受资助的单位负责；（三）居民住宅区体育场地设施，按照合同约定或者物业管理法律、法规确定；（四）社会力量投资建设的体育场地设施，由产权人或者其确定的单位负责；（五）学校的体育场地设施，由学校或者其确定的单位负责；（六）国家机关、企业事业单位、社会组织的体育场地设施，由产权人或者其确定的单位负责。
按项核对办理规定
-/
def check_01a8c92a13f5_17 : Rule :=
  ⟨"全民健身场地设施管理维护责任单位按照下列规定确定：", .standard, ["政府投资建设的公共体育场地设施，由政府或者体育主管部门确定的单位负责", "社会捐赠或者体育彩票公益金等资助建设的体育场地设施，由接受捐赠或者接受资助的单位负责", "居民住宅区体育场地设施，按照合同约定或者物业管理法律、法规确定", "社会力量投资建设的体育场地设施，由产权人或者其确定的单位负责", "学校的体育场地设施，由学校或者其确定的单位负责", "国家机关、企业事业单位、社会组织的体育场地设施，由产权人或者其确定的单位负责"]⟩
theorem rule_01a8c92a13f5_17 (i : Nat) (e : Evidence) :
    review check_01a8c92a13f5_17 i e = positive check_01a8c92a13f5_17.mode ↔
    e.scope check_01a8c92a13f5_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_01a8c92a13f5_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_01a8c92a13f5_17 i e
example : tests check_01a8c92a13f5_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第九条（节选）　本市的地方性法规可以就下列事项作出规定：（一）为执行法律、行政法规和省地方性法规的规定，需要根据本市的实际情况作出规定的事项；（二）属于本市地方性事务需要制定地方性法规的事项。
按项核对可选方式
-/
def check_36473c9b213a_9 : Rule :=
  ⟨"本市的地方性法规可以就下列事项作出规定：", .option, ["为执行法律、行政法规和省地方性法规的规定，需要根据本市的实际情况作出规定的事项", "属于本市地方性事务需要制定地方性法规的事项"]⟩
theorem rule_36473c9b213a_9 (i : Nat) (e : Evidence) :
    review check_36473c9b213a_9 i e = positive check_36473c9b213a_9.mode ↔
    e.scope check_36473c9b213a_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_36473c9b213a_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_36473c9b213a_9 i e
example : tests check_36473c9b213a_9 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第二十八条（节选）　道路保洁作业，应当符合城乡容貌和环境卫生标准，并采取下列扬尘污染防治措施：（一）城市主次道路应当实施无尘机扫，并根据气象条件和扬尘污染防治的需要，对道路进行洒水冲洗；（二）国、省道和农村主要道路应当逐步实施无尘机扫、洒水降尘；（三）采用人工方式清扫的，应当采取有效的抑尘措施。
按项核对办理要求
-/
def check_0470e0d492b7_28 : Rule :=
  ⟨"道路保洁作业，应当符合城乡容貌和环境卫生标准，并采取下列扬尘污染防治措施：", .duty, ["城市主次道路应当实施无尘机扫，并根据气象条件和扬尘污染防治的需要，对道路进行洒水冲洗", "国、省道和农村主要道路应当逐步实施无尘机扫、洒水降尘", "采用人工方式清扫的，应当采取有效的抑尘措施"]⟩
theorem rule_0470e0d492b7_28 (i : Nat) (e : Evidence) :
    review check_0470e0d492b7_28 i e = positive check_0470e0d492b7_28.mode ↔
    e.scope check_0470e0d492b7_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0470e0d492b7_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0470e0d492b7_28 i e
example : tests check_0470e0d492b7_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第二十九条（节选）　责任主体按照下列规定确定：（一）单位范围内的，由所在单位负责；（二）居住区内的，由物业企业根据物业服务合同的约定负责实施，没有物业企业的，由其管理单位或者所在地乡镇人民政府、街道办事处负责；（三）市政道路、广场、河道沿线、公共绿地，由管理单位负责；（四）待建工地由建设单位负责；（五）国有储备土地由管护单位负责；（六）闲置土地由土地所有权人、使用权人或者管理人负责；（七）其他区域由所在地乡镇人民政府、街道办事处负责。
按项核对办理规定
-/
def check_0470e0d492b7_29 : Rule :=
  ⟨"责任主体按照下列规定确定：", .standard, ["单位范围内的，由所在单位负责", "居住区内的，由物业企业根据物业服务合同的约定负责实施，没有物业企业的，由其管理单位或者所在地乡镇人民政府、街道办事处负责", "市政道路、广场、河道沿线、公共绿地，由管理单位负责", "待建工地由建设单位负责", "国有储备土地由管护单位负责", "闲置土地由土地所有权人、使用权人或者管理人负责", "其他区域由所在地乡镇人民政府、街道办事处负责"]⟩
theorem rule_0470e0d492b7_29 (i : Nat) (e : Evidence) :
    review check_0470e0d492b7_29 i e = positive check_0470e0d492b7_29.mode ↔
    e.scope check_0470e0d492b7_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0470e0d492b7_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0470e0d492b7_29 i e
example : tests check_0470e0d492b7_29 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第二十一条（节选）　倡导节约适度、绿色低碳、文明健康的生活方式和消费模式，践行下列文明行为：（一）低碳生活，节约水、电、气等资源，使用节能和可循环利用的产品，减少使用塑料购物袋、一次性餐具；（二）绿色出行，优先选择骑行或者乘坐公共交通工具；（三）移风易俗，文明办理婚丧嫁娶事宜，喜事新办、丧事简办，反对讲排场、比阔气、搞攀比，反对大操大办、天价彩礼等陈规陋习；（四）其他有益于社会文明进步的行为。
按项核对政策支持
-/
def check_ca88c5c4a100_21 : Rule :=
  ⟨"倡导节约适度、绿色低碳、文明健康的生活方式和消费模式，践行下列文明行为：", .support, ["低碳生活，节约水、电、气等资源，使用节能和可循环利用的产品，减少使用塑料购物袋、一次性餐具", "绿色出行，优先选择骑行或者乘坐公共交通工具", "移风易俗，文明办理婚丧嫁娶事宜，喜事新办、丧事简办，反对讲排场、比阔气、搞攀比，反对大操大办、天价彩礼等陈规陋习", "其他有益于社会文明进步的行为"]⟩
theorem rule_ca88c5c4a100_21 (i : Nat) (e : Evidence) :
    review check_ca88c5c4a100_21 i e = positive check_ca88c5c4a100_21.mode ↔
    e.scope check_ca88c5c4a100_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca88c5c4a100_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ca88c5c4a100_21 i e
example : tests check_ca88c5c4a100_21 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
