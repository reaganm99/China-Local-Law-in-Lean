import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第十八条（节选）　市、县（市、区）、镇人民政府和街道办事处应当制定禁止露天焚烧和随意弃置秸秆的实施方案和具体措施。
同一记录办理事项核对
-/
def check_d2944538e56a_18 : Rule :=
  ⟨"市、县（市、区）、镇人民政府和街道办事处应当", false, .actMake, "禁止露天焚烧和随意弃置秸秆的实施方案和具体措施"⟩
theorem rule_d2944538e56a_18 (e : Evidence) :
    review check_d2944538e56a_18 e = .matched ↔ backed check_d2944538e56a_18 e :=
  matched_iff check_d2944538e56a_18 e
example : tests check_d2944538e56a_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第二十条（节选）　村民委员会、居民委员会应当配合当地人民政府和有关部门开展禁止露天焚烧和随意弃置秸秆宣传。
同一记录办理事项核对
-/
def check_d2944538e56a_20 : Rule :=
  ⟨"村民委员会、居民委员会应当", false, .actAssist, "当地人民政府和有关部门开展禁止露天焚烧和随意弃置秸秆宣传"⟩
theorem rule_d2944538e56a_20 (e : Evidence) :
    review check_d2944538e56a_20 e = .matched ↔ backed check_d2944538e56a_20 e :=
  matched_iff check_d2944538e56a_20 e
example : tests check_d2944538e56a_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第二十三条（节选）　市、县（市、区）、镇人民政府和街道办事处应当落实上级有关秸秆机械化还田作业机具购置补贴、还田作业补贴以及秸秆综合利用的税收、运输、电价补贴等优惠政策。
同一记录办理事项核对
-/
def check_d2944538e56a_23 : Rule :=
  ⟨"市、县（市、区）、镇人民政府和街道办事处应当", false, .actImplement, "上级有关秸秆机械化还田作业机具购置补贴、还田作业补贴以及秸秆综合利用的税收、运输、电价补贴等优惠政策"⟩
theorem rule_d2944538e56a_23 (e : Evidence) :
    review check_d2944538e56a_23 e = .matched ↔ backed check_d2944538e56a_23 e :=
  matched_iff check_d2944538e56a_23 e
example : tests check_d2944538e56a_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第四条（节选）　排水工作应当遵循科学规划、建管并重、雨污同治、保障安全、智慧管理、综合利用的原则。
同一记录办理事项核对
-/
def check_3f62efd9da1e_4 : Rule :=
  ⟨"排水工作应当", false, .actFollow, "科学规划、建管并重、雨污同治、保障安全、智慧管理、综合利用的原则"⟩
theorem rule_3f62efd9da1e_4 (e : Evidence) :
    review check_3f62efd9da1e_4 e = .matched ↔ backed check_3f62efd9da1e_4 e :=
  matched_iff check_3f62efd9da1e_4 e
example : tests check_3f62efd9da1e_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第四十八条（节选）　鼓励和引导业主之间将闲置的车位、车库通过出售、出租等方式进行流转，或者通过错时使用等方式进行互助合作，业主委员会和物业服务人应当提供必要的协助。
同一记录办理事项核对
-/
def check_f185a5f37f86_48 : Rule :=
  ⟨"鼓励和引导业主之间将闲置的车位、车库通过出售、出租等方式进行流转，或者通过错时使用等方式进行互助合作，业主委员会和物业服务人应当", false, .actSupply, "必要的协助"⟩
theorem rule_f185a5f37f86_48 (e : Evidence) :
    review check_f185a5f37f86_48 e = .matched ↔ backed check_f185a5f37f86_48 e :=
  matched_iff check_f185a5f37f86_48 e
example : tests check_f185a5f37f86_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
