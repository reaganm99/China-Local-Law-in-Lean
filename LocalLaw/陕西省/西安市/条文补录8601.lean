import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第三十六条（节选）　除公园管理单位外，公园不得增加新的驻园单位和住户。
禁止事项明示除外核对
-/
def check_429505fb179b_36 : Rule :=
  ⟨"公园", .ban, "增加新的驻园单位和住户", "公园管理单位"⟩
theorem rule_429505fb179b_36 (e : Evidence) :
    (review check_429505fb179b_36 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_429505fb179b_36.exception = .yes) ∧
    (review check_429505fb179b_36 e = ordinary check_429505fb179b_36.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_429505fb179b_36.exception = .no ∧ e.happened check_429505fb179b_36.action = .yes) :=
  ⟨exception_iff check_429505fb179b_36 e, main_iff check_429505fb179b_36 e⟩
example : tests check_429505fb179b_36 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第三十二条（节选）　转租合同的终止日期不得超过原租赁合同的终止日期。但出租人与转租双方协商约定的除外。
禁止事项明示除外核对
-/
def check_43c3ff0b4ddb_32 : Rule :=
  ⟨"转租合同的终止日期", .ban, "超过原租赁合同的终止日期", "出租人与转租双方协商约定的"⟩
theorem rule_43c3ff0b4ddb_32 (e : Evidence) :
    (review check_43c3ff0b4ddb_32 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_43c3ff0b4ddb_32.exception = .yes) ∧
    (review check_43c3ff0b4ddb_32 e = ordinary check_43c3ff0b4ddb_32.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_43c3ff0b4ddb_32.exception = .no ∧ e.happened check_43c3ff0b4ddb_32.action = .yes) :=
  ⟨exception_iff check_43c3ff0b4ddb_32 e, main_iff check_43c3ff0b4ddb_32 e⟩
example : tests check_43c3ff0b4ddb_32 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第三十五条（节选）　工业节能监察原则上不得在同一年度内对同一被监察单位的同一事项重复监察。确认被监察单位整改落实情况、受理举报投诉案件、上级安排的专项监察、工作督查等除外。
禁止事项明示除外核对
-/
def check_a705fd01a9b7_35 : Rule :=
  ⟨"工业节能监察原则上", .ban, "在同一年度内对同一被监察单位的同一事项重复监察", "确认被监察单位整改落实情况、受理举报投诉案件、上级安排的专项监察、工作督查等"⟩
theorem rule_a705fd01a9b7_35 (e : Evidence) :
    (review check_a705fd01a9b7_35 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_a705fd01a9b7_35.exception = .yes) ∧
    (review check_a705fd01a9b7_35 e = ordinary check_a705fd01a9b7_35.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_a705fd01a9b7_35.exception = .no ∧ e.happened check_a705fd01a9b7_35.action = .yes) :=
  ⟨exception_iff check_a705fd01a9b7_35 e, main_iff check_a705fd01a9b7_35 e⟩
example : tests check_a705fd01a9b7_35 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第二十六条（节选）　取得户外广告设置权后，设置权人应当按照规定缴纳城市空间使用费，但临时户外广告除外。
义务事项明示除外核对
-/
def check_99a294d7202d_26 : Rule :=
  ⟨"取得户外广告设置权后，设置权人", .duty, "按照规定缴纳城市空间使用费", "临时户外广告"⟩
theorem rule_99a294d7202d_26 (e : Evidence) :
    (review check_99a294d7202d_26 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_99a294d7202d_26.exception = .yes) ∧
    (review check_99a294d7202d_26 e = ordinary check_99a294d7202d_26.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_99a294d7202d_26.exception = .no ∧ e.happened check_99a294d7202d_26.action = .yes) :=
  ⟨exception_iff check_99a294d7202d_26 e, main_iff check_99a294d7202d_26 e⟩
example : tests check_99a294d7202d_26 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第三十七条（节选）　除《陕西省秦岭生态环境保护条例》另有规定外，核心保护区内不得进行与生态保护、科学研究无关的活动。
禁止事项明示除外核对
-/
def check_d3c2dd0ec7f5_37 : Rule :=
  ⟨"核心保护区内", .ban, "进行与生态保护、科学研究无关的活动", "《陕西省秦岭生态环境保护条例》另有规定"⟩
theorem rule_d3c2dd0ec7f5_37 (e : Evidence) :
    (review check_d3c2dd0ec7f5_37 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d3c2dd0ec7f5_37.exception = .yes) ∧
    (review check_d3c2dd0ec7f5_37 e = ordinary check_d3c2dd0ec7f5_37.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d3c2dd0ec7f5_37.exception = .no ∧ e.happened check_d3c2dd0ec7f5_37.action = .yes) :=
  ⟨exception_iff check_d3c2dd0ec7f5_37 e, main_iff check_d3c2dd0ec7f5_37 e⟩
example : tests check_d3c2dd0ec7f5_37 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
