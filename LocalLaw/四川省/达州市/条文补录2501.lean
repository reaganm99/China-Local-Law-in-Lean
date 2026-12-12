import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第十九条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_3ff67212623f_19 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_3ff67212623f_19 (e : Evidence) :
    review check_3ff67212623f_19 e = .met ↔ fulfilled check_3ff67212623f_19 e :=
  met_iff check_3ff67212623f_19 e
example : tests check_3ff67212623f_19 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第二十九条（节选）　住宅小区内的停车泊位应当优先满足业主停车需求。
行动优先性核对
-/
def check_845971afebf1_29 : Rule := ⟨"住宅小区内的停车泊位", .priority, "优先", "满足业主停车需求"⟩
theorem rule_845971afebf1_29 (e : Evidence) :
    review check_845971afebf1_29 e = .met ↔ fulfilled check_845971afebf1_29 e :=
  met_iff check_845971afebf1_29 e
example : tests check_845971afebf1_29 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第二十七条（节选）　市、县级人民政府应当合理利用红色文化遗存和文化史料，
办理程度核对
-/
def check_79bd50ab3973_27 : Rule := ⟨"市、县级人民政府", .quality, "合理", "利用红色文化遗存和文化史料"⟩
theorem rule_79bd50ab3973_27 (e : Evidence) :
    review check_79bd50ab3973_27 e = .met ↔ fulfilled check_79bd50ab3973_27 e :=
  met_iff check_79bd50ab3973_27 e
example : tests check_79bd50ab3973_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文节选
第十三条（节选）　保护范围内应当依法设置垃圾收集点，
行动合法性核对
-/
def check_720f7a871de1_13 : Rule := ⟨"保护范围内", .lawful, "依法", "设置垃圾收集点"⟩
theorem rule_720f7a871de1_13 (e : Evidence) :
    review check_720f7a871de1_13 e = .met ↔ fulfilled check_720f7a871de1_13 e :=
  met_iff check_720f7a871de1_13 e
example : tests check_720f7a871de1_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文节选
第十九条（节选）　因莲花湖湿地保护、利用和管理，致使湿地资源所有者、使用者的合法权益受到损害的，应当依法给予补偿。
行动合法性核对
-/
def check_720f7a871de1_19 : Rule := ⟨"因莲花湖湿地保护、利用和管理，致使湿地资源所有者、使用者的合法权益受到损害的，", .lawful, "依法", "给予补偿"⟩
theorem rule_720f7a871de1_19 (e : Evidence) :
    review check_720f7a871de1_19 e = .met ↔ fulfilled check_720f7a871de1_19 e :=
  met_iff check_720f7a871de1_19 e
example : tests check_720f7a871de1_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第九条（节选）　市、县（市、区）人民政府自然资源规划部门应当依法审查建设工程设计方案，
行动合法性核对
-/
def check_6ac9d1651f08_9 : Rule := ⟨"市、县（市、区）人民政府自然资源规划部门", .lawful, "依法", "审查建设工程设计方案"⟩
theorem rule_6ac9d1651f08_9 (e : Evidence) :
    review check_6ac9d1651f08_9 e = .met ↔ fulfilled check_6ac9d1651f08_9 e :=
  met_iff check_6ac9d1651f08_9 e
example : tests check_6ac9d1651f08_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第二十条（节选）　查处机关查处违法建设，需要向其他行政机关和单位查询资料、征询意见、复印档案的，相关行政机关和单位应当按照要求提供协助。
行动与明示依据核对
-/
def check_6ac9d1651f08_20 : Rule := ⟨"查处机关查处违法建设，需要向其他行政机关和单位查询资料、征询意见、复印档案的，相关行政机关和单位", .reference, "按照要求", "提供协助"⟩
theorem rule_6ac9d1651f08_20 (e : Evidence) :
    review check_6ac9d1651f08_20 e = .met ↔ fulfilled check_6ac9d1651f08_20 e :=
  met_iff check_6ac9d1651f08_20 e
example : tests check_6ac9d1651f08_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第十五条（节选）　出售、收购国家二、三级保护的野生药用植物应当依法申请批准。
行动合法性核对
-/
def check_545de03d9714_15 : Rule := ⟨"出售、收购国家二、三级保护的野生药用植物", .lawful, "依法", "申请批准"⟩
theorem rule_545de03d9714_15 (e : Evidence) :
    review check_545de03d9714_15 e = .met ↔ fulfilled check_545de03d9714_15 e :=
  met_iff check_545de03d9714_15 e
example : tests check_545de03d9714_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
