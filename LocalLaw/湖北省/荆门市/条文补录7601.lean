import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第七条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处做好农业面源污染防治工作的宣传、引导，
正向行为及其限定核对
-/
def check_ac4e1145cbad_7 : Rule :=
  ⟨"村民委员会、居民委员会", .duty, none, "协助", "乡镇人民政府、街道办事处做好农业面源污染防治工作的宣传、引导"⟩
theorem rule_ac4e1145cbad_7 (e : Evidence) :
    review check_ac4e1145cbad_7 e = .fulfilled ∨ review check_ac4e1145cbad_7 e = .exercised ∨
      review check_ac4e1145cbad_7 e = .prohibited ↔ occurred check_ac4e1145cbad_7 e :=
  event_iff check_ac4e1145cbad_7 e
example : tests check_ac4e1145cbad_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第八条（节选）　供水、供电、供气、供热、邮政、通信、有线电视和公共交通等公共服务单位，应当保证各自设施完好、整洁和使用安全，
正向行为及其限定核对
-/
def check_0369012b6af4_8 : Rule :=
  ⟨"供水、供电、供气、供热、邮政、通信、有线电视和公共交通等公共服务单位，", .duty, none, "保证", "各自设施完好、整洁和使用安全"⟩
theorem rule_0369012b6af4_8 (e : Evidence) :
    review check_0369012b6af4_8 e = .fulfilled ∨ review check_0369012b6af4_8 e = .exercised ∨
      review check_0369012b6af4_8 e = .prohibited ↔ occurred check_0369012b6af4_8 e :=
  event_iff check_0369012b6af4_8 e
example : tests check_0369012b6af4_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第十六条（节选）　在屈家岭遗址保护区划内进行大型基本建设工程，建设单位应当事先报请省文物主管部门组织从事考古发掘的单位进行考古调查、勘探。
正向行为及其限定核对
-/
def check_7f8ef39a9961_16 : Rule :=
  ⟨"在屈家岭遗址保护区划内进行大型基本建设工程，建设单位", .duty, (some "事先"), "报请", "省文物主管部门组织从事考古发掘的单位进行考古调查、勘探"⟩
theorem rule_7f8ef39a9961_16 (e : Evidence) :
    review check_7f8ef39a9961_16 e = .fulfilled ∨ review check_7f8ef39a9961_16 e = .exercised ∨
      review check_7f8ef39a9961_16 e = .prohibited ↔ occurred check_7f8ef39a9961_16 e :=
  event_iff check_7f8ef39a9961_16 e
example : tests check_7f8ef39a9961_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当宣传文明行为促进工作，
正向行为及其限定核对
-/
def check_9d27e3a0d5f8_8 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", .duty, none, "宣传", "文明行为促进工作"⟩
theorem rule_9d27e3a0d5f8_8 (e : Evidence) :
    review check_9d27e3a0d5f8_8 e = .fulfilled ∨ review check_9d27e3a0d5f8_8 e = .exercised ∨
      review check_9d27e3a0d5f8_8 e = .prohibited ↔ occurred check_9d27e3a0d5f8_8 e :=
  event_iff check_9d27e3a0d5f8_8 e
example : tests check_9d27e3a0d5f8_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第十四条（节选）　流域内各类水利工程管理者应当严格执行经批准的调度规程或者方案、调度运用计划和调度指令。
正向行为及其限定核对
-/
def check_ba0116bd5c90_14 : Rule :=
  ⟨"流域内各类水利工程管理者", .duty, (some "严格"), "执行", "经批准的调度规程或者方案、调度运用计划和调度指令"⟩
theorem rule_ba0116bd5c90_14 (e : Evidence) :
    review check_ba0116bd5c90_14 e = .fulfilled ∨ review check_ba0116bd5c90_14 e = .exercised ∨
      review check_ba0116bd5c90_14 e = .prohibited ↔ occurred check_ba0116bd5c90_14 e :=
  event_iff check_ba0116bd5c90_14 e
example : tests check_ba0116bd5c90_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第五十七条（节选）　生态保护补偿可以采取资金补偿、对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等多种补偿方式。
可选行为及其限定核对
-/
def check_ba0116bd5c90_57 : Rule :=
  ⟨"生态保护补偿", .option, none, "采取", "资金补偿、对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等多种补偿方式"⟩
theorem rule_ba0116bd5c90_57 (e : Evidence) :
    review check_ba0116bd5c90_57 e = .fulfilled ∨ review check_ba0116bd5c90_57 e = .exercised ∨
      review check_ba0116bd5c90_57 e = .prohibited ↔ occurred check_ba0116bd5c90_57 e :=
  event_iff check_ba0116bd5c90_57 e
example : tests check_ba0116bd5c90_57 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第三条（节选）　苏家垄遗址保护应当贯彻落实国家文物工作方针和工作要求，
正向行为及其限定核对
-/
def check_4fc121543f21_3 : Rule :=
  ⟨"苏家垄遗址保护", .duty, none, "贯彻", "落实国家文物工作方针和工作要求"⟩
theorem rule_4fc121543f21_3 (e : Evidence) :
    review check_4fc121543f21_3 e = .fulfilled ∨ review check_4fc121543f21_3 e = .exercised ∨
      review check_4fc121543f21_3 e = .prohibited ↔ occurred check_4fc121543f21_3 e :=
  event_iff check_4fc121543f21_3 e
example : tests check_4fc121543f21_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
