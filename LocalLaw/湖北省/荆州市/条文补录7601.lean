import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第十条（节选）　政府储备土地中应当确定一定数量的土地用于公共停车场建设。
正向行为及其限定核对
-/
def check_e7e4a3396f0b_10 : Rule :=
  ⟨"政府储备土地中", .duty, none, "确定", "一定数量的土地用于公共停车场建设"⟩
theorem rule_e7e4a3396f0b_10 (e : Evidence) :
    review check_e7e4a3396f0b_10 e = .fulfilled ∨ review check_e7e4a3396f0b_10 e = .exercised ∨
      review check_e7e4a3396f0b_10 e = .prohibited ↔ occurred check_e7e4a3396f0b_10 e :=
  event_iff check_e7e4a3396f0b_10 e
example : tests check_e7e4a3396f0b_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_76a43f957cc2_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_76a43f957cc2_4 (e : Evidence) :
    review check_76a43f957cc2_4 e = .fulfilled ∨ review check_76a43f957cc2_4 e = .exercised ∨
      review check_76a43f957cc2_4 e = .prohibited ↔ occurred check_76a43f957cc2_4 e :=
  event_iff check_76a43f957cc2_4 e
example : tests check_76a43f957cc2_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第十四条（节选）　流域内各类水利工程管理者应当严格执行经批准的调度规程或者方案、调度运用计划和调度指令。
正向行为及其限定核对
-/
def check_eec162da5149_14 : Rule :=
  ⟨"流域内各类水利工程管理者", .duty, (some "严格"), "执行", "经批准的调度规程或者方案、调度运用计划和调度指令"⟩
theorem rule_eec162da5149_14 (e : Evidence) :
    review check_eec162da5149_14 e = .fulfilled ∨ review check_eec162da5149_14 e = .exercised ∨
      review check_eec162da5149_14 e = .prohibited ↔ occurred check_eec162da5149_14 e :=
  event_iff check_eec162da5149_14 e
example : tests check_eec162da5149_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第四十六条（节选）　生态保护补偿可以采取资金补偿、对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等多种补偿方式。
可选行为及其限定核对
-/
def check_eec162da5149_46 : Rule :=
  ⟨"生态保护补偿", .option, none, "采取", "资金补偿、对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等多种补偿方式"⟩
theorem rule_eec162da5149_46 (e : Evidence) :
    review check_eec162da5149_46 e = .fulfilled ∨ review check_eec162da5149_46 e = .exercised ∨
      review check_eec162da5149_46 e = .prohibited ↔ occurred check_eec162da5149_46 e :=
  event_iff check_eec162da5149_46 e
example : tests check_eec162da5149_46 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第二十三条（节选）　城镇污水处理厂污染物排放应当达到国家和本省规定的最高排放标准。
正向行为及其限定核对
-/
def check_da85bf6c716e_23 : Rule :=
  ⟨"城镇污水处理厂污染物排放", .duty, none, "达到", "国家和本省规定的最高排放标准"⟩
theorem rule_da85bf6c716e_23 (e : Evidence) :
    review check_da85bf6c716e_23 e = .fulfilled ∨ review check_da85bf6c716e_23 e = .exercised ∨
      review check_da85bf6c716e_23 e = .prohibited ↔ occurred check_da85bf6c716e_23 e :=
  event_iff check_da85bf6c716e_23 e
example : tests check_da85bf6c716e_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
