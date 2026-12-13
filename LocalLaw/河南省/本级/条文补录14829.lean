import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第十七条（节选）　企业事业单位和其他生产经营者建设对大气环境有影响的项目，应当依法进行生态环境影响评价，
正向行为及其限定核对
-/
def check_770015c23e98_17 : Rule :=
  ⟨"企业事业单位和其他生产经营者建设对大气环境有影响的项目，", .duty, (some "依法"), "进行", "生态环境影响评价"⟩
theorem rule_770015c23e98_17 (e : Evidence) :
    review check_770015c23e98_17 e = .fulfilled ∨ review check_770015c23e98_17 e = .exercised ∨
      review check_770015c23e98_17 e = .prohibited ↔ occurred check_770015c23e98_17 e :=
  event_iff check_770015c23e98_17 e
example : tests check_770015c23e98_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第三十八条（节选）　从事水土保持方案编制、监测、监理、技术评估的技术服务单位，应当遵守国家有关法律法规、技术标准、规范和规程，
正向行为及其限定核对
-/
def check_2b68b592b27e_38 : Rule :=
  ⟨"从事水土保持方案编制、监测、监理、技术评估的技术服务单位，", .duty, none, "遵守", "国家有关法律法规、技术标准、规范和规程"⟩
theorem rule_2b68b592b27e_38 (e : Evidence) :
    review check_2b68b592b27e_38 e = .fulfilled ∨ review check_2b68b592b27e_38 e = .exercised ∨
      review check_2b68b592b27e_38 e = .prohibited ↔ occurred check_2b68b592b27e_38 e :=
  event_iff check_2b68b592b27e_38 e
example : tests check_2b68b592b27e_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第十四条（节选）　学校应当保障未成年学生受教育的权利，
正向行为及其限定核对
-/
def check_fdb00678f43a_14 : Rule :=
  ⟨"学校", .duty, none, "保障", "未成年学生受教育的权利"⟩
theorem rule_fdb00678f43a_14 (e : Evidence) :
    review check_fdb00678f43a_14 e = .fulfilled ∨ review check_fdb00678f43a_14 e = .exercised ∨
      review check_fdb00678f43a_14 e = .prohibited ↔ occurred check_fdb00678f43a_14 e :=
  event_iff check_fdb00678f43a_14 e
example : tests check_fdb00678f43a_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
