import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文节选
第八条（节选）　经依法批准建成投入使用的独立、配建公共停车场不得擅自停止使用或者改作他用。
擅自行为限制
-/
def check_fe72df39421f_8 : Rule := ⟨.unilateral, "经依法批准建成投入使用的独立、配建公共停车场", "擅自", "停止使用或者改作他用"⟩
theorem rule_fe72df39421f_8 (e : Evidence) :
    review check_fe72df39421f_8 e = .conflict ↔ conflictFacts check_fe72df39421f_8 e :=
  conflict_iff check_fe72df39421f_8 e
example : tests check_fe72df39421f_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第二十一条（节选）　生活垃圾、餐厨垃圾、医疗垃圾、建筑垃圾和建筑材料实行密封化运输，不得泄露、遗撒。
直接禁止行为
-/
def check_7a4e2b8569ae_21 : Rule := ⟨.direct, "生活垃圾、餐厨垃圾、医疗垃圾、建筑垃圾和建筑材料实行密封化运输，", "", "泄露、遗撒"⟩
theorem rule_7a4e2b8569ae_21 (e : Evidence) :
    review check_7a4e2b8569ae_21 e = .conflict ↔ conflictFacts check_7a4e2b8569ae_21 e :=
  conflict_iff check_7a4e2b8569ae_21 e
example : tests check_7a4e2b8569ae_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第二十六条（节选）　建（构）筑物临街面不得安装外置式防护栏（网）。
直接禁止行为
-/
def check_7a4e2b8569ae_26 : Rule := ⟨.direct, "建（构）筑物临街面", "", "安装外置式防护栏（网）"⟩
theorem rule_7a4e2b8569ae_26 (e : Evidence) :
    review check_7a4e2b8569ae_26 e = .conflict ↔ conflictFacts check_7a4e2b8569ae_26 e :=
  conflict_iff check_7a4e2b8569ae_26 e
example : tests check_7a4e2b8569ae_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第二十八条（节选）　物业服务人及其从业人员不得在业主装饰装修以及车辆充电设施安装等活动中收受、索取不正当利益；
直接禁止行为
-/
def check_8fcc0df56b5b_28 : Rule := ⟨.direct, "物业服务人及其从业人员", "", "在业主装饰装修以及车辆充电设施安装等活动中收受、索取不正当利益"⟩
theorem rule_8fcc0df56b5b_28 (e : Evidence) :
    review check_8fcc0df56b5b_28 e = .conflict ↔ conflictFacts check_8fcc0df56b5b_28 e :=
  conflict_iff check_8fcc0df56b5b_28 e
example : tests check_8fcc0df56b5b_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第三十八条（节选）　物业服务人不得向业主、物业使用人指定装饰装修施工单位、材料供应商以及材料搬运人员。
直接禁止行为
-/
def check_8fcc0df56b5b_38 : Rule := ⟨.direct, "物业服务人", "", "向业主、物业使用人指定装饰装修施工单位、材料供应商以及材料搬运人员"⟩
theorem rule_8fcc0df56b5b_38 (e : Evidence) :
    review check_8fcc0df56b5b_38 e = .conflict ↔ conflictFacts check_8fcc0df56b5b_38 e :=
  conflict_iff check_8fcc0df56b5b_38 e
example : tests check_8fcc0df56b5b_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第二十二条（节选）　禁止在禁渔区、禁渔期进行捕捞。
直接禁止行为
-/
def check_9e0923b58264_22 : Rule := ⟨.direct, "", "", "在禁渔区、禁渔期进行捕捞"⟩
theorem rule_9e0923b58264_22 (e : Evidence) :
    review check_9e0923b58264_22 e = .conflict ↔ conflictFacts check_9e0923b58264_22 e :=
  conflict_iff check_9e0923b58264_22 e
example : tests check_9e0923b58264_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
