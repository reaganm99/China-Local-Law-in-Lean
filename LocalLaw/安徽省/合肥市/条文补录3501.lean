import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第七条（节选）　设立职业中介机构或者其他机构开展职业中介活动，应当经县（市）区劳动行政主管部门批准，
必经手续要求
-/
def check_6b6e6808be09_7 : Rule := ⟨"设立职业中介机构或者其他机构开展职业中介活动，", .duty, "县（市）区劳动行政主管部门批准", .approval, ""⟩
theorem rule_6b6e6808be09_7 (e : Evidence) :
    review check_6b6e6808be09_7 e = .satisfied ↔ completed check_6b6e6808be09_7 e :=
  completed_iff check_6b6e6808be09_7 e
example : tests check_6b6e6808be09_7 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第四十一条（节选）　处置建筑垃圾的单位，应当向城市管理部门提出申请，经核准后，方可处置。
事前手续条件分支
-/
def check_de04d8fbddfd_41 : Rule := ⟨"处置建筑垃圾的单位，应当向城市管理部门提出申请，", .prerequisite, "核准", .confirmation, "处置"⟩
theorem rule_de04d8fbddfd_41 (e : Evidence) :
    review check_de04d8fbddfd_41 e = .satisfied ↔ completed check_de04d8fbddfd_41 e :=
  completed_iff check_de04d8fbddfd_41 e
example : tests check_de04d8fbddfd_41 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第二十三条（节选）　单位和个人需临时占用城市道路、桥涵的，应当经市政管理部门批准，
必经手续要求
-/
def check_bf2c6b460b4e_23 : Rule := ⟨"单位和个人需临时占用城市道路、桥涵的，", .duty, "市政管理部门批准", .approval, ""⟩
theorem rule_bf2c6b460b4e_23 (e : Evidence) :
    review check_bf2c6b460b4e_23 e = .satisfied ↔ completed check_bf2c6b460b4e_23 e :=
  completed_iff check_bf2c6b460b4e_23 e
example : tests check_bf2c6b460b4e_23 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第三十二条（节选）　在桥梁上增设管线等设施或跨越、穿过城市桥涵的工程，应当经市建设行政主管部门批准。
必经手续要求
-/
def check_bf2c6b460b4e_32 : Rule := ⟨"在桥梁上增设管线等设施或跨越、穿过城市桥涵的工程，", .duty, "市建设行政主管部门批准", .approval, ""⟩
theorem rule_bf2c6b460b4e_32 (e : Evidence) :
    review check_bf2c6b460b4e_32 e = .satisfied ↔ completed check_bf2c6b460b4e_32 e :=
  completed_iff check_bf2c6b460b4e_32 e
example : tests check_bf2c6b460b4e_32 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第四十条（节选）　单位和个人需要拆除、迁移、改动或占用城市照明设施的，应当经市政管理部门批准，
必经手续要求
-/
def check_bf2c6b460b4e_40 : Rule := ⟨"单位和个人需要拆除、迁移、改动或占用城市照明设施的，", .duty, "市政管理部门批准", .approval, ""⟩
theorem rule_bf2c6b460b4e_40 (e : Evidence) :
    review check_bf2c6b460b4e_40 e = .satisfied ↔ completed check_bf2c6b460b4e_40 e :=
  completed_iff check_bf2c6b460b4e_40 e
example : tests check_bf2c6b460b4e_40 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
