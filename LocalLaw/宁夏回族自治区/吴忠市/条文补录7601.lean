import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_de56739a2c3a_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_de56739a2c3a_4 (e : Evidence) :
    review check_de56739a2c3a_4 e = .fulfilled ∨ review check_de56739a2c3a_4 e = .exercised ∨
      review check_de56739a2c3a_4 e = .prohibited ↔ occurred check_de56739a2c3a_4 e :=
  event_iff check_de56739a2c3a_4 e
example : tests check_de56739a2c3a_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第二十三条（节选）　城市人行道、城乡巷道应当保持整洁、畅通。
正向行为及其限定核对
-/
def check_0ed34c737008_23 : Rule :=
  ⟨"城市人行道、城乡巷道", .duty, none, "保持", "整洁、畅通"⟩
theorem rule_0ed34c737008_23 (e : Evidence) :
    review check_0ed34c737008_23 e = .fulfilled ∨ review check_0ed34c737008_23 e = .exercised ∨
      review check_0ed34c737008_23 e = .prohibited ↔ occurred check_0ed34c737008_23 e :=
  event_iff check_0ed34c737008_23 e
example : tests check_0ed34c737008_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第十四条（节选）　编制村庄规划应当优化调整空间布局，
正向行为及其限定核对
-/
def check_d03d68c0bed9_14 : Rule :=
  ⟨"编制村庄规划", .duty, none, "优化", "调整空间布局"⟩
theorem rule_d03d68c0bed9_14 (e : Evidence) :
    review check_d03d68c0bed9_14 e = .fulfilled ∨ review check_d03d68c0bed9_14 e = .exercised ∨
      review check_d03d68c0bed9_14 e = .prohibited ↔ occurred check_d03d68c0bed9_14 e :=
  event_iff check_d03d68c0bed9_14 e
example : tests check_d03d68c0bed9_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第十五条（节选）　承担村庄规划编制的单位或者机构应当具有相应资质。
正向行为及其限定核对
-/
def check_d03d68c0bed9_15 : Rule :=
  ⟨"承担村庄规划编制的单位或者机构", .duty, none, "具有", "相应资质"⟩
theorem rule_d03d68c0bed9_15 (e : Evidence) :
    review check_d03d68c0bed9_15 e = .fulfilled ∨ review check_d03d68c0bed9_15 e = .exercised ∨
      review check_d03d68c0bed9_15 e = .prohibited ↔ occurred check_d03d68c0bed9_15 e :=
  event_iff check_d03d68c0bed9_15 e
example : tests check_d03d68c0bed9_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第十五条（节选）　在红色文化遗址保护范围和建设控制地带内实施建设项目的，不得危及红色文化遗址安全，
禁止行为与对象同案核对
-/
def check_7dbe70dc532a_15 : Rule :=
  ⟨"在红色文化遗址保护范围和建设控制地带内实施建设项目的，", .ban, none, "危及", "红色文化遗址安全"⟩
theorem rule_7dbe70dc532a_15 (e : Evidence) :
    review check_7dbe70dc532a_15 e = .fulfilled ∨ review check_7dbe70dc532a_15 e = .exercised ∨
      review check_7dbe70dc532a_15 e = .prohibited ↔ occurred check_7dbe70dc532a_15 e :=
  event_iff check_7dbe70dc532a_15 e
example : tests check_7dbe70dc532a_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
