import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第五十条（节选）　住宅专项维修资金属于业主共有，专项用于住宅共用部位、共用设施设备保修期满后的维修和更新、改造，不得挪作他用。
禁止行为与对象同案核对
-/
def check_e2d60c21cc54_50 : Rule :=
  ⟨"住宅专项维修资金属于业主共有，专项用于住宅共用部位、共用设施设备保修期满后的维修和更新、改造，", .ban, none, "挪作", "他用"⟩
theorem rule_e2d60c21cc54_50 (e : Evidence) :
    review check_e2d60c21cc54_50 e = .fulfilled ∨ review check_e2d60c21cc54_50 e = .exercised ∨
      review check_e2d60c21cc54_50 e = .prohibited ↔ occurred check_e2d60c21cc54_50 e :=
  event_iff check_e2d60c21cc54_50 e
example : tests check_e2d60c21cc54_50 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第十五条（节选）　任何单位和个人都应当保持建筑物外立面的整洁、美观，
正向行为及其限定核对
-/
def check_7972b8d2b3c5_15 : Rule :=
  ⟨"任何单位和个人都", .duty, none, "保持", "建筑物外立面的整洁、美观"⟩
theorem rule_7972b8d2b3c5_15 (e : Evidence) :
    review check_7972b8d2b3c5_15 e = .fulfilled ∨ review check_7972b8d2b3c5_15 e = .exercised ∨
      review check_7972b8d2b3c5_15 e = .prohibited ↔ occurred check_7972b8d2b3c5_15 e :=
  event_iff check_7972b8d2b3c5_15 e
example : tests check_7972b8d2b3c5_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第三十五条（节选）　宜昌天然塔等不可移动文物和镇江阁、满意楼等历史建筑以及红星路-二马路等历史文化街区，应当进行整体保护和利用，
正向行为及其限定核对
-/
def check_6fdaed2cfb66_35 : Rule :=
  ⟨"宜昌天然塔等不可移动文物和镇江阁、满意楼等历史建筑以及红星路-二马路等历史文化街区，", .duty, none, "进行", "整体保护和利用"⟩
theorem rule_6fdaed2cfb66_35 (e : Evidence) :
    review check_6fdaed2cfb66_35 e = .fulfilled ∨ review check_6fdaed2cfb66_35 e = .exercised ∨
      review check_6fdaed2cfb66_35 e = .prohibited ↔ occurred check_6fdaed2cfb66_35 e :=
  event_iff check_6fdaed2cfb66_35 e
example : tests check_6fdaed2cfb66_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第十四条（节选）　流域内各类水利工程管理者应当严格执行经批准的调度规程或者方案、调度运用计划和调度指令。
正向行为及其限定核对
-/
def check_5322ac292f95_14 : Rule :=
  ⟨"流域内各类水利工程管理者", .duty, (some "严格"), "执行", "经批准的调度规程或者方案、调度运用计划和调度指令"⟩
theorem rule_5322ac292f95_14 (e : Evidence) :
    review check_5322ac292f95_14 e = .fulfilled ∨ review check_5322ac292f95_14 e = .exercised ∨
      review check_5322ac292f95_14 e = .prohibited ↔ occurred check_5322ac292f95_14 e :=
  event_iff check_5322ac292f95_14 e
example : tests check_5322ac292f95_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第四十七条（节选）　生态保护补偿可以采取资金补偿、对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等多种补偿方式。
可选行为及其限定核对
-/
def check_5322ac292f95_47 : Rule :=
  ⟨"生态保护补偿", .option, none, "采取", "资金补偿、对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等多种补偿方式"⟩
theorem rule_5322ac292f95_47 (e : Evidence) :
    review check_5322ac292f95_47 e = .fulfilled ∨ review check_5322ac292f95_47 e = .exercised ∨
      review check_5322ac292f95_47 e = .prohibited ↔ occurred check_5322ac292f95_47 e :=
  event_iff check_5322ac292f95_47 e
example : tests check_5322ac292f95_47 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第二十三条（节选）　在未设定停车场所的地方停放电动自行车的，不得占用盲道或者妨碍其他车辆、行人通行，
禁止行为与对象同案核对
-/
def check_86e94c4effaf_23 : Rule :=
  ⟨"在未设定停车场所的地方停放电动自行车的，", .ban, none, "占用", "盲道或者妨碍其他车辆、行人通行"⟩
theorem rule_86e94c4effaf_23 (e : Evidence) :
    review check_86e94c4effaf_23 e = .fulfilled ∨ review check_86e94c4effaf_23 e = .exercised ∨
      review check_86e94c4effaf_23 e = .prohibited ↔ occurred check_86e94c4effaf_23 e :=
  event_iff check_86e94c4effaf_23 e
example : tests check_86e94c4effaf_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
