import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_5839faa4836e_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_5839faa4836e_5 (e : Evidence) :
    review check_5839faa4836e_5 e = .fulfilled ∨ review check_5839faa4836e_5 e = .exercised ∨
      review check_5839faa4836e_5 e = .prohibited ↔ occurred check_5839faa4836e_5 e :=
  event_iff check_5839faa4836e_5 e
example : tests check_5839faa4836e_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第七条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_5839faa4836e_7 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_5839faa4836e_7 (e : Evidence) :
    review check_5839faa4836e_7 e = .fulfilled ∨ review check_5839faa4836e_7 e = .exercised ∨
      review check_5839faa4836e_7 e = .prohibited ↔ occurred check_5839faa4836e_7 e :=
  event_iff check_5839faa4836e_7 e
example : tests check_5839faa4836e_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第二十九条（节选）　临街各类经营场所在经营活动中或者进行装修、装饰作业时，应当保持周围环境卫生整洁，
正向行为及其限定核对
-/
def check_c9df224107f8_29 : Rule :=
  ⟨"临街各类经营场所在经营活动中或者进行装修、装饰作业时，", .duty, none, "保持", "周围环境卫生整洁"⟩
theorem rule_c9df224107f8_29 (e : Evidence) :
    review check_c9df224107f8_29 e = .fulfilled ∨ review check_c9df224107f8_29 e = .exercised ∨
      review check_c9df224107f8_29 e = .prohibited ↔ occurred check_c9df224107f8_29 e :=
  event_iff check_c9df224107f8_29 e
example : tests check_c9df224107f8_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第三十二条（节选）　进入城市道路的施工、货物运输等车辆，应当保持车体车轮干净，
正向行为及其限定核对
-/
def check_c9df224107f8_32 : Rule :=
  ⟨"进入城市道路的施工、货物运输等车辆，", .duty, none, "保持", "车体车轮干净"⟩
theorem rule_c9df224107f8_32 (e : Evidence) :
    review check_c9df224107f8_32 e = .fulfilled ∨ review check_c9df224107f8_32 e = .exercised ∨
      review check_c9df224107f8_32 e = .prohibited ↔ occurred check_c9df224107f8_32 e :=
  event_iff check_c9df224107f8_32 e
example : tests check_c9df224107f8_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第二十二条（节选）　从事餐饮服务的企业及其他生产经营者、建筑工地的食堂炉灶，应当使用液化石油气、天然气、电或者其他清洁能源。
正向行为及其限定核对
-/
def check_1b642e31db52_22 : Rule :=
  ⟨"从事餐饮服务的企业及其他生产经营者、建筑工地的食堂炉灶，", .duty, none, "使用", "液化石油气、天然气、电或者其他清洁能源"⟩
theorem rule_1b642e31db52_22 (e : Evidence) :
    review check_1b642e31db52_22 e = .fulfilled ∨ review check_1b642e31db52_22 e = .exercised ∨
      review check_1b642e31db52_22 e = .prohibited ↔ occurred check_1b642e31db52_22 e :=
  event_iff check_1b642e31db52_22 e
example : tests check_1b642e31db52_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第九条（节选）　公民应当维护公共秩序，
正向行为及其限定核对
-/
def check_7ba15b4c85b7_9 : Rule :=
  ⟨"公民", .duty, none, "维护", "公共秩序"⟩
theorem rule_7ba15b4c85b7_9 (e : Evidence) :
    review check_7ba15b4c85b7_9 e = .fulfilled ∨ review check_7ba15b4c85b7_9 e = .exercised ∨
      review check_7ba15b4c85b7_9 e = .prohibited ↔ occurred check_7ba15b4c85b7_9 e :=
  event_iff check_7ba15b4c85b7_9 e
example : tests check_7ba15b4c85b7_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第十条（节选）　公民应当维护公共环境，
正向行为及其限定核对
-/
def check_7ba15b4c85b7_10 : Rule :=
  ⟨"公民", .duty, none, "维护", "公共环境"⟩
theorem rule_7ba15b4c85b7_10 (e : Evidence) :
    review check_7ba15b4c85b7_10 e = .fulfilled ∨ review check_7ba15b4c85b7_10 e = .exercised ∨
      review check_7ba15b4c85b7_10 e = .prohibited ↔ occurred check_7ba15b4c85b7_10 e :=
  event_iff check_7ba15b4c85b7_10 e
example : tests check_7ba15b4c85b7_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文节选
第十四条（节选）　新建、改建或者扩建城市道路，应当优化道路资源配置，
正向行为及其限定核对
-/
def check_9360361b7127_14 : Rule :=
  ⟨"新建、改建或者扩建城市道路，", .duty, none, "优化", "道路资源配置"⟩
theorem rule_9360361b7127_14 (e : Evidence) :
    review check_9360361b7127_14 e = .fulfilled ∨ review check_9360361b7127_14 e = .exercised ∨
      review check_9360361b7127_14 e = .prohibited ↔ occurred check_9360361b7127_14 e :=
  event_iff check_9360361b7127_14 e
example : tests check_9360361b7127_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
