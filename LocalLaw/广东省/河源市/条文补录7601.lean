import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_e7f25b64f67b_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_e7f25b64f67b_5 (e : Evidence) :
    review check_e7f25b64f67b_5 e = .fulfilled ∨ review check_e7f25b64f67b_5 e = .exercised ∨
      review check_e7f25b64f67b_5 e = .prohibited ↔ occurred check_e7f25b64f67b_5 e :=
  event_iff check_e7f25b64f67b_5 e
example : tests check_e7f25b64f67b_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第八条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_e7f25b64f67b_8 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_e7f25b64f67b_8 (e : Evidence) :
    review check_e7f25b64f67b_8 e = .fulfilled ∨ review check_e7f25b64f67b_8 e = .exercised ∨
      review check_e7f25b64f67b_8 e = .prohibited ↔ occurred check_e7f25b64f67b_8 e :=
  event_iff check_e7f25b64f67b_8 e
example : tests check_e7f25b64f67b_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第十六条（节选）　运输煤炭、垃圾、渣土、土方、砂石和灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，
正向行为及其限定核对
-/
def check_e5f345f5d0d8_16 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、土方、砂石和灰浆等散装、流体物料的车辆", .duty, none, "采取", "密闭或者其他措施防止物料遗撒造成扬尘污染"⟩
theorem rule_e5f345f5d0d8_16 (e : Evidence) :
    review check_e5f345f5d0d8_16 e = .fulfilled ∨ review check_e5f345f5d0d8_16 e = .exercised ∨
      review check_e5f345f5d0d8_16 e = .prohibited ↔ occurred check_e5f345f5d0d8_16 e :=
  event_iff check_e5f345f5d0d8_16 e
example : tests check_e5f345f5d0d8_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第十二条（节选）　气象主管机构及其所属的气象台站应当提高暴雨天气预报预警的准确性、及时性和服务水平。
正向行为及其限定核对
-/
def check_6d983bd94006_12 : Rule :=
  ⟨"气象主管机构及其所属的气象台站", .duty, none, "提高", "暴雨天气预报预警的准确性、及时性和服务水平"⟩
theorem rule_6d983bd94006_12 (e : Evidence) :
    review check_6d983bd94006_12 e = .fulfilled ∨ review check_6d983bd94006_12 e = .exercised ∨
      review check_6d983bd94006_12 e = .prohibited ↔ occurred check_6d983bd94006_12 e :=
  event_iff check_6d983bd94006_12 e
example : tests check_6d983bd94006_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第二十二条（节选）　电力用户应当依法加强用电安全管理，
正向行为及其限定核对
-/
def check_b7c49c099cb0_22 : Rule :=
  ⟨"电力用户", .duty, (some "依法"), "加强", "用电安全管理"⟩
theorem rule_b7c49c099cb0_22 (e : Evidence) :
    review check_b7c49c099cb0_22 e = .fulfilled ∨ review check_b7c49c099cb0_22 e = .exercised ∨
      review check_b7c49c099cb0_22 e = .prohibited ↔ occurred check_b7c49c099cb0_22 e :=
  event_iff check_b7c49c099cb0_22 e
example : tests check_b7c49c099cb0_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
