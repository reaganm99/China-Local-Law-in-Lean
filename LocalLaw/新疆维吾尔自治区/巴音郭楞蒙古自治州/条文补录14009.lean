import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第六条（节选）　鼓励网络主播、短视频创作者等互联网内容生产者运用网络直播、短视频、电商平台等多种方式宣传推广文化旅游，对于表现突出的，可以邀请其担任“文旅推介官”。
完整前件与可选分支
-/
def check_8d5572ddccb9_6 : Rule :=
  ⟨"鼓励网络主播、短视频创作者等互联网内容生产者运用网络直播、短视频、电商平台等多种方式宣传推广文化旅游，对于表现突出的", "可以邀请其担任“文旅推介官”", .option⟩
theorem rule_8d5572ddccb9_6 (e : Evidence) :
    applyRule check_8d5572ddccb9_6 e = result check_8d5572ddccb9_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d5572ddccb9_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d5572ddccb9_6.response = .yes :=
  triggered_iff check_8d5572ddccb9_6 e
example : tests check_8d5572ddccb9_6 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第十六条（节选）　从事燃气经营活动的，应当依法取得燃气经营许可证，并依照许可的经营范围、类别、期限和规模等从事燃气经营活动。
完整前件与应办分支
-/
def check_c0fb7ef6d5ce_16 : Rule :=
  ⟨"从事燃气经营活动的", "应当依法取得燃气经营许可证，并依照许可的经营范围、类别、期限和规模等从事燃气经营活动", .duty⟩
theorem rule_c0fb7ef6d5ce_16 (e : Evidence) :
    applyRule check_c0fb7ef6d5ce_16 e = result check_c0fb7ef6d5ce_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c0fb7ef6d5ce_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c0fb7ef6d5ce_16.response = .yes :=
  triggered_iff check_c0fb7ef6d5ce_16 e
example : tests check_c0fb7ef6d5ce_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第十八条（节选）　存在争议的，应当在查验记录中载明。
完整前件与应办分支
-/
def check_7544b42e8e33_18 : Rule :=
  ⟨"存在争议的", "应当在查验记录中载明", .duty⟩
theorem rule_7544b42e8e33_18 (e : Evidence) :
    applyRule check_7544b42e8e33_18 e = result check_7544b42e8e33_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7544b42e8e33_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7544b42e8e33_18.response = .yes :=
  triggered_iff check_7544b42e8e33_18 e
example : tests check_7544b42e8e33_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第二十三条（节选）　业主因特殊情形需要将住宅改变为经营性用房的，应当遵守法律法规以及管理规约的规定，并经有利害关系的业主书面同意。
完整前件与应办分支
-/
def check_7544b42e8e33_23 : Rule :=
  ⟨"业主因特殊情形需要将住宅改变为经营性用房的", "应当遵守法律法规以及管理规约的规定，并经有利害关系的业主书面同意", .duty⟩
theorem rule_7544b42e8e33_23 (e : Evidence) :
    applyRule check_7544b42e8e33_23 e = result check_7544b42e8e33_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7544b42e8e33_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7544b42e8e33_23.response = .yes :=
  triggered_iff check_7544b42e8e33_23 e
example : tests check_7544b42e8e33_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第二十六条（节选）　业主、物业使用人修缮、装饰装修房屋的，应当事先告知物业服务企业。
完整前件与应办分支
-/
def check_7544b42e8e33_26 : Rule :=
  ⟨"业主、物业使用人修缮、装饰装修房屋的", "应当事先告知物业服务企业", .duty⟩
theorem rule_7544b42e8e33_26 (e : Evidence) :
    applyRule check_7544b42e8e33_26 e = result check_7544b42e8e33_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7544b42e8e33_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7544b42e8e33_26.response = .yes :=
  triggered_iff check_7544b42e8e33_26 e
example : tests check_7544b42e8e33_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第三十五条（节选）　业主或者物业使用人违反本办法第十条规定的，物业服务企业、业主委员会应当予以劝阻、制止。
完整前件与应办分支
-/
def check_7544b42e8e33_35 : Rule :=
  ⟨"业主或者物业使用人违反本办法第十条规定的", "物业服务企业、业主委员会应当予以劝阻、制止", .duty⟩
theorem rule_7544b42e8e33_35 (e : Evidence) :
    applyRule check_7544b42e8e33_35 e = result check_7544b42e8e33_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7544b42e8e33_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7544b42e8e33_35.response = .yes :=
  triggered_iff check_7544b42e8e33_35 e
example : tests check_7544b42e8e33_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第十六条（节选）　养犬登记证、犬牌损毁或者遗失的，养犬人应当到办证机关申请补发。
完整前件与应办分支
-/
def check_abde26052107_16 : Rule :=
  ⟨"养犬登记证、犬牌损毁或者遗失的", "养犬人应当到办证机关申请补发", .duty⟩
theorem rule_abde26052107_16 (e : Evidence) :
    applyRule check_abde26052107_16 e = result check_abde26052107_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_abde26052107_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_abde26052107_16.response = .yes :=
  triggered_iff check_abde26052107_16 e
example : tests check_abde26052107_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第二十七条（节选）　犬只生育幼犬的，养犬人应当在幼犬出生后三个月内，将超过限养数量的犬只送交符合登记规定的单位、个人饲养或者送交犬只收容场所。
完整前件与应办分支
-/
def check_abde26052107_27 : Rule :=
  ⟨"犬只生育幼犬的", "养犬人应当在幼犬出生后三个月内，将超过限养数量的犬只送交符合登记规定的单位、个人饲养或者送交犬只收容场所", .duty⟩
theorem rule_abde26052107_27 (e : Evidence) :
    applyRule check_abde26052107_27 e = result check_abde26052107_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_abde26052107_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_abde26052107_27.response = .yes :=
  triggered_iff check_abde26052107_27 e
example : tests check_abde26052107_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
