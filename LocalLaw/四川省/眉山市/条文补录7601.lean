import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第十八条（节选）　三苏祠建设控制地带内的建筑物应当保持古建筑风貌，
正向行为及其限定核对
-/
def check_75ab04cb9e41_18 : Rule :=
  ⟨"三苏祠建设控制地带内的建筑物", .duty, none, "保持", "古建筑风貌"⟩
theorem rule_75ab04cb9e41_18 (e : Evidence) :
    review check_75ab04cb9e41_18 e = .fulfilled ∨ review check_75ab04cb9e41_18 e = .exercised ∨
      review check_75ab04cb9e41_18 e = .prohibited ↔ occurred check_75ab04cb9e41_18 e :=
  event_iff check_75ab04cb9e41_18 e
example : tests check_75ab04cb9e41_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第十九条（节选）　三苏祠风貌协调区内规划的新建建筑物，应当采用传统建筑样式或者与传统相协调的建筑样式，
正向行为及其限定核对
-/
def check_75ab04cb9e41_19 : Rule :=
  ⟨"三苏祠风貌协调区内规划的新建建筑物，", .duty, none, "采用", "传统建筑样式或者与传统相协调的建筑样式"⟩
theorem rule_75ab04cb9e41_19 (e : Evidence) :
    review check_75ab04cb9e41_19 e = .fulfilled ∨ review check_75ab04cb9e41_19 e = .exercised ∨
      review check_75ab04cb9e41_19 e = .prohibited ↔ occurred check_75ab04cb9e41_19 e :=
  event_iff check_75ab04cb9e41_19 e
example : tests check_75ab04cb9e41_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第五十八条（节选）　乡镇人民政府、街道办事处，妇女联合会、精神文明建设工作机构应当提倡婚事新办，
正向行为及其限定核对
-/
def check_e94d9ca5beb4_58 : Rule :=
  ⟨"乡镇人民政府、街道办事处，妇女联合会、精神文明建设工作机构", .duty, none, "提倡", "婚事新办"⟩
theorem rule_e94d9ca5beb4_58 (e : Evidence) :
    review check_e94d9ca5beb4_58 e = .fulfilled ∨ review check_e94d9ca5beb4_58 e = .exercised ∨
      review check_e94d9ca5beb4_58 e = .prohibited ↔ occurred check_e94d9ca5beb4_58 e :=
  event_iff check_e94d9ca5beb4_58 e
example : tests check_e94d9ca5beb4_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第三十二条（节选）　修建性详细规划、建设项目规划设计方案应当符合总体规划、控制性详细规划和规划条件，
正向行为及其限定核对
-/
def check_adfa622165bf_32 : Rule :=
  ⟨"修建性详细规划、建设项目规划设计方案", .duty, none, "符合", "总体规划、控制性详细规划和规划条件"⟩
theorem rule_adfa622165bf_32 (e : Evidence) :
    review check_adfa622165bf_32 e = .fulfilled ∨ review check_adfa622165bf_32 e = .exercised ∨
      review check_adfa622165bf_32 e = .prohibited ↔ occurred check_adfa622165bf_32 e :=
  event_iff check_adfa622165bf_32 e
example : tests check_adfa622165bf_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第三十七条（节选）　物业服务人不得擅自承接未经查验或者查验不合格的物业。
禁止行为明示修饰语核对
-/
def check_f8d46ccd85fa_37 : Rule :=
  ⟨"物业服务人", .ban, (some "擅自"), "承接", "未经查验或者查验不合格的物业"⟩
theorem rule_f8d46ccd85fa_37 (e : Evidence) :
    review check_f8d46ccd85fa_37 e = .fulfilled ∨ review check_f8d46ccd85fa_37 e = .exercised ∨
      review check_f8d46ccd85fa_37 e = .prohibited ↔ occurred check_f8d46ccd85fa_37 e :=
  event_iff check_f8d46ccd85fa_37 e
example : tests check_f8d46ccd85fa_37 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第六十五条（节选）　物业配套设施不完善的老旧住宅小区，街道办事处（乡、镇人民政府）、居民（村民）委员会应当指导小区业主自行管理或者因地制宜采取灵活方式选聘人员实施物业服务。
正向行为及其限定核对
-/
def check_f8d46ccd85fa_65 : Rule :=
  ⟨"物业配套设施不完善的老旧住宅小区，街道办事处（乡、镇人民政府）、居民（村民）委员会", .duty, none, "指导", "小区业主自行管理或者因地制宜采取灵活方式选聘人员实施物业服务"⟩
theorem rule_f8d46ccd85fa_65 (e : Evidence) :
    review check_f8d46ccd85fa_65 e = .fulfilled ∨ review check_f8d46ccd85fa_65 e = .exercised ∨
      review check_f8d46ccd85fa_65 e = .prohibited ↔ occurred check_f8d46ccd85fa_65 e :=
  event_iff check_f8d46ccd85fa_65 e
example : tests check_f8d46ccd85fa_65 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第四十四条（节选）　必要时可以依法组织关于特定问题的调查。
可选行为及其限定核对
-/
def check_004236776583_44 : Rule :=
  ⟨"必要时", .option, (some "依法"), "组织", "关于特定问题的调查"⟩
theorem rule_004236776583_44 (e : Evidence) :
    review check_004236776583_44 e = .fulfilled ∨ review check_004236776583_44 e = .exercised ∨
      review check_004236776583_44 e = .prohibited ↔ occurred check_004236776583_44 e :=
  event_iff check_004236776583_44 e
example : tests check_004236776583_44 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第二十六条（节选）　仁寿县人民政府林业、水行政主管部门应当加强黑龙滩水库湿地管理和维护，
正向行为及其限定核对
-/
def check_1b8df62c3d2f_26 : Rule :=
  ⟨"仁寿县人民政府林业、水行政主管部门", .duty, none, "加强", "黑龙滩水库湿地管理和维护"⟩
theorem rule_1b8df62c3d2f_26 (e : Evidence) :
    review check_1b8df62c3d2f_26 e = .fulfilled ∨ review check_1b8df62c3d2f_26 e = .exercised ∨
      review check_1b8df62c3d2f_26 e = .prohibited ↔ occurred check_1b8df62c3d2f_26 e :=
  event_iff check_1b8df62c3d2f_26 e
example : tests check_1b8df62c3d2f_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
