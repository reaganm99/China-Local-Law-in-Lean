import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第四条（节选）　地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_b6c931c2d55c_4 : Rule :=
  ⟨"地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_b6c931c2d55c_4 (e : Evidence) :
    review check_b6c931c2d55c_4 e = .fulfilled ∨ review check_b6c931c2d55c_4 e = .exercised ∨
      review check_b6c931c2d55c_4 e = .prohibited ↔ occurred check_b6c931c2d55c_4 e :=
  event_iff check_b6c931c2d55c_4 e
example : tests check_b6c931c2d55c_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第六条（节选）　企业事业单位、社会团体、其他组织和个人应当积极参与文明行为促进工作，
正向行为及其限定核对
-/
def check_b4f5e94db980_6 : Rule :=
  ⟨"企业事业单位、社会团体、其他组织和个人", .duty, (some "积极"), "参与", "文明行为促进工作"⟩
theorem rule_b4f5e94db980_6 (e : Evidence) :
    review check_b4f5e94db980_6 e = .fulfilled ∨ review check_b4f5e94db980_6 e = .exercised ∨
      review check_b4f5e94db980_6 e = .prohibited ↔ occurred check_b4f5e94db980_6 e :=
  event_iff check_b4f5e94db980_6 e
example : tests check_b4f5e94db980_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第三十一条（节选）　湖区禁止建设畜禽养殖场、养殖小区。
禁止行为与对象同案核对
-/
def check_4ee2f5f66ba0_31 : Rule :=
  ⟨"湖区", .ban, none, "建设", "畜禽养殖场、养殖小区"⟩
theorem rule_4ee2f5f66ba0_31 (e : Evidence) :
    review check_4ee2f5f66ba0_31 e = .fulfilled ∨ review check_4ee2f5f66ba0_31 e = .exercised ∨
      review check_4ee2f5f66ba0_31 e = .prohibited ↔ occurred check_4ee2f5f66ba0_31 e :=
  event_iff check_4ee2f5f66ba0_31 e
example : tests check_4ee2f5f66ba0_31 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第十八条（节选）　红色革命遗址遗迹应当确定保护责任人。
正向行为及其限定核对
-/
def check_51abef99a56e_18 : Rule :=
  ⟨"红色革命遗址遗迹", .duty, none, "确定", "保护责任人"⟩
theorem rule_51abef99a56e_18 (e : Evidence) :
    review check_51abef99a56e_18 e = .fulfilled ∨ review check_51abef99a56e_18 e = .exercised ∨
      review check_51abef99a56e_18 e = .prohibited ↔ occurred check_51abef99a56e_18 e :=
  event_iff check_51abef99a56e_18 e
example : tests check_51abef99a56e_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第二十四条（节选）　经依法批准迁移或者拆除的国有不可移动红色革命遗址遗迹，市、县区人民政府文物主管部门应当做好测绘、登记、摄像、文字记录、形成档案等工作。
正向行为及其限定核对
-/
def check_51abef99a56e_24 : Rule :=
  ⟨"经依法批准迁移或者拆除的国有不可移动红色革命遗址遗迹，市、县区人民政府文物主管部门", .duty, none, "做好", "测绘、登记、摄像、文字记录、形成档案等工作"⟩
theorem rule_51abef99a56e_24 (e : Evidence) :
    review check_51abef99a56e_24 e = .fulfilled ∨ review check_51abef99a56e_24 e = .exercised ∨
      review check_51abef99a56e_24 e = .prohibited ↔ occurred check_51abef99a56e_24 e :=
  event_iff check_51abef99a56e_24 e
example : tests check_51abef99a56e_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
