import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第三十二条（节选）　市人民政府应当加强历史文化名城保护规划的组织实施，
正向行为及其限定核对
-/
def check_a2c899b65792_32 : Rule :=
  ⟨"市人民政府", .duty, none, "加强", "历史文化名城保护规划的组织实施"⟩
theorem rule_a2c899b65792_32 (e : Evidence) :
    review check_a2c899b65792_32 e = .fulfilled ∨ review check_a2c899b65792_32 e = .exercised ∨
      review check_a2c899b65792_32 e = .prohibited ↔ occurred check_a2c899b65792_32 e :=
  event_iff check_a2c899b65792_32 e
example : tests check_a2c899b65792_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第三十三条（节选）　州、市人民政府住房和城乡建设、文体旅游广电等部门应当建立历史文化名城保护监测、评估机制，
正向行为及其限定核对
-/
def check_a2c899b65792_33 : Rule :=
  ⟨"州、市人民政府住房和城乡建设、文体旅游广电等部门", .duty, none, "建立", "历史文化名城保护监测、评估机制"⟩
theorem rule_a2c899b65792_33 (e : Evidence) :
    review check_a2c899b65792_33 e = .fulfilled ∨ review check_a2c899b65792_33 e = .exercised ∨
      review check_a2c899b65792_33 e = .prohibited ↔ occurred check_a2c899b65792_33 e :=
  event_iff check_a2c899b65792_33 e
example : tests check_a2c899b65792_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第四十一条（节选）　宗教活动场所管理组织应当加强对教职人员的管理和教育，
正向行为及其限定核对
-/
def check_f6c8d4063a37_41 : Rule :=
  ⟨"宗教活动场所管理组织", .duty, none, "加强", "对教职人员的管理和教育"⟩
theorem rule_f6c8d4063a37_41 (e : Evidence) :
    review check_f6c8d4063a37_41 e = .fulfilled ∨ review check_f6c8d4063a37_41 e = .exercised ∨
      review check_f6c8d4063a37_41 e = .prohibited ↔ occurred check_f6c8d4063a37_41 e :=
  event_iff check_f6c8d4063a37_41 e
example : tests check_f6c8d4063a37_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第五条（节选）　自治州应当建立草原生态研究机制，
正向行为及其限定核对
-/
def check_d4116681597b_5 : Rule :=
  ⟨"自治州", .duty, none, "建立", "草原生态研究机制"⟩
theorem rule_d4116681597b_5 (e : Evidence) :
    review check_d4116681597b_5 e = .fulfilled ∨ review check_d4116681597b_5 e = .exercised ∨
      review check_d4116681597b_5 e = .prohibited ↔ occurred check_d4116681597b_5 e :=
  event_iff check_d4116681597b_5 e
example : tests check_d4116681597b_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第二十条（节选）　自治州、县（市）人民政府相关部门、社会各界等应当引导非物质文化遗产代表性传承人在开展传承活动、履行法定义务方面诚实守信。
正向行为及其限定核对
-/
def check_dd80a416f643_20 : Rule :=
  ⟨"自治州、县（市）人民政府相关部门、社会各界等", .duty, none, "引导", "非物质文化遗产代表性传承人在开展传承活动、履行法定义务方面诚实守信"⟩
theorem rule_dd80a416f643_20 (e : Evidence) :
    review check_dd80a416f643_20 e = .fulfilled ∨ review check_dd80a416f643_20 e = .exercised ∨
      review check_dd80a416f643_20 e = .prohibited ↔ occurred check_dd80a416f643_20 e :=
  event_iff check_dd80a416f643_20 e
example : tests check_dd80a416f643_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第二十九条（节选）　自治州、县（市）人民政府应当加强非物质文化遗产保护队伍建设，
正向行为及其限定核对
-/
def check_dd80a416f643_29 : Rule :=
  ⟨"自治州、县（市）人民政府", .duty, none, "加强", "非物质文化遗产保护队伍建设"⟩
theorem rule_dd80a416f643_29 (e : Evidence) :
    review check_dd80a416f643_29 e = .fulfilled ∨ review check_dd80a416f643_29 e = .exercised ∨
      review check_dd80a416f643_29 e = .prohibited ↔ occurred check_dd80a416f643_29 e :=
  event_iff check_dd80a416f643_29 e
example : tests check_dd80a416f643_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
