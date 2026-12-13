import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第四条（节选）　常务委员会议事必须维护宪法、法律的尊严，
正向行为及其限定核对
-/
def check_f515d6b96ae2_4 : Rule :=
  ⟨"常务委员会议事", .duty, none, "维护", "宪法、法律的尊严"⟩
theorem rule_f515d6b96ae2_4 (e : Evidence) :
    review check_f515d6b96ae2_4 e = .fulfilled ∨ review check_f515d6b96ae2_4 e = .exercised ∨
      review check_f515d6b96ae2_4 e = .prohibited ↔ occurred check_f515d6b96ae2_4 e :=
  event_iff check_f515d6b96ae2_4 e
example : tests check_f515d6b96ae2_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第三十六条（节选）　建设单位在城乡规划区内进行临时建设的，应当依法申请办理临时建设用地规划许可证、临时建设工程规划许可证或者临时乡村建设规划许可证，
正向行为及其限定核对
-/
def check_0ad143170747_36 : Rule :=
  ⟨"建设单位在城乡规划区内进行临时建设的，", .duty, (some "依法"), "申请办理", "临时建设用地规划许可证、临时建设工程规划许可证或者临时乡村建设规划许可证"⟩
theorem rule_0ad143170747_36 (e : Evidence) :
    review check_0ad143170747_36 e = .fulfilled ∨ review check_0ad143170747_36 e = .exercised ∨
      review check_0ad143170747_36 e = .prohibited ↔ occurred check_0ad143170747_36 e :=
  event_iff check_0ad143170747_36 e
example : tests check_0ad143170747_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第四十七条（节选）　城乡规划管理应当纳入领导目标责任考核评价体系，
正向行为及其限定核对
-/
def check_0ad143170747_47 : Rule :=
  ⟨"城乡规划管理", .duty, none, "纳入", "领导目标责任考核评价体系"⟩
theorem rule_0ad143170747_47 (e : Evidence) :
    review check_0ad143170747_47 e = .fulfilled ∨ review check_0ad143170747_47 e = .exercised ∨
      review check_0ad143170747_47 e = .prohibited ↔ occurred check_0ad143170747_47 e :=
  event_iff check_0ad143170747_47 e
example : tests check_0ad143170747_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第三十三条（节选）　具备再生水使用条件的，应当使用再生水，
正向行为及其限定核对
-/
def check_ce05725505c1_33 : Rule :=
  ⟨"具备再生水使用条件的，", .duty, none, "使用", "再生水"⟩
theorem rule_ce05725505c1_33 (e : Evidence) :
    review check_ce05725505c1_33 e = .fulfilled ∨ review check_ce05725505c1_33 e = .exercised ∨
      review check_ce05725505c1_33 e = .prohibited ↔ occurred check_ce05725505c1_33 e :=
  event_iff check_ce05725505c1_33 e
example : tests check_ce05725505c1_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第三十六条（节选）　在雅鲁藏布江流域内新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当依法进行环境影响评价，
正向行为及其限定核对
-/
def check_9b3688ca4533_36 : Rule :=
  ⟨"在雅鲁藏布江流域内新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，", .duty, (some "依法"), "进行", "环境影响评价"⟩
theorem rule_9b3688ca4533_36 (e : Evidence) :
    review check_9b3688ca4533_36 e = .fulfilled ∨ review check_9b3688ca4533_36 e = .exercised ∨
      review check_9b3688ca4533_36 e = .prohibited ↔ occurred check_9b3688ca4533_36 e :=
  event_iff check_9b3688ca4533_36 e
example : tests check_9b3688ca4533_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第九条（节选）　开展非物质文化遗产的调查和实物征集等活动时，应当征得被调查对象同意，
正向行为及其限定核对
-/
def check_42c965811658_9 : Rule :=
  ⟨"开展非物质文化遗产的调查和实物征集等活动时，", .duty, none, "征得", "被调查对象同意"⟩
theorem rule_42c965811658_9 (e : Evidence) :
    review check_42c965811658_9 e = .fulfilled ∨ review check_42c965811658_9 e = .exercised ∨
      review check_42c965811658_9 e = .prohibited ↔ occurred check_42c965811658_9 e :=
  event_iff check_42c965811658_9 e
example : tests check_42c965811658_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第二十九条（节选）　市、县（区）人民政府财政、文化等主管部门应当加强对非物质文化遗产保护专项资金使用的监督管理，
正向行为及其限定核对
-/
def check_42c965811658_29 : Rule :=
  ⟨"市、县（区）人民政府财政、文化等主管部门", .duty, none, "加强", "对非物质文化遗产保护专项资金使用的监督管理"⟩
theorem rule_42c965811658_29 (e : Evidence) :
    review check_42c965811658_29 e = .fulfilled ∨ review check_42c965811658_29 e = .exercised ∨
      review check_42c965811658_29 e = .prohibited ↔ occurred check_42c965811658_29 e :=
  event_iff check_42c965811658_29 e
example : tests check_42c965811658_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
