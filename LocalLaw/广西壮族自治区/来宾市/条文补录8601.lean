import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第二十一条（节选）　除特殊情况外，公共停车场和专用停车场停止使用的，经营者还应当在停止使用前三十日向社会公告。
义务事项明示除外核对
-/
def check_e272a4ac54cd_21 : Rule :=
  ⟨"公共停车场和专用停车场停止使用的，经营者还", .duty, "在停止使用前三十日向社会公告", "特殊情况"⟩
theorem rule_e272a4ac54cd_21 (e : Evidence) :
    (review check_e272a4ac54cd_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_e272a4ac54cd_21.exception = .yes) ∧
    (review check_e272a4ac54cd_21 e = ordinary check_e272a4ac54cd_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_e272a4ac54cd_21.exception = .no ∧ e.happened check_e272a4ac54cd_21.action = .yes) :=
  ⟨exception_iff check_e272a4ac54cd_21 e, main_iff check_e272a4ac54cd_21 e⟩
example : tests check_e272a4ac54cd_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第二十六条（节选）　禁止车辆进入农贸市场营业区域，但是残疾人使用残疾人专用车辆以及场内经营者送货的车辆除外。
禁止事项明示除外核对
-/
def check_114f15131365_26 : Rule :=
  ⟨"", .ban, "车辆进入农贸市场营业区域", "残疾人使用残疾人专用车辆以及场内经营者送货的车辆"⟩
theorem rule_114f15131365_26 (e : Evidence) :
    (review check_114f15131365_26 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_114f15131365_26.exception = .yes) ∧
    (review check_114f15131365_26 e = ordinary check_114f15131365_26.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_114f15131365_26.exception = .no ∧ e.happened check_114f15131365_26.action = .yes) :=
  ⟨exception_iff check_114f15131365_26 e, main_iff check_114f15131365_26 e⟩
example : tests check_114f15131365_26 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
