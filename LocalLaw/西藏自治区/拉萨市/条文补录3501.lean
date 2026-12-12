import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第二十二条（节选）　为了保护正常的宗教活动，维护公共秩序，未经市人民政府批准，不得在大昭寺广场及其附近的八廓街、宇拓路等路段举行集会、游行、示威。
未办手续禁止分支
-/
def check_4ea976024e74_22 : Rule := ⟨"为了保护正常的宗教活动，维护公共秩序，", .prohibition, "市人民政府批准", .approval, "在大昭寺广场及其附近的八廓街、宇拓路等路段举行集会、游行、示威"⟩
theorem rule_4ea976024e74_22 (e : Evidence) :
    review check_4ea976024e74_22 e = .satisfied ↔ completed check_4ea976024e74_22 e :=
  completed_iff check_4ea976024e74_22 e
example : tests check_4ea976024e74_22 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第二十九条（节选）　任何单位和个人未经相关部门批准，不得在公共场所散发、悬挂、张贴宣传品、广告，
未办手续禁止分支
-/
def check_bd5b83cfad63_29 : Rule := ⟨"任何单位和个人", .prohibition, "相关部门批准", .approval, "在公共场所散发、悬挂、张贴宣传品、广告"⟩
theorem rule_bd5b83cfad63_29 (e : Evidence) :
    review check_bd5b83cfad63_29 e = .satisfied ↔ completed check_bd5b83cfad63_29 e :=
  completed_iff check_bd5b83cfad63_29 e
example : tests check_bd5b83cfad63_29 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第四十八条（节选）　单位或者个人设置建筑垃圾、渣土消纳场所的，应当向市政市容主管部门提出申请，经许可后，方可设置。
事前手续条件分支
-/
def check_bd5b83cfad63_48 : Rule := ⟨"单位或者个人设置建筑垃圾、渣土消纳场所的，应当向市政市容主管部门提出申请，", .prerequisite, "许可", .license, "设置"⟩
theorem rule_bd5b83cfad63_48 (e : Evidence) :
    review check_bd5b83cfad63_48 e = .satisfied ↔ completed check_bd5b83cfad63_48 e :=
  completed_iff check_bd5b83cfad63_48 e
example : tests check_bd5b83cfad63_48 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .satisfied] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第二十三条（节选）　在村庄内需要使用临时建设用地的，应当经村民委员会同意，
必经手续要求
-/
def check_b75d8a82e50c_23 : Rule := ⟨"在村庄内需要使用临时建设用地的，", .duty, "村民委员会同意", .consent, ""⟩
theorem rule_b75d8a82e50c_23 (e : Evidence) :
    review check_b75d8a82e50c_23 e = .satisfied ↔ completed check_b75d8a82e50c_23 e :=
  completed_iff check_b75d8a82e50c_23 e
example : tests check_b75d8a82e50c_23 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
