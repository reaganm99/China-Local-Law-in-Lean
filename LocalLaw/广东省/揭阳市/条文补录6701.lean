import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第四十三条（节选）　鼓励利用房屋等自有资产依法从事与古城保护规划相适应的生产经营和各类公益活动，有关部门和单位应当提供用电、用水和通讯等方面的服务保障。
同一记录办理事项核对
-/
def check_be9b879c95b4_43 : Rule :=
  ⟨"鼓励利用房屋等自有资产依法从事与古城保护规划相适应的生产经营和各类公益活动，有关部门和单位应当", false, .actSupply, "用电、用水和通讯等方面的服务保障"⟩
theorem rule_be9b879c95b4_43 (e : Evidence) :
    review check_be9b879c95b4_43 e = .matched ↔ backed check_be9b879c95b4_43 e :=
  matched_iff check_be9b879c95b4_43 e
example : tests check_be9b879c95b4_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第三十三条（节选）　实行收费的道路临时停车泊位，应当履行本条例第十九条第一项、第五项、第六项、第七项规定的停车场经营者的义务，
同一记录办理事项核对
-/
def check_218ae6f58736_33 : Rule :=
  ⟨"实行收费的道路临时停车泊位，应当", false, .actFulfill, "本条例第十九条第一项、第五项、第六项、第七项规定的停车场经营者的义务"⟩
theorem rule_218ae6f58736_33 (e : Evidence) :
    review check_218ae6f58736_33 e = .matched ↔ backed check_218ae6f58736_33 e :=
  matched_iff check_218ae6f58736_33 e
example : tests check_218ae6f58736_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第二十条（节选）　有权提出地方性法规案的机关或者人员可以组织起草地方性法规草案。
同一记录可选事项核对
-/
def check_7c8889f3aa24_20 : Rule :=
  ⟨"有权提出地方性法规案的机关或者人员可以", true, .actOrganize, "起草地方性法规草案"⟩
theorem rule_7c8889f3aa24_20 (e : Evidence) :
    review check_7c8889f3aa24_20 e = .matched ↔ backed check_7c8889f3aa24_20 e :=
  matched_iff check_7c8889f3aa24_20 e
example : tests check_7c8889f3aa24_20 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第八十一条（节选）　地方性法规应当明确规定实施日期。
同一记录办理事项核对
-/
def check_7c8889f3aa24_81 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定实施日期"⟩
theorem rule_7c8889f3aa24_81 (e : Evidence) :
    review check_7c8889f3aa24_81 e = .matched ↔ backed check_7c8889f3aa24_81 e :=
  matched_iff check_7c8889f3aa24_81 e
example : tests check_7c8889f3aa24_81 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第三条（节选）　生活垃圾管理应当遵循政府推动、全民参与、城乡统筹、属地负责、因地制宜、简便易行的原则，
同一记录办理事项核对
-/
def check_f77949ce1559_3 : Rule :=
  ⟨"生活垃圾管理应当", false, .actFollow, "政府推动、全民参与、城乡统筹、属地负责、因地制宜、简便易行的原则"⟩
theorem rule_f77949ce1559_3 (e : Evidence) :
    review check_f77949ce1559_3 e = .matched ↔ backed check_f77949ce1559_3 e :=
  matched_iff check_f77949ce1559_3 e
example : tests check_f77949ce1559_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
